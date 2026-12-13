
import streamlit as st
import mysql.connector
import pandas as pd
from decimal import Decimal
import hashlib
import hmac
import secrets

try:
    import bcrypt
except ImportError:
    bcrypt = None

# ==================================================
# PAGE CONFIGURATION
# ==================================================

st.set_page_config(
    page_title="DineFlow",
    page_icon="🍽️",
    layout="wide"
)

# ==================================================
# DATABASE FUNCTIONS
# ==================================================

def get_connection():
    return mysql.connector.connect(
        host="127.0.0.1",
        user="root",
        password=st.session_state["db_password"],
        database="dineflow",
        port=3306
    )


def read_query(query, params=None):
    conn = get_connection()
    try:
        return pd.read_sql(query, conn, params=params)
    finally:
        conn.close()


def execute_query(query, params=None):
    conn = get_connection()
    try:
        cursor = conn.cursor()
        cursor.execute(query, params or ())
        conn.commit()
        return cursor.lastrowid
    finally:
        conn.close()


def show_db_error(error):
    code = getattr(error, "errno", None)

    if code == 1062:
        st.error("Duplicate entry: this record already exists.")
    elif code == 1451:
        st.error(
            "This record is referenced by another record. "
            "Archive it instead of deleting."
        )
    elif code == 1452:
        st.error(
            "A related record does not exist. "
            "Please check your selections."
        )
    elif code == 3819:
        st.error("The data violates a database CHECK constraint.")
    elif code == 1644:
        st.error(f"Business rule rejected the operation: {error.msg}")
    else:
        st.error(f"MySQL Error ({code}): {error}")


def money(value):
    return f"₺{float(value or 0):,.2f}"


def hash_password(password, salt=None):
    """Create a salted PBKDF2 password hash without storing plain text."""
    salt = salt or secrets.token_hex(16)
    digest = hashlib.pbkdf2_hmac(
        "sha256", password.encode("utf-8"), salt.encode("utf-8"), 260000
    ).hex()
    return f"pbkdf2_sha256$260000${salt}${digest}"


def verify_password(password, stored_hash):
    """Verify seeded bcrypt hashes and application-created PBKDF2 hashes."""
    try:
        if stored_hash.startswith(("$2a$", "$2b$", "$2y$")):
            if bcrypt is None:
                return False
            return bcrypt.checkpw(password.encode("utf-8"), stored_hash.encode("utf-8"))

        algorithm, iterations, salt, expected = stored_hash.split("$", 3)
        if algorithm != "pbkdf2_sha256":
            return False
        actual = hashlib.pbkdf2_hmac(
            "sha256", password.encode("utf-8"), salt.encode("utf-8"), int(iterations)
        ).hex()
        return hmac.compare_digest(actual, expected)
    except (ValueError, AttributeError, TypeError):
        return False



# ==================================================
# HEADER
# ==================================================

st.title("🍽️ DineFlow")
st.caption("Multi-Branch Restaurant Management System")

# ==================================================
# SIDEBAR AND DATABASE CONNECTION
# ==================================================

st.sidebar.title("🍽️ DineFlow")
st.sidebar.subheader("Database Connection")

password = st.sidebar.text_input(
    "MySQL Root Password",
    type="password"
)

if st.sidebar.button(
    "Connect to Database",
    use_container_width=True
):
    if not password:
        st.sidebar.warning("Please enter your password.")
    else:
        try:
            test_conn = mysql.connector.connect(
                host="127.0.0.1",
                user="root",
                password=password,
                database="dineflow",
                port=3306
            )
            test_conn.close()

            st.session_state["db_password"] = password
            st.session_state["db_connected"] = True

            st.sidebar.success("Database connected!")

        except mysql.connector.Error as e:
            st.session_state["db_connected"] = False
            show_db_error(e)


if not st.session_state.get("db_connected", False):
    st.info(
        "Please enter your MySQL password "
        "and connect using the sidebar."
    )
    st.stop()


# ==================================================
# AUTHENTICATION AND ROLE-BASED ACCESS
# ==================================================

try:
    account_count_df = read_query("SELECT COUNT(*) AS Total FROM StaffAccount")
    account_count = int(account_count_df.iloc[0]["Total"])
except mysql.connector.Error as e:
    st.error("The StaffAccount table could not be read. Check the database schema.")
    show_db_error(e)
    st.stop()

if account_count == 0:
    st.warning("First-time setup: create the first Manager account. This setup is available only while StaffAccount is empty.")
    active_staff = read_query("""
        SELECT StaffID, FirstName, LastName, Role
        FROM Staff
        WHERE IsActive = 1
        ORDER BY FirstName, LastName
    """)
    if active_staff.empty:
        st.error("There are no active staff records. Add a staff member to the database before creating the first account.")
        st.stop()
    with st.form("first_manager_setup"):
        st.subheader("Create Administrator Login")
        bootstrap_staff_id = st.selectbox(
            "Select the person who will be the first Manager",
            active_staff["StaffID"].tolist(),
            format_func=lambda x: active_staff.loc[active_staff["StaffID"] == x].apply(
                lambda r: f'{r["FirstName"]} {r["LastName"]} — current role: {r["Role"]}', axis=1
            ).iloc[0]
        )
        bootstrap_username = st.text_input("Username")
        bootstrap_password = st.text_input("Password", type="password")
        bootstrap_confirm = st.text_input("Confirm Password", type="password")
        setup_submit = st.form_submit_button("Create Manager Account", use_container_width=True)
    if setup_submit:
        if not bootstrap_username.strip() or len(bootstrap_password) < 8:
            st.error("Enter a username and a password with at least 8 characters.")
        elif bootstrap_password != bootstrap_confirm:
            st.error("Passwords do not match.")
        else:
            conn = None
            try:
                conn = get_connection()
                cur = conn.cursor()
                cur.execute("UPDATE Staff SET Role = 'Manager' WHERE StaffID = %s", (int(bootstrap_staff_id),))
                cur.execute(
                    "INSERT INTO StaffAccount (StaffID, Username, PasswordHash) VALUES (%s, %s, %s)",
                    (int(bootstrap_staff_id), bootstrap_username.strip(), hash_password(bootstrap_password))
                )
                conn.commit()
                st.success("Manager account created. You can now log in.")
                st.rerun()
            except mysql.connector.Error as e:
                if conn:
                    conn.rollback()
                show_db_error(e)
            finally:
                if conn:
                    conn.close()
    st.stop()

