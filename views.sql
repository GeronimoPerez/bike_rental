-- Daily trip counts by user type, including days with no trips.
CREATE VIEW daily_trips AS
SELECT date_inf.date_key,
    date_inf.date,
    date_inf.month,
    date_inf.day_of_week,
    date_inf.year,
    COUNT(trips.trip_id) AS trips_totals,
    COUNT(users.user_type) FILTER (WHERE users.user_type = 'Subscriber') AS subscriber_trips,
    COUNT(users.user_type) FILTER (WHERE users.user_type = 'Customer') AS customer_trips,
    COUNT(users.user_type) FILTER (WHERE users.user_type = 'Unknown') AS unknown_trips,
    COUNT(trips.valid_duration) FILTER (WHERE NOT trips.valid_duration) AS late_return
FROM trips
    RIGHT JOIN date_inf ON trips.date_key = date_inf.date_key
    LEFT JOIN users ON trips.user_id = users.user_id
GROUP BY date_inf.date_key
ORDER BY date_inf.date_key;


-- Daily trips joined with that day's weather.
CREATE VIEW daily_info AS
SELECT daily_trips.date_key,
    daily_trips.date,
    daily_trips.month,
    daily_trips.day_of_week,
    daily_trips.year,
    daily_trips.trips_totals,
    daily_trips.subscriber_trips,
    daily_trips.customer_trips,
    daily_trips.unknown_trips,
    daily_trips.late_return,
    weather.precipitation,
    weather.snowfall,
    weather.snow_depth,
    weather.avg_temperature,
    weather.max_temperature,
    weather.min_temperature,
    weather.avg_daily_wind_speed,
    weather.rain,
    weather.snow
FROM daily_trips
    LEFT JOIN weather ON daily_trips.date_key = weather.date_key
ORDER BY daily_trips.date_key;


-- Monthly averages and totals, plus weather summary.
CREATE VIEW monthly_info AS
SELECT daily_info.month,
    ROUND(AVG(daily_info.trips_totals)) AS avg_trips,
    SUM(daily_info.trips_totals) AS total_trips,
    ROUND(AVG(daily_info.subscriber_trips)) AS avg_subscriber_trips,
    SUM(daily_info.subscriber_trips) AS total_subscriber_trips,
    ROUND(AVG(daily_info.customer_trips)) AS avg_customer_trips,
    SUM(daily_info.customer_trips) AS total_customer_trips,
    ROUND(AVG(daily_info.unknown_trips)) AS avg_unknown_trips,
    SUM(daily_info.unknown_trips) AS total_unknown_trips,
    ROUND(AVG(daily_info.late_return)) AS avg_late_return,
    SUM(daily_info.late_return) AS total_late_return,
    COUNT(*) FILTER (WHERE daily_info.snow) AS total_snow_days,
    COUNT(*) FILTER (WHERE daily_info.rain) AS total_rain_days,
    MAX(daily_info.max_temperature) AS max_temperature,
    MIN(daily_info.min_temperature) AS min_temperature,
    MAX(daily_info.precipitation) AS max_precipitation
FROM daily_info
GROUP BY daily_info.month
ORDER BY daily_info.month;


-- Detail of every trip longer than 24 hours.
CREATE VIEW late_return_info AS
SELECT date_inf.date,
    trips.trip_id,
    trips.trip_duration,
    trips.bike_id,
    start_st.station_name AS start_location,
    end_st.station_name AS end_location,
    users.user_type
FROM trips
    LEFT JOIN date_inf ON trips.date_key = date_inf.date_key
    LEFT JOIN stations AS start_st ON trips.start_station_id = start_st.station_id
    LEFT JOIN stations AS end_st ON trips.end_station_id = end_st.station_id
    LEFT JOIN users ON trips.user_id = users.user_id
WHERE trips.valid_duration = false;
