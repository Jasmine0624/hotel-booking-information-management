-- ============================================================
-- File: 06_channel_risk_matrix.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Build channel risk matrix based on booking volume and cancellation rate
-- ============================================================

DROP VIEW IF EXISTS vw_channel_risk_matrix;

CREATE VIEW vw_channel_risk_matrix AS

WITH channel_summary AS (
    SELECT
        distribution_channel,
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
),

overall_summary AS (
    SELECT
        AVG(total_bookings) AS avg_channel_bookings,
        (
            SELECT SUM(is_canceled) * 100.0 / COUNT(*)
            FROM hotel_bookings_raw
        ) AS overall_cancellation_rate
    FROM channel_summary
)

SELECT
    c.distribution_channel,
    c.total_bookings,
    c.canceled_bookings,
    c.cancellation_rate,
    c.actual_revenue,
    c.potential_lost_revenue,

    CASE
        WHEN c.total_bookings >= o.avg_channel_bookings THEN 'High Volume'
        ELSE 'Low Volume'
    END AS volume_level,

    CASE
        WHEN c.cancellation_rate >= o.overall_cancellation_rate THEN 'High Cancellation'
        ELSE 'Low Cancellation'
    END AS cancellation_risk_level,

    CASE
        WHEN c.total_bookings >= o.avg_channel_bookings
             AND c.cancellation_rate >= o.overall_cancellation_rate
        THEN 'Priority Risk Channel'

        WHEN c.total_bookings >= o.avg_channel_bookings
             AND c.cancellation_rate < o.overall_cancellation_rate
        THEN 'Core Stable Channel'

        WHEN c.total_bookings < o.avg_channel_bookings
             AND c.cancellation_rate >= o.overall_cancellation_rate
        THEN 'Small but Risky Channel'

        ELSE 'Low Priority Channel'
    END AS risk_category,

    CASE
        WHEN c.total_bookings >= o.avg_channel_bookings
             AND c.cancellation_rate >= o.overall_cancellation_rate
        THEN 'Monitor closely and reduce cancellation risk'

        WHEN c.total_bookings >= o.avg_channel_bookings
             AND c.cancellation_rate < o.overall_cancellation_rate
        THEN 'Maintain and strengthen this channel'

        WHEN c.total_bookings < o.avg_channel_bookings
             AND c.cancellation_rate >= o.overall_cancellation_rate
        THEN 'Review data quality and business logic'

        ELSE 'Monitor with lower priority'
    END AS recommended_action

FROM channel_summary c
CROSS JOIN overall_summary o
ORDER BY c.total_bookings DESC;