if not st.session_state.get("authenticated", False):
    st.subheader("🔐 Employee Login")
    with st.form("login_form"):
        login_username = st.text_input("Username")
        login_password = st.text_input("Password", type="password")
        login_submit = st.form_submit_button("Log In", use_container_width=True)
    if login_submit:
        try:
            user_df = read_query("""
                SELECT a.AccountID, a.StaffID, a.Username, a.PasswordHash,
                       s.FirstName, s.LastName, s.Role, s.BranchID, s.IsActive
                FROM StaffAccount a
                JOIN Staff s ON s.StaffID = a.StaffID
                WHERE a.Username = %s
                LIMIT 1
            """, (login_username.strip(),))
            if user_df.empty:
                st.error("Incorrect username or password.")
            else:
                user = user_df.iloc[0]
                if not bool(user["IsActive"]):
                    st.error("This staff account is inactive. Contact a Manager.")
                elif verify_password(login_password, str(user["PasswordHash"])):
                    st.session_state["authenticated"] = True
                    st.session_state["current_user"] = {
                        "account_id": int(user["AccountID"]),
                        "staff_id": int(user["StaffID"]),
                        "username": str(user["Username"]),
                        "name": f'{user["FirstName"]} {user["LastName"]}',
                        "role": str(user["Role"]),
                        "branch_id": int(user["BranchID"])
                    }
                    execute_query("UPDATE StaffAccount SET LastLoginAt = CURRENT_TIMESTAMP WHERE AccountID = %s", (int(user["AccountID"]),))
                    st.rerun()
                else:
                    st.error("Incorrect username or password.")
        except mysql.connector.Error as e:
            show_db_error(e)
    st.stop()

current_user = st.session_state.get("current_user", {})
current_role = current_user.get("role", "")
role_pages = {
    "Manager": ["Dashboard", "Orders", "Menu Management", "Staff", "Branches", "Payments", "Kitchen"],
    "Waiter": ["Orders"],
    "Cashier": ["Payments"],
    "Kitchen Staff": ["Kitchen"]
}
allowed_pages = role_pages.get(current_role, [])
if not allowed_pages:
    st.error(f"The role '{current_role}' has no application permissions. Ask a Manager to correct the staff role.")
    if st.sidebar.button("Log Out"):
        st.session_state["authenticated"] = False
        st.session_state.pop("current_user", None)
        st.rerun()
    st.stop()

st.sidebar.success(f"Signed in: {current_user.get('name', '')}")
st.sidebar.caption(f"Role: {current_role}")
if st.sidebar.button("Log Out", use_container_width=True):
    st.session_state["authenticated"] = False
    st.session_state.pop("current_user", None)
    st.rerun()

page = st.sidebar.radio("Navigation", allowed_pages)
if page not in allowed_pages:
    st.error("You do not have permission to access this page.")
    st.stop()
# ==================================================
# DASHBOARD
# ==================================================

if page == "Dashboard":

    st.header("📊 Dashboard Overview")

    try:
        # Dashboard analytics use MySQL views for live, database-driven results.
        stats = read_query("""
            SELECT
                (SELECT COUNT(*) FROM v_order_totals) AS OrdersCount,
                (SELECT COUNT(*) FROM Branch WHERE IsActive = 1) AS BranchCount,
                (SELECT COUNT(*) FROM v_staff_masked WHERE IsActive = 1) AS StaffCount,
                (SELECT COALESCE(SUM(GrossTotal), 0) FROM v_order_totals WHERE OrderStatus = 'Closed') AS Revenue
        """)

        row = stats.iloc[0]

        c1, c2, c3, c4 = st.columns(4)

        c1.metric("Total Orders", int(row["OrdersCount"]))
        c2.metric("Active Branches", int(row["BranchCount"]))
        c3.metric("Active Staff", int(row["StaffCount"]))
        c4.metric("Total Revenue", money(row["Revenue"]))

        st.divider()

        left, right = st.columns(2)

        with left:
            st.subheader("Orders by Status")

            status_df = read_query("""
                SELECT OrderStatus, COUNT(*) AS Total
                FROM v_order_totals
                GROUP BY OrderStatus
                ORDER BY Total DESC
            """)

            if not status_df.empty:
                st.bar_chart(
                    status_df.set_index("OrderStatus")
                )

        with right:
            st.subheader("Revenue by Branch")

            branch_df = read_query("""
                SELECT
                    b.BranchName,
                    COALESCE(SUM(v.PaidAmount), 0) AS Revenue
                FROM Branch b
                LEFT JOIN v_order_totals v
                    ON b.BranchID = v.BranchID
                GROUP BY b.BranchID, b.BranchName
                ORDER BY Revenue DESC
            """)

            if not branch_df.empty:
                st.bar_chart(
                    branch_df.set_index("BranchName")
                )

        st.subheader("📋 Recent Orders")

        recent = read_query("""
            SELECT
                o.OrderID,
                b.BranchName,
                t.TableNumber,
                CONCAT(s.FirstName, ' ', s.LastName) AS Waiter,
                o.OrderDate,
                o.OrderStatus
            FROM RestaurantOrder o
            JOIN RestaurantTable t
                ON o.TableID = t.TableID
            JOIN Branch b
                ON t.BranchID = b.BranchID
            JOIN Staff s
                ON o.StaffID = s.StaffID
            ORDER BY o.OrderDate DESC
            LIMIT 10
        """)

        st.dataframe(
            recent,
            use_container_width=True,
            hide_index=True
        )

    except mysql.connector.Error as e:
        show_db_error(e)


