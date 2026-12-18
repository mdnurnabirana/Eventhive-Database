SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM
    bookings b
    INNER JOIN users u ON b.attendee_id = u.id
    INNER JOIN events e ON b.event_id = e.id
ORDER BY b.id ASC;

SELECT e.id AS event_id, e.title, e.category
FROM events e
WHERE
    NOT EXISTS (
        SELECT *
        FROM bookings b
        WHERE
            b.event_id = e.id
    )
ORDER BY e.id ASC;

SELECT
    id AS event_id,
    title,
    available_seats,
    price
FROM events
WHERE
    category = 'tech'
    AND available_seats > 0
    AND date >= TIMESTAMPTZ '2027-02-01 09:00:00+06'
ORDER BY date ASC;

SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS total_revenue
FROM events e
    INNER JOIN bookings b on e.id = b.event_id
WHERE
    b.status = 'confirmed'
GROUP BY
    e.id,
    e.title
HAVING
    COUNT(b.id) > 2
ORDER BY total_revenue DESC, e.id ASC;