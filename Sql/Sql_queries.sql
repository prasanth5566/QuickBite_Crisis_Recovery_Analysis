SELECT 'dim_customer' AS table_name, COUNT(*) AS row_count FROM dim_customer
UNION ALL
SELECT 'dim_delivery_partner', COUNT(*) FROM dim_delivery_partner_
UNION ALL
SELECT 'dim_menu_item', COUNT(*) FROM dim_menu_item
UNION ALL
SELECT 'dim_restaurant', COUNT(*) FROM dim_restaurant
UNION ALL
SELECT 'fact_delivery_performance', COUNT(*) FROM fact_delivery_performance
UNION ALL
SELECT 'fact_order_items', COUNT(*) FROM fact_order_items
UNION ALL
SELECT 'fact_orders', COUNT(*) FROM fact_orders
UNION ALL
SELECT 'fact_ratings', COUNT(*) FROM fact_ratings;

SELECT COUNT(*) AS missing_customers
FROM fact_orders f
LEFT JOIN dim_customer d ON f.customer_id = d.customer_id
WHERE d.customer_id IS NULL;


SELECT COUNT(*) AS missing_restaurants
FROM fact_orders f
LEFT JOIN dim_restaurant r ON f.restaurant_id = r.restaurant_id
WHERE r.restaurant_id IS NULL;

SELECT COUNT(*) AS missing_partners
FROM fact_orders f
LEFT JOIN dim_delivery_partner_ p ON f.delivery_partner_id = p.delivery_partner_id
WHERE p.delivery_partner_id IS NULL;

SELECT 
    MIN(order_timestamp) AS first_order_date,
    MAX(order_timestamp) AS last_order_date
FROM fact_orders;

SELECT order_id, COUNT(*) AS cnt
FROM fact_orders
GROUP BY order_id
HAVING cnt > 1;

SELECT order_id, order_timestamp
FROM fact_orders
WHERE order_timestamp IS NULL
LIMIT 10;

-- Pre Analysis codes as per given pdf

-- Monthly Orders: Compare total orders across pre-crisis (Jan–May 2025) vs crisis (Jun–Sep 2025). How severe is the decline? 
select  year(order_timestamp) as order_year,
month(order_timestamp) as order_month,
count(*) as total_orders
from fact_orders
where  order_timestamp is not null
group by order_year,order_month
order by order_year,order_month;

-- Which top 5 city groups experienced the highest percentage decline in orders during the crisis period compared to the pre-crisis period? 

SELECT     
    dr.city,     
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END) AS pre_crisis_orders,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END) AS crisis_orders,
    ROUND(
        (
            (
                SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END)
                - SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END)
            )
            / NULLIF(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END), 0)
            * 100
        ), 
        2
    ) AS percentage_change
FROM fact_orders fo
JOIN dim_restaurant dr ON fo.restaurant_id = dr.restaurant_id
WHERE YEAR(fo.order_timestamp) = 2025
GROUP BY dr.city
ORDER BY percentage_change ASC
LIMIT 5;

-- Among restaurants with at least 50 pre-crisis orders, which top 10 high-volume restaurants experienced the largest percentage decline in order counts during the crisis period?

SELECT
    dr.restaurant_id,
    dr.restaurant_name,
    dr.city,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END) AS pre_crisis_orders,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END) AS crisis_orders,
    ROUND(
        (SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END) -
         SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END)) /
         SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END) * 100,
        2
    ) AS percentage_change
FROM fact_orders fo
JOIN dim_restaurant dr ON fo.restaurant_id = dr.restaurant_id
WHERE YEAR(fo.order_timestamp) = 2025
GROUP BY dr.restaurant_id, dr.restaurant_name, dr.city
HAVING pre_crisis_orders >= 10
ORDER BY percentage_change ASC
LIMIT 10;




-- Cancellation Analysis: What is the cancellation rate trend pre-crisis vs crisis, and which cities are most affected? 

SELECT 
    dr.city,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) AS pre_crisis_cancelled,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END) AS pre_crisis_total,
    ROUND(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) /
          NULLIF(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END), 0) * 100, 2) AS pre_crisis_cancel_rate,

    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) AS crisis_cancelled,
    SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END) AS crisis_total,
    ROUND(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) /
          NULLIF(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END), 0) * 100, 2) AS crisis_cancel_rate,

    ROUND(
        (
            (SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) /
             NULLIF(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 6 AND 9 THEN 1 ELSE 0 END), 0))
            -
            (SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 AND fo.is_cancelled = 'Y' THEN 1 ELSE 0 END) /
             NULLIF(SUM(CASE WHEN MONTH(fo.order_timestamp) BETWEEN 1 AND 5 THEN 1 ELSE 0 END), 0))
        ) * 100, 2
    ) AS cancel_rate_change
FROM fact_orders fo
JOIN dim_restaurant dr ON fo.restaurant_id = dr.restaurant_id
WHERE YEAR(fo.order_timestamp) = 2025
GROUP BY dr.city
ORDER BY cancel_rate_change DESC;