# ==================================================
# ORDERS
# ==================================================

elif page == "Orders":

    st.header("🧾 Order Management")

    tab1, tab2, tab3 = st.tabs([
        "Create Order",
        "Order Details",
        "Update Order"
    ])

    # --------------------------------------------------
    # CREATE ORDER
    # --------------------------------------------------

    with tab1:

        st.subheader("Create a New Order")

        try:
            branches = read_query("""
                SELECT BranchID, BranchName
                FROM Branch
                WHERE IsActive = 1
                ORDER BY BranchName
            """)

            if branches.empty:
                st.warning("No active branches found.")

            else:

                # Branch selection is outside the form.
                # This makes the dependent lists update immediately.

                branch_choice = st.selectbox(
                    "Select Branch",
                    branches["BranchID"].tolist(),
                    format_func=lambda x: branches.loc[
                        branches["BranchID"] == x,
                        "BranchName"
                    ].iloc[0],
                    key="order_branch"
                )

                # Only tables belonging to the selected branch.

                tables = read_query("""
                    SELECT TableID, TableNumber
                    FROM RestaurantTable
                    WHERE BranchID = %s
                    ORDER BY TableNumber
                """, (int(branch_choice),))

                # Only active waiters belonging to the selected branch.

                waiters = read_query("""
                    SELECT
                        StaffID,
                        CONCAT(
                            FirstName,
                            ' ',
                            LastName,
                            ' (',
                            Role,
                            ')'
                        ) AS StaffLabel
                    FROM Staff
                    WHERE BranchID = %s
                      AND IsActive = 1
                      AND Role = 'Waiter'
                    ORDER BY FirstName
                """, (int(branch_choice),))

                customers = read_query("""
                    SELECT
                        CustomerID,
                        CONCAT(FirstName, ' ', LastName)
                            AS CustomerLabel
                    FROM Customer
                    ORDER BY FirstName
                """)

                if tables.empty:
                    st.warning(
                        "This branch has no tables."
                    )

                elif waiters.empty:
                    st.warning(
                        "This branch has no active waiters."
                    )

                else:

                    with st.form("create_order_form"):

                        table_choice = st.selectbox(
                            "Select Table",
                            tables["TableID"].tolist(),
                            format_func=lambda x: (
                                "Table " + str(
                                    tables.loc[
                                        tables["TableID"] == x,
                                        "TableNumber"
                                    ].iloc[0]
                                )
                            )
                        )

                        waiter_choice = st.selectbox(
                            "Select Waiter",
                            waiters["StaffID"].tolist(),
                            format_func=lambda x: waiters.loc[
                                waiters["StaffID"] == x,
                                "StaffLabel"
                            ].iloc[0]
                        )

                        customer_options = [None]

                        if not customers.empty:
                            customer_options += (
                                customers["CustomerID"].tolist()
                            )

                        customer_choice = st.selectbox(
                            "Customer (Optional)",
                            customer_options,
                            format_func=lambda x: (
                                "Walk-in Customer"
                                if x is None
                                else customers.loc[
                                    customers["CustomerID"] == x,
                                    "CustomerLabel"
                                ].iloc[0]
                            )
                        )

                        create = st.form_submit_button(
                            "Create Order",
                            use_container_width=True
                        )

                    if create:

                        conn = None

                        try:
                            conn = get_connection()
                            cursor = conn.cursor()

                            result = cursor.callproc(
                                "sp_open_order",
                                [
                                    int(table_choice),
                                    int(waiter_choice),
                                    customer_choice,
                                    0
                                ]
                            )

                            conn.commit()

                            st.success(
                                "Order created successfully! "
                                f"Order ID: {result[3]}"
                            )

                        except mysql.connector.Error as e:
                            if conn:
                                conn.rollback()
                            show_db_error(e)

                        finally:
                            if conn:
                                conn.close()

        except mysql.connector.Error as e:
            show_db_error(e)


    # --------------------------------------------------
    # ORDER DETAILS
    # --------------------------------------------------

    with tab2:

        st.subheader("View and Manage Order Items")

        try:
            orders = read_query("""
                SELECT OrderID, OrderStatus
                FROM RestaurantOrder
                ORDER BY OrderID DESC
            """)

            if not orders.empty:

                selected_order = st.selectbox(
                    "Select Order",
                    orders["OrderID"].tolist(),
                    key="detail_order"
                )

                items = read_query("""
                    SELECT
                        oi.OrderItemID,
                        oi.OrderID,
                        m.ItemName,
                        oi.Quantity,
                        oi.UnitPrice,
                        oi.ItemStatus,
                        oi.Notes
                    FROM OrderItem oi
                    JOIN MenuItem m
                        ON oi.MenuItemID = m.MenuItemID
                    WHERE oi.OrderID = %s
                    ORDER BY oi.OrderItemID
                """, (int(selected_order),))

                st.dataframe(
                    items,
                    use_container_width=True,
                    hide_index=True
                )

                st.markdown("### Add Item to Order")

                menu = read_query("""
                    SELECT MenuItemID, ItemName, Price
                    FROM MenuItem
                    WHERE IsAvailable = 1
                    ORDER BY ItemName
                """)

                if not menu.empty:

                    with st.form("add_item_form"):

                        menu_id = st.selectbox(
                            "Menu Item",
                            menu["MenuItemID"].tolist(),
                            format_func=lambda x: menu.loc[
                                menu["MenuItemID"] == x,
                                "ItemName"
                            ].iloc[0]
                        )

                        quantity = st.number_input(
                            "Quantity",
                            min_value=1,
                            max_value=20,
                            value=1
                        )

                        notes = st.text_input(
                            "Notes (Optional)"
                        )

                        add_item = st.form_submit_button(
                            "Add Item"
                        )

                    if add_item:

                        try:
                            price = menu.loc[
                                menu["MenuItemID"] == menu_id,
                                "Price"
                            ].iloc[0]

                            execute_query("""
                                INSERT INTO OrderItem
                                (
                                    OrderID,
                                    MenuItemID,
                                    Quantity,
                                    UnitPrice,
                                    ItemStatus,
                                    Notes
                                )
                                VALUES (%s, %s, %s, %s, %s, %s)
                            """, (
                                int(selected_order),
                                int(menu_id),
                                int(quantity),
                                price,
                                "Pending",
                                notes if notes else None
                            ))

                            st.success("Item added successfully.")
                            st.rerun()

                        except mysql.connector.Error as e:
                            show_db_error(e)

                else:
                    st.info("No available menu items.")

                if not items.empty:

                    st.markdown("### Update or Remove Item")

                    selected_item = st.selectbox(
                        "Select Order Item",
                        items["OrderItemID"].tolist(),
                        key="selected_order_item"
                    )

                    item_row = items[
                        items["OrderItemID"] == selected_item
                    ].iloc[0]

                    new_quantity = st.number_input(
                        "New Quantity",
                        min_value=1,
                        max_value=20,
                        value=int(item_row["Quantity"]),
                        key="new_item_quantity"
                    )

                    col1, col2 = st.columns(2)

                    with col1:
                        if st.button("Update Quantity"):

                            try:
                                execute_query("""
                                    UPDATE OrderItem
                                    SET Quantity = %s
                                    WHERE OrderItemID = %s
                                """, (
                                    int(new_quantity),
                                    int(selected_item)
                                ))

                                st.success("Quantity updated.")
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)

                    with col2:
                        if st.button("Delete Item"):

                            try:
                                execute_query("""
                                    DELETE FROM OrderItem
                                    WHERE OrderItemID = %s
                                """, (int(selected_item),))

                                st.success("Item deleted.")
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)

            else:
                st.info("No orders found.")

        except mysql.connector.Error as e:
            show_db_error(e)


    # --------------------------------------------------
    # UPDATE ORDER STATUS

    with tab3:
        st.subheader("Update Order Status")
        st.caption("Order status changes follow the database lifecycle rules.")
        try:
            orders = read_query("""
                SELECT OrderID, OrderStatus
                FROM RestaurantOrder
                ORDER BY OrderID DESC
            """)
            if not orders.empty:
                order_id = st.selectbox("Order ID", orders["OrderID"].tolist(), key="status_order")
                current_status = str(orders.loc[orders["OrderID"] == order_id, "OrderStatus"].iloc[0])
                st.write(f"Current status: **{current_status}**")
                allowed_transitions = {
                    "Pending": ["Preparing", "Cancelled"],
                    "Preparing": ["Served"],
                    "Served": [], "Closed": [], "Cancelled": []
                }
                next_statuses = allowed_transitions.get(current_status, [])
                if not next_statuses:
                    st.info("No manual status change is available. A Served order is closed automatically after full payment.")
                else:
                    new_status = st.selectbox("Next Status", next_statuses, key="next_order_status")
                    if st.button("Update Status"):
                        conn = None
                        try:
                            conn = get_connection()
                            cursor = conn.cursor()
                            cursor.execute(
                                "UPDATE RestaurantOrder SET OrderStatus = %s WHERE OrderID = %s",
                                (new_status, int(order_id))
                            )
                            cursor.execute("""
                                INSERT INTO OrderStatusHistory
                                    (OrderID, OldStatus, NewStatus, ChangedByStaffID)
                                VALUES (%s, %s, %s, %s)
                            """, (int(order_id), current_status, new_status, int(current_user["staff_id"])))
                            conn.commit()
                            st.success("Order status and history updated.")
                            st.rerun()
                        except mysql.connector.Error as e:
                            if conn:
                                conn.rollback()
                            show_db_error(e)
                        finally:
                            if conn:
                                conn.close()
            else:
                st.info("No orders found.")
        except mysql.connector.Error as e:
            show_db_error(e)


