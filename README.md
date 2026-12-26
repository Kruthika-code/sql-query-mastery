# SQL Practice & Database Projects

A structured collection of SQL queries, relational schemas, and applied database projects covering core querying, data aggregation, conditional logic, subqueries, and end-to-end schema operations.

## Core SQL Topics

| Topic | File | Key SQL Concepts |
| :--- | :--- | :--- |
| **Basic Retrieval** | [basic-select.sql](./basic-select.sql) | `SELECT`, column projection, `SELECT *` |
| **Filtering Numbers** | [where-numbers.sql](./where-numbers.sql) | `WHERE`, `=`, `!=`, `<`, `<=`, `>`, `>=`, `BETWEEN`, `LIMIT` |
| **Filtering Text** | [where-text.sql](./where-text.sql) | `WHERE`, `LIKE`, `NOT LIKE`, `%`, `IN` |
| **Sorting & Limiting** | [sorting-limiting.sql](./sorting-limiting.sql) | `DISTINCT`, `ORDER BY`, `ASC`, `DESC`, `LIMIT`, `OFFSET` |
| **Set Operations** | [set-operations.sql](./set-operations.sql) | `UNION`, `UNION ALL`, column aliases |
| **Inner Joins** | [inner-join.sql](./inner-join.sql) | `INNER JOIN`, key matching, `WHERE` & `DISTINCT` with joins |
| **Outer Joins** | [outer-joins.sql](./outer-joins.sql) | `LEFT JOIN`, `IS NULL`, filtering unmatched rows |
| **Null Handling** | [null-handling.sql](./null-handling.sql) | `IS NULL`, `IS NOT NULL`, `COALESCE` |
| **Expressions & Aliases** | [expressions-aliases.sql](./expressions-aliases.sql) | Arithmetic expressions, `AS` aliases, filtering computed values |
| **Aggregate Functions** | [aggregates.sql](./aggregates.sql) | `COUNT(*)`, `SUM`, `AVG`, `MIN`, `MAX` |
| **Grouping Data** | [group-by.sql](./group-by.sql) | `GROUP BY`, per-group aggregations, sorting grouped results |
| **Filtering Groups** | [having.sql](./having.sql) | `HAVING` vs `WHERE`, post-aggregation filtering |
| **Conditional Logic** | [case-when.sql](./case-when.sql) | `CASE WHEN ... THEN ... ELSE ... END`, conditional `SUM` |
| **Subqueries** | [subqueries.sql](./subqueries.sql) | Scalar subqueries, `IN`, `NOT IN` |
| **String & Date Functions** | [string-date-functions.sql](./string-date-functions.sql) | `UPPER`, `LOWER`, `CONCAT`, `CHAR_LENGTH`, `YEAR`, `MONTH` |

---

## Applied Database Projects

| Project Name | File | Description | SQL Concepts Covered |
| :--- | :--- | :--- | :--- |
| **Smart Library & Book Lending System** | [smart-library-project.sql](./smart-library-project.sql) | Relational book catalog, member registry, and lending tracker with overdue detection, daily fine calculation, low-stock alerts, and return workflows. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `DATEDIFF`, `UPDATE`, `DELETE` |
| **Ride-Share & Fare Analytics** | [ride-share-analytics-project.sql](./ride-share-analytics-project.sql) | Driver, rider, and trip database featuring dynamic surge pricing calculations, average speed metrics, driver revenue summaries, tier discounts, and cancellation cleanup. | `DECIMAL`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `ROUND`, `GROUP BY`, `HAVING`, `UPDATE`, `DELETE` |
| **E-Commerce Inventory & Sales Warehouse** | [ecommerce-warehouse-project.sql](./ecommerce-warehouse-project.sql) | Supplier, product, and order warehouse tracking stock reorder thresholds, realized category revenue, inventory valuation, and restocking updates. | `FOREIGN KEY`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `COALESCE`, `SUM`, `HAVING`, `UPDATE`, `DELETE` |
| **Clinic & Appointment Scheduling System** | [clinic-scheduling-project.sql](./clinic-scheduling-project.sql) | Doctor, patient, and appointment management system supporting schedule filtering, consultation fee earnings, patient age bucketing, and visit status updates. | `INNER JOIN`, `LEFT JOIN`, `CASE`, `BETWEEN`, `CONCAT`, `GROUP BY`, `HAVING`, `UPDATE`, `DELETE` |
| **Personal Expense & Budget Tracker** | [expense-budget-tracker-project.sql](./expense-budget-tracker-project.sql) | Monthly category budget tracker comparing budgeted limits against actual expenses across payment modes with overspend alerts and balance summaries. | `UNIQUE`, `FOREIGN KEY`, `LEFT JOIN`, `INNER JOIN`, `CASE`, `HAVING`, scalar subqueries, `UPDATE`, `DELETE` |
| **Gym Membership & Class Booking System** | [gym-booking-project.sql](./gym-booking-project.sql) | Relational trainer, member, and class booking database featuring attendance tracking, active subscription expiry alerts, trainer session summaries, class capacity checks, and cancellation cleanup. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `DATEDIFF`, `GROUP BY`, `UPDATE`, `DELETE` |
| **Food Delivery & Restaurant Order System** | [food-delivery-project.sql](./food-delivery-project.sql) | Restaurant menu, customer, and order tracking database with delivery time calculations, high-value order tagging, restaurant revenue summaries, un-ordered dish detection, and order status updates. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `GROUP BY`, `HAVING`, `COALESCE`, `UPDATE`, `DELETE` |
| **Movie Theater & Ticket Booking System** | [cinema-booking-project.sql](./cinema-booking-project.sql) | Screen, movie, and seat booking database featuring occupancy rates, matinee vs. evening pricing tiers, showtime revenue summaries, unsold show detection, and refund cleanup. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `GROUP BY`, `HAVING`, `COALESCE`, `UPDATE`, `DELETE` |
| **Hotel Room & Reservation System** | [hotel-reservation-project.sql](./hotel-reservation-project.sql) | Property room inventory, guest stay, and billing database featuring occupancy rates, length-of-stay tiers, nightly revenue summaries, unbooked room checks, and checkout cleanup. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `DATEDIFF`, `GROUP BY`, `HAVING`, `COALESCE`, `UPDATE`, `DELETE` |
| **Online Course & Learning Platform** | [course-enrollment-project.sql](./course-enrollment-project.sql) | Instructor, course, and student enrollment database featuring completion rates, progress tiers, revenue summaries, un-enrolled course checks, and refund cleanup. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `GROUP BY`, `HAVING`, `COALESCE`, `UPDATE`, `DELETE` |
