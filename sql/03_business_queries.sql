-- =====================================================================
-- DineFlow: Multi-Branch Restaurant Operations Platform
-- 03_business_queries.sql  -  Analytics queries + concurrency control
-- Squad 04 - Database Systems I - Lab 3
--
-- Run after 01_schema_ddl.sql and 02_data_seed.sql.
-- Part A: 8 business analytics queries (JOIN, GROUP BY/HAVING, LEFT JOIN,
--         CTE, window functions). Only Closed orders count as revenue.
-- Part B: stored procedures that use SELECT ... FOR UPDATE inside InnoDB
--         transactions to prevent race conditions (BR-01, BR-11, BR-13).
-- Part C: step-by-step two-session demo of the race condition.
-- =====================================================================
USE dineflow;

-- =====================================================================
-- PART A - BUSINESS ANALYTICS
-- =====================================================================

-- Q1. Monthly revenue per branch and its rank within the month.
--     CTE + window function RANK() OVER (PARTITION BY ...).
WITH monthly AS (
  SELECT
    b.BranchName,
    DATE_FORMAT(v.OrderDate, '%Y-%m')  AS SalesMonth,
    COUNT(*)                           AS ClosedOrders,
    SUM(v.GrossTotal)                  AS Revenue
  FROM v_order_totals v
  JOIN Branch b ON b.BranchID = v.BranchID
  WHERE v.OrderStatus = 'Closed'
  GROUP BY b.BranchName, SalesMonth
)
SELECT
  SalesMonth,
  BranchName,
  ClosedOrders,
  Revenue,
  RANK() OVER (PARTITION BY SalesMonth ORDER BY Revenue DESC) AS RankInMonth
FROM monthly
ORDER BY SalesMonth, RankInMonth;


-- Q2. Top 3 best-selling menu items in every active branch (by revenue).
--     CTE + DENSE_RANK() per branch; LIMIT cannot do "top N per group".
WITH item_sales AS (
  SELECT
    t.BranchID,
    oi.MenuItemID,
    SUM(oi.Quantity)                 AS UnitsSold,
    SUM(oi.Quantity * oi.UnitPrice)  AS ItemRevenue
  FROM OrderItem oi
  JOIN RestaurantOrder o ON o.OrderID = oi.OrderID
  JOIN RestaurantTable t ON t.TableID = o.TableID
  WHERE o.OrderStatus = 'Closed'
  GROUP BY t.BranchID, oi.MenuItemID
),
ranked AS (
  SELECT
    s.*,
    DENSE_RANK() OVER (PARTITION BY s.BranchID ORDER BY s.ItemRevenue DESC) AS ItemRank
  FROM item_sales s
)
SELECT b.BranchName, r.ItemRank, m.ItemName, c.CategoryName, r.UnitsSold, r.ItemRevenue
FROM ranked r
JOIN Branch   b ON b.BranchID   = r.BranchID
JOIN MenuItem m ON m.MenuItemID = r.MenuItemID
JOIN Category c ON c.CategoryID = m.CategoryID
WHERE r.ItemRank <= 3 AND b.IsActive = TRUE
ORDER BY b.BranchName, r.ItemRank;


-- Q3. Waiter performance: orders, revenue, average bill and each waiter's
--     share of their branch revenue. Window SUM() OVER (PARTITION BY ...).
SELECT
  b.BranchName,
  CONCAT(s.FirstName, ' ', s.LastName)                     AS Waiter,
  IF(s.IsActive, 'Active', 'Left')                         AS EmploymentStatus,
  COUNT(*)                                                 AS ClosedOrders,
  SUM(v.GrossTotal)                                        AS Revenue,
  ROUND(AVG(v.GrossTotal), 2)                              AS AverageBill,
  ROUND(100 * SUM(v.GrossTotal)
        / SUM(SUM(v.GrossTotal)) OVER (PARTITION BY b.BranchID), 1) AS PctOfBranchRevenue
FROM v_order_totals v
JOIN RestaurantOrder o ON o.OrderID  = v.OrderID
JOIN Staff s           ON s.StaffID  = o.StaffID
JOIN Branch b          ON b.BranchID = v.BranchID
WHERE v.OrderStatus = 'Closed'
GROUP BY b.BranchID, b.BranchName, s.StaffID, s.FirstName, s.LastName, s.IsActive
ORDER BY b.BranchName, Revenue DESC;


-- Q4. Busy periods: weekday x hour slots with at least 15 orders.
--     GROUP BY two expressions + HAVING (filter on an aggregate).
SELECT
  DAYNAME(o.OrderDate)  AS Weekday,
  HOUR(o.OrderDate)     AS HourOfDay,
  COUNT(*)              AS Orders,
  ROUND(AVG(v.GrossTotal), 2) AS AverageBill
