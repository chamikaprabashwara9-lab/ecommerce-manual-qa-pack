-- 04-SQL-Validation-Queries.sql
-- Representative E-Commerce Validation Queries (SauceDemo QA Pack)
-- Target schema assumption: users, products, carts, cart_items, orders, order_items

-- 1. Verify active standard user account exists and is not locked
SELECT user_id, username, is_locked, created_at
FROM users
WHERE username = 'standard_user'
  AND is_locked = 0;

-- 2. Verify locked_out_user is properly flagged in auth records
SELECT user_id, username, is_locked
FROM users
WHERE username = 'locked_out_user';

-- 3. Verify cart item count matches cart badge for a given user
SELECT c.cart_id,
       c.user_id,
       COUNT(ci.cart_item_id) AS item_count,
       COALESCE(SUM(p.price * ci.quantity), 0.00) AS subtotal
FROM carts c
LEFT JOIN cart_items ci ON ci.cart_id = c.cart_id
LEFT JOIN products p ON p.product_id = ci.product_id
WHERE c.user_id = 1
GROUP BY c.cart_id, c.user_id;

-- 4. Validate order subtotal, tax (8%), and total calculation (e.g., TC-04 / TC-05)
SELECT o.order_id,
       o.user_id,
       o.subtotal_amount,
       o.tax_amount,
       o.total_amount,
       ROUND(o.subtotal_amount * 0.08, 2) AS expected_tax_8pct,
       ROUND(o.subtotal_amount + o.tax_amount, 2) AS expected_total,
       CASE
           WHEN ROUND(o.subtotal_amount + o.tax_amount, 2) = ROUND(o.total_amount, 2)
           THEN 'PASS'
           ELSE 'FAIL'
       END AS total_check_status
FROM orders o
WHERE o.status = 'COMPLETED';

-- 5. Detect orphaned order items or mismatched product prices
SELECT oi.order_item_id,
       oi.order_id,
       oi.product_id,
       oi.unit_price AS order_unit_price,
       p.price AS catalog_price
FROM order_items oi
LEFT JOIN products p ON p.product_id = oi.product_id
WHERE p.product_id IS NULL
   OR oi.unit_price <> p.price;

-- 6. Check for orders missing required postal code or customer name fields
SELECT order_id, customer_first_name, customer_last_name, postal_code
FROM orders
WHERE TRIM(COALESCE(customer_first_name, '')) = ''
   OR TRIM(COALESCE(customer_last_name, '')) = ''
   OR TRIM(COALESCE(postal_code, '')) = '';
