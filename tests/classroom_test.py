#!/usr/bin/env python3
"""Backend test for the live classroom feature.

Checks the pages, scheduling, presence/chat endpoints, session lifecycle and
the embedded Jitsi meeting room. Video itself runs in Jitsi, so media quality
is not simulated here.
"""
import http.cookiejar
import json
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = sys.argv[1].rstrip('/') if len(sys.argv) > 1 else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public'
SESSION_ID = 1
INSTRUCTOR = ('sarah.wanjiku@ycbn.org', 'Instructor@123')
STUDENT = ('brian.okello@ycbn.org', 'Student@123')
BAD = ['<b>Warning</b>', '<b>Notice</b>', '<b>Deprecated</b>', 'Fatal error', 'Parse error', 'SQLSTATE']

results = []


def check(name, condition, detail=''):
    results.append((name, bool(condition), detail))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


def client():
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar()))


def request(opener, route, data=None, headers=None, method=None):
    body = None
    all_headers = dict(headers or {})
    if data is not None:
        if isinstance(data, bytes):
            body = data
        else:
            body = urllib.parse.urlencode(data).encode()
            all_headers.setdefault('Content-Type', 'application/x-www-form-urlencoded;charset=UTF-8')
    req = urllib.request.Request(BASE + '/index.php?' + route, data=body, headers=all_headers, method=method)
    try:
        with opener.open(req, timeout=30) as response:
            return response.status, response.read().decode('utf-8', 'replace'), dict(response.headers)
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read().decode('utf-8', 'replace'), dict(exc.headers)


def login(opener, credentials):
    status, html, _ = request(opener, 'r=login')
    token = re.search(r'name="_token" value="([^"]+)"', html)
    return request(opener, 'r=login', {
        '_token': token.group(1) if token else '',
        'email': credentials[0],
        'password': credentials[1],
    })


def csrf_from(html):
    match = re.search(r'data-csrf="([^"]+)"', html)
    return match.group(1) if match else ''


def form_token_from(html):
    match = re.search(r'name="_token" value="([^"]+)"', html)
    return match.group(1) if match else ''


def json_body(text):
    try:
        return json.loads(text)
    except (ValueError, TypeError):
        return {}


def post_json_route(opener, route, token, fields):
    status, text, headers = request(opener, 'r=' + route, fields, {'X-CSRF-Token': token, 'Accept': 'application/json'})
    return status, json_body(text), text


# -------------------------------------------------------------------------
print('== Classroom pages ==')
instructor = client()
student = client()
login(instructor, INSTRUCTOR)
login(student, STUDENT)

status, html, _ = request(instructor, 'r=instructor/classroom')
check('Instructor classroom list', status == 200 and not any(x in html for x in BAD))
check('Instructor schedule form', 'Schedule a class' in html and 'name="course_id"' in html)

status, html, _ = request(instructor, 'r=instructor/classroom-live&id=' + str(SESSION_ID))
instructor_token = csrf_from(html)
check('Instructor live room', status == 200 and not any(x in html for x in BAD))
check('Instructor live room JS wired', 'id="classroom-app"' in html and 'js/classroom.js' in html and bool(instructor_token))
check('Instructor live room chat UI', 'id="chat-form"' in html and 'id="chat-messages"' in html and 'data-chat-url=' in html)
check('Instructor room embeds a meeting', 'id="classroom-meeting"' in html and 'Mark class live' in html)
instructor_room_html = html

status, html, _ = request(student, 'r=student/classroom')
check('Student classroom list', status == 200 and not any(x in html for x in BAD))

status, html, _ = request(student, 'r=student/classroom-live&id=' + str(SESSION_ID))
student_token = csrf_from(html)
check('Student live room', status == 200 and not any(x in html for x in BAD))
check('Student live room JS wired', 'id="classroom-meeting"' in html and 'js/classroom.js' in html and bool(student_token))
check('Student live room chat UI', 'id="chat-form"' in html and 'id="chat-messages"' in html and 'data-chat-url=' in html)
check('Student room embeds a meeting', 'id="classroom-meeting"' in html and 'Open in new tab' in html)
student_room_html = html

# -------------------------------------------------------------------------
print('== Scheduling ==')
status, html, headers = request(instructor, 'r=classroom/schedule', {
    '_token': instructor_token,
    'course_id': '1',
    'title': 'Automated classroom check',
    'description': 'Created by tests/classroom_test.py',
    'scheduled_at': '',
})
check('Schedule a class', status == 302 or (status == 200 and 'Automated classroom check' in html))

# -------------------------------------------------------------------------
print('== Signalling and presence ==')
status, data, text = post_json_route(instructor, 'classroom/start', instructor_token, {
    'session_id': str(SESSION_ID),
})
check('Instructor starts live session', status == 200 and data.get('ok') is True and data.get('status') == 'live', text[:160])

status, data, text = post_json_route(student, 'classroom/join', student_token, {
    'session_id': str(SESSION_ID),
})
check('Student joins room', status == 200 and data.get('ok') is True, text[:160])

