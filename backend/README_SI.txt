PAWFECT BITES - PHP BACKEND STARTER
====================================

IMPORTANT
- This package contains separate PHP backend files. It does NOT overwrite your existing HTML, CSS or JavaScript.
- Your current HTML forms are not yet connected to these endpoints. That is a separate integration step; do not expect the forms to save data until their action/method/field names are connected.
- Use this only on your local XAMPP development server while testing.

INSTALL
1. Extract the folder "Pawfect_Bites_PHP_Backend" into:
   C:\xampp\htdocs\pawfect_bites\backend
   (The backend folder should contain config, auth, contact, blog, products, orders, includes, schema.sql.)
2. Open http://localhost/phpmyadmin
3. Select Import, choose backend/schema.sql, and click Import/Go.
   This creates/uses the database pawfect_bites and its tables.
4. Check config/database.php. Default XAMPP settings are host=localhost, user=root, password empty.
5. Test the connection by opening:
   http://localhost/pawfect_bites/backend/test-connection.php

ENDPOINTS (all relative to /backend)
POST auth/register.php       fields: username, email (optional), password
POST auth/login.php          fields: username (or email), password
POST auth/logout.php
GET  auth/me.php
POST contact/submit.php      fields: name, email, contact_no, message
GET  blog/posts.php
GET  blog/comments.php?post_id=1
POST blog/comments.php       fields: post_id, customer_name, customer_email, comment
GET  products/list.php
GET  products/list.php?category=Dog Food
POST orders/add-to-cart.php  fields: product_id, quantity (requires login)
POST orders/create.php       fields: shipping_address, contact_no, payment_method (requires login)
GET  orders/my-orders.php    (requires login)

TEST REGISTER/LOGIN
Use a REST client or browser developer tools to send POST form data to the endpoints.
The existing login.html/contact.html/blog.html/products.html are intentionally untouched.

SECURITY NOTES
- Passwords are stored using PHP password_hash() and checked using password_verify().
- SQL uses PDO prepared statements.
- This is a local-development starter. Before publishing online, add CSRF protection, rate limiting, email verification, admin authorization, HTTPS, and production database credentials. Never expose database credentials in JavaScript.
- Blog comments are pending moderation by default. Only approved comments are returned by the GET endpoint.
- Orders require a signed-in user and an active cart.
