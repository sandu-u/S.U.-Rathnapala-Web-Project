<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
require_method('POST');
$data = input_data();
$username = trim($data['username'] ?? '');
$email = trim($data['email'] ?? '');
$password = (string)($data['password'] ?? '');
if ($username === '' || $password === '') json_response(['success'=>false,'message'=>'Username and password are required.'], 422);
if (strlen($password) < 8) json_response(['success'=>false,'message'=>'Password must contain at least 8 characters.'], 422);
if ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) json_response(['success'=>false,'message'=>'Enter a valid email address.'], 422);
try {
    $stmt = $pdo->prepare('INSERT INTO users (username, email, password_hash) VALUES (?, ?, ?)');
    $stmt->execute([$username, $email !== '' ? $email : null, password_hash($password, PASSWORD_DEFAULT)]);
    json_response(['success'=>true,'message'=>'Registration successful. You can now sign in.'], 201);
} catch (PDOException $e) {
    if ($e->getCode() === '23000') json_response(['success'=>false,'message'=>'That username or email is already registered.'], 409);
    json_response(['success'=>false,'message'=>'Could not create account.'], 500);
}
