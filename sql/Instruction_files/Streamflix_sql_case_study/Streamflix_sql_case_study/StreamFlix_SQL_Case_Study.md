# StreamFlix — Advanced SQL Business Case Study

## Business context

StreamFlix is a subscription video-streaming company (think Netflix, but smaller). The business launched in January 2024 and has grown to ~400 customers across six countries. Customers sign up for one of three plans, can upgrade or downgrade at any time, and generate a monthly usage record (minutes watched). Some customers cancel.

Leadership is preparing for a board meeting and wants a data-driven view of growth, retention, and revenue health. You've been given raw operational data and asked to answer a set of analytical questions using SQL. This case study is deliberately open-ended — like a real analytics interview or take-home — but the underlying schema and dataset are provided so you can actually run and test your queries.

## Schema

**`plans`**

| column | type | notes |
|---|---|---|
| plan_id | INTEGER PK | 1=Basic ($8.99), 2=Standard ($13.99), 3=Premium ($17.99) |
| plan_name | TEXT | |
| monthly_price | REAL | |

**`customers`**

| column              | type       | notes                                              |
| ------------------- | ---------- | -------------------------------------------------- |
| customer_id         | INTEGER PK |                                                    |
| signup_date         | DATE       |                                                    |
| country             | TEXT       | US, UK, CA, IN, AU, DE                             |
| acquisition_channel | TEXT       | Organic, Paid Social, Referral, Email, Paid Search |

**`subscriptions`**

| column | type | notes |
|---|---|---|
| subscription_id | INTEGER PK | |
| customer_id | INTEGER FK | |
| plan_id | INTEGER FK | |
| start_date | DATE | |
| end_date | DATE, nullable | NULL means still active |
| status | TEXT | 'active', 'cancelled', 'plan_changed' |

A customer can have **multiple subscription rows** over time — one new row is created whenever they change plans or cancel. This models plan history, not just current state.

**`payments`**

| column | type | notes |
|---|---|---|
| payment_id | INTEGER PK | |
| subscription_id | INTEGER FK | |
| customer_id | INTEGER FK | |
| payment_date | DATE | roughly monthly |
| amount | REAL | |
| payment_status | TEXT | 'success' or 'failed' (~3% fail) |

**`usage_events`**

| column | type | notes |
|---|---|---|
| event_id | INTEGER PK | |
| customer_id | INTEGER FK | |
| month | DATE | first-of-month marker for that usage period |
| watch_minutes | INTEGER | total minutes watched that month |

Analysis "as of" date: **2025-07-01**. Data spans signups from Jan 2024 through Jun 2025.

## Getting the data

Two files are attached:
- `streamflix_schema_and_data.sql` — a full SQLite dump (schema + ~400 customers, ~460 subscription segments, ~3,000 payments, ~3,000 usage records). Load it with:
  ```bash
  sqlite3 streamflix.db < streamflix_schema_and_data.sql
  ```
- `streamflix_solutions.sql` — worked, tested solutions to every question below, written for SQLite (window functions, CTEs). Try the questions yourself first.

## A few things to watch for in the data

Real datasets have quirks, and part of "advanced" SQL work is noticing them rather than trusting the first number your query returns. Three are worth knowing about going in:

- **Month 0 in cohort retention will always come out to 100%.** Every customer has a usage record in their signup month by construction, so a month-0 retention column carries no signal — the real story in Question 2 is what happens across months 1-3, not month 0.
- **Two customers have zero successful payments** (their one and only payment failed). Any query that joins to `payments` filtered to `payment_status = 'success'` — which most revenue/LTV/RFM queries in this case study will — silently drops those two customers rather than counting them as $0. That's often the right call for a revenue metric, but it's a deliberate modeling decision, not a default to overlook; know which of your query results are "out of 400 customers" and which are "out of 398."
- **Revenue ties are common.** With only three plan prices and payment counts that cluster tightly within a signup cohort, it's easy for two or more customers to land on the exact same total revenue. If you're using `RANK()` to pull a fixed-size "top N" list (Question 6, for instance), a tie can make it return more or fewer rows than you expect — think about whether you want ties to share a rank, and whether you need a tiebreaker column to make the result deterministic.

## Questions

**1. MRR trend.** Calculate Monthly Recurring Revenue (from successful payments only) for every month in the dataset. Then compute a 3-month rolling average MRR to smooth out noise. Is growth accelerating or decelerating in the most recent quarter?

**2. Cohort retention.** For each signup cohort (grouped by signup month), calculate what percentage of the original cohort was still generating usage in month 0, 1, 2, and 3 after signup. Which cohorts retain best, and is retention improving or worsening over time?

**3. Customer Lifetime Value by channel.** Compute total revenue (LTV proxy) per customer, then average it by acquisition channel. Which channel brings in the highest-value customers? Is that consistent with which channel brings in the *most* customers?

**4. Early churn-risk signal.** For customers who eventually cancelled, compare their usage in their final active month against their usage three months earlier. Express this as a percent change. Is declining usage a reliable early-warning signal for churn, and how far in advance does the decline typically show up?

**5. RFM segmentation.** Score every customer on Recency (days since last successful payment, as of 2025-07-01), Frequency (number of successful payments), and Monetary value (total revenue), using quartiles (`NTILE(4)`). Combine the three scores into a segment label (e.g. "Champion", "At-Risk Loyal", "Lost", "Developing"). How many customers fall into each segment, and what would you recommend doing for the "At-Risk Loyal" group?

**6. Revenue ranking within cohort.** Within each signup-month cohort, rank customers by total revenue generated. Pull out the top 3 revenue-generating customers per cohort. Does the same acquisition channel keep showing up at the top?

**7. Plan change behavior.** Using the subscription history, identify every plan change per customer (upgrade vs. downgrade) by comparing each subscription segment's price to the previous one for that customer. What share of plan changes are upgrades vs. downgrades, and does an upgrade correlate with longer subsequent tenure?

**8. Payment failure impact.** Failed payments represent lost/delayed revenue. Quantify how much revenue was affected by failed payments, by month, and identify whether any customers had repeated payment failures (a possible churn precursor worth flagging operationally).

## What "advanced" looks like here

A strong solution set will lean on:
- CTEs (including multiple chained/nested CTEs)
- Window functions: `LAG`/`LEAD`, `ROW_NUMBER`, `RANK`/`DENSE_RANK`, `NTILE`, moving averages with `OVER (... ROWS BETWEEN ...)`
- Careful date bucketing (`strftime`) for cohort math
- Correct handling of the subscription-segment model (a customer's "current" plan/price depends on which segment covers a given date — it's not a single flat field)

Good luck — and check your answers against `streamflix_solutions.sql` once you've given it a real attempt.