FROM RestaurantOrder o
JOIN v_order_totals v ON v.OrderID = o.OrderID
WHERE o.OrderStatus <> 'Cancelled'
GROUP BY DAYOFWEEK(o.OrderDate), DAYNAME(o.OrderDate), HOUR(o.OrderDate)
HAVING COUNT(*) >= 15
ORDER BY Orders DESC;


-- Q5. Menu performance including items that never sold.
--     LEFT JOIN keeps every menu item; items with no closed sales show 0.
SELECT
  c.CategoryName,
  m.ItemName,
  m.Price                                   AS CurrentPrice,
  IF(m.IsAvailable, 'Yes', 'No')            AS OnMenu,
  COALESCE(SUM(oi.Quantity), 0)             AS UnitsSold,
  COALESCE(SUM(oi.Quantity * oi.UnitPrice), 0) AS Revenue
FROM MenuItem m
JOIN Category c ON c.CategoryID = m.CategoryID
LEFT JOIN OrderItem oi
       ON oi.MenuItemID = m.MenuItemID
      AND oi.OrderID IN (SELECT OrderID FROM RestaurantOrder WHERE OrderStatus = 'Closed')
GROUP BY c.CategoryName, m.MenuItemID, m.ItemName, m.Price, m.IsAvailable
ORDER BY UnitsSold ASC, c.CategoryName
LIMIT 8;


-- Q6. Daily revenue in December with a running total and a 7-day moving
--     average. Window frames: ROWS UNBOUNDED / ROWS 6 PRECEDING.
WITH daily AS (
  SELECT DATE(OrderDate) AS SalesDay, SUM(GrossTotal) AS Revenue
  FROM v_order_totals
  WHERE OrderStatus = 'Closed' AND OrderDate >= '2026-12-01'
  GROUP BY DATE(OrderDate)
)
SELECT
  SalesDay,
  Revenue,
  SUM(Revenue) OVER (ORDER BY SalesDay ROWS UNBOUNDED PRECEDING)       AS RunningTotal,
  ROUND(AVG(Revenue) OVER (ORDER BY SalesDay ROWS 6 PRECEDING), 2)     AS MovingAvg7Days
FROM daily
ORDER BY SalesDay;


-- Q7. BR-09 in action: the 16 Nov price rise. Each line keeps the price
--     that was charged, so revenue before and after is reported correctly.
SELECT
  m.ItemName,
  m.Price                                                         AS PriceToday,
  MIN(oi.UnitPrice)                                               AS LowestPriceCharged,
  MAX(oi.UnitPrice)                                               AS HighestPriceCharged,
  SUM(CASE WHEN o.OrderDate <  '2026-11-16' THEN oi.Quantity ELSE 0 END) AS UnitsBeforeRise,
  SUM(CASE WHEN o.OrderDate >= '2026-11-16' THEN oi.Quantity ELSE 0 END) AS UnitsAfterRise
FROM OrderItem oi
JOIN RestaurantOrder o ON o.OrderID   = oi.OrderID
JOIN MenuItem m        ON m.MenuItemID = oi.MenuItemID
WHERE o.OrderStatus = 'Closed' AND m.CategoryID = 4
GROUP BY m.MenuItemID, m.ItemName, m.Price
HAVING COUNT(DISTINCT oi.UnitPrice) > 1
ORDER BY UnitsAfterRise DESC;


-- Q8. Payment behaviour per branch: method mix, split bills and declined
--     cards. Conditional aggregation over Payment.
SELECT
  b.BranchName,
  COUNT(DISTINCT p.OrderID)                                            AS PaidOrders,
  SUM(p.PaymentStatus = 'Completed' AND p.PaymentMethod = 'Card')      AS CardPayments,
  SUM(p.PaymentStatus = 'Completed' AND p.PaymentMethod = 'Cash')      AS CashPayments,
  SUM(p.PaymentStatus = 'Completed' AND p.PaymentMethod = 'Other')     AS OtherPayments,
  SUM(p.PaymentStatus = 'Failed')                                      AS DeclinedPayments,
  (SELECT COUNT(*) FROM (
     SELECT p2.OrderID FROM Payment p2
     JOIN RestaurantOrder o2 ON o2.OrderID = p2.OrderID
     JOIN RestaurantTable t2 ON t2.TableID = o2.TableID
     WHERE t2.BranchID = b.BranchID AND p2.PaymentStatus = 'Completed'
     GROUP BY p2.OrderID HAVING COUNT(*) > 1) x)                       AS SplitBills
