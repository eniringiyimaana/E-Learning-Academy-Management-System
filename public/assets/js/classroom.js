/*
 * YCBN Career & Leadership Academy — live classroom client (meeting mode).
 *
 * Video and audio run in an embedded Jitsi Meet room. This script only keeps
 * the Academy-side session status, presence and live chat in sync via PHP.
 */
(function () {
  'use strict';

  var root = document.getElementById('classroom-app');
  if (!root) return;

  var role = root.dataset.role;
  var sessionId = parseInt(root.dataset.sessionId, 10);
  var instructorId = parseInt(root.dataset.instructorId, 10);
  var userId = parseInt(root.dataset.userId, 10);
  var csrf = root.dataset.csrf;
  var urls = {
    join: root.dataset.joinUrl,
    poll: root.dataset.pollUrl,
    send: root.dataset.sendUrl,
    start: root.dataset.startUrl,
    end: root.dataset.endUrl,
    chat: root.dataset.chatUrl
  };

  var statusEl = document.getElementById('classroom-status');
  var errorEl = document.getElementById('classroom-error');
  var peersEl = document.getElementById('classroom-peers');
  var participantsEl = document.getElementById('classroom-participants');
  var stopBtn = document.getElementById('classroom-stop');
  var chatForm = document.getElementById('chat-form');
  var chatInput = document.getElementById('chat-input');
  var chatSendBtn = document.getElementById('chat-send');
  var chatMessages = document.getElementById('chat-messages');
  var chatEmpty = document.getElementById('chat-empty');
  var chatCount = document.getElementById('chat-count');
  var chatError = document.getElementById('chat-error');

  var polling = true;
  var lastSignalId = 0;
  var lastChatId = 0;
  var chatTotal = 0;
  var latestParticipants = [];
  var hasPolled = false;
  var sessionStatus = 'scheduled';

  async function api(url, method, fields) {
    var headers = { Accept: 'application/json', 'X-CSRF-Token': csrf };
    var body;
    if (fields) {
      body = new URLSearchParams();
      Object.keys(fields).forEach(function (key) { body.append(key, String(fields[key])); });
      headers['Content-Type'] = 'application/x-www-form-urlencoded;charset=UTF-8';
    }
    var response = await fetch(url, {
      method: method || 'GET',
      headers: headers,
      body: body,
      credentials: 'same-origin'
    });
    var data;
    try {
      data = await response.json();
    } catch (err) {
      throw new Error('The server returned an invalid response (' + response.status + ').');
    }
    if (!response.ok || !data.ok) {
      throw new Error(data.error || 'Request failed (' + response.status + ').');
    }
    return data;
  }

  function setStatus(text, kind) {
    if (!statusEl) return;
    var classes = {
      live: 'chip bg-rose-50 text-rose-700',
      scheduled: 'chip bg-amber-50 text-amber-700',
      ended: 'chip bg-slate-100 text-slate-600',
      busy: 'chip bg-brand-50 text-brand-700'
    };
    statusEl.textContent = text;
    statusEl.className = classes[kind] || classes.ended;
  }

  function showError(message) {
    if (!errorEl) return;
    errorEl.textContent = message;
    errorEl.classList.remove('hidden');
  }

  function clearError() {
    if (!errorEl) return;
    errorEl.textContent = '';
    errorEl.classList.add('hidden');
  }

  function renderMeetingStatus() {
    if (!peersEl) return;
    var text;
    if (!hasPolled) {
      text = 'Connecting…';
    } else if (sessionStatus === 'ended') {
      text = 'Class ended.';
    } else if (sessionStatus === 'scheduled') {
      text = role === 'instructor'
        ? 'Not started yet. Press “Mark class live” when ready.'
        : 'Waiting for the instructor to start the class.';
    } else {
      text = role === 'instructor'
        ? 'Class is live. Students see the same meeting room.'
        : 'Class is live. Press “Join” in the meeting frame.';
    }
    peersEl.textContent = '';
    var line = document.createElement('p');
    line.textContent = text;
    peersEl.appendChild(line);
  }

  function renderParticipants() {
    if (!participantsEl) return;
    participantsEl.textContent = '';
    if (!latestParticipants.length) {
      var empty = document.createElement('p');
      empty.className = 'text-xs text-slate-400';
      empty.textContent = 'Waiting for students to join…';
      participantsEl.appendChild(empty);
      return;
    }
    latestParticipants.forEach(function (person) {
      var row = document.createElement('div');
      row.className = 'flex items-center justify-between rounded-xl bg-slate-50 px-3 py-2 text-xs';
      var name = document.createElement('span');
      name.className = 'font-semibold';
      name.textContent = person.name || ('User #' + person.user_id);
      var roleLabel = document.createElement('span');
      roleLabel.className = 'text-slate-400';
      roleLabel.textContent = person.role === 'instructor' ? 'Instructor' : 'Student';
      row.appendChild(name);
      row.appendChild(roleLabel);
      participantsEl.appendChild(row);
    });
  }

  /* Live chat — kept exactly as before, stored by our PHP endpoints. */

  function showChatError(message) {
    if (!chatError) return;
    chatError.textContent = message;
    chatError.classList.remove('hidden');
  }

  function clearChatError() {
    if (!chatError) return;
    chatError.textContent = '';
    chatError.classList.add('hidden');
  }

  function updateChatCount() {
    if (!chatCount) return;
    chatCount.textContent = chatTotal + (chatTotal === 1 ? ' message' : ' messages');
  }

  function appendMessages(list) {
    if (!chatMessages || !Array.isArray(list) || !list.length) return;
    var atBottom = chatMessages.scrollHeight - chatMessages.scrollTop - chatMessages.clientHeight < 60;
    var added = 0;
    list.forEach(function (msg) {
      var id = parseInt(msg.id, 10);
      if (!id || id <= lastChatId) return;
      lastChatId = id;
      added++;
      if (chatEmpty) chatEmpty.classList.add('hidden');

      var mine = userId && parseInt(msg.user_id, 10) === userId;
      var row = document.createElement('div');
      row.className = 'rounded-xl px-3 py-2 text-xs ' + (mine ? 'bg-brand-50 text-brand-900' : 'bg-slate-50 text-slate-700');

      var meta = document.createElement('div');
      meta.className = 'mb-1 flex items-center justify-between gap-2';
      var who = document.createElement('span');
      who.className = 'font-semibold ' + (mine ? 'text-brand-700' : 'text-slate-800');
      who.textContent = (msg.name || ('User #' + msg.user_id)) + (msg.role === 'instructor' ? ' · Instructor' : '');
      var when = document.createElement('span');
      when.className = 'text-[10px] text-slate-400';
      when.textContent = msg.time || '';
      meta.appendChild(who);
      meta.appendChild(when);

      var body = document.createElement('p');
      body.className = 'whitespace-pre-wrap break-words leading-relaxed';
      // textContent keeps chat messages safe from HTML/script injection.
      body.textContent = msg.message;
      row.appendChild(meta);
      row.appendChild(body);
      chatMessages.appendChild(row);
    });
    if (added) {
      chatTotal += added;
      updateChatCount();
      if (atBottom) chatMessages.scrollTop = chatMessages.scrollHeight;
    }
  }

  async function sendChat() {
    if (!chatInput) return;
    var text = (chatInput.value || '').trim();
    if (!text || !urls.chat) return;
    clearChatError();
    if (chatSendBtn) chatSendBtn.disabled = true;
    try {
      var data = await api(urls.chat, 'POST', { session_id: sessionId, message: text });
      chatInput.value = '';
      appendMessages([data.message]);
    } catch (err) {
      showChatError(err.message || 'Message could not be sent.');
    } finally {
      if (chatSendBtn) chatSendBtn.disabled = false;
      chatInput.focus();
    }
  }

  async function setClassLive() {
    clearError();
    try {
      var data = await api(urls.start, 'POST', { session_id: sessionId });
      sessionStatus = data.status || 'live';
      setStatus('Live now', 'live');
      if (stopBtn) stopBtn.disabled = false;
      renderMeetingStatus();
    } catch (err) {
      showError(err.message || 'Could not start the class.');
    }
  }

  async function endClass() {
    clearError();
    try {
      var data = await api(urls.end, 'POST', { session_id: sessionId });
      sessionStatus = data.status || 'ended';
      setStatus('Class ended', 'ended');
      if (stopBtn) stopBtn.disabled = true;
      renderMeetingStatus();
    } catch (err) {
      showError(err.message || 'Could not end the class.');
    }
  }

  async function pollOnce() {
    try {
      var data = await api(urls.poll + '&after=' + lastSignalId + '&chat_after=' + lastChatId, 'GET');
      hasPolled = true;
      lastSignalId = parseInt(data.last_id, 10) || lastSignalId;
      appendMessages(data.messages);
      var remoteChatId = parseInt(data.last_chat_id, 10) || 0;
      if (remoteChatId > lastChatId) lastChatId = remoteChatId;
      latestParticipants = data.participants || [];

      if (role === 'instructor') {
        renderParticipants();
      }
      sessionStatus = (data.session && data.session.status) || sessionStatus;
      if (sessionStatus === 'live') {
        setStatus('Live now', 'live');
        if (role === 'instructor' && stopBtn) stopBtn.disabled = false;
      } else if (sessionStatus === 'scheduled') {
        setStatus(role === 'instructor' ? 'Not started' : 'Not started yet', 'scheduled');
        if (role === 'instructor' && stopBtn) stopBtn.disabled = true;
      } else if (sessionStatus === 'ended') {
        setStatus('Class ended', 'ended');
        if (role === 'instructor' && stopBtn) stopBtn.disabled = true;
      }
      renderMeetingStatus();
    } catch (err) {
      setStatus('Reconnecting…', 'busy');
    } finally {
      if (polling) window.setTimeout(pollOnce, 1500);
    }
  }

  async function init() {
    try {
      var joined = await api(urls.join, 'POST', { session_id: sessionId });
      latestParticipants = joined.participants || [];
      if (role === 'instructor') renderParticipants();
    } catch (err) {
      showError('Could not join the classroom: ' + err.message);
    }
    pollOnce();
  }

  if (chatForm) chatForm.addEventListener('submit', function (event) {
    event.preventDefault();
    sendChat();
  });

  if (role === 'instructor') {
    document.querySelectorAll('[data-classroom-start]').forEach(function (button) {
      button.addEventListener('click', setClassLive);
    });
    if (stopBtn) stopBtn.addEventListener('click', endClass);
  }

  window.addEventListener('pagehide', function () {
    polling = false;
    var targets = role === 'instructor'
      ? latestParticipants.filter(function (p) { return p.role === 'student'; }).map(function (p) { return p.user_id; })
      : [instructorId];
    targets.forEach(function (id) {
      api(urls.send, 'POST', {
        session_id: sessionId,
        to_user: id,
        kind: 'leave',
        payload: JSON.stringify({ role: role })
      }).catch(function () { /* best effort */ });
    });
  });

  init();
})();
