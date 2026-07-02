-- ==========================================================
-- Project : Real Estate Market Intelligence Platform
-- File    : 02_business_questions.sql
-- Author  : Faizan Shaikh
-- Purpose : Business Analysis Queries
-- ==========================================================


-- ==========================================================
-- Business Question 1
-- Which city has the highest average property price?
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.price_in_lakhs),2) AS average_price_lakhs
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
ORDER BY average_price_lakhs DESC;


-- ==========================================================
-- Business Question 2
-- Which localities have the highest average property prices?
-- ==========================================================

SELECT
    dl.city,
    dl.locality,
    ROUND(AVG(fp.price_in_lakhs),2) AS average_price_lakhs
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY
    dl.city,
    dl.locality
ORDER BY average_price_lakhs DESC;


-- ==========================================================
-- Business Question 3
-- Which cities have the highest number of properties?
-- ==========================================================

SELECT
    dl.city,
    COUNT(*) AS total_properties
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
ORDER BY total_properties DESC;


-- ==========================================================
-- Business Question 4
-- Which BHK category has the highest average property price?
-- ==========================================================

SELECT
    bhk,
    ROUND(AVG(price_in_lakhs),2) AS average_price_lakhs
FROM fact_property
GROUP BY bhk
ORDER BY average_price_lakhs DESC;


-- ==========================================================
-- Business Question 5
-- Which property type has the highest average property price?
-- ==========================================================

SELECT
    dp.property_type,
    ROUND(AVG(fp.price_in_lakhs),2) AS average_price_lakhs
FROM fact_property fp
JOIN dim_property dp
    ON fp.property_dim_id = dp.property_dim_id
GROUP BY dp.property_type
ORDER BY average_price_lakhs DESC;


-- ==========================================================
-- Business Question 6
-- Which cities have an average property price higher than
-- the overall average property price?
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.price_in_lakhs), 2) AS average_price_lakhs
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
HAVING AVG(fp.price_in_lakhs) >
(
    SELECT AVG(price_in_lakhs)
    FROM fact_property
)
ORDER BY average_price_lakhs DESC;


-- ==========================================================
-- Business Question 7
-- Which cities have older properties than average?
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.age_of_property), 2) AS average_age
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
HAVING AVG(fp.age_of_property) >
(
    SELECT AVG(age_of_property)
    FROM fact_property
)
ORDER BY average_age DESC;


-- ==========================================================
-- Business Question 8
-- Which cities have the lowest average price per square foot?
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.price_per_sqft), 2) AS average_price_per_sqft
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
ORDER BY average_price_per_sqft ASC;


-- ==========================================================
-- Business Question 9
-- Which property types are most common?
-- ==========================================================

SELECT
    dp.property_type,
    COUNT(*) AS total_properties
FROM fact_property fp
JOIN dim_property dp
    ON fp.property_dim_id = dp.property_dim_id
GROUP BY dp.property_type
ORDER BY total_properties DESC;


-- ==========================================================
-- Business Question 10
-- Which cities have the highest average number of nearby schools?
-- ==========================================================

SELECT
    dl.city,
    ROUND(AVG(fp.nearby_schools), 2) AS average_schools
FROM fact_property fp
JOIN dim_location dl
    ON fp.location_id = dl.location_id
GROUP BY dl.city
ORDER BY average_schools DESC;