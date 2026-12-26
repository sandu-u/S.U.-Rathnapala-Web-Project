<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
require_method('POST');
$data = input_data();
$login = trim($data['username'] ?? $data['email'] ?? '');
$password = (string)($data['password'] ?? '');
if ($login === '' || $password === '') json_response(['success'=>false,'message'=>'Username/email and password are required.'], 422);
$stmt = $pdo->prepare('SELECT user_id, username, email, password_hash FROM users WHERE username = ? OR email = ? LIMIT 1');
$stmt->execute([$login, $login]);
$user = $stmt->fetch();
if (!$user || !password_verify($password, $user['password_hash'])) json_response(['success'=>false,'message'=>'Incorrect username/email or password.'], 401);
session_regenerate_id(true);
$_SESSION['user_id'] = (int)$user['user_id'];
$_SESSION['username'] = $user['username'];
json_response(['success'=>true,'message'=>'Login successful.','user'=>['user_id'=>(int)$user['user_id'],'username'=>$user['username'],'email'=>$user['email']]]);
