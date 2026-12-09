/*
Dataset: Events

+----------+------------------------+------------+---------------+
| event_id | event_name             | event_date | ticket_price  |
+----------+------------------------+------------+---------------+
| 1        | Bengaluru AI Summit    | 2026-02-14 | 1500          |
| 2        | Python Data Sprint     | 2026-03-22 | 800           |
| 3        | Cloud Security Meetup  | 2026-03-22 | 0             |
| 4        | SQL & Analytics Workshop | 2026-04-10 | 1200        |
+----------+------------------------+------------+---------------+
*/

-- 1. Display event_name in all uppercase letters and all lowercase letters.
SELECT event_name, UPPER(event_name) AS upper_name, LOWER(event_name) AS lower_name
FROM Events;

-- 2. Combine event_name and event_date into a single label like "Bengaluru AI Summit (2026-02-14)".
SELECT CONCAT(event_name, ' (', event_date, ')') AS event_schedule
FROM Events;

-- 3. Find the character length of each event_name.
SELECT event_name, CHAR_LENGTH(event_name) AS name_length
FROM Events;

-- 4. Extract the month number from event_date for all events.
SELECT event_name, event_date, MONTH(event_date) AS event_month
FROM Events;

-- 5. Filter events scheduled in March 2026 (month = 3 and year = 2026).
SELECT event_name, event_date, ticket_price
FROM Events
WHERE YEAR(event_date) = 2026 AND MONTH(event_date) = 3;