# ==================================================
# MENU MANAGEMENT
# ==================================================

elif page == "Menu Management":

    st.header("🍽️ Menu Management")

    tab1, tab2, tab3 = st.tabs([
        "View Menu",
        "Add Menu Item",
        "Update / Archive / Delete"
    ])

    # VIEW MENU

    with tab1:

        try:
            menu = read_query("""
                SELECT
                    m.MenuItemID,
                    m.ItemName,
                    c.CategoryName,
                    m.Description,
                    m.Price,
                    m.IsAvailable
                FROM MenuItem m
                JOIN Category c
                    ON m.CategoryID = c.CategoryID
                ORDER BY c.CategoryName, m.ItemName
            """)

            st.dataframe(
                menu,
                use_container_width=True,
                hide_index=True
            )

        except mysql.connector.Error as e:
            show_db_error(e)


    # ADD MENU ITEM

    with tab2:

        try:
            categories = read_query("""
                SELECT CategoryID, CategoryName
                FROM Category
                ORDER BY CategoryName
            """)

            if not categories.empty:

                with st.form("new_menu_item"):

                    name = st.text_input("Item Name")

                    category_id = st.selectbox(
                        "Category",
                        categories["CategoryID"].tolist(),
                        format_func=lambda x: categories.loc[
                            categories["CategoryID"] == x,
                            "CategoryName"
                        ].iloc[0]
                    )

                    description = st.text_area("Description")

                    price = st.number_input(
                        "Price",
                        min_value=0.01,
                        value=10.00,
                        step=1.00
                    )

                    available = st.checkbox(
                        "Available",
                        value=True
                    )

                    submit = st.form_submit_button(
                        "Add Menu Item"
                    )

                if submit:

                    if not name.strip():
                        st.warning("Item name is required.")

                    else:
                        try:
                            execute_query("""
                                INSERT INTO MenuItem
                                (
                                    CategoryID,
                                    ItemName,
                                    Description,
                                    Price,
                                    IsAvailable
                                )
                                VALUES (%s, %s, %s, %s, %s)
                            """, (
                                int(category_id),
                                name.strip(),
                                description or None,
                                price,
                                int(available)
                            ))

                            st.success("Menu item created.")
                            st.rerun()

                        except mysql.connector.Error as e:
                            show_db_error(e)

            else:
                st.warning("No categories found.")

        except mysql.connector.Error as e:
            show_db_error(e)


    # UPDATE / ARCHIVE / DELETE

    with tab3:

        try:
            menu = read_query("""
                SELECT
                    MenuItemID,
                    ItemName,
                    Price,
                    IsAvailable
                FROM MenuItem
                ORDER BY ItemName
            """)

            if not menu.empty:

                item_id = st.selectbox(
                    "Select Menu Item",
                    menu["MenuItemID"].tolist(),
                    format_func=lambda x: menu.loc[
                        menu["MenuItemID"] == x,
                        "ItemName"
                    ].iloc[0]
                )

                selected = menu[
                    menu["MenuItemID"] == item_id
                ].iloc[0]

                new_price = st.number_input(
                    "Price",
                    min_value=0.01,
                    value=float(selected["Price"]),
                    step=1.0
                )

                is_available = st.checkbox(
                    "Available",
                    value=bool(selected["IsAvailable"])
                )

                c1, c2, c3 = st.columns(3)

                with c1:
                    if st.button("Update Item"):

                        try:
                            execute_query("""
                                UPDATE MenuItem
                                SET Price = %s,
                                    IsAvailable = %s
                                WHERE MenuItemID = %s
                            """, (
                                new_price,
                                int(is_available),
                                int(item_id)
                            ))

                            st.success("Menu item updated.")
                            st.rerun()

                        except mysql.connector.Error as e:
                            show_db_error(e)

                with c2:
                    if st.button("Archive Item"):

                        try:
                            execute_query("""
                                UPDATE MenuItem
                                SET IsAvailable = 0
                                WHERE MenuItemID = %s
                            """, (int(item_id),))

                            st.success("Menu item archived.")
                            st.rerun()

                        except mysql.connector.Error as e:
                            show_db_error(e)

                with c3:
                    if st.button("Delete Item"):

                        try:
                            execute_query("""
                                DELETE FROM MenuItem
                                WHERE MenuItemID = %s
                            """, (int(item_id),))

                            st.success("Menu item deleted.")
                            st.rerun()

                        except mysql.connector.Error as e:
                            show_db_error(e)

        except mysql.connector.Error as e:
            show_db_error(e)


