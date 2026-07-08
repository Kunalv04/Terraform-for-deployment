-- Seed data for hotel bookings and booking events
-- Inserts 100 bookings across multiple organizations, cities, and statuses.

DROP TEMPORARY TABLE IF EXISTS number_seq;
CREATE TEMPORARY TABLE number_seq (n INT PRIMARY KEY);
INSERT INTO number_seq (n) VALUES
(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),
(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),
(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),
(41),(42),(43),(44),(45),(46),(47),(48),(49),(50),
(51),(52),(53),(54),(55),(56),(57),(58),(59),(60),
(61),(62),(63),(64),(65),(66),(67),(68),(69),(70),
(71),(72),(73),(74),(75),(76),(77),(78),(79),(80),
(81),(82),(83),(84),(85),(86),(87),(88),(89),(90),
(91),(92),(93),(94),(95),(96),(97),(98),(99),(100);

DELETE FROM booking_events
WHERE booking_id LIKE 'bk-%';

DELETE FROM hotel_bookings
WHERE id LIKE 'bk-%';

INSERT INTO hotel_bookings (
  id,
  org_id,
  hotel_id,
  city,
  checkin_date,
  checkout_date,
  amount,
  status,
  created_at
)
SELECT
  CONCAT('bk-', LPAD(n, 3, '0')) AS id,
  CASE MOD(n - 1, 4)
    WHEN 0 THEN 'org-001'
    WHEN 1 THEN 'org-002'
    WHEN 2 THEN 'org-003'
    ELSE 'org-004'
  END AS org_id,
  CONCAT('hotel-', LPAD(MOD(n - 1, 7) + 1, 2, '0')) AS hotel_id,
  CASE MOD(n - 1, 6)
    WHEN 0 THEN 'New York'
    WHEN 1 THEN 'London'
    WHEN 2 THEN 'Singapore'
    WHEN 3 THEN 'Dubai'
    WHEN 4 THEN 'Sydney'
    ELSE 'Toronto'
  END AS city,
  DATE_ADD('2025-01-01', INTERVAL (n - 1) % 60 DAY) AS checkin_date,
  DATE_ADD(DATE_ADD('2025-01-01', INTERVAL (n - 1) % 60 DAY), INTERVAL (2 + MOD(n - 1, 3)) DAY) AS checkout_date,
  ROUND(180 + (MOD(n - 1, 15) * 45) + (MOD(n - 1, 7) * 12.5), 2) AS amount,
  CASE MOD(n - 1, 5)
    WHEN 0 THEN 'PENDING'
    WHEN 1 THEN 'CONFIRMED'
    WHEN 2 THEN 'CHECKED_IN'
    WHEN 3 THEN 'COMPLETED'
    ELSE 'CANCELLED'
  END AS status,
  DATE_SUB(CURRENT_TIMESTAMP, INTERVAL (101 - n) DAY) AS created_at
FROM number_seq;

INSERT INTO booking_events (
  booking_id,
  event_type,
  payload,
  created_at
)
SELECT
  CONCAT('bk-', LPAD(n, 3, '0')) AS booking_id,
  'BOOKING_CREATED' AS event_type,
  JSON_OBJECT('source', 'seed', 'seed_index', n) AS payload,
  DATE_SUB(CURRENT_TIMESTAMP, INTERVAL (101 - n) DAY) AS created_at
FROM number_seq
WHERE MOD(n, 3) = 0;

INSERT INTO booking_events (
  booking_id,
  event_type,
  payload,
  created_at
)
SELECT
  CONCAT('bk-', LPAD(n, 3, '0')) AS booking_id,
  'BOOKING_CONFIRMED' AS event_type,
  JSON_OBJECT('source', 'seed', 'seed_index', n) AS payload,
  DATE_SUB(CURRENT_TIMESTAMP, INTERVAL (90 - n) DAY) AS created_at
FROM number_seq
WHERE MOD(n, 6) = 0;