FROM Payment p
JOIN RestaurantOrder o ON o.OrderID  = p.OrderID
JOIN RestaurantTable t ON t.TableID  = o.TableID
JOIN Branch b          ON b.BranchID = t.BranchID
GROUP BY b.BranchID, b.BranchName
ORDER BY PaidOrders DESC;


-- Q9. Live kitchen queue: open lines that are not yet served, oldest first.
SELECT
  b.BranchName,
  t.TableNumber,
  o.OrderID,
  m.ItemName,
  oi.Quantity,
  oi.ItemStatus,
  oi.Notes,
  TIMESTAMPDIFF(MINUTE, o.OrderDate, '2026-12-12 20:15:00') AS MinutesWaiting
FROM OrderItem oi
JOIN RestaurantOrder o ON o.OrderID    = oi.OrderID
JOIN RestaurantTable t ON t.TableID    = o.TableID
JOIN Branch b          ON b.BranchID   = t.BranchID
JOIN MenuItem m        ON m.MenuItemID = oi.MenuItemID
WHERE o.OrderStatus IN ('Pending', 'Preparing') AND oi.ItemStatus <> 'Served'
ORDER BY o.OrderDate, b.BranchName;


-- =====================================================================
-- PART B - CONCURRENCY CONTROL WITH SELECT ... FOR UPDATE
-- Rule: lock the parent row first, re-check the rule, then write.
-- Lock order everywhere: RestaurantTable -> RestaurantOrder -> Payment
-- (one fixed order prevents deadlocks).
-- =====================================================================
DROP PROCEDURE IF EXISTS sp_open_order;
DROP PROCEDURE IF EXISTS sp_record_payment;

DELIMITER $$

-- B1. Open an order without a double booking (BR-01, BR-02, BR-14, BR-15).
--     Two waiters calling this for the same table run one after the other.
CREATE PROCEDURE sp_open_order(
  IN  p_table_id    INT,
  IN  p_waiter_id   INT,
  IN  p_customer_id INT,
  OUT p_order_id    INT)
BEGIN
  DECLARE v_table INT;
  DECLARE v_open  INT;

  -- Any error, including our own SIGNALs: undo everything, release locks,
  -- and pass the error to the caller (the application shows it).
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  -- 1. Exclusive lock on this table's row. A second waiter waits here
  --    until this transaction commits or rolls back.
  SELECT TableID INTO v_table
  FROM RestaurantTable
  WHERE TableID = p_table_id
  FOR UPDATE;

  IF v_table IS NULL THEN
    SIGNAL SQLSTATE '23000' SET MYSQL_ERRNO = 1452, MESSAGE_TEXT = 'Table does not exist';
  END IF;

  -- 2. Re-check BR-01 while holding the lock: this read happens after the
  --    other waiter's commit, so it sees the order that waiter just created.
  SELECT COUNT(*) INTO v_open
  FROM RestaurantOrder
  WHERE TableID = p_table_id
    AND OrderStatus IN ('Pending', 'Preparing', 'Served');

  IF v_open > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-01: this table already has an open order';
  END IF;

  -- 3. Write. trg_order_before_insert also checks BR-02, BR-14 and BR-15.
  INSERT INTO RestaurantOrder (TableID, StaffID, CustomerID)
  VALUES (p_table_id, p_waiter_id, p_customer_id);
  SET p_order_id = LAST_INSERT_ID();

  COMMIT;
END$$

-- B2. Record a (split) payment without overpaying (BR-11, BR-12, BR-13, BR-14)
--     and close the order automatically when it is fully paid.
CREATE PROCEDURE sp_record_payment(
  IN  p_order_id   INT,
  IN  p_cashier_id INT,
  IN  p_amount     DECIMAL(10,2),
  IN  p_method     VARCHAR(20),
  OUT p_remaining  DECIMAL(10,2))
