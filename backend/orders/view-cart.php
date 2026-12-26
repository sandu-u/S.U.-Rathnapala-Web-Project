<?php
require_once __DIR__ . '/../config/bootstrap.php';
require_once __DIR__ . '/../includes/response.php';
if (empty($_SESSION['user_id'])) json_response(['success'=>false,'message'=>'Please sign in first.'],401);
$stmt=$pdo->prepare("SELECT p.product_id,p.product_name,p.price,p.image,ci.quantity,(p.price*ci.quantity) AS line_total FROM carts c JOIN cart_items ci ON ci.cart_id=c.cart_id JOIN products p ON p.product_id=ci.product_id WHERE c.user_id=? AND c.status='active' ORDER BY p.product_name");
$stmt->execute([$_SESSION['user_id']]);$items=$stmt->fetchAll();$total=0;foreach($items as $it)$total+=(float)$it['line_total'];
json_response(['success'=>true,'items'=>$items,'total'=>$total]);
?>