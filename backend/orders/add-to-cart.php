<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
require_method('POST');
if (empty($_SESSION['user_id'])) json_response(['success'=>false,'message'=>'Please sign in first.'], 401);
$d = input_data();
$productId = (int)($d['product_id'] ?? 0);
$qty = max(1, (int)($d['quantity'] ?? 1));
$stmt = $pdo->prepare('SELECT product_id, stock_quantity FROM products WHERE product_id = ? AND is_active = 1');
$stmt->execute([$productId]);
$product = $stmt->fetch();
if (!$product) json_response(['success'=>false,'message'=>'Product not found.'], 404);
if ($qty > (int)$product['stock_quantity']) json_response(['success'=>false,'message'=>'Not enough stock available.'], 409);
$pdo->beginTransaction();
try {
    $stmt = $pdo->prepare("SELECT cart_id FROM carts WHERE user_id = ? AND status = 'active' LIMIT 1");
    $stmt->execute([$_SESSION['user_id']]);
    $cart = $stmt->fetch();
    if (!$cart) { $stmt = $pdo->prepare('INSERT INTO carts (user_id) VALUES (?)'); $stmt->execute([$_SESSION['user_id']]); $cartId = (int)$pdo->lastInsertId(); }
    else $cartId = (int)$cart['cart_id'];
    $stmt = $pdo->prepare('INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE quantity = quantity + VALUES(quantity)');
    $stmt->execute([$cartId, $productId, $qty]);
    $pdo->commit();
    json_response(['success'=>true,'message'=>'Product added to cart.']);
} catch (Throwable $e) { $pdo->rollBack(); json_response(['success'=>false,'message'=>'Could not update cart.'], 500); }
