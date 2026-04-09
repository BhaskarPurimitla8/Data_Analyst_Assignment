USE hotel_db;

-- Q1: revenue from each sales channel in year 2021
SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE datetime >= '2021-01-01'
  AND datetime < '2022-01-01'
GROUP BY sales_channel;


-- Q2: top 10 most valuable customers in 2021
SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c
    ON cs.uid = c.uid
WHERE cs.datetime >= '2021-01-01'
  AND cs.datetime < '2022-01-01'
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;

-- Q3: month wise revenue, expense, profit, status for 2021
WITH revenue AS (
    SELECT
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    WHERE datetime >= '2021-01-01'
      AND datetime < '2022-01-01'
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
),
expense AS (
    SELECT
        DATE_FORMAT(datetime, '%Y-%m') AS month,
        SUM(amount) AS total_expense
    FROM expenses
    WHERE datetime >= '2021-01-01'
      AND datetime < '2022-01-01'
    GROUP BY DATE_FORMAT(datetime, '%Y-%m')
)
SELECT
    r.month,
    r.total_revenue,
    IFNULL(e.total_expense, 0) AS total_expense,
    (r.total_revenue - IFNULL(e.total_expense, 0)) AS profit,
    CASE
        WHEN (r.total_revenue - IFNULL(e.total_expense, 0)) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
LEFT JOIN expense e
    ON r.month = e.month
ORDER BY r.month;


-- Q4: for each city, most profitable clinic for November 2021
WITH sales_data AS (
    SELECT
        c.city,
        c.cid,
        c.clinic_name,
        SUM(cs.amount) AS revenue
    FROM clinic_sales cs
    JOIN clinics c
        ON cs.cid = c.cid
    WHERE cs.datetime >= '2021-11-01'
      AND cs.datetime < '2021-12-01'
    GROUP BY c.city, c.cid, c.clinic_name
),
expense_data AS (
    SELECT
        c.city,
        c.cid,
        c.clinic_name,
        SUM(e.amount) AS expense
    FROM expenses e
    JOIN clinics c
        ON e.cid = c.cid
    WHERE e.datetime >= '2021-11-01'
      AND e.datetime < '2021-12-01'
    GROUP BY c.city, c.cid, c.clinic_name
),
profit_data AS (
    SELECT
        s.city,
        s.cid,
        s.clinic_name,
        s.revenue,
        IFNULL(e.expense, 0) AS expense,
        (s.revenue - IFNULL(e.expense, 0)) AS profit
    FROM sales_data s
    LEFT JOIN expense_data e
        ON s.cid = e.cid
),
ranked_clinics AS (
    SELECT
        city,
        cid,
        clinic_name,
        revenue,
        expense,
        profit,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY profit DESC
        ) AS rn
    FROM profit_data
)
SELECT
    city,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ranked_clinics
WHERE rn = 1
ORDER BY city;

-- Q5: for each state, second least profitable clinic for November 2021
WITH sales_data AS (
    SELECT
        c.state,
        c.cid,
        c.clinic_name,
        SUM(cs.amount) AS revenue
    FROM clinic_sales cs
    JOIN clinics c
        ON cs.cid = c.cid
    WHERE cs.datetime >= '2021-11-01'
      AND cs.datetime < '2021-12-01'
    GROUP BY c.state, c.cid, c.clinic_name
),
expense_data AS (
    SELECT
        c.state,
        c.cid,
        c.clinic_name,
        SUM(e.amount) AS expense
    FROM expenses e
    JOIN clinics c
        ON e.cid = c.cid
    WHERE e.datetime >= '2021-11-01'
      AND e.datetime < '2021-12-01'
    GROUP BY c.state, c.cid, c.clinic_name
),
profit_data AS (
    SELECT
        s.state,
        s.cid,
        s.clinic_name,
        s.revenue,
        IFNULL(e.expense, 0) AS expense,
        (s.revenue - IFNULL(e.expense, 0)) AS profit
    FROM sales_data s
    LEFT JOIN expense_data e
        ON s.cid = e.cid
),
ranked_clinics AS (
    SELECT
        state,
        cid,
        clinic_name,
        revenue,
        expense,
        profit,
        ROW_NUMBER() OVER (
            PARTITION BY state
            ORDER BY profit ASC
        ) AS rn
    FROM profit_data
)
SELECT
    state,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ranked_clinics
WHERE rn = 2
ORDER BY state;