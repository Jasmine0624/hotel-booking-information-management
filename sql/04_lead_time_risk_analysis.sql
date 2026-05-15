-- ============================================================
-- File: 04_lead_time_risk_analysis.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Analyze cancellation risk by lead time band
-- ============================================================

DROP VIEW IF EXISTS vw_lead_time_cancellation_risk;

CREATE VIEW vw_lead_time_cancellation_risk AS
SELECT
    CASE
        WHEN lead_time BETWEEN 0 AND 7 THEN '0-7 days'
        WHEN lead_time BETWEEN 8 AND 30 THEN '8-30 days'
        WHEN lead_time BETWEEN 31 AND 90 THEN '31-90 days'
        WHEN lead_time BETWEEN 91 AND 180 THEN '91-180 days'
        WHEN lead_time BETWEEN 181 AND 365 THEN '181-365 days'
        ELSE '365+ days'
    END AS lead_time_band,

    CASE
        WHEN lead_time BETWEEN 0 AND 7 THEN 1
        WHEN lead_time BETWEEN 8 AND 30 THEN 2
        WHEN lead_time BETWEEN 31 AND 90 THEN 3
        WHEN lead_time BETWEEN 91 AND 180 THEN 4
        WHEN lead_time BETWEEN 181 AND 365 THEN 5
        ELSE 6
    END AS lead_time_order,

    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate

FROM hotel_bookings_raw
GROUP BY
    lead_time_band,
    lead_time_order
ORDER BY lead_time_order;