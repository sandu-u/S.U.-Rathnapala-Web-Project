<?php
require_once __DIR__ . '/config/database.php';
$changes = array();
$users = $pdo->query('SHOW COLUMNS FROM users')->fetchAll(PDO::FETCH_COLUMN);
if (!in_array('password_hash', $users, true)) {
    $pdo->exec('ALTER TABLE users ADD COLUMN password_hash VARCHAR(255) NULL AFTER email');
    $changes[] = 'Added users.password_hash';
}
$posts = $pdo->query('SHOW COLUMNS FROM blog_posts')->fetchAll(PDO::FETCH_COLUMN);
if (!in_array('status', $posts, true)) {
    $pdo->exec("ALTER TABLE blog_posts ADD COLUMN status ENUM('draft','published') NOT NULL DEFAULT 'published'");
    $changes[] = 'Added blog_posts.status';
}
$comments = $pdo->query('SHOW COLUMNS FROM blog_comments')->fetchAll(PDO::FETCH_COLUMN);
if (!in_array('status', $comments, true)) {
    $pdo->exec("ALTER TABLE blog_comments ADD COLUMN status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending'");
    $changes[] = 'Added blog_comments.status';
}
header('Content-Type: text/plain; charset=utf-8');
echo "Database compatibility check complete.\n";
echo $changes ? implode("\n", $changes) : 'No changes needed.';
echo "\nExisting accounts with plain-text passwords must register again; new passwords are securely hashed.";
?>