-- Delivery SLA: Measure average delivery time across phases. Did SLA compliance worsen significantly in the crisis period?
SELECT
    CASE
        WHEN MONTH(o.order_timestamp) BETWEEN 1 AND 5 THEN 'Pre-Crisis (Jan–May 2025)'
        WHEN MONTH(o.order_timestamp) BETWEEN 6 AND 9 THEN 'Crisis (Jun–Sep 2025)'
    END AS period,
    ROUND(AVG(d.actual_delivery_time_mins), 2) AS avg_actual_delivery_time,
    ROUND(AVG(d.expected_delivery_time_mins), 2) AS avg_expected_delivery_time,
    ROUND(AVG(d.actual_delivery_time_mins - d.expected_delivery_time_mins), 2) AS avg_delay
FROM fact_delivery_performance d
JOIN fact_orders o 
    ON d.order_id = o.order_id
WHERE YEAR(o.order_timestamp) = 2025
  AND MONTH(o.order_timestamp) BETWEEN 1 AND 9
GROUP BY period
ORDER BY period;

-- Ratings Fluctuation: Track average customer rating month-by-month. Which months saw the sharpest drop?

SELECT 
    DATE_FORMAT(review_timestamp, '%Y-%m') AS month_year,
    ROUND(AVG(rating), 2) AS avg_rating,
    COUNT(rating) AS total_reviews
FROM fact_ratings
WHERE review_timestamp IS NOT NULL
GROUP BY month_year
ORDER BY month_year;

-- During the crisis period, identify the most frequently occurring negative keywords in customer review texts
SELECT word, COUNT(*) AS frequency
FROM (
    SELECT SUBSTRING_INDEX(SUBSTRING_INDEX(review_text, ' ', n.n), ' ', -1) AS word
    FROM fact_ratings
    JOIN (
        SELECT a.N + b.N * 10 + 1 AS n
        FROM 
            (SELECT 0 AS N UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4
             UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9) a,
            (SELECT 0 AS N UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4
             UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9) b
    ) n
    WHERE (sentiment_score < 0 OR rating <= 2.5)
      AND review_timestamp BETWEEN '2025-06-01' AND '2025-09-30'
      AND review_text IS NOT NULL
      AND review_text <> ''
) AS words
WHERE word NOT IN ('the','and','is','a','to','of','in','for','on','with','was','this','that')
GROUP BY word
ORDER BY frequency DESC
LIMIT 10;

-- Estimate revenue loss from pre-crisis vs crisis (based on subtotal, discount, and delivery fee)
select 
case 
     when month(order_timestamp)  between 1 and 5 Then "pre_crisis"
     when month(order_timestamp) between 6 and 9 then "crisis"
End AS Phase,

Round(sum(subtotal_amount - discount_amount +delivery_fee),2) AS total_revenue,
count(order_id) AS total_orders,
Round(sum(subtotal_amount-discount_amount+delivery_fee)/count(order_id),2) as average_revenue_per_order
from fact_orders
where year(order_timestamp) =2025
group by phase
order by phase DESC;

-- Alternate code to know the percentage drop
SELECT
    ROUND(SUM(CASE 
                  WHEN MONTH(order_timestamp) BETWEEN 1 AND 5 THEN 
                      subtotal_amount - discount_amount + delivery_fee 
                  ELSE 0 
              END), 2) AS pre_crisis_revenue,

    ROUND(SUM(CASE 
                  WHEN MONTH(order_timestamp) BETWEEN 6 AND 9 THEN 
                      subtotal_amount - discount_amount + delivery_fee 
                  ELSE 0 
              END), 2) AS crisis_revenue,

    ROUND(
        (
            (SUM(CASE 
                    WHEN MONTH(order_timestamp) BETWEEN 6 AND 9 THEN 
                        subtotal_amount - discount_amount + delivery_fee 
                    ELSE 0 
                END)
            -
            SUM(CASE 
                    WHEN MONTH(order_timestamp) BETWEEN 1 AND 5 THEN 
                        subtotal_amount - discount_amount + delivery_fee 
                    ELSE 0 
                END)
            )
            /
            SUM(CASE 
                    WHEN MONTH(order_timestamp) BETWEEN 1 AND 5 THEN 
                        subtotal_amount - discount_amount + delivery_fee 
                    ELSE 0 
                END)
        ) * 100
    , 2) AS revenue_percentage_change
FROM fact_orders
WHERE YEAR(order_timestamp) = 2025;


-- Among customers who placed five or more orders before the crisis, determine how many stopped ordering during the crisis, and out of those, how many had an average rating above 4.5? 

