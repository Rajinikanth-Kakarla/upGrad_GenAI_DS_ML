# DAX in Power BI — Complete Hands-On Lab Guide

> **Format:** Obsidian Markdown  
> **Level:** Advanced Power BI users learning DAX deeply  
> **Dataset:** RetailCo India — a fictional retail business with Sales, Customers, Products, and Sales Reps tables  
> **Tools needed:** Power BI Desktop (free download from Microsoft)

---

## Table of Contents

- [[#Part 0 — Setting Up the Dataset]]
- [[#Part 1 — Basic Aggregation Functions]]
- [[#Part 2 — Filter Functions (CALCULATE, ALL, VALUES)]]
- [[#Part 3 — Time Intelligence]]
- [[#Part 4 — Logical Functions]]
- [[#Part 5 — Relationship Functions]]
- [[#Part 6 — Text Functions]]
- [[#Part 7 — Statistical Functions]]
- [[#Part 8 — Advanced Patterns (ABC, Pareto, RFM)]]
- [[#Part 9 — Performance Optimization]]
- [[#Part 10 — Error Handling]]
- [[#Part 11 — Final Challenge Dashboard]]

---

## Part 0 — Setting Up the Dataset

### What is our dataset?

We are working with **RetailCo India** — a fictional company that sells office furniture and electronics. There are 4 tables:

| Table | Rows | What it contains |
|---|---|---|
| `Sales` | 80 rows | Every transaction — order ID, dates, amounts |
| `Customers` | 10 rows | Customer names, cities, segments |
| `Products` | 5 rows | Product names, categories, costs, prices |
| `SalesReps` | 3 rows | Sales rep names, regions, monthly targets |

This is a classic **star schema** — `Sales` is the **fact table**, the other three are **dimension tables**.

```
Customers ──┐
            │
Products ───┼──► Sales (fact table)
            │
SalesReps ──┘
```

---

### Step 0.1 — Open Power BI Desktop

1. Open **Power BI Desktop** on your computer.
2. You will see the splash screen. Click **"Get data"** or just close the splash screen — you will be on the empty canvas.

---

### Step 0.2 — Load the Sales CSV

1. On the top ribbon, click **Home → Get data → Text/CSV**.
2. A file browser opens. Navigate to where you saved the dataset files.
3. Select **`Sales.csv`** and click **Open**.
4. A preview window appears. You will see all columns: `OrderID`, `CustomerID`, `ProductID`, etc.
5. **Important:** Look at the column types shown below each column name. Verify:
   - `OrderDate` shows as **Date** (not Text). If it shows as Text, we will fix this shortly.
   - `Amount`, `Quantity`, `UnitPrice` show as **Decimal Number** or **Whole Number**.
6. Click **Load** (not Transform Data — we'll keep it simple for now).

> [!tip] If OrderDate loaded as Text  
> Go to **Home → Transform data**. Click the `OrderDate` column header. On the top ribbon select **Transform → Data Type → Date**. Then click **Close & Apply**.

---

### Step 0.3 — Load the remaining 3 tables

Repeat the same steps for each file:

1. **Home → Get data → Text/CSV** → select **`Customers.csv`** → **Load**
2. **Home → Get data → Text/CSV** → select **`Products.csv`** → **Load**
3. **Home → Get data → Text/CSV** → select **`SalesReps.csv`** → **Load**

After all 4 loads, look at the **Data** panel on the right side of the screen. You should see all 4 tables listed:
- `Sales`
- `Customers`
- `Products`
- `SalesReps`

---

### Step 0.4 — Build the Relationships (Star Schema)

Power BI may have auto-detected some relationships. We will manually verify and create them all.

1. On the left sidebar, click the **Model view** icon (it looks like three connected boxes).
2. You will see the 4 tables as boxes. Drag them so `Sales` is in the centre and the other 3 are around it.

Now create the following relationships by **dragging** the key field from one table to the other:

#### Relationship 1: Sales → Customers
- Drag `Sales[CustomerID]` onto `Customers[CustomerID]`
- A line appears between the two tables
- Double-click the line to verify:
  - **Cardinality:** Many to One (`*:1`)
  - **Cross filter direction:** Single
  - Click **OK**

#### Relationship 2: Sales → Products
- Drag `Sales[ProductID]` onto `Products[ProductID]`
- Verify: Many to One, Single direction
- Click **OK**

#### Relationship 3: Sales → SalesReps
- Drag `Sales[SalesRepID]` onto `SalesReps[SalesRepID]`
- Verify: Many to One, Single direction
- Click **OK**

> [!important] Why this matters  
> These relationships are what make DAX functions like `RELATED()`, `RELATEDTABLE()`, and filter propagation work. Without them, filters from a slicer on `Products[Category]` would not flow into the `Sales` table.

---

### Step 0.5 — Create the Date/Calendar Table

Almost every time intelligence function in DAX **requires a dedicated Calendar table** with no gaps between dates. We will create one using DAX.

1. Switch back to **Report view** (the chart icon on the left sidebar).
2. On the top ribbon, click **Modeling → New table**.
3. A formula bar appears at the top. Type the following and press **Enter**:

```dax
Calendar =
ADDCOLUMNS(
    CALENDAR(DATE(2023,1,1), DATE(2024,12,31)),
    "Year",       YEAR([Date]),
    "Month",      MONTH([Date]),
    "MonthName",  FORMAT([Date], "MMMM"),
    "Quarter",    "Q" & QUARTER([Date]),
    "YearMonth",  FORMAT([Date], "YYYY-MM")
)
```

**What this does, line by line:**
- `CALENDAR(start, end)` — creates a single-column table with one row per date from Jan 1 2023 to Dec 31 2024
- `ADDCOLUMNS(...)` — adds helper columns so you can slice by Year, Month, Quarter
- `FORMAT([Date], "MMMM")` — converts a date number to the full month name like "January"

4. After pressing Enter, the `Calendar` table appears in the Data panel.

Now connect it to Sales:
- Go back to **Model view**
- Drag `Calendar[Date]` onto `Sales[OrderDate]`
- Verify: Many to One (`*:1`), Single direction
- Click **OK**

> [!note] Your model is now complete  
> You have a proper star schema with 4 dimension tables (including Calendar) all connected to the Sales fact table. Every DAX formula from here on will work correctly.

---

## Part 1 — Basic Aggregation Functions

### Concept: What is a Measure?

A **measure** is a DAX formula that calculates dynamically based on whatever filters are active (slicers, report filters, rows/columns in a table visual). It lives in the field list but does not add a column to your table.

To create a measure:
1. Click on the `Sales` table in the Data panel (right side) to select it.
2. On the ribbon: **Modeling → New measure**
3. The formula bar appears. Type your formula and press **Enter**.

> [!tip] Naming convention  
> Start measure names with a verb or noun that makes them self-explanatory: `Total Sales`, `Avg Order Value`, `Customer Count`. Avoid names like `Measure1`.

---

### Step 1.1 — SUM: Total Sales Amount

```dax
Total Sales =
SUM(Sales[Amount])
```

**What happens:**
- Power BI loops through every row in the `Sales` table
- Adds up the `Amount` column
- Returns one number: the grand total

**How to verify it works:**
1. Go to **Report view**
2. Click on a blank area of the canvas
3. In the Visualizations panel, select **Card visual** (the plain number card)
4. From the Data panel, drag your new `Total Sales` measure into the card
5. You should see **₹ 113,580** (or similar — the exact total of all rows)

Now add a **Slicer** to see filter context in action:
1. Click blank canvas, choose **Slicer** visual
2. Drag `Products[Category]` into the slicer
3. Click "Furniture" in the slicer — watch the Card number change
4. The `SUM` function **respects the filter context** automatically. You did not write any IF statement — DAX does this for you.

---

### Step 1.2 — SUMX: Revenue Calculated Row by Row

The `Sales[Amount]` column already has the pre-calculated amount. But what if you only had `Quantity` and `UnitPrice`? That is where `SUMX` is needed.

```dax
Total Sales SUMX =
SUMX(Sales, Sales[Quantity] * Sales[UnitPrice])
```

**What SUMX does step by step:**
1. Goes to row 1 of `Sales`: Quantity = 2, UnitPrice = 500 → calculates 2 × 500 = 1000
2. Goes to row 2: Quantity = 1, UnitPrice = 1200 → calculates 1 × 1200 = 1200
3. Continues for all 80 rows
4. Sums all the results: 1000 + 1200 + ... = Total

> [!note] SUM vs SUMX  
> `SUM(column)` adds up an existing column. `SUMX(table, expression)` calculates something for each row first, then sums the results. `SUMX` is needed whenever you need row-by-row multiplication, conditions, or multi-column logic.

**Now create a more realistic version** — revenue after applying discounts:

```dax
Revenue After Discount =
SUMX(Sales, Sales[Quantity] * Sales[UnitPrice] * (1 - Sales[Discount]))
```

Add both `Total Sales SUMX` and `Revenue After Discount` as Card visuals side by side. The second number should be slightly lower because some orders have discounts.

---

### Step 1.3 — AVERAGE and AVERAGEX

```dax
Avg Order Value =
AVERAGE(Sales[Amount])
```

This gives the arithmetic mean of all values in `Sales[Amount]`.

Now a more useful measure — average sales **per customer** (not per transaction):

```dax
Avg Sales Per Customer =
AVERAGEX(
    VALUES(Sales[CustomerID]),
    [Total Sales]
)
```

**Why this is different:**
- `AVERAGE(Sales[Amount])` — averages 80 transaction rows
- `AVERAGEX(VALUES(Sales[CustomerID]), [Total Sales])` — first gets the unique list of customer IDs (10 customers), calculates `[Total Sales]` for each customer, then averages those 10 numbers

Put both measures into a table visual with `Customers[CustomerName]` to see the difference clearly.

---

### Step 1.4 — COUNT, COUNTA, COUNTX, DISTINCTCOUNT

```dax
Order Count =
COUNT(Sales[OrderID])
```

```dax
Unique Customers =
DISTINCTCOUNT(Sales[CustomerID])
```

```dax
Non-Blank Products =
COUNTA(Products[ProductName])
```

> [!important] COUNT vs COUNTA vs DISTINCTCOUNT  
> - `COUNT` — counts rows where the column contains a **number**  
> - `COUNTA` — counts rows where the column is **not blank** (works on text too)  
> - `DISTINCTCOUNT` — counts **unique values** only (ignores duplicates)

**Exercise:** Create a table visual showing `Customers[CustomerName]`, `Order Count`, and `Unique Customers`. Notice that `Unique Customers` always shows 1 per customer row — because filtered to that customer, there is only one unique ID. This makes more sense at the grand total level.

---

### Step 1.5 — MIN, MAX, MINX, MAXX

```dax
Smallest Order =
MIN(Sales[Amount])

Largest Order =
MAX(Sales[Amount])

First Order Date =
MIN(Sales[OrderDate])

Latest Order Date =
MAX(Sales[OrderDate])
```

Now use MAXX to find the single highest-value transaction per product:

```dax
Top Transaction Per Product =
MAXX(Sales, Sales[Amount])
```

Add this to a table visual with `Products[ProductName]` — it shows the largest single order for each product.

---

## Part 2 — Filter Functions (CALCULATE, ALL, VALUES)

> [!abstract] The most important section  
> `CALCULATE` is the single most powerful function in DAX. Everything else builds on top of it. Read this section carefully and do every step.

### Concept: Filter Context

Every DAX measure runs inside a **filter context** — the set of filters currently active. When you click "Furniture" in a slicer, you are changing the filter context. `CALCULATE` lets you **change, add, or remove** filters programmatically inside your formula.

```
Without CALCULATE:  [Total Sales] simply respects whatever filters exist
With CALCULATE:     You can ADD new filters, REMOVE existing filters, or REPLACE them
```

---

### Step 2.1 — CALCULATE: Filtered Totals

```dax
Electronics Sales =
CALCULATE(
    [Total Sales],
    Products[Category] = "Electronics"
)
```

**Step by step:**
1. `CALCULATE` first applies the filter `Products[Category] = "Electronics"` to the model
2. Then evaluates `[Total Sales]` inside that modified filter context
3. Result: only rows where the product is an Electronics item are included

> [!tip] No IF needed  
> You do NOT need to write `IF(Products[Category] = "Electronics", SUM(Sales[Amount]), 0)`. `CALCULATE` handles it cleanly.

Now create a measure for each category and put them all in a table:

```dax
Furniture Sales =
CALCULATE([Total Sales], Products[Category] = "Furniture")
```

Add both `Electronics Sales` and `Furniture Sales` as columns in a table visual with `Calendar[Year]` as the row. You get a side-by-side category comparison by year.

---

### Step 2.2 — CALCULATE with Multiple Filters

```dax
North Electronics Sales =
CALCULATE(
    [Total Sales],
    Sales[Region] = "North",
    Products[Category] = "Electronics"
)
```

When you list multiple filter arguments, they are combined with **AND** logic — both conditions must be true.

---

### Step 2.3 — ALL: Removing Filters for Grand Totals

```dax
Grand Total Sales =
CALCULATE([Total Sales], ALL(Sales))
```

This ignores **all filters** on the `Sales` table and returns the grand total regardless of what slicers are active.

Now use it to calculate **percentage of grand total** — one of the most requested Power BI measures:

```dax
% of Grand Total =
DIVIDE(
    [Total Sales],
    CALCULATE([Total Sales], ALL(Sales))
)
```

**How to see this in action:**
1. Create a table visual with `Products[ProductName]` as rows
2. Add `Total Sales` and `% of Grand Total` as values
3. Format `% of Grand Total` as a percentage (right-click the measure → Format → Percentage)
4. Now add a Category slicer and click "Electronics"
5. Notice: `Total Sales` changes (filtered to Electronics only), but the denominator in `% of Grand Total` stays as the full grand total — because `ALL(Sales)` removes the slicer filter

---

### Step 2.4 — ALLEXCEPT: Keep Some Filters, Remove Others

```dax
% of Category =
DIVIDE(
    [Total Sales],
    CALCULATE([Total Sales], ALLEXCEPT(Sales, Sales[Region]))
)
```

This keeps the `Region` filter but removes every other filter. So in a table with both `Region` and `Product`, the denominator will be the total for that region only — not the full grand total.

**Exercise:** Create a matrix visual with `Sales[Region]` on rows and `Products[Category]` on columns. Add `% of Category` as values. Each cell should show what percentage of that region's total sales came from that category.

---

### Step 2.5 — ALLSELECTED: Respect Slicer Selections

```dax
% of Visible Total =
DIVIDE(
    [Total Sales],
    CALCULATE([Total Sales], ALLSELECTED(Sales))
)
```

The difference from `ALL`:
- `ALL` ignores everything, including slicers — denominator is always the full dataset
- `ALLSELECTED` respects the user's slicer selections — denominator is the total of what is currently visible

Add a Year slicer. Select only 2024. Now `% of Visible Total` will show each product's share of **2024 sales only**, not all-time sales.

---

### Step 2.6 — VALUES and DISTINCT

```dax
Customer Count =
COUNTROWS(VALUES(Sales[CustomerID]))
```

`VALUES(Sales[CustomerID])` returns the unique list of customer IDs that exist in the **current filter context**. `COUNTROWS` then counts them.

```dax
Product Count Sold =
COUNTROWS(DISTINCT(Sales[ProductID]))
```

> [!note] VALUES vs DISTINCT  
> `VALUES` includes blank rows that might exist due to broken relationships. `DISTINCT` never includes blanks. For counting, use `DISTINCTCOUNT(column)` — it is shorthand and slightly faster.

---

### Step 2.7 — FILTER: Complex Conditions

```dax
High Value Orders =
CALCULATE(
    [Total Sales],
    FILTER(Sales, Sales[Amount] > 1000)
)
```

`FILTER(table, condition)` returns a new table containing only rows where the condition is true. Here we pass it as the filter argument to `CALCULATE`.

> [!warning] Performance tip  
> Prefer simple column filters in CALCULATE over FILTER when possible:  
> `CALCULATE([Total Sales], Sales[Region] = "North")` is faster than  
> `CALCULATE([Total Sales], FILTER(Sales, Sales[Region] = "North"))`  
> Use `FILTER` only when your condition involves multiple columns, expressions, or measure references.

```dax
Profitable Orders =
CALCULATE(
    [Total Sales],
    FILTER(
        Sales,
        Sales[Amount] > (Sales[Quantity] * Products[UnitCost])
    )
)
```

This requires `FILTER` because it references columns from two different tables in one condition.

---

## Part 3 — Time Intelligence

> [!abstract] Prerequisite  
> Time intelligence functions only work if you have:  
> 1. A **Calendar table** with no date gaps (we created this in Part 0)  
> 2. A **relationship** between `Calendar[Date]` and `Sales[OrderDate]`  
> Both are already in place.

### Step 3.1 — Year-To-Date (YTD)

```dax
YTD Sales =
TOTALYTD([Total Sales], Calendar[Date])
```

In a line chart with `Calendar[YearMonth]` on the X axis and `YTD Sales` on Y, you will see the value **accumulate** through the year and then reset back to January levels at the start of the next year.

**Custom fiscal year example** — if your financial year ends on March 31:

```dax
Fiscal YTD Sales =
TOTALYTD([Total Sales], Calendar[Date], "03/31")
```

The third argument `"03/31"` tells Power BI that the fiscal year resets after March 31, not December 31.

Similarly for Quarter-To-Date and Month-To-Date:

```dax
QTD Sales =
TOTALQTD([Total Sales], Calendar[Date])

MTD Sales =
TOTALMTD([Total Sales], Calendar[Date])
```

Add all three to a table visual with `Calendar[YearMonth]` as rows. In month January 2024, all three should show the same number. By March 2024, `YTD` and `QTD` will match (Q1 just finished) but `MTD` will only show March's sales.

---

### Step 3.2 — Same Period Last Year (YoY)

```dax
Sales LY =
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR(Calendar[Date])
)
```

`SAMEPERIODLASTYEAR` shifts the date context back exactly one year. If the current filter context is March 2024, this measure evaluates `[Total Sales]` for March 2023.

Now calculate the growth:

```dax
YoY Growth Amount =
[Total Sales] - [Sales LY]

YoY Growth % =
DIVIDE([YoY Growth Amount], [Sales LY])
```

**Building the YoY table:**
1. Create a table visual
2. Add `Calendar[Year]`, `Calendar[MonthName]`, `Total Sales`, `Sales LY`, `YoY Growth Amount`, `YoY Growth %`
3. Format `YoY Growth %` as percentage
4. For 2023 rows, `Sales LY` will be blank (no 2022 data in our dataset) — this is expected

> [!note] Why SAMEPERIODLASTYEAR needs a Calendar table  
> It works by looking at which dates are in the current filter context, then shifting them back 365 days. If your `Calendar` table has gaps, the shifted dates may not exist and the function returns blank.

---

### Step 3.3 — DATEADD: Flexible Period Shifts

```dax
Sales Previous Month =
CALCULATE(
    [Total Sales],
    DATEADD(Calendar[Date], -1, MONTH)
)

Sales Previous Quarter =
CALCULATE(
    [Total Sales],
    DATEADD(Calendar[Date], -1, QUARTER)
)

Sales Same Period 2 Years Ago =
CALCULATE(
    [Total Sales],
    SAMEPERIODLASTYEAR(SAMEPERIODLASTYEAR(Calendar[Date]))
)
```

The last formula nests `SAMEPERIODLASTYEAR` twice — shifting back one year, then back another year.

---

### Step 3.4 — Rolling Averages with DATESINPERIOD

A rolling average smooths out spikes and shows the true trend.

```dax
3 Month Rolling Avg =
CALCULATE(
    AVERAGE(Sales[Amount]),
    DATESINPERIOD(
        Calendar[Date],
        MAX(Calendar[Date]),
        -3,
        MONTH
    )
)
```

**Breaking this down:**
- `MAX(Calendar[Date])` — the last date in the current filter context (e.g., end of March 2024)
- `-3, MONTH` — go back 3 months from that date
- So if you are looking at March 2024, this averages January + February + March 2024
- When you move to April 2024, it averages February + March + April 2024

```dax
7 Day Rolling Avg =
CALCULATE(
    AVERAGE(Sales[Amount]),
    DATESINPERIOD(
        Calendar[Date],
        MAX(Calendar[Date]),
        -7,
        DAY
    )
)
```

Add `3 Month Rolling Avg` and `Total Sales` as lines in a **Line chart** with `Calendar[YearMonth]` on the X axis. The rolling average line will be smoother than the raw sales line.

---

### Step 3.5 — Trend Direction Indicator

```dax
Trend Direction =
VAR Current = [3 Month Rolling Avg]
VAR Previous =
    CALCULATE(
        [3 Month Rolling Avg],
        DATEADD(Calendar[Date], -1, MONTH)
    )
RETURN
    SWITCH(
        TRUE(),
        Current > Previous * 1.05,  "Strong Up",
        Current > Previous,          "Up",
        Current < Previous * 0.95,  "Strong Down",
        Current < Previous,          "Down",
        "Stable"
    )
```

Add this as a column in your monthly sales table. Each row will now show whether the trend is improving or declining.

---

## Part 4 — Logical Functions

### Step 4.1 — IF for Conditional Labels

```dax
Order Size =
IF(Sales[Amount] > 2000, "Large", "Small")
```

> [!warning] This is a Calculated Column, not a Measure  
> To create a calculated column (which adds a new column to the table instead of a single aggregated value):  
> Click on the `Sales` table → **Modeling → New column** → type the formula

```dax
Sales Category =
IF(
    [Total Sales] > 5000, "High",
    IF(
        [Total Sales] > 2000, "Medium",
        "Low"
    )
)
```

This is a **measure** (not a column) because it uses `[Total Sales]` which is already a measure. Nested IFs work but get hard to read — use SWITCH instead.

---

### Step 4.2 — SWITCH: Cleaner Multi-Condition Logic

```dax
Product Tier =
SWITCH(
    TRUE(),
    [Total Sales] > 50000, "Platinum",
    [Total Sales] > 20000, "Gold",
    [Total Sales] > 10000, "Silver",
    "Bronze"
)
```

`SWITCH(TRUE(), condition1, result1, condition2, result2, default)` evaluates each condition in order and returns the result of the **first one that is TRUE**. It stops checking as soon as one condition matches.

**Pattern 2 — Match exact values:**

```dax
Region Label =
SWITCH(
    Sales[Region],
    "North", "North India",
    "South", "South India",
    "East",  "East India",
    "West",  "West India",
    "Unknown"
)
```

This is a **calculated column** — it matches the exact value in `Sales[Region]` and returns the expanded label.

---

### Step 4.3 — AND, OR for Multiple Conditions

```dax
High Value Recent Sales =
CALCULATE(
    [Total Sales],
    Sales[Amount] > 1000,
    Sales[OrderDate] >= DATE(2024, 1, 1)
)
```

Multiple filters inside `CALCULATE` are always AND — both must be true. For OR logic:

```dax
North Or South Sales =
CALCULATE(
    [Total Sales],
    Sales[Region] = "North" || Sales[Region] = "South"
)
```

The `||` operator means OR. You can also write it as:

```dax
North Or South Sales v2 =
CALCULATE(
    [Total Sales],
    Sales[Region] IN {"North", "South"}
)
```

The `IN` operator is cleaner when checking one column against multiple values.

---

### Step 4.4 — Dynamic Chart Title

```dax
Chart Title =
"Sales for " &
IF(
    HASONEVALUE(Products[Category]),
    "Category: " & VALUES(Products[Category]),
    "All Categories"
)
```

`HASONEVALUE(column)` returns TRUE when exactly one value is selected for that column (e.g., one category is chosen in a slicer). Use this measure as the title of any visual — it will update automatically as users interact with slicers.

**How to apply it:**
1. Click on a chart visual
2. In the Visualizations panel, expand **Title**
3. Click the **fx** button next to the title field
4. In the dialog, choose "Field value" and select your `Chart Title` measure

---

## Part 5 — Relationship Functions

### Step 5.1 — RELATED: Lookup from Dimension to Fact

`RELATED` is used in **calculated columns** to bring a value from a related table.

Create a calculated column in the `Sales` table:
1. Click `Sales` table → **Modeling → New column**

```dax
Product Category =
RELATED(Products[Category])
```

This adds a new column to `Sales` that shows the product category for each row — pulled from the `Products` table through the relationship on `ProductID`.

More useful examples:

```dax
Unit Cost =
RELATED(Products[UnitCost])

Profit Per Order =
Sales[Amount] - (Sales[Quantity] * RELATED(Products[UnitCost]))

Customer Segment =
RELATED(Customers[Segment])
```

> [!note] RELATED only works in Row Context  
> Calculated columns work row by row (row context), so RELATED can "look across" the relationship for each row. In a measure, use CALCULATE + filter instead.

---

### Step 5.2 — RELATEDTABLE: Lookup from Dimension Side

`RELATEDTABLE` goes in the **opposite direction** — from the "one" side to the "many" side.

Create a calculated column in the `Products` table:

```dax
Total Units Sold =
SUMX(RELATEDTABLE(Sales), Sales[Quantity])

Times Ordered =
COUNTROWS(RELATEDTABLE(Sales))

Total Product Revenue =
SUMX(RELATEDTABLE(Sales), Sales[Amount])
```

`RELATEDTABLE(Sales)` returns all the rows in `Sales` that are related to the current product row. `SUMX` then iterates over those rows and sums the quantities.

Add these columns to a table visual of `Products[ProductName]` to see which products sell most frequently and generate the most revenue.

---

### Step 5.3 — LOOKUPVALUE: Cross-Table Lookup Without a Relationship

Sometimes you need to look up a value from a table that has no formal relationship.

```dax
Rep Target =
LOOKUPVALUE(
    SalesReps[TargetMonthly],
    SalesReps[SalesRepID], Sales[SalesRepID]
)
```

This is a calculated column in `Sales`. For each row, it finds the row in `SalesReps` where `SalesRepID` matches, then returns `TargetMonthly`.

> [!warning] Performance note  
> `LOOKUPVALUE` scans the lookup table row by row for every row in the source table. It is much slower than `RELATED` on large datasets. Always prefer setting up a relationship and using `RELATED` if possible. Use `LOOKUPVALUE` only when a relationship cannot be created.

---

### Step 5.4 — USERELATIONSHIP: Activate Inactive Relationships

Suppose you wanted to filter `Sales` by a "delivery date" column that also has a relationship to `Calendar`. Power BI only allows one **active** relationship between two tables at a time. But you can temporarily activate an inactive relationship inside `CALCULATE`.

For our dataset, we only have `OrderDate`, but the concept applies:

```dax
Sales by Order Date =
CALCULATE(
    [Total Sales],
    USERELATIONSHIP(Sales[OrderDate], Calendar[Date])
)
```

This is useful in models where you have both an order date and a ship date and want separate time intelligence measures for each.

---

## Part 6 — Text Functions

### Step 6.1 — CONCATENATE and the & Operator

Create a calculated column in the `Customers` table:

```dax
Customer Location =
Customers[CustomerName] & " (" & Customers[City] & ")"
```

Result for C001: `Arjun Mehta (Mumbai)`

The `&` operator joins text and is simpler than the `CONCATENATE` function (which only takes exactly 2 arguments):

```dax
Customer Info =
CONCATENATE(Customers[CustomerName], " - " & Customers[City])
```

---

### Step 6.2 — CONCATENATEX: Building Lists from Tables

`CONCATENATEX` is a **measure** that combines text values from multiple rows into one string.

```dax
Products Sold List =
CONCATENATEX(
    VALUES(Sales[ProductID]),
    RELATED(Products[ProductName]),
    ", "
)
```

Add this measure to a table visual with `Customers[CustomerName]` as rows. Each customer row will show a comma-separated list of all products they have ever bought.

```dax
Active Regions =
CONCATENATEX(
    VALUES(Sales[Region]),
    Sales[Region],
    " | "
)
```

---

### Step 6.3 — FORMAT: Display Formatting

```dax
Formatted Sales =
FORMAT([Total Sales], "₹#,##0")

Month Year Label =
FORMAT(MAX(Sales[OrderDate]), "MMMM YYYY")

Sales with Growth =
FORMAT([Total Sales], "₹#,##0") & " (" & FORMAT([YoY Growth %], "+0.0%;-0.0%") & ")"
```

> [!important] FORMAT returns TEXT, not numbers  
> `FORMAT([Total Sales], "₹#,##0")` returns a text string. You cannot use it in further calculations or sort it numerically. Use FORMAT only for final display labels, not for intermediate calculation values.

---

## Part 7 — Statistical Functions

### Step 7.1 — Median, Standard Deviation, Variance

```dax
Median Order Value =
MEDIAN(Sales[Amount])

Std Dev Orders =
STDEV.P(Sales[Amount])

Variance Orders =
VAR.P(Sales[Amount])
```

**STDEV.P vs STDEV.S:**
- `.P` (Population) — use when your data IS the entire population
- `.S` (Sample) — use when your data is a sample of a larger population

For a business using all their own transaction data, `.P` is usually appropriate.

---

### Step 7.2 — Percentiles and Quartiles

```dax
90th Percentile =
PERCENTILE.INC(Sales[Amount], 0.9)

75th Percentile (Q3) =
PERCENTILE.INC(Sales[Amount], 0.75)

25th Percentile (Q1) =
PERCENTILE.INC(Sales[Amount], 0.25)

Interquartile Range =
[75th Percentile (Q3)] - [25th Percentile (Q1)]
```

The interquartile range (IQR) is the middle 50% of your data. Values that fall more than 1.5 × IQR above Q3 or below Q1 are statistical outliers.

---

### Step 7.3 — RANKX: Ranking Products or Customers

```dax
Product Sales Rank =
RANKX(
    ALL(Products[ProductName]),
    [Total Sales],
    ,
    DESC
)
```

**How RANKX works:**
- `ALL(Products[ProductName])` — considers all products, ignoring any filters
- `[Total Sales]` — the value to rank by
- Third argument (empty) — the value to rank (defaults to current row's value)
- `DESC` — rank 1 = highest sales

```dax
Customer Rank (Visible) =
RANKX(
    ALLSELECTED(Customers[CustomerName]),
    [Total Sales],
    ,
    DESC
)
```

This ranks customers within whatever is currently visible — if you filter to one region, rankings reset from 1 to however many customers are in that region.

**Exercise:** Create a table with `Products[ProductName]`, `Total Sales`, and `Product Sales Rank`. Sort by Rank ascending. You now have a live leaderboard.

---

## Part 8 — Advanced Patterns

### Step 8.1 — ABC Analysis

ABC analysis classifies products (or customers) into three tiers based on their contribution to total revenue:
- **A** = Top customers/products contributing up to 80% of revenue
- **B** = Next tier contributing 80–95%
- **C** = The remaining 5% of revenue

```dax
ABC Classification =
VAR CustomerSales = [Total Sales]
VAR TotalAllSales = CALCULATE([Total Sales], ALL(Sales[CustomerID]))
VAR CumulativeShare =
    DIVIDE(
        SUMX(
            FILTER(
                ALL(Sales[CustomerID]),
                [Total Sales] >= CustomerSales
            ),
            [Total Sales]
        ),
        TotalAllSales
    )
RETURN
    SWITCH(
        TRUE(),
        CumulativeShare <= 0.8,  "A — Top Tier",
        CumulativeShare <= 0.95, "B — Mid Tier",
        "C — Low Tier"
    )
```

**How the cumulative logic works:**
1. For customer C001, `CustomerSales` = their total
2. `FILTER(ALL(Sales[CustomerID]), [Total Sales] >= CustomerSales)` gets all customers whose sales are equal to or higher than C001
3. `SUMX` sums the sales of all those customers
4. `DIVIDE` by total sales = what percentage of revenue comes from C001 and everyone above them
5. If that cumulative percentage is ≤ 80%, C001 is a top-tier "A" customer

Add `ABC Classification` to a table with `Customers[CustomerName]` and `Total Sales`, sorted by Total Sales descending.

---

### Step 8.2 — Pareto Analysis (80/20 Rule)

```dax
Pareto Flag =
VAR ThisProductSales = [Total Sales]
VAR GrandTotal = CALCULATE([Total Sales], ALL(Products[ProductName]))
VAR CumulativeAbove =
    SUMX(
        FILTER(
            ALL(Products[ProductName]),
            [Total Sales] >= ThisProductSales
        ),
        [Total Sales]
    )
RETURN
    IF(
        DIVIDE(CumulativeAbove, GrandTotal) <= 0.8,
        "Top 80%",
        "Bottom 20%"
    )
```

Put this in a table visual with `Products[ProductName]` and `Total Sales` sorted descending. The top-ranking products will be flagged "Top 80%" — these are your Pareto-critical items.

---

### Step 8.3 — RFM Customer Segmentation

RFM stands for **Recency**, **Frequency**, **Monetary** — the three axes used to segment customers by engagement quality.

```dax
Customer Segment =
VAR Recency =
    DATEDIFF(MAX(Sales[OrderDate]), TODAY(), DAY)
VAR Frequency =
    DISTINCTCOUNT(Sales[OrderID])
VAR Monetary = [Total Sales]
RETURN
    SWITCH(
        TRUE(),
        Recency <= 30  && Frequency >= 5 && Monetary >= 5000, "Champions",
        Recency <= 60  && Frequency >= 3 && Monetary >= 2000, "Loyal",
        Recency <= 90  && Frequency >= 2,                     "Potential Loyalists",
        Recency > 180,                                         "At Risk",
        "New Customers"
    )
```

**Understanding each variable:**
- `Recency` — how many days since their last order (smaller = more recent = better)
- `Frequency` — how many distinct orders they have placed (higher = more engaged)
- `Monetary` — how much they have spent (higher = more valuable)

Add `Customer Segment` to a table with customer names. Also create a **Donut chart** with `Customer Segment` as the legend and `Unique Customers` (count) as values to see the segment distribution.

> [!tip] Adjust thresholds for your data  
> The numbers in the SWITCH conditions (30 days, >= 5 orders, >= 5000 sales) depend on your business. For a business with more historical data, you might raise these thresholds significantly.

---

### Step 8.4 — Moving Average and Trend Detection

```dax
7 Day Moving Avg =
AVERAGEX(
    DATESINPERIOD(Calendar[Date], MAX(Calendar[Date]), -7, DAY),
    [Total Sales]
)

Trend vs Last Week =
VAR This7Day = [7 Day Moving Avg]
VAR Last7Day =
    CALCULATE(
        [7 Day Moving Avg],
        DATEADD(Calendar[Date], -7, DAY)
    )
RETURN
    SWITCH(
        TRUE(),
        This7Day > Last7Day * 1.05, "Strong Up",
        This7Day > Last7Day,         "Up",
        This7Day < Last7Day * 0.95, "Strong Down",
        This7Day < Last7Day,         "Down",
        "Stable"
    )
```

---

## Part 9 — Performance Optimization

### Step 9.1 — Variables (VAR ... RETURN)

Every time you reference a measure inside another measure, Power BI recalculates it. Variables avoid this.

**Without variables (slow — Total Sales calculated twice):**

```dax
Margin % Slow =
DIVIDE([Total Sales] - [Total Cost], [Total Sales])
```

**With variables (fast — each value calculated once):**

```dax
Total Cost =
SUMX(Sales, Sales[Quantity] * RELATED(Products[UnitCost]))

Margin % Fast =
VAR Sales = [Total Sales]
VAR Cost  = [Total Cost]
RETURN
    DIVIDE(Sales - Cost, Sales)
```

Variables also make complex measures **much easier to read and debug**. Name your variables descriptively.

---

### Step 9.2 — Avoid Nested CALCULATE

Nesting `CALCULATE` inside `CALCULATE` creates ambiguity in how filters combine and can produce unexpected results.

**Avoid this:**

```dax
Bad Pattern =
CALCULATE(
    CALCULATE([Total Sales], Products[Category] = "Electronics"),
    Sales[Region] = "North"
)
```

**Do this instead — both filters in one CALCULATE:**

```dax
Good Pattern =
CALCULATE(
    [Total Sales],
    Products[Category] = "Electronics",
    Sales[Region] = "North"
)
```

---

### Step 9.3 — KEEPFILTERS: Add Without Overriding

Normally, filter arguments in `CALCULATE` **override** any existing filters on the same column. `KEEPFILTERS` changes this behaviour — it **intersects** the new filter with existing ones instead.

```dax
Electronics Only =
CALCULATE([Total Sales], Products[Category] = "Electronics")
```

If a slicer has "Furniture" selected, the above measure ignores that slicer and shows Electronics anyway — because the `CALCULATE` filter overrides the slicer.

```dax
Electronics Respecting Slicer =
CALCULATE(
    [Total Sales],
    KEEPFILTERS(Products[Category] = "Electronics")
)
```

With `KEEPFILTERS`, if the slicer says "Furniture", this measure returns blank — because the slicer filter (Furniture) and the `KEEPFILTERS` (Electronics) intersect to nothing.

---

### Step 9.4 — Pre-filtering with Variables

```dax
Efficient High Value Calc =
VAR HighValueSales =
    FILTER(Sales, Sales[Amount] > 500)
RETURN
SUMX(HighValueSales, Sales[Amount] * Sales[Quantity])
```

By filtering into a variable first, the expensive `FILTER` operation runs once. The `SUMX` then iterates over the smaller already-filtered set — much more efficient than filtering inside the iteration.

---

### Step 9.5 — The 5 Most Common DAX Mistakes

Create a table in your Obsidian notes:

| # | Mistake | Wrong | Right |
|---|---|---|---|
| 1 | Using `/` for division | `[Sales] / [Units]` | `DIVIDE([Sales], [Units], 0)` |
| 2 | Nesting CALCULATE | `CALCULATE(CALCULATE(...))` | Single CALCULATE with multiple filters |
| 3 | Forgetting row context | `SUM(Sales[Amount])` in a calculated column | Use `Sales[Amount]` directly or `SUMX(RELATEDTABLE(...))` |
| 4 | FILTER instead of column filter | `FILTER(Sales, Sales[Region]="North")` | `CALCULATE([X], Sales[Region]="North")` |
| 5 | Not using VAR | Measure references in every line | Store in VAR, reference VAR |

---

## Part 10 — Error Handling

### Step 10.1 — DIVIDE: Safe Division

```dax
Safe Margin =
DIVIDE([Total Sales] - [Total Cost], [Total Sales], 0)
```

The third argument is the **alternate result** — what to return if the denominator is zero or blank. Using `0` prevents the dreaded "Infinity" or "Division by zero" errors.

---

### Step 10.2 — IFERROR and ISERROR

```dax
Safe Complex Calc =
IFERROR(
    DIVIDE([Total Sales], [Customer Count]) * 1.15,
    0
)
```

`IFERROR` catches any error (not just division by zero) and returns the alternate value. Use it as a last resort — it is better to understand and fix the root cause.

```dax
Is Calculation Valid =
IF(
    ISERROR([Margin % Fast]),
    "Check data",
    FORMAT([Margin % Fast], "0.0%")
)
```

---

### Step 10.3 — ISBLANK and COALESCE

```dax
Sales Or Zero =
IF(ISBLANK([Total Sales]), 0, [Total Sales])
```

Shorthand: adding 0 converts blank to 0 automatically:

```dax
Sales Or Zero v2 =
[Total Sales] + 0
```

`COALESCE` returns the first non-blank value from a list — perfect for fallback logic:

```dax
Best Available Sales =
COALESCE(
    [Total Sales],
    [Sales LY],
    0
)
```

If `[Total Sales]` is blank (no current data), it falls back to `[Sales LY]`. If that is also blank, it returns 0.

---

### Step 10.4 — HASONEVALUE for Safe Single-Selection Reads

```dax
Selected Category =
IF(
    HASONEVALUE(Products[Category]),
    VALUES(Products[Category]),
    "Multiple selected"
)
```

`VALUES(column)` returns a table. When exactly one value is selected, it behaves like a scalar. But if two values are selected, using `VALUES` as a scalar will throw an error. `HASONEVALUE` guards against this.

---

## Part 11 — Final Challenge Dashboard

### Build a complete 1-page Sales Performance Dashboard

Using everything you have learned, build a dashboard with these components:

#### Section 1: KPI Cards (top row)
Create these measures and display as card visuals:

```dax
Total Revenue = [Total Sales]

Total Profit =
SUMX(
    Sales,
    Sales[Amount] - (Sales[Quantity] * RELATED(Products[UnitCost]))
)

Profit Margin % =
DIVIDE([Total Profit], [Total Sales])

Active Customers =
DISTINCTCOUNT(Sales[CustomerID])

Avg Order Value =
DIVIDE([Total Sales], [Order Count])
```

#### Section 2: Trend Line Chart
- X axis: `Calendar[YearMonth]`
- Line 1: `Total Sales`
- Line 2: `3 Month Rolling Avg`
- Add a constant line at the average value (Analytics pane → Constant line → measure value)

#### Section 3: Regional Matrix
- Rows: `Sales[Region]`
- Columns: `Products[Category]`
- Values: `Total Sales`
- Conditional formatting: background color scale from white (low) to your accent color (high)

#### Section 4: Customer Leaderboard
- Table with: `Customers[CustomerName]`, `Total Sales`, `Customer Rank (Visible)`, `Customer Segment`, `ABC Classification`
- Sort by `Customer Rank` ascending
- Add a data bar on `Total Sales` column

#### Section 5: Slicers (top of page)
Add these slicers to filter the entire page:
- `Calendar[Year]` — dropdown or tile slicer
- `Products[Category]` — list slicer
- `Sales[Region]` — list slicer

#### Section 6: Dynamic Title
Add a text card at the top with this measure as the value:

```dax
Dashboard Title =
"RetailCo India — Sales Dashboard" &
UNICHAR(10) &
"Showing data for: " &
IF(HASONEVALUE(Calendar[Year]), VALUES(Calendar[Year]) & " | ", "All Years | ") &
IF(HASONEVALUE(Products[Category]), VALUES(Products[Category]) & " | ", "All Categories | ") &
IF(HASONEVALUE(Sales[Region]), VALUES(Sales[Region]), "All Regions")
```

---

### Checklist: Functions Covered

| Section | Functions |
|---|---|
| Aggregation | `SUM`, `SUMX`, `AVERAGE`, `AVERAGEX`, `COUNT`, `COUNTA`, `COUNTX`, `DISTINCTCOUNT`, `MIN`, `MAX`, `MINX`, `MAXX` |
| Filter | `CALCULATE`, `FILTER`, `ALL`, `ALLEXCEPT`, `ALLSELECTED`, `VALUES`, `DISTINCT`, `KEEPFILTERS` |
| Time | `TOTALYTD`, `TOTALQTD`, `TOTALMTD`, `SAMEPERIODLASTYEAR`, `DATEADD`, `DATESINPERIOD` |
| Logic | `IF`, `SWITCH`, `AND`, `OR`, `HASONEVALUE`, `IN` |
| Relationship | `RELATED`, `RELATEDTABLE`, `LOOKUPVALUE`, `USERELATIONSHIP` |
| Text | `CONCATENATE`, `CONCATENATEX`, `FORMAT`, `&` operator |
| Statistical | `MEDIAN`, `STDEV.P`, `VAR.P`, `PERCENTILE.INC`, `RANKX` |
| Advanced | ABC Classification, Pareto, RFM Segmentation, Moving Averages |
| Performance | `VAR...RETURN`, nested CALCULATE avoidance, `KEEPFILTERS`, pre-filtering |
| Error Handling | `DIVIDE`, `IFERROR`, `ISERROR`, `ISBLANK`, `COALESCE` |

---

> [!success] Lab Complete  
> You have built a fully functional DAX analytics layer on top of a real-world style dataset. Every formula in the cheatsheet has been applied in a meaningful, testable context. Save this Power BI file as `RetailCo_DAX_Lab.pbix` for reference.
