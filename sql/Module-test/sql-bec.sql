/*
Brazilian E-Commerce Data Analysis Using SQL

To analyze Brazilian e-commerce sales and customer data using SQL 
in order to understand sales performance, customer behavior, product performance, 
seller performance, payment methods, reviews, and delivery patterns.
*/

-- ceating database
create database bec_mt_sql;
-- using database
use bec_mt_sql;

select * from olist_customers_dataset;
select * from olist_geolocation_dataset;
select * from olist_order_items_dataset;
select * from olist_order_payments_dataset;
select * from olist_order_reviews_dataset;
select * from olist_orders_dataset;
select * from olist_products_dataset;
select * from olist_sellers_dataset;
select * from product_category_name_translation;

-- phase 1: basic operations & filtering

/* 1. List all unique customer states from olist_customers_dataset. */
SELECT DISTINCT customer_state
FROM olist_customers_dataset;

/* 2. Count the total number of orders in olist_orders_dataset. */
SELECT COUNT(*) AS total_orders
FROM olist_orders_dataset;

/* 3. Select all orders with a status of 'delivered'. */
SELECT *
FROM olist_orders_dataset
WHERE order_status = 'delivered';

/* 4. Find all products where the product weight exceeds 5,000 grams. */
SELECT *
FROM olist_products_dataset
WHERE product_weight_g > 5000;

/* 5. List all unique payment types used. */
SELECT DISTINCT payment_type
FROM olist_order_payments_dataset;

/* 6. Retrieve all orders placed between October 1, 2017, and December 31, 2017. */
SELECT *
FROM olist_orders_dataset
WHERE order_purchase_timestamp >= '2017-10-01'
  AND order_purchase_timestamp < '2018-01-01';

/* 7. Count how many sellers are located in the state of 'SP'. */
SELECT COUNT(*) AS seller_count
FROM olist_sellers_dataset
WHERE seller_state = 'SP';

/* 8. List all review scores equal to 5. */
SELECT *
FROM olist_order_reviews_dataset
WHERE review_score = 5;

/* 9. Find the top 10 most expensive item purchases by price. */
SELECT *
FROM olist_order_items_dataset
ORDER BY price DESC
LIMIT 10;

/* 10. Find all customers living in the city of 'rio de janeiro'. */
SELECT *
FROM olist_customers_dataset
WHERE LOWER(customer_city) = 'rio de janeiro';

/* 11. List all products that do not have a category assigned. */
SELECT *
FROM olist_products_dataset
WHERE product_category_name IS NULL;

/* 12. Calculate the total number of items ordered across the entire dataset. */
SELECT COUNT(*) AS total_items
FROM olist_order_items_dataset;

/* 13. Retrieve orders where the freight value was higher than the item price. */
SELECT *
FROM olist_order_items_dataset
WHERE freight_value > price;

/* 14. Find all orders where payment_installments is greater than or equal to 10. */
SELECT DISTINCT order_id
FROM olist_order_payments_dataset
WHERE payment_installments >= 10;

/* 15. Count the total number of unique customers versus order records. */
SELECT
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    COUNT(customer_id) AS customer_records
FROM olist_customers_dataset;

/* 16. Get all orders that were canceled. */
SELECT *
FROM olist_orders_dataset
WHERE order_status = 'canceled';

/* 17. Find the average review score across all reviews. */
SELECT AVG(review_score) AS average_review_score
FROM olist_order_reviews_dataset;

/* 18. List all products with more than 5 photos. */
SELECT *
FROM olist_products_dataset
WHERE product_photos_qty > 5;

/* 19. Retrieve all orders where delivery took place after the estimated delivery date. */
SELECT *
FROM olist_orders_dataset
WHERE order_delivered_customer_date > order_estimated_delivery_date;

/* 20. Find all sellers located in either 'SP', 'RJ', or 'MG'. */
SELECT *
FROM olist_sellers_dataset
WHERE seller_state IN ('SP', 'RJ', 'MG');

-- phase 2: aggregations & grouping

/* 21. Calculate the total revenue generated from items. */
SELECT SUM(price) AS total_revenue
FROM olist_order_items_dataset;

/* 22. Calculate total freight fees collected across all orders. */
SELECT SUM(freight_value) AS total_freight
FROM olist_order_items_dataset;

/* 23. Find the total order count per order_status. */
SELECT
    order_status,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY order_status;

/* 24. Count how many unique sellers sold at least one item. */
SELECT COUNT(DISTINCT seller_id) AS unique_sellers
FROM olist_order_items_dataset;

/* 25. Find the average order payment value by payment_type. */
SELECT
    payment_type,
    AVG(payment_value) AS average_payment_value
FROM olist_order_payments_dataset
GROUP BY payment_type;

/* 26. Get the top 5 product categories by total items sold using an INNER JOIN. */
SELECT
    p.product_category_name,
    COUNT(*) AS total_items_sold
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC
LIMIT 5;

/* 27. Count the total number of orders placed in each customer state using a LEFT JOIN. */
SELECT
    c.customer_state,
    COUNT(o.order_id) AS order_count
FROM olist_customers_dataset c
LEFT JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY order_count DESC;

/* 28. Find the average item price for each product category using a LEFT JOIN. */
SELECT
    p.product_category_name,
    AVG(i.price) AS average_price
FROM olist_products_dataset p
LEFT JOIN olist_order_items_dataset i
    ON p.product_id = i.product_id
GROUP BY p.product_category_name;

/* 29. Determine the maximum number of items included in a single order. */
SELECT MAX(item_count) AS max_items_in_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS item_count
    FROM olist_order_items_dataset
    GROUP BY order_id
) AS order_items;

/* 30. Group orders by purchase month and calculate total sales per month using an INNER JOIN. */
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS purchase_month,
    SUM(i.price) AS total_sales
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY purchase_month
ORDER BY purchase_month;

/* 31. Calculate the average review score per seller with a minimum of 10 reviews using LEFT JOINs. */
SELECT
    s.seller_id,
    AVG(r.review_score) AS average_review_score,
    COUNT(r.review_id) AS review_count
