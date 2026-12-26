<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
if (($_SERVER['REQUEST_METHOD'] ?? '') === 'GET') {
    $postId = filter_input(INPUT_GET, 'post_id', FILTER_VALIDATE_INT);
    if (!$postId) json_response(['success'=>false,'message'=>'A valid post_id is required.'], 422);
    $stmt = $pdo->prepare("SELECT comment_id, post_id, customer_name, comment, comment_date FROM blog_comments WHERE post_id = ? AND status = 'approved' ORDER BY comment_date DESC");
    $stmt->execute([$postId]);
    json_response(['success'=>true,'comments'=>$stmt->fetchAll()]);
}
require_method('POST');
$d = input_data();
$postId = (int)($d['post_id'] ?? 0);
$name = trim($d['customer_name'] ?? $d['name'] ?? '');
$email = trim($d['customer_email'] ?? $d['email'] ?? '');
$comment = trim($d['comment'] ?? '');
if ($postId < 1 || $name === '' || !filter_var($email, FILTER_VALIDATE_EMAIL) || $comment === '') json_response(['success'=>false,'message'=>'Post, name, valid email and comment are required.'], 422);
$stmt = $pdo->prepare("INSERT INTO blog_comments (post_id, customer_name, customer_email, comment, status) VALUES (?, ?, ?, ?, 'pending')");
$stmt->execute([$postId, $name, $email, $comment]);
json_response(['success'=>true,'message'=>'Comment submitted for approval.'], 201);
