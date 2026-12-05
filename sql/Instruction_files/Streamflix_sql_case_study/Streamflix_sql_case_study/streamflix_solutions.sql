-- ============================================================
-- StreamFlix Advanced SQL Case Study — Worked Solutions
-- Dialect: SQLite (uses strftime, julianday; adapt for Postgres/
-- MySQL by swapping date functions — window function syntax is
-- portable as-is).
-- Tested against streamflix_schema_and_data.sql
-- ============================================================


-- ============================================================
-- Q1. MRR trend + 3-month rolling average
-- ============================================================
WITH monthly_revenue AS (
  SELECT strftime('%Y-%m', payment_date) AS month,
         SUM(amount) AS mrr
  FROM payments
  WHERE payment_status = 'success'
  GROUP BY 1
)
SELECT
  month,
  mrr,
  ROUND(
    AVG(mrr) OVER (ORDER BY month ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),
    2
  ) AS rolling_3mo_avg_mrr
FROM monthly_revenue
ORDER BY month;


-- ============================================================
-- Q2. Cohort retention (% of cohort active in month 0-3)
-- ============================================================
-- Note: month_number = 0 will always compute to 100% retention for every
-- cohort in this dataset, because every customer has a usage_events row
-- in their signup month by construction (immediate activation is baked
-- into how the data was generated). That's expected, not a bug in this
-- query — it just means month 0 carries no analytical signal here; the
-- interesting story is in how retention_pct moves across months 1-3.
WITH cohorts AS (
  SELECT customer_id, strftime('%Y-%m', signup_date) AS cohort_month
  FROM customers
),
customer_active_months AS (
  SELECT DISTINCT customer_id, strftime('%Y-%m', month) AS active_month
  FROM usage_events
),
cohort_activity AS (
  SELECT
    c.cohort_month,
    (CAST(strftime('%Y', a.active_month || '-01') AS INT) * 12
       + CAST(strftime('%m', a.active_month || '-01') AS INT))
    -
    (CAST(strftime('%Y', c.cohort_month || '-01') AS INT) * 12
       + CAST(strftime('%m', c.cohort_month || '-01') AS INT)) AS month_number,
    a.customer_id
  FROM cohorts c
  JOIN customer_active_months a ON a.customer_id = c.customer_id
),
cohort_size AS (
  SELECT cohort_month, COUNT(*) AS num_customers
  FROM cohorts
  GROUP BY 1
)
SELECT
  ca.cohort_month,
  ca.month_number,
  COUNT(DISTINCT ca.customer_id) AS active_customers,
  cs.num_customers AS cohort_size,
  ROUND(100.0 * COUNT(DISTINCT ca.customer_id) / cs.num_customers, 1) AS retention_pct
FROM cohort_activity ca
JOIN cohort_size cs ON cs.cohort_month = ca.cohort_month
WHERE ca.month_number BETWEEN 0 AND 3
GROUP BY 1, 2
ORDER BY 1, 2;


-- ============================================================
-- Q3. LTV by acquisition channel
-- ============================================================
-- Note: this JOIN requires payment_status = 'success', so any customer
-- with zero successful payments (in this dataset: 2 customers, each with
-- exactly one payment that failed) is silently excluded rather than
-- counted as $0 LTV. That's a defensible choice for an LTV metric, but
-- it's the kind of silent row-drop worth stating explicitly rather than
-- discovering by accident — a customers-table LEFT JOIN with COALESCE(...,0)
-- would be the alternative if you wanted every customer represented.
WITH customer_revenue AS (
  SELECT
    c.customer_id,
    c.acquisition_channel,
    SUM(p.amount) AS total_revenue
  FROM customers c
  JOIN payments p
    ON p.customer_id = c.customer_id
   AND p.payment_status = 'success'
  GROUP BY 1, 2
)
SELECT
  acquisition_channel,
  COUNT(*) AS customers,
  ROUND(AVG(total_revenue), 2) AS avg_ltv,
  ROUND(SUM(total_revenue), 2) AS total_revenue
FROM customer_revenue
GROUP BY 1
ORDER BY avg_ltv DESC;


