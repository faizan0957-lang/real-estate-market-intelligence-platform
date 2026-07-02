-- ==========================================================
-- Project : Real Estate Market Intelligence Platform
-- File    : 03_advanced_queries.sql
-- Author  : Faizan Shaikh
-- Purpose : Advanced SQL Queries
-- ==========================================================

-- ==========================================================
-- Query 1
-- Rank cities by average property price
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.price_in_lakhs),2) AS average_price_lakhs,

    RANK() OVER(
        ORDER BY AVG(fp.price_in_lakhs) DESC
    ) AS city_rank

FROM fact_property fp

JOIN dim_location dl
ON fp.location_id = dl.location_id

GROUP BY dl.city

ORDER BY city_rank;


-- ==========================================================
-- Query 2
-- Top 5 Premium Localities
-- ==========================================================

SELECT

    dl.city,
    dl.locality,

    ROUND(AVG(fp.price_in_lakhs),2)
        AS average_price

FROM fact_property fp

JOIN dim_location dl

ON fp.location_id = dl.location_id

GROUP BY
dl.city,
dl.locality

ORDER BY average_price DESC

LIMIT 5;


-- ==========================================================
-- Query 3
-- Property Price Classification
-- ==========================================================

SELECT

property_id,

price_in_lakhs,

CASE

WHEN price_in_lakhs < 100
THEN 'Budget'

WHEN price_in_lakhs BETWEEN 100 AND 300
THEN 'Mid Range'

ELSE 'Luxury'

END AS property_category

FROM fact_property;


-- ==========================================================
-- Query 4
-- Cities Above National Average
-- ==========================================================

WITH national_average AS (

SELECT

AVG(price_in_lakhs) avg_price

FROM fact_property

)

SELECT

dl.city,

ROUND(AVG(fp.price_in_lakhs),2)
AS average_price

FROM fact_property fp

JOIN dim_location dl

ON fp.location_id=dl.location_id

GROUP BY dl.city

HAVING AVG(fp.price_in_lakhs) >

(SELECT avg_price
FROM national_average)

ORDER BY average_price DESC;


-- ==========================================================
-- Query 5
-- Highest Priced Property in Every City
-- ==========================================================

WITH ranked_properties AS (

SELECT

dl.city,

fp.property_id,

fp.price_in_lakhs,

ROW_NUMBER()

OVER(

PARTITION BY dl.city

ORDER BY fp.price_in_lakhs DESC

) AS rn

FROM fact_property fp

JOIN dim_location dl

ON fp.location_id=dl.location_id

)

SELECT *

FROM ranked_properties

WHERE rn=1;


-- ==========================================================
-- Query 6
-- Compare every property with National Average
-- ==========================================================

SELECT

property_id,

price_in_lakhs,

ROUND(

AVG(price_in_lakhs)

OVER(),

2

)

AS national_average,

ROUND(

price_in_lakhs

-

AVG(price_in_lakhs)

OVER(),

2

)

AS price_difference

FROM fact_property;


-- ==========================================================
-- Query 7
-- Running Average Property Price
-- ==========================================================

SELECT

property_id,

price_in_lakhs,

ROUND(

AVG(price_in_lakhs)

OVER(

ORDER BY property_id

),

2

)

AS running_average

FROM fact_property;


-- ==========================================================
-- Query 8
-- Rank Property Types
-- ==========================================================

SELECT

dp.property_type,

ROUND(

AVG(fp.price_in_lakhs),

2

)

AS average_price,

DENSE_RANK()

OVER(

ORDER BY AVG(fp.price_in_lakhs) DESC

)

AS ranking

FROM fact_property fp

JOIN dim_property dp

ON fp.property_dim_id=dp.property_dim_id

GROUP BY dp.property_type;