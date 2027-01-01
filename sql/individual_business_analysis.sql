
/*
ShopSmart — Individual Business Analysis
Author: Chhavi Jain
Platform: SQLite

Purpose:
Independent commercial and customer analysis using the ShopSmart dataset.

METRIC DEFINITIONS:
1. Payment revenue = SUM(Payments.amount).
2. Estimated merchandise sales = SUM(quantity * listed product price).
3. These measures are different and should not be confused.

This file contains SELECT queries only.
It does not modify the original database.
*/

-- =========================================================
-- 1. DATASET OVERVIEW AND DATA QUALITY
-- =========================================================

-- Q1. How large is the dataset?

SELECT
    (SELECT COUNT(*) FROM Customers) AS total_customers,
    (SELECT COUNT(*) FROM Orders) AS total_orders,
    (SELECT COUNT(*) FROM Products) AS total_products,
    (SELECT COUNT(*) FROM Categories) AS total_categories,
    (SELECT COUNT(*) FROM ORDER_ITEMS) AS total_order_lines,
    (SELECT COUNT(*) FROM Payments) AS total_payments;


-- Q2. Are there orders without matching payment records?

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.delivery_status
FROM Orders AS o
LEFT JOIN Payments AS p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL
ORDER BY o.order_id;


-- Q3. Are there order items with invalid references?

SELECT
    oi.order_item_id,
    oi.order_id,
    oi.product_id
FROM ORDER_ITEMS AS oi
LEFT JOIN Orders AS o
    ON oi.order_id = o.order_id
LEFT JOIN Products AS p
    ON oi.product_id = p.product_id
WHERE o.order_id IS NULL
   OR p.product_id IS NULL;


-- =========================================================
-- 2. CUSTOMER AND REVENUE ANALYSIS
-- =========================================================

-- Q4. Which customers generate the highest recorded payment revenue?

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.city,
    COUNT(DISTINCT o.order_id) AS number_of_orders,
    ROUND(SUM(p.amount), 2) AS total_payment_revenue,
    ROUND(AVG(p.amount), 2) AS average_payment_per_order
FROM Customers AS c
JOIN Orders AS o
    ON c.customer_id = o.customer_id
JOIN Payments AS p
    ON o.order_id = p.order_id
GROUP BY
    c.customer_id,
    customer_name,
    c.city
ORDER BY total_payment_revenue DESC
LIMIT 10;


-- Q5. Which customers have placed at least two orders?

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM Customers AS c
JOIN Orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, customer_name
HAVING COUNT(o.order_id) >= 2
ORDER BY number_of_orders DESC, customer_name;


-- Q6. What is the average order value for each customer?

SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COUNT(p.payment_id) AS paid_orders,
    ROUND(SUM(p.amount), 2) AS total_payment_revenue,
    ROUND(AVG(p.amount), 2) AS average_order_value
FROM Customers AS c
JOIN Orders AS o
    ON c.customer_id = o.customer_id
JOIN Payments AS p
    ON o.order_id = p.order_id
GROUP BY c.customer_id, customer_name
ORDER BY average_order_value DESC;


-- Q7. How can customers be segmented by total payment revenue?

WITH customer_revenue AS (
    SELECT
        c.customer_id,
        c.first_name || ' ' || c.last_name AS customer_name,
        COALESCE(SUM(p.amount), 0) AS total_payment_revenue
    FROM Customers AS c
    LEFT JOIN Orders AS o
        ON c.customer_id = o.customer_id
    LEFT JOIN Payments AS p
        ON o.order_id = p.order_id
    GROUP BY c.customer_id, customer_name
)
SELECT
    customer_id,
    customer_name,
    ROUND(total_payment_revenue, 2) AS total_payment_revenue,
    CASE
        WHEN total_payment_revenue >= 300 THEN 'High value'
        WHEN total_payment_revenue >= 150 THEN 'Medium value'
        WHEN total_payment_revenue > 0 THEN 'Low value'
        ELSE 'No recorded payment'
    END AS customer_segment
FROM customer_revenue
ORDER BY total_payment_revenue DESC;


-- =========================================================
-- 3. PRODUCT AND CATEGORY PERFORMANCE
-- =========================================================

-- Q8. Which products generate the highest estimated merchandise sales?

SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.price), 2)
        AS estimated_merchandise_sales
FROM Products AS p
JOIN Categories AS c
    ON p.category_id = c.category_id
JOIN ORDER_ITEMS AS oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name,
    c.category_name
ORDER BY estimated_merchandise_sales DESC;


-- Q9. Which categories contribute most to estimated sales?

WITH category_sales AS (
    SELECT
        c.category_id,
        c.category_name,
        SUM(oi.quantity) AS units_sold,
        SUM(oi.quantity * p.price) AS estimated_sales
    FROM Categories AS c
    JOIN Products AS p
        ON c.category_id = p.category_id
    JOIN ORDER_ITEMS AS oi
        ON p.product_id = oi.product_id
    GROUP BY c.category_id, c.category_name
)
SELECT
    category_name,
    units_sold,
    ROUND(estimated_sales, 2) AS estimated_sales,
    ROUND(
        100.0 * estimated_sales /
        (SELECT SUM(estimated_sales) FROM category_sales),
        2
    ) AS percentage_of_estimated_sales