-- ============================================================
-- Q4. Early churn-risk signal: usage decline before cancellation
-- (last active month vs. 3 months prior, for churned customers)
-- ============================================================
WITH churned AS (
  SELECT customer_id, end_date
  FROM subscriptions
  WHERE status = 'cancelled'
),
usage_ranked AS (
  SELECT
    u.customer_id,
    u.month,
    u.watch_minutes,
    ROW_NUMBER() OVER (PARTITION BY u.customer_id ORDER BY u.month DESC) AS rn_from_end
  FROM usage_events u
  JOIN churned c ON c.customer_id = u.customer_id
),
last_vs_3mo_prior AS (
  SELECT
    customer_id,
    MAX(CASE WHEN rn_from_end = 1 THEN watch_minutes END) AS last_month_minutes,
    MAX(CASE WHEN rn_from_end = 3 THEN watch_minutes END) AS three_months_prior_minutes
  FROM usage_ranked
  GROUP BY customer_id
)
SELECT
  customer_id,
  three_months_prior_minutes,
  last_month_minutes,
  ROUND(
    100.0 * (last_month_minutes - three_months_prior_minutes) / NULLIF(three_months_prior_minutes, 0),
    1
  ) AS pct_change
FROM last_vs_3mo_prior
WHERE three_months_prior_minutes IS NOT NULL AND last_month_minutes IS NOT NULL
ORDER BY pct_change ASC;

-- Summary stat: average decline across all churned customers with 3+ months of history
WITH churned AS (
  SELECT customer_id FROM subscriptions WHERE status = 'cancelled'
),
usage_ranked AS (
  SELECT u.customer_id, u.watch_minutes,
         ROW_NUMBER() OVER (PARTITION BY u.customer_id ORDER BY u.month DESC) AS rn_from_end
  FROM usage_events u
  JOIN churned c ON c.customer_id = u.customer_id
),
pivoted AS (
  SELECT customer_id,
         MAX(CASE WHEN rn_from_end = 1 THEN watch_minutes END) AS last_m,
         MAX(CASE WHEN rn_from_end = 3 THEN watch_minutes END) AS prior_3m
  FROM usage_ranked
  GROUP BY customer_id
)
SELECT
  ROUND(AVG(100.0 * (last_m - prior_3m) / NULLIF(prior_3m, 0)), 1) AS avg_pct_change_before_churn,
  COUNT(*) AS customers_with_3mo_history
FROM pivoted
WHERE last_m IS NOT NULL AND prior_3m IS NOT NULL;


-- ============================================================
-- Q5. RFM segmentation
-- ============================================================
-- Same silent exclusion as Q3: the 2 customers with zero successful
-- payments have no rows here at all (Recency is undefined without a last
-- successful payment date), so segment counts below are out of 398
-- customers, not 400. Worth stating in any board-facing summary.
WITH rfm_base AS (
  SELECT
    c.customer_id,
    CAST(julianday('2025-07-01') - julianday(MAX(p.payment_date)) AS INT) AS recency_days,
    COUNT(*) AS frequency,
    SUM(p.amount) AS monetary
  FROM customers c
  JOIN payments p
    ON p.customer_id = c.customer_id
   AND p.payment_status = 'success'
  GROUP BY 1
),
rfm_scored AS (
  SELECT
    *,
    NTILE(4) OVER (ORDER BY recency_days DESC) AS r_score,  -- lower recency_days = more recent = higher score
    NTILE(4) OVER (ORDER BY frequency ASC)     AS f_score,
    NTILE(4) OVER (ORDER BY monetary ASC)      AS m_score
  FROM rfm_base
)
SELECT
  customer_id, recency_days, frequency, monetary,
  r_score, f_score, m_score,
  (r_score + f_score + m_score) AS rfm_total,
  CASE
    WHEN r_score >= 3 AND f_score >= 3 AND m_score >= 3 THEN 'Champion'
    WHEN r_score <= 2 AND f_score >= 3                   THEN 'At-Risk Loyal'
    WHEN r_score <= 2 AND f_score <= 2                   THEN 'Lost'
    ELSE 'Developing'
  END AS segment
FROM rfm_scored
ORDER BY rfm_total DESC;

-- Segment counts
WITH rfm_base AS (
  SELECT
    c.customer_id,
    CAST(julianday('2025-07-01') - julianday(MAX(p.payment_date)) AS INT) AS recency_days,
    COUNT(*) AS frequency,
    SUM(p.amount) AS monetary
  FROM customers c
  JOIN payments p ON p.customer_id = c.customer_id AND p.payment_status = 'success'
  GROUP BY 1
),
rfm_scored AS (
  SELECT *,
    NTILE(4) OVER (ORDER BY recency_days DESC) AS r_score,
    NTILE(4) OVER (ORDER BY frequency ASC)     AS f_score,
    NTILE(4) OVER (ORDER BY monetary ASC)      AS m_score
  FROM rfm_base
),
segmented AS (
  SELECT customer_id,
    CASE
      WHEN r_score >= 3 AND f_score >= 3 AND m_score >= 3 THEN 'Champion'
      WHEN r_score <= 2 AND f_score >= 3                   THEN 'At-Risk Loyal'
      WHEN r_score <= 2 AND f_score <= 2                   THEN 'Lost'
      ELSE 'Developing'
    END AS segment
  FROM rfm_scored
)
SELECT segment, COUNT(*) AS customers
FROM segmented
GROUP BY 1
ORDER BY customers DESC;


