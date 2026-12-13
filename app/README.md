# DineFlow Application (Client & Endpoint Developer)

DineFlow is a Streamlit-based restaurant management application connected to a MySQL database. It provides a role-based interface for managing orders, menu items, staff, payments, and kitchen operations.

## 1. Application Structure

```text
app/
  app.py
  manage_staff_accounts.py
  README.md
```

- `app.py`: Main Streamlit application, database connection, authentication, role-based navigation, CRUD operations, and analytics dashboard.
- `manage_staff_accounts.py`: Script for updating passwords of existing staff accounts.
- `README.md`: Application documentation.

## 2. User Authentication and Role-Based Access

The application provides a shared login page for staff members. After successful authentication, the system identifies the user's role and displays the pages permitted for that role.

| Staff Role | Accessible Pages |
|---|---|
| Manager | Dashboard, Orders, Menu Management, Staff, Branches, Payments |
| Waiter | Orders |
| Cashier | Payments |
| Kitchen Staff | Kitchen |

**Manager:** Can access all application sections and management features.

**Waiter:** Can create and manage restaurant orders.

**Cashier:** Can record payments and view payment history.

**Kitchen Staff:** Can view incoming orders and update individual order-item statuses.

The application restricts navigation and operations according to the authenticated user's role.

## 3. Application Modules

### Dashboard

- Displays restaurant statistics and order information.
- Retrieves analytics using database views and SQL queries.
- Uses `v_order_totals` for order and revenue-related analytics.
- Uses `v_staff_masked` for staff-related information.
- Provides visual summaries, including order status and revenue by branch.
- Displays recent orders.

### Orders

- Create new restaurant orders.
- Add menu items to existing orders.
- Update item quantities.
- Remove order items.
- Update order statuses.
- Uses the `sp_open_order` stored procedure to create orders and apply the database's business rules.

### Menu Management

- View menu items.
- Add new menu items.
- Update existing menu item information.
- Archive unavailable menu items.
- Delete menu items when database constraints allow it.

### Staff Management

- View staff records.
- Add new employees.
- Update employee information.
- Activate or archive staff records.
- Manage staff login accounts.

### Payments

- Record payments for restaurant orders.
- Support split payments.
- View payment history.
- Uses the `sp_record_payment` stored procedure to process payments and validate payment rules.

### Kitchen

- Displays incoming orders and their order items.
- Allows kitchen staff to update individual order-item statuses.
- Supports the `Preparing` and `Ready` statuses.
- Provides a separate interface for kitchen operations.

**Note:** Order status and order-item status are separate fields. Updating an individual item's kitchen status does not automatically mean that the overall order status has changed.

## 4. Database Error Handling

The application handles common MySQL errors and displays user-friendly messages instead of exposing raw database errors.

| Error Code | Description | Application Response |
|---|---|---|
| 1062 | Duplicate entry | Informs the user that the record already exists. |
| 1451 | Delete restricted by foreign key | Explains that the record is referenced by another record and may need to be archived. |
| 1452 | Foreign key reference does not exist | Informs the user that the referenced record is invalid. |
| 3819 | CHECK constraint violation | Displays a validation-related error message. |
| 1644 | Business rule violation | Displays the relevant business-rule message. |

These checks help protect database consistency and provide clearer feedback during application use.

## 5. Staff Password Management

The application supports two password-hashing formats:

- **bcrypt:** Used for seeded staff accounts.
- **PBKDF2-SHA256:** Used for accounts created through the application and for password updates using the management script.

Passwords are stored as hashes, not as plain text.

To update an existing staff account password:

1. Open `manage_staff_accounts.py`.
2. Change the username variable to the desired existing account:

```python
username = "asahin"
```

3. Run the script from the repository root:

```bash
python app/manage_staff_accounts.py
```

4. Enter the local MySQL root password.
5. Enter and confirm the new password.

**Important:** This script updates an existing staff account. It does not create new accounts. If the `StaffAccount` table is empty, the application provides an initial Manager account setup. Additional staff login accounts can then be created through the application's Staff section.

Each team member must configure login accounts in their own local database.

## 6. Run the Application

From the repository root, install the required dependencies:

```bash
pip install -r requirements.txt
```

Make sure that:

- The local MySQL server is running.
- The `dineflow` database has been created.
- The required database schema and data have been imported.
- The MySQL connection details are configured correctly in the application.

Start the application:

```bash
streamlit run app/app.py
```

Streamlit will provide a local URL in the terminal. Open this URL in your browser to access DineFlow.

## 7. Technologies Used

- **Python:** Application logic and database operations.
- **Streamlit:** User interface and interactive application pages.
- **MySQL:** Relational database management.
- **MySQL Connector/Python:** Connection between the application and MySQL.
- **Pandas:** Data handling and presentation.
- **Plotly:** Dashboard charts and visual analytics.
