create database commodity;
use commodity;

SHOW TABLES;
ALTER TABLE commodity_prices
RENAME COLUMN date TO trade_date,
RENAME COLUMN open TO open_price,
RENAME COLUMN high TO high_price,
RENAME COLUMN low TO low_price,
RENAME COLUMN close TO close_price;

ALTER TABLE commodity_prices
ADD COLUMN category VARCHAR(80),
ADD COLUMN currency VARCHAR(10);

DESCRIBE commodity_prices;

SELECT *
FROM commodity_prices
LIMIT 10;

ALTER TABLE commodity_prices
MODIFY trade_date DATE;

SELECT
    commodity,
    trade_date,
    open_price,
    high_price,
    low_price,
    close_price,
    volume,
    category,
    currency
FROM commodity_prices
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(category) AS category_values,
    COUNT(currency) AS currency_values
FROM commodity_prices;

-- Q1. Display the first 10 records from the commodity_prices table. Include all columns.
SELECT *
FROM commodity_prices
LIMIT 10;

select distinct commodity from commodity_prices;
SET SQL_SAFE_UPDATES = 0;
UPDATE commodity_prices cp
JOIN (
    SELECT 'Crude Oil' AS commodity, 'Energy' AS category
    UNION ALL
    SELECT 'Brent Crude Oil', 'Energy'
    UNION ALL
    SELECT 'Heating Oil', 'Energy'
    UNION ALL
    SELECT 'Natural Gas', 'Energy'
    UNION ALL
    SELECT 'RBOB Gasoline', 'Energy'
) c
ON cp.commodity = c.commodity
SET cp.category = c.category;
SET SQL_SAFE_UPDATES = 1;

SELECT commodity, category, COUNT(*) AS records
FROM commodity_prices
GROUP BY commodity, category
ORDER BY commodity;

SET SQL_SAFE_UPDATES = 0;

UPDATE commodity_prices
SET currency = 'USD'
WHERE category = 'Energy'
;
SET SQL_SAFE_UPDATES = 1;

-- Q2. Retrieve all records where the commodity is 'Gold'. Show only trade_date, open_price, close_price, and volume.
SELECT trade_date, open_price, close_price, volume
FROM commodity_prices
WHERE commodity = 'Gold';


-- Q3. List all unique commodity names present in the dataset. Sort them alphabetically.
SELECT DISTINCT commodity
FROM commodity_prices
ORDER BY commodity ASC;


-- Q4. Find all records where the close_price is greater than 1000 and the category is 'Metals'. Display trade_date, commodity, and close_price.
SELECT trade_date, commodity, close_price
FROM commodity_prices
WHERE close_price > 1000
  AND category = 'Metals';


-- Q5. Calculate the average close_price for each commodity. Display commodity name and average price, rounded to 2 decimal places. Sort by average price descending.
SELECT commodity,
       ROUND(AVG(close_price), 2) AS average_price
FROM commodity_prices
GROUP BY commodity
ORDER BY average_price DESC;


-- Q6. Find the maximum and minimum close_price ever recorded for each category of commodities.
SELECT category,
       MAX(close_price) AS max_close_price,
       MIN(close_price) AS min_close_price
FROM commodity_prices
GROUP BY category;


-- Q7. Count how many trading records exist for each year. Display year and record count, ordered by year.
SELECT YEAR(trade_date) AS year,
       COUNT(*) AS record_count
FROM commodity_prices
GROUP BY YEAR(trade_date)
ORDER BY year ASC;


-- Q8. Find all commodities whose average volume traded is more than 500,000. Display commodity name and average volume.
SELECT commodity,
       AVG(volume) AS average_volume
FROM commodity_prices
GROUP BY commodity
HAVING AVG(volume) > 500000;


-- Q9. Calculate the total number of distinct commodities in each category.
SELECT category,
       COUNT(DISTINCT commodity) AS commodity_count
FROM commodity_prices
GROUP BY category;


-- Q10. Retrieve all records for the year 2020. Show commodity, trade_date, open_price, and close_price.
SELECT commodity,
       trade_date,
       open_price,
       close_price
FROM commodity_prices
WHERE YEAR(trade_date) = 2020;


-- Q11. Find the month-wise average close_price for 'Crude Oil' across all years. Display year, month, and average price.
SELECT YEAR(trade_date) AS year,
       MONTH(trade_date) AS month,
       ROUND(AVG(close_price), 2) AS average_price
FROM commodity_prices
WHERE commodity = 'Crude Oil'
GROUP BY YEAR(trade_date), MONTH(trade_date)
ORDER BY year, month;


-- Q12. Identify the top 5 trading dates with the highest total volume across all commodities.
SELECT trade_date,
       SUM(volume) AS total_volume
FROM commodity_prices
GROUP BY trade_date
ORDER BY total_volume DESC
LIMIT 5;


