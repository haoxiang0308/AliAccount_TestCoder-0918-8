-- Alternative SQL Query using LEFT JOIN to include all users, even those without orders
-- This will show all users, with NULL values for order fields where no order exists

SELECT 
    u.user_id,
    u.username,
    u.email,
    o.order_id,
    o.order_date,
    o.total_amount
FROM 
    Users u
LEFT JOIN 
    Orders o ON u.user_id = o.user_id
ORDER BY 
    u.user_id, o.order_date;