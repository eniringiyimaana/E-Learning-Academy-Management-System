#!/usr/bin/env python3
"""Concurrency smoke test for YCBN Career & Leadership Academy.

Run against a running XAMPP site:
    python tests/concurrency_test.py http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public
"""
from __future__ import annotations

import base64
import re
import subprocess
import sys
import urllib.parse
import urllib.request
import uuid
import http.cookiejar
from concurrent.futures import ThreadPoolExecutor

BASE = sys.argv[1] if len(sys.argv) > 1 else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public'
BASE = BASE.rstrip('/')
PHP = r'D:/LenovoSoftstore/PHP/php.exe'
ROOT = r'D:/LenovoSoftstore/Xampp Projects/E-Learning Academy Management System'

N = 20
RACE_N = 10  # concurrent CLI PHP processes for DB race tests (avoid local resource exhaustion)
passed = 0
failed = 0


def check(name: str, ok: bool, detail: str = '') -> None:
    global passed, failed
    if ok:
        passed += 1
        print(f'PASS  {name}')
    else:
        failed += 1
        print(f'FAIL  {name}  {detail}')


def url(route: str, **params) -> str:
    return BASE + '/index.php?' + urllib.parse.urlencode({'r': route, **params})


def session() -> tuple[urllib.request.OpenerDirector, str]:
    jar = http.cookiejar.CookieJar()
    op = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
    html = op.open(url('login'), timeout=20).read().decode('utf-8', 'replace')
    token = re.search(r'name="_token"\s+value="([^"]+)"', html)
    if not token:
        raise RuntimeError('Could not read CSRF token')
    return op, token.group(1)


ROOT_B64 = base64.b64encode(ROOT.encode()).decode()
BOOTSTRAP = f'define("ROOT", base64_decode("{ROOT_B64}"));require ROOT."/app/Helpers/Helpers.php";require ROOT."/app/Core/DB.php";'


def php(sql: str) -> str:
    payload = base64.b64encode(sql.encode()).decode()
    code = BOOTSTRAP + f'echo \\App\\Core\\DB::scalar(base64_decode("{payload}"));'
    return subprocess.check_output([PHP, '-r', code], text=True, timeout=60).strip()


def php_issue(enrollment_id: str) -> str:
    code = (
        BOOTSTRAP
        + 'require ROOT."/app/Services/CertificateService.php";'
        + f'$c = \\App\\Services\\CertificateService::issue((int) "{enrollment_id}", 1);'
        + 'echo $c ? $c["id"] : 0;'
    )
    return subprocess.check_output([PHP, '-r', code], text=True, timeout=120).strip()


# 1. Concurrent registrations -------------------------------------------------
run_id = uuid.uuid4().hex[:8]
emails = [f'concurrent.student.{run_id}.{i}@example.com' for i in range(N)]


def register(email: str) -> tuple[str, bool]:
    try:
        op, token = session()
        register_html = op.open(url('register'), timeout=20).read().decode('utf-8', 'replace')
        token = re.search(r'name="_token"\s+value="([^"]+)"', register_html).group(1)
        data = urllib.parse.urlencode({
            '_token': token,
            'first_name': 'Concurrent', 'last_name': 'Student',
            'email': email, 'phone': '+256700000999',
            'password': 'Student@123', 'password_confirm': 'Student@123',
            'city': 'Kampala', 'country': 'Uganda', 'education_level': 'Diploma',
        }).encode()
        with op.open(url('register'), data=data, timeout=30) as r:
            return email, 'student%2Fdashboard' in r.geturl() or 'student/dashboard' in r.geturl()
    except Exception as e:  # noqa: BLE001
        return email, False


with ThreadPoolExecutor(max_workers=N) as pool:
    results = list(pool.map(register, emails))
ok = [email for email, good in results if good]
check(f'{N} concurrent registrations', len(ok) == N, f'{len(ok)}/{N} succeeded')

if ok:
    def login(email: str) -> bool:
        try:
            op, token = session()
            data = urllib.parse.urlencode({
                '_token': token, 'email': email, 'password': 'Student@123',
            }).encode()
            with op.open(url('login'), data=data, timeout=30) as r:
                return 'student%2Fdashboard' in r.geturl() or 'student/dashboard' in r.geturl()
        except Exception:  # noqa: BLE001
            return False

    with ThreadPoolExecutor(max_workers=N) as pool:
        logged = list(pool.map(login, ok))
    check(f'{N} concurrent logins', all(logged), f'{sum(logged)}/{len(logged)} succeeded')

