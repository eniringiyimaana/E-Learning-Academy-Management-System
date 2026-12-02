#!/usr/bin/env python3
"""Admission letter test.

Registers a fresh student, enrolls in a paid course before paying, and verifies
that a course-specific admission letter is generated immediately, can be
previewed/downloaded, and remains protected from other students.
"""
import http.cookiejar
import io
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

BASE = sys.argv[1].rstrip('/') if len(sys.argv) > 1 else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public'
EMAIL = 'admission.test.{}@example.com'.format(int(time.time()))
PASSWORD = 'Admission@123'
COURSE_ID = 1
BAD = ['<b>Warning</b>', '<b>Notice</b>', '<b>Deprecated</b>', 'Fatal error', 'Parse error', 'SQLSTATE']

results = []


def check(name, condition, detail=''):
    results.append((name, bool(condition), detail))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


def client():
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))


def request(opener, route, data=None, headers=None):
    body = None
    all_headers = dict(headers or {})
    if data is not None:
        body = urllib.parse.urlencode(data).encode()
        all_headers.setdefault('Content-Type', 'application/x-www-form-urlencoded;charset=UTF-8')
    req = urllib.request.Request(BASE + '/index.php?' + route, data=body, headers=all_headers)
    try:
        with opener.open(req, timeout=30) as response:
            return response.status, response.read(), dict(response.headers)
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read(), dict(exc.headers)


def token(html):
    match = re.search(r'name="_token" value="([^"]+)"', html)
    return match.group(1) if match else ''


def clean(body):
    text = body.decode('utf-8', 'replace') if isinstance(body, bytes) else body
    return not any(marker in text for marker in BAD)


student = client()

print('== Registration ==')
_, body, _ = request(student, 'r=register')
_, body, _ = request(student, 'r=register', {
    '_token': token(body.decode('utf-8', 'replace')),
    'first_name': 'Admission',
    'last_name': 'Tester',
    'email': EMAIL,
    'phone': '+256700999999',
    'city': 'Kampala',
    'country': 'Uganda',
    'education_level': 'Diploma',
    'password': PASSWORD,
    'password_confirm': PASSWORD,
})
html = body.decode('utf-8', 'replace')
check('Student registers', 'Student Dashboard' in html or 'dashboard' in html.lower(), html[:100])

_, body, _ = request(student, 'r=student/admission-letters')
html = body.decode('utf-8', 'replace')
check('No letter before enrollment', 'No admission letters yet' in html and clean(body))

print('== Enrollment before payment ==')
_, body, _ = request(student, 'r=student/courses')
enroll_token = token(body.decode('utf-8', 'replace'))
status, body, _ = request(student, 'r=student/courses', {
    '_token': enroll_token,
    'action': 'enroll',
    'course_id': str(COURSE_ID),
})
html = body.decode('utf-8', 'replace')
check('Enrollment recorded', clean(body) and ('Enrollment recorded' in html or 'already enrolled' in html.lower()))

_, body, _ = request(student, 'r=student/admission-letters')
html = body.decode('utf-8', 'replace')
check('Letter generated automatically', 'YCBN-ADM-' in html and clean(body), html[:100])
check('Letter marked provisional', 'Pending verification' in html and 'Confirmed' not in html)

match = re.search(r'download-admission-letter[^\"]*id=(\d+)', html)
check('Download link present', bool(match))
letter_id = match.group(1) if match else '0'

print('== Preview and PDF ==')
status, body, _ = request(student, 'r=student/admission-letter&id=' + letter_id)
html = body.decode('utf-8', 'replace')
check('Admission letter preview', status == 200 and clean(body) and 'ADMISSION LETTER' in html)
check('Preview uses Academy branding', 'images/logo.png' in html and 'YCBN Career &amp; Leadership Academy' in html)
check('Preview shows payment condition', 'Provisional' in html and 'before payment verification' in html)

status, body, headers = request(student, 'r=student/download-admission-letter&id=' + letter_id)
pdf = body if isinstance(body, bytes) else body.encode()
check('PDF download', status == 200 and pdf.startswith(b'%PDF-1.4') and headers.get('Content-Type') == 'application/pdf', 'bytes=' + str(len(pdf)))
try:
    from pypdf import PdfReader
    reader = PdfReader(io.BytesIO(pdf))
    text = ''.join((page.extract_text() or '') for page in reader.pages)
    check('PDF parses as one page', len(reader.pages) == 1)
    check('PDF contains student and course', 'Admission Tester' in text and 'YCBN Career & Leadership Academy' in text)
    check('PDF states pre-payment admission', 'before payment verification' in text and 'Admission status: Provisional' in text)
except ImportError:
    check('PDF parses as one page', pdf.count(b'/Type /Page') >= 1, 'pypdf not installed; structural fallback')

print('== Access control and idempotency ==')
other = client()
_, body, _ = request(other, 'r=login')
_, body, _ = request(other, 'r=login', {
    '_token': token(body.decode('utf-8', 'replace')),
    'email': 'brian.okello@ycbn.org',
    'password': 'Student@123',
})
status, body, _ = request(other, 'r=student/admission-letter&id=' + letter_id)
check('Another student cannot view letter', status == 403)

_, body, _ = request(student, 'r=student/courses')
_, body, _ = request(student, 'r=student/courses', {
    '_token': token(body.decode('utf-8', 'replace')),
    'action': 'enroll',
    'course_id': str(COURSE_ID),
})
_, body, _ = request(student, 'r=student/admission-letters')
html = body.decode('utf-8', 'replace')
check('Duplicate enrollment creates no second letter', html.count('YCBN-ADM-') == 1, 'letter rows=' + str(html.count('YCBN-ADM-')))

print('== Filtering ==')
_, body, _ = request(student, 'r=student/admission-letters&q=YCBN-ADM-0000')
html = body.decode('utf-8', 'replace')
check('Admission letter search works', 'No admission letters yet' in html and clean(body))

passed = sum(1 for _, ok, _ in results if ok)
print('\n{}/{} checks passed'.format(passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
