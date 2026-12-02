<?php
/** @var array $pagination $conversations $thread $history $contacts */
$routeName = 'instructor/messages';
$subtitle = 'Stay connected with your students.';
$recipientLabel = 'Recipient';
$recipients = $contacts;
require ROOT . '/resources/views/shared/messages.php';