FROM olist_sellers_dataset s
LEFT JOIN olist_order_items_dataset i
    ON s.seller_id = i.seller_id
LEFT JOIN olist_order_reviews_dataset r
    ON i.order_id = r.order_id
GROUP BY s.seller_id
HAVING COUNT(r.review_id) >= 10
ORDER BY average_review_score DESC;

/* 32. Find the total number of customers per city, ordered from highest to lowest. */
SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS customer_count
FROM olist_customers_dataset
GROUP BY customer_city
ORDER BY customer_count DESC;

/* 33. Find product categories where the average product weight is above 2,000 grams. */
SELECT
    product_category_name,
    AVG(product_weight_g) AS average_weight
FROM olist_products_dataset
GROUP BY product_category_name
HAVING AVG(product_weight_g) > 2000;

/* 34. Calculate the average delivery duration in days for delivered orders using an INNER JOIN. */
SELECT
    AVG(
        TIMESTAMPDIFF(
            DAY,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        )
    ) AS average_delivery_days
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL;

/* 35. Find total revenue generated per seller and display the top 10 sellers using a RIGHT JOIN. */
SELECT
    s.seller_id,
    COALESCE(SUM(i.price), 0) AS total_revenue
FROM olist_order_items_dataset i
RIGHT JOIN olist_sellers_dataset s
    ON i.seller_id = s.seller_id
GROUP BY s.seller_id
ORDER BY total_revenue DESC
LIMIT 10;

/* 36. Calculate the distribution of payment installments. */
SELECT
    payment_installments,
    COUNT(*) AS payment_count
FROM olist_order_payments_dataset
GROUP BY payment_installments
ORDER BY payment_installments;

/* 37. Count the number of reviews that contain comments. */
SELECT COUNT(*) AS reviews_with_comments
FROM olist_order_reviews_dataset
WHERE review_comment_message IS NOT NULL
  AND TRIM(review_comment_message) <> '';

/* 38. Find cities with more than 1,000 unique customers. */
SELECT
    customer_city,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_city
HAVING COUNT(DISTINCT customer_unique_id) > 1000
ORDER BY unique_customers DESC;

/* 39. Calculate the average freight cost per customer state using an INNER JOIN. */
SELECT
    c.customer_state,
    AVG(i.freight_value) AS average_freight_cost
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY c.customer_state
ORDER BY average_freight_cost DESC;

/* 40. Find the total count of orders placed on each day of the week from Sunday to Saturday. */
SELECT
    DAYNAME(order_purchase_timestamp) AS day_of_week,
    COUNT(*) AS order_count
FROM olist_orders_dataset
GROUP BY
    DAYOFWEEK(order_purchase_timestamp),
    DAYNAME(order_purchase_timestamp)
ORDER BY DAYOFWEEK(order_purchase_timestamp);

-- phase 3: multi-table joins & complex filtering

/* 41. Join olist_orders_dataset with olist_customers_dataset to get customer state for each order using an INNER JOIN. */
SELECT
    o.order_id,
    o.customer_id,
    c.customer_state
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id;

/* 42. Join olist_order_items_dataset with olist_products_dataset and product_category_name_translation to display English category names using multiple INNER JOINs and a LEFT JOIN. */
SELECT
    i.order_id,
    i.product_id,
    i.price,
    p.product_category_name,
    t.product_category_name_english
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name;

/* 43. Find the total revenue contributed by each English product category using INNER JOINs. */
SELECT
    t.product_category_name_english,
    SUM(i.price) AS total_revenue
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
INNER JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY total_revenue DESC;

/* 44. Find orders where the customer and seller are located in the same state using multiple INNER JOINs. */
SELECT DISTINCT
    o.order_id,
    c.customer_state,
    s.seller_state
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
INNER JOIN olist_sellers_dataset s
    ON i.seller_id = s.seller_id
WHERE c.customer_state = s.seller_state;

/* 45. List products that have never been purchased using a LEFT JOIN. */
SELECT
    p.product_id,
    p.product_category_name
FROM olist_products_dataset p
LEFT JOIN olist_order_items_dataset i
    ON p.product_id = i.product_id
WHERE i.product_id IS NULL;

/* 46. Retrieve customer city, order ID, product category, and price for all orders placed in 2018 using multiple INNER JOINs and a LEFT JOIN. */
SELECT
    c.customer_city,
    o.order_id,
    t.product_category_name_english,
    i.price
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE o.order_purchase_timestamp >= '2018-01-01'
  AND o.order_purchase_timestamp < '2019-01-01';

/* 47. Identify orders paid using multiple payment methods using GROUP BY and INNER JOIN logic. */
SELECT
    o.order_id,
    COUNT(DISTINCT p.payment_type) AS payment_method_count
FROM olist_orders_dataset o
INNER JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id
GROUP BY o.order_id
HAVING COUNT(DISTINCT p.payment_type) > 1;

/* 48. Find the average review score for each English product category using multiple INNER JOINs. */
SELECT
    t.product_category_name_english,
    AVG(r.review_score) AS average_review_score
FROM olist_order_reviews_dataset r
INNER JOIN olist_order_items_dataset i
    ON r.order_id = i.order_id
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
INNER JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY average_review_score DESC;

/* 49. Identify sellers who have sold products across more than 5 distinct product categories using INNER JOINs. */
SELECT
    i.seller_id,
    COUNT(DISTINCT p.product_category_name) AS category_count
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
GROUP BY i.seller_id
HAVING COUNT(DISTINCT p.product_category_name) > 5
ORDER BY category_count DESC;

/* 50. Calculate the total spent per unique customer across their lifetime using multiple INNER JOINs. */
SELECT
    c.customer_unique_id,
    SUM(i.price + i.freight_value) AS lifetime_spend
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY c.customer_unique_id
ORDER BY lifetime_spend DESC;

/* 51. Find orders where actual delivery time exceeded estimated delivery time by more than 7 days. */
SELECT
    order_id,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    DATEDIFF(
        order_delivered_customer_date,
        order_estimated_delivery_date
    ) AS delay_days
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL
  AND order_delivered_customer_date >
      DATE_ADD(order_estimated_delivery_date, INTERVAL 7 DAY);

