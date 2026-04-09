USE hotel_db;

-- Q1. For every user in the system, get the user_id and last booked room_no

SELECT b.user_id, b.room_no
FROM bookings b
JOIN (
    SELECT user_id, MAX(booking_date) AS last_booking_date
    FROM bookings
    GROUP BY user_id
) x
ON b.user_id = x.user_id
AND b.booking_date = x.last_booking_date;


-- Q2. Get booking_id and total billing amount of every booking created in November, 2021


SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc
    ON b.booking_id = bc.booking_id
JOIN items i
    ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;


-- Q3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000

SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i
    ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- Q4: most ordered and least ordered item of each month of year 2021

WITH monthly_item_orders AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS order_month,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY DATE_FORMAT(bc.bill_date, '%Y-%m'), i.item_name
),
ranked_items AS (
    SELECT
        order_month,
        item_name,
        total_quantity,
        ROW_NUMBER() OVER (
            PARTITION BY order_month
            ORDER BY total_quantity DESC, item_name
        ) AS most_rank,
        ROW_NUMBER() OVER (
            PARTITION BY order_month
            ORDER BY total_quantity ASC, item_name
        ) AS least_rank
    FROM monthly_item_orders
)
SELECT
    order_month,
    item_name,
    total_quantity,
    CASE
        WHEN most_rank = 1 THEN 'Most Ordered'
        WHEN least_rank = 1 THEN 'Least Ordered'
    END AS order_type
FROM ranked_items
WHERE most_rank = 1 OR least_rank = 1
ORDER BY order_month, order_type DESC;

-- Q5: customers with the second highest bill value of each month of year 2021

WITH bill_totals AS (
    SELECT
        DATE_FORMAT(bc.bill_date, '%Y-%m') AS bill_month,
        u.user_id,
        u.name,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b
        ON bc.booking_id = b.booking_id
    JOIN users u
        ON b.user_id = u.user_id
    JOIN items i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY DATE_FORMAT(bc.bill_date, '%Y-%m'), u.user_id, u.name, bc.bill_id
),
ranked_bills AS (
    SELECT
        bill_month,
        user_id,
        name,
        bill_id,
        bill_amount,
        DENSE_RANK() OVER (
            PARTITION BY bill_month
            ORDER BY bill_amount DESC
        ) AS bill_rank
    FROM bill_totals
)
SELECT
    bill_month,
    user_id,
    name,
    bill_id,
    bill_amount
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY bill_month;