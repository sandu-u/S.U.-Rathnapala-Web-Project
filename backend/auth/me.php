<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
if (empty($_SESSION['user_id'])) json_response(['success'=>true,'logged_in'=>false]);
$stmt = $pdo->prepare('SELECT user_id, username, email, created_at FROM users WHERE user_id = ?');
$stmt->execute([$_SESSION['user_id']]);
$user = $stmt->fetch();
json_response(['success'=>true,'logged_in'=>(bool)$user,'user'=>$user ?: null]);