BEGIN
  DECLARE v_status   VARCHAR(20);
  DECLARE v_branch   INT;
  DECLARE v_total    DECIMAL(10,2);
  DECLARE v_paid     DECIMAL(10,2);
  DECLARE v_ok       INT;

  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    ROLLBACK;
    RESIGNAL;
  END;

  START TRANSACTION;

  -- 1. Lock the order row: a second cashier on the same order waits here.
  SELECT o.OrderStatus, t.BranchID INTO v_status, v_branch
  FROM RestaurantOrder o
  JOIN RestaurantTable t ON t.TableID = o.TableID
  WHERE o.OrderID = p_order_id
  FOR UPDATE OF o;

  IF v_status IS NULL THEN
    SIGNAL SQLSTATE '23000' SET MYSQL_ERRNO = 1452, MESSAGE_TEXT = 'Order does not exist';
  END IF;
  IF v_status IN ('Closed', 'Cancelled') THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-11: this order cannot receive payments';
  END IF;

  -- 2. Only an active cashier of the same branch (BR-14).
  SELECT COUNT(*) INTO v_ok FROM Staff
  WHERE StaffID = p_cashier_id AND Role = 'Cashier' AND IsActive = TRUE AND BranchID = v_branch;
  IF v_ok = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-14: only an active cashier of this branch can take the payment';
  END IF;

  -- 3. Balance, read while the lock is held (BR-10, BR-12).
  SELECT COALESCE(SUM(Quantity * UnitPrice), 0) INTO v_total
  FROM OrderItem WHERE OrderID = p_order_id;
  SELECT COALESCE(SUM(Amount), 0) INTO v_paid
  FROM Payment WHERE OrderID = p_order_id AND PaymentStatus IN ('Pending', 'Completed');

  IF p_amount <= 0 OR p_amount > v_total - v_paid THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'BR-11: the payment exceeds the remaining balance';
  END IF;

  -- 4. Write the payment.
  INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus)
  VALUES (p_order_id, p_cashier_id, p_amount, p_method, 'Completed');
  SET p_remaining = v_total - v_paid - p_amount;

  -- 5. BR-13: fully paid and served -> close; the trigger issues the
  --    gapless receipt number, and the change is logged.
  IF p_remaining = 0 AND v_status = 'Served' THEN
    UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = p_order_id;
    INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID)
    VALUES (p_order_id, 'Served', 'Closed', p_cashier_id);
  END IF;

  COMMIT;
END$$

DELIMITER ;


-- =====================================================================
-- PART C - LIVE RACE-CONDITION DEMO (two MySQL Workbench tabs)
-- Reset the data first by re-running 01 and 02. Do not run this part
-- as a whole: run the numbered steps one at a time, in the tab shown.
-- Data used: Kadıköy table 1 (TableID 1) is free; waiter StaffID 3 and
-- StaffID 4 both work in Kadıköy; order 750 is served and unpaid (1470 TL);
-- cashiers StaffID 9 and 10 work in Kadıköy.
-- =====================================================================

-- ---- Demo 1: two waiters open an order on the same table (BR-01) ----
-- [Tab A] 1. START TRANSACTION;
-- [Tab A] 2. SELECT TableID FROM RestaurantTable WHERE TableID = 1 FOR UPDATE;
--            -> Tab A now holds the lock on table 1.
-- [Tab B] 3. CALL sp_open_order(1, 4, NULL, @b_order);
--            -> Tab B keeps "Running..."; it is waiting for Tab A's lock.
-- [Tab A] 4. INSERT INTO RestaurantOrder (TableID, StaffID) VALUES (1, 3);
-- [Tab A] 5. COMMIT;
--            -> the lock is released; Tab B continues immediately and fails:
--               Error 1644: BR-01: this table already has an open order
-- [Tab A] 6. SELECT * FROM v_table_availability WHERE TableID = 1;   -- Occupied, one order
--
-- Without FOR UPDATE both sessions would read "no open order" at the same
-- time and both INSERTs would succeed: two open orders on one table.

-- ---- Demo 2: two cashiers take a split payment at the same time (BR-11) ----
-- [Tab A] 1. START TRANSACTION;
-- [Tab A] 2. SELECT OrderID FROM RestaurantOrder WHERE OrderID = 750 FOR UPDATE;
-- [Tab B] 3. CALL sp_record_payment(750, 10, 600.00, 'Cash', @rest_b);   -- waits
-- [Tab A] 4. INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus)
--            VALUES (750, 9, 1000.00, 'Card', 'Completed');
-- [Tab A] 5. COMMIT;
--            -> Tab B continues, sees 1000 already paid, 470 left, and fails:
--               Error 1644: BR-11: the payment exceeds the remaining balance
-- [Tab B] 6. CALL sp_record_payment(750, 10, 470.00, 'Cash', @rest_b);
--            SELECT @rest_b;   -- 0.00: the order closes and gets a receipt number
--            SELECT OrderStatus, ReceiptNo FROM RestaurantOrder WHERE OrderID = 750;

-- ---- Normal (single-user) calls ----
-- CALL sp_open_order(7, 3, NULL, @new_order);  SELECT @new_order;
-- CALL sp_record_payment(756, 17, 500.00, 'Card', @left);  SELECT @left;

-- End of 03_business_queries.sql
