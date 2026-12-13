-- =====================================================================
-- DineFlow: Multi-Branch Restaurant Operations Platform
-- 01_schema_ddl.sql  -  Master DDL script (MySQL 8.0.16+ / 9.x)
-- Squad 04 - Database Systems I - Lab 3
--
-- Run order: 01_schema_ddl.sql -> 02_data_seed.sql -> 03_business_queries.sql
-- Sections:
--   1. Database
--   2. Tables (12)          - keys, NOT NULL, UNIQUE, CHECK, FK rules
--   3. Views                - Steve Conger derived values + KVKK masking
--   4. Triggers             - business rules a CHECK cannot express
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. DATABASE
-- utf8mb4 stores every Unicode character (Turkish letters, emoji);
-- utf8mb4_0900_ai_ci is accent- and case-insensitive for comparisons.
-- ---------------------------------------------------------------------
DROP DATABASE IF EXISTS dineflow;
CREATE DATABASE dineflow
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;
USE dineflow;

-- ---------------------------------------------------------------------
-- 2. TABLES
-- Parents are created before children so every FK can be resolved.
-- Every FK uses ON DELETE RESTRICT: referenced history is never deleted;
-- records are deactivated with IsActive / IsAvailable instead.
-- Every FK also uses ON UPDATE RESTRICT: surrogate keys never change, and
-- cascaded updates would bypass the triggers (MySQL does not fire triggers
-- for cascaded foreign key actions).
-- ---------------------------------------------------------------------

-- 2.1 Branch: one restaurant location (BR-14, BR-15)
CREATE TABLE Branch (
  BranchID    INT           NOT NULL AUTO_INCREMENT,
  BranchName  VARCHAR(100)  NOT NULL,
  Address     VARCHAR(255)  NOT NULL,
  Phone       VARCHAR(20)   NULL,
  IsActive    BOOLEAN       NOT NULL DEFAULT TRUE,
  CONSTRAINT pk_branch       PRIMARY KEY (BranchID),
  CONSTRAINT uq_branch_name  UNIQUE (BranchName),
  CONSTRAINT uq_branch_phone UNIQUE (Phone)
) ENGINE = InnoDB;