/* 52. Group sales revenue by seller state versus buyer state using multiple INNER JOINs. */
SELECT
    s.seller_state,
    c.customer_state,
    SUM(i.price) AS total_revenue
FROM olist_order_items_dataset i
INNER JOIN olist_sellers_dataset s
    ON i.seller_id = s.seller_id
INNER JOIN olist_orders_dataset o
    ON i.order_id = o.order_id
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY
    s.seller_state,
    c.customer_state
ORDER BY
    s.seller_state,
    c.customer_state;

/* 53. List the top 3 highest revenue-generating products in the 'bed_bath_table' category using INNER JOINs. */
SELECT
    i.product_id,
    SUM(i.price) AS total_revenue
FROM olist_order_items_dataset i
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
WHERE p.product_category_name = 'bed_bath_table'
GROUP BY i.product_id
ORDER BY total_revenue DESC
LIMIT 3;

/* 54. Calculate the average delivery time delay for each customer state using INNER JOINs. */
SELECT
    c.customer_state,
    AVG(
        DATEDIFF(
            o.order_delivered_customer_date,
            o.order_estimated_delivery_date
        )
    ) AS average_delay_days
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delay_days DESC;

/* 55. Find all customers who bought items from sellers in a different state using multiple INNER JOINs. */
SELECT DISTINCT
    c.customer_unique_id,
    c.customer_state,
    s.seller_state
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
INNER JOIN olist_sellers_dataset s
    ON i.seller_id = s.seller_id
WHERE c.customer_state <> s.seller_state;

/* 56. Find the proportion of total payment value that came from credit card payments using an INNER JOIN. */
SELECT
    100.0 * SUM(
        CASE
            WHEN p.payment_type = 'credit_card'
            THEN p.payment_value
            ELSE 0
        END
    ) / SUM(p.payment_value) AS credit_card_percentage
FROM olist_orders_dataset o
INNER JOIN olist_order_payments_dataset p
    ON o.order_id = p.order_id;

/* 57. Retrieve all orders with a 1-star review alongside their product categories and seller cities using multiple INNER JOINs and a LEFT JOIN. */
SELECT
    r.order_id,
    r.review_score,
    t.product_category_name_english,
    s.seller_city
FROM olist_order_reviews_dataset r
INNER JOIN olist_order_items_dataset i
    ON r.order_id = i.order_id
INNER JOIN olist_products_dataset p
    ON i.product_id = p.product_id
INNER JOIN olist_sellers_dataset s
    ON i.seller_id = s.seller_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
WHERE r.review_score = 1;

/* 58. Calculate total sales revenue for orders delivered faster than the estimated date versus orders delivered late using an INNER JOIN. */
SELECT
    CASE
        WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date
            THEN 'early_or_on_time'
        ELSE 'late'
    END AS delivery_status,
    SUM(i.price) AS total_revenue
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;

/* 59. Identify orders containing products from more than 2 distinct sellers using a SELF JOIN. */
SELECT
    i1.order_id,
    COUNT(DISTINCT i1.seller_id) AS seller_count
FROM olist_order_items_dataset i1
INNER JOIN olist_order_items_dataset i2
    ON i1.order_id = i2.order_id
GROUP BY i1.order_id
HAVING COUNT(DISTINCT i1.seller_id) > 2;

/* 60. Calculate the correlation between freight cost percentage of order total and customer review scores using multiple INNER JOINs. */
WITH order_data AS (
    SELECT
        o.order_id,
        SUM(i.price + i.freight_value) AS order_total,
        SUM(i.freight_value) AS freight_total,
        AVG(r.review_score) AS review_score
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    INNER JOIN olist_order_reviews_dataset r
        ON o.order_id = r.order_id
    GROUP BY o.order_id
),
data AS (
    SELECT
        freight_total / NULLIF(order_total, 0) AS freight_percentage,
        review_score
    FROM order_data
)
SELECT
    (
        COUNT(*) * SUM(freight_percentage * review_score)
        - SUM(freight_percentage) * SUM(review_score)
    )
    /
    NULLIF(
        SQRT(
            (
                COUNT(*) * SUM(freight_percentage * freight_percentage)
                - POW(SUM(freight_percentage), 2)
            )
            *
            (
                COUNT(*) * SUM(review_score * review_score)
                - POW(SUM(review_score), 2)
            )
        ),
        0
    ) AS correlation
FROM data;

-- phase 4: subqueries, ctes & advanced sql logic

/* 61. Find customers who spent more than the overall average customer spend using a subquery. */
WITH customer_spend AS (
    SELECT
        c.customer_unique_id,
        SUM(i.price + i.freight_value) AS total_spend
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY c.customer_unique_id
)
SELECT *
FROM customer_spend
WHERE total_spend > (
    SELECT AVG(total_spend)
    FROM customer_spend
);

/* 62. Find product categories where the average price is higher than the overall average price of all items using a subquery. */
SELECT
    p.product_category_name,
    AVG(i.price) AS average_price
FROM olist_products_dataset p
INNER JOIN olist_order_items_dataset i
    ON p.product_id = i.product_id
GROUP BY p.product_category_name
HAVING AVG(i.price) > (
    SELECT AVG(price)
    FROM olist_order_items_dataset
);

/* 63. Calculate monthly revenue growth rate year-over-year using a CTE. */
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
        SUM(i.price) AS revenue
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY month
)
SELECT
    month,
    revenue,
    LAG(revenue, 12) OVER (
        ORDER BY month
    ) AS previous_year_revenue,
    100 * (
        revenue - LAG(revenue, 12) OVER (ORDER BY month)
    ) / NULLIF(
        LAG(revenue, 12) OVER (ORDER BY month),
        0
    ) AS yoy_growth_percentage
FROM monthly_revenue
ORDER BY month;

