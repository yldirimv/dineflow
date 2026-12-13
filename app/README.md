# DineFlow Application (Client & Endpoint Developer)

DineFlow is a Streamlit-based client application connected to a MySQL database. It provides restaurant management features through a role-based interface.

## 1. Application Structure

```text
app/
  app.py
  manage_staff_accounts.py
  README.md
```

- `app.py`: Main Streamlit application, database connection, login system, role-based navigation, CRUD operations, and dashboard.
- `manage_staff_accounts.py`: Script for updating existing staff account passwords.
- `README.md`: Application documentation.

## 2. User Authentication and Role-Based Access

The application includes a login system. Staff members log in using their assigned usernames and passwords.

Each role has access to specific application pages:

| Staff Role | Accessible Pages |
|---|---|
| Manager | Dashboard, Orders, Menu Management, Staff, Branches, Payments |
| Waiter | Orders |
| Cashier | Payments |
| Kitchen Staff | Kitchen |

**Manager:** Has full access to all application sections and management features.

**Waiter:** Can access order management.

**Cashier:** Can access payment operations and payment history.

**Kitchen Staff:** Can access kitchen operations.

The application restricts navigation according to the logged-in user's role.

## 3. Application Modules

### Dashboard
- Displays restaurant statistics and order information.
- Uses database views and queries to retrieve analytics.
- Provides visual summaries of restaurant operations.

### Orders
- Create new orders.
- Add order items.
- Update item quantities.
- Remove order items.
- Update order statuses.
- Uses `sp_open_order` to create orders.

### Menu Management
- View menu items.
- Add new menu items.
- Update existing items.
- Archive or delete menu items.

### Staff Management
- View staff records.
- Add new employees.
- Update employee information.
- Activate or archive staff accounts.

### Payments
- Record payments.
- Support split payments.
- View payment history.
- Uses `sp_record_payment` for payment transactions.

### Kitchen
- Provides kitchen staff with access to kitchen operations.

## 4. Database Error Handling

The application handles common MySQL errors and displays user-friendly messages.

| Error Code | Description |
|---|---|
| 1062 | Duplicate entry |
| 1451 | Delete restricted by foreign key |
| 1452 | Foreign key reference does not exist |
| 3819 | CHECK constraint violation |
| 1644 | Business rule violation |

## 5. Staff Password Management

Staff passwords are stored as PBKDF2-SHA256 hashes in the `StaffAccount` table.

To update a staff password:

1. Open `manage_staff_accounts.py`.
2. Change the username variable to the desired staff username:

```python
username = "asahin"
```

3. Run the script from the repository root:

```bash
python app/manage_staff_accounts.py
```

4. Enter the local MySQL root password.
5. Enter and confirm the new staff password.

**Important:** The script updates an existing staff account. It does not create new accounts. Each team member must configure passwords in their own local database.

## 6. Run the Application

From the repository root directory, install the required dependencies:

```bash
pip install -r requirements.txt
```

Make sure the local MySQL server is running and the `dineflow` database has been created.

Start the application:

```bash
streamlit run app/app.py
```

Streamlit will provide a local URL in the terminal. Open it in your browser to access DineFlow.