-- ============================================================
-- Q6. Top 3 revenue-generating customers per signup cohort
-- ============================================================
-- Watch out for ties: with only 3 possible plan prices and payment counts
-- that cluster tightly within a cohort, exact total_revenue ties are common
-- in this dataset. RANK() gives tied rows the same rank and then SKIPS the
-- next rank(s) — so `WHERE revenue_rank <= 3` can return far more than 3
-- rows for a cohort (several customers tied for rank 1, nobody at rank 2/3),
-- or fewer meaningful rows than intended. Breaking the tie with a unique
-- column (customer_id) makes RANK() behave deterministically here and
-- guarantees exactly 3 rows per cohort. (DENSE_RANK() would still let ties
-- share a rank without skipping the next one; ROW_NUMBER() with the same
-- tiebreaker would give the identical result to RANK() here, since the
-- tiebreaker removes all genuine ties.)
WITH customer_revenue AS (
  SELECT
    c.customer_id,
    strftime('%Y-%m', c.signup_date) AS cohort_month,
    c.acquisition_channel,
    SUM(p.amount) AS total_revenue
  FROM customers c
  JOIN payments p
    ON p.customer_id = c.customer_id
   AND p.payment_status = 'success'
  GROUP BY 1, 2, 3
),
ranked AS (
  SELECT
    *,
    RANK() OVER (PARTITION BY cohort_month ORDER BY total_revenue DESC, customer_id ASC) AS revenue_rank
  FROM customer_revenue
)
SELECT cohort_month, customer_id, acquisition_channel, total_revenue, revenue_rank
FROM ranked
WHERE revenue_rank <= 3
ORDER BY cohort_month, revenue_rank;


-- ============================================================
-- Q7. Plan change behavior: upgrade vs. downgrade
-- ============================================================
WITH ordered_subs AS (
  SELECT
    s.subscription_id,
    s.customer_id,
    pl.plan_name,
    pl.monthly_price,
    s.start_date,
    s.end_date,
    LAG(pl.monthly_price) OVER (PARTITION BY s.customer_id ORDER BY s.start_date) AS prev_price,
    LAG(pl.plan_name)     OVER (PARTITION BY s.customer_id ORDER BY s.start_date) AS prev_plan
  FROM subscriptions s
  JOIN plans pl ON pl.plan_id = s.plan_id
),
changes AS (
  SELECT
    customer_id,
    prev_plan,
    plan_name AS new_plan,
    prev_price,
    monthly_price,
    start_date,
    end_date,
    CASE
      WHEN monthly_price > prev_price THEN 'Upgrade'
      WHEN monthly_price < prev_price THEN 'Downgrade'
      ELSE 'Same'
    END AS change_type,
    -- tenure of the segment that FOLLOWED the change (in days); NULL end_date = still active as of 2025-07-01
    CAST(julianday(COALESCE(end_date, '2025-07-01')) - julianday(start_date) AS INT) AS days_in_new_plan
  FROM ordered_subs
  WHERE prev_price IS NOT NULL
)
SELECT change_type, COUNT(*) AS num_changes, ROUND(AVG(days_in_new_plan), 1) AS avg_days_in_new_plan
FROM changes
GROUP BY 1
ORDER BY num_changes DESC;


-- ============================================================
-- Q8. Payment failure impact
-- ============================================================
-- Revenue "at risk" from failed payments, by month
SELECT
  strftime('%Y-%m', payment_date) AS month,
  SUM(CASE WHEN payment_status = 'failed' THEN amount ELSE 0 END) AS failed_amount,
  SUM(CASE WHEN payment_status = 'success' THEN amount ELSE 0 END) AS succeeded_amount,
  ROUND(
    100.0 * SUM(CASE WHEN payment_status = 'failed' THEN amount ELSE 0 END)
    / NULLIF(SUM(amount), 0),
    2
  ) AS pct_revenue_at_risk
FROM payments
GROUP BY 1
ORDER BY 1;

-- Customers with repeated payment failures (2+) — operational churn-risk flag
SELECT
  customer_id,
  COUNT(*) AS failed_payment_count,
  SUM(amount) AS total_failed_amount
FROM payments
WHERE payment_status = 'failed'
GROUP BY customer_id
HAVING COUNT(*) >= 2
ORDER BY failed_payment_count DESC;