FROM category_sales
ORDER BY estimated_sales DESC;


-- Q10. Which products have never been ordered?

SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price
FROM Products AS p
JOIN Categories AS c
    ON p.category_id = c.category_id
LEFT JOIN ORDER_ITEMS AS oi
    ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL
ORDER BY c.category_name, p.product_name;


-- Q11. Which products have the highest quantity sold?

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    COUNT(DISTINCT oi.order_id) AS orders_containing_product
FROM Products AS p
JOIN ORDER_ITEMS AS oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC, orders_containing_product DESC;


-- =========================================================
-- 4. SALES TRENDS AND ORDER PERFORMANCE
-- =========================================================

-- Q12. How do estimated merchandise sales change by month?

SELECT
    strftime('%Y-%m', o.order_date) AS order_month,
    COUNT(DISTINCT o.order_id) AS number_of_orders,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.price), 2)
        AS estimated_merchandise_sales
FROM Orders AS o
JOIN ORDER_ITEMS AS oi
    ON o.order_id = oi.order_id
JOIN Products AS p
    ON oi.product_id = p.product_id
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY order_month;


-- Q13. What is the overall recorded payment revenue?

SELECT
    COUNT(*) AS number_of_payments,
    ROUND(SUM(amount), 2) AS total_payment_revenue,
    ROUND(AVG(amount), 2) AS average_payment_amount,
    ROUND(MIN(amount), 2) AS smallest_payment,
    ROUND(MAX(amount), 2) AS largest_payment
FROM Payments;


-- Q14. What is delivery performance by status?

SELECT
    delivery_status,
    COUNT(*) AS number_of_orders,
    ROUND(AVG(turn_around_time), 2) AS average_delivery_days
FROM Orders
GROUP BY delivery_status
ORDER BY number_of_orders DESC;


-- Q15. Which delivered orders took longer than average?

SELECT
    order_id,
    customer_id,
    order_date,
    delivery_date,
    turn_around_time
FROM Orders
WHERE delivery_status = 'Delivered'
  AND turn_around_time > (
      SELECT AVG(turn_around_time)
      FROM Orders
      WHERE delivery_status = 'Delivered'
  )
ORDER BY turn_around_time DESC;


-- =========================================================
-- 5. PAYMENT METHOD ANALYSIS
-- =========================================================

-- Q16. Which payment methods account for the highest payment value?

SELECT
    payment_method,
    COUNT(*) AS number_of_payments,
    ROUND(SUM(amount), 2) AS total_payment_value,
    ROUND(AVG(amount), 2) AS average_payment_value,
    ROUND(
        100.0 * SUM(amount) /
        (SELECT SUM(amount) FROM Payments),
        2
    ) AS percentage_of_payment_value
FROM Payments
GROUP BY payment_method
ORDER BY total_payment_value DESC;


-- =========================================================
-- 6. PRODUCT BASKET ANALYSIS
-- =========================================================

-- Q17. Which pairs of products appear together in the same order?

SELECT
    p1.product_name AS product_1,
    p2.product_name AS product_2,
    COUNT(DISTINCT oi1.order_id) AS orders_with_both_products
FROM ORDER_ITEMS AS oi1
JOIN ORDER_ITEMS AS oi2
    ON oi1.order_id = oi2.order_id
   AND oi1.product_id < oi2.product_id
JOIN Products AS p1
    ON oi1.product_id = p1.product_id
JOIN Products AS p2
    ON oi2.product_id = p2.product_id
GROUP BY p1.product_name, p2.product_name
ORDER BY orders_with_both_products DESC, product_1, product_2;


-- =========================================================
-- 7. EXECUTIVE KPI SUMMARY
-- =========================================================

-- Q18. What are the headline commercial and operational KPIs?

SELECT
    (SELECT COUNT(*) FROM Customers)
        AS total_registered_customers,

    (SELECT COUNT(*) FROM Orders)
        AS total_orders,

    (SELECT COUNT(*) FROM Orders
     WHERE delivery_status = 'Delivered')
        AS delivered_orders,

    (SELECT COUNT(*) FROM Orders
     WHERE delivery_status = 'Pending')
        AS pending_orders,

    (SELECT ROUND(SUM(amount), 2) FROM Payments)
        AS total_payment_revenue,

    (SELECT ROUND(AVG(amount), 2) FROM Payments)
        AS average_payment_amount,

    (SELECT ROUND(AVG(turn_around_time), 2)
     FROM Orders
     WHERE delivery_status = 'Delivered')
        AS average_delivery_days,

    (SELECT ROUND(SUM(oi.quantity * p.price), 2)
     FROM ORDER_ITEMS AS oi
     JOIN Products AS p
       ON oi.product_id = p.product_id)
        AS estimated_merchandise_sales;


/*
END OF INDIVIDUAL ANALYSIS

Interpretation reminders:
- Payment revenue comes from Payments.amount.
- Estimated merchandise sales comes from ORDER_ITEMS.quantity * Products.price.
- The dataset is small and illustrative.
- Do not generalise these findings to a real retailer without
  a larger and representative dataset.
*/

