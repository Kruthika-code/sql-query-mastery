# sql-query-mastery
A progressive SQL practice and mini-project repository covering **Level 1 to Level 20+** (on the path to Level 30), moving from foundational queries and relational joins to full schema design and analytical reporting.

## Repository Index (Levels 1–20+)

| Level | Topic | File | Key SQL Concepts |
| :--- | :--- | :--- | :--- |
| 01 | Basic Retrieval | `level-01-basic-select.sql` | `SELECT`, column projection, `SELECT *` |
| 02 | Filtering Numbers | `level-02-where-numbers.sql` | `WHERE`, `=`, `!=`, `<`, `<=`, `>`, `>=`, `BETWEEN`, `NOT BETWEEN`, `LIMIT` |
| 03 | Filtering Text | `level-03-where-text.sql` | `WHERE`, string literals, `LIKE`, `NOT LIKE`, `%`, `IN` |
| 04 | Sorting & Limiting | `level-04-sorting-limiting.sql` | `DISTINCT`, `ORDER BY`, `ASC`, `DESC`, `LIMIT`, `OFFSET` |
| 05 | Set Operations | `level-05-set-operations.sql` | `UNION`, `UNION ALL`, column aliases in set queries |
| 06 | Inner Joins | `level-06-inner-join.sql` | `INNER JOIN`, foreign/primary key matching, table qualifiers |
| 07 | Outer Joins | `level-07-outer-joins.sql` | `LEFT JOIN`, `IS NULL` filtering, unmatched row discovery |
| 08 | Null Handling | `level-08-null-handling.sql` | `IS NULL`, `IS NOT NULL`, `COALESCE` |
| 09 | Expressions & Aliases | `level-09-expressions-aliases.sql` | Arithmetic expressions (`*`, `+`), `AS` aliases, `WHERE` on calculated values |
| 10 | Aggregate Functions | `level-10-aggregates.sql` | `COUNT(*)`, `SUM`, `AVG`, `MIN`, `MAX` |
| 11 | Grouping Data | `level-11-group-by.sql` | `GROUP BY`, per-group aggregations, ordering aggregates |
| 12 | Filtering Groups | `level-12-having.sql` | `HAVING` vs `WHERE`, post-aggregation filtering |
| 13 | Conditional Logic | `level-13-case-when.sql` | `CASE WHEN ... THEN ... ELSE ... END`, conditional aggregation |
| 14 | Subqueries | `level-14-subqueries.sql` | Scalar subqueries, `IN`, `NOT IN`, dynamic filtering |
| 15 | String & Date Functions | `level-15-string-date-functions.sql` | `UPPER`, `LOWER`, `CONCAT`, `CHAR_LENGTH`, `YEAR`, `MONTH` |
| 16 | Project: Smart Library & Book Lending System | `level-16-smart-library-project.sql` | `CREATE TABLE`, `FOREIGN KEY`, `INSERT`, `JOIN`, `CASE`, `DATEDIFF`, `UPDATE`, `DELETE` |
| 17 | Project: Ride-Share & Fare Analytics Database | `level-17-ride-share-analytics-project.sql` | Fare & surge calculations, `LEFT JOIN` with `AND`, `ROUND`, `HAVING`, `UPDATE`, `DELETE` |
| 18 | Project: E-Commerce Inventory & Sales Warehouse | `level-18-ecommerce-warehouse-project.sql` | Stock health flags, realized revenue by category, warehouse valuation, `UPDATE`, `DELETE` |
| 19 | Project: Clinic & Appointment Scheduling System | `level-19-clinic-scheduling-project.sql` | Schedule filtering, earned consultation fees, age bucketing, `CONCAT`, `UPDATE`, `DELETE` |
| 20 | Project: Personal Expense & Budget Tracker | `level-20-expense-budget-tracker-project.sql` | Budget vs. actual spend, `CASE` alerts, unused payment modes, scalar subqueries, `UPDATE`, `DELETE` |
