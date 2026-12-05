# shows full name of employees, their retrospectively stores and city
SELECT 
	CONCAT(first_name, " ", last_name) AS full_name,
    store_name,
    city
FROM staffs
LEFT JOIN stores
ON staffs.store_id = stores.store_id
WHERE active = 1;

# create a tier list for products
SELECT *,
		CASE
		WHEN list_price < 500 THEN 'Cheap'
        WHEN list_price BETWEEN 500 AND 1499 THEN 'Affordable'
        WHEN list_price BETWEEN 1500 AND 2999 THEN 'Expensive'
        ELSE 'Expensive'
        END AS Price_tier
FROM products;

# Counts the total amount of order placed by state
SELECT state,
		COUNT(DISTINCT orders.order_id) AS Total_customers
FROM orders
LEFT JOIN customers
ON orders.customer_id = customers.customer_id
GROUP BY state;

# Category and Brand revenue
SELECT 
		brand_name,
        category_name,
        ROUND(SUM(oi.quantity * oi.list_price),2) AS Gross_Rev,
        ROUND(SUM(oi.quantity * oi.list_price * (1 - discount)),2) AS Net_Rev
FROM brands b 
LEFT JOIN products p
ON b.brand_id = p.brand_id
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
LEFT JOIN categories c
ON p.category_id = c.category_id
GROUP BY brand_name, category_name
ORDER BY brand_name;

# High value customers
WITH customer_spend AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS full_name,
        COUNT(DISTINCT o.order_id) AS order_count,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_spend
    FROM customers c
    INNER JOIN orders o
        ON c.customer_id = o.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        c.customer_id,
        c.first_name,
        c.last_name
),
avg_spend AS (
    SELECT AVG(total_spend) AS avg_customer_spend
    FROM customer_spend
)
SELECT
    cs.customer_id,
    cs.full_name,
    cs.order_count,
    ROUND(cs.total_spend, 2) AS total_spend,
    ROUND(a.avg_customer_spend, 2) AS avg_customer_spend
FROM customer_spend cs
CROSS JOIN avg_spend a
WHERE cs.order_count >= 2
  AND cs.total_spend > a.avg_customer_spend
ORDER BY cs.total_spend DESC;

# Out of stock products
SELECT 
		DISTINCT p.product_id,
		p.product_name,
        s.quantity
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
INNER JOIN stocks s
ON p.product_id = s.product_id
WHERE s.quantity = 0;

# To check employee - manager relationship
SELECT *
FROM staffs s1
INNER JOIN staffs s2
ON s1.staff_id = s2.manager_id
ORDER BY s1.staff_id;

# Sales ranking
WITH staff_sales AS (
    SELECT
        o.staff_id,
        SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS net_sales
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY o.staff_id
)
SELECT
    s.store_id,
    CONCAT(s.first_name, ' ', s.last_name) AS staff_name,
    COALESCE(CONCAT(m.first_name, ' ', m.last_name), 'No Manager') AS manager_name,
    ROUND(COALESCE(ss.net_sales, 0), 2) AS net_sales,
    DENSE_RANK() OVER (
        PARTITION BY s.store_id
        ORDER BY COALESCE(ss.net_sales, 0) DESC
    ) AS store_sales_rank
FROM staffs s
LEFT JOIN staffs m
    ON s.manager_id = m.staff_id
LEFT JOIN staff_sales ss
    ON s.staff_id = ss.staff_id
ORDER BY
    s.store_id,
    store_sales_rank,
    staff_name;

# Top 2 product sold by each categories    
WITH product_sales AS (
    SELECT
        c.category_id,
        c.category_name,
        p.product_id,
        p.product_name,
        COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
        COALESCE(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 0) AS net_revenue
    FROM categories c
    INNER JOIN products p
        ON c.category_id = p.category_id
    LEFT JOIN order_items oi
        ON p.product_id = oi.product_id
    GROUP BY
        c.category_id,
        c.category_name,
        p.product_id,
        p.product_name
),
ranked_products AS (
    SELECT
        category_name,
        product_id,
        product_name,
        total_units_sold,
        ROUND(net_revenue, 2) AS net_revenue,
        DENSE_RANK() OVER (
            PARTITION BY category_id
            ORDER BY
                total_units_sold DESC,
                net_revenue DESC,
                product_id ASC
        ) AS category_rank
    FROM product_sales
)
SELECT
    category_name,
    category_rank,
    product_id,
    product_name,
    total_units_sold,
    net_revenue
FROM ranked_products
WHERE category_rank <= 2
ORDER BY
    category_name ASC,
    category_rank ASC;