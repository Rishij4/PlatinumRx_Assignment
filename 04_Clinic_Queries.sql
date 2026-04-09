--  # Solutions for Part B (Questions 1-5)

-- Q1 Find the revenue we got from each sales channel in a given year 
SELECT sales_channel,
       SUM(amount) AS revenue
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime)=2021
GROUP BY sales_channel;

-- Q2 Find top 10 the most valuable customers for a given year
SELECT uid,
       SUM(amount) AS total_spent
FROM clinic_sales
WHERE EXTRACT(YEAR FROM datetime)=2021
GROUP BY uid
ORDER BY total_spent DESC
LIMIT 10;

-- Q3 Find month wise revenue, expense, profit , status (profitable / not-profitable) for a given year 
WITH r AS (
    SELECT EXTRACT(MONTH FROM datetime) m, SUM(amount) rev
    FROM clinic_sales
    WHERE EXTRACT(YEAR FROM datetime)=2021
    GROUP BY m
),
e AS (
    SELECT EXTRACT(MONTH FROM datetime) m, SUM(amount) exp
    FROM expenses
    WHERE EXTRACT(YEAR FROM datetime)=2021
    GROUP BY m
)
SELECT r.m, r.rev, e.exp,
       (r.rev - e.exp) profit,
       CASE WHEN (r.rev - e.exp) > 0 THEN 'Profitable'
            ELSE 'Not Profitable' END status
FROM r JOIN e ON r.m=e.m;

-- Q4 For each city find the most profitable clinic for a given month 
WITH cp AS (
    SELECT c.city, c.cid,
           SUM(cs.amount)-COALESCE(SUM(e.amount),0) profit,
           RANK() OVER (PARTITION BY c.city ORDER BY SUM(cs.amount)-COALESCE(SUM(e.amount),0) DESC) rnk
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid=cs.cid
    LEFT JOIN expenses e ON c.cid=e.cid
    WHERE EXTRACT(MONTH FROM cs.datetime)=9
    GROUP BY c.city, c.cid
)
SELECT * FROM cp WHERE rnk=1;

-- Q5 For each state find the second least profitable clinic for a given month
WITH cp AS (
    SELECT c.state, c.cid,
           SUM(cs.amount)-COALESCE(SUM(e.amount),0) profit,
           RANK() OVER (PARTITION BY c.state ORDER BY SUM(cs.amount)-COALESCE(SUM(e.amount),0) ASC) rnk
    FROM clinics c
    LEFT JOIN clinic_sales cs ON c.cid=cs.cid
    LEFT JOIN expenses e ON c.cid=e.cid
    WHERE EXTRACT(MONTH FROM cs.datetime)=9
    GROUP BY c.state, c.cid
)
SELECT * FROM cp WHERE rnk=2;