/* 64. Find users who made their second purchase within 30 days of their first purchase using ROW_NUMBER(). */
WITH purchases AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        o.order_purchase_timestamp,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp
        ) AS purchase_number
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
),
first_second_purchase AS (
    SELECT
        customer_unique_id,
        MAX(
            CASE
                WHEN purchase_number = 1
                THEN order_purchase_timestamp
            END
        ) AS first_purchase,
        MAX(
            CASE
                WHEN purchase_number = 2
                THEN order_purchase_timestamp
            END
        ) AS second_purchase
    FROM purchases
    GROUP BY customer_unique_id
)
SELECT
    customer_unique_id,
    first_purchase,
    second_purchase,
    DATEDIFF(second_purchase, first_purchase) AS days_between
FROM first_second_purchase
WHERE second_purchase IS NOT NULL
  AND second_purchase <= DATE_ADD(
      first_purchase,
      INTERVAL 30 DAY
  );

/* 65. Identify sellers whose average review score is below the platform-wide average review score. */
WITH seller_reviews AS (
    SELECT
        i.seller_id,
        AVG(r.review_score) AS seller_average_score
    FROM olist_order_items_dataset i
    INNER JOIN olist_order_reviews_dataset r
        ON i.order_id = r.order_id
    GROUP BY i.seller_id
)
SELECT *
FROM seller_reviews
WHERE seller_average_score < (
    SELECT AVG(review_score)
    FROM olist_order_reviews_dataset
);

/* 66. Find the most popular product category in each Brazilian state using ROW_NUMBER(). */
WITH category_sales AS (
    SELECT
        c.customer_state,
        p.product_category_name,
        COUNT(*) AS items_sold
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    INNER JOIN olist_products_dataset p
        ON i.product_id = p.product_id
    GROUP BY
        c.customer_state,
        p.product_category_name
),
ranked_categories AS (
    SELECT
        customer_state,
        product_category_name,
        items_sold,
        ROW_NUMBER() OVER (
            PARTITION BY customer_state
            ORDER BY items_sold DESC
        ) AS category_rank
    FROM category_sales
)
SELECT *
FROM ranked_categories
WHERE category_rank = 1;

/* 67. List customers who placed an order but never submitted a review using NOT EXISTS. */
SELECT DISTINCT
    c.customer_unique_id
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
WHERE NOT EXISTS (
    SELECT 1
    FROM olist_order_reviews_dataset r
    WHERE r.order_id = o.order_id
);

/* 68. Find the percentage of customers who are repeat buyers using a CTE. */
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS order_count
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    100.0 * SUM(
        CASE
            WHEN order_count > 1 THEN 1
            ELSE 0
        END
    ) / COUNT(*) AS repeat_customer_percentage
FROM customer_orders;

/* 69. Calculate the seller churn rate for sellers active in 2017 but inactive in 2018 using a CTE. */
WITH seller_activity AS (
    SELECT
        i.seller_id,
        MAX(
            CASE
                WHEN o.order_purchase_timestamp >= '2017-01-01'
                 AND o.order_purchase_timestamp < '2018-01-01'
                THEN 1
                ELSE 0
            END
        ) AS active_2017,
        MAX(
            CASE
                WHEN o.order_purchase_timestamp >= '2018-01-01'
                 AND o.order_purchase_timestamp < '2019-01-01'
                THEN 1
                ELSE 0
            END
        ) AS active_2018
    FROM olist_order_items_dataset i
    INNER JOIN olist_orders_dataset o
        ON i.order_id = o.order_id
    GROUP BY i.seller_id
)
SELECT
    100.0 * SUM(
        CASE
            WHEN active_2017 = 1
             AND active_2018 = 0
            THEN 1
            ELSE 0
        END
    ) / NULLIF(
        SUM(
            CASE
                WHEN active_2017 = 1 THEN 1
                ELSE 0
            END
        ),
        0
    ) AS seller_churn_rate
FROM seller_activity;

/* 70. Isolate orders with late shipping and calculate the total lost revenue using a CTE. */
WITH late_shipping AS (
    SELECT
        o.order_id
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    WHERE i.shipping_limit_date < o.order_delivered_carrier_date
)
SELECT
    SUM(i.price + i.freight_value) AS lost_revenue
FROM late_shipping l
INNER JOIN olist_order_items_dataset i
    ON l.order_id = i.order_id;

/* 71. Calculate the average order value per state using a CTE. */
WITH order_values AS (
    SELECT
        o.order_id,
        c.customer_state,
        SUM(i.price + i.freight_value) AS order_value
    FROM olist_orders_dataset o
    INNER JOIN olist_customers_dataset c
        ON o.customer_id = c.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY
        o.order_id,
        c.customer_state
)
SELECT
    customer_state,
    AVG(order_value) AS average_order_value
FROM order_values
GROUP BY customer_state;

/* 72. Find the product category with the highest percentage of 1-star review ratings using a CTE. */
WITH category_reviews AS (
    SELECT
        p.product_category_name,
        COUNT(*) AS total_reviews,
        SUM(
            CASE
                WHEN r.review_score = 1 THEN 1
                ELSE 0
            END
        ) AS one_star_reviews
    FROM olist_order_reviews_dataset r
    INNER JOIN olist_order_items_dataset i
        ON r.order_id = i.order_id
    INNER JOIN olist_products_dataset p
        ON i.product_id = p.product_id
    GROUP BY p.product_category_name
)
SELECT
    product_category_name,
    100.0 * one_star_reviews / total_reviews AS one_star_percentage
FROM category_reviews
ORDER BY one_star_percentage DESC
LIMIT 1;

/* 73. Identify orders where the payment total does not match item prices plus freight using CTEs. */
WITH item_totals AS (
    SELECT
        order_id,
        SUM(price + freight_value) AS item_total
    FROM olist_order_items_dataset
    GROUP BY order_id
),
payment_totals AS (
    SELECT
        order_id,
        SUM(payment_value) AS payment_total
    FROM olist_order_payments_dataset
    GROUP BY order_id
)
SELECT
    i.order_id,
    i.item_total,
    p.payment_total,
    p.payment_total - i.item_total AS difference
FROM item_totals i
INNER JOIN payment_totals p
    ON i.order_id = p.order_id