# ==================================================
# KITCHEN VIEW
# ==================================================

elif page == "Kitchen":
    st.header("👨‍🍳 Kitchen Orders")
    st.caption("View active orders and move each item through its preparation stages.")
    try:
        kitchen_orders = read_query("""
            SELECT b.BranchName, t.TableNumber, o.OrderID, o.OrderDate, o.OrderStatus
            FROM RestaurantOrder o
            JOIN RestaurantTable t ON t.TableID = o.TableID
            JOIN Branch b ON b.BranchID = t.BranchID
            WHERE o.OrderStatus IN ('Pending', 'Preparing')
              AND t.BranchID = %s
            ORDER BY o.OrderDate ASC
        """, (int(current_user["branch_id"]),))
        if kitchen_orders.empty:
            st.info("There are no active kitchen orders for your branch.")
        else:
            st.dataframe(kitchen_orders, use_container_width=True, hide_index=True)
            selected_kitchen_order = st.selectbox(
                "Select Order", kitchen_orders["OrderID"].tolist(), key="kitchen_order"
            )
            kitchen_items = read_query("""
                SELECT oi.OrderItemID, mi.ItemName, oi.Quantity, oi.ItemStatus, oi.Notes
                FROM OrderItem oi
                JOIN MenuItem mi ON mi.MenuItemID = oi.MenuItemID
                WHERE oi.OrderID = %s
                ORDER BY oi.OrderItemID
            """, (int(selected_kitchen_order),))
            st.subheader(f"Order #{selected_kitchen_order} — Items")
            st.dataframe(kitchen_items, use_container_width=True, hide_index=True)
            if not kitchen_items.empty:
                item_id = st.selectbox(
                    "Select item to update",
                    kitchen_items["OrderItemID"].tolist(),
                    format_func=lambda x: kitchen_items.loc[
                        kitchen_items["OrderItemID"] == x
                    ].apply(
                        lambda r: f'{r["ItemName"]} × {r["Quantity"]} — {r["ItemStatus"]}',
                        axis=1
                    ).iloc[0],
                    key="kitchen_item"
                )
                item_status = str(kitchen_items.loc[
                    kitchen_items["OrderItemID"] == item_id, "ItemStatus"
                ].iloc[0])
                next_item_status = {
                    "Pending": "Preparing", "Preparing": "Ready",
                    "Ready": "Served", "Served": None
                }.get(item_status)
                st.write(f"Current item status: **{item_status}**")
                if next_item_status is None:
                    st.success("This item has already been served.")
                elif st.button(f"Mark item as {next_item_status}", use_container_width=True):
                    try:
                        execute_query(
                            "UPDATE OrderItem SET ItemStatus = %s WHERE OrderItemID = %s",
                            (next_item_status, int(item_id))
                        )
                        st.success(f"Item updated to {next_item_status}.")
                        st.rerun()
                    except mysql.connector.Error as e:
                        show_db_error(e)
    except mysql.connector.Error as e:
        show_db_error(e)


# ==================================================
# STAFF
# ==================================================

