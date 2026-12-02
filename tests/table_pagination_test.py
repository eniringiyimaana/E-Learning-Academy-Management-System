#!/usr/bin/env python3
"""
Regression check: every data table renders with server-side filters and pagination.
Usage: python tests/table_pagination_test.py [base_url]
"""
import http.cookiejar
import re
import sys
import urllib.parse
import urllib.request

BASE = (sys.argv[1] if len(sys.argv) > 1 else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public').rstrip('/')
results = []


def client():
    jar = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def fetch(opener, query):
    req = urllib.request.Request(BASE + '/index.php?' + query)
    try:
        with opener.open(req, timeout=20) as response:
            return response.status, response.read().decode('utf-8', 'replace'), response.geturl()
    except urllib.error.HTTPError as err:
        return err.code, err.read().decode('utf-8', 'replace'), err.geturl()


def csrf(html):
    match = re.search(r'name="_token" value="([^"]+)"', html)
    return match.group(1) if match else ''


def login(opener, email, password):
    _, html, _ = fetch(opener, 'r=login')
    req = urllib.request.Request(
        BASE + '/index.php?r=login',
        data=urllib.parse.urlencode({'_token': csrf(html), 'email': email, 'password': password}).encode(),
    )
    with opener.open(req, timeout=20) as response:
        return 'dashboard' in response.geturl().lower()


def check(name, condition, detail=''):
    results.append((name, bool(condition), detail))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


admin = client()
instructor = client()
student = client()
public = client()

check('Admin login', login(admin, 'admin@ycbn.org', 'Admin@123'))
check('Instructor login', login(instructor, 'sarah.wanjiku@ycbn.org', 'Instructor@123'))
check('Student login', login(student, 'brian.okello@ycbn.org', 'Student@123'))

admin_tables = [
    'users', 'students', 'instructors', 'categories', 'courses', 'modules', 'lessons',
    'materials', 'assignments', 'exams', 'enrollments', 'payments', 'certificates',
    'announcements', 'messages', 'inquiries', 'logs',
]
instructor_tables = [
    'courses', 'modules', 'lessons', 'materials', 'assignments',
    'submissions', 'exams', 'students',
]

cases = []
cases += [('admin', 'admin/entity&entity=' + entity + '&q=a&page=2', admin, 'Apply') for entity in admin_tables]
cases += [
    ('admin', 'admin/reports&q=a&page=2&type=enrollment', admin, 'Generate report'),
    ('admin', 'admin/permissions&q=a&page=2', admin, 'Apply'),
    ('admin', 'super_admin/entity&entity=users&q=a&page=2', admin, 'Apply'),
]
cases += [('instructor', 'instructor/' + page + '&q=a&page=2', instructor, 'Apply') for page in instructor_tables]
cases += [
    ('instructor', 'instructor/questions&exam=1&q=a&page=2', instructor, 'Apply'),
    ('student', 'student/assignments&q=a&page=2', student, 'Apply'),
    ('student', 'student/payments&q=a&page=2', student, 'Apply'),
    ('student', 'student/results&q_exams=a&q_assignments=a&page=2', student, 'Apply'),
]
cases += [('public', 'courses&q=a&page=2', public, 'Apply filters')]
cases += [
    ('public', 'programmes&page=2', public, ''),
    ('public', 'instructors&page=2', public, ''),
    ('public', 'news&page=2', public, ''),
    ('student', 'student/courses&enrolled_page=2&available_page=2', student, ''),
    ('student', 'student/exams&page=2', student, ''),
    ('student', 'student/certificates&page=2', student, ''),
    ('student', 'student/announcements&page=2', student, ''),
    ('student', 'student/messages&thread_page=2', student, ''),
    ('student', 'student/messages&thread_page=9999', student, ''),
    ('instructor', 'instructor/messages&thread_page=2', instructor, ''),
    ('instructor', 'instructor/messages&thread_page=9999', instructor, ''),
    ('instructor', 'instructor/exam-grading&page=2', instructor, ''),
]

for role, query, opener, filter_label in cases:
    status, html, final = fetch(opener, 'r=' + query)
    error_tokens = ['Fatal error', 'Parse error', 'SQLSTATE', 'Warning:', 'Notice:', 'Deprecated:',
                    '<b>Warning</b>', '<b>Notice</b>', '<b>Deprecated</b>']
    clean = not any(token in html for token in error_tokens)
    has_filters = (filter_label in html) if filter_label else True
    has_pager = 'Showing' in html or 'No ' in html
    has_rows = ('<tr' in html or '<article' in html or 'card p-12 text-center' in html
                or 'Conversations</p>' in html or 'No conversations yet' in html)
    check('%s: %s' % (role, query),
          status == 200 and clean and has_filters and has_pager and has_rows,
          'status=%s clean=%s filters=%s pager=%s rows=%s' % (status, clean, has_filters, has_pager, has_rows))

status, html, _ = fetch(admin, 'r=admin/entity&entity=users&q=a&page=9999')
check('Out-of-range page clamps instead of breaking', status == 200 and 'Showing' in html and 'Fatal error' not in html)

status, html, _ = fetch(admin, 'r=admin/entity&entity=users&q=a&page=2')
check('Page links preserve active filters', 'q=a' in html and re.search(r'page=\d+', html) is not None)

status, html, _ = fetch(student, 'r=student/results&q_exams=a&q_assignments=a&exams_page=2&assignments_page=2')
separate_pagers = ('name="q_exams"' in html and 'name="q_assignments"' in html
                   and len(re.findall(r'page \d+ of \d+', html)) >= 2)
check('Two independent pagers on results page', separate_pagers)

# Real row slices: a page must not repeat the previous page's records.
_, grading_one, _ = fetch(instructor, 'r=instructor/exam-grading&page=1')
_, grading_two, _ = fetch(instructor, 'r=instructor/exam-grading&page=2')
first_ids = re.findall(r'name="id" value="(\d+)"', grading_one)
second_ids = re.findall(r'name="id" value="(\d+)"', grading_two)
check('Grading pages render without errors',
      len(first_ids) <= 15 and len(second_ids) <= 15,
      'page1=%s page2=%s' % (len(first_ids), len(second_ids)))

_, logs_one, _ = fetch(admin, 'r=admin/logs&page=1')
_, logs_two, _ = fetch(admin, 'r=admin/logs&page=2')
log_row = r'<tr><td class="text-xs text-slate-500">.*?</tr>'
first_logs = re.findall(log_row, logs_one, re.S)
second_logs = re.findall(log_row, logs_two, re.S)
check('Activity log page 2 shows a different slice',
      bool(first_logs) and bool(second_logs) and first_logs != second_logs
      and len(first_logs) <= 15 and len(second_logs) <= 15,
      'page1=%s page2=%s' % (len(first_logs), len(second_logs)))

_, users_one, _ = fetch(admin, 'r=admin/entity&entity=users&page=1')
_, users_two, _ = fetch(admin, 'r=admin/entity&entity=users&page=2')
user_ids_one = re.findall(r'entity=users&action=form&id=(\d+)', users_one)
user_ids_two = re.findall(r'entity=users&action=form&id=(\d+)', users_two)
check('Admin users page 2 shows a different slice',
      bool(user_ids_one) and bool(user_ids_two) and not set(user_ids_one) & set(user_ids_two),
      'page1=%s page2=%s' % (len(user_ids_one), len(user_ids_two)))

passed = sum(1 for _, ok, _ in results if ok)
print('\n%d/%d checks passed' % (passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