WHERE ABS(p.payment_total - i.item_total) > 0.01;

/* 74. Find sellers whose sales volume puts them in the top 5% of all sellers using PERCENT_RANK(). */
WITH seller_sales AS (
    SELECT
        seller_id,
        SUM(price) AS total_sales
    FROM olist_order_items_dataset
    GROUP BY seller_id
),
ranked_sellers AS (
    SELECT
        seller_id,
        total_sales,
        PERCENT_RANK() OVER (
            ORDER BY total_sales DESC
        ) AS percentile_rank
    FROM seller_sales
)
SELECT *
FROM ranked_sellers
WHERE percentile_rank <= 0.05
ORDER BY total_sales DESC;

/* 75. Build an RFM segmentation query for all unique customers using CTEs and NTILE(). */
WITH customer_rfm AS (
    SELECT
        c.customer_unique_id,
        DATEDIFF(
            '2018-10-01',
            MAX(DATE(o.order_purchase_timestamp))
        ) AS recency,
        COUNT(DISTINCT o.order_id) AS frequency,
        SUM(i.price + i.freight_value) AS monetary
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY c.customer_unique_id
),
rfm_scores AS (
    SELECT
        *,
        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS r_score,
        NTILE(5) OVER (
            ORDER BY frequency
        ) AS f_score,
        NTILE(5) OVER (
            ORDER BY monetary
        ) AS m_score
    FROM customer_rfm
)
SELECT
    *,
    CONCAT(r_score, f_score, m_score) AS rfm_score
FROM rfm_scores;

/* 76. Calculate the percentage of orders delivered on time per seller using a CTE. */
WITH seller_orders AS (
    SELECT DISTINCT
        i.seller_id,
        o.order_id,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date
    FROM olist_order_items_dataset i
    INNER JOIN olist_orders_dataset o
        ON i.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
)
SELECT
    seller_id,
    100.0 * SUM(
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
            THEN 1
            ELSE 0
        END
    ) / COUNT(*) AS on_time_percentage
FROM seller_orders
GROUP BY seller_id;

/* 77. Find the top 3 cities by total spend for each Brazilian state using DENSE_RANK(). */
WITH city_spend AS (
    SELECT
        c.customer_state,
        c.customer_city,
        SUM(i.price + i.freight_value) AS total_spend
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY
        c.customer_state,
        c.customer_city
),
ranked_cities AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY customer_state
            ORDER BY total_spend DESC
        ) AS city_rank
    FROM city_spend
)
SELECT *
FROM ranked_cities
WHERE city_rank <= 3;

/* 78. List products that are frequently bought together in the same order using a SELF JOIN. */
SELECT
    a.product_id AS product_1,
    b.product_id AS product_2,
    COUNT(*) AS times_bought_together
FROM olist_order_items_dataset a
INNER JOIN olist_order_items_dataset b
    ON a.order_id = b.order_id
   AND a.product_id < b.product_id
GROUP BY
    a.product_id,
    b.product_id
ORDER BY times_bought_together DESC;

/* 79. Calculate the monthly active sellers count using an INNER JOIN. */
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS month,
    COUNT(DISTINCT i.seller_id) AS active_sellers
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY month
ORDER BY month;

/* 80. Calculate the conversion time from order purchase to approval in hours using a CTE. */
WITH approval_time AS (
    SELECT
        order_id,
        order_purchase_timestamp,
        order_approved_at,
        TIMESTAMPDIFF(
            MINUTE,
            order_purchase_timestamp,
            order_approved_at
        ) / 60.0 AS approval_time_hours
    FROM olist_orders_dataset
    WHERE order_approved_at IS NOT NULL
)
SELECT *
FROM approval_time
ORDER BY approval_time_hours;

-- phase 5: window functions, cohort analysis & advanced data engineering

