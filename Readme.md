# EventHive – Event Management Database

## 📌 Project Overview

EventHive is a relational database project designed for an event management and ticket booking system. It focuses on organizing event information, managing users, maintaining ticket reservations, and retrieving meaningful information through SQL queries.

The database is designed using PostgreSQL and demonstrates relational database concepts, including entity relationships, primary keys, foreign keys, joins, subqueries, aggregate functions, grouping, and filtering.

## 🛠️ Technology Used

- **Database Management System:** PostgreSQL
- **Query Language:** SQL
- **Database Design Tool:** Lucidchart

## 🗄️ Database Schema

The database consists of three main tables:

1. `users`
2. `events`
3. `bookings`

### Entity Relationship Diagram (ERD)

The ERD represents the database structure, relationships, and referential integrity between the entities.

**[View Database ER Diagram](https://lucid.app/lucidchart/4efa0939-506f-4193-9ae7-81379eb132a5/edit)**

### 1. Users Table

Stores information about registered users.

| Column | Description |
|---|---|
| id | Primary key |
| name | User's name |
| email | User's email address |
| password | User's password |
| role | User role (attendee/organizer) |
| created_at | Record creation timestamp |
| updated_at | Last update timestamp |

### 2. Events Table

Stores information about events organized by users.

| Column | Description |
|---|---|
| id | Primary key |
| title | Event title |
| description | Event description |
| category | Event category |
| date | Event date and time |
| location | Event location |
| total_seats | Total seating capacity |
| available_seats | Remaining available seats |
| price | Ticket price |
| organizer_id | Foreign key referencing users.id |
| created_at | Record creation timestamp |
| updated_at | Last update timestamp |

### 3. Bookings Table

Stores ticket booking information.

| Column | Description |
|---|---|
| id | Primary key |
| event_id | Foreign key referencing events.id |
| attendee_id | Foreign key referencing users.id |
| tickets_booked | Number of tickets booked |
| total_price | Total booking amount |
| status | Booking status |
| created_at | Record creation timestamp |
| updated_at | Last update timestamp |

## 🔗 Entity Relationships

- **Users and Events (One-to-Many):** One user can organize multiple events.
- **Users and Bookings (One-to-Many):** One user can make multiple bookings.
- **Events and Bookings (One-to-Many):** One event can have multiple bookings.

Foreign key constraints establish relationships between the tables and maintain referential integrity.

## 🧮 SQL Queries and Explanations

### Query 1: Retrieve Booking Details

**Concepts:** INNER JOIN, Aliases, ORDER BY

Retrieves booking information along with the corresponding attendee names and event titles.

```sql
SELECT
    b.id AS booking_id,
    u.name AS attendee_name,
    e.id AS event_id,
    e.title AS event_title,
    b.tickets_booked,
    b.total_price,
    b.status
FROM bookings b
INNER JOIN users u ON b.attendee_id = u.id
INNER JOIN events e ON b.event_id = e.id
ORDER BY b.id ASC;
```

### Query 2: Find Events Without Any Bookings

**Concepts:** NOT EXISTS, Correlated Subquery, ORDER BY

Identifies events that do not have any associated booking records.

```sql
SELECT e.id AS event_id, e.title, e.category
FROM events e
WHERE NOT EXISTS (
    SELECT *
    FROM bookings b
    WHERE b.event_id = e.id
)
ORDER BY e.id ASC;
```

### Query 3: Find Available Upcoming Technology Events

**Concepts:** WHERE, AND, Comparison Operators, TIMESTAMPTZ, ORDER BY

Retrieves upcoming technology events that have available seats after the specified date and time.

```sql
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
```

### Query 4: Calculate Confirmed Bookings and Event Revenue

**Concepts:** INNER JOIN, COUNT(), SUM(), GROUP BY, HAVING, ORDER BY

Calculates confirmed booking counts, total tickets sold, and total revenue for events having more than two confirmed bookings.

```sql
SELECT
    e.id AS event_id,
    e.title,
    COUNT(b.id) AS confirmed_bookings,
    SUM(b.tickets_booked) AS tickets_sold,
    SUM(b.total_price) AS total_revenue
FROM events e
INNER JOIN bookings b ON e.id = b.event_id
WHERE b.status = 'confirmed'
GROUP BY e.id, e.title
HAVING COUNT(b.id) > 2
ORDER BY total_revenue DESC, e.id ASC;
```

## 📚 SQL Concepts Demonstrated

| Concept | Purpose |
|---|---|
| INNER JOIN | Retrieve related information from multiple tables |
| NOT EXISTS | Identify records without matching records |
| Correlated Subquery | Check related records for each event |
| WHERE | Filter records based on conditions |
| AND | Apply multiple filtering conditions |
| TIMESTAMPTZ | Work with timezone-aware timestamps |
| COUNT() | Count booking records |
| SUM() | Calculate total tickets and revenue |
| GROUP BY | Group records by event |
| HAVING | Filter aggregated results |
| ORDER BY | Sort query results |

## 🎯 Learning Outcomes

Through this assignment, the following database concepts are demonstrated:

- Relational database design and ER modeling.
- Primary keys and foreign key relationships.
- One-to-many relationships.
- Data retrieval using multiple-table joins.
- Subqueries and correlated subqueries.
- Conditional filtering and sorting.
- Aggregate functions.
- Grouping and filtering aggregated results.
- Practical database queries for event and booking management.

---

**Project:** EventHive – Event Management Database
**Database:** PostgreSQL
**Developed By:** Md. Nurnabi Rana