status, data, text = post_json_route(student, 'classroom/signal-send', student_token, {
    'session_id': str(SESSION_ID),
    'to_user': '3',
    'kind': 'hello',
    'payload': '{}',
})
check('Student sends hello signal', status == 200 and data.get('ok') is True, text[:160])

status, text, headers = request(instructor, 'r=classroom/signal-poll&id=' + str(SESSION_ID) + '&after=0', headers={'Accept': 'application/json'})
data = json_body(text)
signals = data.get('signals') or []
participants = data.get('participants') or []
check('Instructor polls signals', status == 200 and data.get('ok') is True, text[:160])
check('Hello signal delivered', any(s.get('kind') == 'hello' and s.get('from') == 6 for s in signals))
check('Student presence visible', any(p.get('user_id') == 6 and p.get('role') == 'student' for p in participants))

status, data, text = post_json_route(instructor, 'classroom/signal-send', instructor_token, {
    'session_id': str(SESSION_ID),
    'to_user': '6',
    'kind': 'offer',
    'payload': '{"type":"offer","sdp":"v=0"}',
})
check('Instructor sends offer', status == 200 and data.get('ok') is True, text[:160])

status, text, _ = request(student, 'r=classroom/signal-poll&id=' + str(SESSION_ID) + '&after=0', headers={'Accept': 'application/json'})
data = json_body(text)
check('Student receives offer', any(s.get('kind') == 'offer' for s in (data.get('signals') or [])), text[:160])

status, data, text = post_json_route(student, 'classroom/signal-send', student_token, {
    'session_id': str(SESSION_ID),
    'to_user': '3',
    'kind': 'answer',
    'payload': '{"type":"answer","sdp":"v=0"}',
})
check('Student sends answer', status == 200 and data.get('ok') is True, text[:160])

status, text, _ = request(instructor, 'r=classroom/signal-poll&id=' + str(SESSION_ID) + '&after=0', headers={'Accept': 'application/json'})
data = json_body(text)
check('Instructor receives answer', any(s.get('kind') == 'answer' for s in (data.get('signals') or [])), text[:160])

# -------------------------------------------------------------------------
print('== Live chat ==')
chat_text = 'Hello class <b>test</b> — can you hear me?'
status, data, text = post_json_route(student, 'classroom/chat-send', student_token, {
    'session_id': str(SESSION_ID),
    'message': chat_text,
})
check('Student sends chat message', status == 200 and data.get('ok') is True and bool((data.get('message') or {}).get('id')), text[:160])
student_chat_id = (data.get('message') or {}).get('id') or 0

status, text, _ = request(instructor, 'r=classroom/signal-poll&id=' + str(SESSION_ID) + '&after=0&chat_after=0', headers={'Accept': 'application/json'})
data = json_body(text)
messages = data.get('messages') or []
check('Instructor receives chat message', any(m.get('message') == chat_text and m.get('role') == 'student' for m in messages), text[:160])
check('Chat message includes sender name', any(m.get('name') == 'Brian Okello' for m in messages))
check('Chat poll returns cursor', bool(data.get('last_chat_id')))

reply_text = 'Yes, loud and clear — welcome!'
status, data, text = post_json_route(instructor, 'classroom/chat-send', instructor_token, {
    'session_id': str(SESSION_ID),
    'message': reply_text,
})
check('Instructor sends chat reply', status == 200 and data.get('ok') is True, text[:160])

status, text, _ = request(student, 'r=classroom/signal-poll&id=' + str(SESSION_ID) + '&after=0&chat_after=' + str(student_chat_id), headers={'Accept': 'application/json'})
data = json_body(text)
check('Student receives instructor reply', any(m.get('message') == reply_text and m.get('role') == 'instructor' for m in (data.get('messages') or [])), text[:160])

status, data, text = post_json_route(student, 'classroom/chat-send', student_token, {
    'session_id': str(SESSION_ID), 'message': '   ',
})
check('Empty chat message rejected', status == 422 and data.get('ok') is False, text[:160])

status, data, text = post_json_route(student, 'classroom/chat-send', student_token, {
    'session_id': str(SESSION_ID), 'message': 'x' * 1001,
})
check('Oversized chat message rejected', status == 422 and data.get('ok') is False, text[:160])

outsider = client()
login(outsider, ('emmanuel.t@ycbn.org', 'Student@123'))
status, html, _ = request(outsider, 'r=student/messages')
outsider_token = form_token_from(html)
status, data, text = post_json_route(outsider, 'classroom/chat-send', outsider_token, {
    'session_id': str(SESSION_ID), 'message': 'Should not be delivered',
})
check('Unenrolled student cannot chat', status in (403, 404) and data.get('ok') is False, text[:160])

