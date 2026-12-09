# SQL Practice & Database Projects

A structured collection of SQL queries, relational schemas, and applied database projects covering core querying, data aggregation, conditional logic, subqueries, and end-to-end schema operations.

## Core SQL Topics

| Topic | Key SQL Concepts |
| :--- | :--- |
| **Basic Retrieval** | `SELECT`, column projection, `SELECT *` |
| **Filtering Numbers** | `WHERE`, `=`, `!=`, `<`, `<=`, `>`, `>=`, `BETWEEN`, `LIMIT` |
| **Filtering Text** | `WHERE`, `LIKE`, `NOT LIKE`, `%`, `IN` |
| **Sorting & Limiting** | `DISTINCT`, `ORDER BY`, `ASC`, `DESC`, `LIMIT`, `OFFSET` |
| **Set Operations** | `UNION`, `UNION ALL`, column aliases |
| **Inner Joins** | `INNER JOIN`, key matching, `WHERE` & `DISTINCT` with joins |
| **Outer Joins** | `LEFT JOIN`, `IS NULL`, filtering unmatched rows |
| **Null Handling** | `IS NULL`, `IS NOT NULL`, `COALESCE` |
| **Expressions & Aliases** | Arithmetic expressions, `AS` aliases, filtering computed values |
| **Aggregate Functions** | `COUNT(*)`, `SUM`, `AVG`, `MIN`, `MAX` |
| **Grouping Data** | `GROUP BY`, per-group aggregations, sorting grouped results |
| **Filtering Groups** | `HAVING` vs `WHERE`, post-aggregation filtering |
| **Conditional Logic** | `CASE WHEN ... THEN ... ELSE ... END`, conditional `SUM` |
| **Subqueries** | Scalar subqueries, `IN`, `NOT IN` |
| **String & Date Functions** | `UPPER`, `LOWER`, `CONCAT`, `CHAR_LENGTH`, `YEAR`, `MONTH` |

---

## Applied Database Projects

| Project Name | Description | SQL Concepts Covered |
| :--- | :--- | :--- |
| **Smart Library & Book Lending System** | Relational book catalog, member registry, and lending tracker with overdue detection, daily fine calculation, low-stock alerts, and return workflows. | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `DATEDIFF`, `UPDATE`, `DELETE` |
| **Ride-Share & Fare Analytics** | Driver, rider, and trip database featuring dynamic surge pricing calculations, average speed metrics, driver revenue summaries, tier discounts, and cancellation cleanup. | `DECIMAL`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `ROUND`, `GROUP BY`, `HAVING`, `UPDATE`, `DELETE` |
| **E-Commerce Inventory & Sales Warehouse** | Supplier, product, and order warehouse tracking stock reorder thresholds, realized category revenue, inventory valuation, and restocking updates. | `FOREIGN KEY`, `INNER JOIN`, `LEFT JOIN`, `CASE`, `COALESCE`, `SUM`, `HAVING`, `UPDATE`, `DELETE` |
| **Clinic & Appointment Scheduling System** | Doctor, patient, and appointment management system supporting schedule filtering, consultation fee earnings, patient age bucketing, and visit status updates. | `INNER JOIN`, `LEFT JOIN`, `CASE`, `BETWEEN`, `CONCAT`, `GROUP BY`, `HAVING`, `UPDATE`, `DELETE` |
| **Personal Expense & Budget Tracker** | Monthly category budget tracker comparing budgeted limits against actual expenses across payment modes with overspend alerts and balance summaries. | `UNIQUE`, `FOREIGN KEY`, `LEFT JOIN`, `INNER JOIN`, `CASE`, `HAVING`, scalar subqueries, `UPDATE`, `DELETE` |
