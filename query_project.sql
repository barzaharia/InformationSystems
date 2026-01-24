USE flytau;

#-  לעשות בדיקה נוספת 
SELECT AVG(flight_occupancy) AS avg_flight_occupancy
FROM (
    SELECT 
        s.flight_id,
        COUNT(s.reservation_code) * 1.0 / COUNT(*) AS flight_occupancy
    FROM seats s
    JOIN flights f ON s.flight_id = f.flight_id
    WHERE f.flight_status = 'completed'
    GROUP BY s.flight_id
) AS occupancies;




# 2
SELECT base.manufacturer, base.airplane_size, base.seat_class,

                           IFNULL(r.total_revenue, 0) AS total_revenue

FROM (

    SELECT DISTINCT

        a.manufacturer,

        a.airplane_size,

        sc.seat_class

    FROM airplanes a

    CROSS JOIN (

        SELECT 'Business' AS seat_class

        UNION ALL

        SELECT 'Economy'

    ) sc

) base

LEFT JOIN (

    SELECT

        manufacturer,

        airplane_size,

        seat_class,

        SUM(revenue) AS total_revenue

    FROM (

        SELECT

            a.manufacturer,

            a.airplane_size,

            'Business' AS seat_class,

            r.business_class_cost AS revenue

        FROM reservations r

        JOIN flights f

            ON r.flight_id = f.flight_id

        JOIN airplanes a

            ON f.airplane_id = a.airplane_id

        WHERE r.business_class_cost > 0

 

        UNION ALL

 

        SELECT

            a.manufacturer,

            a.airplane_size,

            'Economy' AS seat_class,

            r.economy_class_cost AS revenue

        FROM reservations r

        JOIN flights f

            ON r.flight_id = f.flight_id

        JOIN airplanes a

            ON f.airplane_id = a.airplane_id

        WHERE r.economy_class_cost > 0

    ) revenues

    GROUP BY manufacturer, airplane_size, seat_class

) r

ON base.manufacturer = r.manufacturer

AND base.airplane_size = r.airplane_size

AND base.seat_class = r.seat_class

ORDER BY

    base.manufacturer,
    base.airplane_size,
    base.seat_class;

#3
SELECT
    base_staff.employee_id,
    COALESCE(SEC_TO_TIME(SUM(CASE WHEN r.flight_duration < '06:00:00' THEN TIME_TO_SEC(r.flight_duration) ELSE 0 END)), '00:00:00') AS short_flights_hours,
    COALESCE(SEC_TO_TIME(SUM(CASE WHEN r.flight_duration >= '06:00:00' THEN TIME_TO_SEC(r.flight_duration) ELSE 0 END)), '00:00:00') AS long_flights_hours
FROM (
    -- איחוד של כל ה-IDs הקיימים במערכת
    SELECT pilot_id AS employee_id FROM pilots
    UNION
    SELECT attendant_id AS employee_id FROM flight_attendants
) AS base_staff
-- חיבור לטבלאות הקישור כדי למצוא טיסות שבוצעו
LEFT JOIN (
    SELECT pilot_id AS emp_id, flight_id FROM pilots_in_flight
    UNION ALL
    SELECT attendant_id AS emp_id, flight_id FROM flight_attendants_in_flight
) AS assignments ON base_staff.employee_id = assignments.emp_id
-- חיבור לפרטי הטיסה והמסלול
LEFT JOIN flights f ON assignments.flight_id = f.flight_id
LEFT JOIN routes r ON f.origin_airport_id = r.origin_airport_id
                  AND f.destination_airport_id = r.destination_airport_id
GROUP BY base_staff.employee_id;

# 4 
SELECT
    YEAR(reservation_date) AS reservation_year,
    MONTH(reservation_date) AS reservation_month,
    (SUM(CASE WHEN reservation_status = 'cancelled by customer' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS cancellation_rate
FROM
    reservations
GROUP BY
    YEAR(reservation_date),
    MONTH(reservation_date)
ORDER BY
    reservation_year DESC,
    reservation_month DESC;


#5 
WITH flights_by_month AS (
    SELECT
        f.airplane_id,
        f.departure_date,
        f.origin_airport_id,
        f.destination_airport_id,
        f.flight_status,
        YEAR(f.departure_date) AS year,
        MONTH(f.departure_date) AS month,
        r.flight_duration 
    FROM flights f
    JOIN routes r ON f.origin_airport_id = r.origin_airport_id 
                  AND f.destination_airport_id = r.destination_airport_id
)
SELECT
    f.airplane_id,
    f.year,
    f.month,
    SUM(CASE WHEN f.flight_status = 'completed' THEN 1 ELSE 0 END) AS completed_flights,
    SUM(CASE WHEN f.flight_status = 'system cancellation' THEN 1 ELSE 0 END) AS cancelled_flights,
    COUNT(DISTINCT CASE WHEN f.flight_status = 'completed' THEN f.departure_date END) / 30.0 AS utilization_rate,
    (
        SELECT CONCAT(f2.origin_airport_id, '-', f2.destination_airport_id)
        FROM flights_by_month f2
        WHERE f2.airplane_id = f.airplane_id
          AND f2.year = f.year
          AND f2.month = f.month
        GROUP BY f2.origin_airport_id, f2.destination_airport_id
        ORDER BY COUNT(*) DESC, MIN(f2.flight_duration) ASC 
        LIMIT 1
    ) AS dominant_route
FROM flights_by_month f
GROUP BY f.airplane_id, f.year, f.month
ORDER BY f.airplane_id, f.year, f.month;