-- Q13. Calculate the daily price range (high_price - low_price) for 'Silver' and return the top 10 most volatile days.
SELECT trade_date,
       high_price,
       low_price,
       (high_price - low_price) AS price_range
FROM commodity_prices
WHERE commodity = 'Silver'
ORDER BY price_range DESC
LIMIT 10;


-- Q14. Find the commodity that had the single highest close_price ever recorded. Display the commodity name, date, and price.
SELECT commodity,
       trade_date,
       close_price
FROM commodity_prices
WHERE close_price = (
    SELECT MAX(close_price)
    FROM commodity_prices
);


-- Q15. List all commodities whose latest close_price (most recent date) is above the overall average close_price of all commodities.
WITH latest_prices AS (
    SELECT commodity,
           close_price,
           trade_date,
           ROW_NUMBER() OVER (
               PARTITION BY commodity
               ORDER BY trade_date DESC
           ) AS rn
    FROM commodity_prices
)
SELECT commodity,
       trade_date,
       close_price
FROM latest_prices
WHERE rn = 1
  AND close_price > (
      SELECT AVG(close_price)
      FROM commodity_prices
  );


-- Q16. For each category, find the commodity with the highest average close_price. Display category, commodity, and average price.
WITH commodity_avg AS (
    SELECT category,
           commodity,
           AVG(close_price) AS average_price
    FROM commodity_prices
    GROUP BY category, commodity
),
ranked AS (
    SELECT category,
           commodity,
           average_price,
           RANK() OVER (
               PARTITION BY category
               ORDER BY average_price DESC
           ) AS rnk
    FROM commodity_avg
)
SELECT category,
       commodity,
       ROUND(average_price, 2) AS average_price
FROM ranked
WHERE rnk = 1;


-- Q17. Find all records where close_price dropped more than 5% compared to open_price on the same day. Display commodity, date, open_price, and close_price.
SELECT commodity,
       trade_date,
       open_price,
       close_price
FROM commodity_prices
WHERE open_price > 0
  AND (open_price - close_price) / open_price * 100 > 5;


-- Q18. Rank all commodities by their average close_price within each category using RANK() window function. Display category, commodity, avg_price, and rank.
WITH commodity_avg AS (
    SELECT category,
           commodity,
           AVG(close_price) AS avg_price
    FROM commodity_prices
    GROUP BY category, commodity
)
SELECT category,
       commodity,
       ROUND(avg_price, 2) AS avg_price,
       RANK() OVER (
           PARTITION BY category
           ORDER BY avg_price DESC
       ) AS commodity_rank
FROM commodity_avg;


-- Q19. Calculate a 3-month rolling average close_price for 'Gold' ordered by trade_date. Display date, close_price, and the rolling average.
SELECT trade_date,
       close_price,
       AVG(close_price) OVER (
           ORDER BY trade_date
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS rolling_average
FROM commodity_prices
WHERE commodity = 'Gold'
ORDER BY trade_date;


-- Q20. Using LAG() function, show the previous month's close_price alongside the current month for 'Wheat'. Also calculate the month-over-month price change.
SELECT trade_date,
       close_price,
       LAG(close_price, 1) OVER (
           PARTITION BY commodity
           ORDER BY trade_date
       ) AS previous_close_price,
       close_price - LAG(close_price, 1) OVER (
           PARTITION BY commodity
           ORDER BY trade_date
       ) AS price_change
FROM commodity_prices
WHERE commodity = 'Wheat'
ORDER BY trade_date;


-- QB1. Design a Market Summary Dashboard Query: For each category show total commodities, best-performing commodity, worst-performing commodity, overall average price, and total volume traded.
WITH commodity_stats AS (
    SELECT category,
           commodity,
           AVG(close_price) AS avg_price
    FROM commodity_prices
    GROUP BY category, commodity
),
ranked_stats AS (
    SELECT category,
           commodity,
           avg_price,
           RANK() OVER (
               PARTITION BY category
               ORDER BY avg_price DESC
           ) AS best_rank,
           RANK() OVER (
               PARTITION BY category
               ORDER BY avg_price ASC
           ) AS worst_rank
    FROM commodity_stats
),
category_stats AS (
    SELECT category,
           COUNT(DISTINCT commodity) AS total_commodities,
           AVG(close_price) AS overall_average_price,
           SUM(volume) AS total_volume
    FROM commodity_prices
    GROUP BY category
)
SELECT cs.category,
       cs.total_commodities,
       MAX(CASE
           WHEN rs.best_rank = 1 THEN rs.commodity
       END) AS best_performing_commodity,
       MAX(CASE
           WHEN rs.worst_rank = 1 THEN rs.commodity
       END) AS worst_performing_commodity,
       ROUND(cs.overall_average_price, 2) AS overall_average_price,
       cs.total_volume
FROM category_stats cs
JOIN ranked_stats rs
    ON cs.category = rs.category
GROUP BY cs.category,
         cs.total_commodities,
         cs.overall_average_price,
         cs.total_volume
ORDER BY cs.total_volume DESC;