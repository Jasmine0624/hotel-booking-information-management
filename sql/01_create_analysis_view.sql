-- ============================================================
-- File: 01_create_analysis_view.sql
-- Project: Hotel Booking Information Management Project
-- Purpose: Create an enriched analysis view from raw hotel booking data
-- ============================================================

DROP VIEW IF EXISTS vw_hotel_bookings_enriched;

CREATE VIEW vw_hotel_bookings_enriched AS
SELECT
    rowid AS booking_id,

    hotel,
    is_canceled,
    lead_time,

    arrival_date_year,
    arrival_date_month,
    arrival_date_week_number,
    arrival_date_day_of_month,

    printf(
        '%04d-%02d-%02d',
        arrival_date_year,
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
        END,
        arrival_date_day_of_month
    ) AS arrival_date,

    stays_in_weekend_nights,
    stays_in_week_nights,
    stays_in_weekend_nights + stays_in_week_nights AS total_nights,

    adults,
    COALESCE(children, 0) AS children,
    babies,
    adults + COALESCE(children, 0) + babies AS total_guests,

    meal,
    country,
    market_segment,
    distribution_channel,

    is_repeated_guest,
    previous_cancellations,
    previous_bookings_not_canceled,

    reserved_room_type,
    assigned_room_type,

    CASE
        WHEN reserved_room_type = assigned_room_type THEN 0
        ELSE 1
    END AS room_type_changed,

    booking_changes,
    deposit_type,
    agent,
    company,
    days_in_waiting_list,
    customer_type,

    adr,

    CASE
        WHEN is_canceled = 0
        THEN ROUND(adr * (stays_in_weekend_nights + stays_in_week_nights), 2)
        ELSE 0
    END AS estimated_revenue,

    required_car_parking_spaces,
    total_of_special_requests,
    reservation_status,
    reservation_status_date

FROM hotel_bookings_raw;