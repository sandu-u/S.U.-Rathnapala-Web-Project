<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
if (empty($_SESSION['user_id'])) json_response(['success'=>false,'message'=>'Please sign in first.'], 401);
$stmt = $pdo->prepare('SELECT order_id, order_date, total_amount, payment_method, order_status FROM orders WHERE user_id = ? ORDER BY order_date DESC');
$stmt->execute([$_SESSION['user_id']]);
json_response(['success'=>true,'orders'=>$stmt->fetchAll()]);
