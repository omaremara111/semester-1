-- W1
SELECT
    members.membership AS membership_type,
    COUNT(trips.trip_id) AS number_of_trips,
    ROUND(SUM(trips.cost), 2) AS total_cost
FROM members
JOIN trips
    ON members.member_id = trips.member_id
GROUP BY members.membership
ORDER BY number_of_trips DESC;

-- W2
SELECT
    members.first_name AS first_name,
    members.last_name AS last_name,
    COUNT(trips.trip_id) AS number_of_trips
FROM members
JOIN trips
    ON members.member_id = trips.member_id
GROUP BY members.member_id
HAVING COUNT(trips.trip_id) > 10
ORDER BY number_of_trips DESC, members.last_name ASC;

-- W3
SELECT
    trips.trip_id AS trip_id,
    members.last_name AS member_last_name,
    stations.name AS starting_station,
    trips.duration_mins AS duration_mins
FROM trips
JOIN members
    ON trips.member_id = members.member_id
JOIN stations
    ON trips.start_station = stations.station_id
WHERE trips.duration_mins > 60
ORDER BY trips.duration_mins DESC;

-- W4
SELECT
    stations.name AS station_name,
    COUNT(trips.trip_id) AS number_of_trips
FROM stations
JOIN trips
    ON stations.station_id = trips.start_station
WHERE trips.start_time LIKE '2026-11%'
GROUP BY stations.station_id
HAVING COUNT(trips.trip_id) > 5
ORDER BY number_of_trips DESC, station_name ASC;

-- W5
SELECT
    members.last_name AS last_name,
    ROUND(SUM(trips.cost), 2) AS total_spent
FROM members
JOIN trips
    ON members.member_id = trips.member_id
JOIN bikes
    ON trips.bike_id = bikes.bike_id
WHERE bikes.bike_type = 'electric'
GROUP BY members.member_id
HAVING SUM(trips.cost) > 50
ORDER BY total_spent DESC;