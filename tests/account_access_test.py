#!/usr/bin/env python3
"""
Account access regression suite: registration/login, self-service password
reset, admin password edit, admin reset links and failed-login unlock.

Usage:
  python tests/account_access_test.py [base_url]
Example:
  python tests/account_access_test.py http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public
"""
import html
import http.cookiejar
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
import uuid

BASE = (sys.argv[1] if len(sys.argv) > 1 else
        'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public').rstrip('/')
results = []


def client():
    jar = http.cookiejar.CookieJar()
    return jar, urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def fetch(opener, route, data=None):
    url = BASE + '/index.php?' + route
    body = urllib.parse.urlencode(data).encode() if data is not None else None
    req = urllib.request.Request(url, data=body)
    try:
        with opener.open(req, timeout=20) as response:
            return response.status, response.read().decode('utf-8', 'replace'), response.geturl()
    except urllib.error.HTTPError as err:
        return err.code, err.read().decode('utf-8', 'replace'), err.geturl()


def csrf(markup):
    match = re.search(r'name="_token" value="([^"]+)"', markup)
    return match.group(1) if match else ''


def check(name, condition, detail=''):
    results.append((name, bool(condition), detail))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


def clean(markup):
    bad = ['Fatal error', 'Parse error', 'SQLSTATE', 'Warning:', 'Notice:', 'Deprecated:']
    return not any(token in markup for token in bad)


def login(opener, email, password):
    _, markup, _ = fetch(opener, 'r=login')
    token = csrf(markup)
    _, after, final = fetch(opener, 'r=login', {
        '_token': token, 'email': email, 'password': password,
    })
    return 'dashboard' in final, token, after


def reset_token(markup, field):
    match = re.search(r'id="' + field + r'" value="([^"]+)"', markup)
    if not match:
        return ''
    link = html.unescape(match.group(1))
    return urllib.parse.parse_qs(urllib.parse.urlparse(link).query).get('token', [''])[0]


_, user = client()
_, admin = client()
_, guest = client()

suffix = uuid.uuid4().hex[:8]
email = 'access.test.' + suffix + '@example.com'
first_password = 'Original123'
self_password = 'SelfReset456'
admin_password = 'AdminSet789'
link_password = 'LinkReset012'

# ---------------------------------------------------------------- public pages
_, login_html, _ = fetch(guest, 'r=login')
check('Login page has forgot-password link', 'forgot-password' in login_html and clean(login_html))
status, forgot_html, _ = fetch(guest, 'r=forgot-password')
check('Forgot-password page renders', status == 200 and 'name="email"' in forgot_html and clean(forgot_html))
status, _, final = fetch(guest, 'r=reset-password')
check('Reset page without token redirected', 'forgot-password' in final)
status, _, final = fetch(guest, 'r=reset-password&token=' + 'a' * 64)
check('Reset page with invalid token redirected', 'forgot-password' in final)

# ---------------------------------------------------------------- registration
_, markup, _ = fetch(user, 'r=register')
status, after, final = fetch(user, 'r=register', {
    '_token': csrf(markup), 'first_name': 'Access', 'last_name': 'Tester-' + suffix,
    'email': email, 'phone': '+256700222333', 'city': 'Kampala',
    'education_level': 'Diploma', 'password': first_password,
    'password_confirm': first_password,
})
check('New account registers', 'student%2Fdashboard' in final or 'student/dashboard' in final, email)
check('New account dashboard accessible', fetch(user, 'r=student/dashboard')[0] == 200)
fetch(user, 'r=logout')
ok, _, blocked = fetch(user, 'r=student/dashboard')[2], None, None
check('New account session ends on logout', 'login' in ok)
ok, _, _ = login(user, email, first_password)
check('New account can log in again', ok)

# ---------------------------------------------------------------- self-service reset
fetch(user, 'r=logout')
_, markup, _ = fetch(user, 'r=forgot-password')
_, markup, final = fetch(user, 'r=forgot-password', {
    '_token': csrf(markup), 'email': email,
})
check('Forgot-password request completes', 'forgot-password' in final and clean(markup))
token = reset_token(markup, 'reset-link')
check('Local reset link is available for testing', len(token) == 64)
status, markup, _ = fetch(user, 'r=reset-password&token=' + token)
check('Valid reset link opens reset form', status == 200 and 'name="password_confirm"' in markup)
_, markup, final = fetch(user, 'r=reset-password&token=' + token, {
    '_token': csrf(markup), 'token': token, 'password': 'short',
    'password_confirm': 'short',
})
check('Short reset password rejected', 'at least 8 characters' in markup)
_, markup, final = fetch(user, 'r=reset-password&token=' + token, {
    '_token': csrf(markup), 'token': token, 'password': self_password,
    'password_confirm': 'different',
})
check('Mismatched reset password rejected', 'does not match' in markup)
_, markup, final = fetch(user, 'r=reset-password&token=' + token, {
    '_token': csrf(markup), 'token': token, 'password': self_password,
    'password_confirm': self_password,
})
check('Self-service reset saves new password', 'r=login' in final, final)
fetch(user, 'r=logout')
_, _, old_html = login(user, email, first_password)
check('Old password no longer works', 'Invalid email or password' in old_html)
fetch(user, 'r=logout')
ok, _, _ = login(user, email, self_password)
check('New password works', ok)
fetch(user, 'r=logout')
status, _, final = fetch(user, 'r=reset-password&token=' + token)
check('Reset link cannot be reused', 'forgot-password' in final)