elif page == "Staff":

    st.header("👥 Staff Management")

    # Tabs are placed at the top, like the Orders page.
    list_tab, add_tab, manage_tab, accounts_tab = st.tabs([
        "Staff List",
        "Add Staff",
        "Update / Archive",
        "User Accounts"
    ])

    try:
        branches = read_query("""
            SELECT BranchID, BranchName, IsActive
            FROM Branch
            ORDER BY BranchName
        """)

        if branches.empty:
            st.warning("No branches found.")
        else:
            # --------------------------------------------------
            # STAFF LIST
            # --------------------------------------------------
            with list_tab:
                st.subheader("Staff Directory")

                filter_col1, filter_col2 = st.columns(2)

                with filter_col1:
                    branch_filter_options = (
                        ["All Branches"] + branches["BranchID"].tolist()
                    )
                    selected_filter = st.selectbox(
                        "Filter by Branch",
                        branch_filter_options,
                        format_func=lambda x: (
                            "All Branches"
                            if x == "All Branches"
                            else branches.loc[
                                branches["BranchID"] == x,
                                "BranchName"
                            ].iloc[0]
                        ),
                        key="staff_branch_filter"
                    )

                with filter_col2:
                    status_filter = st.selectbox(
                        "Staff Status",
                        ["All", "Active", "Inactive"],
                        key="staff_status_filter"
                    )

                staff_query = """
                    SELECT
                        s.StaffID,
                        s.BranchID,
                        b.BranchName,
                        s.FirstName,
                        s.LastName,
                        s.Role,
                        s.Phone,
                        s.IsActive
                    FROM Staff s
                    JOIN Branch b ON s.BranchID = b.BranchID
                    WHERE 1 = 1
                """
                staff_params = []

                if selected_filter != "All Branches":
                    staff_query += " AND s.BranchID = %s"
                    staff_params.append(int(selected_filter))

                if status_filter == "Active":
                    staff_query += " AND s.IsActive = 1"
                elif status_filter == "Inactive":
                    staff_query += " AND s.IsActive = 0"

                staff_query += """
                    ORDER BY b.BranchName, s.FirstName, s.LastName
                """

                staff = read_query(staff_query, tuple(staff_params))

                st.dataframe(
                    staff.drop(columns=["BranchID"]),
                    use_container_width=True,
                    hide_index=True
                )

                st.caption(f"Showing {len(staff)} staff member(s).")

            # --------------------------------------------------
            # ADD STAFF
            # --------------------------------------------------
            with add_tab:
                st.subheader("Add a New Staff Member")

                active_branches = branches[
                    branches["IsActive"] == 1
                ]

                if active_branches.empty:
                    st.warning("There are no active branches available.")
                else:
                    with st.form("create_staff_form"):
                        new_branch = st.selectbox(
                            "Branch",
                            active_branches["BranchID"].tolist(),
                            format_func=lambda x: active_branches.loc[
                                active_branches["BranchID"] == x,
                                "BranchName"
                            ].iloc[0],
                            key="new_staff_branch"
                        )

                        new_first_name = st.text_input("First Name")
                        new_last_name = st.text_input("Last Name")
                        new_role = st.selectbox(
                            "Role",
                            ["Waiter", "Kitchen Staff", "Cashier", "Manager"],
                            key="new_staff_role"
                        )
                        new_phone = st.text_input("Phone (Optional)")

                        create_staff = st.form_submit_button(
                            "Create Staff Member",
                            use_container_width=True
                        )

                    if create_staff:
                        if (
                            not new_first_name.strip()
                            or not new_last_name.strip()
                        ):
                            st.warning(
                                "First name and last name are required."
                            )
                        else:
                            try:
                                execute_query("""
                                    INSERT INTO Staff
                                        (
                                            BranchID,
                                            FirstName,
                                            LastName,
                                            Role,
                                            Phone,
                                            IsActive
                                        )
                                    VALUES (%s, %s, %s, %s, %s, 1)
                                """, (
                                    int(new_branch),
                                    new_first_name.strip(),
                                    new_last_name.strip(),
                                    new_role,
                                    new_phone.strip() or None
                                ))

                                st.success(
                                    "Staff member created successfully."
                                )
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)

            # --------------------------------------------------
            # UPDATE / ARCHIVE / REACTIVATE STAFF
            # --------------------------------------------------
            with manage_tab:
                st.subheader("Update or Archive a Staff Member")

                all_staff = read_query("""
                    SELECT
                        s.StaffID,
                        s.BranchID,
                        b.BranchName,
                        s.FirstName,
                        s.LastName,
                        s.Role,
                        s.Phone,
                        s.IsActive
                    FROM Staff s
                    JOIN Branch b ON s.BranchID = b.BranchID
                    ORDER BY b.BranchName, s.FirstName, s.LastName
                """)

                if all_staff.empty:
                    st.info("No staff members found.")
                else:
                    selected_staff_id = st.selectbox(
                        "Select Staff Member",
                        all_staff["StaffID"].tolist(),
                        format_func=lambda x: all_staff.loc[
                            all_staff["StaffID"] == x
                        ].apply(
                            lambda r: (
                                f'{r["FirstName"]} {r["LastName"]} '
                                f'— {r["BranchName"]} '
                                f'({"Active" if r["IsActive"] else "Inactive"})'
                            ),
                            axis=1
                        ).iloc[0],
                        key="edit_staff_id"
                    )

                    selected_staff = all_staff[
                        all_staff["StaffID"] == selected_staff_id
                    ].iloc[0]

                    with st.form("update_staff_form"):
                        branch_ids = branches["BranchID"].tolist()
                        current_branch_index = branch_ids.index(
                            int(selected_staff["BranchID"])
                        )

                        edit_branch = st.selectbox(
                            "Branch",
                            branch_ids,
                            index=current_branch_index,
                            format_func=lambda x: branches.loc[
                                branches["BranchID"] == x,
                                "BranchName"
                            ].iloc[0],
                            key="edit_staff_branch"
                        )

                        edit_first_name = st.text_input(
                            "First Name",
                            value=str(selected_staff["FirstName"])
                        )
                        edit_last_name = st.text_input(
                            "Last Name",
                            value=str(selected_staff["LastName"])
                        )

                        role_options = [
                            "Waiter",
                            "Kitchen Staff",
                            "Cashier",
                            "Manager"
                        ]
                        current_role = str(selected_staff["Role"])
                        role_index = (
                            role_options.index(current_role)
                            if current_role in role_options else 0
                        )

                        edit_role = st.selectbox(
                            "Role",
                            role_options,
                            index=role_index,
                            key="edit_staff_role"
                        )

                        edit_phone = st.text_input(
                            "Phone (Optional)",
                            value=(
                                ""
                                if pd.isna(selected_staff["Phone"])
                                else str(selected_staff["Phone"])
                            )
                        )

                        update_staff = st.form_submit_button(
                            "Save Changes",
                            use_container_width=True
                        )

                    if update_staff:
                        if (
                            not edit_first_name.strip()
                            or not edit_last_name.strip()
                        ):
                            st.warning(
                                "First name and last name are required."
                            )
                        else:
                            try:
                                execute_query("""
                                    UPDATE Staff
                                    SET
                                        BranchID = %s,
                                        FirstName = %s,
                                        LastName = %s,
                                        Role = %s,
                                        Phone = %s
                                    WHERE StaffID = %s
                                """, (
                                    int(edit_branch),
                                    edit_first_name.strip(),
                                    edit_last_name.strip(),
                                    edit_role,
                                    edit_phone.strip() or None,
                                    int(selected_staff_id)
                                ))

                                st.success(
                                    "Staff information updated."
                                )
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)

                    st.divider()

                    if bool(selected_staff["IsActive"]):
                        st.warning(
                            "Archiving deactivates this staff member while "
                            "preserving historical orders and payment records."
                        )

                        if st.button(
                            "Archive Staff Member",
                            key="archive_staff_button"
                        ):
                            try:
                                execute_query("""
                                    UPDATE Staff
                                    SET IsActive = 0
                                    WHERE StaffID = %s
                                """, (int(selected_staff_id),))

                                st.success(
                                    "Staff member archived (deactivated)."
                                )
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)
                    else:
                        st.info(
                            "This staff member is currently inactive."
                        )

                        if st.button(
                            "Reactivate Staff Member",
                            key="reactivate_staff_button"
                        ):
                            try:
                                execute_query("""
                                    UPDATE Staff
                                    SET IsActive = 1
                                    WHERE StaffID = %s
                                """, (int(selected_staff_id),))

                                st.success(
                                    "Staff member reactivated."
                                )
                                st.rerun()

                            except mysql.connector.Error as e:
                                show_db_error(e)

        # --------------------------------------------------
        # USER ACCOUNT MANAGEMENT (MANAGER ONLY)
        # --------------------------------------------------
        with accounts_tab:
            st.subheader("Create Employee Login")
            st.caption("Accounts use the employee's Staff role to determine access. Passwords are stored as salted PBKDF2 hashes.")
            eligible_staff = read_query("""
                SELECT s.StaffID, s.FirstName, s.LastName, s.Role, s.BranchID
                FROM Staff s
                LEFT JOIN StaffAccount a ON a.StaffID = s.StaffID
                WHERE s.IsActive = 1 AND a.AccountID IS NULL
                ORDER BY s.FirstName, s.LastName
            """)
            if eligible_staff.empty:
                st.info("All active staff members already have accounts, or there are no active staff members.")
            else:
                with st.form("create_employee_account"):
                    account_staff_id = st.selectbox(
                        "Staff member",
                        eligible_staff["StaffID"].tolist(),
                        format_func=lambda x: eligible_staff.loc[eligible_staff["StaffID"] == x].apply(
                            lambda r: f'{r["FirstName"]} {r["LastName"]} — {r["Role"]}', axis=1
                        ).iloc[0]
                    )
                    account_username = st.text_input("Username")
                    account_password = st.text_input("Temporary password (min. 8 characters)", type="password")
                    account_password_confirm = st.text_input("Confirm password", type="password")
                    account_submit = st.form_submit_button("Create Login Account", use_container_width=True)
                if account_submit:
                    if not account_username.strip() or len(account_password) < 8:
                        st.error("Enter a username and a password with at least 8 characters.")
                    elif account_password != account_password_confirm:
                        st.error("Passwords do not match.")
                    else:
                        try:
                            execute_query("""
                                INSERT INTO StaffAccount (StaffID, Username, PasswordHash)
                                VALUES (%s, %s, %s)
                            """, (int(account_staff_id), account_username.strip(), hash_password(account_password)))
                            st.success("Login account created successfully.")
                            st.rerun()
                        except mysql.connector.Error as e:
                            show_db_error(e)

            st.divider()
            st.subheader("Existing User Accounts")
            account_list = read_query("""
                SELECT a.AccountID, a.Username, s.StaffID,
                       CONCAT(s.FirstName, ' ', s.LastName) AS StaffName,
                       s.Role, s.IsActive, a.LastLoginAt
                FROM StaffAccount a
                JOIN Staff s ON s.StaffID = a.StaffID
                ORDER BY s.FirstName, s.LastName
            """)
            st.dataframe(account_list, use_container_width=True, hide_index=True)
            if not account_list.empty:
                reset_account_id = st.selectbox(
                    "Select account to reset password",
                    account_list["AccountID"].tolist(),
                    format_func=lambda x: account_list.loc[account_list["AccountID"] == x].apply(
                        lambda r: f'{r["Username"]} — {r["StaffName"]}', axis=1
                    ).iloc[0]
                )
                with st.form("reset_account_password"):
                    reset_password = st.text_input("New password (min. 8 characters)", type="password")
                    reset_confirm = st.text_input("Confirm new password", type="password")
                    reset_submit = st.form_submit_button("Reset Password")
                if reset_submit:
                    if len(reset_password) < 8:
                        st.error("Password must contain at least 8 characters.")
                    elif reset_password != reset_confirm:
                        st.error("Passwords do not match.")
                    else:
                        try:
                            execute_query("UPDATE StaffAccount SET PasswordHash = %s WHERE AccountID = %s", (hash_password(reset_password), int(reset_account_id)))
                            st.success("Password reset successfully.")
                            st.rerun()
                        except mysql.connector.Error as e:
                            show_db_error(e)

    except mysql.connector.Error as e:
        show_db_error(e)


