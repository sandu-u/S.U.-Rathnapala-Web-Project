<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
require_method('POST');
$d = input_data();
$name = trim($d['name'] ?? $d['Name'] ?? '');
$email = trim($d['email'] ?? $d['E-mail'] ?? '');
$phone = trim($d['contact_no'] ?? $d['Contact'] ?? '');
$message = trim($d['message'] ?? $d['Message'] ?? '');
if ($name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL) || $message === '') json_response(['success'=>false,'message'=>'Name, valid email and message are required.'], 422);
$stmt = $pdo->prepare('INSERT INTO contact_messages (name, email, contact_no, message) VALUES (?, ?, ?, ?)');
$stmt->execute([$name, $email, $phone, $message]);
json_response(['success'=>true,'message'=>'Your message has been sent.']);