# 2. Concurrent reads --------------------------------------------------------
op, token = session()
with op.open(url('login'), data=urllib.parse.urlencode({
    '_token': token, 'email': 'brian.okello@ycbn.org', 'password': 'Student@123',
}).encode(), timeout=30) as r:
    pass

routes = ['student/dashboard', 'student/courses', 'student/assignments',
          'student/results', 'student/payments', 'student/announcements', 'student/profile']


def read(route: str) -> bool:
    try:
        with op.open(url(route), timeout=20) as r:
            body = r.read().decode('utf-8', 'replace')
            return r.status == 200 and 'Warning:' not in body and 'Fatal error' not in body
    except Exception:  # noqa: BLE001
        return False


tasks = routes * 4
with ThreadPoolExecutor(max_workers=N) as pool:
    reads = list(pool.map(read, tasks))
check(f'{len(tasks)} concurrent dashboard reads', all(reads), f'{sum(reads)}/{len(reads)} succeeded')

# 3. Database race guards ----------------------------------------------------
student_id = php("SELECT id FROM users WHERE email='brian.okello@ycbn.org' LIMIT 1")
course_id = php(f'SELECT id FROM courses WHERE id NOT IN (SELECT course_id FROM enrollments WHERE student_id={student_id}) ORDER BY id LIMIT 1')
exam_id = php(f'SELECT e.id FROM examinations e WHERE NOT EXISTS (SELECT 1 FROM exam_attempts a WHERE a.exam_id=e.id AND a.student_id={student_id} AND a.status="in_progress") ORDER BY e.id LIMIT 1')

# login throttle: one row per email/IP
php("DELETE FROM login_attempts WHERE email='race@test.local'")
with ThreadPoolExecutor(max_workers=RACE_N) as pool:
    list(pool.map(lambda _: php(
        "INSERT IGNORE INTO login_attempts (email,ip_address,attempts,locked_until,last_attempt,created_at) VALUES ('race@test.local','127.0.0.1',1,NULL,NOW(),NOW())"
    ), range(RACE_N)))
count = int(php("SELECT COUNT(*) FROM login_attempts WHERE email='race@test.local'") or 0)
check('login throttle row is unique under race', count == 1, f'found {count}')
php("DELETE FROM login_attempts WHERE email='race@test.local'")

# exam attempt: one active attempt per student/exam
if exam_id:
    php(f'DELETE FROM exam_attempts WHERE exam_id={exam_id} AND student_id={student_id} AND attempt_number=250')
    with ThreadPoolExecutor(max_workers=RACE_N) as pool:
        list(pool.map(lambda _: php(
            f'INSERT IGNORE INTO exam_attempts (exam_id,student_id,attempt_number,started_at,deadline_at,max_score,status,created_at,updated_at) '
            f'VALUES ({exam_id},{student_id},250,NOW(),DATE_ADD(NOW(),INTERVAL 1 HOUR),100,"in_progress",NOW(),NOW())'
        ), range(RACE_N)))
    count = int(php(f'SELECT COUNT(*) FROM exam_attempts WHERE exam_id={exam_id} AND student_id={student_id} AND attempt_number=250') or 0)
    check('exam attempt insert is unique under race', count == 1, f'found {count}')
    php(f'DELETE FROM exam_attempts WHERE exam_id={exam_id} AND student_id={student_id} AND attempt_number=250')
else:
    print('SKIP  exam attempt race (no available exam)')

# certificate: one certificate per enrollment
if course_id:
    php(f'DELETE FROM enrollments WHERE student_id={student_id} AND course_id={course_id}')
    php(f'INSERT INTO enrollments (student_id,course_id,status,payment_status,enrolled_at,completed_at,created_at,updated_at) VALUES ({student_id},{course_id},"completed","verified",NOW(),NOW(),NOW(),NOW())')
    enrollment_id = php(f'SELECT id FROM enrollments WHERE student_id={student_id} AND course_id={course_id} ORDER BY id DESC LIMIT 1')
    with ThreadPoolExecutor(max_workers=5) as pool:
        list(pool.map(lambda _: php_issue(enrollment_id), range(5)))
    count = int(php(f'SELECT COUNT(*) FROM certificates WHERE enrollment_id={enrollment_id}') or 0)
    check('certificate issue is idempotent under race', count == 1, f'found {count}')
    php(f'DELETE FROM enrollments WHERE id={enrollment_id}')
else:
    print('SKIP  certificate race (no available course)')

print(f'\n{passed} passed, {failed} failed')
sys.exit(1 if failed else 0)
