-- SQL Query to join Users and Orders tables
-- Assuming the tables have the following structure:
-- Users table: user_id, username, email, etc.
-- Orders table: order_id, user_id, order_date, total_amount, etc.

SELECT 
    u.user_id,
    u.username,
    u.email,
    o.order_id,
    o.order_date,
    o.total_amount
FROM 
    Users u
INNER JOIN 
    Orders o ON u.user_id = o.user_id
ORDER BY 
    u.user_id, o.order_date;