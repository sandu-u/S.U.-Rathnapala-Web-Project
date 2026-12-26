<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
$category = trim($_GET['category'] ?? '');
if ($category !== '') {
    $stmt = $pdo->prepare('SELECT product_id, product_name, category, description, price, image, stock_quantity FROM products WHERE is_active = 1 AND category = ? ORDER BY product_name');
    $stmt->execute([$category]);
} else {
    $stmt = $pdo->query('SELECT product_id, product_name, category, description, price, image, stock_quantity FROM products WHERE is_active = 1 ORDER BY product_name');
}
json_response(['success'=>true,'products'=>$stmt->fetchAll()]);
