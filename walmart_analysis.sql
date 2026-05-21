-- BUSINESS PROBLEMS

-- 1. Find different payment methods, number of transactions,
--    and number of quantities sold

SELECT
    payment_method,
    COUNT(*) AS noof_method,
    SUM(quantity) AS num_qty_sold
FROM walmart__sales
GROUP BY payment_method;


-- 2. Identify the highest rated category of each branch
--    Display branch, category, and average rating

SELECT *
FROM (
    SELECT
        branch,
        category,
        AVG(rating) AS avg_rtg,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY AVG(rating) DESC
        ) AS rank
    FROM walmart__sales
    GROUP BY branch, category
) t
WHERE rank = 1;


-- 3. Identify the busiest day of each branch
--    based on number of transactions

SELECT *
FROM (
    SELECT
        branch,
        date,
        TO_CHAR(
            TO_DATE(date, 'DD/MM/YY'),
            'DAY'
        ) AS day,
        COUNT(*) AS num_transactions,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS rank
    FROM walmart__sales
    GROUP BY branch, date
) t
WHERE rank = 1;


-- 4. Find payment method and quantity sold

SELECT
    payment_method,
    SUM(quantity) AS no_of_sold
FROM walmart__sales
GROUP BY payment_method;


-- 5. Determine average, minimum, and maximum rating
--    of category for each city

SELECT
    city,
    category,
    MIN(rating) AS minrating,
    AVG(rating) AS avgrating,
    MAX(rating) AS maxrating
FROM walmart__sales
GROUP BY city, category;


-- 6. List the profit of category from high to low

SELECT
    category,
    SUM(total * profit_margin) AS total_profit
FROM walmart__sales
GROUP BY category
ORDER BY total_profit DESC;


-- 7. Determine the most common payment method of each branch

WITH payment_trns AS (
    SELECT
        branch,
        payment_method,
        COUNT(*) AS no_transactions,
        RANK() OVER (
            PARTITION BY branch
            ORDER BY COUNT(*) DESC
        ) AS rank
    FROM walmart__sales
    GROUP BY branch, payment_method
)

SELECT *
FROM payment_trns
WHERE rank = 1;


-- 8. Categorize sales into Morning, Afternoon, and Evening shifts
--    and count number of invoices in each shift

SELECT
    branch,
    CASE
        WHEN EXTRACT(HOUR FROM (time::time)) < 12
            THEN 'Morning'

        WHEN EXTRACT(HOUR FROM (time::time)) BETWEEN 12 AND 17
            THEN 'Afternoon'

        ELSE 'Evening'
    END AS day_time,
    COUNT(*) AS total_invoices
FROM walmart__sales
GROUP BY branch, day_time
ORDER BY branch, total_invoices;


-- 9. Identify top 5 branches with highest decrease ratio
--    in revenue compared to last year (2022 vs 2023)

WITH revenue_2022 AS (
    SELECT
        branch,
        SUM(total) AS revenue
    FROM walmart__sales
    WHERE EXTRACT(
        YEAR FROM TO_DATE(date, 'DD/MM/YY')
    ) = 2022
    GROUP BY branch
),

revenue_2023 AS (
    SELECT
        branch,
        SUM(total) AS revenue
    FROM walmart__sales
    WHERE EXTRACT(
        YEAR FROM TO_DATE(date, 'DD/MM/YY')
    ) = 2023
    GROUP BY branch
)

SELECT
    ls.branch,
    ls.revenue AS revenue_2022,
    cs.revenue AS revenue_2023,

    ROUND(
        (
            (ls.revenue - cs.revenue)::numeric
            / ls.revenue::numeric
        ) * 100,
        2
    ) AS decrease_ratio

FROM revenue_2022 AS ls

JOIN revenue_2023 AS cs
ON ls.branch = cs.branch

WHERE ls.revenue > cs.revenue

ORDER BY decrease_ratio DESC
LIMIT 5;