# ---------------------------------------------------------------- admin edit
ok, admin_token, _ = login(admin, 'admin@ycbn.org', 'Admin@123')
check('Admin login works', ok)
_, listing, _ = fetch(admin, 'r=admin/entity&entity=users&q=' + urllib.parse.quote(email))
ids = re.findall(r'name="id" value="(\d+)"', listing)
check('Admin finds the new account', len(ids) > 0, email)
check('Admin user list offers reset and unlock', 'admin%2Fpassword-reset' in listing
      and 'admin%2Flogin-unlock' in listing)
user_id = ids[0] if ids else '0'
form_route = 'r=admin/entity&entity=users&action=form&id=' + user_id
_, form_html, _ = fetch(admin, form_route)
_, saved, final = fetch(admin, form_route, {
    '_token': csrf(form_html), 'action': 'save', 'id': user_id,
    'first_name': 'Access', 'last_name': 'Tester-' + suffix,
    'email': email, 'phone': '+256700444555', 'role_id': '4', 'status': 'active',
    'password': admin_password,
})
check('Admin edit saves instead of reopening form', 'name="action" value="save"' not in saved
      and 'admin%2Fentity' in final, final)
fetch(user, 'r=logout')
ok, _, _ = login(user, email, admin_password)
check('Admin-set password works for login', ok)
fetch(user, 'r=logout')

# ---------------------------------------------------------------- admin reset link
_, listing, _ = fetch(admin, 'r=admin/entity&entity=users&q=' + urllib.parse.quote(email))
ids = re.findall(r'name="id" value="(\d+)"', listing)
user_id = ids[0] if ids else '0'
_, markup, _ = fetch(admin, 'r=admin/entity&entity=users&q=' + urllib.parse.quote(email))
_, markup, final = fetch(admin, 'r=admin/password-reset', {
    '_token': csrf(markup), 'id': user_id, 'entity': 'users',
})
check('Admin reset-link action opens link page', 'admin%2Fpassword-link' in final and clean(markup))
admin_token_value = reset_token(markup, 'password-link')
check('Admin reset link is displayed once', len(admin_token_value) == 64)
_, markup, _ = fetch(user, 'r=reset-password&token=' + admin_token_value)
_, admin_markup, _ = fetch(user, 'r=reset-password&token=' + admin_token_value)
_, _, admin_reset_final = fetch(user, 'r=reset-password&token=' + admin_token_value, {
    '_token': csrf(admin_markup), 'token': admin_token_value,
    'password': link_password, 'password_confirm': link_password,
})
check('Admin-generated reset link saves new password', 'r=login' in admin_reset_final)
fetch(user, 'r=logout')
ok, _, _ = login(user, email, link_password)
check('Admin-generated reset link works', ok)
fetch(user, 'r=logout')

# ---------------------------------------------------------------- lockout recovery
locked_html = ''
for _ in range(6):
    _, locked_html, _ = fetch(user, 'r=login', {
        '_token': csrf(fetch(user, 'r=login')[1]),
        'email': email, 'password': 'WrongPassword123',
    })
check('Failed logins lock the account', 'Too many failed attempts' in locked_html)
_, listing, _ = fetch(admin, 'r=admin/entity&entity=users&q=' + urllib.parse.quote(email))
ids = re.findall(r'name="id" value="(\d+)"', listing)
user_id = ids[0] if ids else '0'
_, markup, _ = fetch(admin, 'r=admin/entity&entity=users&q=' + urllib.parse.quote(email))
_, _, final = fetch(admin, 'r=admin/login-unlock', {
    '_token': csrf(markup), 'id': user_id, 'entity': 'users',
})
check('Admin unlock action completes', 'admin%2Fentity' in final)
ok, _, _ = login(user, email, link_password)
check('Account can log in after unlock', ok)

# ---------------------------------------------------------------- access control
status, denied, final = fetch(guest, 'r=admin/password-reset', {
    '_token': '', 'id': user_id, 'entity': 'users',
})
check('Guest cannot generate reset links', 'login' in final)
status, denied, _ = fetch(user, 'r=admin/password-reset', {
    '_token': admin_token, 'id': user_id, 'entity': 'users',
})
check('Student cannot generate reset links', status == 403 or 'Access denied' in denied)

passed = sum(1 for _, ok, _ in results if ok)
print('\n%d/%d checks passed' % (passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
