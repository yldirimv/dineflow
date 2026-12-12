# DineFlow application (CED)

The database (sql/01, 02, 03) is finished and tested. The app only needs to connect to it, run CRUD, call the two stored procedures and show MySQL errors clearly. UI design is not graded.

## Setup

```bash
pip install streamlit mysql-connector-python pandas bcrypt
streamlit run app/app.py
```

Connection (put the password in `.streamlit/secrets.toml` or an environment variable, never in GitHub):

```python
import mysql.connector
conn = mysql.connector.connect(host="localhost", user="root", password="...",
                               database="dineflow", charset="utf8mb4")
```

## What the grading rubric asks for (15 pts)

1. **Live CRUD** on the real database: Create, Read, Update, Delete through forms.
2. **Catch MySQL errors** and show a friendly message: at least **1062** and **1451**.
3. **Dashboard** with charts from the analytics queries (`sql/03_business_queries.sql`).

## Screens (every table appears in at least one screen)

| Screen | Tables | Actions |
| --- | --- | --- |
| Login | StaffAccount, Staff | Check `bcrypt.checkpw(password, PasswordHash)`; password for all demo users: `dineflow123` |
| Tables | v_table_availability | Read: Available/Occupied per branch |
| New order | RestaurantOrder | `CALL sp_open_order(table_id, waiter_id, customer_id, @new_id)` |
| Order lines | OrderItem, MenuItem | Insert (no UnitPrice needed: a trigger copies the price), update quantity, delete a Pending line |
| Kitchen | OrderItem | Update ItemStatus one step: Pending → Preparing → Ready → Served |
| Order status | RestaurantOrder, OrderStatusHistory | Update status (Pending → Preparing → Served) and insert a history row; cancel a Pending order |
| Payment | Payment, v_order_totals | `CALL sp_record_payment(order_id, cashier_id, amount, method, @remaining)`; closes the order when fully paid |
| Menu admin | Category, MenuItem | Full CRUD; "delete" a used item → error 1451, so mark it unavailable instead |
| Branches and staff | Branch, Staff | Create, update, deactivate (IsActive = FALSE); delete → 1451 if they have history |
| Customers | Customer, v_customer_masked | Full CRUD; list with masked phone numbers |
| Dashboard | queries Q1–Q8 from 03 | Charts: revenue per branch, top items, busy hours, payment mix |

## Calling a procedure with an OUT parameter

```python
cur = conn.cursor()
result = cur.callproc("sp_open_order", (table_id, waiter_id, None, 0))
new_order_id = result[3]
conn.commit()
```

## Error handling

```python
from mysql.connector import Error

MESSAGES = {
    1062: "This value already exists (UNIQUE).",
    1451: "This record is used by other records and cannot be deleted. Deactivate it instead.",
    1452: "The selected related record does not exist.",
    3819: "A value is outside the allowed range (CHECK constraint).",
}

try:
    cur.execute(sql, params)
    conn.commit()
except Error as e:
    conn.rollback()
    if e.errno == 1644:          # business rule from a trigger or procedure
        st.error(e.msg)          # message already starts with the rule, e.g. "BR-01: ..."
    else:
        st.error(f"Error {e.errno}: {MESSAGES.get(e.errno, e.msg)}")
```

Good demo moments: open a second order on an occupied table (BR-01), delete a waiter who has orders (1451), add a category name that exists (1062), pay more than the remaining balance (BR-11).