/* 81. Rank sellers within each state based on total revenue using DENSE_RANK(). */
WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller_state,
        SUM(i.price) AS total_revenue
    FROM olist_sellers_dataset s
    INNER JOIN olist_order_items_dataset i
        ON s.seller_id = i.seller_id
    GROUP BY
        s.seller_id,
        s.seller_state
)
SELECT
    seller_id,
    seller_state,
    total_revenue,
    DENSE_RANK() OVER (
        PARTITION BY seller_state
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM seller_revenue;

/* 82. Calculate a 7-day rolling average of daily total order counts using ROWS BETWEEN. */
WITH daily_orders AS (
    SELECT
        DATE(order_purchase_timestamp) AS order_date,
        COUNT(*) AS order_count
    FROM olist_orders_dataset
    GROUP BY DATE(order_purchase_timestamp)
)
SELECT
    order_date,
    order_count,
    AVG(order_count) OVER (
        ORDER BY order_date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS rolling_7_day_average
FROM daily_orders
ORDER BY order_date;

/* 83. Compute the time gap in days between consecutive purchases for repeat customers using LAG(). */
WITH customer_purchases AS (
    SELECT
        c.customer_unique_id,
        o.order_id,
        DATE(o.order_purchase_timestamp) AS purchase_date,
        LAG(
            DATE(o.order_purchase_timestamp)
        ) OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp
        ) AS previous_purchase_date
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
)
SELECT
    customer_unique_id,
    order_id,
    purchase_date,
    previous_purchase_date,
    DATEDIFF(
        purchase_date,
        previous_purchase_date
    ) AS gap_days
FROM customer_purchases
WHERE previous_purchase_date IS NOT NULL;

/* 84. Partition customers into spend quartiles from 1 to 4 using NTILE(4). */
WITH customer_spend AS (
    SELECT
        c.customer_unique_id,
        SUM(i.price + i.freight_value) AS total_spend
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY c.customer_unique_id
)
SELECT
    customer_unique_id,
    total_spend,
    NTILE(4) OVER (
        ORDER BY total_spend
    ) AS spend_quartile
FROM customer_spend;

/* 85. Calculate cumulative platform revenue day by day across 2017 and 2018 using SUM() OVER(). */
WITH daily_revenue AS (
    SELECT
        DATE(o.order_purchase_timestamp) AS order_date,
        SUM(i.price) AS daily_revenue
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    WHERE o.order_purchase_timestamp >= '2017-01-01'
      AND o.order_purchase_timestamp < '2019-01-01'
    GROUP BY DATE(o.order_purchase_timestamp)
)
SELECT
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (
        ORDER BY order_date
    ) AS cumulative_revenue
FROM daily_revenue
ORDER BY order_date;

/* 86. Build a monthly cohort retention matrix tracking customer activity from months 0 to 6. 
CUSTOMERS
    ↓
JOIN ORDERS
    ↓
GROUP BY CUSTOMER + ACTIVITY MONTH
    ↓
FIND FIRST PURCHASE / COHORT MONTH
    ↓
customer_activity
    ↓
CALCULATE MONTH DIFFERENCE
    ↓
cohort_data
    ↓
GROUP BY COHORT MONTH
    ↓
COUNT DISTINCT CUSTOMERS
    ↓
MONTH 0, 1, 2, 3, 4, 5, 6
    ↓
ORDER BY COHORT
    ↓
FINAL COHORT TABLE

WHY? COHORT!
Customer Retention, Customer Churn, roduct/Business Performance, Marketing Effectiveness, Customer Lifetime Value
*/

WITH customer_activity AS (
    SELECT
        c.customer_unique_id,
        DATE_FORMAT(
            MIN(o.order_purchase_timestamp),
            '%Y-%m-01'
        ) AS cohort_month,
        DATE_FORMAT(
            o.order_purchase_timestamp,
            '%Y-%m-01'
        ) AS activity_month
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_unique_id,
        DATE_FORMAT(
            o.order_purchase_timestamp,
            '%Y-%m-01'
        )
),
cohort_data AS (
    SELECT
        customer_unique_id,
        cohort_month,
        activity_month,
        TIMESTAMPDIFF(
            MONTH,
            cohort_month,
            activity_month
        ) AS month_number
    FROM customer_activity
)
SELECT
    cohort_month,
    COUNT(DISTINCT CASE
        WHEN month_number = 0
        THEN customer_unique_id
    END) AS month_0,
    COUNT(DISTINCT CASE
        WHEN month_number = 1
        THEN customer_unique_id
    END) AS month_1,
    COUNT(DISTINCT CASE
        WHEN month_number = 2
        THEN customer_unique_id
    END) AS month_2,
    COUNT(DISTINCT CASE
        WHEN month_number = 3
        THEN customer_unique_id
    END) AS month_3,
    COUNT(DISTINCT CASE
        WHEN month_number = 4
        THEN customer_unique_id
    END) AS month_4,
    COUNT(DISTINCT CASE
        WHEN month_number = 5
        THEN customer_unique_id
    END) AS month_5,
    COUNT(DISTINCT CASE
        WHEN month_number = 6
        THEN customer_unique_id
    END) AS month_6
FROM cohort_data
GROUP BY cohort_month
ORDER BY cohort_month;

/* 87. Find the second most expensive item purchased within each order without using LIMIT. */
WITH ranked_items AS (
    SELECT
        order_id,
        order_item_id,
        product_id,
        price,
        DENSE_RANK() OVER (
            PARTITION BY order_id
            ORDER BY price DESC
        ) AS price_rank
    FROM olist_order_items_dataset
)
SELECT
    order_id,
    order_item_id,
    product_id,
    price
FROM ranked_items
WHERE price_rank = 2;

/* 88. Calculate month-over-month revenue growth percentage using LAG(). */
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(
            o.order_purchase_timestamp,
            '%Y-%m'
        ) AS month,
        SUM(i.price) AS revenue
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    GROUP BY month
),
revenue_with_previous AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    previous_month_revenue,
    100 * (
        revenue - previous_month_revenue
    ) / NULLIF(previous_month_revenue, 0) AS mom_growth_percentage
FROM revenue_with_previous
ORDER BY month;

/* 89. Identify consecutive days where a seller logged at least one sale using the gaps and islands technique. */
WITH seller_days AS (
    SELECT DISTINCT
        i.seller_id,
        DATE(o.order_purchase_timestamp) AS sale_date
    FROM olist_order_items_dataset i
    INNER JOIN olist_orders_dataset o
        ON i.order_id = o.order_id
),
numbered_days AS (
    SELECT
        seller_id,
        sale_date,
        ROW_NUMBER() OVER (
            PARTITION BY seller_id
            ORDER BY sale_date
        ) AS row_num
    FROM seller_days
),
islands AS (
    SELECT
        seller_id,
        sale_date,
        DATE_SUB(
            sale_date,
            INTERVAL row_num DAY
        ) AS island_group
    FROM numbered_days
)
SELECT
    seller_id,
    MIN(sale_date) AS start_date,
    MAX(sale_date) AS end_date,
    COUNT(*) AS consecutive_days
FROM islands
GROUP BY
    seller_id,
    island_group
ORDER BY
    seller_id,
    start_date;

/* 90. Assign a sequential order number to each purchase made by a unique customer over time using ROW_NUMBER(). */
SELECT
    c.customer_unique_id,
    o.order_id,
    o.order_purchase_timestamp,
    ROW_NUMBER() OVER (
        PARTITION BY c.customer_unique_id
        ORDER BY o.order_purchase_timestamp
    ) AS purchase_number
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id;

/* 91. Calculate the moving average review score for products over a 30-day window. */
WITH product_reviews AS (
    SELECT
        i.product_id,
        DATE(r.review_creation_date) AS review_date,
        r.review_score
    FROM olist_order_reviews_dataset r
    INNER JOIN olist_order_items_dataset i
        ON r.order_id = i.order_id
)
SELECT
    product_id,
    review_date,
    review_score,
    AVG(review_score) OVER (
        PARTITION BY product_id
        ORDER BY review_date
        RANGE BETWEEN INTERVAL 29 DAY PRECEDING
        AND CURRENT ROW
    ) AS moving_average_30_day
FROM product_reviews
ORDER BY
    product_id,
    review_date;

