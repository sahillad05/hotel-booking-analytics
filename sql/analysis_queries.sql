--Cancellation Rate by Hotel Type
SELECT 
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled)*100.0 / COUNT(*), 2) AS cancellation_rate
FROM hotel_bookings
GROUP BY hotel;


--Monthly Booking Trends
SELECT 
    DATE_TRUNC('month', arrival_date) AS month,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY month
ORDER BY month;


--Revenue by Customer Type
SELECT 
    customer_type,
    ROUND(SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS total_revenue
FROM hotel_bookings
WHERE is_canceled = 0
GROUP BY customer_type
ORDER BY total_revenue DESC;


--Average Stay Duration
SELECT 
    ROUND(AVG(stays_in_week_nights + stays_in_weekend_nights), 2) AS avg_stay
FROM hotel_bookings;


--Lead Time vs Cancellation
SELECT 
    CASE 
        WHEN lead_time < 50 THEN 'Short'
        WHEN lead_time BETWEEN 50 AND 150 THEN 'Medium'
        ELSE 'Long'
    END AS lead_category,
    COUNT(*) AS total,
    SUM(is_canceled) AS canceled,
    ROUND(SUM(is_canceled)*100.0 / COUNT(*), 2) AS cancellation_rate
FROM hotel_bookings
GROUP BY lead_category;


--Top Countries by Bookings
SELECT 
    country,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY country
ORDER BY total_bookings DESC
LIMIT 10;


--Repeat Guests Behavior
SELECT 
    is_repeated_guest,
    COUNT(*) AS total,
    ROUND(SUM(is_canceled)*100.0 / COUNT(*), 2) AS cancellation_rate
FROM hotel_bookings
GROUP BY is_repeated_guest;


