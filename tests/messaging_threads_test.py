#!/usr/bin/env python3
"""
End-to-end checks for conversation threads and replies.

Covers: starting a thread, replying inside it, per-thread unread state,
participant-only access, and the admin read-only oversight view.

Usage: python tests/messaging_threads_test.py [base_url]
"""
import http.cookiejar
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
import uuid

BASE = (sys.argv[1] if len(sys.argv) > 1
        else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public').rstrip('/')
results = []
ERROR_TOKENS = ['Fatal error', 'Parse error', 'SQLSTATE', 'Warning:', 'Notice:', 'Deprecated:']


def client():
    jar = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def fetch(opener, route, data=None):
    url = BASE + '/index.php?' + route
    body = urllib.parse.urlencode(data).encode() if data is not None else None
    req = urllib.request.Request(url, data=body)
    try:
        with opener.open(req, timeout=25) as response:
            return response.status, response.read().decode('utf-8', 'replace'), response.geturl()
    except urllib.error.HTTPError as err:
        return err.code, err.read().decode('utf-8', 'replace'), err.geturl()


def csrf(html):
    match = re.search(r'name="_token" value="([^"]+)"', html)
    return match.group(1) if match else ''


def login(opener, email, password):
    _, html, _ = fetch(opener, 'r=login')
    _, _, url = fetch(opener, 'r=login', {
        '_token': csrf(html), 'email': email, 'password': password,
    })
    return 'dashboard' in url.lower()


def check(name, condition, detail=''):
    results.append((name, bool(condition)))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


def clean(html):
    return not any(token in html for token in ERROR_TOKENS)


instructor = client()
student = client()
other_student = client()
admin = client()

check('Instructor login', login(instructor, 'sarah.wanjiku@ycbn.org', 'Instructor@123'))
check('Student login', login(student, 'brian.okello@ycbn.org', 'Student@123'))
check('Second student login', login(other_student, 'ruth.achieng@ycbn.org', 'Student@123'))
check('Admin login', login(admin, 'admin@ycbn.org', 'Admin@123'))

_, compose_html, _ = fetch(instructor, 'r=instructor/messages')
recipient = re.search(r'<option value="(\d+)"[^>]*>\s*Brian Okello\s*</option>', compose_html)
check('Instructor compose shows recipient', bool(recipient), 'Brian Okello')

thread_id = 0
if recipient:
    subject = 'Thread regression ' + uuid.uuid4().hex[:8]
    first_body = 'First message in the thread.'
    status, sent_html, final_url = fetch(instructor, 'r=instructor/messages', {
        '_token': csrf(compose_html),
        'receiver_id': recipient.group(1),
        'subject': subject,
        'body': first_body,
    })
    match = re.search(r'thread=(\d+)', final_url)
    thread_id = int(match.group(1)) if match else 0
    check('New message opens its thread', status == 200 and thread_id > 0 and clean(sent_html),
          'thread=%s' % thread_id or 'no thread id')
    check('Thread shows reply composer', bool(re.search(r'name="thread_id" value="%d"' % thread_id, sent_html))
          and 'Send reply' in sent_html)
    check('Thread shows quote control', 'quote-button' in sent_html)

if thread_id:
    # Student sees an unread conversation with a link into it.
    _, inbox, _ = fetch(student, 'r=student/messages')
    thread_link = re.search(r'student(?:%%2F|/)messages(?:&amp;|&)thread=%d' % thread_id, inbox)
    check('Recipient sees the conversation', bool(thread_link) and first_body in inbox and clean(inbox))
    check('Recipient sees unread state', '>new<' in inbox or ' new</span>' in inbox)

    # Opening the thread marks it read and reveals the reply box.
    _, opened, _ = fetch(student, 'r=student/messages&thread=%d' % thread_id)
    check('Opening thread reveals history', first_body in opened and 'Send reply' in opened and clean(opened))
    _, inbox_after, _ = fetch(student, 'r=student/messages')
    # Each conversation card is a div containing an overlay link to its thread.
    # Inspect only that card so a neighbouring unread thread cannot match.
    marker = 'thread=%d' % thread_id
    pos = inbox_after.find(marker)
    segment = inbox_after[pos:pos + 2000] if pos >= 0 else ''
    next_card = segment.find('relative p-4', 12)
    if next_card > 0:
        segment = segment[:next_card]
    check('Opening thread clears its unread badge',
          pos >= 0 and ' new</span>' not in segment)

    # Reply stays in the same thread.
    reply_body = 'Reply inside the same conversation.'
    status, replied, final_url = fetch(student, 'r=student/messages&thread=%d' % thread_id, {
        '_token': csrf(opened),
        'thread_id': str(thread_id),
        'body': reply_body,
    })
    check('Reply sent', status == 200 and clean(replied))
    _, instructor_thread, _ = fetch(instructor, 'r=instructor/messages&thread=%d' % thread_id)
    check('Reply appears in the same thread',
          first_body in instructor_thread and reply_body in instructor_thread and clean(instructor_thread))
    check('Reply does not ask for a recipient', 'name="receiver_id"' not in instructor_thread)

    # A third party cannot open the conversation.
    status, forbidden, _ = fetch(other_student, 'r=student/messages&thread=%d' % thread_id)
    check('Other user cannot open the thread',
          status == 200 and 'name="thread_id"' not in forbidden and 'not available' in forbidden)

    # Admin oversight is read-only.
    status, admin_thread, _ = fetch(admin, 'r=admin/message-thread&id=%d' % thread_id)
    check('Admin can inspect the thread',
          status == 200 and first_body in admin_thread and reply_body in admin_thread and clean(admin_thread))
    check('Admin thread view is read-only',
          'name="thread_id"' not in admin_thread and 'Send reply' not in admin_thread
          and 'Reply to' not in admin_thread)
    _, admin_list, _ = fetch(admin, 'r=admin/messages')
    check('Admin list links to threads',
          re.search(r'admin(?:%%2F|/)message-thread(?:&amp;|&)id=%d' % thread_id, admin_list) is not None)
else:
    for label in [
        'Recipient sees the conversation', 'Recipient sees unread state',
        'Opening thread reveals history', 'Opening thread clears its unread badge',
        'Reply sent', 'Reply appears in the same thread', 'Reply does not ask for a recipient',
        'Other user cannot open the thread', 'Admin can inspect the thread',
        'Admin thread view is read-only', 'Admin list links to threads',
    ]:
        check(label, False, 'No thread was created')

passed = sum(1 for _, ok in results if ok)
print('\n%d/%d checks passed' % (passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