-- 2.2 Staff: employee assigned to one branch (BR-02, BR-08, BR-14)
CREATE TABLE Staff (
  StaffID    INT          NOT NULL AUTO_INCREMENT,
  BranchID   INT          NOT NULL,
  FirstName  VARCHAR(50)  NOT NULL,
  LastName   VARCHAR(50)  NOT NULL,
  Role       VARCHAR(30)  NOT NULL,
  Phone      VARCHAR(20)  NULL,
  IsActive   BOOLEAN      NOT NULL DEFAULT TRUE,
  CONSTRAINT pk_staff PRIMARY KEY (StaffID),
  CONSTRAINT fk_staff_branch FOREIGN KEY (BranchID)
    REFERENCES Branch (BranchID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_staff_role
    CHECK (Role IN ('Waiter', 'Kitchen Staff', 'Cashier', 'Manager'))
) ENGINE = InnoDB;

-- 2.3 StaffAccount: optional login credentials, 1:1 with Staff
--     UNIQUE (StaffID) is what turns the relationship into 1:0..1.
CREATE TABLE StaffAccount (
  AccountID     INT           NOT NULL AUTO_INCREMENT,
  StaffID       INT           NOT NULL,
  Username      VARCHAR(50)   NOT NULL,
  PasswordHash  VARCHAR(255)  NOT NULL,   -- bcrypt/Argon2 hash, never plain text
  LastLoginAt   DATETIME      NULL,
  CONSTRAINT pk_staffaccount PRIMARY KEY (AccountID),
  CONSTRAINT uq_account_staff    UNIQUE (StaffID),
  CONSTRAINT uq_account_username UNIQUE (Username),
  CONSTRAINT fk_account_staff FOREIGN KEY (StaffID)
    REFERENCES Staff (StaffID) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB;

-- 2.4 RestaurantTable: physical table in a branch.
--     No TableStatus column: availability is derived (v_table_availability).
CREATE TABLE RestaurantTable (
  TableID      INT  NOT NULL AUTO_INCREMENT,
  BranchID     INT  NOT NULL,
  TableNumber  INT  NOT NULL,
  Capacity     INT  NOT NULL,
  CONSTRAINT pk_table PRIMARY KEY (TableID),
  CONSTRAINT uq_table_branch_number UNIQUE (BranchID, TableNumber),
  CONSTRAINT fk_table_branch FOREIGN KEY (BranchID)
    REFERENCES Branch (BranchID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_table_capacity CHECK (Capacity > 0),
  CONSTRAINT ck_table_number   CHECK (TableNumber > 0)
) ENGINE = InnoDB;

-- 2.5 Customer: optional identity for dine-in orders (data minimisation)
CREATE TABLE Customer (
  CustomerID  INT          NOT NULL AUTO_INCREMENT,
  FirstName   VARCHAR(50)  NOT NULL,
  LastName    VARCHAR(50)  NOT NULL,
  Phone       VARCHAR(20)  NULL,
  CONSTRAINT pk_customer PRIMARY KEY (CustomerID)
) ENGINE = InnoDB;

-- 2.6 Category: shared menu grouping
CREATE TABLE Category (
  CategoryID    INT           NOT NULL AUTO_INCREMENT,
  CategoryName  VARCHAR(60)   NOT NULL,
  Description   VARCHAR(255)  NULL,
  CONSTRAINT pk_category PRIMARY KEY (CategoryID),
  CONSTRAINT uq_category_name UNIQUE (CategoryName)
) ENGINE = InnoDB;

-- 2.7 MenuItem: shared menu product, VAT-inclusive price (BR-03, BR-10)
CREATE TABLE MenuItem (
  MenuItemID   INT            NOT NULL AUTO_INCREMENT,
  CategoryID   INT            NOT NULL,
  ItemName     VARCHAR(100)   NOT NULL,
  Description  VARCHAR(255)   NULL,
  Price        DECIMAL(10,2)  NOT NULL,
  IsAvailable  BOOLEAN        NOT NULL DEFAULT TRUE,
  CONSTRAINT pk_menuitem PRIMARY KEY (MenuItemID),
  CONSTRAINT uq_menuitem_name UNIQUE (ItemName),
  CONSTRAINT fk_menuitem_category FOREIGN KEY (CategoryID)
    REFERENCES Category (CategoryID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_menuitem_price CHECK (Price > 0)
) ENGINE = InnoDB;

-- 2.8 RestaurantOrder: order header and lifecycle (BR-01, BR-05, BR-06, BR-13)
--     No BranchID (derived through TableID -> RestaurantTable -> Branch, 3NF).
--     No total / VAT / paid columns (derived in v_order_totals).
--     ReceiptNo: gapless legal document number, assigned when the order closes.
CREATE TABLE RestaurantOrder (
  OrderID      INT          NOT NULL AUTO_INCREMENT,
  TableID      INT          NOT NULL,
  StaffID      INT          NOT NULL,
  CustomerID   INT          NULL,
  OrderDate    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  OrderStatus  VARCHAR(20)  NOT NULL DEFAULT 'Pending',
  ReceiptNo    VARCHAR(20)  NULL,
  CONSTRAINT pk_order PRIMARY KEY (OrderID),
  CONSTRAINT uq_order_receipt UNIQUE (ReceiptNo),
  CONSTRAINT fk_order_table FOREIGN KEY (TableID)
    REFERENCES RestaurantTable (TableID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_order_staff FOREIGN KEY (StaffID)
    REFERENCES Staff (StaffID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_order_customer FOREIGN KEY (CustomerID)
    REFERENCES Customer (CustomerID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_order_status
    CHECK (OrderStatus IN ('Pending', 'Preparing', 'Served', 'Closed', 'Cancelled')),
  CONSTRAINT ck_order_receipt_closed
    CHECK (ReceiptNo IS NULL OR OrderStatus = 'Closed')
) ENGINE = InnoDB;

-- Helps "is there an open order on this table?" (BR-01) and per-table history
CREATE INDEX ix_order_table_status ON RestaurantOrder (TableID, OrderStatus);
CREATE INDEX ix_order_date ON RestaurantOrder (OrderDate);

-- 2.9 OrderItem: junction table that resolves RestaurantOrder M:N MenuItem
--     (BR-03, BR-04, BR-07, BR-08, BR-09)
CREATE TABLE OrderItem (
  OrderItemID  INT            NOT NULL AUTO_INCREMENT,
  OrderID      INT            NOT NULL,
  MenuItemID   INT            NOT NULL,
  Quantity     INT            NOT NULL,
  UnitPrice    DECIMAL(10,2)  NOT NULL,        -- price snapshot at order time
  ItemStatus   VARCHAR(20)    NOT NULL DEFAULT 'Pending',
  Notes        VARCHAR(255)   NULL,
  CONSTRAINT pk_orderitem PRIMARY KEY (OrderItemID),
  CONSTRAINT uq_orderitem_order_menu UNIQUE (OrderID, MenuItemID),
  CONSTRAINT fk_orderitem_order FOREIGN KEY (OrderID)
    REFERENCES RestaurantOrder (OrderID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_orderitem_menuitem FOREIGN KEY (MenuItemID)
    REFERENCES MenuItem (MenuItemID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_orderitem_quantity  CHECK (Quantity BETWEEN 1 AND 20),
  CONSTRAINT ck_orderitem_unitprice CHECK (UnitPrice > 0),
  CONSTRAINT ck_orderitem_status
    CHECK (ItemStatus IN ('Pending', 'Preparing', 'Ready', 'Served'))
) ENGINE = InnoDB;

-- 2.10 Payment: one or more (split) payments per order (BR-11, BR-12, BR-13)
CREATE TABLE Payment (
  PaymentID          INT            NOT NULL AUTO_INCREMENT,
  OrderID            INT            NOT NULL,
  RecordedByStaffID  INT            NOT NULL,
  Amount             DECIMAL(10,2)  NOT NULL,
  PaymentMethod      VARCHAR(20)    NOT NULL,
  PaymentStatus      VARCHAR(20)    NOT NULL DEFAULT 'Pending',
  PaymentDate        DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_payment PRIMARY KEY (PaymentID),
  CONSTRAINT fk_payment_order FOREIGN KEY (OrderID)
    REFERENCES RestaurantOrder (OrderID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_payment_staff FOREIGN KEY (RecordedByStaffID)
    REFERENCES Staff (StaffID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_payment_amount CHECK (Amount > 0),
  CONSTRAINT ck_payment_method CHECK (PaymentMethod IN ('Cash', 'Card', 'Other')),
  CONSTRAINT ck_payment_status
    CHECK (PaymentStatus IN ('Pending', 'Completed', 'Failed', 'Cancelled'))
) ENGINE = InnoDB;

-- Balance checks always filter Payment by (OrderID, PaymentStatus) and sum Amount
CREATE INDEX ix_payment_order_status ON Payment (OrderID, PaymentStatus, Amount);

-- 2.11 OrderStatusHistory: append-only audit trail of order status changes
CREATE TABLE OrderStatusHistory (
  HistoryID         INT          NOT NULL AUTO_INCREMENT,
  OrderID           INT          NOT NULL,
  OldStatus         VARCHAR(20)  NOT NULL,
  NewStatus         VARCHAR(20)  NOT NULL,
  ChangedByStaffID  INT          NOT NULL,
  ChangedAt         DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT pk_history PRIMARY KEY (HistoryID),
  CONSTRAINT fk_history_order FOREIGN KEY (OrderID)
    REFERENCES RestaurantOrder (OrderID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT fk_history_staff FOREIGN KEY (ChangedByStaffID)
    REFERENCES Staff (StaffID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_history_old
    CHECK (OldStatus IN ('Pending', 'Preparing', 'Served', 'Closed', 'Cancelled')),
  CONSTRAINT ck_history_new
    CHECK (NewStatus IN ('Pending', 'Preparing', 'Served', 'Closed', 'Cancelled')),
  CONSTRAINT ck_history_changed CHECK (OldStatus <> NewStatus)
) ENGINE = InnoDB;

-- 2.12 DocumentSequence: gapless receipt counter per branch and year.
--      AUTO_INCREMENT cannot be used for legal numbering: a rolled-back
--      insert consumes its value and leaves a gap. This counter is updated
--      inside the closing transaction, so a rollback also rolls it back.
CREATE TABLE DocumentSequence (
  BranchID    INT       NOT NULL,
  DocYear     SMALLINT  NOT NULL,
  LastNumber  INT       NOT NULL DEFAULT 0,
  CONSTRAINT pk_docseq PRIMARY KEY (BranchID, DocYear),
  CONSTRAINT fk_docseq_branch FOREIGN KEY (BranchID)
    REFERENCES Branch (BranchID) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT ck_docseq_number CHECK (LastNumber >= 0)
) ENGINE = InnoDB;


-- ---------------------------------------------------------------------
-- 3. VIEWS
-- Steve Conger principle: derived values are computed, never stored.
-- ---------------------------------------------------------------------

-- 3.1 Order totals (BR-10, BR-12, BR-13)
--     Prices include 10% VAT, so VAT = Gross x 10 / 110.
CREATE VIEW v_order_totals AS
SELECT
  o.OrderID,
  t.BranchID,
  o.OrderStatus,
  o.OrderDate,
  COALESCE(li.GrossTotal, 0.00)                                  AS GrossTotal,
  ROUND(COALESCE(li.GrossTotal, 0) * 10 / 110, 2)                AS VatAmount,
  COALESCE(li.GrossTotal, 0) - ROUND(COALESCE(li.GrossTotal, 0) * 10 / 110, 2)
                                                                 AS NetAmount,
  COALESCE(pa.PaidAmount, 0.00)                                  AS PaidAmount,
  COALESCE(li.GrossTotal, 0) - COALESCE(pa.PaidAmount, 0)        AS RemainingBalance
FROM RestaurantOrder o
JOIN RestaurantTable t ON t.TableID = o.TableID
LEFT JOIN (
  SELECT OrderID, SUM(Quantity * UnitPrice) AS GrossTotal
  FROM OrderItem
  GROUP BY OrderID
) li ON li.OrderID = o.OrderID
LEFT JOIN (
  SELECT OrderID, SUM(Amount) AS PaidAmount
  FROM Payment
  WHERE PaymentStatus = 'Completed'
  GROUP BY OrderID
) pa ON pa.OrderID = o.OrderID;

-- 3.2 Table availability (BR-01): replaces the removed TableStatus column.
--     A table is Occupied while it has a Pending, Preparing or Served order.
CREATE VIEW v_table_availability AS
SELECT
  t.TableID,
  t.BranchID,
  b.BranchName,
  t.TableNumber,
  t.Capacity,
  CASE WHEN EXISTS (
         SELECT 1 FROM RestaurantOrder o
         WHERE o.TableID = t.TableID
           AND o.OrderStatus IN ('Pending', 'Preparing', 'Served'))
       THEN 'Occupied' ELSE 'Available'
  END AS Availability
FROM RestaurantTable t
JOIN Branch b ON b.BranchID = t.BranchID;

-- 3.3 KVKK masking: staff screens show customers without full phone numbers.
CREATE VIEW v_customer_masked AS
SELECT
  CustomerID,
  FirstName,
  CONCAT(LEFT(LastName, 1), '.') AS LastNameInitial,
  CASE WHEN Phone IS NULL THEN NULL
       ELSE CONCAT(LEFT(Phone, 4), REPEAT('*', GREATEST(CHAR_LENGTH(Phone) - 6, 0)), RIGHT(Phone, 2))
  END AS PhoneMasked
FROM Customer;

CREATE VIEW v_staff_masked AS
SELECT
  s.StaffID,
  s.BranchID,
  CONCAT(s.FirstName, ' ', LEFT(s.LastName, 1), '.') AS DisplayName,
  s.Role,
  CASE WHEN s.Phone IS NULL THEN NULL
       ELSE CONCAT(LEFT(s.Phone, 4), REPEAT('*', GREATEST(CHAR_LENGTH(s.Phone) - 6, 0)), RIGHT(s.Phone, 2))
  END AS PhoneMasked,
  s.IsActive
FROM Staff s;


-- ---------------------------------------------------------------------
-- 4. TRIGGERS
-- A CHECK constraint can only see its own row. Rules that need other
-- rows or tables are enforced here, inside the same transaction as the
-- statement that fires them. SQLSTATE '45000' = user-defined error.
--
-- Serialisation (AI audit, Lab 3): every trigger that depends on the
-- state of an order first locks that order's row (or, for a new order,
-- its table's row) with SELECT ... FOR UPDATE. Concurrent writes to the
-- same order are therefore checked one after another, even when they do
-- not go through the stored procedures in 03_business_queries.sql.
-- Lock order everywhere: RestaurantTable -> RestaurantOrder -> Payment.
-- ---------------------------------------------------------------------
DELIMITER $$

-- 4.1 New order: BR-01, BR-02, BR-14, BR-15
CREATE TRIGGER trg_order_before_insert
BEFORE INSERT ON RestaurantOrder
FOR EACH ROW
BEGIN
  DECLARE v_table_branch  INT;
  DECLARE v_branch_active BOOLEAN;
  DECLARE v_staff_branch  INT;
  DECLARE v_staff_role    VARCHAR(30);
  DECLARE v_staff_active  BOOLEAN;
  DECLARE v_open          INT;

  -- Every order starts its life cycle at Pending, without a receipt.
  SET NEW.OrderStatus = 'Pending';
  SET NEW.ReceiptNo   = NULL;

  -- Lock the table row: concurrent orders for the same table queue here.
  SELECT t.BranchID, b.IsActive INTO v_table_branch, v_branch_active
  FROM RestaurantTable t JOIN Branch b ON b.BranchID = t.BranchID
  WHERE t.TableID = NEW.TableID
  FOR UPDATE OF t;

  SELECT BranchID, Role, IsActive INTO v_staff_branch, v_staff_role, v_staff_active
  FROM Staff WHERE StaffID = NEW.StaffID;

  -- Unknown table or staff: report the standard foreign key error (1452).
  IF v_table_branch IS NULL OR v_staff_branch IS NULL THEN
    SIGNAL SQLSTATE '23000' SET MYSQL_ERRNO = 1452,
      MESSAGE_TEXT = 'Cannot add the order: TableID or StaffID does not exist';
  END IF;

  IF v_branch_active IS NOT TRUE THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-15: the branch is inactive and cannot receive new orders';
  END IF;
  IF v_staff_role <> 'Waiter' OR v_staff_active IS NOT TRUE THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-02: only an active Waiter can create an order';
  END IF;
  IF v_staff_branch <> v_table_branch THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-14: the waiter does not work in this table''s branch';
  END IF;
  -- Locking read: always sees the latest committed orders of this table.
  SELECT COUNT(*) INTO v_open FROM RestaurantOrder
  WHERE TableID = NEW.TableID AND OrderStatus IN ('Pending', 'Preparing', 'Served')
  FOR SHARE;
  IF v_open > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-01: this table already has an open order';
  END IF;
END$$

-- 4.2 Order status changes: BR-05, BR-06, BR-07, BR-13 + gapless receipt
CREATE TRIGGER trg_order_before_update
BEFORE UPDATE ON RestaurantOrder
FOR EACH ROW
BEGIN
  DECLARE v_lines     INT;
  DECLARE v_unserved  INT;
  DECLARE v_payments  INT;
  DECLARE v_total     DECIMAL(10,2);
  DECLARE v_paid      DECIMAL(10,2);
  DECLARE v_branch    INT;
  DECLARE v_year      SMALLINT;
  DECLARE v_number    INT;

  -- Structural columns of an order never change after creation.
  IF NEW.TableID <> OLD.TableID OR NEW.StaffID <> OLD.StaffID
     OR NEW.OrderDate <> OLD.OrderDate THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order table, waiter and date cannot be changed';
  END IF;
  -- Receipt numbers are assigned only by this trigger.
  IF NOT (NEW.ReceiptNo <=> OLD.ReceiptNo) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ReceiptNo is assigned automatically and cannot be edited';
  END IF;

  IF NEW.OrderStatus <> OLD.OrderStatus THEN
    -- BR-05 / BR-06: only these four transitions exist.
    IF NOT (   (OLD.OrderStatus = 'Pending'   AND NEW.OrderStatus IN ('Preparing', 'Cancelled'))
            OR (OLD.OrderStatus = 'Preparing' AND NEW.OrderStatus = 'Served')
            OR (OLD.OrderStatus = 'Served'    AND NEW.OrderStatus = 'Closed')) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-05/BR-06: invalid order status transition';
    END IF;

    -- BR-06: an order with a started or completed payment cannot be cancelled.
    IF NEW.OrderStatus = 'Cancelled' THEN
      SELECT COUNT(*) INTO v_payments FROM Payment
      WHERE OrderID = OLD.OrderID AND PaymentStatus IN ('Pending', 'Completed');
      IF v_payments > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-06: an order with a payment cannot be cancelled';
      END IF;
    END IF;

    -- BR-07: an order needs at least one line before it goes to the kitchen.
    IF NEW.OrderStatus = 'Preparing' THEN
      SELECT COUNT(*) INTO v_lines FROM OrderItem WHERE OrderID = OLD.OrderID;
      IF v_lines = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: an order needs at least one line before Preparing';
      END IF;
    END IF;

    -- BR-05 / BR-08: an order is Served (and can close) only when every line is Served.
    IF NEW.OrderStatus IN ('Served', 'Closed') THEN
      SELECT COUNT(*) INTO v_unserved FROM OrderItem
      WHERE OrderID = OLD.OrderID AND ItemStatus <> 'Served';
      IF v_unserved > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-05: every order line must be Served first';
      END IF;
    END IF;

    -- BR-13: close only when completed payments cover the full total,
    -- then issue the next gapless receipt number for the branch and year.
    IF NEW.OrderStatus = 'Closed' THEN
      SELECT COALESCE(SUM(Quantity * UnitPrice), 0) INTO v_total
      FROM OrderItem WHERE OrderID = OLD.OrderID;
      SELECT COALESCE(SUM(Amount), 0) INTO v_paid
      FROM Payment WHERE OrderID = OLD.OrderID AND PaymentStatus = 'Completed';
      IF v_paid <> v_total OR v_total = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-13: completed payments must equal the order total';
      END IF;

      SELECT BranchID INTO v_branch FROM RestaurantTable WHERE TableID = OLD.TableID;
      SET v_year = YEAR(OLD.OrderDate);
      -- Creates the counter row on the first close of the year and locks it.
      -- Concurrent closes in the same branch wait here, so numbers are issued
      -- one after another; a rollback also rolls the counter back (no gaps).
      INSERT INTO DocumentSequence (BranchID, DocYear, LastNumber)
      VALUES (v_branch, v_year, 0)
      ON DUPLICATE KEY UPDATE LastNumber = LastNumber;
      UPDATE DocumentSequence SET LastNumber = LastNumber + 1
      WHERE BranchID = v_branch AND DocYear = v_year;
      SELECT LastNumber INTO v_number FROM DocumentSequence
      WHERE BranchID = v_branch AND DocYear = v_year;
      SET NEW.ReceiptNo = CONCAT('B', LPAD(v_branch, GREATEST(2, CHAR_LENGTH(v_branch)), '0'), '-',
                                 v_year, '-', LPAD(v_number, GREATEST(6, CHAR_LENGTH(v_number)), '0'));
    END IF;
  END IF;
END$$

-- 4.3 Order rows are never deleted (cancel instead)
CREATE TRIGGER trg_order_before_delete
BEFORE DELETE ON RestaurantOrder
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Orders cannot be deleted; cancel a Pending order instead';
END$$

-- 4.4 New order line: BR-03, BR-07, BR-09
CREATE TRIGGER trg_orderitem_before_insert
BEFORE INSERT ON OrderItem
FOR EACH ROW
BEGIN
  DECLARE v_status    VARCHAR(20);
  DECLARE v_available BOOLEAN;
  DECLARE v_price     DECIMAL(10,2);
  DECLARE v_payments  INT;

  -- Lock the order: lines and payments of one order are checked in turn.
  SELECT OrderStatus INTO v_status FROM RestaurantOrder
  WHERE OrderID = NEW.OrderID FOR UPDATE;
  SELECT IsAvailable, Price INTO v_available, v_price
  FROM MenuItem WHERE MenuItemID = NEW.MenuItemID;
  IF v_status IS NULL OR v_price IS NULL THEN
    SIGNAL SQLSTATE '23000' SET MYSQL_ERRNO = 1452,
      MESSAGE_TEXT = 'Cannot add the line: OrderID or MenuItemID does not exist';
  END IF;

  IF v_status IN ('Closed', 'Cancelled') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: lines cannot be added to a closed or cancelled order';
  END IF;

  -- BR-07: once a payment is started (Pending) or completed, the bill is fixed.
  SELECT COUNT(*) INTO v_payments FROM Payment
  WHERE OrderID = NEW.OrderID AND PaymentStatus IN ('Pending', 'Completed');
  IF v_payments > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: lines cannot be added after a payment has started';
  END IF;

  IF v_available IS NOT TRUE THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-03: this menu item is not available';
  END IF;

  SET NEW.UnitPrice  = v_price;      -- BR-09: snapshot of the current price
  SET NEW.ItemStatus = 'Pending';    -- every line starts in the kitchen queue
END$$

-- 4.5 Order line changes: BR-07, BR-08, BR-09
CREATE TRIGGER trg_orderitem_before_update
BEFORE UPDATE ON OrderItem
FOR EACH ROW
BEGIN
  DECLARE v_status   VARCHAR(20);
  DECLARE v_payments INT;

  IF NEW.OrderID <> OLD.OrderID THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'An order line cannot be moved to another order';
  END IF;
  -- A different item means a different price snapshot: delete the line and
  -- insert a new one instead (BR-03 and BR-09 are then checked again).
  IF NEW.MenuItemID <> OLD.MenuItemID THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-09: the menu item of a line cannot be changed; remove the line and add a new one';
  END IF;
  SET NEW.UnitPrice = OLD.UnitPrice;  -- BR-09: the price snapshot is immutable

  -- BR-07: quantity / notes can change only while the line is Pending,
  --        the order is open and no payment has started.
  IF NEW.Quantity <> OLD.Quantity OR NOT (NEW.Notes <=> OLD.Notes) THEN
    IF OLD.ItemStatus <> 'Pending' THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: a line can be changed only while its ItemStatus is Pending';
    END IF;
    SELECT OrderStatus INTO v_status FROM RestaurantOrder
    WHERE OrderID = OLD.OrderID FOR UPDATE;
    SELECT COUNT(*) INTO v_payments FROM Payment
    WHERE OrderID = OLD.OrderID AND PaymentStatus IN ('Pending', 'Completed');
    IF v_status IN ('Closed', 'Cancelled') OR v_payments > 0 THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: lines cannot be changed after a payment has started';
    END IF;
  END IF;

  -- BR-08: kitchen status moves forward one step at a time.
  IF NEW.ItemStatus <> OLD.ItemStatus THEN
    IF NOT (   (OLD.ItemStatus = 'Pending'   AND NEW.ItemStatus = 'Preparing')
            OR (OLD.ItemStatus = 'Preparing' AND NEW.ItemStatus = 'Ready')
            OR (OLD.ItemStatus = 'Ready'     AND NEW.ItemStatus = 'Served')) THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-08: invalid item status transition';
    END IF;
  END IF;
END$$

-- 4.6 Order line removal: BR-07
CREATE TRIGGER trg_orderitem_before_delete
BEFORE DELETE ON OrderItem
FOR EACH ROW
BEGIN
  DECLARE v_status   VARCHAR(20);
  DECLARE v_payments INT;
  IF OLD.ItemStatus <> 'Pending' THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: a line can be removed only while its ItemStatus is Pending';
  END IF;
  SELECT OrderStatus INTO v_status FROM RestaurantOrder
  WHERE OrderID = OLD.OrderID FOR UPDATE;
  SELECT COUNT(*) INTO v_payments FROM Payment
  WHERE OrderID = OLD.OrderID AND PaymentStatus IN ('Pending', 'Completed');
  IF v_status IN ('Closed', 'Cancelled') OR v_payments > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-07: lines cannot be removed after a payment has started';
  END IF;
END$$

-- 4.7 New payment: BR-11, BR-12, BR-14
--     Pending and Completed payments both reserve part of the balance, so two
--     pending card payments cannot overpay together.
CREATE TRIGGER trg_payment_before_insert
BEFORE INSERT ON Payment
FOR EACH ROW
BEGIN
  DECLARE v_status   VARCHAR(20);
  DECLARE v_branch   INT;
  DECLARE v_staff_ok INT;
  DECLARE v_total    DECIMAL(10,2);
  DECLARE v_reserved DECIMAL(10,2);

  -- Lock the order: two cashiers on the same order are checked in turn.
  SELECT o.OrderStatus, t.BranchID INTO v_status, v_branch
  FROM RestaurantOrder o JOIN RestaurantTable t ON t.TableID = o.TableID
  WHERE o.OrderID = NEW.OrderID
  FOR UPDATE OF o;
  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '23000' SET MYSQL_ERRNO = 1452,
      MESSAGE_TEXT = 'Cannot add the payment: OrderID does not exist';
  END IF;
  IF v_status IN ('Closed', 'Cancelled') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-11: payments cannot be recorded for a closed or cancelled order';
  END IF;

  -- BR-14: an active Cashier or Manager of the order's branch records payments.
  SELECT COUNT(*) INTO v_staff_ok FROM Staff
  WHERE StaffID = NEW.RecordedByStaffID AND IsActive = TRUE
    AND Role IN ('Cashier', 'Manager') AND BranchID = v_branch;
  IF v_staff_ok = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-14: only an active cashier or manager of this branch can record a payment';
  END IF;

  IF NEW.PaymentStatus IN ('Pending', 'Completed') THEN
    SELECT COALESCE(SUM(Quantity * UnitPrice), 0) INTO v_total
    FROM OrderItem WHERE OrderID = NEW.OrderID;
    SELECT COALESCE(SUM(Amount), 0) INTO v_reserved
    FROM Payment WHERE OrderID = NEW.OrderID AND PaymentStatus IN ('Pending', 'Completed');
    IF NEW.Amount > v_total - v_reserved THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-11: the payment exceeds the remaining balance';
    END IF;
  END IF;
END$$

-- 4.8 Payment status changes: BR-12 (Pending is the only non-final state)
CREATE TRIGGER trg_payment_before_update
BEFORE UPDATE ON Payment
FOR EACH ROW
BEGIN
  DECLARE v_status VARCHAR(20);
  IF NEW.OrderID <> OLD.OrderID OR NEW.Amount <> OLD.Amount
     OR NEW.PaymentMethod <> OLD.PaymentMethod
     OR NEW.RecordedByStaffID <> OLD.RecordedByStaffID THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-12: a recorded payment cannot be edited, only its status';
  END IF;
  IF NEW.PaymentStatus <> OLD.PaymentStatus THEN
    IF OLD.PaymentStatus <> 'Pending' THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-12: Completed, Failed and Cancelled payments are final';
    END IF;
    IF NEW.PaymentStatus = 'Completed' THEN
      SELECT OrderStatus INTO v_status FROM RestaurantOrder
      WHERE OrderID = OLD.OrderID FOR UPDATE;
      IF v_status IN ('Closed', 'Cancelled') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-11: a payment cannot complete on a closed or cancelled order';
      END IF;
    END IF;
  END IF;
END$$

CREATE TRIGGER trg_payment_before_delete
BEFORE DELETE ON Payment
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Payments cannot be deleted; cancel a Pending payment instead';
END$$

-- 4.9 OrderStatusHistory is append-only (audit trail)
CREATE TRIGGER trg_history_before_update
BEFORE UPDATE ON OrderStatusHistory
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order status history is append-only';
END$$

CREATE TRIGGER trg_history_before_delete
BEFORE DELETE ON OrderStatusHistory
FOR EACH ROW
BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Order status history is append-only';
END$$

DELIMITER ;

-- End of 01_schema_ddl.sql
