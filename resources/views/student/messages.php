<?php
/** @var array $pagination $conversations $thread $history $instructors */
$routeName = 'student/messages';
$subtitle = 'Communicate directly with your instructors and the Academy.';
$recipientLabel = 'Recipient';
$recipients = $instructors;
require ROOT . '/resources/views/shared/messages.php';
