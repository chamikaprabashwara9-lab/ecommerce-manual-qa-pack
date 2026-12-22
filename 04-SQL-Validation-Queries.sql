-- 1. Verify newly registered user record
SELECT id, username, email, created_at FROM users WHERE username = 'standard_user';

-- 2. Check active cart items for a user
SELECT ci.product_id, p.name, ci.quantity FROM cart_items ci JOIN products p ON p.id = ci.product_id WHERE ci.user_id = 1;

-- 3. Validate order creation after checkout
SELECT id, user_id, total_amount, status, created_at FROM orders WHERE user_id = 1 ORDER BY created_at DESC LIMIT 1;

-- 4. Confirm order line items match cart snapshot
SELECT product_id, quantity, unit_price FROM order_items WHERE order_id = 101;

-- 5. Verify inventory stock decremented after order
SELECT id, sku, stock_qty FROM products WHERE id IN (1, 2);

-- 6. Detect duplicate orders within a short window
SELECT user_id, COUNT(*) AS order_count FROM orders WHERE created_at >= NOW() - INTERVAL '5 minutes' GROUP BY user_id HAVING COUNT(*) > 1;
