-- ============================================================
-- File: 02_data_quality_summary.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Create data quality summary view
-- ============================================================

DROP VIEW IF EXISTS vw_data_quality_summary;

CREATE VIEW vw_data_quality_summary AS

SELECT
    'Missing children' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE children IS NULL

UNION ALL

SELECT
    'Missing country' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE country IS NULL OR TRIM(country) = ''

UNION ALL

SELECT
    'Missing agent' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE agent IS NULL

UNION ALL

SELECT
    'Missing company' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE company IS NULL

UNION ALL

SELECT
    'Invalid guest count' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE adults + COALESCE(children, 0) + babies = 0

UNION ALL

SELECT
    'Negative ADR' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE adr < 0

UNION ALL

SELECT
    'Invalid total nights' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE stays_in_weekend_nights + stays_in_week_nights <= 0

UNION ALL

SELECT
    'Reservation status inconsistency' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE
    (is_canceled = 1 AND reservation_status NOT IN ('Canceled', 'No-Show'))
    OR
    (is_canceled = 0 AND reservation_status IN ('Canceled', 'No-Show'))

UNION ALL

SELECT
    'High ADR greater than 1000' AS issue_type,
    COUNT(*) AS issue_count
FROM hotel_bookings_raw
WHERE adr > 1000;