# BRANCHES
# ==================================================

elif page == "Branches":

    st.header("🏢 Branch Management")

    try:
        branches = read_query("""
            SELECT
                b.BranchID,
                b.BranchName,
                b.Address,
                b.Phone,
                b.IsActive,
                COUNT(t.TableID) AS TableCount
            FROM Branch b
            LEFT JOIN RestaurantTable t
                ON b.BranchID = t.BranchID
            GROUP BY
                b.BranchID,
                b.BranchName,
                b.Address,
                b.Phone,
                b.IsActive
            ORDER BY b.BranchName
        """)

        st.dataframe(
            branches,
            use_container_width=True,
            hide_index=True
        )

    except mysql.connector.Error as e:
        show_db_error(e)


# ==================================================
# PAYMENTS
# ==================================================

elif page == "Payments":

    st.header("💳 Payment Management")

    tab1, tab2 = st.tabs([
        "Record Payment",
        "Payment History"
    ])

    # RECORD PAYMENT

    with tab1:

        try:
            orders = read_query("""
                SELECT
                    o.OrderID,
                    o.OrderStatus,
                    t.BranchID,

                    COALESCE((
                        SELECT SUM(
                            oi.Quantity * oi.UnitPrice
                        )
                        FROM OrderItem oi
                        WHERE oi.OrderID = o.OrderID
                    ), 0) AS OrderTotal,

                    COALESCE((
                        SELECT SUM(p.Amount)
                        FROM Payment p
                        WHERE p.OrderID = o.OrderID
                          AND p.PaymentStatus
                              IN ('Pending', 'Completed')
                    ), 0) AS Paid

                FROM RestaurantOrder o
                JOIN RestaurantTable t ON t.TableID = o.TableID
                WHERE o.OrderStatus
                    NOT IN ('Closed', 'Cancelled')
                ORDER BY o.OrderID DESC
            """)

            if not orders.empty:

                order_id = st.selectbox(
                    "Select Order",
                    orders["OrderID"].tolist()
                )

                order = orders[
                    orders["OrderID"] == order_id
                ].iloc[0]

                remaining = (
                    float(order["OrderTotal"])
                    - float(order["Paid"])
                )

                st.metric(
                    "Remaining Balance",
                    money(remaining)
                )

                cashiers = read_query("""
                    SELECT
                        s.StaffID,
                        CONCAT(
                            s.FirstName,
                            ' ',
                            s.LastName,
                            ' - ',
                            b.BranchName
                        ) AS CashierName
                    FROM Staff s
                    JOIN Branch b
                        ON s.BranchID = b.BranchID
                    WHERE s.Role = 'Cashier'
                      AND s.IsActive = 1
                      AND s.BranchID = %s
                    ORDER BY s.FirstName
                """, (int(order["BranchID"]),))

                if remaining > 0 and not cashiers.empty:

                    if current_role == "Cashier":
                        cashier_id = int(current_user["staff_id"])
                        st.caption(f"Payment recorded by: {current_user['name']}")
                    else:
                        cashier_id = st.selectbox(
                            "Cashier",
                            cashiers["StaffID"].tolist(),
                            format_func=lambda x: cashiers.loc[
                                cashiers["StaffID"] == x,
                                "CashierName"
                            ].iloc[0]
                        )

                    with st.form("payment_form"):

                        amount = st.number_input(
                            "Payment Amount",
                            min_value=0.01,
                            max_value=remaining,
                            value=min(remaining, 1.00),
                            step=1.00
                        )

                        method = st.selectbox(
                            "Payment Method",
                            ["Cash", "Card"]
                        )

                        submit_payment = st.form_submit_button(
                            "Record Payment"
                        )

                    if submit_payment:

                        conn = None

                        try:
                            conn = get_connection()
                            cursor = conn.cursor()

                            result = cursor.callproc(
                                "sp_record_payment",
                                [
                                    int(order_id),
                                    int(cashier_id),
                                    Decimal(str(amount)),
                                    method,
                                    0
                                ]
                            )

                            conn.commit()

                            st.success(
                                "Payment recorded successfully! "
                                f"Remaining balance: "
                                f"{money(result[4])}"
                            )

                        except mysql.connector.Error as e:
                            if conn:
                                conn.rollback()
                            show_db_error(e)

                        finally:
                            if conn:
                                conn.close()

                elif remaining <= 0:
                    st.info(
                        "This order has no remaining balance."
                    )

                else:
                    st.warning("No active cashiers found.")

            else:
                st.info("No payable orders found.")

        except mysql.connector.Error as e:
            show_db_error(e)


    # PAYMENT HISTORY

    with tab2:

        try:
            payments = read_query("""
                SELECT
                    p.PaymentID,
                    p.OrderID,
                    CONCAT(
                        s.FirstName,
                        ' ',
                        s.LastName
                    ) AS Cashier,
                    p.Amount,
                    p.PaymentMethod,
                    p.PaymentStatus,
                    p.PaymentDate
                FROM Payment p
                JOIN Staff s
                    ON p.RecordedByStaffID = s.StaffID
                ORDER BY p.PaymentDate DESC
            """)

            st.dataframe(
                payments,
                use_container_width=True,
                hide_index=True
            )

        except mysql.connector.Error as e:
            show_db_error(e)


# ==================================================
# FOOTER
# ==================================================

st.sidebar.divider()
st.sidebar.caption("DineFlow | Squad 04")
