# SQL Learning Roadmap

**Philosophy**: SQL is declarative. Move quickly to hands-on execution.

## 1. The Mental Model
*   [ ] **Database = Excel Workbook**: A container for your data.
*   [ ] **Table = Excel Sheet**: A grid of rows and columns (e.g., `tgap_ledger`).
*   [ ] **Row = Record**: A single item (e.g., one deal).
*   [ ] **Column = Field**: A specific attribute (e.g., `amount`, `currency`).

## 2. The Logical Order of Operations
Understand that SQL is written differently from how it is executed.

*   [ ] **Memorize the Written Order**:
    `SELECT` -> `FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `ORDER BY`
*   [ ] **Memorize the Execution Order** (How the engine processes it):
    `FROM` (Find table) -> `WHERE` (Filter rows) -> `GROUP BY` (Aggregate) -> `HAVING` (Filter groups) -> `SELECT` (Return columns) -> `ORDER BY` (Sort)

## 3. The "Big 6" Checklist & Exercises
Run these queries against your `tgap_ledger` table.

### A. The Foundation: SELECT & FROM
*   [ ] **Concept**: Pick your table and columns.
*   [ ] **Query**: Select all columns.
    ```sql
    SELECT * FROM tgap_ledger;
    ```
*   [ ] **Query**: Select specific columns.
    ```sql
    SELECT currency, amount, deal_type FROM tgap_ledger;
    ```

### B. Filtering: WHERE
*   [ ] **Concept**: Narrow down rows *before* aggregation.
*   [ ] **Query**: Exact match.
    ```sql
    SELECT * FROM tgap_ledger WHERE currency = 'USD';
    ```
*   [ ] **Query**: Inequality (Numbers).
    ```sql
    SELECT * FROM tgap_ledger WHERE amount > 1000000;
    ```
*   [ ] **Query**: Pattern Matching (`LIKE`).
    ```sql
    SELECT * FROM tgap_ledger WHERE deal_type LIKE '%Loan%';
    ```

### C. Sorting: ORDER BY
*   [ ] **Concept**: Organize your output.
*   [ ] **Query**: Sort by Date (Newest first).
    ```sql
    SELECT * FROM tgap_ledger ORDER BY report_date DESC;
    ```
*   [ ] **Query**: Sort by Amount (Largest to Smallest).
    ```sql
    SELECT * FROM tgap_ledger ORDER BY amount DESC;
    ```

### D. Aggregation: GROUP BY & Functions
*   [ ] **Concept**: Squash rows into summary statistics.
*   [ ] **Query**: Count how many deals per currency.
    ```sql
    SELECT currency, COUNT(*) FROM tgap_ledger GROUP BY currency;
    ```
*   [ ] **Query**: Sum total volume per Deal Type.
    ```sql
    SELECT deal_type, SUM(amount) FROM tgap_ledger GROUP BY deal_type;
    ```
*   [ ] **Query**: Average rate per currency.
    ```sql
    SELECT currency, AVG(rate) FROM tgap_ledger GROUP BY currency;
    ```

### E. Refining Groups: HAVING
*   [ ] **Concept**: Filter *after* aggregation (e.g., show me only big buckets).
*   [ ] **Query**: Show currencies with total volume > 5 Million.
    ```sql
    SELECT currency, SUM(amount) 
    FROM tgap_ledger 
    GROUP BY currency 
    HAVING SUM(amount) > 5000000;
    ```