WITH pre_crisis_orders AS (
    SELECT 
        customer_id,
        COUNT(*) AS pre_crisis_order_count
    FROM fact_orders
    WHERE YEAR(order_timestamp) = 2025
      AND MONTH(order_timestamp) BETWEEN 1 AND 5
      AND is_cancelled = 'N'
    GROUP BY customer_id
),
crisis_orders AS (
    SELECT 
        customer_id,
        COUNT(*) AS crisis_order_count
    FROM fact_orders
    WHERE YEAR(order_timestamp) = 2025
      AND MONTH(order_timestamp) BETWEEN 6 AND 9
      AND is_cancelled = 'N'
    GROUP BY customer_id
),
pre_crisis_ratings AS (
    SELECT 
        fr.customer_id,
        AVG(fr.rating) AS avg_rating_pre_crisis
    FROM fact_ratings fr
    JOIN fact_orders fo 
        ON fr.order_id = fo.order_id
    WHERE YEAR(fo.order_timestamp) = 2025
      AND MONTH(fo.order_timestamp) BETWEEN 1 AND 5
    GROUP BY fr.customer_id
)
SELECT
    COUNT(DISTINCT pco.customer_id) AS total_loyal_customers,
    COUNT(DISTINCT CASE WHEN COALESCE(co.crisis_order_count, 0) = 0 THEN pco.customer_id END) AS churned_customers,
    COUNT(DISTINCT CASE 
                      WHEN COALESCE(co.crisis_order_count, 0) = 0 
                       AND pr.avg_rating_pre_crisis > 4.5 
                      THEN pco.customer_id 
                   END) AS high_rating_churned_customers
FROM pre_crisis_orders pco
LEFT JOIN crisis_orders co 
    ON pco.customer_id = co.customer_id
LEFT JOIN pre_crisis_ratings pr 
    ON pco.customer_id = pr.customer_id
WHERE pco.pre_crisis_order_count >= 5;

-- Which high-value customers (top 5% by total spend before the crisis) showed the largest drop in order frequency and ratings during the crisis? What common patterns (e.g., location, cuisine preference, delivery delays) do they share?

WITH pre_crisis_spend AS (
    SELECT 
        customer_id,
        SUM(subtotal_amount - discount_amount + delivery_fee) AS total_spend
    FROM fact_orders
    WHERE YEAR(order_timestamp) = 2025
      AND MONTH(order_timestamp) BETWEEN 1 AND 5
      AND is_cancelled = 'N'
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT 
        customer_id,
        total_spend,
        PERCENT_RANK() OVER (ORDER BY total_spend DESC) AS spend_percentile
    FROM pre_crisis_spend
)
SELECT * 
FROM ranked_customers
WHERE spend_percentile <= 0.05;

-- Compare order frequency & rating drop
WITH pre_crisis_spend AS (
    SELECT 
        customer_id,
        SUM(subtotal_amount - discount_amount + delivery_fee) AS total_spend
    FROM fact_orders
    WHERE YEAR(order_timestamp) = 2025
      AND MONTH(order_timestamp) BETWEEN 1 AND 5
      AND is_cancelled = 'N'
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT 
        customer_id,
        total_spend,
        PERCENT_RANK() OVER (ORDER BY total_spend DESC) AS spend_percentile
    FROM pre_crisis_spend
),
pre_crisis_metrics AS (
    SELECT 
        fo.customer_id,
        COUNT(*) AS pre_orders,
        AVG(fr.rating) AS pre_rating
    FROM fact_orders fo
    LEFT JOIN fact_ratings fr ON fo.order_id = fr.order_id
    WHERE YEAR(fo.order_timestamp) = 2025
      AND MONTH(fo.order_timestamp) BETWEEN 1 AND 5
      AND fo.is_cancelled = 'N'
    GROUP BY fo.customer_id
),
crisis_metrics AS (
    SELECT 
        fo.customer_id,
        COUNT(*) AS crisis_orders,
        AVG(fr.rating) AS crisis_rating
    FROM fact_orders fo
    LEFT JOIN fact_ratings fr ON fo.order_id = fr.order_id
    WHERE YEAR(fo.order_timestamp) = 2025
      AND MONTH(fo.order_timestamp) BETWEEN 6 AND 9
      AND fo.is_cancelled = 'N'
    GROUP BY fo.customer_id
)
SELECT 
    r.customer_id,
    r.total_spend,
    pc.pre_orders,
    COALESCE(cr.crisis_orders, 0) AS crisis_orders,
    ROUND(((COALESCE(cr.crisis_orders, 0) - pc.pre_orders) / pc.pre_orders) * 100, 2) AS order_drop_pct,
    pc.pre_rating,
    cr.crisis_rating,
    ROUND((COALESCE(cr.crisis_rating, 0) - COALESCE(pc.pre_rating, 0)), 2) AS rating_drop
FROM ranked_customers r
LEFT JOIN pre_crisis_metrics pc ON r.customer_id = pc.customer_id
LEFT JOIN crisis_metrics cr ON r.customer_id = cr.customer_id
WHERE r.spend_percentile <= 0.05
ORDER BY order_drop_pct ASC, rating_drop ASC
LIMIT 10;

select user(),current_user()