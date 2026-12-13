# DineFlow: Multi-Branch Restaurant Operations Platform

Squad 04 · Database Systems I · Final Project (Lab 3)

DineFlow is a MySQL database and client application for a restaurant chain. Each branch has its own tables and staff, all branches share one menu, waiters open orders, the kitchen tracks each dish, cashiers take (split) payments, and managers see branch analytics. Every business rule (BR-01 to BR-15) is enforced in the database with constraints, triggers and locked transactions.

## Repository layout

```
sql/
  01_schema_ddl.sql        12 tables, constraints, indexes, 4 views, 11 triggers
  02_data_seed.sql         90 days of data: 4 branches, 766 orders, ~6,000 order lines
  03_business_queries.sql  9 analytics queries + 2 FOR UPDATE stored procedures + race demo
app/
  app.py                      Streamlit client application
  manage_staff_accounts.py    Staff password management script
  README.md                   Application documentation
tools/
  gen_seed.py              Python script that generated 02_data_seed.sql
README.md
.gitignore                    Git ignored files
requirements.txt              Python dependencies
```

## Requirements

- MySQL Server 9.7 LTS (8.0.16 or newer also works)
- MySQL Workbench
- Python 3.10+ (for the application)

## 1. Create the database (MySQL Workbench)

1. Open MySQL Workbench and connect to your local server as `root`.
2. **File → Open SQL Script → `sql/01_schema_ddl.sql`**, then click the lightning icon (Execute).
3. **File → Run SQL Script → `sql/02_data_seed.sql`** (the file is large; "Run SQL Script" is faster than opening it). Default schema: `dineflow`, character set `utf8mb4`.
4. **File → Open SQL Script → `sql/03_business_queries.sql`**, then Execute. This creates the stored procedures and shows the analytics results.
5. In the **Schemas** panel, right-click → **Refresh All**. You should see the `dineflow` schema.

To reset everything (for example after a demo), run 01 and then 02 again.

Command line alternative:

```bash
mysql -u root -p < sql/01_schema_ddl.sql
mysql -u root -p --default-character-set=utf8mb4 < sql/02_data_seed.sql
mysql -u root -p --default-character-set=utf8mb4 < sql/03_business_queries.sql
```

## 2. Check that everything is there

Run these in a Workbench query tab:

```sql
USE dineflow;
SHOW FULL TABLES;                       -- 12 BASE TABLEs + 4 VIEWs
SHOW TRIGGERS;                          -- 11 triggers
SHOW PROCEDURE STATUS WHERE Db = 'dineflow';   -- sp_open_order, sp_record_payment

SELECT 'RestaurantOrder', COUNT(*) FROM RestaurantOrder
UNION ALL SELECT 'OrderItem', COUNT(*) FROM OrderItem
UNION ALL SELECT 'Payment', COUNT(*) FROM Payment;   -- 766 / ~6,000 / ~950
```

Where to find things in Workbench (Schemas panel → `dineflow`):

| What | Where |
| --- | --- |
| Tables and columns | Tables → expand a table → Columns |
| Constraints (PK, FK, UNIQUE, CHECK) | Right-click a table → Alter Table → Foreign Keys / Indexes tabs, or `SHOW CREATE TABLE OrderItem;` |
| Triggers | Tables → expand a table → Triggers, or `SHOW TRIGGERS;` |
| Views | Views |
| Stored procedures | Stored Procedures |

## 3. The 12 tables

| Table | Purpose | Key rules |
| --- | --- | --- |
| Branch | Restaurant locations | BR-15 inactive branch gets no new orders |
| Staff | Employees, one branch each | BR-02, BR-08, BR-14 |
| StaffAccount | Optional login (1:0..1 with Staff) | UNIQUE StaffID, PBKDF2-SHA256 PasswordHash |
| RestaurantTable | Physical tables | UNIQUE (BranchID, TableNumber); availability is derived |
| Customer | Optional customer identity | Data minimisation (KVKK) |
| Category | Menu groups | UNIQUE CategoryName |
| MenuItem | Shared menu, VAT-inclusive price | BR-03 IsAvailable |
| RestaurantOrder | Order header and life cycle | BR-01, BR-05, BR-06, BR-13; gapless ReceiptNo |
| OrderItem | Order lines (junction table) | BR-04, BR-07, BR-08, BR-09 |
| Payment | Split payments | BR-11, BR-12 |
| OrderStatusHistory | Append-only audit trail | Insert only |
| DocumentSequence | Gapless receipt counter per branch and year | Legal numbering |

Views: `v_order_totals` (totals, VAT, paid, remaining), `v_table_availability` (Available/Occupied), `v_customer_masked` and `v_staff_masked` (KVKK masking).

## 4. Errors the application must handle

| MySQL error | Meaning | Example |
| --- | --- | --- |
| 1062 | Duplicate value in a UNIQUE column | Second category called "Drinks" |
| 1451 | Delete blocked: other rows reference this row (ON DELETE RESTRICT) | Deleting a waiter who has orders |
| 1452 | Foreign key points to a row that does not exist | Order for TableID 999 |
| 3819 | CHECK constraint violated | Quantity 25 |
| 1644 | Business rule rejected by a trigger or procedure; the message starts with the rule number | "BR-01: this table already has an open order" |

## 5. Demo data

- 90 days of orders (2026-09-14 to 2026-12-12), lunch and dinner peaks, busier weekends.
- 2026-10-31: the Ankara Kızılay branch closes. 2026-11-16: 10% price rise on mains and grills (old orders keep old prices). 2026-11-20: a Kadıköy waiter leaves. 2026-12-05: Kuzu Şiş is taken off the menu. Kazandibi has never been ordered.
- Several orders on 2026-12-12 are still open (kitchen queue demo).
- Staff login passwords can be configured individually for each local database using `app/manage_staff_accounts.py`.
- To change a password, update the `username` variable in the script with the desired staff username and run the script.
- The script updates an existing StaffAccount record; it does not create new accounts.
- Example username: `manager.b1`. Available usernames can be checked with `SELECT Username, StaffID FROM StaffAccount;`.

## 6. Application Access and User Roles

DineFlow uses role-based access control to provide different application permissions according to staff responsibilities.

| Staff Role | Accessible Pages |
|---|---|
| Manager | Dashboard, Orders, Menu Management, Staff, Branches, Payments |
| Waiter | Orders |
| Cashier | Payments |
| Kitchen Staff | Kitchen |

The Manager role has full access to all application sections and management features.

Other staff roles have restricted access to the pages related to their responsibilities. This ensures that each employee interacts only with the relevant parts of the application.

The application includes a login system that authenticates staff accounts using securely hashed passwords.

## 7. Run the application

See `app/README.md`.
