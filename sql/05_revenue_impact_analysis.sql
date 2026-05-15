-- ============================================================
-- File: 05_revenue_impact_analysis.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Analyze potential revenue loss from canceled bookings
-- ============================================================

DROP VIEW IF EXISTS vw_revenue_impact_analysis;

CREATE VIEW vw_revenue_impact_analysis AS

-- 1. Revenue impact by hotel type
SELECT
    'Hotel Type' AS segment_type,
    hotel AS segment_name,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 0
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS actual_revenue,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 1
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS potential_lost_revenue

FROM hotel_bookings_raw
GROUP BY hotel

UNION ALL

-- 2. Revenue impact by distribution channel
SELECT
    'Distribution Channel' AS segment_type,
    distribution_channel AS segment_name,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 0
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS actual_revenue,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 1
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS potential_lost_revenue

FROM hotel_bookings_raw
GROUP BY distribution_channel

UNION ALL

-- 3. Revenue impact by customer type
SELECT
    'Customer Type' AS segment_type,
    customer_type AS segment_name,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 0
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS actual_revenue,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 1
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS potential_lost_revenue

FROM hotel_bookings_raw
GROUP BY customer_type

UNION ALL

-- 4. Revenue impact by market segment
SELECT
    'Market Segment' AS segment_type,
    market_segment AS segment_name,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 0
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS actual_revenue,

    ROUND(SUM(
        CASE
            WHEN is_canceled = 1
            THEN adr * (stays_in_weekend_nights + stays_in_week_nights)
            ELSE 0
        END
    ), 2) AS potential_lost_revenue

FROM hotel_bookings_raw
GROUP BY market_segment;