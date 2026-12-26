<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
require_method('POST');
if (empty($_SESSION['user_id'])) json_response(['success'=>false,'message'=>'Please sign in before placing an order.'], 401);
$d = input_data();
$address = trim($d['shipping_address'] ?? $d['address'] ?? '');
$phone = trim($d['contact_no'] ?? $d['phone'] ?? '');
$payment = trim($d['payment_method'] ?? 'Cash on Delivery');
if ($address === '' || $phone === '') json_response(['success'=>false,'message'=>'Delivery address and phone are required.'], 422);
$allowed = ['Cash on Delivery','Bank Transfer','Card on Delivery'];
if (!in_array($payment, $allowed, true)) json_response(['success'=>false,'message'=>'Invalid payment method.'], 422);
$stmt = $pdo->prepare("SELECT c.cart_id FROM carts c WHERE c.user_id = ? AND c.status = 'active' LIMIT 1");
$stmt->execute([$_SESSION['user_id']]);
$cart = $stmt->fetch();
if (!$cart) json_response(['success'=>false,'message'=>'Your cart is empty.'], 422);
$pdo->beginTransaction();
try {
    $stmt = $pdo->prepare('SELECT ci.product_id, ci.quantity, p.product_name, p.price, p.stock_quantity FROM cart_items ci JOIN products p ON p.product_id=ci.product_id WHERE ci.cart_id=? FOR UPDATE');
    $stmt->execute([$cart['cart_id']]); $items = $stmt->fetchAll();
    if (!$items) throw new RuntimeException('Your cart is empty.');
    $total = 0;
    foreach ($items as $item) { if ($item['quantity'] > $item['stock_quantity']) throw new RuntimeException('Insufficient stock for '.$item['product_name']); $total += $item['quantity'] * $item['price']; }
    $stmt = $pdo->prepare('INSERT INTO orders (user_id, total_amount, payment_method, shipping_address, contact_no) VALUES (?, ?, ?, ?, ?)');
    $stmt->execute([$_SESSION['user_id'], $total, $payment, $address, $phone]); $orderId = (int)$pdo->lastInsertId();
    $line = $pdo->prepare('INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES (?, ?, ?, ?)');
    $stock = $pdo->prepare('UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?');
    foreach ($items as $item) { $line->execute([$orderId, $item['product_id'], $item['quantity'], $item['price']]); $stock->execute([$item['quantity'], $item['product_id']]); }
    $pdo->prepare("UPDATE carts SET status='ordered' WHERE cart_id=?")->execute([$cart['cart_id']]);
    $pdo->commit();
    json_response(['success'=>true,'message'=>'Order placed successfully.','order_id'=>$orderId,'total_amount'=>$total], 201);
} catch (Throwable $e) { $pdo->rollBack(); json_response(['success'=>false,'message'=>$e instanceof RuntimeException ? $e->getMessage() : 'Could not place order.'], 422); }