/* 92. Create a cross-tab showing monthly revenue for the top 5 product categories using CASE WHEN aggregation. */
WITH category_revenue AS (
    SELECT
        p.product_category_name,
        SUM(i.price) AS total_revenue
    FROM olist_order_items_dataset i
    INNER JOIN olist_products_dataset p
        ON i.product_id = p.product_id
    GROUP BY p.product_category_name
),
top_categories AS (
    SELECT
        product_category_name
    FROM category_revenue
    ORDER BY total_revenue DESC
    LIMIT 5
),
monthly_category_revenue AS (
    SELECT
        DATE_FORMAT(
            o.order_purchase_timestamp,
            '%Y-%m'
        ) AS month,
        p.product_category_name,
        SUM(i.price) AS revenue
    FROM olist_orders_dataset o
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    INNER JOIN olist_products_dataset p
        ON i.product_id = p.product_id
    INNER JOIN top_categories t
        ON p.product_category_name = t.product_category_name
    GROUP BY
        month,
        p.product_category_name
)
SELECT
    month,
    SUM(
        CASE
            WHEN product_category_name = (
                SELECT product_category_name
                FROM top_categories
                LIMIT 1 OFFSET 0
            )
            THEN revenue
            ELSE 0
        END
    ) AS category_1_revenue,
    SUM(
        CASE
            WHEN product_category_name = (
                SELECT product_category_name
                FROM top_categories
                LIMIT 1 OFFSET 1
            )
            THEN revenue
            ELSE 0
        END
    ) AS category_2_revenue,
    SUM(
        CASE
            WHEN product_category_name = (
                SELECT product_category_name
                FROM top_categories
                LIMIT 1 OFFSET 2
            )
            THEN revenue
            ELSE 0
        END
    ) AS category_3_revenue,
    SUM(
        CASE
            WHEN product_category_name = (
                SELECT product_category_name
                FROM top_categories
                LIMIT 1 OFFSET 3
            )
            THEN revenue
            ELSE 0
        END
    ) AS category_4_revenue,
    SUM(
        CASE
            WHEN product_category_name = (
                SELECT product_category_name
                FROM top_categories
                LIMIT 1 OFFSET 4
            )
            THEN revenue
            ELSE 0
        END
    ) AS category_5_revenue
FROM monthly_category_revenue
GROUP BY month
ORDER BY month;

/* 93. Compute the percentile rank of sellers based on delivery speed using PERCENT_RANK(). */
WITH seller_delivery AS (
    SELECT
        i.seller_id,
        AVG(
            TIMESTAMPDIFF(
                HOUR,
                o.order_purchase_timestamp,
                o.order_delivered_customer_date
            )
        ) AS average_delivery_hours
    FROM olist_order_items_dataset i
    INNER JOIN olist_orders_dataset o
        ON i.order_id = o.order_id
    WHERE o.order_delivered_customer_date IS NOT NULL
    GROUP BY i.seller_id
)
SELECT
    seller_id,
    average_delivery_hours,
    PERCENT_RANK() OVER (
        ORDER BY average_delivery_hours
    ) AS delivery_percentile
FROM seller_delivery;

/* 94. Find the first product category ever purchased by each unique customer using FIRST_VALUE(). */
WITH customer_categories AS (
    SELECT
        c.customer_unique_id,
        p.product_category_name,
        o.order_purchase_timestamp,
        FIRST_VALUE(p.product_category_name) OVER (
            PARTITION BY c.customer_unique_id
            ORDER BY o.order_purchase_timestamp
        ) AS first_category
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    INNER JOIN olist_order_items_dataset i
        ON o.order_id = i.order_id
    INNER JOIN olist_products_dataset p
        ON i.product_id = p.product_id
)
SELECT DISTINCT
    customer_unique_id,
    first_category
FROM customer_categories;

/* 95. Calculate the running total of orders placed per customer state over time using SUM() OVER(). */
WITH daily_state_orders AS (
    SELECT
        c.customer_state,
        DATE(o.order_purchase_timestamp) AS order_date,
        COUNT(*) AS order_count
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_state,
        DATE(o.order_purchase_timestamp)
)
SELECT
    customer_state,
    order_date,
    order_count,
    SUM(order_count) OVER (
        PARTITION BY customer_state
        ORDER BY order_date
    ) AS running_order_count
FROM daily_state_orders
ORDER BY
    customer_state,
    order_date;

/* 96. Detect duplicate payment transactions recorded within 5 seconds of each other. The supplied payment table has no timestamp column, so this query cannot be executed with the current schema. */
SELECT
    'payment timestamp column is required' AS message;

/* 97. Calculate the difference between a seller's revenue and the average revenue of sellers in their same state using AVG() OVER(). */
WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller_state,
        SUM(i.price) AS total_revenue
    FROM olist_sellers_dataset s
    INNER JOIN olist_order_items_dataset i
        ON s.seller_id = i.seller_id
    GROUP BY
        s.seller_id,
        s.seller_state
)
SELECT
    seller_id,
    seller_state,
    total_revenue,
    AVG(total_revenue) OVER (
        PARTITION BY seller_state
    ) AS state_average_revenue,
    total_revenue
        - AVG(total_revenue) OVER (
            PARTITION BY seller_state
        ) AS difference_from_state_average
FROM seller_revenue;

/* 98. Determine the customer churn flag as 1 if no orders were placed within 90 days after their last order. */
WITH customer_last_order AS (
    SELECT
        c.customer_unique_id,
        MAX(
            DATE(o.order_purchase_timestamp)
        ) AS last_order_date
    FROM olist_customers_dataset c
    INNER JOIN olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    customer_unique_id,
    last_order_date,
    CASE
        WHEN last_order_date < DATE_SUB(
            '2018-10-01',
            INTERVAL 90 DAY
        )
        THEN 1
        ELSE 0
    END AS churned
FROM customer_last_order;

/* 99. Analyze the logistic funnel step completion times from Purchase to Approval to Carrier to Delivery. */
SELECT
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            order_purchase_timestamp,
            order_approved_at
        ) / 60.0
    ) AS purchase_to_approval_hours,
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            order_approved_at,
            order_delivered_carrier_date
        ) / 60.0
    ) AS approval_to_carrier_hours,
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            order_delivered_carrier_date,
            order_delivered_customer_date
        ) / 60.0
    ) AS carrier_to_delivery_hours,
    AVG(
        TIMESTAMPDIFF(
            MINUTE,
            order_purchase_timestamp,
            order_delivered_customer_date
        ) / 60.0
    ) AS total_fulfillment_hours
