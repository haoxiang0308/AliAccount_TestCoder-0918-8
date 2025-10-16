-- SQL Query to join Users and Orders tables
-- This query joins the Users and Orders tables to show user information along with their orders

SELECT 
    u.user_id,
    u.username,
    u.email,
    u.first_name,
    u.last_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status
FROM 
    users u
LEFT JOIN 
    orders o ON u.user_id = o.user_id
ORDER BY 
    u.user_id, o.order_date DESC;