 --#Solutions for Part A (Questions 1-5)

-- Q1 For every user in the system, get the user_id and last booked room_no
SELECT user_id, room_no
FROM (
    SELECT user_id, room_no,
           ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY booking_date DESC) rn
    FROM bookings
) t WHERE rn=1;

-- Q2 Get booking_id and total billing amount of every booking created in November, 2021
SELECT b.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE EXTRACT(MONTH FROM b.booking_date)=11
  AND EXTRACT(YEAR FROM b.booking_date)=2021
GROUP BY b.booking_id;

-- Q3 Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000 
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE EXTRACT(MONTH FROM bc.bill_date)=10
  AND EXTRACT(YEAR FROM bc.bill_date)=2021
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

-- Q4 Determine the most ordered and least ordered item of each month of year 2021 
WITH item_orders AS (
    SELECT EXTRACT(MONTH FROM bill_date) AS month,
           item_id,
           SUM(item_quantity) qty,
           RANK() OVER (PARTITION BY EXTRACT(MONTH FROM bill_date)
                        ORDER BY SUM(item_quantity) DESC) r1,
           RANK() OVER (PARTITION BY EXTRACT(MONTH FROM bill_date)
                        ORDER BY SUM(item_quantity) ASC) r2
    FROM booking_commercials
    WHERE EXTRACT(YEAR FROM bill_date)=2021
    GROUP BY month, item_id
)
SELECT * FROM item_orders WHERE r1=1 OR r2=1;

-- Q5 Find the customers with the second highest bill value of each month of year 2021
WITH monthly_bills AS (
    SELECT EXTRACT(MONTH FROM bc.bill_date) month,
           b.user_id,
           SUM(bc.item_quantity * i.item_rate) total,
           RANK() OVER (PARTITION BY EXTRACT(MONTH FROM bc.bill_date)
                        ORDER BY SUM(bc.item_quantity * i.item_rate) DESC) rnk
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE EXTRACT(YEAR FROM bc.bill_date)=2021
    GROUP BY month, b.user_id
)
SELECT * FROM monthly_bills WHERE rnk=2;