FROM olist_orders_dataset
WHERE order_approved_at IS NOT NULL
  AND order_delivered_carrier_date IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL;

/*100 Query using a SARGable temporal range so the timestamp index can be used. */
SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    SUM(i.price) AS order_revenue
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
WHERE o.order_purchase_timestamp >= '2018-01-01'
  AND o.order_purchase_timestamp < '2018-04-01'
GROUP BY
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp
ORDER BY o.order_purchase_timestamp;

-- phase 6: views

/* 101. Create a view showing order details along with customer information. */
CREATE VIEW order_customer_details AS
SELECT
    o.order_id,
    o.order_status,
    o.order_purchase_timestamp,
    c.customer_unique_id,
    c.customer_city,
    c.customer_state
FROM olist_orders_dataset o
INNER JOIN olist_customers_dataset c
    ON o.customer_id = c.customer_id;

/* 102. Retrieve all records from the order_customer_details view. */
SELECT *
FROM order_customer_details;

/* 103. Create a view showing total revenue generated by each seller. */
CREATE VIEW seller_revenue AS
SELECT
    seller_id,
    SUM(price) AS total_revenue
FROM olist_order_items_dataset
GROUP BY seller_id;

/* 104. Retrieve the top 10 sellers by revenue from the seller_revenue view. */
SELECT *
FROM seller_revenue
ORDER BY total_revenue DESC
LIMIT 10;

/* 105. Create a view showing customer lifetime spending. */
CREATE VIEW customer_lifetime_spending AS
SELECT
    c.customer_unique_id,
    SUM(i.price + i.freight_value) AS lifetime_spend
FROM olist_customers_dataset c
INNER JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY c.customer_unique_id;

/* 106. Find customers who spent more than 1,000 using the customer_lifetime_spending view. */
SELECT *
FROM customer_lifetime_spending
WHERE lifetime_spend > 1000
ORDER BY lifetime_spend DESC;

/* 107. Create a view showing monthly revenue. */
CREATE VIEW monthly_revenue AS
SELECT
    DATE_FORMAT(
        o.order_purchase_timestamp,
        '%Y-%m'
    ) AS purchase_month,
    SUM(i.price) AS total_revenue
FROM olist_orders_dataset o
INNER JOIN olist_order_items_dataset i
    ON o.order_id = i.order_id
GROUP BY purchase_month;

/* 108. Retrieve monthly revenue from the monthly_revenue view. */
SELECT *
FROM monthly_revenue
ORDER BY purchase_month;

/* 109. Create a view showing products that have never been purchased. */
CREATE VIEW unpurchased_products AS
SELECT
    p.product_id,
    p.product_category_name
FROM olist_products_dataset p
LEFT JOIN olist_order_items_dataset i
    ON p.product_id = i.product_id
WHERE i.product_id IS NULL;

/* 110. Drop the unpurchased_products view. */
DROP VIEW IF EXISTS unpurchased_products;

/* 111. Create a stored procedure to retrieve all orders with a given status. */
/* 112. Call the procedure to retrieve delivered orders. */
CALL get_orders_by_status('delivered');

/* 113. Create a stored procedure to retrieve orders for a given customer. */
/* 114. Call the procedure to retrieve orders for a specific customer. */
CALL get_customer_orders('9ef432eb6251297304e76186b10a928d');

/* 115. Create a stored procedure to retrieve sellers from a given state. */
/* 116. Call the procedure to retrieve sellers from SP. */
CALL get_sellers_by_state('SP');

/* 117. Create a stored procedure to calculate revenue for a given seller. */
/* 118. Call the procedure to calculate revenue for a seller. */
CALL get_seller_revenue('3442f8959a84dea7ee197c632cb2df15');

/* 119. Create a stored procedure that returns the number of orders for a given customer. */
call get_customer_order_count('9ef432eb6251297304e76186b10a928d');

/* 120. Drop the get_orders_by_status stored procedure. */
DROP PROCEDURE IF EXISTS get_orders_by_status;

-- phase 8: stored functions

/* 121. Create a function that calculates the total value of an order. */
/* 122. Use the calculate_order_total function to calculate order values. */
SELECT
    order_id,
    calculate_order_total(order_id) AS order_total
FROM olist_orders_dataset
LIMIT 20;

/* 123. Create a function that calculates the number of items in an order. */
/* 124. Use the get_order_item_count function for each order. */
SELECT
    order_id,
    get_order_item_count(order_id) AS item_count
FROM olist_orders_dataset
LIMIT 20;

/* 125. Create a function that calculates delivery duration in days. */
/* 126. Use the get_delivery_days function to calculate delivery duration. */
SELECT
    order_id,
    get_delivery_days(
        order_purchase_timestamp,
        order_delivered_customer_date
    ) AS delivery_days
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL;

/* 127. Create a function that classifies an order based on its total value. */
/* 128. Use the classify_order_value function with order totals. */
SELECT
    order_id,
    calculate_order_total(order_id) AS order_total,
    classify_order_value(
        calculate_order_total(order_id)
    ) AS order_category
FROM olist_orders_dataset
LIMIT 20;

/* 129. Create a function that determines whether a delivery was late. */
/* 130. Call the is_late_delivery function to determine whether each order was delivered late. */
SELECT
    order_id,
    order_delivered_customer_date,
    order_estimated_delivery_date,
    is_late_delivery(
        order_delivered_customer_date,
        order_estimated_delivery_date
    ) AS delivery_status
FROM olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL;

/* 130. Drop the classify_order_value function. */
DROP FUNCTION IF EXISTS classify_order_value;
