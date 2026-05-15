-- ============================================================
-- File: 03_business_analysis.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Create business analysis views for dashboard and report
-- ============================================================


-- ============================================================
-- 1. Overall KPI Summary
-- ============================================================

DROP VIEW IF EXISTS vw_overall_kpi_summary;

CREATE VIEW vw_overall_kpi_summary AS
SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(
        SUM(
            CASE
                WHEN is_canceled = 0
                THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
                ELSE 0
            END
        ),
        2
    ) AS estimated_revenue
FROM hotel_bookings_raw;


-- ============================================================
-- 2. Hotel Type Performance
-- ============================================================

DROP VIEW IF EXISTS vw_hotel_type_performance;

CREATE VIEW vw_hotel_type_performance AS
SELECT
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(
        SUM(
            CASE
                WHEN is_canceled = 0
                THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
                ELSE 0
            END
        ),
        2
    ) AS estimated_revenue
FROM hotel_bookings_raw
GROUP BY hotel;


-- ============================================================
-- 3. Distribution Channel Performance
-- ============================================================

DROP VIEW IF EXISTS vw_channel_performance;

CREATE VIEW vw_channel_performance AS
SELECT
    distribution_channel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(
        SUM(
            CASE
                WHEN is_canceled = 0
                THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
                ELSE 0
            END
        ),
        2
    ) AS estimated_revenue
FROM hotel_bookings_raw
GROUP BY distribution_channel
ORDER BY total_bookings DESC;


-- ============================================================
-- 4. Market Segment Performance
-- ============================================================

DROP VIEW IF EXISTS vw_market_segment_performance;

CREATE VIEW vw_market_segment_performance AS
SELECT
    market_segment,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(
        SUM(
            CASE
                WHEN is_canceled = 0
                THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
                ELSE 0
            END
        ),
        2
    ) AS estimated_revenue
FROM hotel_bookings_raw
GROUP BY market_segment
ORDER BY estimated_revenue DESC;


-- ============================================================
-- 5. Customer Type Performance
-- ============================================================

DROP VIEW IF EXISTS vw_customer_type_performance;

CREATE VIEW vw_customer_type_performance AS
SELECT
    customer_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate
FROM hotel_bookings_raw
GROUP BY customer_type
ORDER BY total_bookings DESC;


-- ============================================================
-- 6. Monthly Booking Trend
-- ============================================================

DROP VIEW IF EXISTS vw_monthly_booking_trend;

DROP VIEW IF EXISTS vw_monthly_booking_trend;

CREATE VIEW vw_monthly_booking_trend AS
SELECT
    arrival_date_year,
    arrival_date_month,

    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END AS month_number,

    arrival_date_year || '-' ||
    printf('%02d',
        CASE arrival_date_month
            WHEN 'January' THEN 1
            WHEN 'February' THEN 2
            WHEN 'March' THEN 3
            WHEN 'April' THEN 4
            WHEN 'May' THEN 5
            WHEN 'June' THEN 6
            WHEN 'July' THEN 7
            WHEN 'August' THEN 8
            WHEN 'September' THEN 9
            WHEN 'October' THEN 10
            WHEN 'November' THEN 11
            WHEN 'December' THEN 12
        END
    ) AS year_month,

    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate

FROM hotel_bookings_raw
GROUP BY arrival_date_year, arrival_date_month
ORDER BY arrival_date_year, month_number;


-- ============================================================
-- 7. Deposit Type and Cancellation
-- ============================================================

DROP VIEW IF EXISTS vw_deposit_type_cancellation;

CREATE VIEW vw_deposit_type_cancellation AS
SELECT
    deposit_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_daily_rate
FROM hotel_bookings_raw
GROUP BY deposit_type
ORDER BY cancellation_rate DESC;