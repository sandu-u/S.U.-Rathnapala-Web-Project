<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
$stmt = $pdo->query("SELECT post_id, title, content, image, published_at FROM blog_posts WHERE status = 'published' ORDER BY published_at DESC");
json_response(['success'=>true,'posts'=>$stmt->fetchAll()]);