# -------------------------------------------------------------------------
print('== Embedded meeting ==')
instructor_room = re.search(r'id="classroom-meeting"[^>]*src="(https://[a-z0-9.-]+/YCBN-[A-Z0-9]+)"', instructor_room_html)
student_room = re.search(r'id="classroom-meeting"[^>]*src="(https://[a-z0-9.-]+/YCBN-[A-Z0-9]+)"', student_room_html)
check('Instructor meeting URL is rendered', bool(instructor_room))
check('Student meeting URL is rendered', bool(student_room))
check('Both roles use the same room',
      bool(instructor_room and student_room and instructor_room.group(1) == student_room.group(1)))
check('Room is on an anonymous-capable Jitsi host',
      bool(instructor_room) and 'meet.jit.si' not in instructor_room.group(1))
check('No local recording controls remain',
      'classroom-record-status' not in instructor_room_html
      and 'Stop &amp; download recording' not in instructor_room_html
      and 'classroom-mic-toggle' not in instructor_room_html)

js_path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                       'public', 'assets', 'js', 'classroom.js')
with open(js_path, encoding='utf-8') as handle:
    classroom_js = handle.read()
check('Client has no peer-to-peer WebRTC code',
      'RTCPeerConnection' not in classroom_js and 'onicecandidate' not in classroom_js
      and 'showSaveFilePicker' not in classroom_js)
check('Client keeps chat and class status',
      'function sendChat()' in classroom_js and 'function setClassLive()' in classroom_js
      and 'function endClass()' in classroom_js and 'classroom/chat' not in classroom_js)
check('Client never calls recording upload',
      'upload-chunk' not in classroom_js and 'upload_id' not in classroom_js)

status, text, headers = request(instructor, 'r=classroom/upload-chunk', {
    'session_id': str(SESSION_ID),
}, {'X-CSRF-Token': instructor_token, 'Accept': 'application/json'})
check('Recording upload route removed', status == 404, 'status=' + str(status))

status, data, text = post_json_route(instructor, 'classroom/end', instructor_token, {
    'session_id': str(SESSION_ID),
})
check('Instructor ends session', status == 200 and data.get('ok') is True, text[:160])

status, body, headers = request(student, 'r=classroom/recording&id=' + str(SESSION_ID), headers={'Range': 'bytes=0-3'})
check('No recording written to hosting storage', status == 404, 'status=' + str(status))

status, html, _ = request(instructor, 'r=instructor/classroom')
check('Session still listed after ending', 'Automated classroom check' in html)

# -------------------------------------------------------------------------
print('== Edit and delete sessions ==')
check('Edit and delete actions listed',
      'classroom-form' in html and ('classroom/delete' in html or 'classroom%2Fdelete' in html))
edit_ids = [int(x) for x in re.findall(r'classroom-form[^\"\']*id=(\d+)', html)]
new_id = max(edit_ids) if edit_ids else 0
check('Scheduled session has edit link', new_id > 0)

status, form_html, _ = request(instructor, 'r=instructor/classroom-form&id=' + str(new_id))
edit_token = form_token_from(form_html)
check('Edit form loads', status == 200 and 'name="title"' in form_html
      and 'Automated classroom check' in form_html and bool(edit_token))

edited_title = 'Edited classroom check'
status, html, _ = request(instructor, 'r=classroom/update', {
    '_token': edit_token, 'id': str(new_id), 'title': edited_title,
    'course_id': '1', 'description': 'Updated by tests', 'scheduled_at': '',
})
check('Session updated', status in (302, 200), 'status=' + str(status))
status, html, _ = request(instructor, 'r=instructor/classroom')
check('Edited title listed', edited_title in html)

# The lifecycle test above ends this session. Restart it so the delete guard
# is exercised against a genuinely live class rather than an ended one.
status, data, text = post_json_route(instructor, 'classroom/start', instructor_token, {
    'session_id': str(SESSION_ID),
})
check('Demo session restarted for delete guard',
      status == 200 and data.get('ok') is True and data.get('status') == 'live', text[:160])

status, html, _ = request(instructor, 'r=classroom/delete', {
    '_token': edit_token, 'id': str(SESSION_ID),
})
check('Cannot delete live session', status in (302, 200))
status, html, _ = request(instructor, 'r=instructor/classroom')
check('Live session still listed', 'Live session: Career guidance and personal development' in html)

# Leave the seeded session ended so repeated test runs start from a known state.
post_json_route(instructor, 'classroom/end', instructor_token, {
    'session_id': str(SESSION_ID),
})

status, html, _ = request(instructor, 'r=classroom/delete', {
    '_token': edit_token, 'id': str(new_id),
})
check('Session deleted', status in (302, 200))
status, html, _ = request(instructor, 'r=instructor/classroom')
check('Deleted session gone from list', edited_title not in html)

status, html, _ = request(instructor, 'r=instructor/classroom-form&id=' + str(new_id))
check('Deleted session form unavailable', status in (403, 404), 'status=' + str(status))

# -------------------------------------------------------------------------
passed = sum(1 for _, ok, _ in results if ok)
print('\n{}/{} checks passed'.format(passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
