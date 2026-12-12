-- =====================================================================
-- DineFlow: Multi-Branch Restaurant Operations Platform
-- 02_data_seed.sql  -  Seed data (run after 01_schema_ddl.sql)
-- Squad 04 - Database Systems I - Lab 3
--
-- 90 days of trading (2026-09-14 .. 2026-12-12) for 4 branches.
-- Every order is written in real life-cycle order (open -> lines ->
-- kitchen -> served -> paid -> closed), so all rows pass the triggers
-- of 01_schema_ddl.sql: the seed itself proves the rules hold.
-- Built-in events used by the analytics queries:
--   2026-10-31  Ankara Kızılay branch closes (Branch.IsActive = FALSE)
--   2026-11-16  10% price rise on Main Courses and Grills (BR-09 snapshot)
--   2026-11-20  one Kadıköy waiter leaves (Staff.IsActive = FALSE)
--   2026-12-05  Kuzu Şiş taken off the menu (MenuItem.IsAvailable = FALSE)
--   Kazandibi is on the menu but has never been ordered (LEFT JOIN demo)
--   2026-12-12  several orders are still open (kitchen screen demo)
-- Demo login for every staff account: password  dineflow123
-- =====================================================================
USE dineflow;
SET autocommit = 0;

-- ---------------------------------------------------------------- branches
INSERT INTO Branch (BranchID, BranchName, Address, Phone, IsActive) VALUES
  (1, 'DineFlow Kadıköy', 'Caferağa Mah. Moda Cad. No:42, Kadıköy, İstanbul', '+902163450101', TRUE),
  (2, 'DineFlow Beşiktaş', 'Sinanpaşa Mah. Ortabahçe Cad. No:17, Beşiktaş, İstanbul', '+902122270202', TRUE),
  (3, 'DineFlow Şişli', 'Halaskargazi Cad. No:210, Şişli, İstanbul', '+902122310303', TRUE),
  (4, 'DineFlow Ankara Kızılay', 'Ziya Gökalp Cad. No:8, Çankaya, Ankara', '+903124180404', TRUE);

-- ---------------------------------------------------------------- staff
INSERT INTO Staff (StaffID, BranchID, FirstName, LastName, Role, Phone, IsActive) VALUES
  (1, 1, 'Murat', 'Kurt', 'Manager', '+905061518844', TRUE),
  (2, 1, 'Hakan', 'Kılıç', 'Waiter', '+905535761698', TRUE),
  (3, 1, 'Ayşe', 'Şahin', 'Waiter', '+905056846978', TRUE),
  (4, 1, 'Seda', 'Yılmaz', 'Waiter', '+905350819672', TRUE),
  (5, 1, 'Esra', 'Öztürk', 'Waiter', '+905337784864', TRUE),
  (6, 1, 'Emre', 'Güneş', 'Kitchen Staff', '+905556344002', TRUE),
  (7, 1, 'Özge', 'Çetin', 'Kitchen Staff', NULL, TRUE),
  (8, 1, 'Merve', 'Erdem', 'Kitchen Staff', '+905424778768', TRUE),
  (9, 1, 'Gizem', 'Kaya', 'Cashier', '+905537178472', TRUE),
  (10, 1, 'Elif', 'Erdem', 'Cashier', NULL, TRUE),
  (11, 2, 'Barış', 'Erdem', 'Manager', '+905426270107', TRUE),
  (12, 2, 'Zeynep', 'Demir', 'Waiter', '+905423190845', TRUE),
  (13, 2, 'Büşra', 'Koç', 'Waiter', '+905052837929', TRUE),
  (14, 2, 'Deniz', 'Güneş', 'Waiter', '+905552294866', TRUE),
  (15, 2, 'Cem', 'Güneş', 'Kitchen Staff', '+905550161055', TRUE),
  (16, 2, 'İrem', 'Yılmaz', 'Kitchen Staff', '+905055475177', TRUE),
  (17, 2, 'Ahmet', 'Yıldız', 'Cashier', '+905063695793', TRUE),
  (18, 2, 'Serkan', 'Demir', 'Cashier', '+905323208073', TRUE),
  (19, 3, 'Mehmet', 'Yılmaz', 'Manager', '+905063822264', TRUE),
  (20, 3, 'Selin', 'Aksoy', 'Waiter', NULL, TRUE),
  (21, 3, 'Burak', 'Yıldız', 'Waiter', '+905447764725', TRUE),
  (22, 3, 'Tolga', 'Polat', 'Waiter', '+905064133017', TRUE),
  (23, 3, 'Pınar', 'Aksoy', 'Kitchen Staff', '+905350525898', TRUE),
  (24, 3, 'Ebru', 'Çetin', 'Kitchen Staff', '+905069394948', TRUE),
  (25, 3, 'Ceren', 'Arslan', 'Cashier', '+905552105218', TRUE),
  (26, 4, 'Can', 'Kılıç', 'Manager', '+905445244106', TRUE),
  (27, 4, 'Mustafa', 'Arslan', 'Waiter', '+905320130411', TRUE),
  (28, 4, 'Tuğba', 'Kılıç', 'Waiter', NULL, TRUE),
  (29, 4, 'Damla', 'Koç', 'Kitchen Staff', '+905326593976', TRUE),
  (30, 4, 'Onur', 'Şahin', 'Cashier', '+905064645060', TRUE);

-- ---------------------------------------------------------------- staff accounts
-- Kitchen staff use the kitchen display without a personal login (1:0..1).
-- PasswordHash = bcrypt("dineflow123"); plain-text passwords are never stored.
INSERT INTO StaffAccount (AccountID, StaffID, Username, PasswordHash, LastLoginAt) VALUES
  (1, 1, 'manager.b1', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-11 15:12:00'),
  (2, 2, 'hkilic', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', NULL),
  (3, 3, 'asahin', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-03 12:14:00'),
  (4, 4, 'syilmaz', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-11 16:13:00'),
  (5, 5, 'eozturk', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-06 11:34:00'),
  (6, 9, 'gkaya', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-07 20:27:00'),
  (7, 10, 'eerdem', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-08 22:23:00'),
  (8, 11, 'manager.b2', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-12 12:19:00'),
  (9, 12, 'zdemir', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-11 20:28:00'),
  (10, 13, 'bkoc', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-09 18:30:00'),
  (11, 14, 'dgunes', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-02 23:57:00'),
  (12, 17, 'ayildiz', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-04 20:12:00'),
  (13, 18, 'sdemir', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-02 21:05:00'),
  (14, 19, 'manager.b3', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-06 20:43:00'),
  (15, 20, 'saksoy', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-10 20:10:00'),
  (16, 21, 'byildiz', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-02 11:13:00'),
  (17, 22, 'tpolat', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-11 15:12:00'),
  (18, 25, 'carslan', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-07 09:35:00'),
  (19, 26, 'manager.b4', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-03 19:57:00'),
  (20, 27, 'marslan', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-11 21:17:00'),
  (21, 28, 'tkilic', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-05 20:23:00'),
  (22, 30, 'osahin', '$2b$10$UHTEK4yfoPVgjwk6YiOjDueYEkjwYr3WMYI2wPB11z8C7fj054vTm', '2026-12-07 09:30:00');

-- ---------------------------------------------------------------- tables
INSERT INTO RestaurantTable (TableID, BranchID, TableNumber, Capacity) VALUES
  (1, 1, 1, 2),
  (2, 1, 2, 2),
  (3, 1, 3, 4),
  (4, 1, 4, 4),
  (5, 1, 5, 4),
  (6, 1, 6, 6),
  (7, 1, 7, 4),
  (8, 1, 8, 2),
  (9, 1, 9, 8),
  (10, 1, 10, 4),
  (11, 2, 1, 2),
  (12, 2, 2, 2),
  (13, 2, 3, 4),
  (14, 2, 4, 4),
  (15, 2, 5, 4),
  (16, 2, 6, 6),
  (17, 2, 7, 4),
  (18, 2, 8, 2),
  (19, 2, 9, 8),
  (20, 3, 1, 2),
  (21, 3, 2, 2),
  (22, 3, 3, 4),
  (23, 3, 4, 4),
  (24, 3, 5, 4),
  (25, 3, 6, 6),
  (26, 3, 7, 4),
  (27, 3, 8, 2),
  (28, 4, 1, 2),
  (29, 4, 2, 2),
  (30, 4, 3, 4),
  (31, 4, 4, 4),
  (32, 4, 5, 4),
  (33, 4, 6, 6);

-- ---------------------------------------------------------------- customers
INSERT INTO Customer (CustomerID, FirstName, LastName, Phone) VALUES
  (1, 'Kerem', 'Koç', '+905334659085'),
  (2, 'Oğuz', 'Aydın', '+905332911028'),
  (3, 'Büşra', 'Tekin', '+905445291280'),
  (4, 'Merve', 'Güneş', NULL),
  (5, 'Esra', 'Koç', '+905530037038'),
  (6, 'Seda', 'Çelik', NULL),
  (7, 'Serkan', 'Özdemir', '+905533845355'),
  (8, 'Ahmet', 'Polat', '+905067943262'),
  (9, 'Zeynep', 'Yılmaz', NULL),
  (10, 'Burak', 'Güneş', '+905322145842'),
  (11, 'Tolga', 'Tekin', '+905449066882'),
  (12, 'Pınar', 'Güneş', '+905356584409'),
  (13, 'Murat', 'Aydın', '+905444845263'),
  (14, 'Selin', 'Yılmaz', NULL),
  (15, 'Gizem', 'Erdem', NULL),
  (16, 'Ceren', 'Kurt', NULL),
  (17, 'Mustafa', 'Tekin', '+905060258220'),
  (18, 'Oğuz', 'Şahin', '+905325154382'),
  (19, 'Damla', 'Çetin', '+905351571164'),
  (20, 'Hakan', 'Çetin', '+905335771883'),
  (21, 'Elif', 'Kurt', '+905059511174'),
  (22, 'Özge', 'Arslan', '+905422568855'),
  (23, 'Kerem', 'Erdem', '+905353735569'),
  (24, 'Deniz', 'Özdemir', '+905059264515'),
  (25, 'Ebru', 'Arslan', NULL),
  (26, 'Mehmet', 'Polat', '+905064352814'),
  (27, 'Can', 'Doğan', '+905556085651'),
  (28, 'Tuğba', 'Erdem', NULL),
  (29, 'Emre', 'Tekin', '+905555506204'),
  (30, 'Ayşe', 'Tekin', '+905355996775'),
  (31, 'Cem', 'Yılmaz', '+905421450378'),
  (32, 'Elif', 'Tekin', '+905427555597'),
  (33, 'Merve', 'Arslan', '+905534072075'),
  (34, 'Esra', 'Arslan', NULL),
  (35, 'Onur', 'Polat', '+905448643906'),
  (36, 'Mustafa', 'Demir', '+905068479188'),
  (37, 'Ahmet', 'Koç', '+905338248861'),
  (38, 'Emre', 'Çetin', NULL),
  (39, 'Burak', 'Yılmaz', '+905426882834'),
  (40, 'Hakan', 'Erdem', '+905535689832'),
  (41, 'Murat', 'Çetin', '+905352290044'),
  (42, 'Cem', 'Yıldız', '+905065272202'),
  (43, 'Gizem', 'Çelik', '+905058043858'),
  (44, 'Can', 'Demir', '+905552528070'),
  (45, 'Pınar', 'Kaya', '+905445028316');

-- ---------------------------------------------------------------- menu
INSERT INTO Category (CategoryID, CategoryName, Description) VALUES
  (1, 'Soups', 'Daily soups served with bread'),
  (2, 'Starters', 'Cold and hot meze'),
  (3, 'Main Courses', 'Home-style Turkish dishes'),
  (4, 'Grills', 'Charcoal-grilled kebabs and meat'),
  (5, 'Desserts', 'Traditional Turkish desserts'),
  (6, 'Drinks', 'Hot and cold beverages');
INSERT INTO MenuItem (MenuItemID, CategoryID, ItemName, Description, Price, IsAvailable) VALUES
  (1, 1, 'Mercimek Çorbası', 'Red lentil soup', 140.00, TRUE),
  (2, 1, 'Ezogelin Çorbası', 'Lentil and bulgur soup', 140.00, TRUE),
  (3, 1, 'İşkembe Çorbası', 'Tripe soup with garlic vinegar', 180.00, TRUE),
  (4, 1, 'Yayla Çorbası', 'Yoghurt and mint soup', 150.00, TRUE),
  (5, 2, 'Humus', 'Chickpea purée with tahini', 160.00, TRUE),
  (6, 2, 'Haydari', 'Strained yoghurt with herbs', 140.00, TRUE),
  (7, 2, 'Sigara Böreği', 'Crispy cheese rolls (4 pcs)', 170.00, TRUE),
  (8, 2, 'Patlıcan Ezmesi', 'Smoked aubergine salad', 160.00, TRUE),
  (9, 2, 'Çoban Salatası', 'Tomato, cucumber and onion salad', 130.00, TRUE),
  (10, 3, 'Hünkar Beğendi', 'Lamb stew on smoked aubergine purée', 520.00, TRUE),
  (11, 3, 'Karnıyarık', 'Stuffed aubergine with minced meat', 380.00, TRUE),
  (12, 3, 'Mantı', 'Kayseri dumplings with yoghurt', 360.00, TRUE),
  (13, 3, 'İskender Kebap', 'Döner on pide with tomato sauce and butter', 540.00, TRUE),
  (14, 3, 'Etli Kuru Fasulye', 'White beans with beef, served with rice', 320.00, TRUE),
  (15, 3, 'Tavuk Sote', 'Chicken sauté with peppers', 340.00, TRUE),
  (16, 4, 'Adana Kebap', 'Spicy minced lamb kebab', 480.00, TRUE),
  (17, 4, 'Urfa Kebap', 'Mild minced lamb kebab', 480.00, TRUE),
  (18, 4, 'Kuzu Şiş', 'Lamb skewer', 560.00, TRUE),
  (19, 4, 'Tavuk Şiş', 'Chicken skewer', 390.00, TRUE),
  (20, 4, 'Izgara Köfte', 'Grilled meatballs', 420.00, TRUE),
  (21, 4, 'Karışık Izgara', 'Mixed grill platter for one', 720.00, TRUE),
  (22, 5, 'Baklava', 'Pistachio baklava (4 pcs)', 260.00, TRUE),
  (23, 5, 'Künefe', 'Hot shredded pastry with cheese', 240.00, TRUE),
  (24, 5, 'Sütlaç', 'Oven-baked rice pudding', 150.00, TRUE),
  (25, 5, 'Kazandibi', 'Caramelised milk pudding', 160.00, TRUE),
  (26, 6, 'Çay', 'Turkish tea', 30.00, TRUE),
  (27, 6, 'Türk Kahvesi', 'Turkish coffee', 90.00, TRUE),
  (28, 6, 'Ayran', 'Salted yoghurt drink', 50.00, TRUE),
  (29, 6, 'Şalgam', 'Fermented turnip juice', 60.00, TRUE),
  (30, 6, 'Limonata', 'Homemade lemonade', 90.00, TRUE),
  (31, 6, 'Su', 'Still water 0.5 L', 25.00, TRUE),
  (32, 6, 'Kola', 'Cola 330 ml', 70.00, TRUE);
COMMIT;

-- ---------------------------------------------------------------- orders (chronological)
-- order 1 | DineFlow Beşiktaş table 1 | 2026-09-14 18:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (1, 11, 12, NULL, '2026-09-14 18:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (1, 17, 1, NULL), (1, 31, 1, NULL), (1, 32, 1, NULL), (1, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 1;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 1;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 1;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 1;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 1;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (1, 17, 417.00, 'Card', 'Completed', '2026-09-14 19:12:00'), (1, 17, 418.00, 'Card', 'Completed', '2026-09-14 19:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 1;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (1, 'Pending', 'Preparing', 12, '2026-09-14 18:14:00'), (1, 'Preparing', 'Served', 12, '2026-09-14 18:31:00'), (1, 'Served', 'Closed', 17, '2026-09-14 19:14:00');
COMMIT;

-- order 4 | DineFlow Ankara Kızılay table 3 | 2026-09-14 19:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (4, 30, 28, NULL, '2026-09-14 19:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (4, 21, 2, NULL), (4, 18, 1, NULL), (4, 9, 1, NULL), (4, 30, 2, NULL), (4, 32, 1, NULL), (4, 26, 2, NULL), (4, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 4;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 4;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 4;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 4;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 4;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (4, 30, 2700.00, 'Card', 'Completed', '2026-09-14 20:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 4;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (4, 'Pending', 'Preparing', 28, '2026-09-14 19:42:00'), (4, 'Preparing', 'Served', 28, '2026-09-14 20:11:00'), (4, 'Served', 'Closed', 30, '2026-09-14 20:40:00');
COMMIT;

-- order 2 | DineFlow Beşiktaş table 3 | 2026-09-14 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (2, 13, 14, NULL, '2026-09-14 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (2, 13, 1, NULL), (2, 10, 1, NULL), (2, 14, 1, NULL), (2, 1, 2, NULL), (2, 4, 1, NULL), (2, 26, 1, NULL), (2, 32, 3, NULL), (2, 30, 1, NULL), (2, 27, 2, NULL), (2, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 2;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 2;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 2;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 2;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 2;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (2, 18, 2370.00, 'Card', 'Completed', '2026-09-14 21:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 2;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (2, 'Pending', 'Preparing', 14, '2026-09-14 20:46:00'), (2, 'Preparing', 'Served', 14, '2026-09-14 21:09:00'), (2, 'Served', 'Closed', 18, '2026-09-14 21:54:00');
COMMIT;

-- order 3 | DineFlow Şişli table 3 | 2026-09-14 21:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (3, 22, 21, 34, '2026-09-14 21:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (3, 19, 1, NULL), (3, 20, 1, NULL), (3, 16, 1, NULL), (3, 14, 1, NULL), (3, 5, 1, NULL), (3, 6, 2, NULL), (3, 28, 2, NULL), (3, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 3;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 3;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 3;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 3;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 3;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (3, 25, 1100.00, 'Cash', 'Completed', '2026-09-14 22:31:00'), (3, 25, 1100.00, 'Card', 'Completed', '2026-09-14 22:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 3;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (3, 'Pending', 'Preparing', 21, '2026-09-14 21:29:00'), (3, 'Preparing', 'Served', 21, '2026-09-14 21:53:00'), (3, 'Served', 'Closed', 25, '2026-09-14 22:33:00');
COMMIT;

-- order 5 | DineFlow Kadıköy table 1 | 2026-09-15 12:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (5, 1, 2, 11, '2026-09-15 12:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (5, 16, 1, NULL), (5, 13, 1, NULL), (5, 2, 1, NULL), (5, 8, 1, NULL), (5, 32, 1, NULL), (5, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 5;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 5;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 5;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 5;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 5;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (5, 9, 720.00, 'Card', 'Completed', '2026-09-15 14:03:00'), (5, 9, 720.00, 'Cash', 'Completed', '2026-09-15 14:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 5;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (5, 'Pending', 'Preparing', 2, '2026-09-15 12:29:00'), (5, 'Preparing', 'Served', 2, '2026-09-15 12:57:00'), (5, 'Served', 'Closed', 9, '2026-09-15 14:05:00');
COMMIT;

-- order 6 | DineFlow Kadıköy table 2 | 2026-09-15 12:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (6, 2, 4, 44, '2026-09-15 12:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (6, 17, 1, NULL), (6, 13, 1, NULL), (6, 4, 1, NULL), (6, 6, 1, NULL), (6, 26, 3, NULL), (6, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 6;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 6;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 6;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 6;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 6;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (6, 10, 735.00, 'Card', 'Completed', '2026-09-15 13:37:00'), (6, 10, 735.00, 'Card', 'Completed', '2026-09-15 13:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 6;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (6, 'Pending', 'Preparing', 4, '2026-09-15 12:42:00'), (6, 'Preparing', 'Served', 4, '2026-09-15 13:04:00'), (6, 'Served', 'Closed', 10, '2026-09-15 13:39:00');
COMMIT;

-- order 7 | DineFlow Kadıköy table 8 | 2026-09-15 13:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (7, 8, 3, NULL, '2026-09-15 13:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (7, 14, 1, NULL), (7, 17, 1, NULL), (7, 1, 1, NULL), (7, 31, 2, NULL), (7, 32, 1, NULL), (7, 23, 1, NULL), (7, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 7;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 7;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 7;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 7;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 7;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (7, 10, 483.00, 'Card', 'Completed', '2026-09-15 14:31:00'), (7, 10, 483.00, 'Card', 'Completed', '2026-09-15 14:32:00'), (7, 10, 484.00, 'Cash', 'Completed', '2026-09-15 14:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 7;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (7, 'Pending', 'Preparing', 3, '2026-09-15 13:13:00'), (7, 'Preparing', 'Served', 3, '2026-09-15 13:43:00'), (7, 'Served', 'Closed', 10, '2026-09-15 14:34:00');
COMMIT;

-- order 9 | DineFlow Şişli table 1 | 2026-09-15 14:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (9, 20, 20, NULL, '2026-09-15 14:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (9, 20, 1, NULL), (9, 14, 1, NULL), (9, 6, 1, NULL), (9, 8, 1, NULL), (9, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 9;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 9;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 9;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 9;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 9;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (9, 25, 1100.00, 'Card', 'Completed', '2026-09-15 16:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 9;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (9, 'Pending', 'Preparing', 20, '2026-09-15 14:53:00'), (9, 'Preparing', 'Served', 20, '2026-09-15 15:21:00'), (9, 'Served', 'Closed', 25, '2026-09-15 16:13:00');
COMMIT;

-- order 8 | DineFlow Kadıköy table 6 | 2026-09-15 15:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (8, 6, 5, NULL, '2026-09-15 15:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (8, 12, 1, NULL), (8, 11, 1, NULL), (8, 14, 2, NULL), (8, 17, 2, NULL), (8, 8, 1, NULL), (8, 6, 2, NULL), (8, 9, 1, NULL), (8, 27, 2, NULL), (8, 31, 3, NULL), (8, 30, 2, NULL), (8, 26, 1, NULL), (8, 32, 1, NULL), (8, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 8;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 8;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 8;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 8;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 8;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (8, 9, 3505.00, 'Card', 'Completed', '2026-09-15 16:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 8;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (8, 'Pending', 'Preparing', 5, '2026-09-15 15:47:00'), (8, 'Preparing', 'Served', 5, '2026-09-15 16:13:00'), (8, 'Served', 'Closed', 9, '2026-09-15 16:57:00');
COMMIT;

-- order 10 | DineFlow Şişli table 3 | 2026-09-15 22:29 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (10, 22, 21, NULL, '2026-09-15 22:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (10, 20, 1, NULL), (10, 11, 1, NULL), (10, 10, 1, 'No tomatoes'), (10, 2, 1, NULL), (10, 9, 1, NULL), (10, 31, 1, NULL), (10, 28, 2, NULL), (10, 29, 1, NULL), (10, 22, 1, NULL), (10, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 10;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (10, 'Pending', 'Cancelled', 21, '2026-09-15 22:33:00');
COMMIT;

-- order 11 | DineFlow Kadıköy table 1 | 2026-09-16 16:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (11, 1, 4, NULL, '2026-09-16 16:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (11, 12, 1, NULL), (11, 20, 1, NULL), (11, 31, 1, NULL), (11, 28, 1, NULL), (11, 26, 1, NULL), (11, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 11;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 11;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 11;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 11;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 11;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (11, 9, 1125.00, 'Card', 'Completed', '2026-09-16 17:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 11;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (11, 'Pending', 'Preparing', 4, '2026-09-16 16:06:00'), (11, 'Preparing', 'Served', 4, '2026-09-16 16:28:00'), (11, 'Served', 'Closed', 9, '2026-09-16 17:20:00');
COMMIT;

-- order 15 | DineFlow Beşiktaş table 3 | 2026-09-16 16:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (15, 13, 13, NULL, '2026-09-16 16:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (15, 13, 1, NULL), (15, 19, 1, NULL), (15, 16, 1, NULL), (15, 12, 1, NULL), (15, 1, 2, NULL), (15, 2, 1, NULL), (15, 9, 2, NULL), (15, 27, 2, NULL), (15, 30, 1, NULL), (15, 26, 1, NULL), (15, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 15;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 15;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 15;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 15;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 15;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (15, 17, 1003.00, 'Card', 'Completed', '2026-09-16 17:00:00'), (15, 17, 1003.00, 'Card', 'Completed', '2026-09-16 17:01:00'), (15, 17, 1004.00, 'Card', 'Completed', '2026-09-16 17:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 15;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (15, 'Pending', 'Preparing', 13, '2026-09-16 16:15:00'), (15, 'Preparing', 'Served', 13, '2026-09-16 16:34:00'), (15, 'Served', 'Closed', 17, '2026-09-16 17:03:00');
COMMIT;

-- order 12 | DineFlow Kadıköy table 2 | 2026-09-16 16:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (12, 2, 4, NULL, '2026-09-16 16:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (12, 19, 1, NULL), (12, 5, 1, NULL), (12, 9, 1, NULL), (12, 32, 1, NULL), (12, 27, 1, NULL), (12, 31, 1, NULL), (12, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 12;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 12;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 12;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 12;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 12;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (12, 10, 1105.00, 'Card', 'Completed', '2026-09-16 17:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 12;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (12, 'Pending', 'Preparing', 4, '2026-09-16 16:30:00'), (12, 'Preparing', 'Served', 4, '2026-09-16 16:52:00'), (12, 'Served', 'Closed', 10, '2026-09-16 17:59:00');
COMMIT;

-- order 16 | DineFlow Beşiktaş table 3 | 2026-09-16 17:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (16, 13, 12, NULL, '2026-09-16 17:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (16, 20, 1, NULL), (16, 17, 2, NULL), (16, 1, 1, NULL), (16, 2, 1, NULL), (16, 4, 1, NULL), (16, 7, 1, NULL), (16, 9, 1, NULL), (16, 26, 1, NULL), (16, 28, 1, NULL), (16, 31, 1, NULL), (16, 32, 1, NULL), (16, 30, 1, NULL), (16, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 16;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 16;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 16;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 16;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 16;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (16, 17, 2635.00, 'Card', 'Completed', '2026-09-16 18:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 16;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (16, 'Pending', 'Preparing', 12, '2026-09-16 17:46:00'), (16, 'Preparing', 'Served', 12, '2026-09-16 18:03:00'), (16, 'Served', 'Closed', 17, '2026-09-16 18:48:00');
COMMIT;

-- order 17 | DineFlow Beşiktaş table 1 | 2026-09-16 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (17, 11, 14, NULL, '2026-09-16 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (17, 21, 1, NULL), (17, 1, 1, NULL), (17, 2, 1, NULL), (17, 8, 1, NULL), (17, 7, 1, NULL), (17, 26, 1, NULL), (17, 27, 1, NULL), (17, 30, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 17;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 17;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 17;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 17;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 17;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (17, 17, 815.00, 'Card', 'Completed', '2026-09-16 21:21:00'), (17, 17, 815.00, 'Card', 'Completed', '2026-09-16 21:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 17;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (17, 'Pending', 'Preparing', 14, '2026-09-16 19:53:00'), (17, 'Preparing', 'Served', 14, '2026-09-16 20:18:00'), (17, 'Served', 'Closed', 17, '2026-09-16 21:23:00');
COMMIT;

-- order 18 | DineFlow Şişli table 3 | 2026-09-16 19:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (18, 22, 20, NULL, '2026-09-16 19:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (18, 17, 1, NULL), (18, 16, 1, NULL), (18, 20, 1, NULL), (18, 3, 1, NULL), (18, 32, 2, NULL), (18, 27, 1, NULL), (18, 26, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 18;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 18;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 18;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 18;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 18;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (18, 25, 940.00, 'Cash', 'Completed', '2026-09-16 21:09:00'), (18, 25, 940.00, 'Card', 'Completed', '2026-09-16 21:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 18;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (18, 'Pending', 'Preparing', 20, '2026-09-16 19:58:00'), (18, 'Preparing', 'Served', 20, '2026-09-16 20:13:00'), (18, 'Served', 'Closed', 25, '2026-09-16 21:11:00');
COMMIT;

-- order 19 | DineFlow Şişli table 4 | 2026-09-16 20:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (19, 23, 20, NULL, '2026-09-16 20:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (19, 14, 1, NULL), (19, 20, 2, NULL), (19, 31, 3, NULL), (19, 32, 1, NULL), (19, 27, 2, NULL), (19, 30, 2, NULL), (19, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 19;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 19;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 19;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 19;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 19;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (19, 25, 1815.00, 'Card', 'Completed', '2026-09-16 21:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 19;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (19, 'Pending', 'Preparing', 20, '2026-09-16 20:23:00'), (19, 'Preparing', 'Served', 20, '2026-09-16 20:40:00'), (19, 'Served', 'Closed', 25, '2026-09-16 21:34:00');
COMMIT;

-- order 13 | DineFlow Kadıköy table 3 | 2026-09-16 20:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (13, 3, 5, NULL, '2026-09-16 20:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (13, 14, 3, NULL), (13, 19, 1, NULL), (13, 1, 3, NULL), (13, 2, 1, NULL), (13, 32, 1, NULL), (13, 31, 2, NULL), (13, 26, 1, NULL), (13, 27, 3, NULL), (13, 30, 1, NULL), (13, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 13;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 13;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 13;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 13;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 13;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (13, 10, 2940.00, 'Card', 'Completed', '2026-09-16 21:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 13;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (13, 'Pending', 'Preparing', 5, '2026-09-16 20:25:00'), (13, 'Preparing', 'Served', 5, '2026-09-16 20:52:00'), (13, 'Served', 'Closed', 10, '2026-09-16 21:51:00');
COMMIT;

-- order 14 | DineFlow Kadıköy table 1 | 2026-09-16 22:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (14, 1, 2, NULL, '2026-09-16 22:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (14, 11, 1, NULL), (14, 17, 1, NULL), (14, 7, 1, NULL), (14, 31, 3, NULL), (14, 28, 1, NULL), (14, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 14;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 14;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 14;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 14;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 14;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (14, 9, 1675.00, 'Card', 'Completed', '2026-09-17 00:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 14;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (14, 'Pending', 'Preparing', 2, '2026-09-16 22:59:00'), (14, 'Preparing', 'Served', 2, '2026-09-16 23:17:00'), (14, 'Served', 'Closed', 9, '2026-09-17 00:22:00');
COMMIT;

-- order 20 | DineFlow Kadıköy table 1 | 2026-09-17 12:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (20, 1, 5, NULL, '2026-09-17 12:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (20, 19, 1, NULL), (20, 20, 1, NULL), (20, 2, 1, NULL), (20, 1, 1, NULL), (20, 30, 1, NULL), (20, 28, 1, NULL), (20, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 20;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 20;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 20;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 20;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 20;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (20, 10, 1530.00, 'Card', 'Completed', '2026-09-17 13:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 20;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (20, 'Pending', 'Preparing', 5, '2026-09-17 12:05:00'), (20, 'Preparing', 'Served', 5, '2026-09-17 12:29:00'), (20, 'Served', 'Closed', 10, '2026-09-17 13:37:00');
COMMIT;

-- order 21 | DineFlow Kadıköy table 6 | 2026-09-17 13:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (21, 6, 5, NULL, '2026-09-17 13:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (21, 19, 1, NULL), (21, 14, 1, NULL), (21, 12, 1, NULL), (21, 21, 1, NULL), (21, 17, 1, NULL), (21, 3, 2, NULL), (21, 1, 3, NULL), (21, 27, 1, NULL), (21, 26, 5, NULL), (21, 32, 1, NULL), (21, 28, 2, NULL), (21, 31, 1, NULL), (21, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 21;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 21;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 21;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 21;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 21;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (21, 9, 1772.00, 'Other', 'Completed', '2026-09-17 14:22:00'), (21, 9, 1773.00, 'Card', 'Completed', '2026-09-17 14:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 21;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (21, 'Pending', 'Preparing', 5, '2026-09-17 13:31:00'), (21, 'Preparing', 'Served', 5, '2026-09-17 13:57:00'), (21, 'Served', 'Closed', 9, '2026-09-17 14:24:00');
COMMIT;

-- order 26 | DineFlow Şişli table 3 | 2026-09-17 13:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (26, 22, 22, NULL, '2026-09-17 13:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (26, 10, 1, NULL), (26, 16, 1, NULL), (26, 11, 1, NULL), (26, 5, 1, NULL), (26, 28, 1, NULL), (26, 27, 1, NULL), (26, 26, 2, NULL), (26, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 26;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 26;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 26;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 26;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 26;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (26, 25, 1980.00, 'Cash', 'Completed', '2026-09-17 15:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 26;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (26, 'Pending', 'Preparing', 22, '2026-09-17 13:47:00'), (26, 'Preparing', 'Served', 22, '2026-09-17 14:15:00'), (26, 'Served', 'Closed', 25, '2026-09-17 15:01:00');
COMMIT;

-- order 24 | DineFlow Beşiktaş table 1 | 2026-09-17 18:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (24, 11, 13, NULL, '2026-09-17 18:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (24, 13, 1, NULL), (24, 1, 1, NULL), (24, 7, 1, NULL), (24, 5, 1, NULL), (24, 29, 1, NULL), (24, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 24;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 24;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 24;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 24;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 24;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (24, 18, 1140.00, 'Card', 'Failed', '2026-09-17 20:19:00'), (24, 18, 1140.00, 'Cash', 'Completed', '2026-09-17 20:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 24;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (24, 'Pending', 'Preparing', 13, '2026-09-17 18:55:00'), (24, 'Preparing', 'Served', 13, '2026-09-17 19:11:00'), (24, 'Served', 'Closed', 18, '2026-09-17 20:21:00');
COMMIT;

-- order 22 | DineFlow Kadıköy table 6 | 2026-09-17 21:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (22, 6, 3, NULL, '2026-09-17 21:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (22, 12, 1, 'Extra spicy'), (22, 13, 2, NULL), (22, 10, 1, 'No onions'), (22, 5, 1, NULL), (22, 27, 2, NULL), (22, 31, 2, NULL), (22, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 22;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 22;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 22;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 22;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 22;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (22, 9, 2420.00, 'Cash', 'Completed', '2026-09-17 22:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 22;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (22, 'Pending', 'Preparing', 3, '2026-09-17 21:08:00'), (22, 'Preparing', 'Served', 3, '2026-09-17 21:32:00'), (22, 'Served', 'Closed', 9, '2026-09-17 22:34:00');
COMMIT;

-- order 25 | DineFlow Beşiktaş table 1 | 2026-09-17 22:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (25, 11, 12, NULL, '2026-09-17 22:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (25, 10, 1, NULL), (25, 20, 1, NULL), (25, 26, 2, NULL), (25, 32, 1, NULL), (25, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 25;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 25;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 25;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 25;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 25;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (25, 17, 795.00, 'Card', 'Completed', '2026-09-17 23:16:00'), (25, 17, 795.00, 'Card', 'Completed', '2026-09-17 23:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 25;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (25, 'Pending', 'Preparing', 12, '2026-09-17 22:20:00'), (25, 'Preparing', 'Served', 12, '2026-09-17 22:50:00'), (25, 'Served', 'Closed', 17, '2026-09-17 23:18:00');
COMMIT;

-- order 23 | DineFlow Kadıköy table 3 | 2026-09-17 22:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (23, 3, 3, NULL, '2026-09-17 22:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (23, 12, 2, NULL), (23, 18, 1, NULL), (23, 17, 1, NULL), (23, 1, 2, NULL), (23, 8, 1, NULL), (23, 5, 1, NULL), (23, 26, 3, NULL), (23, 28, 1, NULL), (23, 31, 2, NULL), (23, 29, 1, NULL), (23, 24, 1, NULL), (23, 23, 2, NULL), (23, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 23;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 23;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 23;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 23;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 23;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (23, 10, 3500.00, 'Cash', 'Completed', '2026-09-18 00:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 23;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (23, 'Pending', 'Preparing', 3, '2026-09-17 22:59:00'), (23, 'Preparing', 'Served', 3, '2026-09-17 23:21:00'), (23, 'Served', 'Closed', 10, '2026-09-18 00:13:00');
COMMIT;

-- order 32 | DineFlow Beşiktaş table 3 | 2026-09-18 11:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (32, 13, 14, NULL, '2026-09-18 11:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (32, 10, 1, NULL), (32, 11, 1, NULL), (32, 20, 1, NULL), (32, 15, 1, NULL), (32, 27, 2, NULL), (32, 26, 2, NULL), (32, 28, 1, NULL), (32, 30, 1, NULL), (32, 31, 2, NULL), (32, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 32;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 32;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 32;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 32;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 32;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (32, 17, 2240.00, 'Card', 'Completed', '2026-09-18 12:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 32;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (32, 'Pending', 'Preparing', 14, '2026-09-18 11:16:00'), (32, 'Preparing', 'Served', 14, '2026-09-18 11:39:00'), (32, 'Served', 'Closed', 17, '2026-09-18 12:28:00');
COMMIT;

-- order 27 | DineFlow Kadıköy table 1 | 2026-09-18 12:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (27, 1, 5, NULL, '2026-09-18 12:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (27, 20, 1, NULL), (27, 19, 1, 'Extra spicy'), (27, 1, 1, NULL), (27, 26, 2, NULL), (27, 29, 1, NULL), (27, 22, 1, NULL), (27, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 27;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 27;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 27;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 27;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 27;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (27, 10, 1480.00, 'Cash', 'Completed', '2026-09-18 13:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 27;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (27, 'Pending', 'Preparing', 5, '2026-09-18 12:32:00'), (27, 'Preparing', 'Served', 5, '2026-09-18 12:44:00'), (27, 'Served', 'Closed', 10, '2026-09-18 13:29:00');
COMMIT;

-- order 39 | DineFlow Ankara Kızılay table 3 | 2026-09-18 12:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (39, 30, 28, NULL, '2026-09-18 12:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (39, 10, 1, NULL), (39, 20, 1, NULL), (39, 15, 1, NULL), (39, 17, 1, NULL), (39, 1, 2, NULL), (39, 32, 2, NULL), (39, 30, 1, NULL), (39, 26, 2, NULL), (39, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 39;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 39;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 39;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 39;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 39;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (39, 30, 1190.00, 'Other', 'Completed', '2026-09-18 13:32:00'), (39, 30, 1190.00, 'Cash', 'Completed', '2026-09-18 13:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 39;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (39, 'Pending', 'Preparing', 28, '2026-09-18 12:32:00'), (39, 'Preparing', 'Served', 28, '2026-09-18 13:02:00'), (39, 'Served', 'Closed', 30, '2026-09-18 13:34:00');
COMMIT;

-- order 36 | DineFlow Şişli table 3 | 2026-09-18 12:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (36, 22, 20, 11, '2026-09-18 12:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (36, 16, 1, NULL), (36, 19, 1, NULL), (36, 20, 1, NULL), (36, 28, 2, NULL), (36, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 36;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 36;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 36;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 36;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 36;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (36, 25, 1415.00, 'Card', 'Completed', '2026-09-18 13:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 36;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (36, 'Pending', 'Preparing', 20, '2026-09-18 12:43:00'), (36, 'Preparing', 'Served', 20, '2026-09-18 13:06:00'), (36, 'Served', 'Closed', 25, '2026-09-18 13:35:00');
COMMIT;

-- order 35 | DineFlow Şişli table 1 | 2026-09-18 12:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (35, 20, 20, NULL, '2026-09-18 12:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (35, 20, 1, NULL), (35, 16, 1, NULL), (35, 31, 1, NULL), (35, 32, 2, NULL), (35, 28, 1, NULL), (35, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 35;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 35;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 35;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 35;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 35;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (35, 25, 1375.00, 'Card', 'Completed', '2026-09-18 14:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 35;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (35, 'Pending', 'Preparing', 20, '2026-09-18 12:54:00'), (35, 'Preparing', 'Served', 20, '2026-09-18 13:17:00'), (35, 'Served', 'Closed', 25, '2026-09-18 14:01:00');
COMMIT;

-- order 28 | DineFlow Kadıköy table 1 | 2026-09-18 14:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (28, 1, 2, NULL, '2026-09-18 14:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (28, 14, 1, 'Extra spicy'), (28, 7, 1, NULL), (28, 31, 2, NULL), (28, 32, 1, NULL), (28, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 28;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 28;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 28;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 28;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 28;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (28, 9, 760.00, 'Card', 'Completed', '2026-09-18 15:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 28;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (28, 'Pending', 'Preparing', 2, '2026-09-18 14:12:00'), (28, 'Preparing', 'Served', 2, '2026-09-18 14:34:00'), (28, 'Served', 'Closed', 9, '2026-09-18 15:24:00');
COMMIT;

-- order 33 | DineFlow Beşiktaş table 3 | 2026-09-18 16:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (33, 13, 14, NULL, '2026-09-18 16:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (33, 13, 1, NULL), (33, 15, 1, NULL), (33, 19, 1, NULL), (33, 21, 1, NULL), (33, 2, 1, NULL), (33, 4, 1, NULL), (33, 7, 1, NULL), (33, 9, 1, NULL), (33, 6, 1, NULL), (33, 26, 1, NULL), (33, 28, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 33;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 33;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 33;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 33;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 33;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (33, 17, 2900.00, 'Card', 'Completed', '2026-09-18 17:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 33;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (33, 'Pending', 'Preparing', 14, '2026-09-18 16:08:00'), (33, 'Preparing', 'Served', 14, '2026-09-18 16:34:00'), (33, 'Served', 'Closed', 17, '2026-09-18 17:13:00');
COMMIT;

-- order 29 | DineFlow Kadıköy table 1 | 2026-09-18 19:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (29, 1, 2, NULL, '2026-09-18 19:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (29, 20, 1, NULL), (29, 18, 1, NULL), (29, 2, 1, NULL), (29, 1, 1, NULL), (29, 27, 1, NULL), (29, 26, 1, NULL), (29, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 29;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 29;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 29;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 29;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 29;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (29, 9, 1405.00, 'Card', 'Completed', '2026-09-18 20:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 29;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (29, 'Pending', 'Preparing', 2, '2026-09-18 19:50:00'), (29, 'Preparing', 'Served', 2, '2026-09-18 20:12:00'), (29, 'Served', 'Closed', 9, '2026-09-18 20:53:00');
COMMIT;

-- order 37 | DineFlow Şişli table 1 | 2026-09-18 20:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (37, 20, 22, NULL, '2026-09-18 20:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (37, 13, 2, NULL), (37, 1, 1, NULL), (37, 8, 1, NULL), (37, 27, 1, NULL), (37, 31, 1, NULL), (37, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 37;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 37;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 37;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 37;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 37;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (37, 25, 1565.00, 'Other', 'Completed', '2026-09-18 22:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 37;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (37, 'Pending', 'Preparing', 22, '2026-09-18 20:39:00'), (37, 'Preparing', 'Served', 22, '2026-09-18 21:02:00'), (37, 'Served', 'Closed', 25, '2026-09-18 22:01:00');
COMMIT;

-- order 30 | DineFlow Kadıköy table 6 | 2026-09-18 20:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (30, 6, 4, NULL, '2026-09-18 20:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (30, 15, 2, NULL), (30, 13, 1, NULL), (30, 21, 1, NULL), (30, 19, 1, NULL), (30, 1, 3, NULL), (30, 3, 1, NULL), (30, 2, 1, NULL), (30, 5, 1, NULL), (30, 7, 1, NULL), (30, 28, 2, NULL), (30, 30, 1, NULL), (30, 26, 1, NULL), (30, 32, 1, NULL), (30, 31, 1, NULL), (30, 29, 1, NULL), (30, 23, 2, NULL), (30, 22, 1, NULL), (30, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 30;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 30;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 30;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 30;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 30;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (30, 10, 2332.00, 'Card', 'Completed', '2026-09-18 22:05:00'), (30, 10, 2333.00, 'Cash', 'Completed', '2026-09-18 22:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 30;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (30, 'Pending', 'Preparing', 4, '2026-09-18 20:55:00'), (30, 'Preparing', 'Served', 4, '2026-09-18 21:17:00'), (30, 'Served', 'Closed', 10, '2026-09-18 22:07:00');
COMMIT;

-- order 34 | DineFlow Beşiktaş table 6 | 2026-09-18 20:57 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (34, 16, 12, 12, '2026-09-18 20:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (34, 13, 2, NULL), (34, 21, 1, NULL), (34, 16, 2, NULL), (34, 3, 1, NULL), (34, 1, 2, NULL), (34, 2, 1, NULL), (34, 28, 2, NULL), (34, 30, 1, NULL), (34, 27, 2, NULL), (34, 32, 1, NULL), (34, 26, 1, NULL), (34, 29, 2, NULL), (34, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 34;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (34, 'Pending', 'Cancelled', 12, '2026-09-18 21:01:00');
COMMIT;

-- order 31 | DineFlow Kadıköy table 1 | 2026-09-18 21:58 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (31, 1, 3, NULL, '2026-09-18 21:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (31, 17, 1, NULL), (31, 14, 1, NULL), (31, 2, 2, NULL), (31, 8, 1, NULL), (31, 29, 1, NULL), (31, 26, 1, NULL), (31, 23, 1, NULL), (31, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 31;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (31, 'Pending', 'Cancelled', 3, '2026-09-18 22:02:00');
COMMIT;

-- order 38 | DineFlow Şişli table 6 | 2026-09-18 22:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (38, 25, 22, 23, '2026-09-18 22:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (38, 12, 2, NULL), (38, 16, 1, NULL), (38, 14, 1, NULL), (38, 15, 1, 'No onions'), (38, 18, 1, NULL), (38, 30, 4, NULL), (38, 26, 2, NULL), (38, 28, 2, NULL), (38, 32, 1, NULL), (38, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 38;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 38;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 38;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 38;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 38;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (38, 25, 3100.00, 'Cash', 'Completed', '2026-09-19 00:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 38;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (38, 'Pending', 'Preparing', 22, '2026-09-18 22:56:00'), (38, 'Preparing', 'Served', 22, '2026-09-18 23:21:00'), (38, 'Served', 'Closed', 25, '2026-09-19 00:29:00');
COMMIT;

-- order 47 | DineFlow Beşiktaş table 3 | 2026-09-19 12:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (47, 13, 14, NULL, '2026-09-19 12:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (47, 20, 1, NULL), (47, 17, 1, NULL), (47, 12, 1, NULL), (47, 7, 1, NULL), (47, 30, 1, NULL), (47, 26, 2, NULL), (47, 28, 1, NULL), (47, 22, 2, NULL), (47, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 47;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 47;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 47;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 47;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 47;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (47, 18, 2300.00, 'Cash', 'Completed', '2026-09-19 13:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 47;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (47, 'Pending', 'Preparing', 14, '2026-09-19 12:10:00'), (47, 'Preparing', 'Served', 14, '2026-09-19 12:24:00'), (47, 'Served', 'Closed', 18, '2026-09-19 13:20:00');
COMMIT;

-- order 46 | DineFlow Beşiktaş table 1 | 2026-09-19 12:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (46, 11, 13, NULL, '2026-09-19 12:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (46, 12, 1, NULL), (46, 16, 1, NULL), (46, 3, 1, NULL), (46, 8, 1, NULL), (46, 32, 1, NULL), (46, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 46;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 46;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 46;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 46;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 46;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (46, 17, 1280.00, 'Card', 'Completed', '2026-09-19 13:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 46;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (46, 'Pending', 'Preparing', 13, '2026-09-19 12:49:00'), (46, 'Preparing', 'Served', 13, '2026-09-19 13:12:00'), (46, 'Served', 'Closed', 17, '2026-09-19 13:58:00');
COMMIT;

-- order 40 | DineFlow Kadıköy table 1 | 2026-09-19 13:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (40, 1, 4, NULL, '2026-09-19 13:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (40, 14, 1, NULL), (40, 16, 1, NULL), (40, 3, 1, NULL), (40, 1, 1, NULL), (40, 6, 2, NULL), (40, 26, 1, NULL), (40, 27, 1, NULL), (40, 32, 1, NULL), (40, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 40;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 40;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 40;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 40;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 40;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (40, 10, 870.00, 'Card', 'Completed', '2026-09-19 15:12:00'), (40, 10, 870.00, 'Card', 'Completed', '2026-09-19 15:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 40;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (40, 'Pending', 'Preparing', 4, '2026-09-19 13:48:00'), (40, 'Preparing', 'Served', 4, '2026-09-19 14:15:00'), (40, 'Served', 'Closed', 10, '2026-09-19 15:14:00');
COMMIT;

-- order 42 | DineFlow Kadıköy table 3 | 2026-09-19 14:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (42, 3, 3, 25, '2026-09-19 14:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (42, 16, 1, NULL), (42, 20, 1, NULL), (42, 12, 1, NULL), (42, 19, 1, NULL), (42, 2, 1, NULL), (42, 4, 1, NULL), (42, 27, 1, NULL), (42, 26, 3, NULL), (42, 30, 1, NULL), (42, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 42;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 42;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 42;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 42;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 42;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (42, 9, 2235.00, 'Card', 'Completed', '2026-09-19 15:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 42;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (42, 'Pending', 'Preparing', 3, '2026-09-19 14:26:00'), (42, 'Preparing', 'Served', 3, '2026-09-19 14:53:00'), (42, 'Served', 'Closed', 9, '2026-09-19 15:43:00');
COMMIT;

-- order 41 | DineFlow Kadıköy table 2 | 2026-09-19 14:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (41, 2, 3, NULL, '2026-09-19 14:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (41, 15, 1, NULL), (41, 13, 1, NULL), (41, 7, 1, NULL), (41, 26, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 41;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 41;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 41;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 41;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 41;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (41, 10, 1140.00, 'Other', 'Completed', '2026-09-19 15:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 41;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (41, 'Pending', 'Preparing', 3, '2026-09-19 14:38:00'), (41, 'Preparing', 'Served', 3, '2026-09-19 15:00:00'), (41, 'Served', 'Closed', 10, '2026-09-19 15:45:00');
COMMIT;

-- order 43 | DineFlow Kadıköy table 1 | 2026-09-19 18:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (43, 1, 5, 36, '2026-09-19 18:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (43, 16, 1, NULL), (43, 11, 1, NULL), (43, 1, 1, NULL), (43, 4, 1, NULL), (43, 26, 2, NULL), (43, 31, 1, NULL), (43, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 43;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 43;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 43;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 43;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 43;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (43, 10, 1495.00, 'Cash', 'Completed', '2026-09-19 19:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 43;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (43, 'Pending', 'Preparing', 5, '2026-09-19 18:08:00'), (43, 'Preparing', 'Served', 5, '2026-09-19 18:25:00'), (43, 'Served', 'Closed', 10, '2026-09-19 19:03:00');
COMMIT;

-- order 50 | DineFlow Ankara Kızılay table 3 | 2026-09-19 18:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (50, 30, 27, NULL, '2026-09-19 18:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (50, 12, 1, 'Well done'), (50, 11, 1, NULL), (50, 13, 1, NULL), (50, 1, 2, NULL), (50, 9, 1, NULL), (50, 6, 1, NULL), (50, 32, 2, NULL), (50, 29, 1, NULL), (50, 26, 1, NULL), (50, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 50;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 50;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 50;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 50;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 50;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (50, 30, 2110.00, 'Cash', 'Completed', '2026-09-19 20:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 50;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (50, 'Pending', 'Preparing', 27, '2026-09-19 18:39:00'), (50, 'Preparing', 'Served', 27, '2026-09-19 19:08:00'), (50, 'Served', 'Closed', 30, '2026-09-19 20:18:00');
COMMIT;

-- order 44 | DineFlow Kadıköy table 3 | 2026-09-19 19:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (44, 3, 4, NULL, '2026-09-19 19:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (44, 19, 1, NULL), (44, 13, 1, NULL), (44, 7, 1, NULL), (44, 9, 1, NULL), (44, 26, 3, NULL), (44, 30, 2, NULL), (44, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 44;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 44;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 44;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 44;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 44;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (44, 10, 1525.00, 'Card', 'Completed', '2026-09-19 20:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 44;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (44, 'Pending', 'Preparing', 4, '2026-09-19 20:03:00'), (44, 'Preparing', 'Served', 4, '2026-09-19 20:26:00'), (44, 'Served', 'Closed', 10, '2026-09-19 20:56:00');
COMMIT;

-- order 52 | DineFlow Ankara Kızılay table 1 | 2026-09-19 20:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (52, 28, 28, 43, '2026-09-19 20:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (52, 19, 1, NULL), (52, 8, 1, NULL), (52, 6, 1, NULL), (52, 31, 1, NULL), (52, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 52;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 52;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 52;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 52;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 52;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (52, 30, 785.00, 'Card', 'Completed', '2026-09-19 21:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 52;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (52, 'Pending', 'Preparing', 28, '2026-09-19 20:05:00'), (52, 'Preparing', 'Served', 28, '2026-09-19 20:30:00'), (52, 'Served', 'Closed', 30, '2026-09-19 21:38:00');
COMMIT;

-- order 45 | DineFlow Kadıköy table 4 | 2026-09-19 20:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (45, 4, 3, 5, '2026-09-19 20:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (45, 18, 1, NULL), (45, 12, 1, NULL), (45, 7, 1, NULL), (45, 6, 1, NULL), (45, 32, 1, NULL), (45, 29, 1, NULL), (45, 26, 1, NULL), (45, 22, 2, NULL), (45, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 45;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 45;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 45;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 45;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 45;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (45, 9, 2060.00, 'Card', 'Completed', '2026-09-19 21:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 45;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (45, 'Pending', 'Preparing', 3, '2026-09-19 20:25:00'), (45, 'Preparing', 'Served', 3, '2026-09-19 20:50:00'), (45, 'Served', 'Closed', 9, '2026-09-19 21:43:00');
COMMIT;

-- order 51 | DineFlow Ankara Kızılay table 6 | 2026-09-19 20:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (51, 33, 27, NULL, '2026-09-19 20:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (51, 20, 1, NULL), (51, 13, 4, NULL), (51, 19, 1, NULL), (51, 1, 2, NULL), (51, 7, 1, NULL), (51, 8, 1, NULL), (51, 31, 4, NULL), (51, 26, 4, NULL), (51, 27, 1, NULL), (51, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 51;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 51;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 51;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 51;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 51;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (51, 30, 1995.00, 'Card', 'Completed', '2026-09-19 21:15:00'), (51, 30, 1995.00, 'Card', 'Completed', '2026-09-19 21:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 51;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (51, 'Pending', 'Preparing', 27, '2026-09-19 20:28:00'), (51, 'Preparing', 'Served', 27, '2026-09-19 20:52:00'), (51, 'Served', 'Closed', 30, '2026-09-19 21:17:00');
COMMIT;

-- order 48 | DineFlow Beşiktaş table 1 | 2026-09-19 20:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (48, 11, 14, NULL, '2026-09-19 20:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (48, 13, 1, NULL), (48, 26, 2, NULL), (48, 27, 2, NULL), (48, 22, 1, NULL), (48, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 48;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 48;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 48;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 48;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 48;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (48, 18, 1280.00, 'Card', 'Completed', '2026-09-19 21:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 48;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (48, 'Pending', 'Preparing', 14, '2026-09-19 20:41:00'), (48, 'Preparing', 'Served', 14, '2026-09-19 20:58:00'), (48, 'Served', 'Closed', 18, '2026-09-19 21:47:00');
COMMIT;

-- order 49 | DineFlow Şişli table 3 | 2026-09-19 22:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (49, 22, 22, 3, '2026-09-19 22:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (49, 18, 1, NULL), (49, 16, 1, NULL), (49, 3, 1, NULL), (49, 1, 1, NULL), (49, 9, 1, NULL), (49, 32, 1, NULL), (49, 28, 2, NULL), (49, 30, 1, NULL), (49, 23, 1, NULL), (49, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 49;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 49;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 49;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 49;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 49;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (49, 25, 2140.00, 'Card', 'Completed', '2026-09-19 23:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 49;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (49, 'Pending', 'Preparing', 22, '2026-09-19 22:31:00'), (49, 'Preparing', 'Served', 22, '2026-09-19 22:45:00'), (49, 'Served', 'Closed', 25, '2026-09-19 23:45:00');
COMMIT;

-- order 57 | DineFlow Beşiktaş table 1 | 2026-09-20 11:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (57, 11, 12, NULL, '2026-09-20 11:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (57, 10, 1, NULL), (57, 14, 1, NULL), (57, 4, 2, NULL), (57, 28, 3, NULL), (57, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 57;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 57;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 57;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 57;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 57;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (57, 18, 775.00, 'Cash', 'Completed', '2026-09-20 12:49:00'), (57, 18, 775.00, 'Other', 'Completed', '2026-09-20 12:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 57;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (57, 'Pending', 'Preparing', 12, '2026-09-20 12:00:00'), (57, 'Preparing', 'Served', 12, '2026-09-20 12:14:00'), (57, 'Served', 'Closed', 18, '2026-09-20 12:51:00');
COMMIT;

-- order 54 | DineFlow Kadıköy table 2 | 2026-09-20 12:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (54, 2, 4, 29, '2026-09-20 12:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (54, 19, 1, NULL), (54, 2, 1, NULL), (54, 9, 1, NULL), (54, 7, 1, NULL), (54, 32, 1, NULL), (54, 27, 1, NULL), (54, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 54;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 54;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 54;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 54;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 54;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (54, 9, 1050.00, 'Card', 'Completed', '2026-09-20 13:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 54;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (54, 'Pending', 'Preparing', 4, '2026-09-20 12:12:00'), (54, 'Preparing', 'Served', 4, '2026-09-20 12:33:00'), (54, 'Served', 'Closed', 9, '2026-09-20 13:07:00');
COMMIT;

-- order 53 | DineFlow Kadıköy table 1 | 2026-09-20 12:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (53, 1, 3, NULL, '2026-09-20 12:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (53, 20, 1, NULL), (53, 17, 1, NULL), (53, 2, 2, NULL), (53, 6, 1, NULL), (53, 7, 1, NULL), (53, 28, 1, NULL), (53, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 53;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 53;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 53;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 53;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 53;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (53, 10, 1630.00, 'Cash', 'Completed', '2026-09-20 13:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 53;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (53, 'Pending', 'Preparing', 3, '2026-09-20 12:13:00'), (53, 'Preparing', 'Served', 3, '2026-09-20 12:34:00'), (53, 'Served', 'Closed', 10, '2026-09-20 13:35:00');
COMMIT;

-- order 58 | DineFlow Beşiktaş table 3 | 2026-09-20 12:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (58, 13, 13, NULL, '2026-09-20 12:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (58, 15, 1, NULL), (58, 20, 1, NULL), (58, 21, 1, 'No onions'), (58, 18, 1, NULL), (58, 26, 2, NULL), (58, 27, 1, NULL), (58, 31, 1, NULL), (58, 32, 1, NULL), (58, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 58;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 58;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 58;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 58;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 58;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (58, 17, 841.00, 'Card', 'Completed', '2026-09-20 13:29:00'), (58, 17, 841.00, 'Card', 'Completed', '2026-09-20 13:30:00'), (58, 17, 843.00, 'Cash', 'Completed', '2026-09-20 13:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 58;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (58, 'Pending', 'Preparing', 13, '2026-09-20 12:33:00'), (58, 'Preparing', 'Served', 13, '2026-09-20 12:55:00'), (58, 'Served', 'Closed', 17, '2026-09-20 13:32:00');
COMMIT;

-- order 60 | DineFlow Şişli table 1 | 2026-09-20 13:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (60, 20, 22, NULL, '2026-09-20 13:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (60, 14, 1, NULL), (60, 19, 1, NULL), (60, 7, 1, NULL), (60, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 60;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 60;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 60;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 60;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 60;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (60, 25, 470.00, 'Card', 'Completed', '2026-09-20 14:20:00'), (60, 25, 470.00, 'Card', 'Completed', '2026-09-20 14:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 60;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (60, 'Pending', 'Preparing', 22, '2026-09-20 13:19:00'), (60, 'Preparing', 'Served', 22, '2026-09-20 13:38:00'), (60, 'Served', 'Closed', 25, '2026-09-20 14:22:00');
COMMIT;

-- order 55 | DineFlow Kadıköy table 6 | 2026-09-20 15:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (55, 6, 3, 39, '2026-09-20 15:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (55, 13, 1, NULL), (55, 10, 1, NULL), (55, 19, 1, NULL), (55, 15, 2, NULL), (55, 2, 1, NULL), (55, 1, 1, NULL), (55, 30, 3, NULL), (55, 28, 1, NULL), (55, 31, 1, NULL), (55, 26, 2, NULL), (55, 32, 1, NULL), (55, 27, 1, NULL), (55, 24, 1, NULL), (55, 22, 1, NULL), (55, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 55;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 55;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 55;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 55;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 55;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (55, 10, 3865.00, 'Card', 'Completed', '2026-09-20 16:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 55;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (55, 'Pending', 'Preparing', 3, '2026-09-20 15:39:00'), (55, 'Preparing', 'Served', 3, '2026-09-20 16:02:00'), (55, 'Served', 'Closed', 10, '2026-09-20 16:43:00');
COMMIT;

-- order 59 | DineFlow Beşiktaş table 1 | 2026-09-20 18:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (59, 11, 12, NULL, '2026-09-20 18:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (59, 17, 1, NULL), (59, 19, 1, NULL), (59, 9, 1, NULL), (59, 5, 1, NULL), (59, 31, 1, NULL), (59, 26, 1, NULL), (59, 27, 2, NULL), (59, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 59;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 59;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 59;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 59;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 59;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (59, 18, 772.00, 'Cash', 'Completed', '2026-09-20 19:15:00'), (59, 18, 773.00, 'Cash', 'Completed', '2026-09-20 19:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 59;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (59, 'Pending', 'Preparing', 12, '2026-09-20 18:12:00'), (59, 'Preparing', 'Served', 12, '2026-09-20 18:36:00'), (59, 'Served', 'Closed', 18, '2026-09-20 19:17:00');
COMMIT;

-- order 56 | DineFlow Kadıköy table 1 | 2026-09-20 20:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (56, 1, 4, NULL, '2026-09-20 20:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (56, 19, 1, NULL), (56, 11, 1, NULL), (56, 6, 1, NULL), (56, 26, 2, NULL), (56, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 56;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 56;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 56;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 56;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 56;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (56, 9, 340.00, 'Other', 'Completed', '2026-09-20 21:36:00'), (56, 9, 340.00, 'Other', 'Completed', '2026-09-20 21:37:00'), (56, 9, 340.00, 'Card', 'Completed', '2026-09-20 21:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 56;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (56, 'Pending', 'Preparing', 4, '2026-09-20 20:13:00'), (56, 'Preparing', 'Served', 4, '2026-09-20 20:35:00'), (56, 'Served', 'Closed', 9, '2026-09-20 21:39:00');
COMMIT;

-- order 61 | DineFlow Kadıköy table 1 | 2026-09-21 18:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (61, 1, 4, NULL, '2026-09-21 18:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (61, 19, 1, NULL), (61, 17, 1, NULL), (61, 5, 1, NULL), (61, 7, 1, NULL), (61, 27, 1, NULL), (61, 32, 1, NULL), (61, 31, 1, NULL), (61, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 61;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 61;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 61;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 61;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 61;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (61, 10, 1535.00, 'Card', 'Completed', '2026-09-21 20:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 61;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (61, 'Pending', 'Preparing', 4, '2026-09-21 18:57:00'), (61, 'Preparing', 'Served', 4, '2026-09-21 19:25:00'), (61, 'Served', 'Closed', 10, '2026-09-21 20:25:00');
COMMIT;

-- order 63 | DineFlow Beşiktaş table 3 | 2026-09-21 21:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (63, 13, 13, NULL, '2026-09-21 21:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (63, 17, 1, NULL), (63, 16, 1, NULL), (63, 11, 1, NULL), (63, 1, 1, NULL), (63, 3, 1, NULL), (63, 2, 1, NULL), (63, 9, 2, NULL), (63, 30, 2, NULL), (63, 29, 1, NULL), (63, 32, 1, NULL), (63, 26, 1, NULL), (63, 22, 1, NULL), (63, 23, 1, NULL), (63, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 63;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 63;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 63;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 63;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 63;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (63, 17, 1525.00, 'Card', 'Completed', '2026-09-21 22:08:00'), (63, 17, 1525.00, 'Cash', 'Completed', '2026-09-21 22:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 63;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (63, 'Pending', 'Preparing', 13, '2026-09-21 21:19:00'), (63, 'Preparing', 'Served', 13, '2026-09-21 21:42:00'), (63, 'Served', 'Closed', 17, '2026-09-21 22:10:00');
COMMIT;

-- order 62 | DineFlow Kadıköy table 1 | 2026-09-21 21:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (62, 1, 5, NULL, '2026-09-21 21:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (62, 21, 1, NULL), (62, 18, 1, NULL), (62, 27, 2, NULL), (62, 28, 1, NULL), (62, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 62;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 62;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 62;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 62;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 62;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (62, 9, 1580.00, 'Card', 'Completed', '2026-09-21 22:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 62;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (62, 'Pending', 'Preparing', 5, '2026-09-21 21:57:00'), (62, 'Preparing', 'Served', 5, '2026-09-21 22:22:00'), (62, 'Served', 'Closed', 9, '2026-09-21 22:50:00');
COMMIT;

-- order 64 | DineFlow Beşiktaş table 1 | 2026-09-21 22:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (64, 11, 13, NULL, '2026-09-21 22:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (64, 10, 1, 'No onions'), (64, 13, 1, NULL), (64, 1, 1, NULL), (64, 2, 1, NULL), (64, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 64;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 64;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 64;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 64;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 64;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (64, 18, 1400.00, 'Card', 'Completed', '2026-09-21 23:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 64;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (64, 'Pending', 'Preparing', 13, '2026-09-21 22:29:00'), (64, 'Preparing', 'Served', 13, '2026-09-21 22:52:00'), (64, 'Served', 'Closed', 18, '2026-09-21 23:19:00');
COMMIT;

-- order 65 | DineFlow Kadıköy table 1 | 2026-09-22 12:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (65, 1, 4, NULL, '2026-09-22 12:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (65, 13, 1, NULL), (65, 12, 1, NULL), (65, 26, 1, NULL), (65, 29, 1, NULL), (65, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 65;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 65;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 65;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 65;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 65;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (65, 10, 1230.00, 'Cash', 'Completed', '2026-09-22 13:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 65;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (65, 'Pending', 'Preparing', 4, '2026-09-22 12:14:00'), (65, 'Preparing', 'Served', 4, '2026-09-22 12:31:00'), (65, 'Served', 'Closed', 10, '2026-09-22 13:03:00');
COMMIT;

-- order 68 | DineFlow Beşiktaş table 1 | 2026-09-22 12:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (68, 11, 14, NULL, '2026-09-22 12:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (68, 20, 1, 'No onions'), (68, 9, 1, NULL), (68, 7, 1, NULL), (68, 29, 1, NULL), (68, 26, 1, NULL), (68, 31, 2, NULL), (68, 22, 1, NULL), (68, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 68;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 68;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 68;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 68;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 68;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (68, 18, 1270.00, 'Cash', 'Completed', '2026-09-22 13:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 68;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (68, 'Pending', 'Preparing', 14, '2026-09-22 12:51:00'), (68, 'Preparing', 'Served', 14, '2026-09-22 13:16:00'), (68, 'Served', 'Closed', 18, '2026-09-22 13:49:00');
COMMIT;

-- order 72 | DineFlow Ankara Kızılay table 6 | 2026-09-22 14:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (72, 33, 28, 17, '2026-09-22 14:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (72, 11, 1, NULL), (72, 13, 1, NULL), (72, 20, 1, NULL), (72, 18, 2, NULL), (72, 29, 2, NULL), (72, 30, 2, NULL), (72, 27, 1, NULL), (72, 32, 2, NULL), (72, 31, 1, NULL), (72, 28, 1, NULL), (72, 26, 1, NULL), (72, 23, 1, NULL), (72, 22, 1, NULL), (72, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 72;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 72;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 72;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 72;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 72;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (72, 30, 3745.00, 'Card', 'Completed', '2026-09-22 15:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 72;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (72, 'Pending', 'Preparing', 28, '2026-09-22 14:10:00'), (72, 'Preparing', 'Served', 28, '2026-09-22 14:31:00'), (72, 'Served', 'Closed', 30, '2026-09-22 15:04:00');
COMMIT;

-- order 70 | DineFlow Şişli table 1 | 2026-09-22 14:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (70, 20, 20, NULL, '2026-09-22 14:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (70, 15, 1, NULL), (70, 6, 1, NULL), (70, 30, 2, NULL), (70, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 70;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 70;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 70;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 70;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 70;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (70, 25, 306.00, 'Card', 'Completed', '2026-09-22 15:49:00'), (70, 25, 306.00, 'Card', 'Completed', '2026-09-22 15:50:00'), (70, 25, 308.00, 'Card', 'Completed', '2026-09-22 15:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 70;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (70, 'Pending', 'Preparing', 20, '2026-09-22 14:58:00'), (70, 'Preparing', 'Served', 20, '2026-09-22 15:23:00'), (70, 'Served', 'Closed', 25, '2026-09-22 15:52:00');
COMMIT;

-- order 66 | DineFlow Kadıköy table 1 | 2026-09-22 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (66, 1, 5, 18, '2026-09-22 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (66, 20, 1, NULL), (66, 14, 1, NULL), (66, 2, 1, NULL), (66, 3, 1, NULL), (66, 8, 1, NULL), (66, 7, 1, NULL), (66, 28, 1, NULL), (66, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 66;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 66;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 66;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 66;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 66;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (66, 9, 1500.00, 'Cash', 'Completed', '2026-09-22 20:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 66;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (66, 'Pending', 'Preparing', 5, '2026-09-22 18:59:00'), (66, 'Preparing', 'Served', 5, '2026-09-22 19:26:00'), (66, 'Served', 'Closed', 9, '2026-09-22 20:35:00');
COMMIT;

-- order 73 | DineFlow Ankara Kızılay table 1 | 2026-09-22 18:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (73, 28, 28, NULL, '2026-09-22 18:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (73, 20, 1, NULL), (73, 19, 1, NULL), (73, 3, 1, NULL), (73, 7, 1, NULL), (73, 28, 2, NULL), (73, 31, 1, NULL), (73, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 73;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 73;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 73;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 73;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 73;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (73, 30, 1375.00, 'Card', 'Completed', '2026-09-22 19:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 73;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (73, 'Pending', 'Preparing', 28, '2026-09-22 19:00:00'), (73, 'Preparing', 'Served', 28, '2026-09-22 19:16:00'), (73, 'Served', 'Closed', 30, '2026-09-22 20:00:00');
COMMIT;

-- order 71 | DineFlow Şişli table 1 | 2026-09-22 20:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (71, 20, 20, NULL, '2026-09-22 20:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (71, 12, 1, NULL), (71, 13, 1, 'Sauce on the side'), (71, 32, 1, NULL), (71, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 71;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 71;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 71;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 71;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 71;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (71, 25, 1000.00, 'Card', 'Completed', '2026-09-22 21:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 71;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (71, 'Pending', 'Preparing', 20, '2026-09-22 20:29:00'), (71, 'Preparing', 'Served', 20, '2026-09-22 20:47:00'), (71, 'Served', 'Closed', 25, '2026-09-22 21:15:00');
COMMIT;

-- order 67 | DineFlow Kadıköy table 2 | 2026-09-22 20:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (67, 2, 5, 14, '2026-09-22 20:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (67, 13, 1, NULL), (67, 2, 1, NULL), (67, 26, 1, NULL), (67, 28, 1, NULL), (67, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 67;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 67;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 67;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 67;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 67;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (67, 9, 1020.00, 'Card', 'Completed', '2026-09-22 21:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 67;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (67, 'Pending', 'Preparing', 5, '2026-09-22 20:40:00'), (67, 'Preparing', 'Served', 5, '2026-09-22 21:03:00'), (67, 'Served', 'Closed', 9, '2026-09-22 21:47:00');
COMMIT;

-- order 69 | DineFlow Beşiktaş table 1 | 2026-09-22 20:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (69, 11, 13, 10, '2026-09-22 20:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (69, 20, 1, NULL), (69, 8, 1, NULL), (69, 29, 2, NULL), (69, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 69;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 69;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 69;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 69;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 69;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (69, 18, 940.00, 'Cash', 'Completed', '2026-09-22 22:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 69;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (69, 'Pending', 'Preparing', 13, '2026-09-22 20:52:00'), (69, 'Preparing', 'Served', 13, '2026-09-22 21:09:00'), (69, 'Served', 'Closed', 18, '2026-09-22 22:04:00');
COMMIT;

-- order 74 | DineFlow Ankara Kızılay table 3 | 2026-09-22 21:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (74, 30, 28, 28, '2026-09-22 21:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (74, 11, 2, NULL), (74, 16, 1, NULL), (74, 19, 1, NULL), (74, 4, 1, NULL), (74, 1, 1, NULL), (74, 6, 1, NULL), (74, 5, 1, NULL), (74, 29, 1, NULL), (74, 26, 2, NULL), (74, 28, 1, NULL), (74, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 74;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 74;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 74;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 74;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 74;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (74, 30, 2460.00, 'Card', 'Completed', '2026-09-22 22:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 74;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (74, 'Pending', 'Preparing', 28, '2026-09-22 21:28:00'), (74, 'Preparing', 'Served', 28, '2026-09-22 21:43:00'), (74, 'Served', 'Closed', 30, '2026-09-22 22:39:00');
COMMIT;

-- order 75 | DineFlow Kadıköy table 3 | 2026-09-23 13:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (75, 3, 3, 15, '2026-09-23 13:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (75, 12, 2, NULL), (75, 13, 1, NULL), (75, 11, 1, NULL), (75, 5, 1, NULL), (75, 6, 1, NULL), (75, 28, 2, NULL), (75, 26, 4, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 75;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 75;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 75;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 75;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 75;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (75, 9, 2160.00, 'Card', 'Completed', '2026-09-23 14:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 75;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (75, 'Pending', 'Preparing', 3, '2026-09-23 13:39:00'), (75, 'Preparing', 'Served', 3, '2026-09-23 13:51:00'), (75, 'Served', 'Closed', 9, '2026-09-23 14:23:00');
COMMIT;

-- order 76 | DineFlow Kadıköy table 3 | 2026-09-23 15:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (76, 3, 3, NULL, '2026-09-23 15:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (76, 19, 1, NULL), (76, 16, 1, NULL), (76, 32, 1, NULL), (76, 27, 1, NULL), (76, 26, 1, NULL), (76, 28, 2, NULL), (76, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 76;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 76;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 76;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 76;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 76;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (76, 10, 592.00, 'Card', 'Completed', '2026-09-23 16:39:00'), (76, 10, 593.00, 'Card', 'Completed', '2026-09-23 16:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 76;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (76, 'Pending', 'Preparing', 3, '2026-09-23 16:01:00'), (76, 'Preparing', 'Served', 3, '2026-09-23 16:14:00'), (76, 'Served', 'Closed', 10, '2026-09-23 16:41:00');
COMMIT;

-- order 79 | DineFlow Beşiktaş table 1 | 2026-09-23 16:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (79, 11, 14, 31, '2026-09-23 16:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (79, 16, 1, 'Sauce on the side'), (79, 1, 2, NULL), (79, 32, 2, NULL), (79, 28, 1, NULL), (79, 29, 1, NULL), (79, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 79;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 79;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 79;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 79;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 79;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (79, 18, 423.00, 'Card', 'Completed', '2026-09-23 16:46:00'), (79, 18, 423.00, 'Cash', 'Completed', '2026-09-23 16:47:00'), (79, 18, 424.00, 'Card', 'Completed', '2026-09-23 16:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 79;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (79, 'Pending', 'Preparing', 14, '2026-09-23 16:04:00'), (79, 'Preparing', 'Served', 14, '2026-09-23 16:20:00'), (79, 'Served', 'Closed', 18, '2026-09-23 16:49:00');
COMMIT;

-- order 77 | DineFlow Kadıköy table 3 | 2026-09-23 18:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (77, 3, 3, NULL, '2026-09-23 18:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (77, 15, 1, NULL), (77, 13, 1, NULL), (77, 16, 1, NULL), (77, 20, 1, NULL), (77, 7, 1, NULL), (77, 9, 1, NULL), (77, 26, 2, NULL), (77, 28, 2, NULL), (77, 27, 1, NULL), (77, 31, 1, NULL), (77, 29, 1, NULL), (77, 32, 1, NULL), (77, 23, 2, NULL), (77, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 77;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 77;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 77;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 77;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 77;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (77, 10, 3485.00, 'Other', 'Completed', '2026-09-23 19:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 77;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (77, 'Pending', 'Preparing', 3, '2026-09-23 18:03:00'), (77, 'Preparing', 'Served', 3, '2026-09-23 18:27:00'), (77, 'Served', 'Closed', 10, '2026-09-23 19:18:00');
COMMIT;

-- order 80 | DineFlow Beşiktaş table 3 | 2026-09-23 19:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (80, 13, 12, NULL, '2026-09-23 19:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (80, 11, 1, NULL), (80, 17, 1, NULL), (80, 18, 1, NULL), (80, 4, 1, NULL), (80, 1, 1, NULL), (80, 2, 1, NULL), (80, 27, 2, NULL), (80, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 80;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 80;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 80;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 80;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 80;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (80, 18, 1027.00, 'Card', 'Completed', '2026-09-23 20:44:00'), (80, 18, 1028.00, 'Cash', 'Completed', '2026-09-23 20:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 80;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (80, 'Pending', 'Preparing', 12, '2026-09-23 19:44:00'), (80, 'Preparing', 'Served', 12, '2026-09-23 20:11:00'), (80, 'Served', 'Closed', 18, '2026-09-23 20:46:00');
COMMIT;

-- order 78 | DineFlow Kadıköy table 1 | 2026-09-23 20:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (78, 1, 4, 32, '2026-09-23 20:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (78, 17, 1, NULL), (78, 2, 1, NULL), (78, 7, 1, NULL), (78, 29, 1, NULL), (78, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 78;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 78;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 78;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 78;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 78;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (78, 9, 900.00, 'Other', 'Completed', '2026-09-23 21:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 78;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (78, 'Pending', 'Preparing', 4, '2026-09-23 20:21:00'), (78, 'Preparing', 'Served', 4, '2026-09-23 20:41:00'), (78, 'Served', 'Closed', 9, '2026-09-23 21:45:00');
COMMIT;

-- order 83 | DineFlow Beşiktaş table 1 | 2026-09-24 13:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (83, 11, 14, 10, '2026-09-24 13:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (83, 20, 1, NULL), (83, 2, 1, NULL), (83, 27, 1, NULL), (83, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 83;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 83;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 83;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 83;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 83;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (83, 17, 233.00, 'Card', 'Completed', '2026-09-24 14:22:00'), (83, 17, 233.00, 'Cash', 'Completed', '2026-09-24 14:23:00'), (83, 17, 234.00, 'Card', 'Completed', '2026-09-24 14:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 83;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (83, 'Pending', 'Preparing', 14, '2026-09-24 13:35:00'), (83, 'Preparing', 'Served', 14, '2026-09-24 13:58:00'), (83, 'Served', 'Closed', 17, '2026-09-24 14:25:00');
COMMIT;

-- order 84 | DineFlow Beşiktaş table 3 | 2026-09-24 18:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (84, 13, 13, 35, '2026-09-24 18:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (84, 17, 1, NULL), (84, 19, 1, NULL), (84, 16, 1, NULL), (84, 13, 1, NULL), (84, 5, 1, NULL), (84, 6, 1, NULL), (84, 26, 1, NULL), (84, 28, 2, NULL), (84, 29, 1, NULL), (84, 27, 1, NULL), (84, 24, 2, NULL), (84, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 84;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 84;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 84;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 84;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 84;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (84, 18, 3290.00, 'Card', 'Completed', '2026-09-24 19:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 84;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (84, 'Pending', 'Preparing', 13, '2026-09-24 18:06:00'), (84, 'Preparing', 'Served', 13, '2026-09-24 18:24:00'), (84, 'Served', 'Closed', 18, '2026-09-24 19:07:00');
COMMIT;

-- order 81 | DineFlow Kadıköy table 6 | 2026-09-24 18:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (81, 6, 3, NULL, '2026-09-24 18:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (81, 18, 1, NULL), (81, 17, 1, NULL), (81, 14, 1, NULL), (81, 16, 1, NULL), (81, 10, 1, NULL), (81, 4, 1, NULL), (81, 1, 1, NULL), (81, 9, 1, NULL), (81, 31, 1, NULL), (81, 27, 1, NULL), (81, 28, 2, NULL), (81, 30, 2, NULL), (81, 26, 1, NULL), (81, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 81;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 81;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 81;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 81;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 81;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (81, 10, 3275.00, 'Card', 'Completed', '2026-09-24 19:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 81;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (81, 'Pending', 'Preparing', 3, '2026-09-24 18:55:00'), (81, 'Preparing', 'Served', 3, '2026-09-24 19:13:00'), (81, 'Served', 'Closed', 10, '2026-09-24 19:50:00');
COMMIT;

-- order 82 | DineFlow Kadıköy table 1 | 2026-09-24 19:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (82, 1, 5, 45, '2026-09-24 19:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (82, 21, 1, NULL), (82, 1, 1, NULL), (82, 27, 1, NULL), (82, 31, 1, NULL), (82, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 82;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 82;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 82;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 82;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 82;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (82, 9, 1125.00, 'Cash', 'Completed', '2026-09-24 20:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 82;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (82, 'Pending', 'Preparing', 5, '2026-09-24 19:21:00'), (82, 'Preparing', 'Served', 5, '2026-09-24 19:38:00'), (82, 'Served', 'Closed', 9, '2026-09-24 20:43:00');
COMMIT;

-- order 85 | DineFlow Şişli table 1 | 2026-09-24 20:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (85, 20, 22, 28, '2026-09-24 20:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (85, 11, 1, NULL), (85, 1, 1, NULL), (85, 27, 1, NULL), (85, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 85;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 85;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 85;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 85;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 85;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (85, 25, 660.00, 'Card', 'Completed', '2026-09-24 22:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 85;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (85, 'Pending', 'Preparing', 22, '2026-09-24 20:42:00'), (85, 'Preparing', 'Served', 22, '2026-09-24 21:09:00'), (85, 'Served', 'Closed', 25, '2026-09-24 22:08:00');
COMMIT;

-- order 86 | DineFlow Şişli table 3 | 2026-09-24 21:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (86, 22, 20, NULL, '2026-09-24 21:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (86, 13, 1, NULL), (86, 14, 1, NULL), (86, 17, 1, NULL), (86, 1, 1, NULL), (86, 5, 1, NULL), (86, 9, 1, NULL), (86, 26, 2, NULL), (86, 31, 1, NULL), (86, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 86;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 86;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 86;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 86;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 86;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (86, 25, 2115.00, 'Card', 'Completed', '2026-09-24 22:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 86;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (86, 'Pending', 'Preparing', 20, '2026-09-24 21:29:00'), (86, 'Preparing', 'Served', 20, '2026-09-24 21:42:00'), (86, 'Served', 'Closed', 25, '2026-09-24 22:37:00');
COMMIT;

-- order 87 | DineFlow Kadıköy table 3 | 2026-09-25 15:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (87, 3, 5, NULL, '2026-09-25 15:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (87, 20, 2, NULL), (87, 11, 1, NULL), (87, 12, 1, 'Extra spicy'), (87, 4, 3, NULL), (87, 1, 1, NULL), (87, 27, 3, NULL), (87, 26, 1, NULL), (87, 28, 1, NULL), (87, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 87;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 87;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 87;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 87;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 87;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (87, 9, 2610.00, 'Card', 'Completed', '2026-09-25 16:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 87;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (87, 'Pending', 'Preparing', 5, '2026-09-25 15:30:00'), (87, 'Preparing', 'Served', 5, '2026-09-25 15:55:00'), (87, 'Served', 'Closed', 9, '2026-09-25 16:37:00');
COMMIT;

-- order 90 | DineFlow Şişli table 3 | 2026-09-25 17:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (90, 22, 22, NULL, '2026-09-25 17:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (90, 13, 1, NULL), (90, 21, 2, NULL), (90, 12, 1, NULL), (90, 3, 2, NULL), (90, 32, 2, NULL), (90, 28, 2, NULL), (90, 31, 1, NULL), (90, 26, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 90;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 90;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 90;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 90;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 90;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (90, 25, 3055.00, 'Card', 'Completed', '2026-09-25 18:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 90;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (90, 'Pending', 'Preparing', 22, '2026-09-25 17:34:00'), (90, 'Preparing', 'Served', 22, '2026-09-25 17:55:00'), (90, 'Served', 'Closed', 25, '2026-09-25 18:38:00');
COMMIT;

-- order 91 | DineFlow Şişli table 3 | 2026-09-25 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (91, 22, 20, NULL, '2026-09-25 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (91, 14, 1, NULL), (91, 18, 1, NULL), (91, 16, 1, NULL), (91, 12, 1, NULL), (91, 9, 1, NULL), (91, 7, 1, NULL), (91, 5, 1, NULL), (91, 26, 4, NULL), (91, 29, 1, NULL), (91, 30, 2, NULL), (91, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 91;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 91;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 91;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 91;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 91;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (91, 25, 2590.00, 'Card', 'Completed', '2026-09-25 21:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 91;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (91, 'Pending', 'Preparing', 20, '2026-09-25 20:21:00'), (91, 'Preparing', 'Served', 20, '2026-09-25 20:43:00'), (91, 'Served', 'Closed', 25, '2026-09-25 21:31:00');
COMMIT;

-- order 88 | DineFlow Kadıköy table 1 | 2026-09-25 20:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (88, 1, 4, 24, '2026-09-25 20:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (88, 13, 1, NULL), (88, 1, 1, NULL), (88, 8, 1, NULL), (88, 26, 1, NULL), (88, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 88;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 88;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 88;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 88;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 88;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (88, 10, 510.00, 'Card', 'Completed', '2026-09-25 22:06:00'), (88, 10, 510.00, 'Card', 'Completed', '2026-09-25 22:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 88;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (88, 'Pending', 'Preparing', 4, '2026-09-25 20:51:00'), (88, 'Preparing', 'Served', 4, '2026-09-25 21:12:00'), (88, 'Served', 'Closed', 10, '2026-09-25 22:08:00');
COMMIT;

-- order 92 | DineFlow Şişli table 4 | 2026-09-25 21:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (92, 23, 22, NULL, '2026-09-25 21:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (92, 15, 1, NULL), (92, 13, 1, NULL), (92, 17, 1, NULL), (92, 20, 1, NULL), (92, 4, 2, NULL), (92, 9, 2, NULL), (92, 5, 1, NULL), (92, 27, 1, NULL), (92, 28, 2, NULL), (92, 26, 1, NULL), (92, 30, 1, NULL), (92, 24, 1, NULL), (92, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 92;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 92;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 92;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 92;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 92;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (92, 25, 3200.00, 'Card', 'Completed', '2026-09-25 22:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 92;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (92, 'Pending', 'Preparing', 22, '2026-09-25 21:04:00'), (92, 'Preparing', 'Served', 22, '2026-09-25 21:25:00'), (92, 'Served', 'Closed', 25, '2026-09-25 22:24:00');
COMMIT;

-- order 93 | DineFlow Ankara Kızılay table 3 | 2026-09-25 21:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (93, 30, 28, 10, '2026-09-25 21:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (93, 16, 1, NULL), (93, 20, 1, 'No onions'), (93, 13, 1, NULL), (93, 1, 2, NULL), (93, 9, 1, NULL), (93, 28, 3, NULL), (93, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 93;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 93;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 93;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 93;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 93;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (93, 30, 1030.00, 'Cash', 'Completed', '2026-09-25 22:02:00'), (93, 30, 1030.00, 'Card', 'Completed', '2026-09-25 22:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 93;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (93, 'Pending', 'Preparing', 28, '2026-09-25 21:12:00'), (93, 'Preparing', 'Served', 28, '2026-09-25 21:38:00'), (93, 'Served', 'Closed', 30, '2026-09-25 22:04:00');
COMMIT;

-- order 89 | DineFlow Kadıköy table 2 | 2026-09-25 21:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (89, 2, 5, 13, '2026-09-25 21:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (89, 18, 1, NULL), (89, 13, 1, NULL), (89, 31, 1, NULL), (89, 30, 1, NULL), (89, 28, 1, NULL), (89, 29, 1, NULL), (89, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 89;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 89;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 89;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 89;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 89;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (89, 10, 1625.00, 'Cash', 'Completed', '2026-09-25 22:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 89;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (89, 'Pending', 'Preparing', 5, '2026-09-25 21:16:00'), (89, 'Preparing', 'Served', 5, '2026-09-25 21:42:00'), (89, 'Served', 'Closed', 10, '2026-09-25 22:28:00');
COMMIT;

-- order 94 | DineFlow Ankara Kızılay table 4 | 2026-09-25 21:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (94, 31, 27, NULL, '2026-09-25 21:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (94, 20, 1, NULL), (94, 13, 1, NULL), (94, 18, 1, NULL), (94, 11, 1, NULL), (94, 1, 2, NULL), (94, 7, 1, NULL), (94, 8, 1, NULL), (94, 6, 1, NULL), (94, 30, 1, NULL), (94, 27, 2, NULL), (94, 26, 2, NULL), (94, 28, 1, NULL), (94, 22, 2, NULL), (94, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 94;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 94;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 94;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 94;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 94;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (94, 30, 1233.00, 'Cash', 'Completed', '2026-09-25 23:04:00'), (94, 30, 1233.00, 'Cash', 'Completed', '2026-09-25 23:05:00'), (94, 30, 1234.00, 'Card', 'Completed', '2026-09-25 23:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 94;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (94, 'Pending', 'Preparing', 27, '2026-09-25 21:58:00'), (94, 'Preparing', 'Served', 27, '2026-09-25 22:24:00'), (94, 'Served', 'Closed', 30, '2026-09-25 23:07:00');
COMMIT;

-- order 97 | DineFlow Beşiktaş table 1 | 2026-09-26 11:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (97, 11, 14, 35, '2026-09-26 11:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (97, 19, 1, NULL), (97, 7, 1, NULL), (97, 32, 2, NULL), (97, 31, 1, NULL), (97, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 97;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 97;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 97;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 97;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 97;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (97, 18, 785.00, 'Card', 'Completed', '2026-09-26 12:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 97;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (97, 'Pending', 'Preparing', 14, '2026-09-26 11:13:00'), (97, 'Preparing', 'Served', 14, '2026-09-26 11:37:00'), (97, 'Served', 'Closed', 18, '2026-09-26 12:45:00');
COMMIT;

-- order 96 | DineFlow Beşiktaş table 3 | 2026-09-26 11:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (96, 13, 14, NULL, '2026-09-26 11:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (96, 13, 1, NULL), (96, 11, 1, NULL), (96, 16, 1, NULL), (96, 20, 1, NULL), (96, 4, 1, NULL), (96, 5, 1, NULL), (96, 27, 1, NULL), (96, 30, 1, NULL), (96, 28, 1, NULL), (96, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 96;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 96;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 96;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 96;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 96;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (96, 17, 2430.00, 'Cash', 'Completed', '2026-09-26 12:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 96;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (96, 'Pending', 'Preparing', 14, '2026-09-26 11:51:00'), (96, 'Preparing', 'Served', 14, '2026-09-26 12:07:00'), (96, 'Served', 'Closed', 17, '2026-09-26 12:48:00');
COMMIT;

-- order 98 | DineFlow Beşiktaş table 1 | 2026-09-26 13:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (98, 11, 14, NULL, '2026-09-26 13:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (98, 10, 1, NULL), (98, 20, 1, NULL), (98, 9, 1, NULL), (98, 32, 1, NULL), (98, 31, 1, NULL), (98, 30, 1, NULL), (98, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 98;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 98;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 98;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 98;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 98;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (98, 18, 1495.00, 'Cash', 'Completed', '2026-09-26 14:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 98;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (98, 'Pending', 'Preparing', 14, '2026-09-26 13:13:00'), (98, 'Preparing', 'Served', 14, '2026-09-26 13:36:00'), (98, 'Served', 'Closed', 18, '2026-09-26 14:12:00');
COMMIT;

-- order 102 | DineFlow Ankara Kızılay table 1 | 2026-09-26 16:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (102, 28, 27, NULL, '2026-09-26 16:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (102, 12, 1, 'Well done'), (102, 19, 1, 'Sauce on the side'), (102, 4, 1, NULL), (102, 26, 2, NULL), (102, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 102;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 102;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 102;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 102;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 102;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (102, 30, 1220.00, 'Card', 'Completed', '2026-09-26 17:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 102;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (102, 'Pending', 'Preparing', 27, '2026-09-26 16:50:00'), (102, 'Preparing', 'Served', 27, '2026-09-26 17:07:00'), (102, 'Served', 'Closed', 30, '2026-09-26 18:00:00');
COMMIT;

-- order 103 | DineFlow Ankara Kızılay table 3 | 2026-09-26 19:55 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (103, 30, 27, 38, '2026-09-26 19:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (103, 13, 1, NULL), (103, 12, 1, NULL), (103, 17, 1, NULL), (103, 5, 1, NULL), (103, 9, 1, NULL), (103, 28, 2, NULL), (103, 27, 2, NULL), (103, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 103;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (103, 'Pending', 'Cancelled', 27, '2026-09-26 19:59:00');
COMMIT;

-- order 99 | DineFlow Beşiktaş table 1 | 2026-09-26 20:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (99, 11, 14, NULL, '2026-09-26 20:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (99, 17, 1, NULL), (99, 16, 1, NULL), (99, 2, 1, NULL), (99, 9, 1, NULL), (99, 28, 1, NULL), (99, 30, 1, NULL), (99, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 99;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 99;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 99;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 99;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 99;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (99, 18, 1420.00, 'Card', 'Failed', '2026-09-26 21:15:00'), (99, 18, 1420.00, 'Cash', 'Completed', '2026-09-26 21:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 99;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (99, 'Pending', 'Preparing', 14, '2026-09-26 20:18:00'), (99, 'Preparing', 'Served', 14, '2026-09-26 20:39:00'), (99, 'Served', 'Closed', 18, '2026-09-26 21:17:00');
COMMIT;

-- order 100 | DineFlow Beşiktaş table 2 | 2026-09-26 20:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (100, 12, 13, NULL, '2026-09-26 20:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (100, 16, 1, NULL), (100, 14, 1, NULL), (100, 3, 1, NULL), (100, 1, 1, NULL), (100, 30, 1, NULL), (100, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 100;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 100;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 100;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 100;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 100;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (100, 18, 650.00, 'Cash', 'Completed', '2026-09-26 22:00:00'), (100, 18, 650.00, 'Cash', 'Completed', '2026-09-26 22:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 100;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (100, 'Pending', 'Preparing', 13, '2026-09-26 20:51:00'), (100, 'Preparing', 'Served', 13, '2026-09-26 21:09:00'), (100, 'Served', 'Closed', 18, '2026-09-26 22:02:00');
COMMIT;

-- order 101 | DineFlow Beşiktaş table 3 | 2026-09-26 21:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (101, 13, 13, NULL, '2026-09-26 21:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (101, 15, 2, NULL), (101, 14, 2, NULL), (101, 8, 1, NULL), (101, 5, 1, NULL), (101, 7, 1, NULL), (101, 29, 1, NULL), (101, 27, 1, NULL), (101, 31, 1, NULL), (101, 28, 1, NULL), (101, 30, 1, NULL), (101, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 101;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 101;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 101;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 101;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 101;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (101, 17, 1182.00, 'Card', 'Completed', '2026-09-26 22:32:00'), (101, 17, 1183.00, 'Card', 'Completed', '2026-09-26 22:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 101;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (101, 'Pending', 'Preparing', 13, '2026-09-26 21:11:00'), (101, 'Preparing', 'Served', 13, '2026-09-26 21:31:00'), (101, 'Served', 'Closed', 17, '2026-09-26 22:34:00');
COMMIT;

-- order 95 | DineFlow Kadıköy table 6 | 2026-09-26 21:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (95, 6, 3, NULL, '2026-09-26 21:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (95, 16, 2, NULL), (95, 10, 1, NULL), (95, 17, 1, NULL), (95, 12, 1, NULL), (95, 7, 1, NULL), (95, 9, 1, NULL), (95, 32, 2, NULL), (95, 29, 1, NULL), (95, 28, 1, NULL), (95, 26, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 95;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 95;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 95;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 95;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 95;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (95, 10, 2960.00, 'Other', 'Completed', '2026-09-26 22:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 95;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (95, 'Pending', 'Preparing', 3, '2026-09-26 21:17:00'), (95, 'Preparing', 'Served', 3, '2026-09-26 21:37:00'), (95, 'Served', 'Closed', 10, '2026-09-26 22:34:00');
COMMIT;

-- order 104 | DineFlow Beşiktaş table 1 | 2026-09-27 13:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (104, 11, 13, NULL, '2026-09-27 13:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (104, 17, 1, NULL), (104, 11, 1, 'No tomatoes'), (104, 4, 1, NULL), (104, 1, 1, NULL), (104, 7, 1, NULL), (104, 5, 1, NULL), (104, 32, 1, NULL), (104, 26, 1, NULL), (104, 23, 1, NULL), (104, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 104;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 104;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 104;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 104;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 104;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (104, 17, 1040.00, 'Card', 'Completed', '2026-09-27 14:48:00'), (104, 17, 1040.00, 'Card', 'Completed', '2026-09-27 14:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 104;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (104, 'Pending', 'Preparing', 13, '2026-09-27 13:41:00'), (104, 'Preparing', 'Served', 13, '2026-09-27 13:58:00'), (104, 'Served', 'Closed', 17, '2026-09-27 14:50:00');
COMMIT;

-- order 107 | DineFlow Ankara Kızılay table 3 | 2026-09-27 14:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (107, 30, 27, NULL, '2026-09-27 14:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (107, 13, 3, NULL), (107, 10, 1, NULL), (107, 2, 1, NULL), (107, 6, 1, NULL), (107, 9, 1, NULL), (107, 8, 1, NULL), (107, 26, 3, NULL), (107, 30, 1, NULL), (107, 27, 1, NULL), (107, 31, 2, NULL), (107, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 107;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 107;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 107;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 107;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 107;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (107, 30, 1026.00, 'Card', 'Completed', '2026-09-27 15:13:00'), (107, 30, 1026.00, 'Card', 'Completed', '2026-09-27 15:14:00'), (107, 30, 1028.00, 'Cash', 'Completed', '2026-09-27 15:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 107;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (107, 'Pending', 'Preparing', 27, '2026-09-27 14:12:00'), (107, 'Preparing', 'Served', 27, '2026-09-27 14:29:00'), (107, 'Served', 'Closed', 30, '2026-09-27 15:16:00');
COMMIT;

-- order 105 | DineFlow Beşiktaş table 1 | 2026-09-27 19:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (105, 11, 14, 41, '2026-09-27 19:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (105, 12, 1, 'Well done'), (105, 19, 1, NULL), (105, 6, 2, NULL), (105, 28, 1, NULL), (105, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 105;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 105;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 105;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 105;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 105;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (105, 18, 1110.00, 'Card', 'Completed', '2026-09-27 20:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 105;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (105, 'Pending', 'Preparing', 14, '2026-09-27 19:03:00'), (105, 'Preparing', 'Served', 14, '2026-09-27 19:22:00'), (105, 'Served', 'Closed', 18, '2026-09-27 20:04:00');
COMMIT;

-- order 106 | DineFlow Şişli table 1 | 2026-09-27 20:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (106, 20, 20, NULL, '2026-09-27 20:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (106, 14, 1, NULL), (106, 31, 1, NULL), (106, 26, 1, NULL), (106, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 106;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 106;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 106;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 106;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 106;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (106, 25, 307.00, 'Cash', 'Completed', '2026-09-27 21:11:00'), (106, 25, 308.00, 'Cash', 'Completed', '2026-09-27 21:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 106;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (106, 'Pending', 'Preparing', 20, '2026-09-27 20:14:00'), (106, 'Preparing', 'Served', 20, '2026-09-27 20:40:00'), (106, 'Served', 'Closed', 25, '2026-09-27 21:13:00');
COMMIT;

-- order 108 | DineFlow Ankara Kızılay table 3 | 2026-09-27 20:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (108, 30, 28, 37, '2026-09-27 20:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (108, 20, 1, NULL), (108, 16, 2, NULL), (108, 2, 1, NULL), (108, 7, 1, NULL), (108, 27, 2, NULL), (108, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 108;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 108;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 108;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 108;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 108;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (108, 30, 631.00, 'Card', 'Completed', '2026-09-27 21:03:00'), (108, 30, 631.00, 'Cash', 'Completed', '2026-09-27 21:04:00'), (108, 30, 633.00, 'Other', 'Completed', '2026-09-27 21:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 108;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (108, 'Pending', 'Preparing', 28, '2026-09-27 20:16:00'), (108, 'Preparing', 'Served', 28, '2026-09-27 20:31:00'), (108, 'Served', 'Closed', 30, '2026-09-27 21:06:00');
COMMIT;

-- order 109 | DineFlow Kadıköy table 1 | 2026-09-28 11:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (109, 1, 2, 40, '2026-09-28 11:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (109, 19, 1, NULL), (109, 10, 1, NULL), (109, 31, 1, NULL), (109, 32, 1, NULL), (109, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 109;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 109;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 109;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 109;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 109;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (109, 9, 351.00, 'Card', 'Completed', '2026-09-28 12:16:00'), (109, 9, 351.00, 'Cash', 'Completed', '2026-09-28 12:17:00'), (109, 9, 353.00, 'Cash', 'Completed', '2026-09-28 12:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 109;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (109, 'Pending', 'Preparing', 2, '2026-09-28 11:17:00'), (109, 'Preparing', 'Served', 2, '2026-09-28 11:44:00'), (109, 'Served', 'Closed', 9, '2026-09-28 12:19:00');
COMMIT;

-- order 110 | DineFlow Kadıköy table 3 | 2026-09-28 12:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (110, 3, 2, NULL, '2026-09-28 12:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (110, 15, 2, NULL), (110, 13, 1, NULL), (110, 21, 1, NULL), (110, 2, 2, NULL), (110, 3, 1, NULL), (110, 8, 1, NULL), (110, 5, 1, NULL), (110, 26, 2, NULL), (110, 27, 4, NULL), (110, 29, 1, NULL), (110, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 110;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 110;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 110;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 110;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 110;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (110, 10, 1612.00, 'Card', 'Completed', '2026-09-28 13:15:00'), (110, 10, 1613.00, 'Cash', 'Completed', '2026-09-28 13:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 110;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (110, 'Pending', 'Preparing', 2, '2026-09-28 12:15:00'), (110, 'Preparing', 'Served', 2, '2026-09-28 12:36:00'), (110, 'Served', 'Closed', 10, '2026-09-28 13:17:00');
COMMIT;

-- order 112 | DineFlow Beşiktaş table 3 | 2026-09-28 13:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (112, 13, 12, 23, '2026-09-28 13:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (112, 14, 3, NULL), (112, 20, 1, NULL), (112, 1, 2, NULL), (112, 2, 1, NULL), (112, 8, 2, NULL), (112, 30, 2, NULL), (112, 29, 1, NULL), (112, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 112;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 112;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 112;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 112;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 112;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (112, 18, 1205.00, 'Cash', 'Completed', '2026-09-28 14:51:00'), (112, 18, 1205.00, 'Card', 'Completed', '2026-09-28 14:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 112;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (112, 'Pending', 'Preparing', 12, '2026-09-28 13:50:00'), (112, 'Preparing', 'Served', 12, '2026-09-28 14:21:00'), (112, 'Served', 'Closed', 18, '2026-09-28 14:53:00');
COMMIT;

-- order 114 | DineFlow Ankara Kızılay table 3 | 2026-09-28 17:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (114, 30, 27, 14, '2026-09-28 17:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (114, 12, 1, NULL), (114, 16, 1, NULL), (114, 19, 1, NULL), (114, 8, 1, NULL), (114, 6, 1, NULL), (114, 28, 1, NULL), (114, 32, 1, NULL), (114, 29, 1, NULL), (114, 31, 1, NULL), (114, 27, 1, NULL), (114, 23, 1, NULL), (114, 22, 1, NULL), (114, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 114;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 114;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 114;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 114;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 114;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (114, 30, 1237.00, 'Card', 'Completed', '2026-09-28 18:40:00'), (114, 30, 1238.00, 'Cash', 'Completed', '2026-09-28 18:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 114;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (114, 'Pending', 'Preparing', 27, '2026-09-28 17:36:00'), (114, 'Preparing', 'Served', 27, '2026-09-28 18:06:00'), (114, 'Served', 'Closed', 30, '2026-09-28 18:42:00');
COMMIT;

-- order 111 | DineFlow Kadıköy table 1 | 2026-09-28 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (111, 1, 5, NULL, '2026-09-28 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (111, 15, 1, NULL), (111, 13, 1, NULL), (111, 2, 1, NULL), (111, 7, 1, NULL), (111, 26, 2, NULL), (111, 32, 1, NULL), (111, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 111;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 111;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 111;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 111;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 111;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (111, 9, 1410.00, 'Card', 'Completed', '2026-09-28 21:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 111;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (111, 'Pending', 'Preparing', 5, '2026-09-28 20:21:00'), (111, 'Preparing', 'Served', 5, '2026-09-28 20:41:00'), (111, 'Served', 'Closed', 9, '2026-09-28 21:26:00');
COMMIT;

-- order 113 | DineFlow Şişli table 1 | 2026-09-28 21:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (113, 20, 22, 22, '2026-09-28 21:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (113, 19, 1, NULL), (113, 13, 1, NULL), (113, 6, 1, NULL), (113, 7, 1, NULL), (113, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 113;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 113;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 113;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 113;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 113;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (113, 25, 1300.00, 'Cash', 'Completed', '2026-09-28 22:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 113;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (113, 'Pending', 'Preparing', 22, '2026-09-28 21:05:00'), (113, 'Preparing', 'Served', 22, '2026-09-28 21:26:00'), (113, 'Served', 'Closed', 25, '2026-09-28 22:04:00');
COMMIT;

-- order 120 | DineFlow Şişli table 1 | 2026-09-29 12:16 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (120, 20, 21, 23, '2026-09-29 12:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (120, 20, 1, NULL), (120, 18, 1, NULL), (120, 2, 1, NULL), (120, 6, 2, NULL), (120, 26, 2, NULL), (120, 27, 1, NULL), (120, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 120;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (120, 'Pending', 'Cancelled', 21, '2026-09-29 12:20:00');
COMMIT;

-- order 115 | DineFlow Kadıköy table 3 | 2026-09-29 12:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (115, 3, 2, 45, '2026-09-29 12:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (115, 11, 1, NULL), (115, 20, 1, NULL), (115, 14, 1, NULL), (115, 13, 1, NULL), (115, 30, 1, NULL), (115, 26, 4, NULL), (115, 29, 1, NULL), (115, 28, 1, NULL), (115, 23, 3, NULL), (115, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 115;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 115;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 115;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 115;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 115;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (115, 9, 2960.00, 'Card', 'Completed', '2026-09-29 13:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 115;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (115, 'Pending', 'Preparing', 2, '2026-09-29 12:23:00'), (115, 'Preparing', 'Served', 2, '2026-09-29 12:44:00'), (115, 'Served', 'Closed', 9, '2026-09-29 13:38:00');
COMMIT;

-- order 122 | DineFlow Ankara Kızılay table 3 | 2026-09-29 12:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (122, 30, 27, 22, '2026-09-29 12:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (122, 16, 1, NULL), (122, 19, 1, NULL), (122, 12, 1, NULL), (122, 4, 1, NULL), (122, 2, 1, NULL), (122, 28, 2, NULL), (122, 32, 1, NULL), (122, 31, 1, NULL), (122, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 122;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 122;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 122;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 122;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 122;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (122, 30, 1745.00, 'Cash', 'Completed', '2026-09-29 13:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 122;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (122, 'Pending', 'Preparing', 27, '2026-09-29 12:22:00'), (122, 'Preparing', 'Served', 27, '2026-09-29 12:37:00'), (122, 'Served', 'Closed', 30, '2026-09-29 13:18:00');
COMMIT;

-- order 118 | DineFlow Beşiktaş table 1 | 2026-09-29 13:20
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (118, 11, 14, NULL, '2026-09-29 13:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (118, 12, 1, NULL), (118, 14, 1, NULL), (118, 1, 1, NULL), (118, 8, 1, NULL), (118, 6, 1, NULL), (118, 26, 1, NULL), (118, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 118;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 118;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 118;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 118;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 118;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (118, 18, 600.00, 'Card', 'Completed', '2026-09-29 14:23:00'), (118, 18, 600.00, 'Card', 'Completed', '2026-09-29 14:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 118;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (118, 'Pending', 'Preparing', 14, '2026-09-29 13:26:00'), (118, 'Preparing', 'Served', 14, '2026-09-29 13:51:00'), (118, 'Served', 'Closed', 18, '2026-09-29 14:25:00');
COMMIT;

-- order 116 | DineFlow Kadıköy table 3 | 2026-09-29 13:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (116, 3, 2, 42, '2026-09-29 13:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (116, 19, 1, NULL), (116, 14, 1, NULL), (116, 10, 1, NULL), (116, 26, 3, NULL), (116, 31, 1, NULL), (116, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 116;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 116;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 116;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 116;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 116;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (116, 9, 1585.00, 'Card', 'Completed', '2026-09-29 14:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 116;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (116, 'Pending', 'Preparing', 2, '2026-09-29 13:55:00'), (116, 'Preparing', 'Served', 2, '2026-09-29 14:08:00'), (116, 'Served', 'Closed', 9, '2026-09-29 14:38:00');
COMMIT;

-- order 121 | DineFlow Şişli table 3 | 2026-09-29 14:29 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (121, 22, 20, NULL, '2026-09-29 14:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (121, 11, 1, NULL), (121, 20, 1, 'Extra spicy'), (121, 13, 1, NULL), (121, 16, 1, NULL), (121, 29, 1, NULL), (121, 26, 2, NULL), (121, 30, 1, NULL), (121, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 121;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (121, 'Pending', 'Cancelled', 20, '2026-09-29 14:33:00');
COMMIT;

-- order 117 | DineFlow Kadıköy table 3 | 2026-09-29 20:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (117, 3, 3, 40, '2026-09-29 20:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (117, 16, 1, NULL), (117, 21, 2, NULL), (117, 32, 1, NULL), (117, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 117;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 117;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 117;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 117;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 117;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (117, 10, 2050.00, 'Card', 'Failed', '2026-09-29 21:13:00'), (117, 10, 2050.00, 'Cash', 'Completed', '2026-09-29 21:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 117;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (117, 'Pending', 'Preparing', 3, '2026-09-29 20:04:00'), (117, 'Preparing', 'Served', 3, '2026-09-29 20:30:00'), (117, 'Served', 'Closed', 10, '2026-09-29 21:15:00');
COMMIT;

-- order 119 | DineFlow Beşiktaş table 3 | 2026-09-29 21:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (119, 13, 13, 27, '2026-09-29 21:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (119, 21, 1, 'Well done'), (119, 19, 1, NULL), (119, 12, 1, NULL), (119, 2, 1, NULL), (119, 27, 1, NULL), (119, 26, 1, NULL), (119, 32, 1, NULL), (119, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 119;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 119;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 119;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 119;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 119;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (119, 17, 2280.00, 'Cash', 'Completed', '2026-09-29 23:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 119;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (119, 'Pending', 'Preparing', 13, '2026-09-29 21:45:00'), (119, 'Preparing', 'Served', 13, '2026-09-29 22:05:00'), (119, 'Served', 'Closed', 17, '2026-09-29 23:09:00');
COMMIT;

-- order 129 | DineFlow Şişli table 1 | 2026-09-30 11:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (129, 20, 20, 4, '2026-09-30 11:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (129, 21, 1, NULL), (129, 3, 1, NULL), (129, 7, 1, NULL), (129, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 129;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 129;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 129;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 129;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 129;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (129, 25, 1100.00, 'Cash', 'Completed', '2026-09-30 12:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 129;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (129, 'Pending', 'Preparing', 20, '2026-09-30 11:12:00'), (129, 'Preparing', 'Served', 20, '2026-09-30 11:31:00'), (129, 'Served', 'Closed', 25, '2026-09-30 12:24:00');
COMMIT;

-- order 123 | DineFlow Kadıköy table 6 | 2026-09-30 13:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (123, 6, 2, NULL, '2026-09-30 13:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (123, 20, 1, NULL), (123, 11, 1, NULL), (123, 17, 1, NULL), (123, 16, 1, NULL), (123, 14, 1, NULL), (123, 10, 1, NULL), (123, 31, 2, NULL), (123, 29, 2, NULL), (123, 26, 2, NULL), (123, 22, 3, NULL), (123, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 123;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 123;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 123;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 123;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 123;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (123, 10, 1303.00, 'Card', 'Completed', '2026-09-30 13:49:00'), (123, 10, 1303.00, 'Cash', 'Completed', '2026-09-30 13:50:00'), (123, 10, 1304.00, 'Card', 'Completed', '2026-09-30 13:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 123;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (123, 'Pending', 'Preparing', 2, '2026-09-30 13:05:00'), (123, 'Preparing', 'Served', 2, '2026-09-30 13:20:00'), (123, 'Served', 'Closed', 10, '2026-09-30 13:52:00');
COMMIT;

-- order 124 | DineFlow Kadıköy table 3 | 2026-09-30 14:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (124, 3, 5, NULL, '2026-09-30 14:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (124, 16, 2, NULL), (124, 5, 2, NULL), (124, 27, 2, NULL), (124, 26, 1, NULL), (124, 31, 1, NULL), (124, 30, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 124;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 124;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 124;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 124;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 124;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (124, 9, 1695.00, 'Card', 'Completed', '2026-09-30 15:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 124;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (124, 'Pending', 'Preparing', 5, '2026-09-30 14:25:00'), (124, 'Preparing', 'Served', 5, '2026-09-30 14:52:00'), (124, 'Served', 'Closed', 9, '2026-09-30 15:40:00');
COMMIT;

-- order 125 | DineFlow Kadıköy table 4 | 2026-09-30 14:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (125, 4, 3, NULL, '2026-09-30 14:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (125, 12, 1, NULL), (125, 10, 1, NULL), (125, 21, 1, NULL), (125, 1, 1, NULL), (125, 2, 1, NULL), (125, 26, 1, NULL), (125, 28, 2, NULL), (125, 29, 1, NULL), (125, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 125;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 125;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 125;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 125;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 125;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (125, 10, 2310.00, 'Card', 'Completed', '2026-09-30 16:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 125;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (125, 'Pending', 'Preparing', 3, '2026-09-30 14:44:00'), (125, 'Preparing', 'Served', 3, '2026-09-30 15:11:00'), (125, 'Served', 'Closed', 10, '2026-09-30 16:02:00');
COMMIT;

-- order 126 | DineFlow Kadıköy table 6 | 2026-09-30 18:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (126, 6, 5, NULL, '2026-09-30 18:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (126, 19, 1, NULL), (126, 12, 1, NULL), (126, 18, 1, NULL), (126, 21, 1, NULL), (126, 20, 1, NULL), (126, 1, 4, NULL), (126, 3, 1, NULL), (126, 8, 1, NULL), (126, 7, 2, NULL), (126, 32, 1, NULL), (126, 30, 2, NULL), (126, 31, 3, NULL), (126, 23, 2, NULL), (126, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 126;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 126;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 126;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 126;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 126;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (126, 9, 4645.00, 'Cash', 'Completed', '2026-09-30 20:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 126;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (126, 'Pending', 'Preparing', 5, '2026-09-30 18:38:00'), (126, 'Preparing', 'Served', 5, '2026-09-30 18:57:00'), (126, 'Served', 'Closed', 9, '2026-09-30 20:01:00');
COMMIT;

-- order 128 | DineFlow Beşiktaş table 1 | 2026-09-30 20:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (128, 11, 14, 8, '2026-09-30 20:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (128, 16, 1, NULL), (128, 7, 1, NULL), (128, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 128;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 128;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 128;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 128;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 128;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (128, 17, 360.00, 'Card', 'Completed', '2026-09-30 21:12:00'), (128, 17, 360.00, 'Card', 'Completed', '2026-09-30 21:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 128;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (128, 'Pending', 'Preparing', 14, '2026-09-30 20:13:00'), (128, 'Preparing', 'Served', 14, '2026-09-30 20:33:00'), (128, 'Served', 'Closed', 17, '2026-09-30 21:14:00');
COMMIT;

-- order 127 | DineFlow Kadıköy table 1 | 2026-09-30 21:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (127, 1, 2, NULL, '2026-09-30 21:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (127, 13, 1, 'No onions'), (127, 19, 1, NULL), (127, 3, 1, NULL), (127, 4, 1, NULL), (127, 30, 1, NULL), (127, 32, 1, NULL), (127, 31, 2, NULL), (127, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 127;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 127;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 127;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 127;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 127;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (127, 9, 1730.00, 'Cash', 'Completed', '2026-09-30 22:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 127;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (127, 'Pending', 'Preparing', 2, '2026-09-30 21:58:00'), (127, 'Preparing', 'Served', 2, '2026-09-30 22:25:00'), (127, 'Served', 'Closed', 9, '2026-09-30 22:55:00');
COMMIT;

-- order 132 | DineFlow Şişli table 1 | 2026-10-01 12:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (132, 20, 20, 28, '2026-10-01 12:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (132, 13, 1, NULL), (132, 3, 1, NULL), (132, 7, 1, NULL), (132, 32, 1, NULL), (132, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 132;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 132;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 132;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 132;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 132;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (132, 25, 510.00, 'Cash', 'Completed', '2026-10-01 13:43:00'), (132, 25, 510.00, 'Cash', 'Completed', '2026-10-01 13:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 132;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (132, 'Pending', 'Preparing', 20, '2026-10-01 12:56:00'), (132, 'Preparing', 'Served', 20, '2026-10-01 13:17:00'), (132, 'Served', 'Closed', 25, '2026-10-01 13:45:00');
COMMIT;

-- order 130 | DineFlow Beşiktaş table 6 | 2026-10-01 13:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (130, 16, 12, NULL, '2026-10-01 13:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (130, 10, 1, NULL), (130, 21, 1, NULL), (130, 12, 1, NULL), (130, 17, 2, NULL), (130, 19, 1, NULL), (130, 9, 1, NULL), (130, 5, 1, NULL), (130, 28, 2, NULL), (130, 26, 1, NULL), (130, 31, 3, NULL), (130, 23, 2, NULL), (130, 24, 2, NULL), (130, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 130;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 130;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 130;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 130;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 130;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (130, 18, 4485.00, 'Card', 'Completed', '2026-10-01 15:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 130;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (130, 'Pending', 'Preparing', 12, '2026-10-01 14:04:00'), (130, 'Preparing', 'Served', 12, '2026-10-01 14:31:00'), (130, 'Served', 'Closed', 18, '2026-10-01 15:26:00');
COMMIT;

-- order 134 | DineFlow Ankara Kızılay table 3 | 2026-10-01 20:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (134, 30, 28, NULL, '2026-10-01 20:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (134, 11, 1, NULL), (134, 20, 2, NULL), (134, 21, 1, NULL), (134, 26, 4, NULL), (134, 31, 1, NULL), (134, 27, 1, NULL), (134, 32, 1, NULL), (134, 28, 1, NULL), (134, 23, 1, NULL), (134, 24, 1, NULL), (134, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 134;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 134;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 134;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 134;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 134;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (134, 30, 2945.00, 'Cash', 'Completed', '2026-10-01 21:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 134;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (134, 'Pending', 'Preparing', 28, '2026-10-01 20:15:00'), (134, 'Preparing', 'Served', 28, '2026-10-01 20:38:00'), (134, 'Served', 'Closed', 30, '2026-10-01 21:30:00');
COMMIT;

-- order 133 | DineFlow Şişli table 1 | 2026-10-01 20:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (133, 20, 20, NULL, '2026-10-01 20:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (133, 15, 1, NULL), (133, 17, 1, NULL), (133, 1, 2, NULL), (133, 31, 1, NULL), (133, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 133;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 133;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 133;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 133;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 133;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (133, 25, 1175.00, 'Card', 'Completed', '2026-10-01 21:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 133;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (133, 'Pending', 'Preparing', 20, '2026-10-01 20:36:00'), (133, 'Preparing', 'Served', 20, '2026-10-01 21:03:00'), (133, 'Served', 'Closed', 25, '2026-10-01 21:42:00');
COMMIT;

-- order 135 | DineFlow Ankara Kızılay table 6 | 2026-10-01 21:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (135, 33, 27, 27, '2026-10-01 21:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (135, 10, 1, NULL), (135, 17, 1, NULL), (135, 13, 1, NULL), (135, 16, 2, NULL), (135, 15, 1, NULL), (135, 9, 3, NULL), (135, 7, 1, NULL), (135, 32, 1, NULL), (135, 27, 4, NULL), (135, 26, 5, NULL), (135, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 135;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 135;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 135;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 135;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 135;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (135, 30, 4030.00, 'Other', 'Completed', '2026-10-01 23:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 135;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (135, 'Pending', 'Preparing', 27, '2026-10-01 21:48:00'), (135, 'Preparing', 'Served', 27, '2026-10-01 22:08:00'), (135, 'Served', 'Closed', 30, '2026-10-01 23:05:00');
COMMIT;

-- order 131 | DineFlow Beşiktaş table 3 | 2026-10-01 21:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (131, 13, 13, NULL, '2026-10-01 21:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (131, 20, 2, NULL), (131, 13, 1, NULL), (131, 8, 1, NULL), (131, 6, 1, NULL), (131, 9, 1, NULL), (131, 27, 3, NULL), (131, 26, 1, NULL), (131, 31, 2, NULL), (131, 28, 1, NULL), (131, 23, 3, NULL), (131, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 131;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 131;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 131;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 131;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 131;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (131, 18, 3080.00, 'Card', 'Completed', '2026-10-01 23:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 131;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (131, 'Pending', 'Preparing', 13, '2026-10-01 21:57:00'), (131, 'Preparing', 'Served', 13, '2026-10-01 22:20:00'), (131, 'Served', 'Closed', 18, '2026-10-01 23:19:00');
COMMIT;

-- order 140 | DineFlow Beşiktaş table 1 | 2026-10-02 11:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (140, 11, 13, NULL, '2026-10-02 11:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (140, 19, 1, NULL), (140, 14, 1, NULL), (140, 9, 2, NULL), (140, 30, 1, NULL), (140, 32, 1, NULL), (140, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 140;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 140;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 140;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 140;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 140;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (140, 18, 1190.00, 'Card', 'Completed', '2026-10-02 12:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 140;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (140, 'Pending', 'Preparing', 13, '2026-10-02 11:32:00'), (140, 'Preparing', 'Served', 13, '2026-10-02 11:58:00'), (140, 'Served', 'Closed', 18, '2026-10-02 12:28:00');
COMMIT;

-- order 136 | DineFlow Kadıköy table 3 | 2026-10-02 11:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (136, 3, 5, 21, '2026-10-02 11:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (136, 16, 1, NULL), (136, 18, 1, NULL), (136, 7, 1, NULL), (136, 31, 1, NULL), (136, 29, 1, NULL), (136, 28, 2, NULL), (136, 26, 1, NULL), (136, 27, 1, NULL), (136, 22, 1, NULL), (136, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 136;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 136;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 136;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 136;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 136;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (136, 9, 1925.00, 'Card', 'Completed', '2026-10-02 12:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 136;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (136, 'Pending', 'Preparing', 5, '2026-10-02 11:43:00'), (136, 'Preparing', 'Served', 5, '2026-10-02 12:00:00'), (136, 'Served', 'Closed', 9, '2026-10-02 12:53:00');
COMMIT;

-- order 141 | DineFlow Beşiktaş table 2 | 2026-10-02 12:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (141, 12, 13, NULL, '2026-10-02 12:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (141, 12, 1, NULL), (141, 4, 1, NULL), (141, 26, 1, NULL), (141, 32, 1, NULL), (141, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 141;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 141;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 141;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 141;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 141;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (141, 17, 760.00, 'Cash', 'Completed', '2026-10-02 13:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 141;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (141, 'Pending', 'Preparing', 13, '2026-10-02 12:30:00'), (141, 'Preparing', 'Served', 13, '2026-10-02 12:50:00'), (141, 'Served', 'Closed', 17, '2026-10-02 13:21:00');
COMMIT;

-- order 137 | DineFlow Kadıköy table 1 | 2026-10-02 13:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (137, 1, 3, NULL, '2026-10-02 13:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (137, 20, 1, NULL), (137, 16, 1, NULL), (137, 5, 1, NULL), (137, 9, 1, NULL), (137, 26, 1, NULL), (137, 30, 2, NULL), (137, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 137;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 137;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 137;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 137;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 137;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (137, 9, 1550.00, 'Card', 'Completed', '2026-10-02 14:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 137;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (137, 'Pending', 'Preparing', 3, '2026-10-02 13:26:00'), (137, 'Preparing', 'Served', 3, '2026-10-02 13:53:00'), (137, 'Served', 'Closed', 9, '2026-10-02 14:43:00');
COMMIT;

-- order 146 | DineFlow Ankara Kızılay table 1 | 2026-10-02 13:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (146, 28, 28, NULL, '2026-10-02 13:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (146, 11, 1, NULL), (146, 4, 1, NULL), (146, 7, 1, NULL), (146, 28, 1, NULL), (146, 26, 1, NULL), (146, 27, 1, NULL), (146, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 146;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 146;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 146;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 146;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 146;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (146, 30, 370.00, 'Card', 'Completed', '2026-10-02 14:49:00'), (146, 30, 370.00, 'Cash', 'Completed', '2026-10-02 14:50:00'), (146, 30, 370.00, 'Card', 'Completed', '2026-10-02 14:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 146;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (146, 'Pending', 'Preparing', 28, '2026-10-02 13:40:00'), (146, 'Preparing', 'Served', 28, '2026-10-02 14:02:00'), (146, 'Served', 'Closed', 30, '2026-10-02 14:52:00');
COMMIT;

-- order 142 | DineFlow Beşiktaş table 1 | 2026-10-02 17:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (142, 11, 13, NULL, '2026-10-02 17:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (142, 21, 1, NULL), (142, 11, 1, NULL), (142, 8, 1, NULL), (142, 27, 1, NULL), (142, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 142;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 142;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 142;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 142;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 142;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (142, 18, 690.00, 'Card', 'Completed', '2026-10-02 18:52:00'), (142, 18, 690.00, 'Card', 'Completed', '2026-10-02 18:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 142;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (142, 'Pending', 'Preparing', 13, '2026-10-02 17:21:00'), (142, 'Preparing', 'Served', 13, '2026-10-02 17:49:00'), (142, 'Served', 'Closed', 18, '2026-10-02 18:54:00');
COMMIT;

-- order 138 | DineFlow Kadıköy table 6 | 2026-10-02 18:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (138, 6, 5, NULL, '2026-10-02 18:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (138, 16, 1, NULL), (138, 20, 1, NULL), (138, 19, 2, NULL), (138, 12, 1, NULL), (138, 10, 1, NULL), (138, 3, 1, NULL), (138, 4, 2, NULL), (138, 2, 2, NULL), (138, 8, 1, NULL), (138, 9, 2, NULL), (138, 7, 1, NULL), (138, 30, 1, NULL), (138, 31, 2, NULL), (138, 26, 1, NULL), (138, 27, 2, NULL), (138, 32, 1, NULL), (138, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 138;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 138;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 138;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 138;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 138;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (138, 9, 4390.00, 'Cash', 'Completed', '2026-10-02 20:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 138;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (138, 'Pending', 'Preparing', 5, '2026-10-02 19:00:00'), (138, 'Preparing', 'Served', 5, '2026-10-02 19:27:00'), (138, 'Served', 'Closed', 9, '2026-10-02 20:14:00');
COMMIT;

-- order 145 | DineFlow Şişli table 3 | 2026-10-02 19:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (145, 22, 22, NULL, '2026-10-02 19:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (145, 11, 1, NULL), (145, 19, 1, NULL), (145, 13, 1, NULL), (145, 20, 1, NULL), (145, 1, 1, NULL), (145, 2, 2, NULL), (145, 4, 1, NULL), (145, 6, 1, NULL), (145, 30, 1, NULL), (145, 32, 1, NULL), (145, 27, 2, NULL), (145, 31, 1, NULL), (145, 26, 1, NULL), (145, 24, 1, NULL), (145, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 145;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 145;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 145;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 145;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 145;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (145, 25, 3245.00, 'Other', 'Completed', '2026-10-02 20:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 145;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (145, 'Pending', 'Preparing', 22, '2026-10-02 20:03:00'), (145, 'Preparing', 'Served', 22, '2026-10-02 20:23:00'), (145, 'Served', 'Closed', 25, '2026-10-02 20:52:00');
COMMIT;

-- order 139 | DineFlow Kadıköy table 1 | 2026-10-02 20:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (139, 1, 2, NULL, '2026-10-02 20:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (139, 15, 1, NULL), (139, 3, 1, NULL), (139, 30, 1, NULL), (139, 29, 1, NULL), (139, 27, 1, NULL), (139, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 139;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 139;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 139;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 139;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 139;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (139, 9, 910.00, 'Card', 'Completed', '2026-10-02 21:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 139;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (139, 'Pending', 'Preparing', 2, '2026-10-02 20:24:00'), (139, 'Preparing', 'Served', 2, '2026-10-02 20:38:00'), (139, 'Served', 'Closed', 9, '2026-10-02 21:47:00');
COMMIT;

-- order 143 | DineFlow Beşiktaş table 3 | 2026-10-02 20:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (143, 13, 13, NULL, '2026-10-02 20:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (143, 17, 1, NULL), (143, 13, 1, NULL), (143, 18, 1, NULL), (143, 9, 1, NULL), (143, 6, 1, NULL), (143, 26, 2, NULL), (143, 27, 1, NULL), (143, 30, 1, NULL), (143, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 143;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 143;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 143;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 143;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 143;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (143, 18, 1080.00, 'Card', 'Completed', '2026-10-02 22:15:00'), (143, 18, 1080.00, 'Cash', 'Completed', '2026-10-02 22:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 143;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (143, 'Pending', 'Preparing', 13, '2026-10-02 21:03:00'), (143, 'Preparing', 'Served', 13, '2026-10-02 21:24:00'), (143, 'Served', 'Closed', 18, '2026-10-02 22:17:00');
COMMIT;

-- order 144 | DineFlow Beşiktaş table 1 | 2026-10-02 21:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (144, 11, 14, NULL, '2026-10-02 21:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (144, 20, 1, NULL), (144, 12, 1, NULL), (144, 2, 1, NULL), (144, 27, 1, NULL), (144, 26, 1, NULL), (144, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 144;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 144;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 144;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 144;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 144;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (144, 18, 1190.00, 'Other', 'Completed', '2026-10-02 22:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 144;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (144, 'Pending', 'Preparing', 14, '2026-10-02 21:28:00'), (144, 'Preparing', 'Served', 14, '2026-10-02 21:54:00'), (144, 'Served', 'Closed', 18, '2026-10-02 23:00:00');
COMMIT;

-- order 151 | DineFlow Şişli table 6 | 2026-10-03 13:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (151, 25, 22, 6, '2026-10-03 13:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (151, 18, 1, 'No onions'), (151, 16, 1, NULL), (151, 14, 1, NULL), (151, 12, 1, NULL), (151, 15, 1, NULL), (151, 9, 1, NULL), (151, 5, 1, NULL), (151, 7, 1, NULL), (151, 27, 4, NULL), (151, 26, 3, NULL), (151, 28, 2, NULL), (151, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 151;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 151;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 151;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 151;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 151;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (151, 25, 3160.00, 'Card', 'Completed', '2026-10-03 14:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 151;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (151, 'Pending', 'Preparing', 22, '2026-10-03 13:24:00'), (151, 'Preparing', 'Served', 22, '2026-10-03 13:39:00'), (151, 'Served', 'Closed', 25, '2026-10-03 14:23:00');
COMMIT;

-- order 147 | DineFlow Kadıköy table 1 | 2026-10-03 13:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (147, 1, 4, 2, '2026-10-03 13:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (147, 11, 1, NULL), (147, 20, 1, NULL), (147, 31, 1, NULL), (147, 26, 2, NULL), (147, 28, 1, NULL), (147, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 147;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 147;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 147;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 147;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 147;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (147, 9, 542.00, 'Card', 'Completed', '2026-10-03 14:39:00'), (147, 9, 543.00, 'Card', 'Completed', '2026-10-03 14:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 147;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (147, 'Pending', 'Preparing', 4, '2026-10-03 13:48:00'), (147, 'Preparing', 'Served', 4, '2026-10-03 14:07:00'), (147, 'Served', 'Closed', 9, '2026-10-03 14:41:00');
COMMIT;

-- order 148 | DineFlow Kadıköy table 2 | 2026-10-03 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (148, 2, 3, NULL, '2026-10-03 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (148, 12, 1, 'Sauce on the side'), (148, 21, 1, NULL), (148, 7, 1, NULL), (148, 9, 1, NULL), (148, 26, 1, NULL), (148, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 148;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 148;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 148;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 148;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 148;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (148, 10, 1510.00, 'Card', 'Completed', '2026-10-03 14:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 148;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (148, 'Pending', 'Preparing', 3, '2026-10-03 13:55:00'), (148, 'Preparing', 'Served', 3, '2026-10-03 14:10:00'), (148, 'Served', 'Closed', 10, '2026-10-03 14:43:00');
COMMIT;

-- order 149 | DineFlow Kadıköy table 6 | 2026-10-03 21:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (149, 6, 2, 31, '2026-10-03 21:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (149, 13, 2, NULL), (149, 19, 1, NULL), (149, 16, 1, NULL), (149, 20, 1, NULL), (149, 7, 1, NULL), (149, 27, 3, NULL), (149, 30, 2, NULL), (149, 26, 3, NULL), (149, 31, 1, NULL), (149, 22, 1, NULL), (149, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 149;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 149;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 149;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 149;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 149;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (149, 10, 3845.00, 'Cash', 'Completed', '2026-10-03 22:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 149;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (149, 'Pending', 'Preparing', 2, '2026-10-03 21:11:00'), (149, 'Preparing', 'Served', 2, '2026-10-03 21:36:00'), (149, 'Served', 'Closed', 10, '2026-10-03 22:34:00');
COMMIT;

-- order 150 | DineFlow Kadıköy table 1 | 2026-10-03 21:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (150, 1, 5, NULL, '2026-10-03 21:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (150, 19, 1, 'Well done'), (150, 15, 1, NULL), (150, 7, 1, NULL), (150, 29, 1, NULL), (150, 32, 1, NULL), (150, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 150;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 150;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 150;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 150;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 150;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (150, 10, 1090.00, 'Cash', 'Completed', '2026-10-03 22:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 150;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (150, 'Pending', 'Preparing', 5, '2026-10-03 21:52:00'), (150, 'Preparing', 'Served', 5, '2026-10-03 22:16:00'), (150, 'Served', 'Closed', 10, '2026-10-03 22:59:00');
COMMIT;

-- order 154 | DineFlow Beşiktaş table 3 | 2026-10-04 12:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (154, 13, 13, 27, '2026-10-04 12:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (154, 20, 1, NULL), (154, 18, 1, NULL), (154, 19, 1, NULL), (154, 11, 1, NULL), (154, 31, 1, NULL), (154, 28, 1, NULL), (154, 30, 1, NULL), (154, 27, 1, NULL), (154, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 154;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 154;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 154;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 154;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 154;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (154, 17, 678.00, 'Card', 'Completed', '2026-10-04 14:14:00'), (154, 17, 678.00, 'Cash', 'Completed', '2026-10-04 14:15:00'), (154, 17, 679.00, 'Cash', 'Completed', '2026-10-04 14:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 154;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (154, 'Pending', 'Preparing', 13, '2026-10-04 13:01:00'), (154, 'Preparing', 'Served', 13, '2026-10-04 13:26:00'), (154, 'Served', 'Closed', 17, '2026-10-04 14:17:00');
COMMIT;

-- order 155 | DineFlow Şişli table 1 | 2026-10-04 17:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (155, 20, 21, NULL, '2026-10-04 17:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (155, 20, 1, NULL), (155, 3, 1, NULL), (155, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 155;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 155;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 155;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 155;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 155;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (155, 25, 670.00, 'Card', 'Completed', '2026-10-04 18:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 155;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (155, 'Pending', 'Preparing', 21, '2026-10-04 17:31:00'), (155, 'Preparing', 'Served', 21, '2026-10-04 17:54:00'), (155, 'Served', 'Closed', 25, '2026-10-04 18:33:00');
COMMIT;

-- order 152 | DineFlow Kadıköy table 1 | 2026-10-04 19:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (152, 1, 2, NULL, '2026-10-04 19:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (152, 19, 1, NULL), (152, 1, 1, NULL), (152, 7, 1, NULL), (152, 26, 1, NULL), (152, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 152;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 152;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 152;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 152;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 152;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (152, 9, 990.00, 'Card', 'Completed', '2026-10-04 20:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 152;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (152, 'Pending', 'Preparing', 2, '2026-10-04 19:14:00'), (152, 'Preparing', 'Served', 2, '2026-10-04 19:39:00'), (152, 'Served', 'Closed', 9, '2026-10-04 20:14:00');
COMMIT;

-- order 156 | DineFlow Şişli table 3 | 2026-10-04 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (156, 22, 21, 12, '2026-10-04 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (156, 21, 1, NULL), (156, 11, 1, NULL), (156, 13, 1, NULL), (156, 5, 1, NULL), (156, 27, 2, NULL), (156, 31, 2, NULL), (156, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 156;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 156;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 156;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 156;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 156;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (156, 25, 2060.00, 'Card', 'Completed', '2026-10-04 21:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 156;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (156, 'Pending', 'Preparing', 21, '2026-10-04 19:53:00'), (156, 'Preparing', 'Served', 21, '2026-10-04 20:21:00'), (156, 'Served', 'Closed', 25, '2026-10-04 21:21:00');
COMMIT;

-- order 153 | DineFlow Kadıköy table 2 | 2026-10-04 20:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (153, 2, 3, NULL, '2026-10-04 20:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (153, 13, 1, NULL), (153, 2, 1, NULL), (153, 6, 1, NULL), (153, 28, 1, NULL), (153, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 153;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 153;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 153;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 153;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 153;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (153, 9, 1020.00, 'Cash', 'Completed', '2026-10-04 21:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 153;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (153, 'Pending', 'Preparing', 3, '2026-10-04 20:10:00'), (153, 'Preparing', 'Served', 3, '2026-10-04 20:37:00'), (153, 'Served', 'Closed', 9, '2026-10-04 21:29:00');
COMMIT;

-- order 157 | DineFlow Kadıköy table 1 | 2026-10-05 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (157, 1, 3, NULL, '2026-10-05 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (157, 20, 1, NULL), (157, 11, 1, NULL), (157, 3, 1, NULL), (157, 5, 1, NULL), (157, 28, 2, NULL), (157, 27, 1, NULL), (157, 30, 1, NULL), (157, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 157;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 157;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 157;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 157;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 157;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (157, 10, 1660.00, 'Card', 'Completed', '2026-10-05 15:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 157;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (157, 'Pending', 'Preparing', 3, '2026-10-05 13:56:00'), (157, 'Preparing', 'Served', 3, '2026-10-05 14:27:00'), (157, 'Served', 'Closed', 10, '2026-10-05 15:36:00');
COMMIT;

-- order 161 | DineFlow Beşiktaş table 1 | 2026-10-05 18:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (161, 11, 13, 22, '2026-10-05 18:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (161, 14, 1, 'Extra spicy'), (161, 20, 1, NULL), (161, 2, 1, NULL), (161, 3, 1, NULL), (161, 8, 1, NULL), (161, 26, 2, NULL), (161, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 161;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 161;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 161;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 161;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 161;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (161, 18, 1305.00, 'Card', 'Failed', '2026-10-05 18:53:00'), (161, 18, 1305.00, 'Cash', 'Completed', '2026-10-05 18:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 161;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (161, 'Pending', 'Preparing', 13, '2026-10-05 18:07:00'), (161, 'Preparing', 'Served', 13, '2026-10-05 18:28:00'), (161, 'Served', 'Closed', 18, '2026-10-05 18:55:00');
COMMIT;

-- order 158 | DineFlow Kadıköy table 3 | 2026-10-05 18:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (158, 3, 5, NULL, '2026-10-05 18:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (158, 14, 1, NULL), (158, 13, 1, NULL), (158, 17, 1, NULL), (158, 4, 1, NULL), (158, 1, 1, NULL), (158, 8, 1, NULL), (158, 31, 2, NULL), (158, 26, 2, NULL), (158, 29, 1, NULL), (158, 27, 1, NULL), (158, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 158;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 158;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 158;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 158;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 158;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (158, 9, 2120.00, 'Card', 'Completed', '2026-10-05 19:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 158;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (158, 'Pending', 'Preparing', 5, '2026-10-05 18:46:00'), (158, 'Preparing', 'Served', 5, '2026-10-05 19:11:00'), (158, 'Served', 'Closed', 9, '2026-10-05 19:48:00');
COMMIT;

-- order 162 | DineFlow Beşiktaş table 3 | 2026-10-05 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (162, 13, 13, 42, '2026-10-05 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (162, 14, 1, NULL), (162, 21, 1, 'Sauce on the side'), (162, 19, 2, NULL), (162, 32, 1, NULL), (162, 26, 1, NULL), (162, 28, 2, NULL), (162, 31, 1, NULL), (162, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 162;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 162;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 162;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 162;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 162;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (162, 18, 711.00, 'Card', 'Completed', '2026-10-05 20:26:00'), (162, 18, 711.00, 'Card', 'Completed', '2026-10-05 20:27:00'), (162, 18, 713.00, 'Card', 'Completed', '2026-10-05 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 162;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (162, 'Pending', 'Preparing', 13, '2026-10-05 18:57:00'), (162, 'Preparing', 'Served', 13, '2026-10-05 19:24:00'), (162, 'Served', 'Closed', 18, '2026-10-05 20:29:00');
COMMIT;

-- order 159 | DineFlow Kadıköy table 1 | 2026-10-05 19:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (159, 1, 2, NULL, '2026-10-05 19:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (159, 10, 1, NULL), (159, 1, 1, NULL), (159, 7, 1, NULL), (159, 31, 1, NULL), (159, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 159;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 159;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 159;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 159;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 159;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (159, 10, 925.00, 'Card', 'Completed', '2026-10-05 20:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 159;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (159, 'Pending', 'Preparing', 2, '2026-10-05 19:11:00'), (159, 'Preparing', 'Served', 2, '2026-10-05 19:39:00'), (159, 'Served', 'Closed', 10, '2026-10-05 20:26:00');
COMMIT;

-- order 163 | DineFlow Şişli table 1 | 2026-10-05 19:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (163, 20, 22, NULL, '2026-10-05 19:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (163, 20, 1, NULL), (163, 2, 2, NULL), (163, 5, 1, NULL), (163, 27, 1, NULL), (163, 31, 1, NULL), (163, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 163;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 163;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 163;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 163;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 163;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (163, 25, 1495.00, 'Card', 'Completed', '2026-10-05 20:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 163;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (163, 'Pending', 'Preparing', 22, '2026-10-05 19:11:00'), (163, 'Preparing', 'Served', 22, '2026-10-05 19:38:00'), (163, 'Served', 'Closed', 25, '2026-10-05 20:28:00');
COMMIT;

-- order 160 | DineFlow Kadıköy table 3 | 2026-10-05 21:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (160, 3, 4, 34, '2026-10-05 21:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (160, 18, 1, NULL), (160, 21, 1, NULL), (160, 13, 2, NULL), (160, 1, 1, NULL), (160, 8, 1, NULL), (160, 7, 1, NULL), (160, 5, 1, NULL), (160, 28, 2, NULL), (160, 31, 1, NULL), (160, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 160;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 160;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 160;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 160;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 160;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (160, 10, 3205.00, 'Cash', 'Completed', '2026-10-05 22:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 160;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (160, 'Pending', 'Preparing', 4, '2026-10-05 21:06:00'), (160, 'Preparing', 'Served', 4, '2026-10-05 21:20:00'), (160, 'Served', 'Closed', 10, '2026-10-05 22:05:00');
COMMIT;

-- order 169 | DineFlow Ankara Kızılay table 1 | 2026-10-06 12:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (169, 28, 28, 28, '2026-10-06 12:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (169, 13, 1, NULL), (169, 10, 1, NULL), (169, 6, 1, NULL), (169, 5, 1, NULL), (169, 26, 1, NULL), (169, 28, 1, NULL), (169, 31, 1, NULL), (169, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 169;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 169;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 169;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 169;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 169;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (169, 30, 762.00, 'Card', 'Completed', '2026-10-06 13:34:00'), (169, 30, 763.00, 'Card', 'Completed', '2026-10-06 13:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 169;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (169, 'Pending', 'Preparing', 28, '2026-10-06 12:08:00'), (169, 'Preparing', 'Served', 28, '2026-10-06 12:31:00'), (169, 'Served', 'Closed', 30, '2026-10-06 13:36:00');
COMMIT;

-- order 164 | DineFlow Kadıköy table 3 | 2026-10-06 12:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (164, 3, 2, NULL, '2026-10-06 12:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (164, 17, 1, NULL), (164, 13, 1, NULL), (164, 27, 1, NULL), (164, 32, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 164;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 164;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 164;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 164;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 164;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (164, 9, 1250.00, 'Card', 'Completed', '2026-10-06 14:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 164;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (164, 'Pending', 'Preparing', 2, '2026-10-06 12:40:00'), (164, 'Preparing', 'Served', 2, '2026-10-06 13:10:00'), (164, 'Served', 'Closed', 9, '2026-10-06 14:12:00');
COMMIT;

-- order 168 | DineFlow Beşiktaş table 1 | 2026-10-06 16:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (168, 11, 13, 1, '2026-10-06 16:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (168, 18, 1, NULL), (168, 19, 1, NULL), (168, 9, 1, NULL), (168, 28, 1, NULL), (168, 26, 1, NULL), (168, 31, 1, NULL), (168, 27, 1, NULL), (168, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 168;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 168;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 168;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 168;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 168;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (168, 18, 1425.00, 'Cash', 'Completed', '2026-10-06 17:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 168;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (168, 'Pending', 'Preparing', 13, '2026-10-06 16:11:00'), (168, 'Preparing', 'Served', 13, '2026-10-06 16:36:00'), (168, 'Served', 'Closed', 18, '2026-10-06 17:31:00');
COMMIT;

-- order 165 | DineFlow Kadıköy table 1 | 2026-10-06 19:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (165, 1, 2, NULL, '2026-10-06 19:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (165, 17, 1, NULL), (165, 1, 1, NULL), (165, 5, 1, NULL), (165, 26, 1, NULL), (165, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 165;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 165;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 165;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 165;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 165;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (165, 10, 960.00, 'Card', 'Completed', '2026-10-06 20:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 165;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (165, 'Pending', 'Preparing', 2, '2026-10-06 19:39:00'), (165, 'Preparing', 'Served', 2, '2026-10-06 19:53:00'), (165, 'Served', 'Closed', 10, '2026-10-06 20:56:00');
COMMIT;

-- order 166 | DineFlow Kadıköy table 6 | 2026-10-06 20:20 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (166, 6, 5, NULL, '2026-10-06 20:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (166, 15, 1, NULL), (166, 16, 2, NULL), (166, 17, 2, NULL), (166, 4, 1, NULL), (166, 9, 2, NULL), (166, 28, 2, NULL), (166, 27, 3, NULL), (166, 32, 1, NULL), (166, 31, 1, NULL), (166, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 166;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (166, 'Pending', 'Cancelled', 5, '2026-10-06 20:24:00');
COMMIT;

-- order 167 | DineFlow Kadıköy table 6 | 2026-10-06 21:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (167, 6, 5, NULL, '2026-10-06 21:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (167, 16, 1, NULL), (167, 18, 1, NULL), (167, 19, 1, NULL), (167, 13, 1, NULL), (167, 26, 4, NULL), (167, 29, 1, NULL), (167, 32, 2, NULL), (167, 27, 2, NULL), (167, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 167;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 167;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 167;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 167;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 167;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (167, 9, 2520.00, 'Cash', 'Completed', '2026-10-06 22:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 167;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (167, 'Pending', 'Preparing', 5, '2026-10-06 21:25:00'), (167, 'Preparing', 'Served', 5, '2026-10-06 21:49:00'), (167, 'Served', 'Closed', 9, '2026-10-06 22:47:00');
COMMIT;

-- order 170 | DineFlow Kadıköy table 1 | 2026-10-07 14:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (170, 1, 3, NULL, '2026-10-07 14:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (170, 20, 1, NULL), (170, 1, 1, NULL), (170, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 170;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 170;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 170;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 170;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 170;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (170, 9, 315.00, 'Card', 'Completed', '2026-10-07 16:16:00'), (170, 9, 315.00, 'Cash', 'Completed', '2026-10-07 16:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 170;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (170, 'Pending', 'Preparing', 3, '2026-10-07 14:41:00'), (170, 'Preparing', 'Served', 3, '2026-10-07 15:11:00'), (170, 'Served', 'Closed', 9, '2026-10-07 16:18:00');
COMMIT;

-- order 171 | DineFlow Kadıköy table 1 | 2026-10-07 18:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (171, 1, 4, 29, '2026-10-07 18:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (171, 12, 1, NULL), (171, 5, 1, NULL), (171, 9, 1, NULL), (171, 27, 1, NULL), (171, 26, 1, NULL), (171, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 171;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 171;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 171;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 171;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 171;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (171, 9, 1290.00, 'Card', 'Completed', '2026-10-07 19:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 171;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (171, 'Pending', 'Preparing', 4, '2026-10-07 18:56:00'), (171, 'Preparing', 'Served', 4, '2026-10-07 19:15:00'), (171, 'Served', 'Closed', 9, '2026-10-07 19:55:00');
COMMIT;

-- order 173 | DineFlow Şişli table 1 | 2026-10-07 18:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (173, 20, 22, 17, '2026-10-07 18:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (173, 11, 1, NULL), (173, 2, 2, NULL), (173, 8, 1, NULL), (173, 31, 1, NULL), (173, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 173;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 173;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 173;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 173;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 173;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (173, 25, 935.00, 'Card', 'Completed', '2026-10-07 20:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 173;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (173, 'Pending', 'Preparing', 22, '2026-10-07 18:54:00'), (173, 'Preparing', 'Served', 22, '2026-10-07 19:16:00'), (173, 'Served', 'Closed', 25, '2026-10-07 20:18:00');
COMMIT;

-- order 172 | DineFlow Beşiktaş table 1 | 2026-10-07 20:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (172, 11, 13, NULL, '2026-10-07 20:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (172, 21, 1, NULL), (172, 4, 1, NULL), (172, 31, 1, NULL), (172, 28, 1, NULL), (172, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 172;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 172;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 172;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 172;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 172;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (172, 18, 1185.00, 'Cash', 'Completed', '2026-10-07 22:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 172;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (172, 'Pending', 'Preparing', 13, '2026-10-07 20:53:00'), (172, 'Preparing', 'Served', 13, '2026-10-07 21:12:00'), (172, 'Served', 'Closed', 18, '2026-10-07 22:01:00');
COMMIT;

-- order 176 | DineFlow Şişli table 1 | 2026-10-08 12:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (176, 20, 20, NULL, '2026-10-08 12:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (176, 17, 1, NULL), (176, 16, 1, NULL), (176, 27, 1, NULL), (176, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 176;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 176;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 176;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 176;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 176;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (176, 25, 1110.00, 'Card', 'Completed', '2026-10-08 13:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 176;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (176, 'Pending', 'Preparing', 20, '2026-10-08 12:29:00'), (176, 'Preparing', 'Served', 20, '2026-10-08 12:50:00'), (176, 'Served', 'Closed', 25, '2026-10-08 13:53:00');
COMMIT;

-- order 174 | DineFlow Kadıköy table 3 | 2026-10-08 17:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (174, 3, 3, NULL, '2026-10-08 17:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (174, 12, 1, NULL), (174, 10, 1, NULL), (174, 17, 1, NULL), (174, 30, 3, NULL), (174, 26, 1, NULL), (174, 29, 1, NULL), (174, 27, 1, NULL), (174, 22, 1, NULL), (174, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 174;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 174;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 174;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 174;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 174;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (174, 9, 770.00, 'Card', 'Completed', '2026-10-08 19:00:00'), (174, 9, 770.00, 'Card', 'Completed', '2026-10-08 19:01:00'), (174, 9, 770.00, 'Cash', 'Completed', '2026-10-08 19:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 174;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (174, 'Pending', 'Preparing', 3, '2026-10-08 17:55:00'), (174, 'Preparing', 'Served', 3, '2026-10-08 18:21:00'), (174, 'Served', 'Closed', 9, '2026-10-08 19:03:00');
COMMIT;

-- order 177 | DineFlow Şişli table 1 | 2026-10-08 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (177, 20, 20, NULL, '2026-10-08 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (177, 15, 1, NULL), (177, 19, 1, NULL), (177, 2, 1, NULL), (177, 1, 1, NULL), (177, 6, 1, NULL), (177, 5, 1, NULL), (177, 27, 1, NULL), (177, 31, 1, NULL), (177, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 177;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 177;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 177;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 177;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 177;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (177, 25, 1475.00, 'Card', 'Completed', '2026-10-08 21:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 177;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (177, 'Pending', 'Preparing', 20, '2026-10-08 20:11:00'), (177, 'Preparing', 'Served', 20, '2026-10-08 20:25:00'), (177, 'Served', 'Closed', 25, '2026-10-08 21:11:00');
COMMIT;

-- order 175 | DineFlow Beşiktaş table 1 | 2026-10-08 20:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (175, 11, 14, NULL, '2026-10-08 20:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (175, 20, 1, NULL), (175, 5, 1, NULL), (175, 32, 1, NULL), (175, 26, 1, NULL), (175, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 175;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 175;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 175;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 175;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 175;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (175, 18, 415.00, 'Card', 'Completed', '2026-10-08 21:00:00'), (175, 18, 415.00, 'Card', 'Completed', '2026-10-08 21:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 175;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (175, 'Pending', 'Preparing', 14, '2026-10-08 20:15:00'), (175, 'Preparing', 'Served', 14, '2026-10-08 20:36:00'), (175, 'Served', 'Closed', 18, '2026-10-08 21:02:00');
COMMIT;

-- order 178 | DineFlow Ankara Kızılay table 1 | 2026-10-08 21:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (178, 28, 28, 33, '2026-10-08 21:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (178, 11, 1, NULL), (178, 1, 1, NULL), (178, 5, 1, NULL), (178, 26, 1, NULL), (178, 30, 1, NULL), (178, 28, 2, NULL), (178, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 178;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 178;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 178;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 178;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 178;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (178, 30, 1140.00, 'Card', 'Completed', '2026-10-08 22:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 178;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (178, 'Pending', 'Preparing', 28, '2026-10-08 21:06:00'), (178, 'Preparing', 'Served', 28, '2026-10-08 21:29:00'), (178, 'Served', 'Closed', 30, '2026-10-08 22:28:00');
COMMIT;

-- order 184 | DineFlow Beşiktaş table 3 | 2026-10-09 11:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (184, 13, 13, NULL, '2026-10-09 11:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (184, 20, 1, NULL), (184, 10, 1, NULL), (184, 17, 1, 'Sauce on the side'), (184, 1, 2, NULL), (184, 27, 1, NULL), (184, 32, 1, NULL), (184, 29, 2, NULL), (184, 26, 1, NULL), (184, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 184;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 184;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 184;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 184;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 184;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (184, 17, 2035.00, 'Card', 'Completed', '2026-10-09 12:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 184;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (184, 'Pending', 'Preparing', 13, '2026-10-09 11:19:00'), (184, 'Preparing', 'Served', 13, '2026-10-09 11:45:00'), (184, 'Served', 'Closed', 17, '2026-10-09 12:23:00');
COMMIT;

-- order 179 | DineFlow Kadıköy table 3 | 2026-10-09 13:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (179, 3, 2, NULL, '2026-10-09 13:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (179, 15, 1, NULL), (179, 17, 1, NULL), (179, 1, 1, NULL), (179, 2, 1, NULL), (179, 7, 1, NULL), (179, 30, 2, NULL), (179, 32, 1, NULL), (179, 26, 1, NULL), (179, 28, 1, NULL), (179, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 179;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 179;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 179;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 179;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 179;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (179, 10, 1860.00, 'Other', 'Completed', '2026-10-09 14:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 179;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (179, 'Pending', 'Preparing', 2, '2026-10-09 13:54:00'), (179, 'Preparing', 'Served', 2, '2026-10-09 14:09:00'), (179, 'Served', 'Closed', 10, '2026-10-09 14:56:00');
COMMIT;

-- order 185 | DineFlow Beşiktaş table 1 | 2026-10-09 14:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (185, 11, 14, NULL, '2026-10-09 14:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (185, 19, 1, NULL), (185, 13, 1, NULL), (185, 1, 1, NULL), (185, 6, 1, NULL), (185, 31, 2, NULL), (185, 27, 1, NULL), (185, 24, 1, NULL), (185, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 185;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 185;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 185;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 185;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 185;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (185, 17, 1740.00, 'Card', 'Completed', '2026-10-09 15:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 185;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (185, 'Pending', 'Preparing', 14, '2026-10-09 14:08:00'), (185, 'Preparing', 'Served', 14, '2026-10-09 14:36:00'), (185, 'Served', 'Closed', 17, '2026-10-09 15:15:00');
COMMIT;

-- order 190 | DineFlow Ankara Kızılay table 6 | 2026-10-09 14:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (190, 33, 28, NULL, '2026-10-09 14:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (190, 10, 2, NULL), (190, 11, 1, NULL), (190, 16, 1, 'Extra spicy'), (190, 17, 1, 'No tomatoes'), (190, 18, 1, NULL), (190, 26, 2, NULL), (190, 28, 1, NULL), (190, 27, 2, NULL), (190, 32, 2, NULL), (190, 31, 1, NULL), (190, 23, 3, NULL), (190, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 190;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 190;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 190;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 190;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 190;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (190, 30, 1471.00, 'Cash', 'Completed', '2026-10-09 16:01:00'), (190, 30, 1471.00, 'Cash', 'Completed', '2026-10-09 16:02:00'), (190, 30, 1473.00, 'Cash', 'Completed', '2026-10-09 16:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 190;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (190, 'Pending', 'Preparing', 28, '2026-10-09 14:56:00'), (190, 'Preparing', 'Served', 28, '2026-10-09 15:16:00'), (190, 'Served', 'Closed', 30, '2026-10-09 16:04:00');
COMMIT;

-- order 181 | DineFlow Kadıköy table 4 | 2026-10-09 16:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (181, 4, 4, 11, '2026-10-09 16:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (181, 11, 1, NULL), (181, 12, 1, NULL), (181, 13, 1, NULL), (181, 21, 1, NULL), (181, 2, 1, NULL), (181, 1, 1, NULL), (181, 9, 3, NULL), (181, 26, 1, NULL), (181, 32, 1, NULL), (181, 28, 3, NULL), (181, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 181;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 181;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 181;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 181;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 181;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (181, 9, 1505.00, 'Card', 'Completed', '2026-10-09 17:34:00'), (181, 9, 1505.00, 'Cash', 'Completed', '2026-10-09 17:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 181;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (181, 'Pending', 'Preparing', 4, '2026-10-09 16:06:00'), (181, 'Preparing', 'Served', 4, '2026-10-09 16:29:00'), (181, 'Served', 'Closed', 9, '2026-10-09 17:36:00');
COMMIT;

-- order 180 | DineFlow Kadıköy table 3 | 2026-10-09 16:53 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (180, 3, 2, NULL, '2026-10-09 16:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (180, 21, 1, NULL), (180, 20, 1, NULL), (180, 15, 1, NULL), (180, 9, 1, NULL), (180, 28, 3, NULL), (180, 32, 1, NULL), (180, 27, 1, NULL), (180, 26, 2, NULL), (180, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 180;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (180, 'Pending', 'Cancelled', 2, '2026-10-09 16:57:00');
COMMIT;

-- order 186 | DineFlow Beşiktaş table 1 | 2026-10-09 17:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (186, 11, 14, NULL, '2026-10-09 17:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (186, 13, 1, NULL), (186, 16, 1, NULL), (186, 28, 2, NULL), (186, 26, 1, NULL), (186, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 186;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 186;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 186;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 186;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 186;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (186, 18, 1300.00, 'Cash', 'Completed', '2026-10-09 18:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 186;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (186, 'Pending', 'Preparing', 14, '2026-10-09 17:23:00'), (186, 'Preparing', 'Served', 14, '2026-10-09 17:45:00'), (186, 'Served', 'Closed', 18, '2026-10-09 18:36:00');
COMMIT;

-- order 191 | DineFlow Ankara Kızılay table 3 | 2026-10-09 17:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (191, 30, 28, NULL, '2026-10-09 17:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (191, 15, 1, NULL), (191, 10, 1, NULL), (191, 21, 1, NULL), (191, 2, 2, NULL), (191, 1, 1, NULL), (191, 5, 1, NULL), (191, 8, 1, NULL), (191, 26, 3, NULL), (191, 28, 1, NULL), (191, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 191;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 191;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 191;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 191;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 191;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (191, 30, 1350.00, 'Cash', 'Completed', '2026-10-09 18:39:00'), (191, 30, 1350.00, 'Card', 'Completed', '2026-10-09 18:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 191;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (191, 'Pending', 'Preparing', 28, '2026-10-09 17:39:00'), (191, 'Preparing', 'Served', 28, '2026-10-09 18:03:00'), (191, 'Served', 'Closed', 30, '2026-10-09 18:41:00');
COMMIT;

-- order 183 | DineFlow Kadıköy table 1 | 2026-10-09 20:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (183, 1, 4, NULL, '2026-10-09 20:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (183, 16, 1, NULL), (183, 1, 1, NULL), (183, 7, 1, NULL), (183, 5, 1, NULL), (183, 26, 1, NULL), (183, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 183;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 183;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 183;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 183;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 183;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (183, 10, 1070.00, 'Card', 'Completed', '2026-10-09 21:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 183;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (183, 'Pending', 'Preparing', 4, '2026-10-09 20:29:00'), (183, 'Preparing', 'Served', 4, '2026-10-09 20:49:00'), (183, 'Served', 'Closed', 10, '2026-10-09 21:37:00');
COMMIT;

-- order 188 | DineFlow Beşiktaş table 3 | 2026-10-09 20:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (188, 13, 14, NULL, '2026-10-09 20:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (188, 12, 1, NULL), (188, 19, 1, NULL), (188, 10, 1, NULL), (188, 11, 1, NULL), (188, 26, 3, NULL), (188, 28, 1, NULL), (188, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 188;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 188;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 188;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 188;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 188;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (188, 17, 1880.00, 'Card', 'Completed', '2026-10-09 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 188;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (188, 'Pending', 'Preparing', 14, '2026-10-09 20:43:00'), (188, 'Preparing', 'Served', 14, '2026-10-09 20:56:00'), (188, 'Served', 'Closed', 17, '2026-10-09 21:46:00');
COMMIT;

-- order 187 | DineFlow Beşiktaş table 1 | 2026-10-09 20:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (187, 11, 14, NULL, '2026-10-09 20:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (187, 13, 1, NULL), (187, 16, 1, NULL), (187, 5, 1, NULL), (187, 7, 1, NULL), (187, 27, 1, NULL), (187, 28, 2, NULL), (187, 26, 1, NULL), (187, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 187;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 187;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 187;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 187;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 187;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (187, 17, 2050.00, 'Cash', 'Completed', '2026-10-09 22:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 187;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (187, 'Pending', 'Preparing', 14, '2026-10-09 20:49:00'), (187, 'Preparing', 'Served', 14, '2026-10-09 21:06:00'), (187, 'Served', 'Closed', 17, '2026-10-09 22:13:00');
COMMIT;

-- order 189 | DineFlow Şişli table 3 | 2026-10-09 20:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (189, 22, 21, NULL, '2026-10-09 20:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (189, 15, 1, NULL), (189, 11, 1, NULL), (189, 21, 1, NULL), (189, 2, 1, NULL), (189, 4, 1, NULL), (189, 5, 1, NULL), (189, 9, 1, NULL), (189, 26, 1, NULL), (189, 29, 2, NULL), (189, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 189;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 189;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 189;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 189;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 189;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (189, 25, 2260.00, 'Card', 'Failed', '2026-10-09 22:16:00'), (189, 25, 2260.00, 'Cash', 'Completed', '2026-10-09 22:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 189;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (189, 'Pending', 'Preparing', 21, '2026-10-09 20:48:00'), (189, 'Preparing', 'Served', 21, '2026-10-09 21:09:00'), (189, 'Served', 'Closed', 25, '2026-10-09 22:18:00');
COMMIT;

-- order 182 | DineFlow Kadıköy table 3 | 2026-10-09 20:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (182, 3, 4, NULL, '2026-10-09 20:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (182, 16, 2, NULL), (182, 11, 1, NULL), (182, 10, 1, NULL), (182, 9, 1, NULL), (182, 29, 1, NULL), (182, 28, 1, NULL), (182, 31, 1, NULL), (182, 32, 1, NULL), (182, 26, 1, NULL), (182, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 182;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 182;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 182;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 182;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 182;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (182, 10, 1187.00, 'Card', 'Completed', '2026-10-09 22:05:00'), (182, 10, 1188.00, 'Card', 'Completed', '2026-10-09 22:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 182;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (182, 'Pending', 'Preparing', 4, '2026-10-09 20:57:00'), (182, 'Preparing', 'Served', 4, '2026-10-09 21:19:00'), (182, 'Served', 'Closed', 10, '2026-10-09 22:07:00');
COMMIT;

-- order 200 | DineFlow Beşiktaş table 3 | 2026-10-10 13:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (200, 13, 14, NULL, '2026-10-10 13:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (200, 20, 1, NULL), (200, 14, 1, NULL), (200, 10, 1, NULL), (200, 13, 1, 'Sauce on the side'), (200, 3, 2, NULL), (200, 1, 1, NULL), (200, 9, 1, NULL), (200, 6, 2, NULL), (200, 32, 2, NULL), (200, 31, 1, NULL), (200, 26, 1, NULL), (200, 27, 2, NULL), (200, 22, 1, NULL), (200, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 200;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 200;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 200;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 200;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 200;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (200, 17, 3585.00, 'Card', 'Completed', '2026-10-10 14:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 200;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (200, 'Pending', 'Preparing', 14, '2026-10-10 13:07:00'), (200, 'Preparing', 'Served', 14, '2026-10-10 13:34:00'), (200, 'Served', 'Closed', 17, '2026-10-10 14:42:00');
COMMIT;

-- order 193 | DineFlow Kadıköy table 1 | 2026-10-10 13:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (193, 1, 3, 18, '2026-10-10 13:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (193, 18, 1, NULL), (193, 10, 1, NULL), (193, 3, 1, NULL), (193, 5, 1, NULL), (193, 7, 1, NULL), (193, 26, 2, NULL), (193, 32, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 193;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 193;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 193;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 193;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 193;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (193, 9, 895.00, 'Card', 'Completed', '2026-10-10 14:59:00'), (193, 9, 895.00, 'Card', 'Completed', '2026-10-10 15:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 193;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (193, 'Pending', 'Preparing', 3, '2026-10-10 13:39:00'), (193, 'Preparing', 'Served', 3, '2026-10-10 14:06:00'), (193, 'Served', 'Closed', 9, '2026-10-10 15:01:00');
COMMIT;

-- order 192 | DineFlow Kadıköy table 6 | 2026-10-10 13:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (192, 6, 5, NULL, '2026-10-10 13:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (192, 14, 1, NULL), (192, 18, 1, NULL), (192, 16, 1, NULL), (192, 12, 1, NULL), (192, 10, 1, NULL), (192, 31, 2, NULL), (192, 30, 1, NULL), (192, 28, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 192;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 192;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 192;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 192;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 192;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (192, 9, 843.00, 'Cash', 'Completed', '2026-10-10 15:00:00'), (192, 9, 843.00, 'Card', 'Completed', '2026-10-10 15:01:00'), (192, 9, 844.00, 'Card', 'Completed', '2026-10-10 15:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 192;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (192, 'Pending', 'Preparing', 5, '2026-10-10 13:46:00'), (192, 'Preparing', 'Served', 5, '2026-10-10 14:10:00'), (192, 'Served', 'Closed', 9, '2026-10-10 15:03:00');
COMMIT;

-- order 206 | DineFlow Şişli table 3 | 2026-10-10 14:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (206, 22, 22, NULL, '2026-10-10 14:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (206, 13, 1, NULL), (206, 16, 1, NULL), (206, 19, 1, NULL), (206, 1, 2, NULL), (206, 7, 1, NULL), (206, 31, 1, NULL), (206, 30, 2, NULL), (206, 29, 1, NULL), (206, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 206;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 206;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 206;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 206;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 206;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (206, 25, 2305.00, 'Cash', 'Completed', '2026-10-10 14:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 206;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (206, 'Pending', 'Preparing', 22, '2026-10-10 14:12:00'), (206, 'Preparing', 'Served', 22, '2026-10-10 14:30:00'), (206, 'Served', 'Closed', 25, '2026-10-10 14:56:00');
COMMIT;

-- order 202 | DineFlow Beşiktaş table 1 | 2026-10-10 14:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (202, 11, 13, 32, '2026-10-10 14:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (202, 16, 1, NULL), (202, 15, 1, 'Sauce on the side'), (202, 1, 1, NULL), (202, 2, 1, NULL), (202, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 202;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 202;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 202;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 202;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 202;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (202, 17, 1280.00, 'Card', 'Completed', '2026-10-10 15:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 202;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (202, 'Pending', 'Preparing', 13, '2026-10-10 14:21:00'), (202, 'Preparing', 'Served', 13, '2026-10-10 14:45:00'), (202, 'Served', 'Closed', 17, '2026-10-10 15:38:00');
COMMIT;

-- order 201 | DineFlow Beşiktaş table 4 | 2026-10-10 14:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (201, 14, 12, 31, '2026-10-10 14:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (201, 13, 1, NULL), (201, 12, 1, NULL), (201, 15, 1, NULL), (201, 4, 1, NULL), (201, 1, 2, NULL), (201, 8, 1, NULL), (201, 28, 1, NULL), (201, 29, 1, NULL), (201, 26, 1, NULL), (201, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 201;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 201;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 201;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 201;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 201;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (201, 17, 2040.00, 'Card', 'Completed', '2026-10-10 15:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 201;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (201, 'Pending', 'Preparing', 12, '2026-10-10 14:45:00'), (201, 'Preparing', 'Served', 12, '2026-10-10 15:07:00'), (201, 'Served', 'Closed', 17, '2026-10-10 15:42:00');
COMMIT;

-- order 194 | DineFlow Kadıköy table 1 | 2026-10-10 17:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (194, 1, 3, 32, '2026-10-10 17:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (194, 18, 1, NULL), (194, 16, 1, NULL), (194, 3, 1, NULL), (194, 2, 1, NULL), (194, 27, 1, NULL), (194, 32, 1, NULL), (194, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 194;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 194;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 194;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 194;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 194;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (194, 10, 1550.00, 'Card', 'Completed', '2026-10-10 18:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 194;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (194, 'Pending', 'Preparing', 3, '2026-10-10 17:32:00'), (194, 'Preparing', 'Served', 3, '2026-10-10 17:49:00'), (194, 'Served', 'Closed', 10, '2026-10-10 18:25:00');
COMMIT;

-- order 207 | DineFlow Şişli table 1 | 2026-10-10 19:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (207, 20, 22, NULL, '2026-10-10 19:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (207, 13, 1, NULL), (207, 1, 1, NULL), (207, 5, 1, NULL), (207, 28, 1, NULL), (207, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 207;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 207;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 207;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 207;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 207;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (207, 25, 920.00, 'Card', 'Completed', '2026-10-10 20:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 207;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (207, 'Pending', 'Preparing', 22, '2026-10-10 19:11:00'), (207, 'Preparing', 'Served', 22, '2026-10-10 19:35:00'), (207, 'Served', 'Closed', 25, '2026-10-10 20:36:00');
COMMIT;

-- order 196 | DineFlow Kadıköy table 4 | 2026-10-10 19:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (196, 4, 5, NULL, '2026-10-10 19:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (196, 13, 1, NULL), (196, 19, 1, NULL), (196, 11, 1, NULL), (196, 16, 1, 'Extra spicy'), (196, 1, 1, NULL), (196, 4, 1, NULL), (196, 31, 1, NULL), (196, 26, 1, NULL), (196, 30, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 196;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 196;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 196;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 196;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 196;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (196, 9, 2405.00, 'Cash', 'Completed', '2026-10-10 20:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 196;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (196, 'Pending', 'Preparing', 5, '2026-10-10 19:18:00'), (196, 'Preparing', 'Served', 5, '2026-10-10 19:40:00'), (196, 'Served', 'Closed', 9, '2026-10-10 20:07:00');
COMMIT;

-- order 195 | DineFlow Kadıköy table 3 | 2026-10-10 19:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (195, 3, 2, NULL, '2026-10-10 19:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (195, 17, 1, NULL), (195, 20, 1, NULL), (195, 13, 1, NULL), (195, 1, 1, NULL), (195, 27, 2, NULL), (195, 28, 1, NULL), (195, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 195;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 195;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 195;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 195;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 195;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (195, 10, 690.00, 'Card', 'Completed', '2026-10-10 20:10:00'), (195, 10, 690.00, 'Cash', 'Completed', '2026-10-10 20:11:00'), (195, 10, 690.00, 'Other', 'Completed', '2026-10-10 20:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 195;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (195, 'Pending', 'Preparing', 2, '2026-10-10 19:25:00'), (195, 'Preparing', 'Served', 2, '2026-10-10 19:42:00'), (195, 'Served', 'Closed', 10, '2026-10-10 20:13:00');
COMMIT;

-- order 204 | DineFlow Beşiktaş table 3 | 2026-10-10 20:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (204, 13, 13, 34, '2026-10-10 20:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (204, 10, 1, 'Extra spicy'), (204, 17, 1, NULL), (204, 13, 1, NULL), (204, 20, 1, NULL), (204, 27, 1, NULL), (204, 32, 1, NULL), (204, 28, 1, NULL), (204, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 204;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 204;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 204;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 204;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 204;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (204, 17, 2260.00, 'Cash', 'Completed', '2026-10-10 21:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 204;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (204, 'Pending', 'Preparing', 13, '2026-10-10 20:18:00'), (204, 'Preparing', 'Served', 13, '2026-10-10 20:42:00'), (204, 'Served', 'Closed', 17, '2026-10-10 21:15:00');
COMMIT;

-- order 203 | DineFlow Beşiktaş table 1 | 2026-10-10 20:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (203, 11, 12, NULL, '2026-10-10 20:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (203, 10, 1, NULL), (203, 5, 1, NULL), (203, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 203;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 203;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 203;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 203;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 203;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (203, 18, 260.00, 'Card', 'Completed', '2026-10-10 21:29:00'), (203, 18, 260.00, 'Cash', 'Completed', '2026-10-10 21:30:00'), (203, 18, 260.00, 'Card', 'Completed', '2026-10-10 21:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 203;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (203, 'Pending', 'Preparing', 12, '2026-10-10 20:32:00'), (203, 'Preparing', 'Served', 12, '2026-10-10 20:59:00'), (203, 'Served', 'Closed', 18, '2026-10-10 21:32:00');
COMMIT;

-- order 197 | DineFlow Kadıköy table 3 | 2026-10-10 20:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (197, 3, 5, NULL, '2026-10-10 20:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (197, 19, 2, NULL), (197, 18, 2, NULL), (197, 29, 1, NULL), (197, 31, 1, NULL), (197, 28, 1, NULL), (197, 26, 2, NULL), (197, 23, 2, NULL), (197, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 197;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 197;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 197;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 197;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 197;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (197, 9, 2725.00, 'Card', 'Completed', '2026-10-10 21:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 197;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (197, 'Pending', 'Preparing', 5, '2026-10-10 20:51:00'), (197, 'Preparing', 'Served', 5, '2026-10-10 21:10:00'), (197, 'Served', 'Closed', 9, '2026-10-10 21:51:00');
COMMIT;

-- order 199 | DineFlow Kadıköy table 2 | 2026-10-10 21:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (199, 2, 3, NULL, '2026-10-10 21:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (199, 17, 1, NULL), (199, 26, 1, NULL), (199, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 199;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 199;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 199;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 199;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 199;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (199, 10, 280.00, 'Card', 'Completed', '2026-10-10 22:30:00'), (199, 10, 280.00, 'Cash', 'Completed', '2026-10-10 22:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 199;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (199, 'Pending', 'Preparing', 3, '2026-10-10 21:18:00'), (199, 'Preparing', 'Served', 3, '2026-10-10 21:49:00'), (199, 'Served', 'Closed', 10, '2026-10-10 22:32:00');
COMMIT;

-- order 198 | DineFlow Kadıköy table 1 | 2026-10-10 21:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (198, 1, 3, NULL, '2026-10-10 21:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (198, 16, 1, NULL), (198, 1, 1, NULL), (198, 7, 1, NULL), (198, 27, 1, NULL), (198, 28, 1, NULL), (198, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 198;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 198;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 198;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 198;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 198;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (198, 10, 1190.00, 'Card', 'Completed', '2026-10-10 22:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 198;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (198, 'Pending', 'Preparing', 3, '2026-10-10 21:35:00'), (198, 'Preparing', 'Served', 3, '2026-10-10 22:03:00'), (198, 'Served', 'Closed', 10, '2026-10-10 22:45:00');
COMMIT;

-- order 208 | DineFlow Ankara Kızılay table 3 | 2026-10-10 21:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (208, 30, 27, NULL, '2026-10-10 21:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (208, 21, 1, NULL), (208, 16, 2, 'Well done'), (208, 19, 1, NULL), (208, 28, 1, NULL), (208, 29, 1, NULL), (208, 26, 1, NULL), (208, 27, 1, NULL), (208, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 208;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 208;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 208;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 208;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 208;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (208, 30, 1162.00, 'Cash', 'Completed', '2026-10-10 23:08:00'), (208, 30, 1163.00, 'Cash', 'Completed', '2026-10-10 23:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 208;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (208, 'Pending', 'Preparing', 27, '2026-10-10 21:40:00'), (208, 'Preparing', 'Served', 27, '2026-10-10 22:03:00'), (208, 'Served', 'Closed', 30, '2026-10-10 23:10:00');
COMMIT;

-- order 205 | DineFlow Beşiktaş table 6 | 2026-10-10 21:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (205, 16, 13, 7, '2026-10-10 21:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (205, 17, 1, NULL), (205, 13, 1, NULL), (205, 16, 1, NULL), (205, 11, 1, NULL), (205, 12, 1, 'Sauce on the side'), (205, 21, 1, 'Well done'), (205, 2, 1, NULL), (205, 28, 1, NULL), (205, 30, 2, NULL), (205, 27, 2, NULL), (205, 31, 1, NULL), (205, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 205;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 205;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 205;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 205;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 205;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (205, 18, 3595.00, 'Cash', 'Completed', '2026-10-10 22:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 205;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (205, 'Pending', 'Preparing', 13, '2026-10-10 21:45:00'), (205, 'Preparing', 'Served', 13, '2026-10-10 22:16:00'), (205, 'Served', 'Closed', 18, '2026-10-10 22:47:00');
COMMIT;

-- order 211 | DineFlow Beşiktaş table 1 | 2026-10-11 12:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (211, 11, 13, NULL, '2026-10-11 12:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (211, 18, 1, NULL), (211, 4, 1, NULL), (211, 2, 1, NULL), (211, 28, 1, NULL), (211, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 211;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 211;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 211;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 211;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 211;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (211, 18, 485.00, 'Card', 'Completed', '2026-10-11 13:51:00'), (211, 18, 485.00, 'Card', 'Completed', '2026-10-11 13:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 211;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (211, 'Pending', 'Preparing', 13, '2026-10-11 12:45:00'), (211, 'Preparing', 'Served', 13, '2026-10-11 13:09:00'), (211, 'Served', 'Closed', 18, '2026-10-11 13:53:00');
COMMIT;

-- order 216 | DineFlow Ankara Kızılay table 1 | 2026-10-11 12:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (216, 28, 27, NULL, '2026-10-11 12:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (216, 13, 1, NULL), (216, 17, 1, NULL), (216, 31, 1, NULL), (216, 29, 1, NULL), (216, 30, 1, NULL), (216, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 216;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 216;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 216;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 216;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 216;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (216, 30, 1225.00, 'Cash', 'Completed', '2026-10-11 13:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 216;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (216, 'Pending', 'Preparing', 27, '2026-10-11 12:57:00'), (216, 'Preparing', 'Served', 27, '2026-10-11 13:25:00'), (216, 'Served', 'Closed', 30, '2026-10-11 13:55:00');
COMMIT;

-- order 215 | DineFlow Şişli table 6 | 2026-10-11 12:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (215, 25, 20, NULL, '2026-10-11 12:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (215, 19, 2, NULL), (215, 20, 2, NULL), (215, 26, 3, NULL), (215, 28, 3, NULL), (215, 27, 1, NULL), (215, 29, 1, NULL), (215, 30, 1, NULL), (215, 22, 1, NULL), (215, 23, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 215;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 215;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 215;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 215;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 215;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (215, 25, 1540.00, 'Card', 'Completed', '2026-10-11 14:12:00'), (215, 25, 1540.00, 'Card', 'Completed', '2026-10-11 14:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 215;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (215, 'Pending', 'Preparing', 20, '2026-10-11 13:00:00'), (215, 'Preparing', 'Served', 20, '2026-10-11 13:22:00'), (215, 'Served', 'Closed', 25, '2026-10-11 14:14:00');
COMMIT;

-- order 212 | DineFlow Beşiktaş table 1 | 2026-10-11 14:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (212, 11, 13, NULL, '2026-10-11 14:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (212, 19, 1, NULL), (212, 1, 1, NULL), (212, 27, 1, NULL), (212, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 212;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 212;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 212;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 212;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 212;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (212, 18, 650.00, 'Cash', 'Completed', '2026-10-11 15:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 212;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (212, 'Pending', 'Preparing', 13, '2026-10-11 14:16:00'), (212, 'Preparing', 'Served', 13, '2026-10-11 14:40:00'), (212, 'Served', 'Closed', 18, '2026-10-11 15:37:00');
COMMIT;

-- order 209 | DineFlow Kadıköy table 1 | 2026-10-11 14:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (209, 1, 4, NULL, '2026-10-11 14:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (209, 13, 1, NULL), (209, 18, 1, NULL), (209, 4, 1, NULL), (209, 1, 1, NULL), (209, 5, 1, NULL), (209, 29, 1, NULL), (209, 26, 1, NULL), (209, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 209;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 209;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 209;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 209;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 209;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (209, 10, 1730.00, 'Card', 'Completed', '2026-10-11 15:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 209;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (209, 'Pending', 'Preparing', 4, '2026-10-11 14:16:00'), (209, 'Preparing', 'Served', 4, '2026-10-11 14:33:00'), (209, 'Served', 'Closed', 10, '2026-10-11 15:04:00');
COMMIT;

-- order 213 | DineFlow Beşiktaş table 1 | 2026-10-11 20:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (213, 11, 14, NULL, '2026-10-11 20:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (213, 16, 1, NULL), (213, 12, 1, NULL), (213, 4, 1, NULL), (213, 1, 1, NULL), (213, 27, 1, NULL), (213, 26, 1, NULL), (213, 28, 1, NULL), (213, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 213;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 213;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 213;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 213;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 213;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (213, 17, 725.00, 'Cash', 'Completed', '2026-10-11 22:01:00'), (213, 17, 725.00, 'Cash', 'Completed', '2026-10-11 22:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 213;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (213, 'Pending', 'Preparing', 14, '2026-10-11 21:00:00'), (213, 'Preparing', 'Served', 14, '2026-10-11 21:24:00'), (213, 'Served', 'Closed', 17, '2026-10-11 22:03:00');
COMMIT;

-- order 210 | DineFlow Kadıköy table 1 | 2026-10-11 21:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (210, 1, 2, NULL, '2026-10-11 21:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (210, 19, 1, NULL), (210, 4, 1, NULL), (210, 27, 1, NULL), (210, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 210;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 210;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 210;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 210;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 210;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (210, 10, 680.00, 'Cash', 'Completed', '2026-10-11 22:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 210;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (210, 'Pending', 'Preparing', 2, '2026-10-11 21:49:00'), (210, 'Preparing', 'Served', 2, '2026-10-11 22:06:00'), (210, 'Served', 'Closed', 10, '2026-10-11 22:58:00');
COMMIT;

-- order 214 | DineFlow Beşiktaş table 2 | 2026-10-11 21:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (214, 12, 14, NULL, '2026-10-11 21:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (214, 12, 1, NULL), (214, 13, 1, NULL), (214, 6, 1, NULL), (214, 7, 1, NULL), (214, 29, 1, NULL), (214, 26, 2, NULL), (214, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 214;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 214;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 214;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 214;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 214;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (214, 18, 1570.00, 'Card', 'Completed', '2026-10-11 23:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 214;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (214, 'Pending', 'Preparing', 14, '2026-10-11 21:48:00'), (214, 'Preparing', 'Served', 14, '2026-10-11 22:06:00'), (214, 'Served', 'Closed', 18, '2026-10-11 23:16:00');
COMMIT;

-- order 221 | DineFlow Şişli table 3 | 2026-10-12 12:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (221, 22, 21, 8, '2026-10-12 12:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (221, 16, 1, NULL), (221, 13, 2, NULL), (221, 7, 1, NULL), (221, 28, 1, NULL), (221, 27, 1, NULL), (221, 30, 3, NULL), (221, 32, 1, NULL), (221, 22, 4, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 221;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 221;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 221;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 221;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 221;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (221, 25, 3250.00, 'Card', 'Completed', '2026-10-12 13:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 221;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (221, 'Pending', 'Preparing', 21, '2026-10-12 12:18:00'), (221, 'Preparing', 'Served', 21, '2026-10-12 12:34:00'), (221, 'Served', 'Closed', 25, '2026-10-12 13:36:00');
COMMIT;

-- order 217 | DineFlow Kadıköy table 1 | 2026-10-12 13:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (217, 1, 2, NULL, '2026-10-12 13:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (217, 13, 1, NULL), (217, 17, 1, NULL), (217, 1, 2, NULL), (217, 6, 1, NULL), (217, 7, 1, NULL), (217, 27, 1, NULL), (217, 26, 2, NULL), (217, 30, 1, NULL), (217, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 217;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 217;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 217;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 217;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 217;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (217, 9, 1000.00, 'Card', 'Completed', '2026-10-12 13:56:00'), (217, 9, 1000.00, 'Card', 'Completed', '2026-10-12 13:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 217;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (217, 'Pending', 'Preparing', 2, '2026-10-12 13:09:00'), (217, 'Preparing', 'Served', 2, '2026-10-12 13:25:00'), (217, 'Served', 'Closed', 9, '2026-10-12 13:58:00');
COMMIT;

-- order 222 | DineFlow Şişli table 1 | 2026-10-12 20:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (222, 20, 22, NULL, '2026-10-12 20:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (222, 19, 1, NULL), (222, 16, 1, NULL), (222, 1, 1, NULL), (222, 2, 1, NULL), (222, 5, 1, NULL), (222, 32, 1, NULL), (222, 26, 1, NULL), (222, 28, 1, NULL), (222, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 222;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 222;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 222;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 222;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 222;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (222, 25, 1485.00, 'Cash', 'Completed', '2026-10-12 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 222;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (222, 'Pending', 'Preparing', 22, '2026-10-12 20:37:00'), (222, 'Preparing', 'Served', 22, '2026-10-12 20:50:00'), (222, 'Served', 'Closed', 25, '2026-10-12 21:22:00');
COMMIT;

-- order 219 | DineFlow Beşiktaş table 1 | 2026-10-12 21:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (219, 11, 12, NULL, '2026-10-12 21:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (219, 11, 1, NULL), (219, 2, 1, NULL), (219, 6, 1, NULL), (219, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 219;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 219;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 219;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 219;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 219;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (219, 17, 750.00, 'Card', 'Completed', '2026-10-12 21:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 219;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (219, 'Pending', 'Preparing', 12, '2026-10-12 21:02:00'), (219, 'Preparing', 'Served', 12, '2026-10-12 21:22:00'), (219, 'Served', 'Closed', 17, '2026-10-12 21:53:00');
COMMIT;

-- order 220 | DineFlow Beşiktaş table 6 | 2026-10-12 22:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (220, 16, 13, NULL, '2026-10-12 22:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (220, 20, 2, NULL), (220, 16, 1, NULL), (220, 14, 1, NULL), (220, 11, 1, NULL), (220, 2, 1, NULL), (220, 4, 2, NULL), (220, 3, 1, NULL), (220, 1, 1, NULL), (220, 7, 1, NULL), (220, 26, 2, NULL), (220, 29, 1, NULL), (220, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 220;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 220;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 220;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 220;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 220;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (220, 17, 3250.00, 'Cash', 'Completed', '2026-10-12 23:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 220;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (220, 'Pending', 'Preparing', 13, '2026-10-12 22:31:00'), (220, 'Preparing', 'Served', 13, '2026-10-12 22:46:00'), (220, 'Served', 'Closed', 17, '2026-10-12 23:11:00');
COMMIT;

-- order 218 | DineFlow Kadıköy table 1 | 2026-10-12 22:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (218, 1, 5, NULL, '2026-10-12 22:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (218, 11, 1, NULL), (218, 9, 1, NULL), (218, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 218;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 218;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 218;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 218;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 218;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (218, 10, 270.00, 'Cash', 'Completed', '2026-10-13 00:17:00'), (218, 10, 270.00, 'Card', 'Completed', '2026-10-13 00:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 218;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (218, 'Pending', 'Preparing', 5, '2026-10-12 23:01:00'), (218, 'Preparing', 'Served', 5, '2026-10-12 23:13:00'), (218, 'Served', 'Closed', 10, '2026-10-13 00:19:00');
COMMIT;

-- order 228 | DineFlow Şişli table 3 | 2026-10-13 13:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (228, 22, 21, 30, '2026-10-13 13:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (228, 10, 2, NULL), (228, 15, 1, NULL), (228, 16, 1, NULL), (228, 1, 3, NULL), (228, 9, 1, NULL), (228, 26, 2, NULL), (228, 30, 2, NULL), (228, 27, 1, NULL), (228, 31, 1, NULL), (228, 28, 1, NULL), (228, 29, 1, NULL), (228, 23, 2, NULL), (228, 22, 1, NULL), (228, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 228;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 228;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 228;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 228;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 228;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (228, 25, 3765.00, 'Card', 'Completed', '2026-10-13 14:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 228;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (228, 'Pending', 'Preparing', 21, '2026-10-13 13:14:00'), (228, 'Preparing', 'Served', 21, '2026-10-13 13:34:00'), (228, 'Served', 'Closed', 25, '2026-10-13 14:21:00');
COMMIT;

-- order 223 | DineFlow Kadıköy table 6 | 2026-10-13 13:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (223, 6, 2, 9, '2026-10-13 13:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (223, 13, 1, NULL), (223, 19, 2, NULL), (223, 12, 1, NULL), (223, 21, 1, NULL), (223, 5, 1, NULL), (223, 32, 3, NULL), (223, 30, 1, NULL), (223, 27, 2, NULL), (223, 26, 1, NULL), (223, 28, 2, NULL), (223, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 223;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 223;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 223;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 223;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 223;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (223, 10, 1076.00, 'Cash', 'Completed', '2026-10-13 14:47:00'), (223, 10, 1076.00, 'Cash', 'Completed', '2026-10-13 14:48:00'), (223, 10, 1078.00, 'Card', 'Completed', '2026-10-13 14:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 223;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (223, 'Pending', 'Preparing', 2, '2026-10-13 13:22:00'), (223, 'Preparing', 'Served', 2, '2026-10-13 13:44:00'), (223, 'Served', 'Closed', 10, '2026-10-13 14:50:00');
COMMIT;

-- order 224 | DineFlow Kadıköy table 1 | 2026-10-13 18:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (224, 1, 2, NULL, '2026-10-13 18:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (224, 11, 1, NULL), (224, 16, 1, NULL), (224, 8, 1, NULL), (224, 28, 1, NULL), (224, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 224;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 224;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 224;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 224;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 224;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (224, 9, 1100.00, 'Card', 'Completed', '2026-10-13 19:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 224;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (224, 'Pending', 'Preparing', 2, '2026-10-13 18:08:00'), (224, 'Preparing', 'Served', 2, '2026-10-13 18:25:00'), (224, 'Served', 'Closed', 9, '2026-10-13 19:05:00');
COMMIT;

-- order 225 | DineFlow Kadıköy table 1 | 2026-10-13 19:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (225, 1, 5, NULL, '2026-10-13 19:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (225, 10, 1, NULL), (225, 19, 1, NULL), (225, 5, 1, NULL), (225, 7, 1, NULL), (225, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 225;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 225;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 225;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 225;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 225;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (225, 9, 1420.00, 'Card', 'Completed', '2026-10-13 20:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 225;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (225, 'Pending', 'Preparing', 5, '2026-10-13 19:32:00'), (225, 'Preparing', 'Served', 5, '2026-10-13 20:00:00'), (225, 'Served', 'Closed', 9, '2026-10-13 21:00:00');
COMMIT;

-- order 227 | DineFlow Beşiktaş table 3 | 2026-10-13 19:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (227, 13, 12, 31, '2026-10-13 19:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (227, 10, 2, NULL), (227, 18, 1, NULL), (227, 12, 1, 'Sauce on the side'), (227, 9, 1, NULL), (227, 26, 1, NULL), (227, 28, 1, NULL), (227, 31, 1, NULL), (227, 32, 1, NULL), (227, 30, 1, NULL), (227, 22, 1, NULL), (227, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 227;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 227;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 227;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 227;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 227;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (227, 17, 1427.00, 'Cash', 'Completed', '2026-10-13 20:58:00'), (227, 17, 1428.00, 'Card', 'Completed', '2026-10-13 20:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 227;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (227, 'Pending', 'Preparing', 12, '2026-10-13 19:54:00'), (227, 'Preparing', 'Served', 12, '2026-10-13 20:15:00'), (227, 'Served', 'Closed', 17, '2026-10-13 21:00:00');
COMMIT;

-- order 226 | DineFlow Kadıköy table 2 | 2026-10-13 20:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (226, 2, 5, NULL, '2026-10-13 20:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (226, 16, 1, NULL), (226, 12, 1, NULL), (226, 2, 1, NULL), (226, 7, 1, NULL), (226, 5, 1, NULL), (226, 31, 1, NULL), (226, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 226;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 226;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 226;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 226;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 226;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (226, 10, 1515.00, 'Card', 'Completed', '2026-10-13 21:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 226;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (226, 'Pending', 'Preparing', 5, '2026-10-13 20:37:00'), (226, 'Preparing', 'Served', 5, '2026-10-13 20:54:00'), (226, 'Served', 'Closed', 10, '2026-10-13 21:24:00');
COMMIT;

-- order 230 | DineFlow Kadıköy table 3 | 2026-10-14 13:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (230, 3, 4, NULL, '2026-10-14 13:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (230, 10, 2, NULL), (230, 14, 1, NULL), (230, 18, 1, NULL), (230, 3, 2, NULL), (230, 9, 1, NULL), (230, 5, 1, NULL), (230, 31, 2, NULL), (230, 27, 2, NULL), (230, 26, 1, NULL), (230, 30, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 230;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 230;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 230;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 230;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 230;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (230, 9, 3100.00, 'Cash', 'Completed', '2026-10-14 14:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 230;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (230, 'Pending', 'Preparing', 4, '2026-10-14 13:27:00'), (230, 'Preparing', 'Served', 4, '2026-10-14 13:48:00'), (230, 'Served', 'Closed', 9, '2026-10-14 14:46:00');
COMMIT;

-- order 229 | DineFlow Kadıköy table 1 | 2026-10-14 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (229, 1, 2, 32, '2026-10-14 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (229, 13, 1, NULL), (229, 20, 1, 'No tomatoes'), (229, 8, 1, NULL), (229, 27, 1, NULL), (229, 26, 1, NULL), (229, 32, 1, NULL), (229, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 229;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 229;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 229;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 229;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 229;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (229, 9, 1460.00, 'Cash', 'Completed', '2026-10-14 15:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 229;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (229, 'Pending', 'Preparing', 2, '2026-10-14 13:55:00'), (229, 'Preparing', 'Served', 2, '2026-10-14 14:19:00'), (229, 'Served', 'Closed', 9, '2026-10-14 15:11:00');
COMMIT;

-- order 231 | DineFlow Kadıköy table 1 | 2026-10-14 18:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (231, 1, 2, NULL, '2026-10-14 18:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (231, 19, 1, NULL), (231, 2, 1, NULL), (231, 5, 1, NULL), (231, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 231;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 231;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 231;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 231;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 231;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (231, 10, 715.00, 'Card', 'Completed', '2026-10-14 19:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 231;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (231, 'Pending', 'Preparing', 2, '2026-10-14 18:12:00'), (231, 'Preparing', 'Served', 2, '2026-10-14 18:36:00'), (231, 'Served', 'Closed', 10, '2026-10-14 19:15:00');
COMMIT;

-- order 234 | DineFlow Şişli table 3 | 2026-10-14 18:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (234, 22, 22, NULL, '2026-10-14 18:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (234, 10, 2, NULL), (234, 19, 1, NULL), (234, 16, 1, NULL), (234, 4, 1, NULL), (234, 2, 2, NULL), (234, 7, 1, NULL), (234, 9, 2, NULL), (234, 28, 3, NULL), (234, 26, 2, NULL), (234, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 234;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 234;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 234;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 234;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 234;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (234, 25, 3050.00, 'Card', 'Completed', '2026-10-14 19:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 234;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (234, 'Pending', 'Preparing', 22, '2026-10-14 18:43:00'), (234, 'Preparing', 'Served', 22, '2026-10-14 19:04:00'), (234, 'Served', 'Closed', 25, '2026-10-14 19:29:00');
COMMIT;

-- order 232 | DineFlow Kadıköy table 3 | 2026-10-14 20:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (232, 3, 5, NULL, '2026-10-14 20:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (232, 18, 2, NULL), (232, 12, 1, 'Sauce on the side'), (232, 17, 1, NULL), (232, 1, 1, NULL), (232, 5, 2, NULL), (232, 8, 1, NULL), (232, 27, 2, NULL), (232, 31, 1, NULL), (232, 30, 1, NULL), (232, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 232;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 232;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 232;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 232;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 232;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (232, 10, 1697.00, 'Cash', 'Completed', '2026-10-14 21:58:00'), (232, 10, 1698.00, 'Card', 'Completed', '2026-10-14 21:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 232;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (232, 'Pending', 'Preparing', 5, '2026-10-14 20:31:00'), (232, 'Preparing', 'Served', 5, '2026-10-14 20:56:00'), (232, 'Served', 'Closed', 10, '2026-10-14 22:00:00');
COMMIT;

-- order 233 | DineFlow Kadıköy table 1 | 2026-10-14 20:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (233, 1, 4, NULL, '2026-10-14 20:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (233, 13, 1, NULL), (233, 21, 1, 'Extra spicy'), (233, 4, 1, NULL), (233, 1, 1, NULL), (233, 31, 1, NULL), (233, 26, 1, NULL), (233, 24, 1, NULL), (233, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 233;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 233;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 233;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 233;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 233;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (233, 9, 1995.00, 'Cash', 'Completed', '2026-10-14 22:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 233;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (233, 'Pending', 'Preparing', 4, '2026-10-14 21:02:00'), (233, 'Preparing', 'Served', 4, '2026-10-14 21:21:00'), (233, 'Served', 'Closed', 9, '2026-10-14 22:23:00');
COMMIT;

-- order 235 | DineFlow Şişli table 1 | 2026-10-14 21:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (235, 20, 22, NULL, '2026-10-14 21:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (235, 14, 1, NULL), (235, 16, 1, NULL), (235, 1, 1, NULL), (235, 7, 1, NULL), (235, 8, 1, NULL), (235, 31, 1, NULL), (235, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 235;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 235;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 235;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 235;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 235;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (235, 25, 461.00, 'Cash', 'Completed', '2026-10-14 22:21:00'), (235, 25, 461.00, 'Card', 'Completed', '2026-10-14 22:22:00'), (235, 25, 463.00, 'Card', 'Completed', '2026-10-14 22:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 235;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (235, 'Pending', 'Preparing', 22, '2026-10-14 21:14:00'), (235, 'Preparing', 'Served', 22, '2026-10-14 21:39:00'), (235, 'Served', 'Closed', 25, '2026-10-14 22:24:00');
COMMIT;

-- order 236 | DineFlow Şişli table 3 | 2026-10-14 22:20
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (236, 22, 21, NULL, '2026-10-14 22:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (236, 13, 1, NULL), (236, 14, 1, NULL), (236, 19, 1, NULL), (236, 1, 1, NULL), (236, 2, 1, NULL), (236, 5, 2, NULL), (236, 30, 2, NULL), (236, 32, 1, NULL), (236, 26, 1, NULL), (236, 28, 2, NULL), (236, 24, 1, NULL), (236, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 236;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 236;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 236;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 236;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 236;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (236, 25, 2640.00, 'Card', 'Completed', '2026-10-14 23:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 236;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (236, 'Pending', 'Preparing', 21, '2026-10-14 22:25:00'), (236, 'Preparing', 'Served', 21, '2026-10-14 22:50:00'), (236, 'Served', 'Closed', 25, '2026-10-14 23:30:00');
COMMIT;

-- order 243 | DineFlow Şişli table 6 | 2026-10-15 11:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (243, 25, 20, NULL, '2026-10-15 11:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (243, 20, 1, 'No onions'), (243, 16, 1, NULL), (243, 11, 1, NULL), (243, 17, 2, NULL), (243, 7, 1, NULL), (243, 9, 1, NULL), (243, 27, 3, NULL), (243, 26, 3, NULL), (243, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 243;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 243;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 243;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 243;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 243;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (243, 25, 2925.00, 'Card', 'Failed', '2026-10-15 12:29:00'), (243, 25, 2925.00, 'Cash', 'Completed', '2026-10-15 12:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 243;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (243, 'Pending', 'Preparing', 20, '2026-10-15 11:14:00'), (243, 'Preparing', 'Served', 20, '2026-10-15 11:40:00'), (243, 'Served', 'Closed', 25, '2026-10-15 12:31:00');
COMMIT;

-- order 244 | DineFlow Şişli table 3 | 2026-10-15 12:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (244, 22, 21, NULL, '2026-10-15 12:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (244, 15, 1, NULL), (244, 20, 1, NULL), (244, 13, 1, NULL), (244, 11, 1, 'Extra spicy'), (244, 2, 1, NULL), (244, 5, 1, NULL), (244, 31, 4, NULL), (244, 29, 1, NULL), (244, 30, 1, NULL), (244, 27, 1, NULL), (244, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 244;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 244;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 244;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 244;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 244;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (244, 25, 1175.00, 'Card', 'Completed', '2026-10-15 13:51:00'), (244, 25, 1175.00, 'Card', 'Completed', '2026-10-15 13:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 244;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (244, 'Pending', 'Preparing', 21, '2026-10-15 12:59:00'), (244, 'Preparing', 'Served', 21, '2026-10-15 13:23:00'), (244, 'Served', 'Closed', 25, '2026-10-15 13:53:00');
COMMIT;

-- order 239 | DineFlow Beşiktaş table 3 | 2026-10-15 13:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (239, 13, 14, NULL, '2026-10-15 13:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (239, 10, 1, NULL), (239, 20, 2, NULL), (239, 16, 1, NULL), (239, 1, 1, NULL), (239, 2, 1, NULL), (239, 5, 1, NULL), (239, 9, 2, NULL), (239, 27, 2, NULL), (239, 31, 2, NULL), (239, 30, 1, NULL), (239, 32, 2, NULL), (239, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 239;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 239;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 239;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 239;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 239;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (239, 17, 1016.00, 'Card', 'Completed', '2026-10-15 14:34:00'), (239, 17, 1016.00, 'Card', 'Completed', '2026-10-15 14:35:00'), (239, 17, 1018.00, 'Card', 'Completed', '2026-10-15 14:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 239;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (239, 'Pending', 'Preparing', 14, '2026-10-15 13:34:00'), (239, 'Preparing', 'Served', 14, '2026-10-15 13:50:00'), (239, 'Served', 'Closed', 17, '2026-10-15 14:37:00');
COMMIT;

-- order 246 | DineFlow Ankara Kızılay table 3 | 2026-10-15 14:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (246, 30, 28, NULL, '2026-10-15 14:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (246, 19, 1, NULL), (246, 16, 2, NULL), (246, 2, 2, NULL), (246, 6, 2, NULL), (246, 9, 1, NULL), (246, 26, 2, NULL), (246, 31, 1, NULL), (246, 28, 3, NULL), (246, 32, 1, NULL), (246, 27, 1, NULL), (246, 22, 1, NULL), (246, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 246;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 246;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 246;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 246;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 246;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (246, 30, 2995.00, 'Card', 'Completed', '2026-10-15 15:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 246;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (246, 'Pending', 'Preparing', 28, '2026-10-15 14:51:00'), (246, 'Preparing', 'Served', 28, '2026-10-15 15:09:00'), (246, 'Served', 'Closed', 30, '2026-10-15 15:50:00');
COMMIT;

-- order 237 | DineFlow Kadıköy table 3 | 2026-10-15 16:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (237, 3, 4, 20, '2026-10-15 16:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (237, 14, 1, NULL), (237, 13, 1, NULL), (237, 10, 1, NULL), (237, 3, 1, NULL), (237, 1, 1, NULL), (237, 8, 1, NULL), (237, 5, 1, NULL), (237, 26, 1, NULL), (237, 31, 1, NULL), (237, 30, 1, NULL), (237, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 237;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 237;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 237;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 237;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 237;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (237, 9, 2215.00, 'Card', 'Completed', '2026-10-15 18:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 237;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (237, 'Pending', 'Preparing', 4, '2026-10-15 16:53:00'), (237, 'Preparing', 'Served', 4, '2026-10-15 17:24:00'), (237, 'Served', 'Closed', 9, '2026-10-15 18:21:00');
COMMIT;

-- order 245 | DineFlow Şişli table 3 | 2026-10-15 20:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (245, 22, 22, NULL, '2026-10-15 20:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (245, 19, 2, 'Extra spicy'), (245, 16, 1, NULL), (245, 12, 1, NULL), (245, 1, 2, NULL), (245, 2, 1, NULL), (245, 30, 2, NULL), (245, 31, 1, NULL), (245, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 245;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 245;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 245;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 245;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 245;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (245, 25, 2315.00, 'Card', 'Completed', '2026-10-15 21:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 245;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (245, 'Pending', 'Preparing', 22, '2026-10-15 20:35:00'), (245, 'Preparing', 'Served', 22, '2026-10-15 21:04:00'), (245, 'Served', 'Closed', 25, '2026-10-15 21:41:00');
COMMIT;

-- order 240 | DineFlow Beşiktaş table 1 | 2026-10-15 20:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (240, 11, 14, NULL, '2026-10-15 20:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (240, 10, 1, NULL), (240, 19, 1, NULL), (240, 7, 1, NULL), (240, 5, 1, NULL), (240, 27, 1, NULL), (240, 26, 2, NULL), (240, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 240;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 240;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 240;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 240;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 240;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (240, 18, 1460.00, 'Card', 'Completed', '2026-10-15 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 240;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (240, 'Pending', 'Preparing', 14, '2026-10-15 20:52:00'), (240, 'Preparing', 'Served', 14, '2026-10-15 21:19:00'), (240, 'Served', 'Closed', 18, '2026-10-15 21:46:00');
COMMIT;

-- order 241 | DineFlow Beşiktaş table 2 | 2026-10-15 21:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (241, 12, 13, 33, '2026-10-15 21:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (241, 16, 1, NULL), (241, 18, 1, NULL), (241, 2, 1, NULL), (241, 3, 1, NULL), (241, 9, 1, NULL), (241, 27, 1, NULL), (241, 28, 1, NULL), (241, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 241;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 241;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 241;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 241;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 241;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (241, 18, 1655.00, 'Cash', 'Completed', '2026-10-15 23:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 241;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (241, 'Pending', 'Preparing', 13, '2026-10-15 21:58:00'), (241, 'Preparing', 'Served', 13, '2026-10-15 22:18:00'), (241, 'Served', 'Closed', 18, '2026-10-15 23:15:00');
COMMIT;

-- order 238 | DineFlow Kadıköy table 3 | 2026-10-15 22:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (238, 3, 3, NULL, '2026-10-15 22:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (238, 13, 1, NULL), (238, 16, 1, NULL), (238, 20, 1, NULL), (238, 14, 1, NULL), (238, 4, 2, NULL), (238, 1, 1, NULL), (238, 2, 1, NULL), (238, 31, 2, NULL), (238, 32, 1, NULL), (238, 28, 1, NULL), (238, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 238;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 238;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 238;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 238;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 238;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (238, 10, 1270.00, 'Card', 'Completed', '2026-10-15 22:55:00'), (238, 10, 1270.00, 'Card', 'Completed', '2026-10-15 22:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 238;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (238, 'Pending', 'Preparing', 3, '2026-10-15 22:07:00'), (238, 'Preparing', 'Served', 3, '2026-10-15 22:24:00'), (238, 'Served', 'Closed', 10, '2026-10-15 22:57:00');
COMMIT;

-- order 242 | DineFlow Beşiktaş table 3 | 2026-10-15 22:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (242, 13, 13, NULL, '2026-10-15 22:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (242, 21, 1, NULL), (242, 12, 1, NULL), (242, 13, 1, NULL), (242, 1, 1, NULL), (242, 4, 1, NULL), (242, 26, 2, NULL), (242, 28, 1, NULL), (242, 27, 2, NULL), (242, 22, 1, NULL), (242, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 242;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 242;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 242;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 242;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 242;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (242, 17, 2940.00, 'Cash', 'Completed', '2026-10-15 23:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 242;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (242, 'Pending', 'Preparing', 13, '2026-10-15 22:36:00'), (242, 'Preparing', 'Served', 13, '2026-10-15 22:50:00'), (242, 'Served', 'Closed', 17, '2026-10-15 23:53:00');
COMMIT;

-- order 250 | DineFlow Beşiktaş table 1 | 2026-10-16 12:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (250, 11, 14, 11, '2026-10-16 12:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (250, 16, 1, NULL), (250, 3, 1, NULL), (250, 7, 1, NULL), (250, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 250;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 250;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 250;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 250;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 250;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (250, 18, 930.00, 'Other', 'Completed', '2026-10-16 13:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 250;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (250, 'Pending', 'Preparing', 14, '2026-10-16 12:49:00'), (250, 'Preparing', 'Served', 14, '2026-10-16 13:10:00'), (250, 'Served', 'Closed', 18, '2026-10-16 13:54:00');
COMMIT;

-- order 255 | DineFlow Şişli table 1 | 2026-10-16 12:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (255, 20, 20, NULL, '2026-10-16 12:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (255, 10, 1, NULL), (255, 4, 1, NULL), (255, 6, 1, NULL), (255, 9, 1, NULL), (255, 27, 1, NULL), (255, 28, 1, NULL), (255, 23, 1, NULL), (255, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 255;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 255;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 255;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 255;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 255;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (255, 25, 1470.00, 'Card', 'Completed', '2026-10-16 14:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 255;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (255, 'Pending', 'Preparing', 20, '2026-10-16 12:52:00'), (255, 'Preparing', 'Served', 20, '2026-10-16 13:07:00'), (255, 'Served', 'Closed', 25, '2026-10-16 14:16:00');
COMMIT;

-- order 251 | DineFlow Beşiktaş table 2 | 2026-10-16 13:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (251, 12, 12, NULL, '2026-10-16 13:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (251, 19, 1, NULL), (251, 15, 1, NULL), (251, 9, 1, NULL), (251, 8, 1, NULL), (251, 29, 1, NULL), (251, 32, 1, NULL), (251, 31, 1, NULL), (251, 23, 1, NULL), (251, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 251;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 251;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 251;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 251;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 251;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (251, 17, 1675.00, 'Card', 'Completed', '2026-10-16 14:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 251;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (251, 'Pending', 'Preparing', 12, '2026-10-16 13:06:00'), (251, 'Preparing', 'Served', 12, '2026-10-16 13:27:00'), (251, 'Served', 'Closed', 17, '2026-10-16 14:37:00');
COMMIT;

-- order 252 | DineFlow Beşiktaş table 1 | 2026-10-16 14:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (252, 11, 13, 21, '2026-10-16 14:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (252, 12, 1, NULL), (252, 2, 2, NULL), (252, 9, 1, NULL), (252, 26, 2, NULL), (252, 31, 1, NULL), (252, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 252;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 252;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 252;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 252;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 252;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (252, 17, 301.00, 'Card', 'Completed', '2026-10-16 15:42:00'), (252, 17, 301.00, 'Card', 'Completed', '2026-10-16 15:43:00'), (252, 17, 303.00, 'Cash', 'Completed', '2026-10-16 15:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 252;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (252, 'Pending', 'Preparing', 13, '2026-10-16 14:42:00'), (252, 'Preparing', 'Served', 13, '2026-10-16 15:06:00'), (252, 'Served', 'Closed', 17, '2026-10-16 15:45:00');
COMMIT;

-- order 256 | DineFlow Şişli table 6 | 2026-10-16 15:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (256, 25, 20, NULL, '2026-10-16 15:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (256, 13, 2, NULL), (256, 17, 1, NULL), (256, 10, 1, NULL), (256, 12, 2, NULL), (256, 2, 1, NULL), (256, 26, 1, NULL), (256, 32, 2, NULL), (256, 31, 2, NULL), (256, 29, 1, NULL), (256, 28, 2, NULL), (256, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 256;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 256;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 256;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 256;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 256;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (256, 25, 3410.00, 'Card', 'Completed', '2026-10-16 16:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 256;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (256, 'Pending', 'Preparing', 20, '2026-10-16 15:10:00'), (256, 'Preparing', 'Served', 20, '2026-10-16 15:28:00'), (256, 'Served', 'Closed', 25, '2026-10-16 16:34:00');
COMMIT;

-- order 253 | DineFlow Beşiktaş table 6 | 2026-10-16 16:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (253, 16, 12, 16, '2026-10-16 16:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (253, 10, 1, NULL), (253, 19, 2, NULL), (253, 12, 2, NULL), (253, 1, 2, NULL), (253, 2, 1, NULL), (253, 5, 1, NULL), (253, 31, 2, NULL), (253, 28, 1, NULL), (253, 30, 1, NULL), (253, 26, 1, NULL), (253, 23, 2, NULL), (253, 22, 2, NULL), (253, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 253;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 253;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 253;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 253;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 253;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (253, 18, 3970.00, 'Card', 'Failed', '2026-10-16 17:43:00'), (253, 18, 3970.00, 'Cash', 'Completed', '2026-10-16 17:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 253;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (253, 'Pending', 'Preparing', 12, '2026-10-16 16:15:00'), (253, 'Preparing', 'Served', 12, '2026-10-16 16:41:00'), (253, 'Served', 'Closed', 18, '2026-10-16 17:45:00');
COMMIT;

-- order 258 | DineFlow Şişli table 1 | 2026-10-16 18:20
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (258, 20, 20, 43, '2026-10-16 18:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (258, 20, 1, NULL), (258, 4, 1, NULL), (258, 7, 1, NULL), (258, 32, 1, NULL), (258, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 258;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 258;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 258;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 258;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 258;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (258, 25, 430.00, 'Card', 'Completed', '2026-10-16 19:42:00'), (258, 25, 430.00, 'Cash', 'Completed', '2026-10-16 19:43:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 258;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (258, 'Pending', 'Preparing', 20, '2026-10-16 18:23:00'), (258, 'Preparing', 'Served', 20, '2026-10-16 18:46:00'), (258, 'Served', 'Closed', 25, '2026-10-16 19:44:00');
COMMIT;

-- order 257 | DineFlow Şişli table 3 | 2026-10-16 18:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (257, 22, 21, 25, '2026-10-16 18:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (257, 19, 1, NULL), (257, 15, 1, NULL), (257, 11, 1, NULL), (257, 1, 1, NULL), (257, 2, 1, NULL), (257, 4, 1, NULL), (257, 7, 1, NULL), (257, 26, 1, NULL), (257, 29, 2, NULL), (257, 27, 2, NULL), (257, 28, 1, NULL), (257, 23, 2, NULL), (257, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 257;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 257;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 257;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 257;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 257;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (257, 25, 1360.00, 'Card', 'Completed', '2026-10-16 20:07:00'), (257, 25, 1360.00, 'Card', 'Completed', '2026-10-16 20:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 257;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (257, 'Pending', 'Preparing', 21, '2026-10-16 19:02:00'), (257, 'Preparing', 'Served', 21, '2026-10-16 19:19:00'), (257, 'Served', 'Closed', 25, '2026-10-16 20:09:00');
COMMIT;

-- order 259 | DineFlow Şişli table 4 | 2026-10-16 19:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (259, 23, 22, NULL, '2026-10-16 19:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (259, 19, 1, NULL), (259, 21, 1, NULL), (259, 18, 1, NULL), (259, 4, 1, NULL), (259, 28, 1, NULL), (259, 31, 1, NULL), (259, 30, 2, NULL), (259, 32, 1, NULL), (259, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 259;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 259;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 259;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 259;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 259;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (259, 25, 2175.00, 'Card', 'Completed', '2026-10-16 20:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 259;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (259, 'Pending', 'Preparing', 22, '2026-10-16 19:13:00'), (259, 'Preparing', 'Served', 22, '2026-10-16 19:34:00'), (259, 'Served', 'Closed', 25, '2026-10-16 20:38:00');
COMMIT;

-- order 248 | DineFlow Kadıköy table 3 | 2026-10-16 19:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (248, 3, 4, 27, '2026-10-16 19:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (248, 21, 1, 'Sauce on the side'), (248, 18, 1, NULL), (248, 11, 1, NULL), (248, 1, 2, NULL), (248, 9, 1, NULL), (248, 6, 2, NULL), (248, 29, 1, NULL), (248, 31, 3, NULL), (248, 28, 1, NULL), (248, 22, 3, NULL), (248, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 248;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 248;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 248;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 248;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 248;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (248, 10, 3555.00, 'Cash', 'Completed', '2026-10-16 20:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 248;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (248, 'Pending', 'Preparing', 4, '2026-10-16 19:27:00'), (248, 'Preparing', 'Served', 4, '2026-10-16 19:45:00'), (248, 'Served', 'Closed', 10, '2026-10-16 20:22:00');
COMMIT;

-- order 247 | DineFlow Kadıköy table 1 | 2026-10-16 19:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (247, 1, 4, 40, '2026-10-16 19:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (247, 19, 1, NULL), (247, 12, 1, NULL), (247, 6, 1, NULL), (247, 26, 2, NULL), (247, 28, 1, NULL), (247, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 247;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 247;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 247;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 247;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 247;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (247, 9, 1260.00, 'Card', 'Completed', '2026-10-16 20:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 247;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (247, 'Pending', 'Preparing', 4, '2026-10-16 19:32:00'), (247, 'Preparing', 'Served', 4, '2026-10-16 19:44:00'), (247, 'Served', 'Closed', 9, '2026-10-16 20:23:00');
COMMIT;

-- order 249 | DineFlow Kadıköy table 2 | 2026-10-16 20:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (249, 2, 5, NULL, '2026-10-16 20:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (249, 21, 1, NULL), (249, 11, 1, NULL), (249, 3, 1, NULL), (249, 8, 1, NULL), (249, 27, 1, NULL), (249, 26, 1, NULL), (249, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 249;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 249;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 249;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 249;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 249;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (249, 10, 1610.00, 'Card', 'Completed', '2026-10-16 21:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 249;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (249, 'Pending', 'Preparing', 5, '2026-10-16 20:08:00'), (249, 'Preparing', 'Served', 5, '2026-10-16 20:37:00'), (249, 'Served', 'Closed', 10, '2026-10-16 21:15:00');
COMMIT;

-- order 254 | DineFlow Beşiktaş table 1 | 2026-10-16 20:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (254, 11, 14, 40, '2026-10-16 20:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (254, 18, 1, NULL), (254, 26, 1, NULL), (254, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 254;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 254;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 254;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 254;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 254;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (254, 18, 615.00, 'Cash', 'Completed', '2026-10-16 22:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 254;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (254, 'Pending', 'Preparing', 14, '2026-10-16 20:58:00'), (254, 'Preparing', 'Served', 14, '2026-10-16 21:25:00'), (254, 'Served', 'Closed', 18, '2026-10-16 22:19:00');
COMMIT;

-- order 263 | DineFlow Beşiktaş table 3 | 2026-10-17 12:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (263, 13, 13, 32, '2026-10-17 12:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (263, 14, 1, NULL), (263, 18, 1, NULL), (263, 17, 1, NULL), (263, 16, 1, NULL), (263, 5, 2, NULL), (263, 26, 3, NULL), (263, 27, 2, NULL), (263, 31, 2, NULL), (263, 30, 1, NULL), (263, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 263;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 263;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 263;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 263;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 263;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (263, 18, 2720.00, 'Card', 'Completed', '2026-10-17 13:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 263;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (263, 'Pending', 'Preparing', 13, '2026-10-17 12:35:00'), (263, 'Preparing', 'Served', 13, '2026-10-17 13:00:00'), (263, 'Served', 'Closed', 18, '2026-10-17 13:33:00');
COMMIT;

-- order 260 | DineFlow Kadıköy table 3 | 2026-10-17 12:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (260, 3, 4, 20, '2026-10-17 12:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (260, 20, 2, NULL), (260, 13, 1, NULL), (260, 2, 1, NULL), (260, 4, 1, NULL), (260, 32, 1, NULL), (260, 27, 1, NULL), (260, 26, 2, NULL), (260, 29, 1, NULL), (260, 28, 1, NULL), (260, 23, 1, NULL), (260, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 260;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 260;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 260;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 260;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 260;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (260, 9, 2500.00, 'Card', 'Completed', '2026-10-17 14:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 260;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (260, 'Pending', 'Preparing', 4, '2026-10-17 12:52:00'), (260, 'Preparing', 'Served', 4, '2026-10-17 13:10:00'), (260, 'Served', 'Closed', 9, '2026-10-17 14:16:00');
COMMIT;

-- order 264 | DineFlow Beşiktaş table 1 | 2026-10-17 13:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (264, 11, 13, NULL, '2026-10-17 13:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (264, 13, 1, NULL), (264, 18, 1, NULL), (264, 30, 1, NULL), (264, 29, 2, NULL), (264, 27, 1, NULL), (264, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 264;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 264;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 264;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 264;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 264;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (264, 18, 1880.00, 'Card', 'Completed', '2026-10-17 14:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 264;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (264, 'Pending', 'Preparing', 13, '2026-10-17 13:40:00'), (264, 'Preparing', 'Served', 13, '2026-10-17 13:56:00'), (264, 'Served', 'Closed', 18, '2026-10-17 14:38:00');
COMMIT;

-- order 268 | DineFlow Şişli table 1 | 2026-10-17 14:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (268, 20, 20, 17, '2026-10-17 14:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (268, 16, 1, NULL), (268, 18, 1, NULL), (268, 1, 1, NULL), (268, 5, 1, NULL), (268, 8, 1, NULL), (268, 27, 1, NULL), (268, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 268;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 268;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 268;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 268;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 268;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (268, 25, 1620.00, 'Card', 'Completed', '2026-10-17 16:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 268;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (268, 'Pending', 'Preparing', 20, '2026-10-17 15:01:00'), (268, 'Preparing', 'Served', 20, '2026-10-17 15:21:00'), (268, 'Served', 'Closed', 25, '2026-10-17 16:04:00');
COMMIT;

-- order 270 | DineFlow Ankara Kızılay table 3 | 2026-10-17 16:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (270, 30, 27, NULL, '2026-10-17 16:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (270, 21, 1, NULL), (270, 12, 2, NULL), (270, 3, 1, NULL), (270, 2, 1, NULL), (270, 26, 1, NULL), (270, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 270;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 270;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 270;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 270;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 270;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (270, 30, 1890.00, 'Cash', 'Completed', '2026-10-17 18:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 270;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (270, 'Pending', 'Preparing', 27, '2026-10-17 16:39:00'), (270, 'Preparing', 'Served', 27, '2026-10-17 16:52:00'), (270, 'Served', 'Closed', 30, '2026-10-17 18:01:00');
COMMIT;

-- order 271 | DineFlow Ankara Kızılay table 1 | 2026-10-17 17:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (271, 28, 27, 21, '2026-10-17 17:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (271, 17, 1, NULL), (271, 21, 1, NULL), (271, 30, 1, NULL), (271, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 271;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 271;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 271;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 271;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 271;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (271, 30, 1350.00, 'Cash', 'Completed', '2026-10-17 18:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 271;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (271, 'Pending', 'Preparing', 27, '2026-10-17 17:10:00'), (271, 'Preparing', 'Served', 27, '2026-10-17 17:28:00'), (271, 'Served', 'Closed', 30, '2026-10-17 18:07:00');
COMMIT;

-- order 261 | DineFlow Kadıköy table 3 | 2026-10-17 17:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (261, 3, 5, 3, '2026-10-17 17:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (261, 11, 1, NULL), (261, 18, 1, NULL), (261, 7, 1, NULL), (261, 8, 1, NULL), (261, 26, 1, NULL), (261, 32, 1, NULL), (261, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 261;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 261;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 261;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 261;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 261;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (261, 9, 1395.00, 'Card', 'Completed', '2026-10-17 19:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 261;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (261, 'Pending', 'Preparing', 5, '2026-10-17 17:39:00'), (261, 'Preparing', 'Served', 5, '2026-10-17 17:58:00'), (261, 'Served', 'Closed', 9, '2026-10-17 19:01:00');
COMMIT;

-- order 265 | DineFlow Beşiktaş table 1 | 2026-10-17 17:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (265, 11, 14, 38, '2026-10-17 17:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (265, 16, 1, 'Sauce on the side'), (265, 13, 1, NULL), (265, 9, 1, NULL), (265, 7, 1, NULL), (265, 29, 1, NULL), (265, 26, 2, NULL), (265, 28, 1, NULL), (265, 24, 1, NULL), (265, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 265;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 265;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 265;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 265;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 265;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (265, 18, 940.00, 'Card', 'Completed', '2026-10-17 18:58:00'), (265, 18, 940.00, 'Card', 'Completed', '2026-10-17 18:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 265;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (265, 'Pending', 'Preparing', 14, '2026-10-17 17:50:00'), (265, 'Preparing', 'Served', 14, '2026-10-17 18:09:00'), (265, 'Served', 'Closed', 18, '2026-10-17 19:00:00');
COMMIT;

-- order 266 | DineFlow Beşiktaş table 3 | 2026-10-17 18:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (266, 13, 12, 29, '2026-10-17 18:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (266, 19, 1, NULL), (266, 13, 1, NULL), (266, 10, 1, NULL), (266, 8, 1, NULL), (266, 6, 1, NULL), (266, 30, 1, NULL), (266, 31, 4, NULL), (266, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 266;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 266;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 266;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 266;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 266;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (266, 17, 1990.00, 'Card', 'Completed', '2026-10-17 20:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 266;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (266, 'Pending', 'Preparing', 12, '2026-10-17 18:47:00'), (266, 'Preparing', 'Served', 12, '2026-10-17 19:16:00'), (266, 'Served', 'Closed', 17, '2026-10-17 20:19:00');
COMMIT;

-- order 269 | DineFlow Şişli table 3 | 2026-10-17 19:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (269, 22, 22, 12, '2026-10-17 19:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (269, 19, 1, NULL), (269, 20, 1, NULL), (269, 18, 1, NULL), (269, 17, 1, NULL), (269, 6, 1, NULL), (269, 5, 1, NULL), (269, 7, 1, NULL), (269, 31, 3, NULL), (269, 32, 1, NULL), (269, 27, 1, NULL), (269, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 269;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 269;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 269;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 269;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 269;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (269, 25, 2815.00, 'Card', 'Completed', '2026-10-17 20:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 269;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (269, 'Pending', 'Preparing', 22, '2026-10-17 19:41:00'), (269, 'Preparing', 'Served', 22, '2026-10-17 20:08:00'), (269, 'Served', 'Closed', 25, '2026-10-17 20:48:00');
COMMIT;

-- order 267 | DineFlow Beşiktaş table 1 | 2026-10-17 19:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (267, 11, 14, NULL, '2026-10-17 19:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (267, 16, 1, NULL), (267, 4, 1, NULL), (267, 6, 1, NULL), (267, 30, 1, NULL), (267, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 267;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 267;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 267;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 267;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 267;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (267, 18, 366.00, 'Cash', 'Completed', '2026-10-17 21:16:00'), (267, 18, 366.00, 'Card', 'Completed', '2026-10-17 21:17:00'), (267, 18, 368.00, 'Cash', 'Completed', '2026-10-17 21:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 267;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (267, 'Pending', 'Preparing', 14, '2026-10-17 19:50:00'), (267, 'Preparing', 'Served', 14, '2026-10-17 20:14:00'), (267, 'Served', 'Closed', 18, '2026-10-17 21:19:00');
COMMIT;

-- order 262 | DineFlow Kadıköy table 1 | 2026-10-17 21:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (262, 1, 4, NULL, '2026-10-17 21:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (262, 18, 1, NULL), (262, 8, 1, NULL), (262, 31, 1, NULL), (262, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 262;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 262;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 262;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 262;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 262;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (262, 9, 1005.00, 'Card', 'Completed', '2026-10-17 22:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 262;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (262, 'Pending', 'Preparing', 4, '2026-10-17 21:31:00'), (262, 'Preparing', 'Served', 4, '2026-10-17 21:51:00'), (262, 'Served', 'Closed', 9, '2026-10-17 23:00:00');
COMMIT;

-- order 278 | DineFlow Beşiktaş table 3 | 2026-10-18 11:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (278, 13, 14, 14, '2026-10-18 11:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (278, 18, 1, NULL), (278, 20, 1, NULL), (278, 16, 1, NULL), (278, 19, 1, NULL), (278, 6, 1, NULL), (278, 32, 1, NULL), (278, 29, 1, NULL), (278, 27, 1, NULL), (278, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 278;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 278;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 278;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 278;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 278;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (278, 18, 1130.00, 'Card', 'Completed', '2026-10-18 12:21:00'), (278, 18, 1130.00, 'Cash', 'Completed', '2026-10-18 12:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 278;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (278, 'Pending', 'Preparing', 14, '2026-10-18 11:18:00'), (278, 'Preparing', 'Served', 14, '2026-10-18 11:30:00'), (278, 'Served', 'Closed', 18, '2026-10-18 12:23:00');
COMMIT;

-- order 273 | DineFlow Kadıköy table 4 | 2026-10-18 12:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (273, 4, 2, 33, '2026-10-18 12:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (273, 16, 1, NULL), (273, 20, 1, NULL), (273, 17, 1, NULL), (273, 4, 1, NULL), (273, 30, 2, NULL), (273, 31, 1, NULL), (273, 32, 1, NULL), (273, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 273;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 273;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 273;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 273;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 273;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (273, 10, 1835.00, 'Card', 'Completed', '2026-10-18 13:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 273;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (273, 'Pending', 'Preparing', 2, '2026-10-18 12:10:00'), (273, 'Preparing', 'Served', 2, '2026-10-18 12:40:00'), (273, 'Served', 'Closed', 10, '2026-10-18 13:46:00');
COMMIT;

-- order 272 | DineFlow Kadıköy table 3 | 2026-10-18 12:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (272, 3, 2, NULL, '2026-10-18 12:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (272, 20, 1, NULL), (272, 17, 1, NULL), (272, 10, 1, NULL), (272, 32, 1, NULL), (272, 28, 1, NULL), (272, 31, 1, NULL), (272, 22, 2, NULL), (272, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 272;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 272;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 272;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 272;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 272;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (272, 9, 1162.00, 'Card', 'Completed', '2026-10-18 13:48:00'), (272, 9, 1163.00, 'Card', 'Completed', '2026-10-18 13:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 272;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (272, 'Pending', 'Preparing', 2, '2026-10-18 12:36:00'), (272, 'Preparing', 'Served', 2, '2026-10-18 12:51:00'), (272, 'Served', 'Closed', 9, '2026-10-18 13:50:00');
COMMIT;

-- order 280 | DineFlow Şişli table 6 | 2026-10-18 13:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (280, 25, 21, NULL, '2026-10-18 13:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (280, 16, 2, NULL), (280, 11, 1, NULL), (280, 19, 1, NULL), (280, 17, 1, NULL), (280, 2, 2, NULL), (280, 4, 1, NULL), (280, 7, 1, NULL), (280, 5, 1, NULL), (280, 8, 1, NULL), (280, 30, 3, NULL), (280, 26, 2, NULL), (280, 27, 1, NULL), (280, 31, 1, NULL), (280, 28, 1, NULL), (280, 32, 2, NULL), (280, 23, 2, NULL), (280, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 280;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 280;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 280;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 280;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 280;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (280, 25, 4505.00, 'Other', 'Completed', '2026-10-18 14:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 280;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (280, 'Pending', 'Preparing', 21, '2026-10-18 13:08:00'), (280, 'Preparing', 'Served', 21, '2026-10-18 13:23:00'), (280, 'Served', 'Closed', 25, '2026-10-18 14:09:00');
COMMIT;

-- order 275 | DineFlow Kadıköy table 7 | 2026-10-18 13:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (275, 7, 4, NULL, '2026-10-18 13:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (275, 20, 1, NULL), (275, 16, 1, NULL), (275, 19, 1, 'Well done'), (275, 2, 1, NULL), (275, 4, 1, NULL), (275, 6, 1, NULL), (275, 26, 2, NULL), (275, 31, 2, NULL), (275, 27, 1, NULL), (275, 28, 1, NULL), (275, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 275;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 275;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 275;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 275;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 275;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (275, 10, 2450.00, 'Card', 'Completed', '2026-10-18 14:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 275;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (275, 'Pending', 'Preparing', 4, '2026-10-18 13:11:00'), (275, 'Preparing', 'Served', 4, '2026-10-18 13:36:00'), (275, 'Served', 'Closed', 10, '2026-10-18 14:41:00');
COMMIT;

-- order 274 | DineFlow Kadıköy table 5 | 2026-10-18 13:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (274, 5, 2, 20, '2026-10-18 13:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (274, 19, 1, NULL), (274, 13, 1, NULL), (274, 16, 1, NULL), (274, 17, 1, NULL), (274, 5, 2, NULL), (274, 27, 3, NULL), (274, 30, 1, NULL), (274, 26, 4, NULL), (274, 23, 1, NULL), (274, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 274;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 274;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 274;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 274;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 274;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (274, 9, 3190.00, 'Card', 'Completed', '2026-10-18 14:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 274;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (274, 'Pending', 'Preparing', 2, '2026-10-18 13:17:00'), (274, 'Preparing', 'Served', 2, '2026-10-18 13:45:00'), (274, 'Served', 'Closed', 9, '2026-10-18 14:13:00');
COMMIT;

-- order 279 | DineFlow Beşiktaş table 1 | 2026-10-18 18:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (279, 11, 13, 37, '2026-10-18 18:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (279, 15, 1, NULL), (279, 1, 1, NULL), (279, 9, 1, NULL), (279, 28, 1, NULL), (279, 26, 2, NULL), (279, 32, 1, NULL), (279, 22, 1, NULL), (279, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 279;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 279;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 279;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 279;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 279;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (279, 17, 645.00, 'Card', 'Completed', '2026-10-18 19:08:00'), (279, 17, 645.00, 'Cash', 'Completed', '2026-10-18 19:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 279;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (279, 'Pending', 'Preparing', 13, '2026-10-18 18:10:00'), (279, 'Preparing', 'Served', 13, '2026-10-18 18:30:00'), (279, 'Served', 'Closed', 17, '2026-10-18 19:10:00');
COMMIT;

-- order 276 | DineFlow Kadıköy table 1 | 2026-10-18 19:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (276, 1, 5, NULL, '2026-10-18 19:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (276, 18, 1, 'Well done'), (276, 1, 1, NULL), (276, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 276;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 276;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 276;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 276;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 276;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (276, 10, 730.00, 'Card', 'Completed', '2026-10-18 20:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 276;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (276, 'Pending', 'Preparing', 5, '2026-10-18 19:14:00'), (276, 'Preparing', 'Served', 5, '2026-10-18 19:36:00'), (276, 'Served', 'Closed', 10, '2026-10-18 20:14:00');
COMMIT;

-- order 281 | DineFlow Şişli table 3 | 2026-10-18 19:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (281, 22, 21, 3, '2026-10-18 19:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (281, 16, 1, NULL), (281, 12, 1, NULL), (281, 19, 1, NULL), (281, 2, 2, NULL), (281, 6, 1, NULL), (281, 8, 1, NULL), (281, 9, 1, NULL), (281, 30, 2, NULL), (281, 26, 2, NULL), (281, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 281;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 281;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 281;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 281;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 281;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (281, 25, 2230.00, 'Card', 'Completed', '2026-10-18 20:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 281;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (281, 'Pending', 'Preparing', 21, '2026-10-18 19:33:00'), (281, 'Preparing', 'Served', 21, '2026-10-18 20:02:00'), (281, 'Served', 'Closed', 25, '2026-10-18 20:46:00');
COMMIT;

-- order 282 | DineFlow Şişli table 1 | 2026-10-18 20:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (282, 20, 21, 39, '2026-10-18 20:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (282, 13, 1, NULL), (282, 3, 1, NULL), (282, 1, 1, NULL), (282, 6, 1, NULL), (282, 30, 1, NULL), (282, 26, 1, NULL), (282, 31, 1, NULL), (282, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 282;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 282;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 282;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 282;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 282;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (282, 25, 812.00, 'Card', 'Completed', '2026-10-18 21:29:00'), (282, 25, 813.00, 'Card', 'Completed', '2026-10-18 21:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 282;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (282, 'Pending', 'Preparing', 21, '2026-10-18 20:05:00'), (282, 'Preparing', 'Served', 21, '2026-10-18 20:25:00'), (282, 'Served', 'Closed', 25, '2026-10-18 21:31:00');
COMMIT;

-- order 277 | DineFlow Kadıköy table 1 | 2026-10-18 21:05 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (277, 1, 3, NULL, '2026-10-18 21:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (277, 12, 1, NULL), (277, 20, 1, NULL), (277, 28, 1, NULL), (277, 31, 1, NULL), (277, 30, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 277;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (277, 'Pending', 'Cancelled', 3, '2026-10-18 21:09:00');
COMMIT;

-- order 287 | DineFlow Ankara Kızılay table 1 | 2026-10-19 12:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (287, 28, 27, NULL, '2026-10-19 12:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (287, 16, 1, NULL), (287, 6, 1, NULL), (287, 9, 1, NULL), (287, 31, 1, NULL), (287, 27, 1, NULL), (287, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 287;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 287;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 287;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 287;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 287;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (287, 30, 915.00, 'Cash', 'Completed', '2026-10-19 14:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 287;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (287, 'Pending', 'Preparing', 27, '2026-10-19 12:58:00'), (287, 'Preparing', 'Served', 27, '2026-10-19 13:22:00'), (287, 'Served', 'Closed', 30, '2026-10-19 14:18:00');
COMMIT;

-- order 286 | DineFlow Şişli table 3 | 2026-10-19 19:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (286, 22, 20, 42, '2026-10-19 19:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (286, 13, 1, NULL), (286, 14, 1, NULL), (286, 16, 1, NULL), (286, 15, 1, NULL), (286, 6, 2, NULL), (286, 5, 1, NULL), (286, 31, 3, NULL), (286, 28, 2, NULL), (286, 27, 2, NULL), (286, 23, 2, NULL), (286, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 286;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 286;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 286;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 286;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 286;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (286, 25, 3475.00, 'Card', 'Failed', '2026-10-19 20:48:00'), (286, 25, 3475.00, 'Cash', 'Completed', '2026-10-19 20:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 286;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (286, 'Pending', 'Preparing', 20, '2026-10-19 19:23:00'), (286, 'Preparing', 'Served', 20, '2026-10-19 19:44:00'), (286, 'Served', 'Closed', 25, '2026-10-19 20:50:00');
COMMIT;

-- order 284 | DineFlow Beşiktaş table 1 | 2026-10-19 19:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (284, 11, 12, NULL, '2026-10-19 19:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (284, 20, 1, NULL), (284, 13, 1, NULL), (284, 5, 1, NULL), (284, 27, 1, NULL), (284, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 284;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 284;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 284;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 284;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 284;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (284, 18, 413.00, 'Card', 'Completed', '2026-10-19 20:45:00'), (284, 18, 413.00, 'Cash', 'Completed', '2026-10-19 20:46:00'), (284, 18, 414.00, 'Card', 'Completed', '2026-10-19 20:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 284;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (284, 'Pending', 'Preparing', 12, '2026-10-19 19:24:00'), (284, 'Preparing', 'Served', 12, '2026-10-19 19:40:00'), (284, 'Served', 'Closed', 18, '2026-10-19 20:48:00');
COMMIT;

-- order 283 | DineFlow Beşiktaş table 3 | 2026-10-19 19:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (283, 13, 14, NULL, '2026-10-19 19:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (283, 10, 1, NULL), (283, 12, 1, 'Extra spicy'), (283, 21, 1, NULL), (283, 28, 2, NULL), (283, 26, 1, NULL), (283, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 283;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 283;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 283;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 283;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 283;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (283, 18, 1790.00, 'Card', 'Completed', '2026-10-19 21:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 283;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (283, 'Pending', 'Preparing', 14, '2026-10-19 19:46:00'), (283, 'Preparing', 'Served', 14, '2026-10-19 20:09:00'), (283, 'Served', 'Closed', 18, '2026-10-19 21:19:00');
COMMIT;

-- order 285 | DineFlow Beşiktaş table 4 | 2026-10-19 20:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (285, 14, 12, 43, '2026-10-19 20:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (285, 15, 1, NULL), (285, 13, 1, NULL), (285, 20, 1, NULL), (285, 1, 2, NULL), (285, 9, 1, NULL), (285, 7, 1, NULL), (285, 26, 2, NULL), (285, 27, 1, NULL), (285, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 285;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 285;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 285;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 285;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 285;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (285, 18, 2100.00, 'Card', 'Completed', '2026-10-19 21:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 285;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (285, 'Pending', 'Preparing', 12, '2026-10-19 20:20:00'), (285, 'Preparing', 'Served', 12, '2026-10-19 20:48:00'), (285, 'Served', 'Closed', 18, '2026-10-19 21:26:00');
COMMIT;

-- order 288 | DineFlow Kadıköy table 1 | 2026-10-20 13:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (288, 1, 2, NULL, '2026-10-20 13:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (288, 13, 1, NULL), (288, 17, 1, 'Extra spicy'), (288, 6, 1, NULL), (288, 31, 2, NULL), (288, 27, 1, NULL), (288, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 288;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 288;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 288;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 288;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 288;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (288, 9, 443.00, 'Card', 'Completed', '2026-10-20 15:00:00'), (288, 9, 443.00, 'Card', 'Completed', '2026-10-20 15:01:00'), (288, 9, 444.00, 'Cash', 'Completed', '2026-10-20 15:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 288;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (288, 'Pending', 'Preparing', 2, '2026-10-20 13:40:00'), (288, 'Preparing', 'Served', 2, '2026-10-20 13:56:00'), (288, 'Served', 'Closed', 9, '2026-10-20 15:03:00');
COMMIT;

-- order 295 | DineFlow Ankara Kızılay table 1 | 2026-10-20 15:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (295, 28, 27, 31, '2026-10-20 15:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (295, 21, 1, NULL), (295, 32, 1, NULL), (295, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 295;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 295;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 295;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 295;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 295;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (295, 30, 940.00, 'Card', 'Completed', '2026-10-20 16:43:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 295;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (295, 'Pending', 'Preparing', 27, '2026-10-20 15:29:00'), (295, 'Preparing', 'Served', 27, '2026-10-20 15:51:00'), (295, 'Served', 'Closed', 30, '2026-10-20 16:44:00');
COMMIT;

-- order 294 | DineFlow Şişli table 1 | 2026-10-20 15:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (294, 20, 22, 26, '2026-10-20 15:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (294, 21, 1, NULL), (294, 20, 1, NULL), (294, 3, 1, NULL), (294, 7, 1, NULL), (294, 28, 2, NULL), (294, 26, 1, NULL), (294, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 294;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 294;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 294;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 294;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 294;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (294, 25, 1680.00, 'Card', 'Completed', '2026-10-20 16:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 294;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (294, 'Pending', 'Preparing', 22, '2026-10-20 15:38:00'), (294, 'Preparing', 'Served', 22, '2026-10-20 16:04:00'), (294, 'Served', 'Closed', 25, '2026-10-20 16:37:00');
COMMIT;

-- order 291 | DineFlow Beşiktaş table 1 | 2026-10-20 16:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (291, 11, 12, NULL, '2026-10-20 16:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (291, 17, 1, NULL), (291, 18, 1, NULL), (291, 1, 1, NULL), (291, 2, 1, NULL), (291, 27, 2, NULL), (291, 26, 1, NULL), (291, 30, 1, NULL), (291, 22, 1, NULL), (291, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 291;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 291;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 291;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 291;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 291;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (291, 18, 2030.00, 'Card', 'Completed', '2026-10-20 18:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 291;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (291, 'Pending', 'Preparing', 12, '2026-10-20 16:57:00'), (291, 'Preparing', 'Served', 12, '2026-10-20 17:26:00'), (291, 'Served', 'Closed', 18, '2026-10-20 18:35:00');
COMMIT;

-- order 292 | DineFlow Beşiktaş table 1 | 2026-10-20 19:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (292, 11, 13, NULL, '2026-10-20 19:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (292, 18, 1, NULL), (292, 27, 1, NULL), (292, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 292;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 292;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 292;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 292;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 292;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (292, 18, 296.00, 'Card', 'Completed', '2026-10-20 19:54:00'), (292, 18, 296.00, 'Card', 'Completed', '2026-10-20 19:55:00'), (292, 18, 298.00, 'Cash', 'Completed', '2026-10-20 19:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 292;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (292, 'Pending', 'Preparing', 13, '2026-10-20 19:07:00'), (292, 'Preparing', 'Served', 13, '2026-10-20 19:25:00'), (292, 'Served', 'Closed', 18, '2026-10-20 19:57:00');
COMMIT;

-- order 293 | DineFlow Beşiktaş table 2 | 2026-10-20 19:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (293, 12, 13, 42, '2026-10-20 19:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (293, 20, 1, 'No onions'), (293, 7, 1, NULL), (293, 5, 1, NULL), (293, 32, 1, NULL), (293, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 293;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 293;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 293;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 293;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 293;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (293, 18, 910.00, 'Card', 'Completed', '2026-10-20 20:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 293;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (293, 'Pending', 'Preparing', 13, '2026-10-20 19:31:00'), (293, 'Preparing', 'Served', 13, '2026-10-20 19:48:00'), (293, 'Served', 'Closed', 18, '2026-10-20 20:40:00');
COMMIT;

-- order 289 | DineFlow Kadıköy table 3 | 2026-10-20 19:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (289, 3, 2, 16, '2026-10-20 19:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (289, 14, 1, NULL), (289, 12, 1, 'Extra spicy'), (289, 20, 1, NULL), (289, 17, 1, NULL), (289, 6, 1, NULL), (289, 26, 2, NULL), (289, 27, 1, NULL), (289, 28, 1, NULL), (289, 29, 1, NULL), (289, 22, 1, NULL), (289, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 289;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 289;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 289;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 289;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 289;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (289, 10, 2480.00, 'Card', 'Completed', '2026-10-20 21:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 289;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (289, 'Pending', 'Preparing', 2, '2026-10-20 19:48:00'), (289, 'Preparing', 'Served', 2, '2026-10-20 20:17:00'), (289, 'Served', 'Closed', 10, '2026-10-20 21:18:00');
COMMIT;

-- order 290 | DineFlow Kadıköy table 1 | 2026-10-20 20:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (290, 1, 2, 30, '2026-10-20 20:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (290, 17, 1, NULL), (290, 21, 1, NULL), (290, 2, 1, NULL), (290, 1, 1, NULL), (290, 28, 1, NULL), (290, 29, 1, NULL), (290, 26, 1, NULL), (290, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 290;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 290;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 290;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 290;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 290;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (290, 10, 1710.00, 'Card', 'Completed', '2026-10-20 21:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 290;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (290, 'Pending', 'Preparing', 2, '2026-10-20 20:49:00'), (290, 'Preparing', 'Served', 2, '2026-10-20 21:09:00'), (290, 'Served', 'Closed', 10, '2026-10-20 21:56:00');
COMMIT;

-- order 296 | DineFlow Kadıköy table 1 | 2026-10-21 12:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (296, 1, 5, 31, '2026-10-21 12:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (296, 13, 1, NULL), (296, 2, 1, NULL), (296, 1, 1, NULL), (296, 8, 1, NULL), (296, 27, 2, NULL), (296, 31, 1, NULL), (296, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 296;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 296;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 296;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 296;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 296;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (296, 10, 1335.00, 'Other', 'Completed', '2026-10-21 14:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 296;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (296, 'Pending', 'Preparing', 5, '2026-10-21 12:43:00'), (296, 'Preparing', 'Served', 5, '2026-10-21 13:01:00'), (296, 'Served', 'Closed', 10, '2026-10-21 14:03:00');
COMMIT;

-- order 301 | DineFlow Beşiktaş table 3 | 2026-10-21 12:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (301, 13, 13, NULL, '2026-10-21 12:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (301, 16, 1, NULL), (301, 12, 1, NULL), (301, 13, 1, NULL), (301, 17, 1, NULL), (301, 6, 1, NULL), (301, 5, 1, NULL), (301, 31, 2, NULL), (301, 30, 2, NULL), (301, 28, 1, NULL), (301, 27, 1, NULL), (301, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 301;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 301;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 301;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 301;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 301;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (301, 18, 2600.00, 'Card', 'Completed', '2026-10-21 14:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 301;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (301, 'Pending', 'Preparing', 13, '2026-10-21 12:56:00'), (301, 'Preparing', 'Served', 13, '2026-10-21 13:16:00'), (301, 'Served', 'Closed', 18, '2026-10-21 14:19:00');
COMMIT;

-- order 303 | DineFlow Beşiktaş table 1 | 2026-10-21 13:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (303, 11, 14, 35, '2026-10-21 13:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (303, 16, 1, NULL), (303, 20, 1, NULL), (303, 1, 1, NULL), (303, 32, 1, NULL), (303, 28, 2, NULL), (303, 30, 1, NULL), (303, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 303;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 303;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 303;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 303;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 303;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (303, 17, 593.00, 'Card', 'Completed', '2026-10-21 14:34:00'), (303, 17, 593.00, 'Cash', 'Completed', '2026-10-21 14:35:00'), (303, 17, 594.00, 'Card', 'Completed', '2026-10-21 14:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 303;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (303, 'Pending', 'Preparing', 14, '2026-10-21 13:29:00'), (303, 'Preparing', 'Served', 14, '2026-10-21 13:51:00'), (303, 'Served', 'Closed', 17, '2026-10-21 14:37:00');
COMMIT;

-- order 302 | DineFlow Beşiktaş table 4 | 2026-10-21 13:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (302, 14, 12, NULL, '2026-10-21 13:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (302, 16, 2, NULL), (302, 11, 1, NULL), (302, 15, 1, NULL), (302, 26, 3, NULL), (302, 28, 2, NULL), (302, 31, 1, NULL), (302, 27, 1, NULL), (302, 22, 1, NULL), (302, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 302;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 302;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 302;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 302;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 302;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (302, 17, 2485.00, 'Card', 'Completed', '2026-10-21 14:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 302;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (302, 'Pending', 'Preparing', 12, '2026-10-21 13:29:00'), (302, 'Preparing', 'Served', 12, '2026-10-21 13:52:00'), (302, 'Served', 'Closed', 17, '2026-10-21 14:45:00');
COMMIT;

-- order 297 | DineFlow Kadıköy table 1 | 2026-10-21 17:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (297, 1, 3, NULL, '2026-10-21 17:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (297, 18, 1, NULL), (297, 16, 1, NULL), (297, 4, 1, NULL), (297, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 297;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 297;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 297;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 297;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 297;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (297, 10, 1250.00, 'Cash', 'Completed', '2026-10-21 18:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 297;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (297, 'Pending', 'Preparing', 3, '2026-10-21 17:22:00'), (297, 'Preparing', 'Served', 3, '2026-10-21 17:49:00'), (297, 'Served', 'Closed', 10, '2026-10-21 18:38:00');
COMMIT;

-- order 298 | DineFlow Kadıköy table 1 | 2026-10-21 19:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (298, 1, 2, 22, '2026-10-21 19:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (298, 16, 1, NULL), (298, 21, 1, NULL), (298, 4, 1, NULL), (298, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 298;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 298;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 298;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 298;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 298;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (298, 10, 470.00, 'Card', 'Completed', '2026-10-21 21:03:00'), (298, 10, 470.00, 'Card', 'Completed', '2026-10-21 21:04:00'), (298, 10, 470.00, 'Card', 'Completed', '2026-10-21 21:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 298;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (298, 'Pending', 'Preparing', 2, '2026-10-21 19:38:00'), (298, 'Preparing', 'Served', 2, '2026-10-21 20:01:00'), (298, 'Served', 'Closed', 10, '2026-10-21 21:06:00');
COMMIT;

-- order 304 | DineFlow Ankara Kızılay table 1 | 2026-10-21 20:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (304, 28, 27, NULL, '2026-10-21 20:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (304, 18, 1, NULL), (304, 4, 1, NULL), (304, 7, 1, NULL), (304, 5, 1, NULL), (304, 27, 1, NULL), (304, 29, 1, NULL), (304, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 304;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 304;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 304;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 304;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 304;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (304, 30, 1430.00, 'Card', 'Completed', '2026-10-21 21:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 304;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (304, 'Pending', 'Preparing', 27, '2026-10-21 20:30:00'), (304, 'Preparing', 'Served', 27, '2026-10-21 20:57:00'), (304, 'Served', 'Closed', 30, '2026-10-21 21:47:00');
COMMIT;

-- order 299 | DineFlow Kadıköy table 2 | 2026-10-21 20:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (299, 2, 2, NULL, '2026-10-21 20:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (299, 12, 1, NULL), (299, 13, 1, NULL), (299, 4, 1, NULL), (299, 2, 1, NULL), (299, 28, 2, NULL), (299, 23, 1, NULL), (299, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 299;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 299;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 299;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 299;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 299;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (299, 10, 1790.00, 'Card', 'Completed', '2026-10-21 21:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 299;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (299, 'Pending', 'Preparing', 2, '2026-10-21 20:42:00'), (299, 'Preparing', 'Served', 2, '2026-10-21 21:09:00'), (299, 'Served', 'Closed', 10, '2026-10-21 21:52:00');
COMMIT;

-- order 300 | DineFlow Kadıköy table 3 | 2026-10-21 21:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (300, 3, 5, NULL, '2026-10-21 21:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (300, 18, 1, NULL), (300, 19, 1, NULL), (300, 16, 1, NULL), (300, 3, 1, NULL), (300, 2, 1, NULL), (300, 1, 1, NULL), (300, 8, 1, NULL), (300, 31, 1, NULL), (300, 29, 2, NULL), (300, 28, 1, NULL), (300, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 300;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 300;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 300;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 300;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 300;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (300, 10, 2505.00, 'Card', 'Completed', '2026-10-21 22:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 300;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (300, 'Pending', 'Preparing', 5, '2026-10-21 21:58:00'), (300, 'Preparing', 'Served', 5, '2026-10-21 22:13:00'), (300, 'Served', 'Closed', 10, '2026-10-21 22:45:00');
COMMIT;

-- order 307 | DineFlow Beşiktaş table 3 | 2026-10-22 12:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (307, 13, 14, NULL, '2026-10-22 12:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (307, 16, 1, NULL), (307, 13, 1, NULL), (307, 17, 1, NULL), (307, 27, 2, NULL), (307, 32, 1, NULL), (307, 31, 1, NULL), (307, 29, 1, NULL), (307, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 307;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 307;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 307;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 307;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 307;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (307, 18, 932.00, 'Card', 'Completed', '2026-10-22 13:34:00'), (307, 18, 933.00, 'Cash', 'Completed', '2026-10-22 13:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 307;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (307, 'Pending', 'Preparing', 14, '2026-10-22 12:14:00'), (307, 'Preparing', 'Served', 14, '2026-10-22 12:36:00'), (307, 'Served', 'Closed', 18, '2026-10-22 13:36:00');
COMMIT;

-- order 312 | DineFlow Ankara Kızılay table 1 | 2026-10-22 13:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (312, 28, 28, NULL, '2026-10-22 13:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (312, 17, 1, NULL), (312, 1, 1, NULL), (312, 6, 1, NULL), (312, 31, 1, NULL), (312, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 312;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 312;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 312;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 312;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 312;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (312, 30, 1025.00, 'Cash', 'Completed', '2026-10-22 14:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 312;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (312, 'Pending', 'Preparing', 28, '2026-10-22 13:26:00'), (312, 'Preparing', 'Served', 28, '2026-10-22 13:54:00'), (312, 'Served', 'Closed', 30, '2026-10-22 14:46:00');
COMMIT;

-- order 305 | DineFlow Kadıköy table 1 | 2026-10-22 13:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (305, 1, 3, NULL, '2026-10-22 13:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (305, 13, 2, NULL), (305, 4, 1, NULL), (305, 5, 1, NULL), (305, 9, 1, NULL), (305, 31, 1, NULL), (305, 28, 1, NULL), (305, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 305;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 305;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 305;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 305;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 305;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (305, 9, 1685.00, 'Cash', 'Completed', '2026-10-22 14:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 305;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (305, 'Pending', 'Preparing', 3, '2026-10-22 13:42:00'), (305, 'Preparing', 'Served', 3, '2026-10-22 14:04:00'), (305, 'Served', 'Closed', 9, '2026-10-22 14:43:00');
COMMIT;

-- order 308 | DineFlow Beşiktaş table 3 | 2026-10-22 13:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (308, 13, 13, NULL, '2026-10-22 13:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (308, 16, 1, NULL), (308, 13, 1, NULL), (308, 12, 1, NULL), (308, 1, 2, NULL), (308, 30, 1, NULL), (308, 27, 2, NULL), (308, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 308;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 308;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 308;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 308;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 308;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (308, 18, 1960.00, 'Card', 'Completed', '2026-10-22 14:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 308;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (308, 'Pending', 'Preparing', 13, '2026-10-22 13:59:00'), (308, 'Preparing', 'Served', 13, '2026-10-22 14:23:00'), (308, 'Served', 'Closed', 18, '2026-10-22 14:59:00');
COMMIT;

-- order 310 | DineFlow Şişli table 3 | 2026-10-22 14:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (310, 22, 20, NULL, '2026-10-22 14:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (310, 18, 2, NULL), (310, 9, 1, NULL), (310, 8, 1, NULL), (310, 32, 1, NULL), (310, 29, 1, NULL), (310, 26, 2, NULL), (310, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 310;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 310;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 310;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 310;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 310;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (310, 25, 1700.00, 'Card', 'Completed', '2026-10-22 15:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 310;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (310, 'Pending', 'Preparing', 20, '2026-10-22 14:05:00'), (310, 'Preparing', 'Served', 20, '2026-10-22 14:28:00'), (310, 'Served', 'Closed', 25, '2026-10-22 15:17:00');
COMMIT;

-- order 306 | DineFlow Kadıköy table 1 | 2026-10-22 17:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (306, 1, 2, 17, '2026-10-22 17:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (306, 21, 1, 'Extra spicy'), (306, 16, 1, NULL), (306, 1, 1, NULL), (306, 7, 1, NULL), (306, 28, 2, NULL), (306, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 306;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 306;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 306;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 306;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 306;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (306, 9, 1670.00, 'Card', 'Completed', '2026-10-22 18:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 306;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (306, 'Pending', 'Preparing', 2, '2026-10-22 17:16:00'), (306, 'Preparing', 'Served', 2, '2026-10-22 17:37:00'), (306, 'Served', 'Closed', 9, '2026-10-22 18:15:00');
COMMIT;

-- order 313 | DineFlow Ankara Kızılay table 3 | 2026-10-22 19:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (313, 30, 27, 16, '2026-10-22 19:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (313, 15, 1, NULL), (313, 16, 2, NULL), (313, 1, 1, NULL), (313, 7, 1, NULL), (313, 5, 1, NULL), (313, 9, 1, NULL), (313, 28, 3, NULL), (313, 27, 1, NULL), (313, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 313;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 313;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 313;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 313;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 313;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (313, 30, 2200.00, 'Cash', 'Completed', '2026-10-22 20:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 313;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (313, 'Pending', 'Preparing', 27, '2026-10-22 19:12:00'), (313, 'Preparing', 'Served', 27, '2026-10-22 19:31:00'), (313, 'Served', 'Closed', 30, '2026-10-22 20:26:00');
COMMIT;

-- order 311 | DineFlow Şişli table 1 | 2026-10-22 19:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (311, 20, 20, NULL, '2026-10-22 19:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (311, 10, 1, NULL), (311, 21, 1, NULL), (311, 1, 1, NULL), (311, 2, 1, NULL), (311, 5, 1, NULL), (311, 7, 1, NULL), (311, 30, 1, NULL), (311, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 311;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 311;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 311;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 311;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 311;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (311, 25, 1990.00, 'Card', 'Completed', '2026-10-22 20:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 311;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (311, 'Pending', 'Preparing', 20, '2026-10-22 19:16:00'), (311, 'Preparing', 'Served', 20, '2026-10-22 19:32:00'), (311, 'Served', 'Closed', 25, '2026-10-22 20:27:00');
COMMIT;

-- order 309 | DineFlow Beşiktaş table 1 | 2026-10-22 22:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (309, 11, 13, NULL, '2026-10-22 22:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (309, 20, 2, NULL), (309, 2, 1, NULL), (309, 4, 1, NULL), (309, 9, 1, NULL), (309, 26, 1, NULL), (309, 27, 1, NULL), (309, 31, 1, NULL), (309, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 309;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 309;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 309;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 309;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 309;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (309, 17, 1495.00, 'Cash', 'Completed', '2026-10-22 23:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 309;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (309, 'Pending', 'Preparing', 13, '2026-10-22 22:28:00'), (309, 'Preparing', 'Served', 13, '2026-10-22 22:45:00'), (309, 'Served', 'Closed', 17, '2026-10-22 23:46:00');
COMMIT;

-- order 315 | DineFlow Beşiktaş table 3 | 2026-10-23 12:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (315, 13, 12, NULL, '2026-10-23 12:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (315, 11, 1, 'Well done'), (315, 18, 1, NULL), (315, 10, 1, NULL), (315, 4, 1, NULL), (315, 1, 1, NULL), (315, 29, 1, NULL), (315, 32, 1, NULL), (315, 28, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 315;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 315;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 315;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 315;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 315;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (315, 17, 2030.00, 'Card', 'Completed', '2026-10-23 13:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 315;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (315, 'Pending', 'Preparing', 12, '2026-10-23 12:09:00'), (315, 'Preparing', 'Served', 12, '2026-10-23 12:25:00'), (315, 'Served', 'Closed', 17, '2026-10-23 13:32:00');
COMMIT;

-- order 319 | DineFlow Şişli table 1 | 2026-10-23 12:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (319, 20, 20, 32, '2026-10-23 12:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (319, 20, 1, NULL), (319, 16, 1, NULL), (319, 26, 1, NULL), (319, 27, 1, NULL), (319, 32, 1, NULL), (319, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 319;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 319;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 319;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 319;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 319;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (319, 25, 1115.00, 'Card', 'Completed', '2026-10-23 13:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 319;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (319, 'Pending', 'Preparing', 20, '2026-10-23 12:33:00'), (319, 'Preparing', 'Served', 20, '2026-10-23 12:56:00'), (319, 'Served', 'Closed', 25, '2026-10-23 13:23:00');
COMMIT;

-- order 316 | DineFlow Beşiktaş table 4 | 2026-10-23 13:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (316, 14, 13, 7, '2026-10-23 13:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (316, 16, 1, NULL), (316, 11, 1, NULL), (316, 21, 1, NULL), (316, 3, 1, NULL), (316, 28, 2, NULL), (316, 26, 1, NULL), (316, 31, 1, NULL), (316, 27, 1, NULL), (316, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 316;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 316;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 316;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 316;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 316;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (316, 17, 2525.00, 'Cash', 'Completed', '2026-10-23 14:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 316;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (316, 'Pending', 'Preparing', 13, '2026-10-23 13:16:00'), (316, 'Preparing', 'Served', 13, '2026-10-23 13:38:00'), (316, 'Served', 'Closed', 17, '2026-10-23 14:38:00');
COMMIT;

-- order 321 | DineFlow Ankara Kızılay table 6 | 2026-10-23 18:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (321, 33, 27, NULL, '2026-10-23 18:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (321, 16, 1, 'No onions'), (321, 18, 1, NULL), (321, 19, 2, NULL), (321, 13, 1, NULL), (321, 17, 1, NULL), (321, 28, 4, NULL), (321, 27, 2, NULL), (321, 26, 2, NULL), (321, 30, 1, NULL), (321, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 321;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 321;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 321;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 321;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 321;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (321, 30, 3430.00, 'Cash', 'Completed', '2026-10-23 19:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 321;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (321, 'Pending', 'Preparing', 27, '2026-10-23 18:07:00'), (321, 'Preparing', 'Served', 27, '2026-10-23 18:27:00'), (321, 'Served', 'Closed', 30, '2026-10-23 19:04:00');
COMMIT;

-- order 314 | DineFlow Kadıköy table 3 | 2026-10-23 18:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (314, 3, 2, NULL, '2026-10-23 18:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (314, 21, 1, NULL), (314, 18, 1, NULL), (314, 19, 1, NULL), (314, 16, 1, NULL), (314, 2, 2, NULL), (314, 4, 2, NULL), (314, 8, 1, NULL), (314, 5, 1, NULL), (314, 27, 1, NULL), (314, 31, 1, NULL), (314, 28, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 314;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 314;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 314;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 314;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 314;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (314, 10, 3315.00, 'Cash', 'Completed', '2026-10-23 19:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 314;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (314, 'Pending', 'Preparing', 2, '2026-10-23 18:45:00'), (314, 'Preparing', 'Served', 2, '2026-10-23 19:11:00'), (314, 'Served', 'Closed', 10, '2026-10-23 19:46:00');
COMMIT;

-- order 317 | DineFlow Beşiktaş table 1 | 2026-10-23 19:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (317, 11, 13, 16, '2026-10-23 19:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (317, 18, 2, 'Extra spicy'), (317, 27, 2, NULL), (317, 29, 1, NULL), (317, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 317;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 317;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 317;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 317;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 317;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (317, 18, 1510.00, 'Card', 'Completed', '2026-10-23 19:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 317;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (317, 'Pending', 'Preparing', 13, '2026-10-23 19:15:00'), (317, 'Preparing', 'Served', 13, '2026-10-23 19:28:00'), (317, 'Served', 'Closed', 18, '2026-10-23 19:57:00');
COMMIT;

-- order 320 | DineFlow Şişli table 1 | 2026-10-23 19:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (320, 20, 22, NULL, '2026-10-23 19:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (320, 14, 1, NULL), (320, 19, 1, NULL), (320, 7, 1, NULL), (320, 6, 1, NULL), (320, 30, 1, NULL), (320, 28, 1, NULL), (320, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 320;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 320;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 320;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 320;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 320;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (320, 25, 1640.00, 'Card', 'Completed', '2026-10-23 20:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 320;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (320, 'Pending', 'Preparing', 22, '2026-10-23 19:35:00'), (320, 'Preparing', 'Served', 22, '2026-10-23 20:05:00'), (320, 'Served', 'Closed', 25, '2026-10-23 20:38:00');
COMMIT;

-- order 318 | DineFlow Beşiktaş table 3 | 2026-10-23 22:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (318, 13, 14, 14, '2026-10-23 22:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (318, 15, 1, NULL), (318, 12, 2, NULL), (318, 20, 1, NULL), (318, 6, 1, NULL), (318, 26, 1, NULL), (318, 28, 1, NULL), (318, 32, 1, NULL), (318, 29, 1, NULL), (318, 23, 2, NULL), (318, 22, 1, NULL), (318, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 318;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 318;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 318;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 318;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 318;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (318, 18, 2720.00, 'Card', 'Completed', '2026-10-23 23:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 318;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (318, 'Pending', 'Preparing', 14, '2026-10-23 22:50:00'), (318, 'Preparing', 'Served', 14, '2026-10-23 23:18:00'), (318, 'Served', 'Closed', 18, '2026-10-23 23:57:00');
COMMIT;

-- order 322 | DineFlow Beşiktaş table 3 | 2026-10-24 12:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (322, 13, 14, NULL, '2026-10-24 12:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (322, 19, 1, NULL), (322, 14, 1, NULL), (322, 16, 1, NULL), (322, 3, 1, NULL), (322, 4, 1, NULL), (322, 6, 2, NULL), (322, 7, 1, NULL), (322, 30, 1, NULL), (322, 28, 1, NULL), (322, 32, 1, NULL), (322, 26, 3, NULL), (322, 24, 2, NULL), (322, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 322;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 322;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 322;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 322;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 322;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (322, 17, 3090.00, 'Card', 'Completed', '2026-10-24 13:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 322;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (322, 'Pending', 'Preparing', 14, '2026-10-24 12:14:00'), (322, 'Preparing', 'Served', 14, '2026-10-24 12:30:00'), (322, 'Served', 'Closed', 17, '2026-10-24 13:10:00');
COMMIT;

-- order 323 | DineFlow Beşiktaş table 1 | 2026-10-24 13:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (323, 11, 14, NULL, '2026-10-24 13:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (323, 12, 1, NULL), (323, 30, 1, NULL), (323, 27, 1, NULL), (323, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 323;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 323;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 323;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 323;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 323;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (323, 17, 400.00, 'Cash', 'Completed', '2026-10-24 14:27:00'), (323, 17, 400.00, 'Cash', 'Completed', '2026-10-24 14:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 323;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (323, 'Pending', 'Preparing', 14, '2026-10-24 13:34:00'), (323, 'Preparing', 'Served', 14, '2026-10-24 13:59:00'), (323, 'Served', 'Closed', 17, '2026-10-24 14:29:00');
COMMIT;

-- order 326 | DineFlow Şişli table 1 | 2026-10-24 14:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (326, 20, 22, 14, '2026-10-24 14:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (326, 13, 1, NULL), (326, 5, 1, NULL), (326, 29, 1, NULL), (326, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 326;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 326;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 326;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 326;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 326;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (326, 25, 785.00, 'Card', 'Completed', '2026-10-24 15:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 326;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (326, 'Pending', 'Preparing', 22, '2026-10-24 14:16:00'), (326, 'Preparing', 'Served', 22, '2026-10-24 14:36:00'), (326, 'Served', 'Closed', 25, '2026-10-24 15:23:00');
COMMIT;

-- order 329 | DineFlow Ankara Kızılay table 1 | 2026-10-24 14:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (329, 28, 27, NULL, '2026-10-24 14:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (329, 10, 1, NULL), (329, 13, 1, NULL), (329, 5, 1, NULL), (329, 7, 1, NULL), (329, 32, 1, NULL), (329, 28, 1, NULL), (329, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 329;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 329;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 329;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 329;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 329;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (329, 30, 1540.00, 'Card', 'Completed', '2026-10-24 15:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 329;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (329, 'Pending', 'Preparing', 27, '2026-10-24 14:25:00'), (329, 'Preparing', 'Served', 27, '2026-10-24 14:48:00'), (329, 'Served', 'Closed', 30, '2026-10-24 15:24:00');
COMMIT;

-- order 327 | DineFlow Şişli table 1 | 2026-10-24 16:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (327, 20, 22, NULL, '2026-10-24 16:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (327, 18, 1, NULL), (327, 4, 1, NULL), (327, 5, 1, NULL), (327, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 327;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 327;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 327;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 327;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 327;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (327, 25, 323.00, 'Card', 'Completed', '2026-10-24 17:27:00'), (327, 25, 323.00, 'Card', 'Completed', '2026-10-24 17:28:00'), (327, 25, 324.00, 'Other', 'Completed', '2026-10-24 17:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 327;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (327, 'Pending', 'Preparing', 22, '2026-10-24 16:42:00'), (327, 'Preparing', 'Served', 22, '2026-10-24 17:05:00'), (327, 'Served', 'Closed', 25, '2026-10-24 17:30:00');
COMMIT;

-- order 328 | DineFlow Şişli table 1 | 2026-10-24 19:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (328, 20, 22, NULL, '2026-10-24 19:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (328, 16, 1, NULL), (328, 13, 1, NULL), (328, 9, 1, NULL), (328, 7, 1, NULL), (328, 32, 1, NULL), (328, 31, 1, NULL), (328, 30, 1, NULL), (328, 26, 1, NULL), (328, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 328;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 328;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 328;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 328;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 328;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (328, 25, 1775.00, 'Card', 'Completed', '2026-10-24 20:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 328;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (328, 'Pending', 'Preparing', 22, '2026-10-24 19:11:00'), (328, 'Preparing', 'Served', 22, '2026-10-24 19:30:00'), (328, 'Served', 'Closed', 25, '2026-10-24 20:21:00');
COMMIT;

-- order 324 | DineFlow Beşiktaş table 1 | 2026-10-24 19:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (324, 11, 14, 6, '2026-10-24 19:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (324, 11, 1, NULL), (324, 1, 1, NULL), (324, 26, 1, NULL), (324, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 324;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 324;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 324;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 324;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 324;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (324, 18, 700.00, 'Card', 'Completed', '2026-10-24 21:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 324;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (324, 'Pending', 'Preparing', 14, '2026-10-24 19:46:00'), (324, 'Preparing', 'Served', 14, '2026-10-24 20:16:00'), (324, 'Served', 'Closed', 18, '2026-10-24 21:06:00');
COMMIT;

-- order 330 | DineFlow Ankara Kızılay table 6 | 2026-10-24 20:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (330, 33, 28, NULL, '2026-10-24 20:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (330, 15, 1, NULL), (330, 11, 2, 'Extra spicy'), (330, 18, 1, NULL), (330, 1, 1, NULL), (330, 5, 1, NULL), (330, 7, 1, NULL), (330, 31, 1, NULL), (330, 28, 3, NULL), (330, 30, 2, NULL), (330, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 330;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 330;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 330;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 330;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 330;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (330, 30, 2515.00, 'Card', 'Completed', '2026-10-24 21:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 330;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (330, 'Pending', 'Preparing', 28, '2026-10-24 20:49:00'), (330, 'Preparing', 'Served', 28, '2026-10-24 21:13:00'), (330, 'Served', 'Closed', 30, '2026-10-24 21:42:00');
COMMIT;

-- order 325 | DineFlow Beşiktaş table 1 | 2026-10-24 21:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (325, 11, 14, 42, '2026-10-24 21:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (325, 20, 1, NULL), (325, 10, 1, NULL), (325, 8, 1, NULL), (325, 26, 2, NULL), (325, 29, 1, NULL), (325, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 325;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 325;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 325;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 325;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 325;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (325, 18, 1290.00, 'Cash', 'Completed', '2026-10-24 22:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 325;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (325, 'Pending', 'Preparing', 14, '2026-10-24 21:26:00'), (325, 'Preparing', 'Served', 14, '2026-10-24 21:42:00'), (325, 'Served', 'Closed', 18, '2026-10-24 22:22:00');
COMMIT;

-- order 340 | DineFlow Ankara Kızılay table 1 | 2026-10-25 12:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (340, 28, 27, NULL, '2026-10-25 12:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (340, 20, 1, NULL), (340, 3, 1, NULL), (340, 7, 1, NULL), (340, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 340;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 340;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 340;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 340;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 340;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (340, 30, 820.00, 'Card', 'Completed', '2026-10-25 14:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 340;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (340, 'Pending', 'Preparing', 27, '2026-10-25 12:58:00'), (340, 'Preparing', 'Served', 27, '2026-10-25 13:24:00'), (340, 'Served', 'Closed', 30, '2026-10-25 14:16:00');
COMMIT;

-- order 341 | DineFlow Ankara Kızılay table 2 | 2026-10-25 14:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (341, 29, 28, NULL, '2026-10-25 14:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (341, 21, 1, NULL), (341, 19, 1, NULL), (341, 6, 1, NULL), (341, 31, 1, NULL), (341, 29, 1, NULL), (341, 22, 1, NULL), (341, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 341;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 341;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 341;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 341;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 341;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (341, 30, 1835.00, 'Card', 'Completed', '2026-10-25 15:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 341;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (341, 'Pending', 'Preparing', 28, '2026-10-25 14:14:00'), (341, 'Preparing', 'Served', 28, '2026-10-25 14:28:00'), (341, 'Served', 'Closed', 30, '2026-10-25 15:38:00');
COMMIT;

-- order 338 | DineFlow Şişli table 1 | 2026-10-25 14:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (338, 20, 22, NULL, '2026-10-25 14:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (338, 11, 1, NULL), (338, 3, 1, NULL), (338, 28, 2, NULL), (338, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 338;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 338;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 338;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 338;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 338;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (338, 25, 920.00, 'Card', 'Completed', '2026-10-25 15:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 338;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (338, 'Pending', 'Preparing', 22, '2026-10-25 14:23:00'), (338, 'Preparing', 'Served', 22, '2026-10-25 14:50:00'), (338, 'Served', 'Closed', 25, '2026-10-25 15:56:00');
COMMIT;

-- order 333 | DineFlow Beşiktaş table 1 | 2026-10-25 14:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (333, 11, 12, NULL, '2026-10-25 14:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (333, 17, 1, NULL), (333, 5, 1, NULL), (333, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 333;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 333;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 333;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 333;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 333;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (333, 17, 710.00, 'Card', 'Completed', '2026-10-25 15:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 333;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (333, 'Pending', 'Preparing', 12, '2026-10-25 14:39:00'), (333, 'Preparing', 'Served', 12, '2026-10-25 15:10:00'), (333, 'Served', 'Closed', 17, '2026-10-25 15:35:00');
COMMIT;

-- order 339 | DineFlow Şişli table 1 | 2026-10-25 18:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (339, 20, 22, NULL, '2026-10-25 18:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (339, 19, 1, NULL), (339, 2, 1, NULL), (339, 3, 1, NULL), (339, 5, 1, NULL), (339, 28, 2, NULL), (339, 32, 1, NULL), (339, 27, 1, NULL), (339, 24, 1, NULL), (339, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 339;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 339;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 339;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 339;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 339;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (339, 25, 1520.00, 'Card', 'Completed', '2026-10-25 20:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 339;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (339, 'Pending', 'Preparing', 22, '2026-10-25 19:03:00'), (339, 'Preparing', 'Served', 22, '2026-10-25 19:32:00'), (339, 'Served', 'Closed', 25, '2026-10-25 20:07:00');
COMMIT;

-- order 331 | DineFlow Kadıköy table 1 | 2026-10-25 19:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (331, 1, 3, 42, '2026-10-25 19:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (331, 16, 1, NULL), (331, 4, 1, NULL), (331, 5, 1, NULL), (331, 31, 1, NULL), (331, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 331;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 331;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 331;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 331;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 331;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (331, 10, 865.00, 'Card', 'Completed', '2026-10-25 20:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 331;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (331, 'Pending', 'Preparing', 3, '2026-10-25 19:44:00'), (331, 'Preparing', 'Served', 3, '2026-10-25 20:03:00'), (331, 'Served', 'Closed', 10, '2026-10-25 20:59:00');
COMMIT;

-- order 335 | DineFlow Beşiktaş table 3 | 2026-10-25 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (335, 13, 12, 37, '2026-10-25 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (335, 19, 1, NULL), (335, 13, 1, NULL), (335, 17, 1, NULL), (335, 10, 1, NULL), (335, 9, 2, NULL), (335, 28, 2, NULL), (335, 30, 1, NULL), (335, 26, 1, NULL), (335, 27, 1, NULL), (335, 31, 1, NULL), (335, 22, 1, NULL), (335, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 335;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 335;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 335;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 335;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 335;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (335, 17, 3025.00, 'Card', 'Completed', '2026-10-25 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 335;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (335, 'Pending', 'Preparing', 12, '2026-10-25 20:17:00'), (335, 'Preparing', 'Served', 12, '2026-10-25 20:41:00'), (335, 'Served', 'Closed', 17, '2026-10-25 21:22:00');
COMMIT;

-- order 342 | DineFlow Ankara Kızılay table 3 | 2026-10-25 20:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (342, 30, 28, 2, '2026-10-25 20:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (342, 12, 1, NULL), (342, 21, 1, 'Well done'), (342, 16, 1, NULL), (342, 7, 1, NULL), (342, 5, 1, NULL), (342, 32, 1, NULL), (342, 26, 1, NULL), (342, 31, 1, NULL), (342, 23, 1, NULL), (342, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 342;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 342;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 342;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 342;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 342;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (342, 30, 2555.00, 'Card', 'Completed', '2026-10-25 21:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 342;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (342, 'Pending', 'Preparing', 28, '2026-10-25 20:27:00'), (342, 'Preparing', 'Served', 28, '2026-10-25 20:45:00'), (342, 'Served', 'Closed', 30, '2026-10-25 21:34:00');
COMMIT;

-- order 334 | DineFlow Beşiktaş table 1 | 2026-10-25 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (334, 11, 14, NULL, '2026-10-25 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (334, 21, 1, NULL), (334, 2, 1, NULL), (334, 7, 1, NULL), (334, 28, 1, NULL), (334, 26, 1, NULL), (334, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 334;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 334;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 334;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 334;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 334;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (334, 18, 685.00, 'Cash', 'Completed', '2026-10-25 21:44:00'), (334, 18, 685.00, 'Cash', 'Completed', '2026-10-25 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 334;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (334, 'Pending', 'Preparing', 14, '2026-10-25 20:44:00'), (334, 'Preparing', 'Served', 14, '2026-10-25 21:02:00'), (334, 'Served', 'Closed', 18, '2026-10-25 21:46:00');
COMMIT;

-- order 336 | DineFlow Beşiktaş table 2 | 2026-10-25 20:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (336, 12, 12, NULL, '2026-10-25 20:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (336, 13, 1, 'No onions'), (336, 11, 1, NULL), (336, 2, 1, NULL), (336, 3, 1, NULL), (336, 26, 1, NULL), (336, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 336;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 336;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 336;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 336;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 336;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (336, 17, 1320.00, 'Card', 'Completed', '2026-10-25 22:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 336;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (336, 'Pending', 'Preparing', 12, '2026-10-25 21:00:00'), (336, 'Preparing', 'Served', 12, '2026-10-25 21:23:00'), (336, 'Served', 'Closed', 17, '2026-10-25 22:14:00');
COMMIT;

-- order 332 | DineFlow Kadıköy table 2 | 2026-10-25 21:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (332, 2, 5, NULL, '2026-10-25 21:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (332, 15, 1, NULL), (332, 10, 1, NULL), (332, 27, 1, NULL), (332, 26, 1, NULL), (332, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 332;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 332;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 332;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 332;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 332;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (332, 10, 515.00, 'Cash', 'Completed', '2026-10-25 22:19:00'), (332, 10, 515.00, 'Card', 'Completed', '2026-10-25 22:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 332;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (332, 'Pending', 'Preparing', 5, '2026-10-25 21:08:00'), (332, 'Preparing', 'Served', 5, '2026-10-25 21:31:00'), (332, 'Served', 'Closed', 10, '2026-10-25 22:21:00');
COMMIT;

-- order 337 | DineFlow Beşiktaş table 1 | 2026-10-25 22:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (337, 11, 14, NULL, '2026-10-25 22:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (337, 12, 2, NULL), (337, 31, 1, NULL), (337, 30, 1, NULL), (337, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 337;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 337;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 337;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 337;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 337;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (337, 18, 288.00, 'Card', 'Completed', '2026-10-25 23:25:00'), (337, 18, 288.00, 'Cash', 'Completed', '2026-10-25 23:26:00'), (337, 18, 289.00, 'Card', 'Completed', '2026-10-25 23:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 337;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (337, 'Pending', 'Preparing', 14, '2026-10-25 22:23:00'), (337, 'Preparing', 'Served', 14, '2026-10-25 22:46:00'), (337, 'Served', 'Closed', 18, '2026-10-25 23:28:00');
COMMIT;

-- order 343 | DineFlow Kadıköy table 3 | 2026-10-26 11:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (343, 3, 5, NULL, '2026-10-26 11:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (343, 17, 1, NULL), (343, 10, 1, NULL), (343, 13, 1, NULL), (343, 18, 1, NULL), (343, 1, 1, NULL), (343, 26, 2, NULL), (343, 28, 1, NULL), (343, 31, 1, NULL), (343, 27, 2, NULL), (343, 32, 1, NULL), (343, 24, 1, NULL), (343, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 343;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 343;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 343;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 343;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 343;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (343, 9, 3255.00, 'Card', 'Completed', '2026-10-26 12:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 343;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (343, 'Pending', 'Preparing', 5, '2026-10-26 11:41:00'), (343, 'Preparing', 'Served', 5, '2026-10-26 12:04:00'), (343, 'Served', 'Closed', 9, '2026-10-26 12:37:00');
COMMIT;

-- order 344 | DineFlow Kadıköy table 3 | 2026-10-26 14:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (344, 3, 5, NULL, '2026-10-26 14:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (344, 19, 1, 'Sauce on the side'), (344, 20, 1, NULL), (344, 13, 1, NULL), (344, 1, 1, NULL), (344, 4, 1, NULL), (344, 3, 1, NULL), (344, 26, 3, NULL), (344, 27, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 344;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 344;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 344;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 344;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 344;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (344, 9, 2180.00, 'Card', 'Completed', '2026-10-26 15:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 344;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (344, 'Pending', 'Preparing', 5, '2026-10-26 14:07:00'), (344, 'Preparing', 'Served', 5, '2026-10-26 14:36:00'), (344, 'Served', 'Closed', 9, '2026-10-26 15:45:00');
COMMIT;

-- order 345 | DineFlow Kadıköy table 6 | 2026-10-26 14:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (345, 6, 4, NULL, '2026-10-26 14:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (345, 17, 1, NULL), (345, 18, 1, NULL), (345, 13, 2, NULL), (345, 10, 1, NULL), (345, 6, 1, NULL), (345, 9, 1, NULL), (345, 27, 1, NULL), (345, 26, 2, NULL), (345, 28, 2, NULL), (345, 32, 2, NULL), (345, 23, 2, NULL), (345, 22, 4, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 345;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 345;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 345;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 345;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 345;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (345, 9, 4820.00, 'Card', 'Completed', '2026-10-26 15:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 345;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (345, 'Pending', 'Preparing', 4, '2026-10-26 14:46:00'), (345, 'Preparing', 'Served', 4, '2026-10-26 15:08:00'), (345, 'Served', 'Closed', 9, '2026-10-26 15:45:00');
COMMIT;

-- order 347 | DineFlow Beşiktaş table 1 | 2026-10-26 18:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (347, 11, 13, NULL, '2026-10-26 18:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (347, 11, 1, NULL), (347, 26, 1, NULL), (347, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 347;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 347;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 347;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 347;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 347;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (347, 18, 335.00, 'Other', 'Completed', '2026-10-26 19:32:00'), (347, 18, 335.00, 'Cash', 'Completed', '2026-10-26 19:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 347;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (347, 'Pending', 'Preparing', 13, '2026-10-26 18:28:00'), (347, 'Preparing', 'Served', 13, '2026-10-26 18:52:00'), (347, 'Served', 'Closed', 18, '2026-10-26 19:34:00');
COMMIT;

-- order 351 | DineFlow Ankara Kızılay table 3 | 2026-10-26 18:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (351, 30, 27, 37, '2026-10-26 18:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (351, 19, 1, NULL), (351, 13, 1, NULL), (351, 20, 1, NULL), (351, 15, 1, NULL), (351, 1, 2, NULL), (351, 8, 1, NULL), (351, 7, 2, NULL), (351, 26, 2, NULL), (351, 27, 1, NULL), (351, 31, 2, NULL), (351, 32, 1, NULL), (351, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 351;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 351;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 351;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 351;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 351;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (351, 30, 943.00, 'Card', 'Completed', '2026-10-26 19:53:00'), (351, 30, 943.00, 'Card', 'Completed', '2026-10-26 19:54:00'), (351, 30, 944.00, 'Cash', 'Completed', '2026-10-26 19:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 351;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (351, 'Pending', 'Preparing', 27, '2026-10-26 18:44:00'), (351, 'Preparing', 'Served', 27, '2026-10-26 19:06:00'), (351, 'Served', 'Closed', 30, '2026-10-26 19:56:00');
COMMIT;

-- order 350 | DineFlow Ankara Kızılay table 1 | 2026-10-26 18:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (350, 28, 28, 6, '2026-10-26 18:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (350, 21, 1, NULL), (350, 19, 1, NULL), (350, 2, 1, NULL), (350, 1, 1, NULL), (350, 5, 1, NULL), (350, 27, 1, NULL), (350, 26, 1, NULL), (350, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 350;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 350;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 350;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 350;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 350;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (350, 30, 1075.00, 'Card', 'Completed', '2026-10-26 19:55:00'), (350, 30, 1075.00, 'Other', 'Completed', '2026-10-26 19:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 350;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (350, 'Pending', 'Preparing', 28, '2026-10-26 19:02:00'), (350, 'Preparing', 'Served', 28, '2026-10-26 19:25:00'), (350, 'Served', 'Closed', 30, '2026-10-26 19:57:00');
COMMIT;

-- order 348 | DineFlow Şişli table 3 | 2026-10-26 20:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (348, 22, 21, NULL, '2026-10-26 20:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (348, 14, 1, NULL), (348, 11, 1, NULL), (348, 18, 1, NULL), (348, 4, 1, NULL), (348, 29, 1, NULL), (348, 31, 1, NULL), (348, 26, 1, NULL), (348, 32, 1, NULL), (348, 23, 1, NULL), (348, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 348;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 348;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 348;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 348;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 348;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (348, 25, 2095.00, 'Cash', 'Completed', '2026-10-26 21:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 348;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (348, 'Pending', 'Preparing', 21, '2026-10-26 20:04:00'), (348, 'Preparing', 'Served', 21, '2026-10-26 20:33:00'), (348, 'Served', 'Closed', 25, '2026-10-26 21:38:00');
COMMIT;

-- order 346 | DineFlow Kadıköy table 1 | 2026-10-26 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (346, 1, 4, NULL, '2026-10-26 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (346, 20, 1, 'No onions'), (346, 13, 1, NULL), (346, 1, 1, NULL), (346, 7, 1, NULL), (346, 8, 1, NULL), (346, 28, 1, NULL), (346, 30, 1, NULL), (346, 23, 1, NULL), (346, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 346;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 346;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 346;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 346;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 346;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (346, 10, 1960.00, 'Cash', 'Completed', '2026-10-26 20:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 346;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (346, 'Pending', 'Preparing', 4, '2026-10-26 20:07:00'), (346, 'Preparing', 'Served', 4, '2026-10-26 20:30:00'), (346, 'Served', 'Closed', 10, '2026-10-26 20:59:00');
COMMIT;

-- order 349 | DineFlow Şişli table 1 | 2026-10-26 21:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (349, 20, 21, 27, '2026-10-26 21:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (349, 12, 1, NULL), (349, 18, 1, 'Well done'), (349, 1, 1, NULL), (349, 3, 1, NULL), (349, 9, 1, NULL), (349, 5, 1, NULL), (349, 29, 2, NULL), (349, 28, 1, NULL), (349, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 349;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 349;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 349;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 349;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 349;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (349, 25, 1960.00, 'Card', 'Completed', '2026-10-26 23:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 349;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (349, 'Pending', 'Preparing', 21, '2026-10-26 21:47:00'), (349, 'Preparing', 'Served', 21, '2026-10-26 22:02:00'), (349, 'Served', 'Closed', 25, '2026-10-26 23:05:00');
COMMIT;

-- order 352 | DineFlow Kadıköy table 3 | 2026-10-27 13:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (352, 3, 5, 1, '2026-10-27 13:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (352, 21, 1, NULL), (352, 16, 1, NULL), (352, 11, 1, NULL), (352, 5, 1, NULL), (352, 28, 2, NULL), (352, 32, 1, NULL), (352, 30, 1, NULL), (352, 24, 1, NULL), (352, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 352;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 352;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 352;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 352;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 352;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (352, 10, 1195.00, 'Cash', 'Completed', '2026-10-27 14:40:00'), (352, 10, 1195.00, 'Cash', 'Completed', '2026-10-27 14:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 352;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (352, 'Pending', 'Preparing', 5, '2026-10-27 13:12:00'), (352, 'Preparing', 'Served', 5, '2026-10-27 13:34:00'), (352, 'Served', 'Closed', 10, '2026-10-27 14:42:00');
COMMIT;

-- order 362 | DineFlow Şişli table 1 | 2026-10-27 13:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (362, 20, 22, NULL, '2026-10-27 13:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (362, 20, 1, NULL), (362, 1, 1, NULL), (362, 6, 1, NULL), (362, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 362;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 362;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 362;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 362;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 362;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (362, 25, 750.00, 'Card', 'Completed', '2026-10-27 14:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 362;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (362, 'Pending', 'Preparing', 22, '2026-10-27 13:14:00'), (362, 'Preparing', 'Served', 22, '2026-10-27 13:34:00'), (362, 'Served', 'Closed', 25, '2026-10-27 14:20:00');
COMMIT;

-- order 358 | DineFlow Beşiktaş table 4 | 2026-10-27 13:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (358, 14, 14, NULL, '2026-10-27 13:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (358, 20, 1, NULL), (358, 19, 1, NULL), (358, 1, 1, NULL), (358, 4, 1, NULL), (358, 7, 1, NULL), (358, 8, 1, NULL), (358, 28, 1, NULL), (358, 29, 1, NULL), (358, 32, 1, NULL), (358, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 358;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 358;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 358;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 358;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 358;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (358, 18, 1870.00, 'Card', 'Completed', '2026-10-27 14:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 358;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (358, 'Pending', 'Preparing', 14, '2026-10-27 13:47:00'), (358, 'Preparing', 'Served', 14, '2026-10-27 14:14:00'), (358, 'Served', 'Closed', 18, '2026-10-27 14:40:00');
COMMIT;

-- order 357 | DineFlow Beşiktaş table 3 | 2026-10-27 13:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (357, 13, 14, 30, '2026-10-27 13:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (357, 14, 1, NULL), (357, 10, 1, 'No tomatoes'), (357, 20, 1, 'No onions'), (357, 11, 1, NULL), (357, 28, 1, NULL), (357, 27, 1, NULL), (357, 26, 1, NULL), (357, 30, 1, NULL), (357, 22, 1, NULL), (357, 23, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 357;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 357;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 357;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 357;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 357;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (357, 17, 2880.00, 'Cash', 'Completed', '2026-10-27 15:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 357;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (357, 'Pending', 'Preparing', 14, '2026-10-27 14:01:00'), (357, 'Preparing', 'Served', 14, '2026-10-27 14:23:00'), (357, 'Served', 'Closed', 17, '2026-10-27 15:18:00');
COMMIT;

-- order 363 | DineFlow Şişli table 3 | 2026-10-27 17:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (363, 22, 21, NULL, '2026-10-27 17:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (363, 18, 1, NULL), (363, 12, 1, NULL), (363, 4, 1, NULL), (363, 3, 1, NULL), (363, 7, 2, NULL), (363, 31, 1, NULL), (363, 28, 1, NULL), (363, 26, 1, NULL), (363, 22, 1, NULL), (363, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 363;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 363;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 363;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 363;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 363;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (363, 25, 701.00, 'Card', 'Completed', '2026-10-27 19:12:00'), (363, 25, 701.00, 'Card', 'Completed', '2026-10-27 19:13:00'), (363, 25, 703.00, 'Card', 'Completed', '2026-10-27 19:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 363;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (363, 'Pending', 'Preparing', 21, '2026-10-27 17:50:00'), (363, 'Preparing', 'Served', 21, '2026-10-27 18:08:00'), (363, 'Served', 'Closed', 25, '2026-10-27 19:15:00');
COMMIT;

-- order 353 | DineFlow Kadıköy table 1 | 2026-10-27 18:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (353, 1, 3, 45, '2026-10-27 18:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (353, 13, 2, NULL), (353, 26, 2, NULL), (353, 28, 1, NULL), (353, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 353;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 353;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 353;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 353;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 353;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (353, 9, 476.00, 'Cash', 'Completed', '2026-10-27 19:22:00'), (353, 9, 476.00, 'Cash', 'Completed', '2026-10-27 19:23:00'), (353, 9, 478.00, 'Card', 'Completed', '2026-10-27 19:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 353;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (353, 'Pending', 'Preparing', 3, '2026-10-27 18:39:00'), (353, 'Preparing', 'Served', 3, '2026-10-27 18:56:00'), (353, 'Served', 'Closed', 9, '2026-10-27 19:25:00');
COMMIT;

-- order 354 | DineFlow Kadıköy table 2 | 2026-10-27 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (354, 2, 4, 5, '2026-10-27 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (354, 10, 1, NULL), (354, 6, 1, NULL), (354, 7, 1, NULL), (354, 28, 1, NULL), (354, 26, 2, NULL), (354, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 354;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 354;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 354;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 354;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 354;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (354, 9, 1200.00, 'Card', 'Completed', '2026-10-27 20:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 354;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (354, 'Pending', 'Preparing', 4, '2026-10-27 18:58:00'), (354, 'Preparing', 'Served', 4, '2026-10-27 19:28:00'), (354, 'Served', 'Closed', 9, '2026-10-27 20:17:00');
COMMIT;

-- order 365 | DineFlow Ankara Kızılay table 1 | 2026-10-27 18:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (365, 28, 28, NULL, '2026-10-27 18:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (365, 17, 1, NULL), (365, 7, 1, NULL), (365, 5, 1, NULL), (365, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 365;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 365;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 365;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 365;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 365;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (365, 30, 870.00, 'Card', 'Completed', '2026-10-27 20:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 365;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (365, 'Pending', 'Preparing', 28, '2026-10-27 19:01:00'), (365, 'Preparing', 'Served', 28, '2026-10-27 19:28:00'), (365, 'Served', 'Closed', 30, '2026-10-27 20:07:00');
COMMIT;

-- order 355 | DineFlow Kadıköy table 6 | 2026-10-27 19:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (355, 6, 3, NULL, '2026-10-27 19:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (355, 12, 1, NULL), (355, 18, 2, NULL), (355, 13, 1, NULL), (355, 10, 1, NULL), (355, 1, 4, NULL), (355, 3, 1, NULL), (355, 9, 1, NULL), (355, 5, 3, NULL), (355, 27, 3, NULL), (355, 26, 1, NULL), (355, 28, 1, NULL), (355, 32, 1, NULL), (355, 29, 1, NULL), (355, 23, 5, NULL), (355, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 355;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 355;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 355;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 355;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 355;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (355, 10, 5830.00, 'Card', 'Completed', '2026-10-27 21:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 355;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (355, 'Pending', 'Preparing', 3, '2026-10-27 19:56:00'), (355, 'Preparing', 'Served', 3, '2026-10-27 20:10:00'), (355, 'Served', 'Closed', 10, '2026-10-27 21:17:00');
COMMIT;

-- order 359 | DineFlow Beşiktaş table 3 | 2026-10-27 19:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (359, 13, 13, NULL, '2026-10-27 19:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (359, 16, 1, NULL), (359, 17, 1, NULL), (359, 1, 1, NULL), (359, 3, 1, NULL), (359, 6, 1, NULL), (359, 26, 2, NULL), (359, 32, 1, NULL), (359, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 359;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 359;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 359;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 359;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 359;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (359, 17, 1640.00, 'Card', 'Completed', '2026-10-27 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 359;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (359, 'Pending', 'Preparing', 13, '2026-10-27 20:04:00'), (359, 'Preparing', 'Served', 13, '2026-10-27 20:18:00'), (359, 'Served', 'Closed', 17, '2026-10-27 21:22:00');
COMMIT;

-- order 364 | DineFlow Şişli table 1 | 2026-10-27 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (364, 20, 22, 45, '2026-10-27 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (364, 12, 1, NULL), (364, 16, 1, NULL), (364, 32, 1, NULL), (364, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 364;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 364;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 364;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 364;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 364;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (364, 25, 935.00, 'Card', 'Completed', '2026-10-27 21:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 364;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (364, 'Pending', 'Preparing', 22, '2026-10-27 20:18:00'), (364, 'Preparing', 'Served', 22, '2026-10-27 20:36:00'), (364, 'Served', 'Closed', 25, '2026-10-27 21:21:00');
COMMIT;

-- order 366 | DineFlow Ankara Kızılay table 2 | 2026-10-27 20:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (366, 29, 27, NULL, '2026-10-27 20:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (366, 20, 1, NULL), (366, 17, 1, NULL), (366, 7, 1, NULL), (366, 32, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 366;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 366;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 366;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 366;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 366;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (366, 30, 1210.00, 'Card', 'Completed', '2026-10-27 21:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 366;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (366, 'Pending', 'Preparing', 27, '2026-10-27 20:19:00'), (366, 'Preparing', 'Served', 27, '2026-10-27 20:40:00'), (366, 'Served', 'Closed', 30, '2026-10-27 21:28:00');
COMMIT;

-- order 356 | DineFlow Kadıköy table 1 | 2026-10-27 21:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (356, 1, 2, 40, '2026-10-27 21:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (356, 12, 1, NULL), (356, 10, 1, NULL), (356, 27, 1, NULL), (356, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 356;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 356;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 356;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 356;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 356;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (356, 9, 995.00, 'Cash', 'Completed', '2026-10-27 22:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 356;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (356, 'Pending', 'Preparing', 2, '2026-10-27 21:20:00'), (356, 'Preparing', 'Served', 2, '2026-10-27 21:40:00'), (356, 'Served', 'Closed', 9, '2026-10-27 22:45:00');
COMMIT;

-- order 360 | DineFlow Beşiktaş table 1 | 2026-10-27 21:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (360, 11, 13, NULL, '2026-10-27 21:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (360, 17, 1, NULL), (360, 15, 1, NULL), (360, 3, 1, NULL), (360, 29, 1, NULL), (360, 28, 1, NULL), (360, 32, 1, NULL), (360, 24, 1, NULL), (360, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 360;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 360;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 360;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 360;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 360;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (360, 17, 1570.00, 'Card', 'Completed', '2026-10-27 22:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 360;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (360, 'Pending', 'Preparing', 13, '2026-10-27 21:37:00'), (360, 'Preparing', 'Served', 13, '2026-10-27 22:00:00'), (360, 'Served', 'Closed', 17, '2026-10-27 22:28:00');
COMMIT;

-- order 361 | DineFlow Beşiktaş table 2 | 2026-10-27 21:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (361, 12, 12, 6, '2026-10-27 21:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (361, 16, 1, NULL), (361, 14, 1, NULL), (361, 5, 1, NULL), (361, 7, 1, NULL), (361, 28, 1, NULL), (361, 30, 1, NULL), (361, 23, 1, NULL), (361, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 361;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 361;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 361;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 361;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 361;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (361, 18, 1770.00, 'Cash', 'Completed', '2026-10-27 23:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 361;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (361, 'Pending', 'Preparing', 12, '2026-10-27 22:01:00'), (361, 'Preparing', 'Served', 12, '2026-10-27 22:15:00'), (361, 'Served', 'Closed', 18, '2026-10-27 23:09:00');
COMMIT;

-- order 370 | DineFlow Beşiktaş table 6 | 2026-10-28 11:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (370, 16, 14, 23, '2026-10-28 11:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (370, 12, 1, NULL), (370, 18, 1, NULL), (370, 16, 1, NULL), (370, 11, 1, NULL), (370, 19, 1, NULL), (370, 2, 1, NULL), (370, 1, 1, NULL), (370, 4, 1, NULL), (370, 26, 2, NULL), (370, 30, 1, NULL), (370, 27, 2, NULL), (370, 31, 2, NULL), (370, 32, 1, NULL), (370, 28, 1, NULL), (370, 29, 1, NULL), (370, 22, 4, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 370;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 370;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 370;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 370;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 370;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (370, 18, 4200.00, 'Card', 'Completed', '2026-10-28 13:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 370;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (370, 'Pending', 'Preparing', 14, '2026-10-28 11:50:00'), (370, 'Preparing', 'Served', 14, '2026-10-28 12:08:00'), (370, 'Served', 'Closed', 18, '2026-10-28 13:17:00');
COMMIT;

-- order 367 | DineFlow Kadıköy table 1 | 2026-10-28 13:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (367, 1, 4, 40, '2026-10-28 13:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (367, 12, 2, NULL), (367, 1, 1, NULL), (367, 2, 1, NULL), (367, 7, 1, NULL), (367, 31, 1, NULL), (367, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 367;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 367;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 367;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 367;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 367;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (367, 9, 1225.00, 'Card', 'Completed', '2026-10-28 14:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 367;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (367, 'Pending', 'Preparing', 4, '2026-10-28 13:56:00'), (367, 'Preparing', 'Served', 4, '2026-10-28 14:20:00'), (367, 'Served', 'Closed', 9, '2026-10-28 14:45:00');
COMMIT;

-- order 373 | DineFlow Ankara Kızılay table 1 | 2026-10-28 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (373, 28, 27, NULL, '2026-10-28 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (373, 13, 1, 'No tomatoes'), (373, 11, 1, NULL), (373, 8, 1, NULL), (373, 26, 1, NULL), (373, 32, 1, NULL), (373, 29, 1, NULL), (373, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 373;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 373;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 373;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 373;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 373;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (373, 30, 1760.00, 'Cash', 'Completed', '2026-10-28 15:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 373;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (373, 'Pending', 'Preparing', 27, '2026-10-28 13:55:00'), (373, 'Preparing', 'Served', 27, '2026-10-28 14:14:00'), (373, 'Served', 'Closed', 30, '2026-10-28 15:17:00');
COMMIT;

-- order 368 | DineFlow Kadıköy table 3 | 2026-10-28 15:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (368, 3, 2, NULL, '2026-10-28 15:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (368, 14, 1, NULL), (368, 18, 1, NULL), (368, 16, 1, 'No tomatoes'), (368, 19, 1, NULL), (368, 1, 2, NULL), (368, 5, 1, NULL), (368, 28, 3, NULL), (368, 31, 1, NULL), (368, 26, 2, NULL), (368, 27, 1, NULL), (368, 22, 2, NULL), (368, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 368;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 368;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 368;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 368;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 368;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (368, 9, 3185.00, 'Cash', 'Completed', '2026-10-28 16:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 368;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (368, 'Pending', 'Preparing', 2, '2026-10-28 15:13:00'), (368, 'Preparing', 'Served', 2, '2026-10-28 15:41:00'), (368, 'Served', 'Closed', 9, '2026-10-28 16:31:00');
COMMIT;

-- order 371 | DineFlow Beşiktaş table 3 | 2026-10-28 20:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (371, 13, 12, NULL, '2026-10-28 20:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (371, 19, 1, 'Extra spicy'), (371, 21, 1, NULL), (371, 13, 1, NULL), (371, 2, 2, NULL), (371, 1, 2, NULL), (371, 31, 3, NULL), (371, 32, 3, NULL), (371, 28, 1, NULL), (371, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 371;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 371;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 371;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 371;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 371;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (371, 18, 2805.00, 'Card', 'Completed', '2026-10-28 21:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 371;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (371, 'Pending', 'Preparing', 12, '2026-10-28 20:43:00'), (371, 'Preparing', 'Served', 12, '2026-10-28 21:03:00'), (371, 'Served', 'Closed', 18, '2026-10-28 21:29:00');
COMMIT;

-- order 369 | DineFlow Kadıköy table 6 | 2026-10-28 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (369, 6, 5, NULL, '2026-10-28 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (369, 12, 2, NULL), (369, 17, 1, NULL), (369, 13, 1, NULL), (369, 2, 1, NULL), (369, 4, 1, NULL), (369, 1, 2, NULL), (369, 3, 1, NULL), (369, 6, 1, NULL), (369, 32, 2, NULL), (369, 28, 2, NULL), (369, 29, 1, NULL), (369, 26, 3, NULL), (369, 30, 1, NULL), (369, 24, 1, NULL), (369, 22, 1, NULL), (369, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 369;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 369;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 369;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 369;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 369;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (369, 9, 3760.00, 'Card', 'Completed', '2026-10-28 21:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 369;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (369, 'Pending', 'Preparing', 5, '2026-10-28 20:45:00'), (369, 'Preparing', 'Served', 5, '2026-10-28 21:11:00'), (369, 'Served', 'Closed', 9, '2026-10-28 21:48:00');
COMMIT;

-- order 372 | DineFlow Şişli table 3 | 2026-10-28 20:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (372, 22, 21, NULL, '2026-10-28 20:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (372, 13, 1, 'Extra spicy'), (372, 17, 2, NULL), (372, 1, 1, NULL), (372, 4, 2, NULL), (372, 2, 1, NULL), (372, 9, 1, NULL), (372, 29, 2, NULL), (372, 27, 1, NULL), (372, 28, 2, NULL), (372, 23, 1, NULL), (372, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 372;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 372;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 372;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 372;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 372;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (372, 25, 970.00, 'Card', 'Completed', '2026-10-28 22:08:00'), (372, 25, 970.00, 'Cash', 'Completed', '2026-10-28 22:09:00'), (372, 25, 970.00, 'Cash', 'Completed', '2026-10-28 22:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 372;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (372, 'Pending', 'Preparing', 21, '2026-10-28 20:47:00'), (372, 'Preparing', 'Served', 21, '2026-10-28 21:10:00'), (372, 'Served', 'Closed', 25, '2026-10-28 22:11:00');
COMMIT;

-- order 375 | DineFlow Ankara Kızılay table 3 | 2026-10-28 21:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (375, 30, 27, NULL, '2026-10-28 21:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (375, 20, 1, NULL), (375, 14, 1, NULL), (375, 11, 1, 'Extra spicy'), (375, 7, 1, NULL), (375, 5, 1, NULL), (375, 9, 1, NULL), (375, 32, 2, NULL), (375, 28, 3, NULL), (375, 29, 1, NULL), (375, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 375;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 375;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 375;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 375;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 375;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (375, 30, 2020.00, 'Card', 'Completed', '2026-10-28 22:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 375;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (375, 'Pending', 'Preparing', 27, '2026-10-28 21:25:00'), (375, 'Preparing', 'Served', 27, '2026-10-28 21:48:00'), (375, 'Served', 'Closed', 30, '2026-10-28 22:33:00');
COMMIT;

-- order 374 | DineFlow Ankara Kızılay table 1 | 2026-10-28 21:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (374, 28, 27, NULL, '2026-10-28 21:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (374, 13, 1, NULL), (374, 12, 1, 'No tomatoes'), (374, 6, 1, NULL), (374, 7, 1, NULL), (374, 26, 2, NULL), (374, 28, 1, NULL), (374, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 374;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 374;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 374;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 374;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 374;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (374, 30, 1345.00, 'Cash', 'Completed', '2026-10-28 23:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 374;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (374, 'Pending', 'Preparing', 27, '2026-10-28 21:58:00'), (374, 'Preparing', 'Served', 27, '2026-10-28 22:18:00'), (374, 'Served', 'Closed', 30, '2026-10-28 23:11:00');
COMMIT;

-- order 376 | DineFlow Ankara Kızılay table 2 | 2026-10-28 22:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (376, 29, 27, NULL, '2026-10-28 22:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (376, 19, 1, NULL), (376, 6, 1, NULL), (376, 29, 1, NULL), (376, 27, 2, NULL), (376, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 376;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 376;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 376;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 376;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 376;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (376, 30, 1010.00, 'Card', 'Completed', '2026-10-28 23:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 376;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (376, 'Pending', 'Preparing', 27, '2026-10-28 22:47:00'), (376, 'Preparing', 'Served', 27, '2026-10-28 23:08:00'), (376, 'Served', 'Closed', 30, '2026-10-28 23:49:00');
COMMIT;

-- order 382 | DineFlow Beşiktaş table 1 | 2026-10-29 11:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (382, 11, 14, NULL, '2026-10-29 11:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (382, 16, 1, NULL), (382, 4, 1, NULL), (382, 9, 1, NULL), (382, 31, 1, NULL), (382, 32, 1, NULL), (382, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 382;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 382;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 382;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 382;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 382;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (382, 17, 1115.00, 'Card', 'Completed', '2026-10-29 12:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 382;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (382, 'Pending', 'Preparing', 14, '2026-10-29 11:42:00'), (382, 'Preparing', 'Served', 14, '2026-10-29 11:56:00'), (382, 'Served', 'Closed', 17, '2026-10-29 12:33:00');
COMMIT;

-- order 377 | DineFlow Kadıköy table 1 | 2026-10-29 12:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (377, 1, 5, NULL, '2026-10-29 12:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (377, 18, 1, NULL), (377, 1, 1, NULL), (377, 27, 1, NULL), (377, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 377;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 377;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 377;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 377;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 377;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (377, 10, 1050.00, 'Cash', 'Completed', '2026-10-29 14:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 377;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (377, 'Pending', 'Preparing', 5, '2026-10-29 12:43:00'), (377, 'Preparing', 'Served', 5, '2026-10-29 12:56:00'), (377, 'Served', 'Closed', 10, '2026-10-29 14:04:00');
COMMIT;

-- order 378 | DineFlow Kadıköy table 2 | 2026-10-29 13:10 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (378, 2, 4, NULL, '2026-10-29 13:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (378, 12, 1, NULL), (378, 9, 1, NULL), (378, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 378;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (378, 'Pending', 'Cancelled', 4, '2026-10-29 13:14:00');
COMMIT;

-- order 384 | DineFlow Şişli table 1 | 2026-10-29 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (384, 20, 20, NULL, '2026-10-29 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (384, 16, 1, NULL), (384, 10, 1, NULL), (384, 2, 1, NULL), (384, 5, 1, NULL), (384, 31, 1, NULL), (384, 29, 1, NULL), (384, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 384;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 384;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 384;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 384;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 384;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (384, 25, 1645.00, 'Card', 'Completed', '2026-10-29 20:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 384;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (384, 'Pending', 'Preparing', 20, '2026-10-29 19:00:00'), (384, 'Preparing', 'Served', 20, '2026-10-29 19:19:00'), (384, 'Served', 'Closed', 25, '2026-10-29 20:27:00');
COMMIT;

-- order 379 | DineFlow Kadıköy table 1 | 2026-10-29 19:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (379, 1, 2, NULL, '2026-10-29 19:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (379, 18, 1, NULL), (379, 32, 1, NULL), (379, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 379;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 379;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 379;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 379;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 379;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (379, 10, 680.00, 'Card', 'Completed', '2026-10-29 20:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 379;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (379, 'Pending', 'Preparing', 2, '2026-10-29 19:38:00'), (379, 'Preparing', 'Served', 2, '2026-10-29 20:09:00'), (379, 'Served', 'Closed', 10, '2026-10-29 20:51:00');
COMMIT;

-- order 383 | DineFlow Beşiktaş table 6 | 2026-10-29 19:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (383, 16, 14, NULL, '2026-10-29 19:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (383, 19, 3, NULL), (383, 12, 1, NULL), (383, 11, 1, NULL), (383, 6, 1, NULL), (383, 27, 4, NULL), (383, 26, 1, NULL), (383, 32, 2, NULL), (383, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 383;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 383;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 383;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 383;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 383;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (383, 17, 876.00, 'Cash', 'Completed', '2026-10-29 20:32:00'), (383, 17, 876.00, 'Card', 'Completed', '2026-10-29 20:33:00'), (383, 17, 878.00, 'Card', 'Completed', '2026-10-29 20:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 383;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (383, 'Pending', 'Preparing', 14, '2026-10-29 19:47:00'), (383, 'Preparing', 'Served', 14, '2026-10-29 20:06:00'), (383, 'Served', 'Closed', 17, '2026-10-29 20:35:00');
COMMIT;

-- order 380 | DineFlow Kadıköy table 3 | 2026-10-29 19:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (380, 3, 2, 9, '2026-10-29 19:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (380, 15, 1, NULL), (380, 17, 1, NULL), (380, 32, 1, NULL), (380, 26, 3, NULL), (380, 31, 2, NULL), (380, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 380;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 380;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 380;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 380;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 380;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (380, 9, 1270.00, 'Card', 'Completed', '2026-10-29 20:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 380;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (380, 'Pending', 'Preparing', 2, '2026-10-29 19:52:00'), (380, 'Preparing', 'Served', 2, '2026-10-29 20:11:00'), (380, 'Served', 'Closed', 9, '2026-10-29 20:43:00');
COMMIT;

-- order 385 | DineFlow Ankara Kızılay table 1 | 2026-10-29 20:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (385, 28, 27, NULL, '2026-10-29 20:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (385, 16, 1, NULL), (385, 10, 1, NULL), (385, 2, 2, NULL), (385, 7, 1, NULL), (385, 5, 1, NULL), (385, 31, 1, NULL), (385, 27, 1, NULL), (385, 28, 1, NULL), (385, 26, 1, NULL), (385, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 385;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 385;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 385;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 385;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 385;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (385, 30, 688.00, 'Card', 'Completed', '2026-10-29 20:53:00'), (385, 30, 688.00, 'Card', 'Completed', '2026-10-29 20:54:00'), (385, 30, 689.00, 'Cash', 'Completed', '2026-10-29 20:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 385;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (385, 'Pending', 'Preparing', 27, '2026-10-29 20:09:00'), (385, 'Preparing', 'Served', 27, '2026-10-29 20:30:00'), (385, 'Served', 'Closed', 30, '2026-10-29 20:56:00');
COMMIT;

-- order 381 | DineFlow Kadıköy table 1 | 2026-10-29 21:13 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (381, 1, 2, 12, '2026-10-29 21:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (381, 13, 1, NULL), (381, 2, 1, NULL), (381, 1, 1, NULL), (381, 7, 1, NULL), (381, 31, 1, NULL), (381, 28, 1, NULL), (381, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 381;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (381, 'Pending', 'Cancelled', 2, '2026-10-29 21:17:00');
COMMIT;

-- order 397 | DineFlow Ankara Kızılay table 3 | 2026-10-30 12:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (397, 30, 27, NULL, '2026-10-30 12:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (397, 13, 1, 'Well done'), (397, 19, 1, 'Well done'), (397, 4, 1, NULL), (397, 1, 2, NULL), (397, 7, 2, NULL), (397, 26, 4, NULL), (397, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 397;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 397;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 397;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 397;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 397;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (397, 30, 940.00, 'Cash', 'Completed', '2026-10-30 13:51:00'), (397, 30, 940.00, 'Card', 'Completed', '2026-10-30 13:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 397;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (397, 'Pending', 'Preparing', 27, '2026-10-30 12:48:00'), (397, 'Preparing', 'Served', 27, '2026-10-30 13:09:00'), (397, 'Served', 'Closed', 30, '2026-10-30 13:53:00');
COMMIT;

-- order 389 | DineFlow Beşiktaş table 3 | 2026-10-30 12:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (389, 13, 14, NULL, '2026-10-30 12:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (389, 20, 3, NULL), (389, 13, 1, NULL), (389, 26, 2, NULL), (389, 29, 1, NULL), (389, 30, 1, NULL), (389, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 389;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 389;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 389;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 389;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 389;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (389, 18, 2035.00, 'Card', 'Failed', '2026-10-30 13:57:00'), (389, 18, 2035.00, 'Cash', 'Completed', '2026-10-30 13:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 389;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (389, 'Pending', 'Preparing', 14, '2026-10-30 12:53:00'), (389, 'Preparing', 'Served', 14, '2026-10-30 13:09:00'), (389, 'Served', 'Closed', 18, '2026-10-30 13:59:00');
COMMIT;

-- order 390 | DineFlow Beşiktaş table 1 | 2026-10-30 13:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (390, 11, 12, NULL, '2026-10-30 13:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (390, 19, 1, NULL), (390, 17, 1, NULL), (390, 4, 1, NULL), (390, 5, 1, NULL), (390, 9, 1, NULL), (390, 32, 1, NULL), (390, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 390;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 390;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 390;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 390;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 390;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (390, 17, 1470.00, 'Card', 'Completed', '2026-10-30 14:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 390;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (390, 'Pending', 'Preparing', 12, '2026-10-30 13:16:00'), (390, 'Preparing', 'Served', 12, '2026-10-30 13:35:00'), (390, 'Served', 'Closed', 17, '2026-10-30 14:12:00');
COMMIT;

-- order 386 | DineFlow Kadıköy table 3 | 2026-10-30 13:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (386, 3, 4, NULL, '2026-10-30 13:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (386, 16, 1, NULL), (386, 11, 1, NULL), (386, 21, 1, NULL), (386, 31, 1, NULL), (386, 28, 1, NULL), (386, 26, 2, NULL), (386, 30, 1, NULL), (386, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 386;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 386;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 386;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 386;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 386;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (386, 10, 1895.00, 'Card', 'Completed', '2026-10-30 15:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 386;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (386, 'Pending', 'Preparing', 4, '2026-10-30 13:40:00'), (386, 'Preparing', 'Served', 4, '2026-10-30 14:05:00'), (386, 'Served', 'Closed', 10, '2026-10-30 15:05:00');
COMMIT;

-- order 387 | DineFlow Kadıköy table 4 | 2026-10-30 14:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (387, 4, 5, 10, '2026-10-30 14:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (387, 13, 1, NULL), (387, 12, 1, NULL), (387, 11, 1, NULL), (387, 5, 1, NULL), (387, 27, 1, NULL), (387, 30, 1, NULL), (387, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 387;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 387;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 387;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 387;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 387;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (387, 9, 1650.00, 'Card', 'Completed', '2026-10-30 16:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 387;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (387, 'Pending', 'Preparing', 5, '2026-10-30 15:05:00'), (387, 'Preparing', 'Served', 5, '2026-10-30 15:24:00'), (387, 'Served', 'Closed', 9, '2026-10-30 16:01:00');
COMMIT;

-- order 391 | DineFlow Beşiktaş table 1 | 2026-10-30 16:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (391, 11, 14, NULL, '2026-10-30 16:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (391, 15, 1, NULL), (391, 20, 1, NULL), (391, 5, 1, NULL), (391, 31, 1, NULL), (391, 26, 1, NULL), (391, 30, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 391;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 391;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 391;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 391;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 391;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (391, 17, 1155.00, 'Card', 'Completed', '2026-10-30 17:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 391;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (391, 'Pending', 'Preparing', 14, '2026-10-30 16:06:00'), (391, 'Preparing', 'Served', 14, '2026-10-30 16:22:00'), (391, 'Served', 'Closed', 17, '2026-10-30 17:16:00');
COMMIT;

-- order 392 | DineFlow Beşiktaş table 2 | 2026-10-30 16:32 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (392, 12, 14, NULL, '2026-10-30 16:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (392, 12, 1, NULL), (392, 7, 1, NULL), (392, 31, 1, NULL), (392, 29, 1, NULL), (392, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 392;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (392, 'Pending', 'Cancelled', 14, '2026-10-30 16:36:00');
COMMIT;

-- order 388 | DineFlow Kadıköy table 3 | 2026-10-30 19:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (388, 3, 4, 42, '2026-10-30 19:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (388, 16, 2, NULL), (388, 11, 1, NULL), (388, 19, 1, NULL), (388, 4, 1, NULL), (388, 3, 2, NULL), (388, 2, 1, NULL), (388, 6, 1, NULL), (388, 5, 1, NULL), (388, 28, 2, NULL), (388, 31, 1, NULL), (388, 26, 1, NULL), (388, 32, 1, NULL), (388, 24, 2, NULL), (388, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 388;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 388;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 388;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 388;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 388;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (388, 9, 3465.00, 'Card', 'Completed', '2026-10-30 20:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 388;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (388, 'Pending', 'Preparing', 4, '2026-10-30 19:39:00'), (388, 'Preparing', 'Served', 4, '2026-10-30 20:09:00'), (388, 'Served', 'Closed', 9, '2026-10-30 20:42:00');
COMMIT;

-- order 394 | DineFlow Şişli table 1 | 2026-10-30 19:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (394, 20, 22, 37, '2026-10-30 19:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (394, 16, 1, NULL), (394, 2, 1, NULL), (394, 7, 1, NULL), (394, 5, 1, NULL), (394, 26, 2, NULL), (394, 28, 1, NULL), (394, 32, 1, NULL), (394, 23, 1, NULL), (394, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 394;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 394;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 394;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 394;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 394;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (394, 25, 1520.00, 'Card', 'Completed', '2026-10-30 20:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 394;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (394, 'Pending', 'Preparing', 22, '2026-10-30 19:55:00'), (394, 'Preparing', 'Served', 22, '2026-10-30 20:17:00'), (394, 'Served', 'Closed', 25, '2026-10-30 20:56:00');
COMMIT;

-- order 393 | DineFlow Beşiktaş table 3 | 2026-10-30 21:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (393, 13, 13, NULL, '2026-10-30 21:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (393, 12, 1, 'Sauce on the side'), (393, 13, 1, NULL), (393, 3, 1, NULL), (393, 4, 1, NULL), (393, 1, 1, NULL), (393, 6, 1, NULL), (393, 26, 3, NULL), (393, 32, 1, NULL), (393, 31, 1, NULL), (393, 22, 1, NULL), (393, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 393;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 393;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 393;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 393;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 393;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (393, 18, 2195.00, 'Card', 'Failed', '2026-10-30 23:05:00'), (393, 18, 2195.00, 'Cash', 'Completed', '2026-10-30 23:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 393;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (393, 'Pending', 'Preparing', 13, '2026-10-30 21:31:00'), (393, 'Preparing', 'Served', 13, '2026-10-30 21:57:00'), (393, 'Served', 'Closed', 18, '2026-10-30 23:07:00');
COMMIT;

-- order 398 | DineFlow Ankara Kızılay table 3 | 2026-10-30 21:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (398, 30, 28, NULL, '2026-10-30 21:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (398, 12, 2, NULL), (398, 20, 1, NULL), (398, 9, 1, NULL), (398, 26, 1, NULL), (398, 29, 1, NULL), (398, 28, 1, NULL), (398, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 398;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 398;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 398;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 398;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 398;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (398, 30, 1650.00, 'Card', 'Completed', '2026-10-30 23:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 398;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (398, 'Pending', 'Preparing', 28, '2026-10-30 21:52:00'), (398, 'Preparing', 'Served', 28, '2026-10-30 22:23:00'), (398, 'Served', 'Closed', 30, '2026-10-30 23:19:00');
COMMIT;

-- order 396 | DineFlow Şişli table 4 | 2026-10-30 22:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (396, 23, 20, NULL, '2026-10-30 22:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (396, 12, 1, NULL), (396, 16, 1, 'Sauce on the side'), (396, 19, 2, NULL), (396, 27, 2, NULL), (396, 28, 1, NULL), (396, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 396;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 396;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 396;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 396;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 396;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (396, 25, 1910.00, 'Card', 'Completed', '2026-10-30 23:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 396;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (396, 'Pending', 'Preparing', 20, '2026-10-30 22:34:00'), (396, 'Preparing', 'Served', 20, '2026-10-30 22:53:00'), (396, 'Served', 'Closed', 25, '2026-10-30 23:35:00');
COMMIT;

-- order 395 | DineFlow Şişli table 3 | 2026-10-30 22:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (395, 22, 22, 5, '2026-10-30 22:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (395, 16, 2, NULL), (395, 20, 1, NULL), (395, 2, 1, NULL), (395, 26, 1, NULL), (395, 28, 2, NULL), (395, 30, 1, NULL), (395, 27, 1, NULL), (395, 22, 1, NULL), (395, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 395;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 395;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 395;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 395;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 395;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (395, 25, 746.00, 'Card', 'Completed', '2026-10-31 00:15:00'), (395, 25, 746.00, 'Card', 'Completed', '2026-10-31 00:16:00'), (395, 25, 748.00, 'Card', 'Completed', '2026-10-31 00:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 395;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (395, 'Pending', 'Preparing', 22, '2026-10-30 23:01:00'), (395, 'Preparing', 'Served', 22, '2026-10-30 23:17:00'), (395, 'Served', 'Closed', 25, '2026-10-31 00:18:00');
COMMIT;

-- order 411 | DineFlow Şişli table 3 | 2026-10-31 11:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (411, 22, 20, 21, '2026-10-31 11:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (411, 10, 1, NULL), (411, 14, 1, NULL), (411, 11, 1, NULL), (411, 2, 1, NULL), (411, 3, 2, NULL), (411, 6, 1, NULL), (411, 9, 1, NULL), (411, 32, 2, NULL), (411, 30, 1, NULL), (411, 26, 1, NULL), (411, 31, 1, NULL), (411, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 411;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 411;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 411;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 411;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 411;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (411, 25, 2325.00, 'Card', 'Completed', '2026-10-31 13:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 411;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (411, 'Pending', 'Preparing', 20, '2026-10-31 11:48:00'), (411, 'Preparing', 'Served', 20, '2026-10-31 12:15:00'), (411, 'Served', 'Closed', 25, '2026-10-31 13:15:00');
COMMIT;

-- order 404 | DineFlow Beşiktaş table 3 | 2026-10-31 11:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (404, 13, 13, 31, '2026-10-31 11:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (404, 16, 1, 'No tomatoes'), (404, 14, 1, NULL), (404, 32, 2, NULL), (404, 31, 1, NULL), (404, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 404;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 404;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 404;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 404;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 404;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (404, 17, 1055.00, 'Cash', 'Completed', '2026-10-31 12:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 404;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (404, 'Pending', 'Preparing', 13, '2026-10-31 11:58:00'), (404, 'Preparing', 'Served', 13, '2026-10-31 12:12:00'), (404, 'Served', 'Closed', 17, '2026-10-31 12:54:00');
COMMIT;

-- order 399 | DineFlow Kadıköy table 3 | 2026-10-31 12:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (399, 3, 3, 39, '2026-10-31 12:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (399, 21, 1, NULL), (399, 16, 1, NULL), (399, 14, 1, NULL), (399, 4, 1, NULL), (399, 2, 2, NULL), (399, 28, 1, NULL), (399, 26, 2, NULL), (399, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 399;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 399;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 399;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 399;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 399;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (399, 9, 2130.00, 'Card', 'Completed', '2026-10-31 13:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 399;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (399, 'Pending', 'Preparing', 3, '2026-10-31 12:25:00'), (399, 'Preparing', 'Served', 3, '2026-10-31 12:55:00'), (399, 'Served', 'Closed', 9, '2026-10-31 13:56:00');
COMMIT;

-- order 405 | DineFlow Beşiktaş table 3 | 2026-10-31 13:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (405, 13, 14, 35, '2026-10-31 13:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (405, 21, 1, NULL), (405, 12, 1, NULL), (405, 2, 1, NULL), (405, 3, 1, NULL), (405, 1, 1, NULL), (405, 9, 1, NULL), (405, 8, 1, NULL), (405, 26, 2, NULL), (405, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 405;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 405;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 405;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 405;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 405;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (405, 18, 1980.00, 'Card', 'Completed', '2026-10-31 15:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 405;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (405, 'Pending', 'Preparing', 14, '2026-10-31 13:46:00'), (405, 'Preparing', 'Served', 14, '2026-10-31 14:13:00'), (405, 'Served', 'Closed', 18, '2026-10-31 15:08:00');
COMMIT;

-- order 400 | DineFlow Kadıköy table 4 | 2026-10-31 13:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (400, 4, 3, 9, '2026-10-31 13:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (400, 12, 1, NULL), (400, 18, 2, NULL), (400, 28, 1, NULL), (400, 27, 1, NULL), (400, 30, 1, NULL), (400, 31, 1, NULL), (400, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 400;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 400;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 400;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 400;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 400;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (400, 10, 1127.00, 'Cash', 'Completed', '2026-10-31 14:57:00'), (400, 10, 1128.00, 'Card', 'Completed', '2026-10-31 14:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 400;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (400, 'Pending', 'Preparing', 3, '2026-10-31 13:56:00'), (400, 'Preparing', 'Served', 3, '2026-10-31 14:13:00'), (400, 'Served', 'Closed', 10, '2026-10-31 14:59:00');
COMMIT;

-- order 406 | DineFlow Beşiktaş table 4 | 2026-10-31 14:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (406, 14, 13, NULL, '2026-10-31 14:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (406, 19, 1, NULL), (406, 17, 1, NULL), (406, 13, 1, 'No tomatoes'), (406, 26, 1, NULL), (406, 31, 1, NULL), (406, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 406;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 406;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 406;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 406;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 406;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (406, 18, 1535.00, 'Card', 'Completed', '2026-10-31 15:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 406;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (406, 'Pending', 'Preparing', 13, '2026-10-31 14:37:00'), (406, 'Preparing', 'Served', 13, '2026-10-31 14:53:00'), (406, 'Served', 'Closed', 18, '2026-10-31 15:52:00');
COMMIT;

-- order 407 | DineFlow Beşiktaş table 6 | 2026-10-31 14:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (407, 16, 13, 16, '2026-10-31 14:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (407, 19, 2, NULL), (407, 16, 1, NULL), (407, 15, 1, NULL), (407, 10, 1, NULL), (407, 14, 1, NULL), (407, 5, 1, NULL), (407, 7, 1, NULL), (407, 32, 1, NULL), (407, 26, 1, NULL), (407, 30, 3, NULL), (407, 29, 1, NULL), (407, 28, 1, NULL), (407, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 407;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 407;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 407;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 407;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 407;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (407, 17, 3340.00, 'Other', 'Completed', '2026-10-31 16:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 407;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (407, 'Pending', 'Preparing', 13, '2026-10-31 15:00:00'), (407, 'Preparing', 'Served', 13, '2026-10-31 15:16:00'), (407, 'Served', 'Closed', 17, '2026-10-31 16:06:00');
COMMIT;

-- order 412 | DineFlow Şişli table 1 | 2026-10-31 16:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (412, 20, 21, 8, '2026-10-31 16:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (412, 21, 1, NULL), (412, 7, 1, NULL), (412, 31, 1, NULL), (412, 30, 1, NULL), (412, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 412;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 412;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 412;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 412;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 412;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (412, 25, 1065.00, 'Card', 'Completed', '2026-10-31 17:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 412;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (412, 'Pending', 'Preparing', 21, '2026-10-31 16:20:00'), (412, 'Preparing', 'Served', 21, '2026-10-31 16:45:00'), (412, 'Served', 'Closed', 25, '2026-10-31 17:25:00');
COMMIT;

-- order 413 | DineFlow Şişli table 1 | 2026-10-31 18:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (413, 20, 20, NULL, '2026-10-31 18:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (413, 20, 1, NULL), (413, 8, 1, NULL), (413, 28, 2, NULL), (413, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 413;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 413;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 413;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 413;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 413;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (413, 25, 830.00, 'Card', 'Completed', '2026-10-31 19:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 413;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (413, 'Pending', 'Preparing', 20, '2026-10-31 18:21:00'), (413, 'Preparing', 'Served', 20, '2026-10-31 18:46:00'), (413, 'Served', 'Closed', 25, '2026-10-31 19:47:00');
COMMIT;

-- order 408 | DineFlow Beşiktaş table 3 | 2026-10-31 18:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (408, 13, 13, NULL, '2026-10-31 18:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (408, 14, 1, NULL), (408, 21, 1, NULL), (408, 16, 1, NULL), (408, 7, 1, NULL), (408, 9, 1, NULL), (408, 5, 1, NULL), (408, 28, 3, NULL), (408, 32, 2, NULL), (408, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 408;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 408;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 408;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 408;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 408;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (408, 17, 2330.00, 'Cash', 'Completed', '2026-10-31 20:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 408;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (408, 'Pending', 'Preparing', 13, '2026-10-31 18:55:00'), (408, 'Preparing', 'Served', 13, '2026-10-31 19:18:00'), (408, 'Served', 'Closed', 17, '2026-10-31 20:01:00');
COMMIT;

-- order 402 | DineFlow Kadıköy table 2 | 2026-10-31 20:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (402, 2, 5, NULL, '2026-10-31 20:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (402, 13, 1, NULL), (402, 4, 1, NULL), (402, 31, 1, NULL), (402, 32, 1, NULL), (402, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 402;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 402;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 402;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 402;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 402;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (402, 9, 522.00, 'Cash', 'Completed', '2026-10-31 21:26:00'), (402, 9, 523.00, 'Card', 'Completed', '2026-10-31 21:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 402;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (402, 'Pending', 'Preparing', 5, '2026-10-31 20:31:00'), (402, 'Preparing', 'Served', 5, '2026-10-31 20:50:00'), (402, 'Served', 'Closed', 9, '2026-10-31 21:28:00');
COMMIT;

-- order 414 | DineFlow Şişli table 3 | 2026-10-31 20:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (414, 22, 20, 9, '2026-10-31 20:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (414, 18, 1, NULL), (414, 14, 1, NULL), (414, 12, 1, NULL), (414, 1, 1, NULL), (414, 3, 2, NULL), (414, 7, 1, NULL), (414, 5, 1, NULL), (414, 26, 1, NULL), (414, 28, 3, NULL), (414, 31, 1, NULL), (414, 27, 2, NULL), (414, 23, 2, NULL), (414, 22, 1, NULL), (414, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 414;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 414;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 414;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 414;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 414;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (414, 25, 3345.00, 'Card', 'Completed', '2026-10-31 21:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 414;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (414, 'Pending', 'Preparing', 20, '2026-10-31 20:31:00'), (414, 'Preparing', 'Served', 20, '2026-10-31 20:53:00'), (414, 'Served', 'Closed', 25, '2026-10-31 21:32:00');
COMMIT;

-- order 401 | DineFlow Kadıköy table 1 | 2026-10-31 20:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (401, 1, 4, NULL, '2026-10-31 20:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (401, 19, 1, NULL), (401, 21, 1, NULL), (401, 1, 2, NULL), (401, 30, 1, NULL), (401, 28, 1, NULL), (401, 27, 1, NULL), (401, 31, 1, NULL), (401, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 401;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 401;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 401;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 401;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 401;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (401, 10, 1885.00, 'Card', 'Completed', '2026-10-31 21:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 401;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (401, 'Pending', 'Preparing', 4, '2026-10-31 20:35:00'), (401, 'Preparing', 'Served', 4, '2026-10-31 20:59:00'), (401, 'Served', 'Closed', 10, '2026-10-31 21:56:00');
COMMIT;

-- order 409 | DineFlow Beşiktaş table 3 | 2026-10-31 20:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (409, 13, 13, NULL, '2026-10-31 20:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (409, 20, 1, NULL), (409, 17, 1, NULL), (409, 5, 1, NULL), (409, 8, 1, NULL), (409, 31, 1, NULL), (409, 26, 1, NULL), (409, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 409;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 409;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 409;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 409;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 409;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (409, 17, 1365.00, 'Card', 'Completed', '2026-10-31 21:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 409;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (409, 'Pending', 'Preparing', 13, '2026-10-31 20:38:00'), (409, 'Preparing', 'Served', 13, '2026-10-31 21:04:00'), (409, 'Served', 'Closed', 17, '2026-10-31 21:48:00');
COMMIT;

-- order 410 | DineFlow Beşiktaş table 6 | 2026-10-31 21:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (410, 16, 12, NULL, '2026-10-31 21:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (410, 16, 1, NULL), (410, 21, 1, NULL), (410, 20, 1, NULL), (410, 19, 1, NULL), (410, 11, 1, NULL), (410, 26, 1, NULL), (410, 32, 1, NULL), (410, 29, 1, NULL), (410, 31, 1, NULL), (410, 27, 1, NULL), (410, 30, 1, NULL), (410, 24, 1, NULL), (410, 23, 2, NULL), (410, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 410;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 410;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 410;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 410;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 410;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (410, 17, 3905.00, 'Card', 'Completed', '2026-10-31 22:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 410;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (410, 'Pending', 'Preparing', 12, '2026-10-31 21:24:00'), (410, 'Preparing', 'Served', 12, '2026-10-31 21:49:00'), (410, 'Served', 'Closed', 17, '2026-10-31 22:31:00');
COMMIT;

-- order 415 | DineFlow Şişli table 1 | 2026-10-31 21:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (415, 20, 20, 15, '2026-10-31 21:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (415, 14, 1, NULL), (415, 1, 1, NULL), (415, 7, 1, NULL), (415, 27, 1, NULL), (415, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 415;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 415;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 415;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 415;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 415;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (415, 25, 750.00, 'Card', 'Failed', '2026-10-31 22:39:00'), (415, 25, 750.00, 'Cash', 'Completed', '2026-10-31 22:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 415;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (415, 'Pending', 'Preparing', 20, '2026-10-31 21:43:00'), (415, 'Preparing', 'Served', 20, '2026-10-31 22:11:00'), (415, 'Served', 'Closed', 25, '2026-10-31 22:41:00');
COMMIT;

-- order 403 | DineFlow Kadıköy table 1 | 2026-10-31 22:10 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (403, 1, 3, NULL, '2026-10-31 22:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (403, 15, 1, NULL), (403, 18, 1, NULL), (403, 2, 2, NULL), (403, 28, 1, NULL), (403, 31, 1, NULL), (403, 26, 1, NULL), (403, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 403;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (403, 'Pending', 'Cancelled', 3, '2026-10-31 22:14:00');
COMMIT;

-- EVENT 2026-11-01: the Ankara Kızılay branch has closed (BR-15)
UPDATE Staff  SET IsActive = FALSE WHERE BranchID = 4;
UPDATE Branch SET IsActive = FALSE WHERE BranchID = 4;
COMMIT;

-- order 416 | DineFlow Kadıköy table 1 | 2026-11-01 16:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (416, 1, 3, 22, '2026-11-01 16:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (416, 12, 1, NULL), (416, 16, 1, 'No onions'), (416, 1, 1, NULL), (416, 26, 2, NULL), (416, 27, 1, NULL), (416, 31, 1, NULL), (416, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 416;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 416;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 416;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 416;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 416;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (416, 9, 1395.00, 'Card', 'Completed', '2026-11-01 17:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 416;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (416, 'Pending', 'Preparing', 3, '2026-11-01 16:04:00'), (416, 'Preparing', 'Served', 3, '2026-11-01 16:29:00'), (416, 'Served', 'Closed', 9, '2026-11-01 17:27:00');
COMMIT;

-- order 423 | DineFlow Beşiktaş table 1 | 2026-11-01 16:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (423, 11, 13, NULL, '2026-11-01 16:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (423, 20, 1, NULL), (423, 5, 1, NULL), (423, 26, 1, NULL), (423, 28, 1, NULL), (423, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 423;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 423;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 423;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 423;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 423;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (423, 18, 900.00, 'Card', 'Completed', '2026-11-01 17:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 423;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (423, 'Pending', 'Preparing', 13, '2026-11-01 16:25:00'), (423, 'Preparing', 'Served', 13, '2026-11-01 16:39:00'), (423, 'Served', 'Closed', 18, '2026-11-01 17:28:00');
COMMIT;

-- order 417 | DineFlow Kadıköy table 3 | 2026-11-01 16:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (417, 3, 4, NULL, '2026-11-01 16:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (417, 13, 1, NULL), (417, 16, 2, 'Extra spicy'), (417, 21, 1, NULL), (417, 1, 1, NULL), (417, 7, 1, NULL), (417, 27, 2, NULL), (417, 28, 1, NULL), (417, 29, 1, NULL), (417, 26, 1, NULL), (417, 32, 1, NULL), (417, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 417;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 417;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 417;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 417;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 417;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (417, 9, 2945.00, 'Cash', 'Completed', '2026-11-01 18:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 417;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (417, 'Pending', 'Preparing', 4, '2026-11-01 16:45:00'), (417, 'Preparing', 'Served', 4, '2026-11-01 17:04:00'), (417, 'Served', 'Closed', 9, '2026-11-01 18:09:00');
COMMIT;

-- order 418 | DineFlow Kadıköy table 1 | 2026-11-01 18:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (418, 1, 5, NULL, '2026-11-01 18:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (418, 17, 1, NULL), (418, 16, 1, NULL), (418, 31, 1, NULL), (418, 26, 2, NULL), (418, 28, 1, NULL), (418, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 418;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 418;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 418;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 418;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 418;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (418, 10, 538.00, 'Card', 'Completed', '2026-11-01 19:41:00'), (418, 10, 538.00, 'Cash', 'Completed', '2026-11-01 19:42:00'), (418, 10, 539.00, 'Other', 'Completed', '2026-11-01 19:43:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 418;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (418, 'Pending', 'Preparing', 5, '2026-11-01 18:22:00'), (418, 'Preparing', 'Served', 5, '2026-11-01 18:53:00'), (418, 'Served', 'Closed', 10, '2026-11-01 19:44:00');
COMMIT;

-- order 419 | DineFlow Kadıköy table 3 | 2026-11-01 19:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (419, 3, 3, NULL, '2026-11-01 19:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (419, 18, 1, 'No tomatoes'), (419, 16, 1, NULL), (419, 17, 1, NULL), (419, 1, 1, NULL), (419, 4, 1, NULL), (419, 6, 1, NULL), (419, 8, 1, NULL), (419, 28, 1, NULL), (419, 30, 1, NULL), (419, 31, 1, NULL), (419, 26, 1, NULL), (419, 22, 2, NULL), (419, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 419;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 419;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 419;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 419;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 419;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (419, 9, 3065.00, 'Card', 'Failed', '2026-11-01 20:39:00'), (419, 9, 3065.00, 'Cash', 'Completed', '2026-11-01 20:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 419;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (419, 'Pending', 'Preparing', 3, '2026-11-01 19:15:00'), (419, 'Preparing', 'Served', 3, '2026-11-01 19:39:00'), (419, 'Served', 'Closed', 9, '2026-11-01 20:41:00');
COMMIT;

-- order 424 | DineFlow Beşiktaş table 3 | 2026-11-01 19:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (424, 13, 14, 6, '2026-11-01 19:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (424, 13, 1, NULL), (424, 12, 1, NULL), (424, 1, 1, NULL), (424, 3, 1, NULL), (424, 6, 1, NULL), (424, 7, 1, NULL), (424, 28, 4, NULL), (424, 23, 1, NULL), (424, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 424;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 424;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 424;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 424;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 424;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (424, 17, 2120.00, 'Card', 'Failed', '2026-11-01 20:51:00'), (424, 17, 2120.00, 'Cash', 'Completed', '2026-11-01 20:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 424;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (424, 'Pending', 'Preparing', 14, '2026-11-01 19:43:00'), (424, 'Preparing', 'Served', 14, '2026-11-01 20:14:00'), (424, 'Served', 'Closed', 17, '2026-11-01 20:53:00');
COMMIT;

-- order 422 | DineFlow Kadıköy table 6 | 2026-11-01 20:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (422, 6, 5, 34, '2026-11-01 20:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (422, 20, 1, NULL), (422, 19, 1, NULL), (422, 13, 1, NULL), (422, 12, 1, NULL), (422, 17, 1, NULL), (422, 1, 3, NULL), (422, 6, 1, NULL), (422, 8, 1, NULL), (422, 28, 5, NULL), (422, 26, 1, NULL), (422, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 422;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 422;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 422;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 422;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 422;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (422, 10, 3250.00, 'Card', 'Completed', '2026-11-01 21:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 422;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (422, 'Pending', 'Preparing', 5, '2026-11-01 20:04:00'), (422, 'Preparing', 'Served', 5, '2026-11-01 20:30:00'), (422, 'Served', 'Closed', 10, '2026-11-01 21:20:00');
COMMIT;

-- order 420 | DineFlow Kadıköy table 4 | 2026-11-01 20:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (420, 4, 2, NULL, '2026-11-01 20:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (420, 15, 1, NULL), (420, 12, 1, NULL), (420, 13, 1, NULL), (420, 16, 1, NULL), (420, 1, 1, NULL), (420, 3, 2, NULL), (420, 2, 1, NULL), (420, 6, 1, NULL), (420, 8, 1, NULL), (420, 9, 1, NULL), (420, 28, 2, NULL), (420, 27, 2, NULL), (420, 26, 1, NULL), (420, 29, 1, NULL), (420, 30, 1, NULL), (420, 23, 2, NULL), (420, 24, 1, NULL), (420, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 420;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 420;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 420;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 420;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 420;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (420, 9, 4140.00, 'Card', 'Completed', '2026-11-01 21:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 420;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (420, 'Pending', 'Preparing', 2, '2026-11-01 20:11:00'), (420, 'Preparing', 'Served', 2, '2026-11-01 20:35:00'), (420, 'Served', 'Closed', 9, '2026-11-01 21:08:00');
COMMIT;

-- order 426 | DineFlow Beşiktaş table 2 | 2026-11-01 20:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (426, 12, 13, NULL, '2026-11-01 20:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (426, 13, 1, NULL), (426, 14, 1, 'Extra spicy'), (426, 2, 1, NULL), (426, 6, 1, NULL), (426, 31, 2, NULL), (426, 24, 1, NULL), (426, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 426;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 426;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 426;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 426;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 426;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (426, 17, 1600.00, 'Card', 'Failed', '2026-11-01 21:22:00'), (426, 17, 1600.00, 'Cash', 'Completed', '2026-11-01 21:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 426;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (426, 'Pending', 'Preparing', 13, '2026-11-01 20:12:00'), (426, 'Preparing', 'Served', 13, '2026-11-01 20:39:00'), (426, 'Served', 'Closed', 17, '2026-11-01 21:24:00');
COMMIT;

-- order 421 | DineFlow Kadıköy table 1 | 2026-11-01 20:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (421, 1, 5, NULL, '2026-11-01 20:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (421, 17, 1, NULL), (421, 11, 1, NULL), (421, 2, 1, NULL), (421, 32, 1, NULL), (421, 31, 1, NULL), (421, 24, 1, NULL), (421, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 421;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 421;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 421;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 421;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 421;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (421, 9, 1505.00, 'Cash', 'Completed', '2026-11-01 21:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 421;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (421, 'Pending', 'Preparing', 5, '2026-11-01 20:20:00'), (421, 'Preparing', 'Served', 5, '2026-11-01 20:38:00'), (421, 'Served', 'Closed', 9, '2026-11-01 21:38:00');
COMMIT;

-- order 425 | DineFlow Beşiktaş table 1 | 2026-11-01 20:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (425, 11, 12, 19, '2026-11-01 20:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (425, 21, 1, NULL), (425, 10, 1, NULL), (425, 28, 2, NULL), (425, 22, 1, NULL), (425, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 425;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 425;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 425;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 425;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 425;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (425, 17, 1840.00, 'Other', 'Completed', '2026-11-01 21:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 425;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (425, 'Pending', 'Preparing', 12, '2026-11-01 20:27:00'), (425, 'Preparing', 'Served', 12, '2026-11-01 20:50:00'), (425, 'Served', 'Closed', 17, '2026-11-01 21:47:00');
COMMIT;

-- order 431 | DineFlow Beşiktaş table 3 | 2026-11-02 11:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (431, 13, 13, NULL, '2026-11-02 11:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (431, 17, 1, NULL), (431, 13, 1, NULL), (431, 9, 1, NULL), (431, 26, 1, NULL), (431, 28, 1, NULL), (431, 32, 2, NULL), (431, 29, 1, NULL), (431, 27, 1, NULL), (431, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 431;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 431;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 431;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 431;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 431;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (431, 17, 880.00, 'Card', 'Completed', '2026-11-02 12:11:00'), (431, 17, 880.00, 'Card', 'Completed', '2026-11-02 12:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 431;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (431, 'Pending', 'Preparing', 13, '2026-11-02 11:09:00'), (431, 'Preparing', 'Served', 13, '2026-11-02 11:36:00'), (431, 'Served', 'Closed', 17, '2026-11-02 12:13:00');
COMMIT;

-- order 432 | DineFlow Beşiktaş table 1 | 2026-11-02 11:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (432, 11, 14, NULL, '2026-11-02 11:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (432, 19, 1, NULL), (432, 4, 1, NULL), (432, 6, 1, NULL), (432, 5, 1, NULL), (432, 26, 1, NULL), (432, 30, 1, NULL), (432, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 432;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 432;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 432;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 432;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 432;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (432, 17, 525.00, 'Card', 'Completed', '2026-11-02 12:50:00'), (432, 17, 525.00, 'Card', 'Completed', '2026-11-02 12:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 432;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (432, 'Pending', 'Preparing', 14, '2026-11-02 11:59:00'), (432, 'Preparing', 'Served', 14, '2026-11-02 12:19:00'), (432, 'Served', 'Closed', 17, '2026-11-02 12:52:00');
COMMIT;

-- order 433 | DineFlow Beşiktaş table 2 | 2026-11-02 12:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (433, 12, 13, 33, '2026-11-02 12:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (433, 20, 1, NULL), (433, 29, 1, NULL), (433, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 433;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 433;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 433;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 433;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 433;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (433, 17, 370.00, 'Cash', 'Completed', '2026-11-02 14:01:00'), (433, 17, 370.00, 'Cash', 'Completed', '2026-11-02 14:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 433;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (433, 'Pending', 'Preparing', 13, '2026-11-02 12:55:00'), (433, 'Preparing', 'Served', 13, '2026-11-02 13:20:00'), (433, 'Served', 'Closed', 17, '2026-11-02 14:03:00');
COMMIT;

-- order 427 | DineFlow Kadıköy table 1 | 2026-11-02 13:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (427, 1, 2, 17, '2026-11-02 13:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (427, 11, 1, 'Well done'), (427, 13, 1, 'Extra spicy'), (427, 1, 1, NULL), (427, 4, 1, NULL), (427, 5, 1, NULL), (427, 28, 2, NULL), (427, 30, 1, NULL), (427, 24, 1, NULL), (427, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 427;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 427;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 427;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 427;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 427;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (427, 9, 650.00, 'Cash', 'Completed', '2026-11-02 14:48:00'), (427, 9, 650.00, 'Card', 'Completed', '2026-11-02 14:49:00'), (427, 9, 650.00, 'Card', 'Completed', '2026-11-02 14:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 427;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (427, 'Pending', 'Preparing', 2, '2026-11-02 13:16:00'), (427, 'Preparing', 'Served', 2, '2026-11-02 13:45:00'), (427, 'Served', 'Closed', 9, '2026-11-02 14:51:00');
COMMIT;

-- order 434 | DineFlow Beşiktaş table 1 | 2026-11-02 18:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (434, 11, 12, NULL, '2026-11-02 18:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (434, 17, 2, NULL), (434, 32, 1, NULL), (434, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 434;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 434;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 434;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 434;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 434;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (434, 17, 1210.00, 'Card', 'Completed', '2026-11-02 20:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 434;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (434, 'Pending', 'Preparing', 12, '2026-11-02 18:53:00'), (434, 'Preparing', 'Served', 12, '2026-11-02 19:21:00'), (434, 'Served', 'Closed', 17, '2026-11-02 20:15:00');
COMMIT;

-- order 435 | DineFlow Beşiktaş table 2 | 2026-11-02 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (435, 12, 12, NULL, '2026-11-02 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (435, 13, 2, NULL), (435, 6, 1, NULL), (435, 8, 1, NULL), (435, 28, 2, NULL), (435, 31, 1, NULL), (435, 26, 1, NULL), (435, 23, 1, NULL), (435, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 435;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 435;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 435;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 435;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 435;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (435, 18, 2035.00, 'Cash', 'Completed', '2026-11-02 21:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 435;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (435, 'Pending', 'Preparing', 12, '2026-11-02 20:08:00'), (435, 'Preparing', 'Served', 12, '2026-11-02 20:33:00'), (435, 'Served', 'Closed', 18, '2026-11-02 21:27:00');
COMMIT;

-- order 428 | DineFlow Kadıköy table 1 | 2026-11-02 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (428, 1, 5, NULL, '2026-11-02 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (428, 10, 1, NULL), (428, 27, 1, NULL), (428, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 428;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 428;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 428;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 428;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 428;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (428, 10, 213.00, 'Card', 'Completed', '2026-11-02 21:43:00'), (428, 10, 213.00, 'Cash', 'Completed', '2026-11-02 21:44:00'), (428, 10, 214.00, 'Cash', 'Completed', '2026-11-02 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 428;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (428, 'Pending', 'Preparing', 5, '2026-11-02 20:21:00'), (428, 'Preparing', 'Served', 5, '2026-11-02 20:39:00'), (428, 'Served', 'Closed', 10, '2026-11-02 21:46:00');
COMMIT;

-- order 429 | DineFlow Kadıköy table 2 | 2026-11-02 20:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (429, 2, 3, NULL, '2026-11-02 20:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (429, 16, 1, NULL), (429, 1, 1, NULL), (429, 6, 1, NULL), (429, 26, 1, NULL), (429, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 429;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 429;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 429;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 429;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 429;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (429, 10, 425.00, 'Other', 'Completed', '2026-11-02 21:47:00'), (429, 10, 425.00, 'Other', 'Completed', '2026-11-02 21:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 429;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (429, 'Pending', 'Preparing', 3, '2026-11-02 21:01:00'), (429, 'Preparing', 'Served', 3, '2026-11-02 21:23:00'), (429, 'Served', 'Closed', 10, '2026-11-02 21:49:00');
COMMIT;

-- order 436 | DineFlow Beşiktaş table 3 | 2026-11-02 21:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (436, 13, 13, NULL, '2026-11-02 21:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (436, 17, 1, NULL), (436, 19, 2, NULL), (436, 10, 1, NULL), (436, 30, 1, NULL), (436, 28, 1, NULL), (436, 27, 1, NULL), (436, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 436;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 436;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 436;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 436;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 436;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (436, 18, 2040.00, 'Card', 'Completed', '2026-11-02 22:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 436;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (436, 'Pending', 'Preparing', 13, '2026-11-02 21:15:00'), (436, 'Preparing', 'Served', 13, '2026-11-02 21:42:00'), (436, 'Served', 'Closed', 18, '2026-11-02 22:43:00');
COMMIT;

-- order 430 | DineFlow Kadıköy table 1 | 2026-11-02 22:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (430, 1, 5, NULL, '2026-11-02 22:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (430, 11, 1, NULL), (430, 14, 1, NULL), (430, 2, 1, NULL), (430, 7, 1, NULL), (430, 31, 2, NULL), (430, 24, 1, NULL), (430, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 430;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 430;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 430;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 430;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 430;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (430, 10, 725.00, 'Cash', 'Completed', '2026-11-02 23:53:00'), (430, 10, 725.00, 'Cash', 'Completed', '2026-11-02 23:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 430;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (430, 'Pending', 'Preparing', 5, '2026-11-02 22:42:00'), (430, 'Preparing', 'Served', 5, '2026-11-02 23:08:00'), (430, 'Served', 'Closed', 10, '2026-11-02 23:55:00');
COMMIT;

-- order 437 | DineFlow Beşiktaş table 3 | 2026-11-02 22:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (437, 13, 13, 27, '2026-11-02 22:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (437, 16, 2, NULL), (437, 17, 1, NULL), (437, 21, 1, NULL), (437, 2, 1, NULL), (437, 1, 2, NULL), (437, 3, 1, NULL), (437, 27, 4, NULL), (437, 31, 3, NULL), (437, 28, 1, NULL), (437, 23, 2, NULL), (437, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 437;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 437;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 437;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 437;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 437;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (437, 18, 1937.00, 'Cash', 'Completed', '2026-11-03 00:16:00'), (437, 18, 1938.00, 'Card', 'Completed', '2026-11-03 00:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 437;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (437, 'Pending', 'Preparing', 13, '2026-11-02 22:57:00'), (437, 'Preparing', 'Served', 13, '2026-11-02 23:19:00'), (437, 'Served', 'Closed', 18, '2026-11-03 00:18:00');
COMMIT;

-- order 438 | DineFlow Kadıköy table 1 | 2026-11-03 12:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (438, 1, 5, 10, '2026-11-03 12:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (438, 14, 1, NULL), (438, 9, 1, NULL), (438, 26, 1, NULL), (438, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 438;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 438;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 438;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 438;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 438;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (438, 10, 720.00, 'Cash', 'Completed', '2026-11-03 13:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 438;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (438, 'Pending', 'Preparing', 5, '2026-11-03 12:16:00'), (438, 'Preparing', 'Served', 5, '2026-11-03 12:42:00'), (438, 'Served', 'Closed', 10, '2026-11-03 13:46:00');
COMMIT;

-- order 439 | DineFlow Kadıköy table 2 | 2026-11-03 13:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (439, 2, 3, NULL, '2026-11-03 13:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (439, 19, 1, NULL), (439, 1, 1, NULL), (439, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 439;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 439;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 439;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 439;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 439;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (439, 9, 280.00, 'Card', 'Completed', '2026-11-03 14:44:00'), (439, 9, 280.00, 'Cash', 'Completed', '2026-11-03 14:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 439;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (439, 'Pending', 'Preparing', 3, '2026-11-03 13:35:00'), (439, 'Preparing', 'Served', 3, '2026-11-03 13:50:00'), (439, 'Served', 'Closed', 9, '2026-11-03 14:46:00');
COMMIT;

-- order 442 | DineFlow Beşiktaş table 3 | 2026-11-03 13:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (442, 13, 13, NULL, '2026-11-03 13:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (442, 18, 1, NULL), (442, 19, 1, NULL), (442, 10, 1, NULL), (442, 4, 2, NULL), (442, 6, 1, NULL), (442, 5, 1, NULL), (442, 9, 1, NULL), (442, 28, 1, NULL), (442, 30, 1, NULL), (442, 29, 1, NULL), (442, 31, 2, NULL), (442, 23, 3, NULL), (442, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 442;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 442;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 442;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 442;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 442;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (442, 18, 3320.00, 'Card', 'Completed', '2026-11-03 15:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 442;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (442, 'Pending', 'Preparing', 13, '2026-11-03 13:39:00'), (442, 'Preparing', 'Served', 13, '2026-11-03 14:03:00'), (442, 'Served', 'Closed', 18, '2026-11-03 15:13:00');
COMMIT;

-- order 445 | DineFlow Şişli table 3 | 2026-11-03 14:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (445, 22, 21, 27, '2026-11-03 14:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (445, 20, 2, NULL), (445, 32, 1, NULL), (445, 27, 2, NULL), (445, 29, 1, NULL), (445, 30, 1, NULL), (445, 24, 1, NULL), (445, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 445;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 445;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 445;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 445;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 445;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (445, 25, 1870.00, 'Card', 'Completed', '2026-11-03 15:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 445;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (445, 'Pending', 'Preparing', 21, '2026-11-03 14:41:00'), (445, 'Preparing', 'Served', 21, '2026-11-03 15:00:00'), (445, 'Served', 'Closed', 25, '2026-11-03 15:27:00');
COMMIT;

-- order 440 | DineFlow Kadıköy table 3 | 2026-11-03 14:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (440, 3, 4, NULL, '2026-11-03 14:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (440, 13, 1, NULL), (440, 12, 2, NULL), (440, 8, 1, NULL), (440, 28, 1, NULL), (440, 26, 1, NULL), (440, 31, 1, NULL), (440, 30, 1, NULL), (440, 27, 1, NULL), (440, 29, 1, NULL), (440, 24, 1, NULL), (440, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 440;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 440;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 440;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 440;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 440;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (440, 10, 2155.00, 'Card', 'Completed', '2026-11-03 16:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 440;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (440, 'Pending', 'Preparing', 4, '2026-11-03 14:51:00'), (440, 'Preparing', 'Served', 4, '2026-11-03 15:15:00'), (440, 'Served', 'Closed', 10, '2026-11-03 16:02:00');
COMMIT;

-- order 443 | DineFlow Beşiktaş table 1 | 2026-11-03 15:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (443, 11, 12, 16, '2026-11-03 15:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (443, 11, 1, NULL), (443, 16, 1, 'Well done'), (443, 1, 1, NULL), (443, 2, 1, NULL), (443, 31, 1, NULL), (443, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 443;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 443;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 443;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 443;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 443;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (443, 18, 1215.00, 'Card', 'Completed', '2026-11-03 16:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 443;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (443, 'Pending', 'Preparing', 12, '2026-11-03 15:15:00'), (443, 'Preparing', 'Served', 12, '2026-11-03 15:42:00'), (443, 'Served', 'Closed', 18, '2026-11-03 16:46:00');
COMMIT;

-- order 446 | DineFlow Şişli table 3 | 2026-11-03 18:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (446, 22, 20, 25, '2026-11-03 18:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (446, 11, 1, NULL), (446, 14, 1, NULL), (446, 12, 1, NULL), (446, 9, 2, NULL), (446, 28, 1, NULL), (446, 31, 2, NULL), (446, 30, 2, NULL), (446, 26, 1, NULL), (446, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 446;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 446;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 446;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 446;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 446;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (446, 25, 630.00, 'Card', 'Completed', '2026-11-03 19:50:00'), (446, 25, 630.00, 'Card', 'Completed', '2026-11-03 19:51:00'), (446, 25, 630.00, 'Card', 'Completed', '2026-11-03 19:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 446;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (446, 'Pending', 'Preparing', 20, '2026-11-03 18:42:00'), (446, 'Preparing', 'Served', 20, '2026-11-03 18:55:00'), (446, 'Served', 'Closed', 25, '2026-11-03 19:53:00');
COMMIT;

-- order 444 | DineFlow Beşiktaş table 1 | 2026-11-03 19:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (444, 11, 13, 36, '2026-11-03 19:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (444, 20, 1, NULL), (444, 19, 1, NULL), (444, 2, 2, NULL), (444, 30, 2, NULL), (444, 26, 1, NULL), (444, 22, 1, NULL), (444, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 444;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 444;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 444;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 444;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 444;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (444, 18, 1800.00, 'Card', 'Completed', '2026-11-03 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 444;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (444, 'Pending', 'Preparing', 13, '2026-11-03 19:03:00'), (444, 'Preparing', 'Served', 13, '2026-11-03 19:24:00'), (444, 'Served', 'Closed', 18, '2026-11-03 20:29:00');
COMMIT;

-- order 441 | DineFlow Kadıköy table 3 | 2026-11-03 19:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (441, 3, 2, NULL, '2026-11-03 19:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (441, 14, 1, 'Well done'), (441, 20, 1, NULL), (441, 13, 1, NULL), (441, 5, 1, NULL), (441, 9, 1, NULL), (441, 6, 1, NULL), (441, 30, 1, NULL), (441, 28, 2, NULL), (441, 27, 1, NULL), (441, 31, 3, NULL), (441, 29, 1, NULL), (441, 22, 1, NULL), (441, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 441;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 441;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 441;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 441;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 441;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (441, 9, 2625.00, 'Card', 'Completed', '2026-11-03 20:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 441;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (441, 'Pending', 'Preparing', 2, '2026-11-03 19:09:00'), (441, 'Preparing', 'Served', 2, '2026-11-03 19:30:00'), (441, 'Served', 'Closed', 9, '2026-11-03 20:07:00');
COMMIT;

-- order 448 | DineFlow Kadıköy table 1 | 2026-11-04 13:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (448, 1, 2, NULL, '2026-11-04 13:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (448, 13, 1, NULL), (448, 1, 1, NULL), (448, 6, 1, NULL), (448, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 448;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 448;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 448;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 448;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 448;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (448, 10, 910.00, 'Card', 'Completed', '2026-11-04 14:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 448;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (448, 'Pending', 'Preparing', 2, '2026-11-04 13:50:00'), (448, 'Preparing', 'Served', 2, '2026-11-04 14:11:00'), (448, 'Served', 'Closed', 10, '2026-11-04 14:47:00');
COMMIT;

-- order 447 | DineFlow Kadıköy table 6 | 2026-11-04 13:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (447, 6, 2, NULL, '2026-11-04 13:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (447, 16, 2, NULL), (447, 15, 1, NULL), (447, 14, 1, NULL), (447, 18, 1, NULL), (447, 19, 1, NULL), (447, 5, 1, NULL), (447, 7, 2, NULL), (447, 9, 1, NULL), (447, 28, 3, NULL), (447, 31, 3, NULL), (447, 32, 1, NULL), (447, 26, 3, NULL), (447, 30, 1, NULL), (447, 23, 1, NULL), (447, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 447;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 447;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 447;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 447;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 447;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (447, 9, 4065.00, 'Card', 'Completed', '2026-11-04 15:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 447;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (447, 'Pending', 'Preparing', 2, '2026-11-04 13:56:00'), (447, 'Preparing', 'Served', 2, '2026-11-04 14:26:00'), (447, 'Served', 'Closed', 9, '2026-11-04 15:19:00');
COMMIT;

-- order 449 | DineFlow Beşiktaş table 1 | 2026-11-04 20:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (449, 11, 14, NULL, '2026-11-04 20:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (449, 20, 1, NULL), (449, 14, 1, NULL), (449, 2, 2, NULL), (449, 7, 1, NULL), (449, 5, 1, NULL), (449, 29, 1, NULL), (449, 26, 2, NULL), (449, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 449;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 449;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 449;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 449;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 449;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (449, 18, 1950.00, 'Card', 'Failed', '2026-11-04 21:07:00'), (449, 18, 1950.00, 'Cash', 'Completed', '2026-11-04 21:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 449;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (449, 'Pending', 'Preparing', 14, '2026-11-04 20:06:00'), (449, 'Preparing', 'Served', 14, '2026-11-04 20:22:00'), (449, 'Served', 'Closed', 18, '2026-11-04 21:09:00');
COMMIT;

-- order 452 | DineFlow Şişli table 4 | 2026-11-04 20:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (452, 23, 21, NULL, '2026-11-04 20:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (452, 14, 1, NULL), (452, 11, 1, NULL), (452, 18, 1, NULL), (452, 6, 1, NULL), (452, 32, 1, NULL), (452, 30, 1, NULL), (452, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 452;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 452;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 452;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 452;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 452;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (452, 25, 805.00, 'Card', 'Completed', '2026-11-04 21:37:00'), (452, 25, 805.00, 'Other', 'Completed', '2026-11-04 21:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 452;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (452, 'Pending', 'Preparing', 21, '2026-11-04 20:41:00'), (452, 'Preparing', 'Served', 21, '2026-11-04 20:59:00'), (452, 'Served', 'Closed', 25, '2026-11-04 21:39:00');
COMMIT;

-- order 451 | DineFlow Şişli table 3 | 2026-11-04 20:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (451, 22, 21, NULL, '2026-11-04 20:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (451, 10, 1, NULL), (451, 21, 2, NULL), (451, 4, 1, NULL), (451, 2, 1, NULL), (451, 1, 1, NULL), (451, 27, 2, NULL), (451, 32, 1, NULL), (451, 31, 1, NULL), (451, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 451;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 451;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 451;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 451;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 451;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (451, 25, 2905.00, 'Card', 'Completed', '2026-11-04 21:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 451;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (451, 'Pending', 'Preparing', 21, '2026-11-04 20:51:00'), (451, 'Preparing', 'Served', 21, '2026-11-04 21:08:00'), (451, 'Served', 'Closed', 25, '2026-11-04 21:38:00');
COMMIT;

-- order 450 | DineFlow Beşiktaş table 2 | 2026-11-04 21:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (450, 12, 14, 33, '2026-11-04 21:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (450, 20, 1, NULL), (450, 2, 1, NULL), (450, 8, 1, NULL), (450, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 450;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 450;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 450;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 450;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 450;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (450, 17, 745.00, 'Cash', 'Completed', '2026-11-04 22:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 450;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (450, 'Pending', 'Preparing', 14, '2026-11-04 21:05:00'), (450, 'Preparing', 'Served', 14, '2026-11-04 21:24:00'), (450, 'Served', 'Closed', 17, '2026-11-04 22:02:00');
COMMIT;

-- order 453 | DineFlow Kadıköy table 1 | 2026-11-05 15:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (453, 1, 2, NULL, '2026-11-05 15:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (453, 20, 1, NULL), (453, 3, 2, NULL), (453, 9, 1, NULL), (453, 8, 1, NULL), (453, 28, 1, NULL), (453, 29, 1, NULL), (453, 26, 1, NULL), (453, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 453;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 453;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 453;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 453;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 453;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (453, 9, 1510.00, 'Other', 'Completed', '2026-11-05 17:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 453;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (453, 'Pending', 'Preparing', 2, '2026-11-05 16:01:00'), (453, 'Preparing', 'Served', 2, '2026-11-05 16:18:00'), (453, 'Served', 'Closed', 9, '2026-11-05 17:17:00');
COMMIT;

-- order 454 | DineFlow Kadıköy table 3 | 2026-11-05 17:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (454, 3, 5, NULL, '2026-11-05 17:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (454, 20, 1, NULL), (454, 13, 1, NULL), (454, 1, 1, NULL), (454, 29, 1, NULL), (454, 27, 2, NULL), (454, 28, 2, NULL), (454, 31, 1, NULL), (454, 23, 1, NULL), (454, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 454;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 454;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 454;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 454;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 454;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (454, 9, 1965.00, 'Card', 'Completed', '2026-11-05 18:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 454;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (454, 'Pending', 'Preparing', 5, '2026-11-05 17:07:00'), (454, 'Preparing', 'Served', 5, '2026-11-05 17:34:00'), (454, 'Served', 'Closed', 9, '2026-11-05 18:40:00');
COMMIT;

-- order 460 | DineFlow Şişli table 3 | 2026-11-05 17:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (460, 22, 22, 21, '2026-11-05 17:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (460, 20, 2, NULL), (460, 10, 1, NULL), (460, 16, 1, NULL), (460, 8, 2, NULL), (460, 26, 2, NULL), (460, 30, 2, NULL), (460, 27, 1, NULL), (460, 28, 1, NULL), (460, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 460;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 460;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 460;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 460;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 460;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (460, 25, 2840.00, 'Card', 'Completed', '2026-11-05 18:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 460;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (460, 'Pending', 'Preparing', 22, '2026-11-05 17:40:00'), (460, 'Preparing', 'Served', 22, '2026-11-05 18:04:00'), (460, 'Served', 'Closed', 25, '2026-11-05 18:55:00');
COMMIT;

-- order 455 | DineFlow Kadıköy table 4 | 2026-11-05 18:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (455, 4, 4, NULL, '2026-11-05 18:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (455, 19, 1, NULL), (455, 13, 1, NULL), (455, 15, 1, NULL), (455, 6, 1, NULL), (455, 9, 1, NULL), (455, 32, 1, NULL), (455, 26, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 455;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 455;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 455;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 455;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 455;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (455, 10, 1700.00, 'Card', 'Completed', '2026-11-05 18:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 455;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (455, 'Pending', 'Preparing', 4, '2026-11-05 18:08:00'), (455, 'Preparing', 'Served', 4, '2026-11-05 18:33:00'), (455, 'Served', 'Closed', 10, '2026-11-05 19:00:00');
COMMIT;

-- order 456 | DineFlow Kadıköy table 5 | 2026-11-05 18:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (456, 5, 4, NULL, '2026-11-05 18:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (456, 16, 1, NULL), (456, 13, 1, NULL), (456, 19, 1, NULL), (456, 8, 1, NULL), (456, 9, 1, NULL), (456, 31, 3, NULL), (456, 26, 1, NULL), (456, 29, 1, NULL), (456, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 456;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 456;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 456;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 456;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 456;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (456, 10, 1935.00, 'Card', 'Completed', '2026-11-05 19:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 456;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (456, 'Pending', 'Preparing', 4, '2026-11-05 18:12:00'), (456, 'Preparing', 'Served', 4, '2026-11-05 18:30:00'), (456, 'Served', 'Closed', 10, '2026-11-05 19:25:00');
COMMIT;

-- order 459 | DineFlow Beşiktaş table 4 | 2026-11-05 20:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (459, 14, 14, NULL, '2026-11-05 20:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (459, 19, 1, NULL), (459, 18, 1, NULL), (459, 11, 1, NULL), (459, 14, 1, NULL), (459, 5, 2, NULL), (459, 26, 2, NULL), (459, 32, 1, NULL), (459, 31, 1, NULL), (459, 24, 1, NULL), (459, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 459;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 459;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 459;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 459;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 459;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (459, 17, 2755.00, 'Cash', 'Completed', '2026-11-05 21:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 459;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (459, 'Pending', 'Preparing', 14, '2026-11-05 20:06:00'), (459, 'Preparing', 'Served', 14, '2026-11-05 20:33:00'), (459, 'Served', 'Closed', 17, '2026-11-05 21:21:00');
COMMIT;

-- order 458 | DineFlow Beşiktaş table 3 | 2026-11-05 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (458, 13, 13, NULL, '2026-11-05 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (458, 10, 2, NULL), (458, 15, 1, NULL), (458, 12, 1, NULL), (458, 1, 2, NULL), (458, 7, 1, NULL), (458, 5, 1, NULL), (458, 9, 1, NULL), (458, 31, 2, NULL), (458, 32, 1, NULL), (458, 26, 2, NULL), (458, 28, 1, NULL), (458, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 458;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 458;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 458;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 458;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 458;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (458, 17, 2770.00, 'Cash', 'Completed', '2026-11-05 21:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 458;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (458, 'Pending', 'Preparing', 13, '2026-11-05 20:17:00'), (458, 'Preparing', 'Served', 13, '2026-11-05 20:42:00'), (458, 'Served', 'Closed', 17, '2026-11-05 21:34:00');
COMMIT;

-- order 457 | DineFlow Kadıköy table 3 | 2026-11-05 20:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (457, 3, 4, 4, '2026-11-05 20:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (457, 12, 1, NULL), (457, 16, 2, NULL), (457, 19, 1, NULL), (457, 6, 1, NULL), (457, 9, 1, NULL), (457, 26, 3, NULL), (457, 32, 2, NULL), (457, 28, 1, NULL), (457, 27, 1, NULL), (457, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 457;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 457;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 457;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 457;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 457;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (457, 9, 2870.00, 'Card', 'Completed', '2026-11-05 21:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 457;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (457, 'Pending', 'Preparing', 4, '2026-11-05 20:33:00'), (457, 'Preparing', 'Served', 4, '2026-11-05 20:49:00'), (457, 'Served', 'Closed', 9, '2026-11-05 21:28:00');
COMMIT;

-- order 464 | DineFlow Beşiktaş table 1 | 2026-11-06 13:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (464, 11, 13, NULL, '2026-11-06 13:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (464, 18, 1, NULL), (464, 11, 1, NULL), (464, 1, 1, NULL), (464, 4, 1, NULL), (464, 27, 2, NULL), (464, 26, 1, NULL), (464, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 464;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 464;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 464;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 464;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 464;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (464, 17, 1700.00, 'Card', 'Completed', '2026-11-06 14:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 464;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (464, 'Pending', 'Preparing', 13, '2026-11-06 13:21:00'), (464, 'Preparing', 'Served', 13, '2026-11-06 13:50:00'), (464, 'Served', 'Closed', 17, '2026-11-06 14:30:00');
COMMIT;

-- order 466 | DineFlow Beşiktaş table 8 | 2026-11-06 13:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (466, 18, 12, NULL, '2026-11-06 13:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (466, 19, 1, NULL), (466, 10, 1, NULL), (466, 9, 1, NULL), (466, 5, 1, NULL), (466, 26, 2, NULL), (466, 31, 1, NULL), (466, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 466;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 466;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 466;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 466;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 466;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (466, 18, 1545.00, 'Card', 'Completed', '2026-11-06 14:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 466;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (466, 'Pending', 'Preparing', 12, '2026-11-06 13:46:00'), (466, 'Preparing', 'Served', 12, '2026-11-06 14:07:00'), (466, 'Served', 'Closed', 18, '2026-11-06 14:46:00');
COMMIT;

-- order 465 | DineFlow Beşiktaş table 2 | 2026-11-06 13:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (465, 12, 13, 22, '2026-11-06 13:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (465, 15, 1, NULL), (465, 13, 1, NULL), (465, 1, 1, NULL), (465, 5, 1, NULL), (465, 9, 1, NULL), (465, 26, 1, NULL), (465, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 465;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 465;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 465;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 465;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 465;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (465, 17, 1365.00, 'Cash', 'Completed', '2026-11-06 14:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 465;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (465, 'Pending', 'Preparing', 13, '2026-11-06 13:50:00'), (465, 'Preparing', 'Served', 13, '2026-11-06 14:15:00'), (465, 'Served', 'Closed', 17, '2026-11-06 14:51:00');
COMMIT;

-- order 469 | DineFlow Şişli table 3 | 2026-11-06 13:58 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (469, 22, 22, NULL, '2026-11-06 13:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (469, 19, 2, NULL), (469, 11, 1, NULL), (469, 14, 1, NULL), (469, 8, 1, NULL), (469, 6, 1, NULL), (469, 7, 1, NULL), (469, 27, 1, NULL), (469, 26, 2, NULL), (469, 31, 1, NULL), (469, 28, 1, NULL), (469, 30, 2, NULL), (469, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 469;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (469, 'Pending', 'Cancelled', 22, '2026-11-06 14:02:00');
COMMIT;

-- order 461 | DineFlow Kadıköy table 3 | 2026-11-06 16:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (461, 3, 3, NULL, '2026-11-06 16:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (461, 15, 1, NULL), (461, 19, 1, NULL), (461, 20, 2, NULL), (461, 4, 1, NULL), (461, 26, 1, NULL), (461, 27, 2, NULL), (461, 28, 1, NULL), (461, 31, 1, NULL), (461, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 461;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 461;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 461;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 461;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 461;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (461, 10, 2075.00, 'Card', 'Completed', '2026-11-06 18:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 461;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (461, 'Pending', 'Preparing', 3, '2026-11-06 16:37:00'), (461, 'Preparing', 'Served', 3, '2026-11-06 16:54:00'), (461, 'Served', 'Closed', 10, '2026-11-06 18:03:00');
COMMIT;

-- order 462 | DineFlow Kadıköy table 3 | 2026-11-06 19:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (462, 3, 3, 18, '2026-11-06 19:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (462, 13, 1, NULL), (462, 21, 1, NULL), (462, 16, 1, NULL), (462, 11, 1, NULL), (462, 1, 2, NULL), (462, 4, 1, NULL), (462, 9, 1, NULL), (462, 26, 3, NULL), (462, 29, 2, NULL), (462, 31, 2, NULL), (462, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 462;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 462;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 462;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 462;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 462;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (462, 9, 3200.00, 'Card', 'Completed', '2026-11-06 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 462;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (462, 'Pending', 'Preparing', 3, '2026-11-06 19:07:00'), (462, 'Preparing', 'Served', 3, '2026-11-06 19:27:00'), (462, 'Served', 'Closed', 9, '2026-11-06 20:29:00');
COMMIT;

-- order 467 | DineFlow Beşiktaş table 6 | 2026-11-06 20:28
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (467, 16, 14, 8, '2026-11-06 20:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (467, 16, 1, NULL), (467, 19, 1, NULL), (467, 10, 2, NULL), (467, 21, 1, NULL), (467, 17, 1, 'Extra spicy'), (467, 2, 2, NULL), (467, 26, 2, NULL), (467, 28, 1, NULL), (467, 27, 2, NULL), (467, 32, 1, NULL), (467, 30, 1, NULL), (467, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 467;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 467;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 467;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 467;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 467;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (467, 17, 3865.00, 'Card', 'Completed', '2026-11-06 21:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 467;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (467, 'Pending', 'Preparing', 14, '2026-11-06 20:34:00'), (467, 'Preparing', 'Served', 14, '2026-11-06 21:02:00'), (467, 'Served', 'Closed', 17, '2026-11-06 21:31:00');
COMMIT;

-- order 463 | DineFlow Kadıköy table 1 | 2026-11-06 21:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (463, 1, 5, NULL, '2026-11-06 21:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (463, 18, 1, NULL), (463, 14, 1, NULL), (463, 2, 1, NULL), (463, 5, 1, NULL), (463, 7, 1, NULL), (463, 31, 1, NULL), (463, 27, 1, NULL), (463, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 463;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 463;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 463;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 463;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 463;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (463, 10, 862.00, 'Card', 'Completed', '2026-11-06 22:41:00'), (463, 10, 863.00, 'Other', 'Completed', '2026-11-06 22:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 463;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (463, 'Pending', 'Preparing', 5, '2026-11-06 21:26:00'), (463, 'Preparing', 'Served', 5, '2026-11-06 21:51:00'), (463, 'Served', 'Closed', 10, '2026-11-06 22:43:00');
COMMIT;

-- order 470 | DineFlow Şişli table 3 | 2026-11-06 21:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (470, 22, 20, NULL, '2026-11-06 21:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (470, 16, 2, NULL), (470, 19, 1, NULL), (470, 11, 1, NULL), (470, 28, 2, NULL), (470, 27, 1, NULL), (470, 32, 1, NULL), (470, 31, 1, NULL), (470, 30, 1, NULL), (470, 26, 1, NULL), (470, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 470;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 470;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 470;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 470;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 470;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (470, 25, 2285.00, 'Card', 'Completed', '2026-11-06 22:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 470;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (470, 'Pending', 'Preparing', 20, '2026-11-06 21:47:00'), (470, 'Preparing', 'Served', 20, '2026-11-06 22:09:00'), (470, 'Served', 'Closed', 25, '2026-11-06 22:39:00');
COMMIT;

-- order 468 | DineFlow Beşiktaş table 1 | 2026-11-06 22:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (468, 11, 12, 21, '2026-11-06 22:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (468, 13, 1, NULL), (468, 7, 1, NULL), (468, 5, 1, NULL), (468, 30, 1, NULL), (468, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 468;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 468;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 468;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 468;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 468;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (468, 17, 492.00, 'Cash', 'Completed', '2026-11-06 23:26:00'), (468, 17, 493.00, 'Cash', 'Completed', '2026-11-06 23:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 468;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (468, 'Pending', 'Preparing', 12, '2026-11-06 22:15:00'), (468, 'Preparing', 'Served', 12, '2026-11-06 22:40:00'), (468, 'Served', 'Closed', 17, '2026-11-06 23:28:00');
COMMIT;

-- order 474 | DineFlow Beşiktaş table 1 | 2026-11-07 13:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (474, 11, 14, NULL, '2026-11-07 13:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (474, 19, 1, NULL), (474, 1, 1, NULL), (474, 5, 1, NULL), (474, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 474;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 474;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 474;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 474;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 474;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (474, 17, 370.00, 'Card', 'Completed', '2026-11-07 14:20:00'), (474, 17, 370.00, 'Cash', 'Completed', '2026-11-07 14:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 474;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (474, 'Pending', 'Preparing', 14, '2026-11-07 13:23:00'), (474, 'Preparing', 'Served', 14, '2026-11-07 13:49:00'), (474, 'Served', 'Closed', 17, '2026-11-07 14:22:00');
COMMIT;

-- order 475 | DineFlow Beşiktaş table 6 | 2026-11-07 14:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (475, 16, 12, NULL, '2026-11-07 14:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (475, 15, 1, NULL), (475, 11, 1, NULL), (475, 13, 1, NULL), (475, 14, 1, NULL), (475, 21, 1, 'No onions'), (475, 10, 1, NULL), (475, 1, 1, NULL), (475, 5, 1, NULL), (475, 6, 1, NULL), (475, 9, 1, NULL), (475, 27, 1, NULL), (475, 29, 2, NULL), (475, 28, 2, NULL), (475, 26, 3, NULL), (475, 22, 4, NULL), (475, 23, 1, NULL), (475, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 475;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 475;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 475;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 475;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 475;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (475, 18, 5220.00, 'Card', 'Failed', '2026-11-07 15:36:00'), (475, 18, 5220.00, 'Cash', 'Completed', '2026-11-07 15:37:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 475;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (475, 'Pending', 'Preparing', 12, '2026-11-07 15:01:00'), (475, 'Preparing', 'Served', 12, '2026-11-07 15:13:00'), (475, 'Served', 'Closed', 18, '2026-11-07 15:38:00');
COMMIT;

-- order 471 | DineFlow Kadıköy table 3 | 2026-11-07 19:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (471, 3, 2, NULL, '2026-11-07 19:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (471, 17, 1, NULL), (471, 16, 1, 'No onions'), (471, 12, 1, NULL), (471, 4, 1, NULL), (471, 2, 1, NULL), (471, 7, 2, NULL), (471, 31, 2, NULL), (471, 32, 1, NULL), (471, 28, 1, NULL), (471, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 471;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 471;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 471;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 471;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 471;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (471, 10, 2210.00, 'Card', 'Completed', '2026-11-07 19:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 471;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (471, 'Pending', 'Preparing', 2, '2026-11-07 19:04:00'), (471, 'Preparing', 'Served', 2, '2026-11-07 19:22:00'), (471, 'Served', 'Closed', 10, '2026-11-07 19:58:00');
COMMIT;

-- order 472 | DineFlow Kadıköy table 4 | 2026-11-07 19:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (472, 4, 3, NULL, '2026-11-07 19:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (472, 13, 1, NULL), (472, 20, 1, NULL), (472, 11, 1, NULL), (472, 19, 1, NULL), (472, 4, 1, NULL), (472, 1, 1, NULL), (472, 26, 2, NULL), (472, 29, 1, NULL), (472, 28, 2, NULL), (472, 32, 2, NULL), (472, 30, 1, NULL), (472, 24, 2, NULL), (472, 22, 1, NULL), (472, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 472;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 472;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 472;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 472;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 472;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (472, 10, 1635.00, 'Card', 'Completed', '2026-11-07 20:30:00'), (472, 10, 1635.00, 'Card', 'Completed', '2026-11-07 20:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 472;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (472, 'Pending', 'Preparing', 3, '2026-11-07 19:27:00'), (472, 'Preparing', 'Served', 3, '2026-11-07 19:52:00'), (472, 'Served', 'Closed', 10, '2026-11-07 20:32:00');
COMMIT;

-- order 476 | DineFlow Beşiktaş table 3 | 2026-11-07 19:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (476, 13, 13, 41, '2026-11-07 19:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (476, 10, 1, NULL), (476, 19, 2, NULL), (476, 16, 1, NULL), (476, 7, 1, NULL), (476, 32, 1, NULL), (476, 31, 1, NULL), (476, 26, 2, NULL), (476, 24, 2, NULL), (476, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 476;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 476;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 476;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 476;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 476;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (476, 17, 1322.00, 'Cash', 'Completed', '2026-11-07 20:25:00'), (476, 17, 1323.00, 'Card', 'Completed', '2026-11-07 20:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 476;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (476, 'Pending', 'Preparing', 13, '2026-11-07 19:37:00'), (476, 'Preparing', 'Served', 13, '2026-11-07 19:55:00'), (476, 'Served', 'Closed', 17, '2026-11-07 20:27:00');
COMMIT;

-- order 479 | DineFlow Şişli table 4 | 2026-11-07 19:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (479, 23, 21, 3, '2026-11-07 19:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (479, 20, 1, NULL), (479, 12, 1, NULL), (479, 13, 1, NULL), (479, 8, 1, NULL), (479, 29, 2, NULL), (479, 32, 1, NULL), (479, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 479;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 479;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 479;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 479;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 479;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (479, 25, 1700.00, 'Card', 'Completed', '2026-11-07 20:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 479;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (479, 'Pending', 'Preparing', 21, '2026-11-07 19:39:00'), (479, 'Preparing', 'Served', 21, '2026-11-07 20:00:00'), (479, 'Served', 'Closed', 25, '2026-11-07 20:26:00');
COMMIT;

-- order 478 | DineFlow Şişli table 3 | 2026-11-07 19:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (478, 22, 21, 27, '2026-11-07 19:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (478, 13, 1, NULL), (478, 16, 3, NULL), (478, 30, 1, NULL), (478, 32, 2, NULL), (478, 28, 1, NULL), (478, 31, 1, NULL), (478, 24, 2, NULL), (478, 23, 1, NULL), (478, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 478;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 478;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 478;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 478;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 478;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (478, 25, 1542.00, 'Cash', 'Completed', '2026-11-07 20:46:00'), (478, 25, 1543.00, 'Card', 'Completed', '2026-11-07 20:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 478;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (478, 'Pending', 'Preparing', 21, '2026-11-07 19:58:00'), (478, 'Preparing', 'Served', 21, '2026-11-07 20:19:00'), (478, 'Served', 'Closed', 25, '2026-11-07 20:48:00');
COMMIT;

-- order 473 | DineFlow Kadıköy table 1 | 2026-11-07 20:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (473, 1, 4, NULL, '2026-11-07 20:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (473, 21, 1, NULL), (473, 17, 1, NULL), (473, 1, 1, NULL), (473, 5, 1, NULL), (473, 9, 1, NULL), (473, 29, 1, NULL), (473, 32, 1, NULL), (473, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 473;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 473;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 473;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 473;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 473;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (473, 10, 905.00, 'Cash', 'Completed', '2026-11-07 21:50:00'), (473, 10, 905.00, 'Card', 'Completed', '2026-11-07 21:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 473;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (473, 'Pending', 'Preparing', 4, '2026-11-07 20:44:00'), (473, 'Preparing', 'Served', 4, '2026-11-07 21:06:00'), (473, 'Served', 'Closed', 10, '2026-11-07 21:52:00');
COMMIT;

-- order 477 | DineFlow Beşiktaş table 3 | 2026-11-07 21:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (477, 13, 14, NULL, '2026-11-07 21:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (477, 16, 1, NULL), (477, 10, 1, NULL), (477, 19, 1, NULL), (477, 13, 1, NULL), (477, 4, 1, NULL), (477, 2, 1, NULL), (477, 3, 1, NULL), (477, 28, 2, NULL), (477, 26, 2, NULL), (477, 30, 1, NULL), (477, 32, 1, NULL), (477, 31, 2, NULL), (477, 23, 3, NULL), (477, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 477;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 477;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 477;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 477;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 477;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (477, 17, 1820.00, 'Cash', 'Completed', '2026-11-07 22:10:00'), (477, 17, 1820.00, 'Card', 'Completed', '2026-11-07 22:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 477;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (477, 'Pending', 'Preparing', 14, '2026-11-07 21:04:00'), (477, 'Preparing', 'Served', 14, '2026-11-07 21:18:00'), (477, 'Served', 'Closed', 17, '2026-11-07 22:12:00');
COMMIT;

-- order 480 | DineFlow Şişli table 1 | 2026-11-07 21:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (480, 20, 22, NULL, '2026-11-07 21:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (480, 19, 1, NULL), (480, 1, 1, NULL), (480, 28, 1, NULL), (480, 26, 1, NULL), (480, 30, 2, NULL), (480, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 480;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 480;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 480;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 480;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 480;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (480, 25, 1050.00, 'Card', 'Completed', '2026-11-07 22:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 480;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (480, 'Pending', 'Preparing', 22, '2026-11-07 21:46:00'), (480, 'Preparing', 'Served', 22, '2026-11-07 22:07:00'), (480, 'Served', 'Closed', 25, '2026-11-07 22:42:00');
COMMIT;

-- order 488 | DineFlow Beşiktaş table 6 | 2026-11-08 11:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (488, 16, 14, NULL, '2026-11-08 11:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (488, 18, 1, NULL), (488, 20, 1, NULL), (488, 13, 1, NULL), (488, 17, 1, NULL), (488, 19, 1, NULL), (488, 2, 3, NULL), (488, 3, 1, NULL), (488, 4, 1, NULL), (488, 7, 1, NULL), (488, 5, 1, NULL), (488, 6, 1, NULL), (488, 31, 2, NULL), (488, 26, 4, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 488;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 488;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 488;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 488;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 488;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (488, 18, 3780.00, 'Cash', 'Completed', '2026-11-08 12:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 488;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (488, 'Pending', 'Preparing', 14, '2026-11-08 11:11:00'), (488, 'Preparing', 'Served', 14, '2026-11-08 11:28:00'), (488, 'Served', 'Closed', 18, '2026-11-08 12:21:00');
COMMIT;

-- order 482 | DineFlow Kadıköy table 3 | 2026-11-08 12:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (482, 3, 4, NULL, '2026-11-08 12:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (482, 17, 1, 'Well done'), (482, 10, 1, 'Sauce on the side'), (482, 20, 1, NULL), (482, 19, 1, 'No tomatoes'), (482, 1, 1, NULL), (482, 4, 1, NULL), (482, 2, 1, NULL), (482, 31, 1, NULL), (482, 28, 2, NULL), (482, 26, 1, NULL), (482, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 482;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 482;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 482;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 482;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 482;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (482, 10, 2455.00, 'Cash', 'Completed', '2026-11-08 13:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 482;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (482, 'Pending', 'Preparing', 4, '2026-11-08 12:21:00'), (482, 'Preparing', 'Served', 4, '2026-11-08 12:35:00'), (482, 'Served', 'Closed', 10, '2026-11-08 13:02:00');
COMMIT;

-- order 481 | DineFlow Kadıköy table 1 | 2026-11-08 12:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (481, 1, 4, NULL, '2026-11-08 12:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (481, 10, 1, NULL), (481, 1, 1, NULL), (481, 30, 1, NULL), (481, 31, 1, NULL), (481, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 481;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 481;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 481;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 481;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 481;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (481, 9, 1035.00, 'Card', 'Completed', '2026-11-08 13:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 481;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (481, 'Pending', 'Preparing', 4, '2026-11-08 12:28:00'), (481, 'Preparing', 'Served', 4, '2026-11-08 12:47:00'), (481, 'Served', 'Closed', 9, '2026-11-08 13:48:00');
COMMIT;

-- order 483 | DineFlow Kadıköy table 2 | 2026-11-08 13:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (483, 2, 5, NULL, '2026-11-08 13:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (483, 14, 1, NULL), (483, 2, 1, NULL), (483, 7, 1, NULL), (483, 26, 1, NULL), (483, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 483;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 483;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 483;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 483;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 483;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (483, 10, 710.00, 'Card', 'Completed', '2026-11-08 14:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 483;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (483, 'Pending', 'Preparing', 5, '2026-11-08 13:45:00'), (483, 'Preparing', 'Served', 5, '2026-11-08 14:05:00'), (483, 'Served', 'Closed', 10, '2026-11-08 14:33:00');
COMMIT;

-- order 484 | DineFlow Kadıköy table 3 | 2026-11-08 14:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (484, 3, 2, NULL, '2026-11-08 14:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (484, 14, 1, NULL), (484, 11, 1, NULL), (484, 21, 1, NULL), (484, 5, 1, NULL), (484, 29, 1, NULL), (484, 30, 2, NULL), (484, 28, 1, NULL), (484, 31, 1, NULL), (484, 22, 1, NULL), (484, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 484;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 484;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 484;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 484;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 484;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (484, 10, 2395.00, 'Card', 'Completed', '2026-11-08 15:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 484;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (484, 'Pending', 'Preparing', 2, '2026-11-08 14:53:00'), (484, 'Preparing', 'Served', 2, '2026-11-08 15:10:00'), (484, 'Served', 'Closed', 10, '2026-11-08 15:57:00');
COMMIT;

-- order 485 | DineFlow Kadıköy table 4 | 2026-11-08 14:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (485, 4, 4, 36, '2026-11-08 14:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (485, 15, 1, 'Well done'), (485, 21, 1, 'Extra spicy'), (485, 19, 1, NULL), (485, 20, 1, NULL), (485, 4, 1, NULL), (485, 1, 1, NULL), (485, 29, 1, NULL), (485, 31, 2, NULL), (485, 28, 1, NULL), (485, 30, 2, NULL), (485, 26, 1, NULL), (485, 27, 1, NULL), (485, 22, 1, NULL), (485, 23, 2, NULL), (485, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 485;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 485;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 485;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 485;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 485;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (485, 9, 3510.00, 'Card', 'Completed', '2026-11-08 16:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 485;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (485, 'Pending', 'Preparing', 4, '2026-11-08 15:04:00'), (485, 'Preparing', 'Served', 4, '2026-11-08 15:26:00'), (485, 'Served', 'Closed', 9, '2026-11-08 16:27:00');
COMMIT;

-- order 489 | DineFlow Beşiktaş table 3 | 2026-11-08 17:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (489, 13, 13, NULL, '2026-11-08 17:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (489, 20, 1, NULL), (489, 13, 1, NULL), (489, 12, 2, NULL), (489, 8, 1, NULL), (489, 7, 2, NULL), (489, 26, 1, NULL), (489, 31, 2, NULL), (489, 29, 1, NULL), (489, 23, 2, NULL), (489, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 489;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 489;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 489;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 489;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 489;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (489, 17, 2950.00, 'Other', 'Completed', '2026-11-08 18:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 489;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (489, 'Pending', 'Preparing', 13, '2026-11-08 17:15:00'), (489, 'Preparing', 'Served', 13, '2026-11-08 17:37:00'), (489, 'Served', 'Closed', 17, '2026-11-08 18:06:00');
COMMIT;

-- order 490 | DineFlow Beşiktaş table 1 | 2026-11-08 18:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (490, 11, 14, 38, '2026-11-08 18:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (490, 17, 1, NULL), (490, 16, 1, NULL), (490, 1, 1, NULL), (490, 5, 1, NULL), (490, 6, 1, NULL), (490, 31, 1, NULL), (490, 26, 1, NULL), (490, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 490;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 490;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 490;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 490;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 490;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (490, 17, 508.00, 'Cash', 'Completed', '2026-11-08 19:44:00'), (490, 17, 508.00, 'Other', 'Completed', '2026-11-08 19:45:00'), (490, 17, 509.00, 'Cash', 'Completed', '2026-11-08 19:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 490;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (490, 'Pending', 'Preparing', 14, '2026-11-08 18:52:00'), (490, 'Preparing', 'Served', 14, '2026-11-08 19:12:00'), (490, 'Served', 'Closed', 17, '2026-11-08 19:47:00');
COMMIT;

-- order 486 | DineFlow Kadıköy table 1 | 2026-11-08 19:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (486, 1, 2, NULL, '2026-11-08 19:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (486, 12, 1, 'Sauce on the side'), (486, 21, 1, NULL), (486, 9, 1, NULL), (486, 29, 1, NULL), (486, 32, 1, NULL), (486, 23, 1, NULL), (486, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 486;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 486;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 486;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 486;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 486;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (486, 10, 920.00, 'Card', 'Completed', '2026-11-08 20:27:00'), (486, 10, 920.00, 'Card', 'Completed', '2026-11-08 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 486;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (486, 'Pending', 'Preparing', 2, '2026-11-08 19:23:00'), (486, 'Preparing', 'Served', 2, '2026-11-08 19:41:00'), (486, 'Served', 'Closed', 10, '2026-11-08 20:29:00');
COMMIT;

-- order 491 | DineFlow Beşiktaş table 2 | 2026-11-08 19:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (491, 12, 14, NULL, '2026-11-08 19:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (491, 21, 1, 'Well done'), (491, 11, 1, NULL), (491, 6, 1, NULL), (491, 31, 1, NULL), (491, 32, 1, NULL), (491, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 491;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 491;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 491;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 491;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 491;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (491, 17, 1815.00, 'Card', 'Completed', '2026-11-08 20:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 491;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (491, 'Pending', 'Preparing', 14, '2026-11-08 19:31:00'), (491, 'Preparing', 'Served', 14, '2026-11-08 19:49:00'), (491, 'Served', 'Closed', 17, '2026-11-08 20:49:00');
COMMIT;

-- order 492 | DineFlow Beşiktaş table 8 | 2026-11-08 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (492, 18, 14, NULL, '2026-11-08 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (492, 13, 1, NULL), (492, 14, 1, NULL), (492, 3, 1, NULL), (492, 4, 1, NULL), (492, 9, 1, NULL), (492, 26, 1, NULL), (492, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 492;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 492;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 492;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 492;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 492;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (492, 17, 1450.00, 'Cash', 'Completed', '2026-11-08 20:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 492;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (492, 'Pending', 'Preparing', 14, '2026-11-08 19:50:00'), (492, 'Preparing', 'Served', 14, '2026-11-08 20:03:00'), (492, 'Served', 'Closed', 17, '2026-11-08 20:55:00');
COMMIT;

-- order 494 | DineFlow Şişli table 1 | 2026-11-08 20:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (494, 20, 22, NULL, '2026-11-08 20:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (494, 16, 1, 'Extra spicy'), (494, 27, 1, NULL), (494, 26, 1, NULL), (494, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 494;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 494;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 494;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 494;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 494;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (494, 25, 840.00, 'Card', 'Completed', '2026-11-08 21:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 494;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (494, 'Pending', 'Preparing', 22, '2026-11-08 20:19:00'), (494, 'Preparing', 'Served', 22, '2026-11-08 20:43:00'), (494, 'Served', 'Closed', 25, '2026-11-08 21:28:00');
COMMIT;

-- order 487 | DineFlow Kadıköy table 1 | 2026-11-08 20:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (487, 1, 4, NULL, '2026-11-08 20:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (487, 13, 1, NULL), (487, 16, 1, NULL), (487, 31, 1, NULL), (487, 30, 1, NULL), (487, 26, 1, NULL), (487, 32, 1, NULL), (487, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 487;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 487;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 487;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 487;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 487;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (487, 9, 1475.00, 'Cash', 'Completed', '2026-11-08 22:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 487;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (487, 'Pending', 'Preparing', 4, '2026-11-08 20:44:00'), (487, 'Preparing', 'Served', 4, '2026-11-08 21:12:00'), (487, 'Served', 'Closed', 9, '2026-11-08 22:06:00');
COMMIT;

-- order 493 | DineFlow Beşiktaş table 6 | 2026-11-08 21:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (493, 16, 12, NULL, '2026-11-08 21:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (493, 20, 1, NULL), (493, 11, 1, NULL), (493, 12, 1, NULL), (493, 19, 1, NULL), (493, 10, 1, NULL), (493, 1, 2, NULL), (493, 4, 1, NULL), (493, 3, 1, NULL), (493, 6, 2, NULL), (493, 32, 2, NULL), (493, 27, 1, NULL), (493, 28, 1, NULL), (493, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 493;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 493;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 493;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 493;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 493;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (493, 17, 3330.00, 'Cash', 'Completed', '2026-11-08 22:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 493;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (493, 'Pending', 'Preparing', 12, '2026-11-08 21:48:00'), (493, 'Preparing', 'Served', 12, '2026-11-08 22:18:00'), (493, 'Served', 'Closed', 17, '2026-11-08 22:52:00');
COMMIT;

-- order 495 | DineFlow Beşiktaş table 3 | 2026-11-09 12:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (495, 13, 14, NULL, '2026-11-09 12:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (495, 16, 1, NULL), (495, 12, 1, NULL), (495, 10, 1, NULL), (495, 7, 1, NULL), (495, 9, 1, NULL), (495, 31, 1, NULL), (495, 32, 1, NULL), (495, 27, 2, NULL), (495, 26, 1, NULL), (495, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 495;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 495;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 495;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 495;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 495;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (495, 18, 1007.00, 'Cash', 'Completed', '2026-11-09 12:59:00'), (495, 18, 1008.00, 'Card', 'Completed', '2026-11-09 13:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 495;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (495, 'Pending', 'Preparing', 14, '2026-11-09 12:07:00'), (495, 'Preparing', 'Served', 14, '2026-11-09 12:32:00'), (495, 'Served', 'Closed', 18, '2026-11-09 13:01:00');
COMMIT;

-- order 500 | DineFlow Şişli table 3 | 2026-11-09 15:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (500, 22, 22, 8, '2026-11-09 15:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (500, 16, 1, NULL), (500, 13, 2, NULL), (500, 15, 1, NULL), (500, 27, 3, NULL), (500, 28, 3, NULL), (500, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 500;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 500;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 500;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 500;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 500;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (500, 25, 1175.00, 'Card', 'Completed', '2026-11-09 16:57:00'), (500, 25, 1175.00, 'Card', 'Completed', '2026-11-09 16:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 500;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (500, 'Pending', 'Preparing', 22, '2026-11-09 15:28:00'), (500, 'Preparing', 'Served', 22, '2026-11-09 15:51:00'), (500, 'Served', 'Closed', 25, '2026-11-09 16:59:00');
COMMIT;

-- order 496 | DineFlow Beşiktaş table 1 | 2026-11-09 18:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (496, 11, 13, NULL, '2026-11-09 18:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (496, 15, 1, NULL), (496, 2, 1, NULL), (496, 7, 1, NULL), (496, 31, 1, NULL), (496, 29, 1, NULL), (496, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 496;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 496;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 496;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 496;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 496;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (496, 17, 331.00, 'Card', 'Completed', '2026-11-09 19:55:00'), (496, 17, 331.00, 'Cash', 'Completed', '2026-11-09 19:56:00'), (496, 17, 333.00, 'Cash', 'Completed', '2026-11-09 19:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 496;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (496, 'Pending', 'Preparing', 13, '2026-11-09 18:41:00'), (496, 'Preparing', 'Served', 13, '2026-11-09 19:05:00'), (496, 'Served', 'Closed', 17, '2026-11-09 19:58:00');
COMMIT;

-- order 497 | DineFlow Beşiktaş table 2 | 2026-11-09 19:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (497, 12, 13, NULL, '2026-11-09 19:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (497, 17, 1, NULL), (497, 7, 1, NULL), (497, 30, 1, NULL), (497, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 497;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 497;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 497;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 497;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 497;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (497, 17, 980.00, 'Other', 'Completed', '2026-11-09 21:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 497;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (497, 'Pending', 'Preparing', 13, '2026-11-09 19:55:00'), (497, 'Preparing', 'Served', 13, '2026-11-09 20:25:00'), (497, 'Served', 'Closed', 17, '2026-11-09 21:03:00');
COMMIT;

-- order 498 | DineFlow Beşiktaş table 3 | 2026-11-09 20:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (498, 13, 14, 31, '2026-11-09 20:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (498, 17, 1, NULL), (498, 15, 1, NULL), (498, 13, 1, NULL), (498, 26, 4, NULL), (498, 27, 1, NULL), (498, 29, 1, NULL), (498, 22, 2, NULL), (498, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 498;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 498;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 498;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 498;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 498;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (498, 18, 1150.00, 'Other', 'Completed', '2026-11-09 20:51:00'), (498, 18, 1150.00, 'Cash', 'Completed', '2026-11-09 20:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 498;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (498, 'Pending', 'Preparing', 14, '2026-11-09 20:08:00'), (498, 'Preparing', 'Served', 14, '2026-11-09 20:24:00'), (498, 'Served', 'Closed', 18, '2026-11-09 20:53:00');
COMMIT;

-- order 499 | DineFlow Beşiktaş table 1 | 2026-11-09 21:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (499, 11, 14, NULL, '2026-11-09 21:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (499, 10, 1, NULL), (499, 7, 1, NULL), (499, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 499;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 499;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 499;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 499;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 499;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (499, 17, 740.00, 'Cash', 'Completed', '2026-11-09 23:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 499;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (499, 'Pending', 'Preparing', 14, '2026-11-09 21:35:00'), (499, 'Preparing', 'Served', 14, '2026-11-09 21:54:00'), (499, 'Served', 'Closed', 17, '2026-11-09 23:02:00');
COMMIT;

-- order 502 | DineFlow Beşiktaş table 3 | 2026-11-10 12:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (502, 13, 12, NULL, '2026-11-10 12:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (502, 17, 1, 'Extra spicy'), (502, 14, 1, NULL), (502, 18, 1, NULL), (502, 32, 1, NULL), (502, 26, 2, NULL), (502, 31, 3, NULL), (502, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 502;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 502;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 502;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 502;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 502;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (502, 18, 1825.00, 'Card', 'Completed', '2026-11-10 13:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 502;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (502, 'Pending', 'Preparing', 12, '2026-11-10 12:13:00'), (502, 'Preparing', 'Served', 12, '2026-11-10 12:28:00'), (502, 'Served', 'Closed', 18, '2026-11-10 13:22:00');
COMMIT;

-- order 505 | DineFlow Şişli table 1 | 2026-11-10 12:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (505, 20, 21, 9, '2026-11-10 12:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (505, 16, 1, NULL), (505, 10, 1, NULL), (505, 4, 1, NULL), (505, 5, 1, NULL), (505, 7, 1, NULL), (505, 26, 2, NULL), (505, 29, 1, NULL), (505, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 505;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 505;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 505;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 505;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 505;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (505, 25, 1650.00, 'Card', 'Completed', '2026-11-10 14:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 505;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (505, 'Pending', 'Preparing', 21, '2026-11-10 13:00:00'), (505, 'Preparing', 'Served', 21, '2026-11-10 13:20:00'), (505, 'Served', 'Closed', 25, '2026-11-10 14:16:00');
COMMIT;

-- order 506 | DineFlow Şişli table 3 | 2026-11-10 13:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (506, 22, 22, NULL, '2026-11-10 13:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (506, 16, 1, NULL), (506, 11, 1, NULL), (506, 17, 1, NULL), (506, 13, 1, NULL), (506, 31, 3, NULL), (506, 32, 1, NULL), (506, 28, 1, NULL), (506, 30, 2, NULL), (506, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 506;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 506;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 506;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 506;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 506;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (506, 25, 2345.00, 'Card', 'Completed', '2026-11-10 14:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 506;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (506, 'Pending', 'Preparing', 22, '2026-11-10 13:21:00'), (506, 'Preparing', 'Served', 22, '2026-11-10 13:46:00'), (506, 'Served', 'Closed', 25, '2026-11-10 14:56:00');
COMMIT;

-- order 507 | DineFlow Şişli table 1 | 2026-11-10 18:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (507, 20, 20, NULL, '2026-11-10 18:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (507, 19, 1, NULL), (507, 13, 1, NULL), (507, 2, 1, NULL), (507, 26, 1, NULL), (507, 29, 1, NULL), (507, 27, 1, NULL), (507, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 507;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 507;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 507;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 507;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 507;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (507, 25, 650.00, 'Card', 'Completed', '2026-11-10 20:26:00'), (507, 25, 650.00, 'Cash', 'Completed', '2026-11-10 20:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 507;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (507, 'Pending', 'Preparing', 20, '2026-11-10 19:04:00'), (507, 'Preparing', 'Served', 20, '2026-11-10 19:33:00'), (507, 'Served', 'Closed', 25, '2026-11-10 20:28:00');
COMMIT;

-- order 503 | DineFlow Beşiktaş table 3 | 2026-11-10 19:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (503, 13, 12, NULL, '2026-11-10 19:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (503, 17, 1, NULL), (503, 10, 2, NULL), (503, 13, 1, NULL), (503, 30, 2, NULL), (503, 28, 1, NULL), (503, 32, 1, NULL), (503, 31, 2, NULL), (503, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 503;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 503;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 503;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 503;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 503;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (503, 18, 2440.00, 'Card', 'Completed', '2026-11-10 19:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 503;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (503, 'Pending', 'Preparing', 12, '2026-11-10 19:14:00'), (503, 'Preparing', 'Served', 12, '2026-11-10 19:30:00'), (503, 'Served', 'Closed', 18, '2026-11-10 19:58:00');
COMMIT;

-- order 504 | DineFlow Beşiktaş table 1 | 2026-11-10 19:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (504, 11, 14, NULL, '2026-11-10 19:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (504, 16, 1, 'Well done'), (504, 1, 1, NULL), (504, 6, 1, NULL), (504, 26, 1, NULL), (504, 32, 1, NULL), (504, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 504;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 504;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 504;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 504;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 504;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (504, 17, 1120.00, 'Card', 'Completed', '2026-11-10 20:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 504;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (504, 'Pending', 'Preparing', 14, '2026-11-10 19:49:00'), (504, 'Preparing', 'Served', 14, '2026-11-10 20:10:00'), (504, 'Served', 'Closed', 17, '2026-11-10 20:49:00');
COMMIT;

-- order 501 | DineFlow Kadıköy table 3 | 2026-11-10 21:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (501, 3, 4, NULL, '2026-11-10 21:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (501, 21, 1, 'Well done'), (501, 12, 1, 'No tomatoes'), (501, 16, 1, NULL), (501, 20, 1, NULL), (501, 31, 2, NULL), (501, 27, 1, NULL), (501, 28, 1, NULL), (501, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 501;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 501;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 501;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 501;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 501;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (501, 10, 2200.00, 'Card', 'Completed', '2026-11-10 22:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 501;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (501, 'Pending', 'Preparing', 4, '2026-11-10 21:45:00'), (501, 'Preparing', 'Served', 4, '2026-11-10 22:07:00'), (501, 'Served', 'Closed', 10, '2026-11-10 22:50:00');
COMMIT;

-- order 510 | DineFlow Beşiktaş table 3 | 2026-11-11 13:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (510, 13, 12, 2, '2026-11-11 13:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (510, 18, 2, NULL), (510, 16, 1, NULL), (510, 26, 4, NULL), (510, 28, 1, NULL), (510, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 510;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 510;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 510;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 510;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 510;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (510, 18, 610.00, 'Card', 'Completed', '2026-11-11 14:10:00'), (510, 18, 610.00, 'Card', 'Completed', '2026-11-11 14:11:00'), (510, 18, 610.00, 'Card', 'Completed', '2026-11-11 14:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 510;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (510, 'Pending', 'Preparing', 12, '2026-11-11 13:14:00'), (510, 'Preparing', 'Served', 12, '2026-11-11 13:35:00'), (510, 'Served', 'Closed', 18, '2026-11-11 14:13:00');
COMMIT;

-- order 508 | DineFlow Kadıköy table 1 | 2026-11-11 13:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (508, 1, 4, 21, '2026-11-11 13:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (508, 20, 1, NULL), (508, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 508;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 508;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 508;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 508;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 508;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (508, 9, 450.00, 'Card', 'Completed', '2026-11-11 14:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 508;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (508, 'Pending', 'Preparing', 4, '2026-11-11 13:40:00'), (508, 'Preparing', 'Served', 4, '2026-11-11 13:59:00'), (508, 'Served', 'Closed', 9, '2026-11-11 14:59:00');
COMMIT;

-- order 509 | DineFlow Kadıköy table 3 | 2026-11-11 16:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (509, 3, 3, NULL, '2026-11-11 16:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (509, 20, 2, NULL), (509, 13, 1, NULL), (509, 31, 1, NULL), (509, 32, 1, NULL), (509, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 509;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 509;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 509;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 509;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 509;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (509, 9, 1575.00, 'Cash', 'Completed', '2026-11-11 16:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 509;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (509, 'Pending', 'Preparing', 3, '2026-11-11 16:20:00'), (509, 'Preparing', 'Served', 3, '2026-11-11 16:34:00'), (509, 'Served', 'Closed', 9, '2026-11-11 17:00:00');
COMMIT;

-- order 511 | DineFlow Beşiktaş table 3 | 2026-11-11 19:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (511, 13, 12, NULL, '2026-11-11 19:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (511, 16, 1, NULL), (511, 18, 1, NULL), (511, 11, 1, NULL), (511, 19, 1, NULL), (511, 1, 1, NULL), (511, 2, 1, NULL), (511, 29, 2, NULL), (511, 28, 1, NULL), (511, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 511;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 511;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 511;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 511;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 511;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (511, 18, 2285.00, 'Cash', 'Completed', '2026-11-11 20:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 511;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (511, 'Pending', 'Preparing', 12, '2026-11-11 19:36:00'), (511, 'Preparing', 'Served', 12, '2026-11-11 19:54:00'), (511, 'Served', 'Closed', 18, '2026-11-11 20:53:00');
COMMIT;

-- order 512 | DineFlow Kadıköy table 1 | 2026-11-12 19:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (512, 1, 4, 3, '2026-11-12 19:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (512, 18, 1, NULL), (512, 13, 1, NULL), (512, 4, 1, NULL), (512, 26, 1, NULL), (512, 28, 2, NULL), (512, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 512;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 512;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 512;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 512;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 512;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (512, 10, 1530.00, 'Card', 'Failed', '2026-11-12 20:21:00'), (512, 10, 1530.00, 'Cash', 'Completed', '2026-11-12 20:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 512;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (512, 'Pending', 'Preparing', 4, '2026-11-12 19:18:00'), (512, 'Preparing', 'Served', 4, '2026-11-12 19:34:00'), (512, 'Served', 'Closed', 10, '2026-11-12 20:23:00');
COMMIT;

-- order 514 | DineFlow Kadıköy table 2 | 2026-11-12 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (514, 2, 2, 9, '2026-11-12 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (514, 17, 1, NULL), (514, 9, 1, NULL), (514, 28, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 514;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 514;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 514;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 514;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 514;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (514, 10, 710.00, 'Cash', 'Completed', '2026-11-12 21:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 514;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (514, 'Pending', 'Preparing', 2, '2026-11-12 20:09:00'), (514, 'Preparing', 'Served', 2, '2026-11-12 20:36:00'), (514, 'Served', 'Closed', 10, '2026-11-12 21:17:00');
COMMIT;

-- order 513 | DineFlow Kadıköy table 6 | 2026-11-12 20:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (513, 6, 5, NULL, '2026-11-12 20:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (513, 12, 1, NULL), (513, 17, 1, NULL), (513, 16, 2, NULL), (513, 1, 2, NULL), (513, 4, 2, NULL), (513, 2, 1, NULL), (513, 8, 1, NULL), (513, 32, 1, NULL), (513, 29, 2, NULL), (513, 27, 3, NULL), (513, 26, 2, NULL), (513, 31, 1, NULL), (513, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 513;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 513;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 513;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 513;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 513;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (513, 9, 1657.00, 'Card', 'Completed', '2026-11-12 21:12:00'), (513, 9, 1658.00, 'Card', 'Completed', '2026-11-12 21:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 513;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (513, 'Pending', 'Preparing', 5, '2026-11-12 20:18:00'), (513, 'Preparing', 'Served', 5, '2026-11-12 20:46:00'), (513, 'Served', 'Closed', 9, '2026-11-12 21:14:00');
COMMIT;

-- order 515 | DineFlow Kadıköy table 3 | 2026-11-12 22:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (515, 3, 3, NULL, '2026-11-12 22:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (515, 20, 1, NULL), (515, 18, 1, NULL), (515, 12, 2, NULL), (515, 4, 1, NULL), (515, 5, 1, NULL), (515, 8, 1, NULL), (515, 27, 1, NULL), (515, 30, 2, NULL), (515, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 515;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 515;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 515;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 515;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 515;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (515, 10, 2510.00, 'Other', 'Completed', '2026-11-13 00:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 515;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (515, 'Pending', 'Preparing', 3, '2026-11-12 22:47:00'), (515, 'Preparing', 'Served', 3, '2026-11-12 23:01:00'), (515, 'Served', 'Closed', 10, '2026-11-13 00:02:00');
COMMIT;

-- order 525 | DineFlow Şişli table 1 | 2026-11-13 12:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (525, 20, 22, 8, '2026-11-13 12:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (525, 14, 1, NULL), (525, 29, 1, NULL), (525, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 525;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 525;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 525;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 525;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 525;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (525, 25, 430.00, 'Cash', 'Completed', '2026-11-13 13:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 525;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (525, 'Pending', 'Preparing', 22, '2026-11-13 12:36:00'), (525, 'Preparing', 'Served', 22, '2026-11-13 12:51:00'), (525, 'Served', 'Closed', 25, '2026-11-13 13:59:00');
COMMIT;

-- order 516 | DineFlow Kadıköy table 1 | 2026-11-13 12:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (516, 1, 3, NULL, '2026-11-13 12:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (516, 11, 1, NULL), (516, 26, 1, NULL), (516, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 516;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 516;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 516;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 516;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 516;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (516, 10, 500.00, 'Card', 'Completed', '2026-11-13 13:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 516;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (516, 'Pending', 'Preparing', 3, '2026-11-13 12:58:00'), (516, 'Preparing', 'Served', 3, '2026-11-13 13:15:00'), (516, 'Served', 'Closed', 10, '2026-11-13 13:48:00');
COMMIT;

-- order 527 | DineFlow Şişli table 3 | 2026-11-13 13:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (527, 22, 21, 45, '2026-11-13 13:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (527, 12, 2, NULL), (527, 11, 1, NULL), (527, 28, 1, NULL), (527, 27, 2, NULL), (527, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 527;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 527;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 527;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 527;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 527;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (527, 25, 1570.00, 'Cash', 'Completed', '2026-11-13 14:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 527;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (527, 'Pending', 'Preparing', 21, '2026-11-13 13:36:00'), (527, 'Preparing', 'Served', 21, '2026-11-13 13:55:00'), (527, 'Served', 'Closed', 25, '2026-11-13 14:51:00');
COMMIT;

-- order 526 | DineFlow Şişli table 2 | 2026-11-13 13:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (526, 21, 22, 44, '2026-11-13 13:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (526, 17, 1, NULL), (526, 19, 1, NULL), (526, 4, 1, NULL), (526, 3, 1, NULL), (526, 29, 1, NULL), (526, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 526;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 526;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 526;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 526;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 526;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (526, 25, 1285.00, 'Cash', 'Completed', '2026-11-13 15:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 526;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (526, 'Pending', 'Preparing', 22, '2026-11-13 13:37:00'), (526, 'Preparing', 'Served', 22, '2026-11-13 13:56:00'), (526, 'Served', 'Closed', 25, '2026-11-13 15:05:00');
COMMIT;

-- order 517 | DineFlow Kadıköy table 3 | 2026-11-13 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (517, 3, 5, NULL, '2026-11-13 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (517, 13, 1, NULL), (517, 15, 1, NULL), (517, 9, 1, NULL), (517, 5, 1, NULL), (517, 31, 1, NULL), (517, 28, 2, NULL), (517, 32, 1, NULL), (517, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 517;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 517;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 517;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 517;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 517;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (517, 9, 727.00, 'Card', 'Completed', '2026-11-13 15:01:00'), (517, 9, 728.00, 'Card', 'Completed', '2026-11-13 15:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 517;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (517, 'Pending', 'Preparing', 5, '2026-11-13 13:57:00'), (517, 'Preparing', 'Served', 5, '2026-11-13 14:25:00'), (517, 'Served', 'Closed', 9, '2026-11-13 15:03:00');
COMMIT;

-- order 518 | DineFlow Kadıköy table 4 | 2026-11-13 14:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (518, 4, 4, NULL, '2026-11-13 14:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (518, 15, 1, NULL), (518, 19, 1, NULL), (518, 14, 1, NULL), (518, 2, 2, NULL), (518, 1, 1, NULL), (518, 29, 1, NULL), (518, 27, 1, NULL), (518, 31, 1, NULL), (518, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 518;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 518;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 518;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 518;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 518;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (518, 9, 1735.00, 'Cash', 'Completed', '2026-11-13 16:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 518;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (518, 'Pending', 'Preparing', 4, '2026-11-13 14:27:00'), (518, 'Preparing', 'Served', 4, '2026-11-13 14:55:00'), (518, 'Served', 'Closed', 9, '2026-11-13 16:03:00');
COMMIT;

-- order 528 | DineFlow Şişli table 1 | 2026-11-13 15:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (528, 20, 21, 1, '2026-11-13 15:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (528, 20, 1, NULL), (528, 6, 1, NULL), (528, 26, 1, NULL), (528, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 528;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 528;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 528;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 528;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 528;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (528, 25, 640.00, 'Cash', 'Completed', '2026-11-13 16:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 528;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (528, 'Pending', 'Preparing', 21, '2026-11-13 15:12:00'), (528, 'Preparing', 'Served', 21, '2026-11-13 15:30:00'), (528, 'Served', 'Closed', 25, '2026-11-13 16:35:00');
COMMIT;

-- order 522 | DineFlow Beşiktaş table 1 | 2026-11-13 18:01 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (522, 11, 13, NULL, '2026-11-13 18:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (522, 13, 1, NULL), (522, 14, 1, NULL), (522, 6, 1, NULL), (522, 27, 1, NULL), (522, 28, 1, NULL), (522, 32, 1, NULL), (522, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 522;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (522, 'Pending', 'Cancelled', 13, '2026-11-13 18:05:00');
COMMIT;

-- order 519 | DineFlow Kadıköy table 1 | 2026-11-13 18:03
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (519, 1, 4, 7, '2026-11-13 18:03:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (519, 16, 1, 'Extra spicy'), (519, 18, 1, NULL), (519, 4, 1, NULL), (519, 8, 1, NULL), (519, 26, 1, NULL), (519, 32, 1, NULL), (519, 22, 1, NULL), (519, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 519;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 519;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 519;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 519;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 519;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (519, 9, 930.00, 'Card', 'Completed', '2026-11-13 19:20:00'), (519, 9, 930.00, 'Cash', 'Completed', '2026-11-13 19:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 519;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (519, 'Pending', 'Preparing', 4, '2026-11-13 18:08:00'), (519, 'Preparing', 'Served', 4, '2026-11-13 18:34:00'), (519, 'Served', 'Closed', 9, '2026-11-13 19:22:00');
COMMIT;

-- order 529 | DineFlow Şişli table 6 | 2026-11-13 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (529, 25, 22, NULL, '2026-11-13 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (529, 18, 1, NULL), (529, 16, 1, NULL), (529, 14, 1, NULL), (529, 12, 1, 'No onions'), (529, 20, 1, NULL), (529, 3, 1, NULL), (529, 2, 2, NULL), (529, 1, 1, NULL), (529, 8, 1, NULL), (529, 31, 2, NULL), (529, 26, 2, NULL), (529, 28, 2, NULL), (529, 30, 1, NULL), (529, 29, 1, NULL), (529, 32, 1, NULL), (529, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 529;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 529;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 529;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 529;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 529;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (529, 25, 3630.00, 'Card', 'Completed', '2026-11-13 20:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 529;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (529, 'Pending', 'Preparing', 22, '2026-11-13 20:10:00'), (529, 'Preparing', 'Served', 22, '2026-11-13 20:28:00'), (529, 'Served', 'Closed', 25, '2026-11-13 20:55:00');
COMMIT;

-- order 520 | DineFlow Kadıköy table 1 | 2026-11-13 20:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (520, 1, 5, NULL, '2026-11-13 20:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (520, 16, 1, NULL), (520, 10, 1, NULL), (520, 2, 1, NULL), (520, 1, 1, NULL), (520, 5, 2, NULL), (520, 26, 1, NULL), (520, 27, 2, NULL), (520, 30, 1, NULL), (520, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 520;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 520;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 520;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 520;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 520;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (520, 9, 2140.00, 'Card', 'Completed', '2026-11-13 21:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 520;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (520, 'Pending', 'Preparing', 5, '2026-11-13 20:39:00'), (520, 'Preparing', 'Served', 5, '2026-11-13 20:59:00'), (520, 'Served', 'Closed', 9, '2026-11-13 21:59:00');
COMMIT;

-- order 523 | DineFlow Beşiktaş table 1 | 2026-11-13 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (523, 11, 13, NULL, '2026-11-13 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (523, 11, 1, NULL), (523, 14, 1, NULL), (523, 1, 2, NULL), (523, 27, 1, NULL), (523, 31, 1, NULL), (523, 32, 1, NULL), (523, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 523;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 523;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 523;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 523;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 523;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (523, 18, 1685.00, 'Card', 'Completed', '2026-11-13 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 523;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (523, 'Pending', 'Preparing', 13, '2026-11-13 20:43:00'), (523, 'Preparing', 'Served', 13, '2026-11-13 21:12:00'), (523, 'Served', 'Closed', 18, '2026-11-13 21:46:00');
COMMIT;

-- order 530 | DineFlow Şişli table 6 | 2026-11-13 21:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (530, 25, 22, NULL, '2026-11-13 21:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (530, 10, 1, NULL), (530, 21, 1, 'Extra spicy'), (530, 20, 1, NULL), (530, 18, 1, NULL), (530, 13, 1, NULL), (530, 15, 1, NULL), (530, 1, 2, NULL), (530, 5, 1, NULL), (530, 28, 3, NULL), (530, 26, 1, NULL), (530, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 530;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 530;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 530;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 530;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 530;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (530, 25, 3770.00, 'Card', 'Completed', '2026-11-13 23:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 530;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (530, 'Pending', 'Preparing', 22, '2026-11-13 21:39:00'), (530, 'Preparing', 'Served', 22, '2026-11-13 21:59:00'), (530, 'Served', 'Closed', 25, '2026-11-13 23:03:00');
COMMIT;

-- order 521 | DineFlow Kadıköy table 1 | 2026-11-13 22:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (521, 1, 3, NULL, '2026-11-13 22:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (521, 17, 1, NULL), (521, 20, 1, NULL), (521, 6, 1, NULL), (521, 9, 1, NULL), (521, 28, 1, NULL), (521, 26, 1, NULL), (521, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 521;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 521;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 521;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 521;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 521;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (521, 9, 700.00, 'Card', 'Completed', '2026-11-13 23:48:00'), (521, 9, 700.00, 'Cash', 'Completed', '2026-11-13 23:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 521;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (521, 'Pending', 'Preparing', 3, '2026-11-13 22:37:00'), (521, 'Preparing', 'Served', 3, '2026-11-13 22:52:00'), (521, 'Served', 'Closed', 9, '2026-11-13 23:50:00');
COMMIT;

-- order 524 | DineFlow Beşiktaş table 6 | 2026-11-13 22:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (524, 16, 12, 39, '2026-11-13 22:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (524, 13, 1, NULL), (524, 19, 1, NULL), (524, 20, 1, NULL), (524, 17, 1, NULL), (524, 1, 2, NULL), (524, 2, 1, NULL), (524, 4, 2, NULL), (524, 28, 1, NULL), (524, 27, 2, NULL), (524, 31, 2, NULL), (524, 26, 1, NULL), (524, 30, 1, NULL), (524, 24, 2, NULL), (524, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 524;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 524;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 524;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 524;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 524;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (524, 17, 3490.00, 'Card', 'Completed', '2026-11-13 23:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 524;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (524, 'Pending', 'Preparing', 12, '2026-11-13 22:53:00'), (524, 'Preparing', 'Served', 12, '2026-11-13 23:06:00'), (524, 'Served', 'Closed', 17, '2026-11-13 23:47:00');
COMMIT;

-- order 536 | DineFlow Beşiktaş table 1 | 2026-11-14 12:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (536, 11, 13, 17, '2026-11-14 12:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (536, 11, 1, NULL), (536, 17, 1, NULL), (536, 26, 1, NULL), (536, 28, 2, NULL), (536, 32, 1, NULL), (536, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 536;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 536;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 536;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 536;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 536;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (536, 18, 650.00, 'Card', 'Completed', '2026-11-14 13:30:00'), (536, 18, 650.00, 'Card', 'Completed', '2026-11-14 13:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 536;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (536, 'Pending', 'Preparing', 13, '2026-11-14 12:02:00'), (536, 'Preparing', 'Served', 13, '2026-11-14 12:22:00'), (536, 'Served', 'Closed', 18, '2026-11-14 13:32:00');
COMMIT;

-- order 540 | DineFlow Şişli table 3 | 2026-11-14 12:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (540, 22, 22, NULL, '2026-11-14 12:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (540, 10, 1, NULL), (540, 13, 1, NULL), (540, 17, 1, NULL), (540, 7, 2, NULL), (540, 26, 1, NULL), (540, 29, 1, NULL), (540, 32, 2, NULL), (540, 28, 2, NULL), (540, 22, 1, NULL), (540, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 540;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 540;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 540;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 540;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 540;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (540, 25, 2620.00, 'Card', 'Completed', '2026-11-14 13:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 540;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (540, 'Pending', 'Preparing', 22, '2026-11-14 12:22:00'), (540, 'Preparing', 'Served', 22, '2026-11-14 12:45:00'), (540, 'Served', 'Closed', 25, '2026-11-14 13:36:00');
COMMIT;

-- order 537 | DineFlow Beşiktaş table 6 | 2026-11-14 13:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (537, 16, 12, NULL, '2026-11-14 13:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (537, 16, 1, NULL), (537, 20, 1, NULL), (537, 18, 1, NULL), (537, 13, 1, NULL), (537, 19, 1, NULL), (537, 6, 1, NULL), (537, 30, 1, NULL), (537, 27, 6, NULL), (537, 29, 1, NULL), (537, 26, 1, NULL), (537, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 537;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 537;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 537;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 537;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 537;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (537, 18, 1637.00, 'Cash', 'Completed', '2026-11-14 14:46:00'), (537, 18, 1638.00, 'Card', 'Completed', '2026-11-14 14:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 537;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (537, 'Pending', 'Preparing', 12, '2026-11-14 13:23:00'), (537, 'Preparing', 'Served', 12, '2026-11-14 13:51:00'), (537, 'Served', 'Closed', 18, '2026-11-14 14:48:00');
COMMIT;

-- order 531 | DineFlow Kadıköy table 3 | 2026-11-14 14:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (531, 3, 3, NULL, '2026-11-14 14:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (531, 14, 1, NULL), (531, 17, 1, NULL), (531, 12, 1, NULL), (531, 16, 1, NULL), (531, 27, 3, NULL), (531, 30, 3, NULL), (531, 28, 1, NULL), (531, 26, 1, NULL), (531, 22, 1, NULL), (531, 23, 1, NULL), (531, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 531;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 531;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 531;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 531;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 531;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (531, 9, 1530.00, 'Cash', 'Completed', '2026-11-14 15:12:00'), (531, 9, 1530.00, 'Card', 'Completed', '2026-11-14 15:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 531;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (531, 'Pending', 'Preparing', 3, '2026-11-14 14:08:00'), (531, 'Preparing', 'Served', 3, '2026-11-14 14:27:00'), (531, 'Served', 'Closed', 9, '2026-11-14 15:14:00');
COMMIT;

-- order 532 | DineFlow Kadıköy table 3 | 2026-11-14 18:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (532, 3, 2, NULL, '2026-11-14 18:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (532, 17, 1, NULL), (532, 14, 1, NULL), (532, 12, 1, NULL), (532, 4, 1, NULL), (532, 2, 1, NULL), (532, 3, 1, NULL), (532, 28, 2, NULL), (532, 31, 1, NULL), (532, 29, 1, NULL), (532, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 532;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 532;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 532;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 532;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 532;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (532, 9, 1845.00, 'Card', 'Completed', '2026-11-14 19:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 532;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (532, 'Pending', 'Preparing', 2, '2026-11-14 18:12:00'), (532, 'Preparing', 'Served', 2, '2026-11-14 18:33:00'), (532, 'Served', 'Closed', 9, '2026-11-14 19:17:00');
COMMIT;

-- order 538 | DineFlow Beşiktaş table 1 | 2026-11-14 18:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (538, 11, 13, 23, '2026-11-14 18:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (538, 17, 1, NULL), (538, 15, 1, NULL), (538, 1, 1, NULL), (538, 3, 1, NULL), (538, 9, 1, NULL), (538, 31, 1, NULL), (538, 28, 1, NULL), (538, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 538;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 538;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 538;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 538;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 538;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (538, 17, 1435.00, 'Card', 'Completed', '2026-11-14 19:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 538;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (538, 'Pending', 'Preparing', 13, '2026-11-14 18:11:00'), (538, 'Preparing', 'Served', 13, '2026-11-14 18:35:00'), (538, 'Served', 'Closed', 17, '2026-11-14 19:31:00');
COMMIT;

-- order 539 | DineFlow Beşiktaş table 2 | 2026-11-14 18:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (539, 12, 13, NULL, '2026-11-14 18:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (539, 20, 1, NULL), (539, 18, 1, NULL), (539, 2, 1, NULL), (539, 1, 1, NULL), (539, 26, 1, NULL), (539, 31, 1, NULL), (539, 28, 1, NULL), (539, 23, 1, NULL), (539, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 539;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 539;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 539;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 539;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 539;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (539, 18, 1865.00, 'Card', 'Completed', '2026-11-14 19:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 539;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (539, 'Pending', 'Preparing', 13, '2026-11-14 18:43:00'), (539, 'Preparing', 'Served', 13, '2026-11-14 19:07:00'), (539, 'Served', 'Closed', 18, '2026-11-14 19:50:00');
COMMIT;

-- order 534 | DineFlow Kadıköy table 1 | 2026-11-14 19:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (534, 1, 2, NULL, '2026-11-14 19:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (534, 13, 1, NULL), (534, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 534;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 534;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 534;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 534;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 534;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (534, 9, 565.00, 'Card', 'Completed', '2026-11-14 20:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 534;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (534, 'Pending', 'Preparing', 2, '2026-11-14 19:22:00'), (534, 'Preparing', 'Served', 2, '2026-11-14 19:43:00'), (534, 'Served', 'Closed', 9, '2026-11-14 20:10:00');
COMMIT;

-- order 533 | DineFlow Kadıköy table 3 | 2026-11-14 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (533, 3, 5, NULL, '2026-11-14 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (533, 19, 1, NULL), (533, 16, 1, NULL), (533, 13, 1, NULL), (533, 30, 1, NULL), (533, 27, 2, NULL), (533, 28, 2, NULL), (533, 29, 1, NULL), (533, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 533;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 533;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 533;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 533;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 533;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (533, 10, 945.00, 'Cash', 'Completed', '2026-11-14 21:20:00'), (533, 10, 945.00, 'Card', 'Completed', '2026-11-14 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 533;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (533, 'Pending', 'Preparing', 5, '2026-11-14 19:53:00'), (533, 'Preparing', 'Served', 5, '2026-11-14 20:13:00'), (533, 'Served', 'Closed', 10, '2026-11-14 21:22:00');
COMMIT;

-- order 535 | DineFlow Kadıköy table 6 | 2026-11-14 21:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (535, 6, 5, NULL, '2026-11-14 21:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (535, 14, 2, NULL), (535, 20, 1, NULL), (535, 16, 1, NULL), (535, 13, 1, 'No onions'), (535, 21, 1, NULL), (535, 2, 1, NULL), (535, 4, 1, NULL), (535, 1, 1, NULL), (535, 31, 1, NULL), (535, 29, 1, NULL), (535, 28, 1, NULL), (535, 26, 2, NULL), (535, 32, 2, NULL), (535, 27, 1, NULL), (535, 30, 1, NULL), (535, 23, 3, NULL), (535, 22, 1, NULL), (535, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 535;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 535;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 535;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 535;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 535;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (535, 10, 2437.00, 'Cash', 'Completed', '2026-11-14 23:18:00'), (535, 10, 2438.00, 'Card', 'Completed', '2026-11-14 23:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 535;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (535, 'Pending', 'Preparing', 5, '2026-11-14 22:05:00'), (535, 'Preparing', 'Served', 5, '2026-11-14 22:23:00'), (535, 'Served', 'Closed', 10, '2026-11-14 23:20:00');
COMMIT;

-- order 541 | DineFlow Kadıköy table 6 | 2026-11-15 12:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (541, 6, 5, 28, '2026-11-15 12:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (541, 18, 1, NULL), (541, 20, 2, NULL), (541, 14, 1, NULL), (541, 15, 1, NULL), (541, 1, 3, NULL), (541, 9, 1, NULL), (541, 8, 1, NULL), (541, 26, 1, NULL), (541, 32, 1, NULL), (541, 31, 1, NULL), (541, 27, 1, NULL), (541, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 541;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 541;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 541;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 541;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 541;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (541, 9, 1517.00, 'Cash', 'Completed', '2026-11-15 13:12:00'), (541, 9, 1518.00, 'Card', 'Completed', '2026-11-15 13:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 541;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (541, 'Pending', 'Preparing', 5, '2026-11-15 12:19:00'), (541, 'Preparing', 'Served', 5, '2026-11-15 12:46:00'), (541, 'Served', 'Closed', 9, '2026-11-15 13:14:00');
COMMIT;

-- order 545 | DineFlow Beşiktaş table 3 | 2026-11-15 12:32 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (545, 13, 13, 32, '2026-11-15 12:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (545, 20, 2, NULL), (545, 12, 2, NULL), (545, 7, 1, NULL), (545, 26, 1, NULL), (545, 29, 1, NULL), (545, 31, 1, NULL), (545, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 545;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (545, 'Pending', 'Cancelled', 13, '2026-11-15 12:36:00');
COMMIT;

-- order 542 | DineFlow Kadıköy table 1 | 2026-11-15 13:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (542, 1, 4, 20, '2026-11-15 13:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (542, 17, 1, NULL), (542, 7, 1, NULL), (542, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 542;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 542;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 542;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 542;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 542;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (542, 10, 680.00, 'Other', 'Completed', '2026-11-15 15:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 542;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (542, 'Pending', 'Preparing', 4, '2026-11-15 13:59:00'), (542, 'Preparing', 'Served', 4, '2026-11-15 14:22:00'), (542, 'Served', 'Closed', 10, '2026-11-15 15:04:00');
COMMIT;

-- order 546 | DineFlow Beşiktaş table 1 | 2026-11-15 16:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (546, 11, 12, 34, '2026-11-15 16:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (546, 19, 1, 'Well done'), (546, 2, 1, NULL), (546, 1, 1, NULL), (546, 6, 1, NULL), (546, 27, 1, NULL), (546, 31, 2, NULL), (546, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 546;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 546;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 546;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 546;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 546;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (546, 18, 1040.00, 'Other', 'Completed', '2026-11-15 17:55:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 546;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (546, 'Pending', 'Preparing', 12, '2026-11-15 16:55:00'), (546, 'Preparing', 'Served', 12, '2026-11-15 17:19:00'), (546, 'Served', 'Closed', 18, '2026-11-15 17:56:00');
COMMIT;

-- order 543 | DineFlow Kadıköy table 3 | 2026-11-15 17:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (543, 3, 3, NULL, '2026-11-15 17:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (543, 10, 2, NULL), (543, 12, 1, NULL), (543, 9, 1, NULL), (543, 8, 1, NULL), (543, 28, 1, NULL), (543, 27, 1, NULL), (543, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 543;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 543;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 543;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 543;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 543;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (543, 10, 1890.00, 'Card', 'Completed', '2026-11-15 18:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 543;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (543, 'Pending', 'Preparing', 3, '2026-11-15 17:21:00'), (543, 'Preparing', 'Served', 3, '2026-11-15 17:37:00'), (543, 'Served', 'Closed', 10, '2026-11-15 18:21:00');
COMMIT;

-- order 553 | DineFlow Şişli table 3 | 2026-11-15 17:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (553, 22, 20, 3, '2026-11-15 17:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (553, 19, 1, 'No tomatoes'), (553, 20, 1, 'No onions'), (553, 13, 1, 'No tomatoes'), (553, 9, 1, NULL), (553, 8, 1, NULL), (553, 32, 1, NULL), (553, 30, 2, NULL), (553, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 553;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 553;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 553;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 553;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 553;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (553, 25, 1920.00, 'Card', 'Completed', '2026-11-15 19:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 553;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (553, 'Pending', 'Preparing', 20, '2026-11-15 18:01:00'), (553, 'Preparing', 'Served', 20, '2026-11-15 18:21:00'), (553, 'Served', 'Closed', 25, '2026-11-15 19:31:00');
COMMIT;

-- order 554 | DineFlow Şişli table 1 | 2026-11-15 18:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (554, 20, 20, NULL, '2026-11-15 18:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (554, 14, 1, NULL), (554, 16, 1, NULL), (554, 5, 1, NULL), (554, 6, 1, NULL), (554, 32, 1, NULL), (554, 28, 1, NULL), (554, 26, 1, NULL), (554, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 554;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 554;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 554;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 554;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 554;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (554, 25, 1400.00, 'Card', 'Failed', '2026-11-15 19:47:00'), (554, 25, 1400.00, 'Cash', 'Completed', '2026-11-15 19:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 554;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (554, 'Pending', 'Preparing', 20, '2026-11-15 18:55:00'), (554, 'Preparing', 'Served', 20, '2026-11-15 19:19:00'), (554, 'Served', 'Closed', 25, '2026-11-15 19:49:00');
COMMIT;

-- order 555 | DineFlow Şişli table 2 | 2026-11-15 18:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (555, 21, 20, 25, '2026-11-15 18:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (555, 20, 1, NULL), (555, 17, 1, NULL), (555, 2, 1, NULL), (555, 27, 1, NULL), (555, 26, 1, NULL), (555, 23, 1, NULL), (555, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 555;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 555;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 555;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 555;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 555;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (555, 25, 1660.00, 'Card', 'Completed', '2026-11-15 19:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 555;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (555, 'Pending', 'Preparing', 20, '2026-11-15 18:55:00'), (555, 'Preparing', 'Served', 20, '2026-11-15 19:08:00'), (555, 'Served', 'Closed', 25, '2026-11-15 19:41:00');
COMMIT;

-- order 548 | DineFlow Beşiktaş table 6 | 2026-11-15 19:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (548, 16, 13, 44, '2026-11-15 19:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (548, 14, 1, NULL), (548, 12, 2, NULL), (548, 17, 1, NULL), (548, 11, 1, NULL), (548, 7, 2, NULL), (548, 31, 2, NULL), (548, 26, 3, NULL), (548, 27, 2, NULL), (548, 28, 3, NULL), (548, 29, 1, NULL), (548, 23, 1, NULL), (548, 22, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 548;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 548;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 548;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 548;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 548;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (548, 17, 3790.00, 'Card', 'Completed', '2026-11-15 20:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 548;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (548, 'Pending', 'Preparing', 13, '2026-11-15 19:16:00'), (548, 'Preparing', 'Served', 13, '2026-11-15 19:34:00'), (548, 'Served', 'Closed', 17, '2026-11-15 20:24:00');
COMMIT;

-- order 547 | DineFlow Beşiktaş table 3 | 2026-11-15 19:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (547, 13, 13, NULL, '2026-11-15 19:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (547, 12, 1, NULL), (547, 19, 2, NULL), (547, 13, 1, NULL), (547, 2, 2, NULL), (547, 3, 1, NULL), (547, 26, 1, NULL), (547, 28, 1, NULL), (547, 27, 1, NULL), (547, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 547;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 547;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 547;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 547;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 547;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (547, 18, 2370.00, 'Card', 'Completed', '2026-11-15 20:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 547;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (547, 'Pending', 'Preparing', 13, '2026-11-15 19:30:00'), (547, 'Preparing', 'Served', 13, '2026-11-15 19:46:00'), (547, 'Served', 'Closed', 18, '2026-11-15 20:15:00');
COMMIT;

-- order 556 | DineFlow Şişli table 8 | 2026-11-15 19:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (556, 27, 22, 36, '2026-11-15 19:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (556, 21, 1, NULL), (556, 16, 1, NULL), (556, 26, 2, NULL), (556, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 556;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 556;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 556;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 556;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 556;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (556, 25, 1350.00, 'Cash', 'Completed', '2026-11-15 20:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 556;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (556, 'Pending', 'Preparing', 22, '2026-11-15 19:30:00'), (556, 'Preparing', 'Served', 22, '2026-11-15 19:57:00'), (556, 'Served', 'Closed', 25, '2026-11-15 20:36:00');
COMMIT;

-- order 549 | DineFlow Beşiktaş table 3 | 2026-11-15 20:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (549, 13, 14, 30, '2026-11-15 20:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (549, 21, 1, NULL), (549, 18, 1, NULL), (549, 3, 1, NULL), (549, 4, 1, NULL), (549, 5, 2, NULL), (549, 26, 2, NULL), (549, 31, 2, NULL), (549, 28, 1, NULL), (549, 24, 1, NULL), (549, 23, 1, NULL), (549, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 549;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 549;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 549;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 549;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 549;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (549, 17, 2740.00, 'Cash', 'Completed', '2026-11-15 21:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 549;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (549, 'Pending', 'Preparing', 14, '2026-11-15 20:37:00'), (549, 'Preparing', 'Served', 14, '2026-11-15 21:03:00'), (549, 'Served', 'Closed', 17, '2026-11-15 21:32:00');
COMMIT;

-- order 544 | DineFlow Kadıköy table 3 | 2026-11-15 20:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (544, 3, 2, NULL, '2026-11-15 20:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (544, 19, 1, NULL), (544, 12, 1, NULL), (544, 5, 1, NULL), (544, 27, 1, NULL), (544, 32, 1, NULL), (544, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 544;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 544;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 544;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 544;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 544;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (544, 10, 1130.00, 'Card', 'Completed', '2026-11-15 21:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 544;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (544, 'Pending', 'Preparing', 2, '2026-11-15 20:54:00'), (544, 'Preparing', 'Served', 2, '2026-11-15 21:25:00'), (544, 'Served', 'Closed', 10, '2026-11-15 21:51:00');
COMMIT;

-- order 557 | DineFlow Şişli table 1 | 2026-11-15 21:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (557, 20, 21, NULL, '2026-11-15 21:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (557, 17, 2, NULL), (557, 7, 1, NULL), (557, 27, 3, NULL), (557, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 557;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 557;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 557;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 557;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 557;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (557, 25, 1470.00, 'Card', 'Completed', '2026-11-15 22:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 557;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (557, 'Pending', 'Preparing', 21, '2026-11-15 21:09:00'), (557, 'Preparing', 'Served', 21, '2026-11-15 21:25:00'), (557, 'Served', 'Closed', 25, '2026-11-15 22:31:00');
COMMIT;

-- order 551 | DineFlow Beşiktaş table 6 | 2026-11-15 21:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (551, 16, 14, NULL, '2026-11-15 21:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (551, 19, 1, 'Sauce on the side'), (551, 20, 2, NULL), (551, 15, 1, NULL), (551, 11, 1, NULL), (551, 2, 2, NULL), (551, 1, 1, NULL), (551, 7, 3, NULL), (551, 9, 1, NULL), (551, 28, 2, NULL), (551, 31, 3, NULL), (551, 29, 1, NULL), (551, 26, 1, NULL), (551, 32, 2, NULL), (551, 27, 1, NULL), (551, 24, 1, NULL), (551, 22, 1, NULL), (551, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 551;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 551;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 551;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 551;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 551;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (551, 17, 2197.00, 'Card', 'Completed', '2026-11-15 22:19:00'), (551, 17, 2198.00, 'Card', 'Completed', '2026-11-15 22:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 551;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (551, 'Pending', 'Preparing', 14, '2026-11-15 21:23:00'), (551, 'Preparing', 'Served', 14, '2026-11-15 21:44:00'), (551, 'Served', 'Closed', 17, '2026-11-15 22:21:00');
COMMIT;

-- order 550 | DineFlow Beşiktaş table 4 | 2026-11-15 21:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (550, 14, 12, 10, '2026-11-15 21:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (550, 18, 1, NULL), (550, 17, 2, NULL), (550, 4, 1, NULL), (550, 1, 1, NULL), (550, 3, 1, NULL), (550, 9, 1, NULL), (550, 26, 3, NULL), (550, 28, 1, NULL), (550, 31, 1, NULL), (550, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 550;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 550;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 550;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 550;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 550;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (550, 17, 2355.00, 'Card', 'Failed', '2026-11-15 22:37:00'), (550, 17, 2355.00, 'Cash', 'Completed', '2026-11-15 22:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 550;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (550, 'Pending', 'Preparing', 12, '2026-11-15 21:43:00'), (550, 'Preparing', 'Served', 12, '2026-11-15 22:05:00'), (550, 'Served', 'Closed', 17, '2026-11-15 22:39:00');
COMMIT;

-- order 552 | DineFlow Beşiktaş table 1 | 2026-11-15 22:37
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (552, 11, 12, NULL, '2026-11-15 22:37:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (552, 14, 1, NULL), (552, 13, 1, NULL), (552, 26, 1, NULL), (552, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 552;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 552;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 552;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 552;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 552;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (552, 17, 915.00, 'Cash', 'Completed', '2026-11-16 00:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 552;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (552, 'Pending', 'Preparing', 12, '2026-11-15 22:39:00'), (552, 'Preparing', 'Served', 12, '2026-11-15 22:56:00'), (552, 'Served', 'Closed', 17, '2026-11-16 00:06:00');
COMMIT;

-- EVENT 2026-11-16: 10% price rise on Main Courses and Grills.
-- Lines ordered before today keep their old UnitPrice (BR-09).
UPDATE MenuItem SET Price = ROUND(Price * 1.10, -1) WHERE CategoryID IN (3, 4);
COMMIT;

-- order 558 | DineFlow Kadıköy table 1 | 2026-11-16 12:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (558, 1, 4, NULL, '2026-11-16 12:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (558, 18, 1, NULL), (558, 30, 1, NULL), (558, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 558;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 558;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 558;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 558;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 558;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (558, 10, 740.00, 'Card', 'Completed', '2026-11-16 14:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 558;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (558, 'Pending', 'Preparing', 4, '2026-11-16 13:01:00'), (558, 'Preparing', 'Served', 4, '2026-11-16 13:20:00'), (558, 'Served', 'Closed', 10, '2026-11-16 14:09:00');
COMMIT;

-- order 562 | DineFlow Beşiktaş table 3 | 2026-11-16 12:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (562, 13, 14, NULL, '2026-11-16 12:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (562, 20, 2, NULL), (562, 18, 1, NULL), (562, 6, 1, NULL), (562, 7, 1, NULL), (562, 32, 1, NULL), (562, 30, 1, NULL), (562, 26, 1, NULL), (562, 24, 1, NULL), (562, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 562;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 562;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 562;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 562;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 562;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (562, 17, 2450.00, 'Card', 'Completed', '2026-11-16 13:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 562;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (562, 'Pending', 'Preparing', 14, '2026-11-16 13:03:00'), (562, 'Preparing', 'Served', 14, '2026-11-16 13:21:00'), (562, 'Served', 'Closed', 17, '2026-11-16 13:47:00');
COMMIT;

-- order 563 | DineFlow Beşiktaş table 4 | 2026-11-16 13:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (563, 14, 12, NULL, '2026-11-16 13:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (563, 17, 1, NULL), (563, 12, 1, NULL), (563, 16, 2, NULL), (563, 3, 1, NULL), (563, 4, 1, NULL), (563, 2, 1, NULL), (563, 1, 1, NULL), (563, 7, 1, NULL), (563, 5, 1, NULL), (563, 28, 2, NULL), (563, 26, 2, NULL), (563, 29, 1, NULL), (563, 27, 1, NULL), (563, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 563;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 563;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 563;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 563;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 563;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (563, 18, 3330.00, 'Card', 'Completed', '2026-11-16 14:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 563;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (563, 'Pending', 'Preparing', 12, '2026-11-16 13:14:00'), (563, 'Preparing', 'Served', 12, '2026-11-16 13:32:00'), (563, 'Served', 'Closed', 18, '2026-11-16 14:32:00');
COMMIT;

-- order 565 | DineFlow Şişli table 1 | 2026-11-16 17:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (565, 20, 21, NULL, '2026-11-16 17:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (565, 17, 1, NULL), (565, 1, 1, NULL), (565, 4, 1, NULL), (565, 31, 1, NULL), (565, 28, 1, NULL), (565, 23, 1, NULL), (565, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 565;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 565;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 565;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 565;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 565;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (565, 25, 1285.00, 'Card', 'Completed', '2026-11-16 18:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 565;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (565, 'Pending', 'Preparing', 21, '2026-11-16 17:16:00'), (565, 'Preparing', 'Served', 21, '2026-11-16 17:46:00'), (565, 'Served', 'Closed', 25, '2026-11-16 18:48:00');
COMMIT;

-- order 559 | DineFlow Kadıköy table 6 | 2026-11-16 18:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (559, 6, 3, NULL, '2026-11-16 18:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (559, 12, 1, NULL), (559, 20, 2, NULL), (559, 10, 1, NULL), (559, 18, 1, NULL), (559, 19, 1, NULL), (559, 1, 2, NULL), (559, 3, 1, NULL), (559, 2, 3, NULL), (559, 7, 1, NULL), (559, 9, 1, NULL), (559, 6, 1, NULL), (559, 8, 1, NULL), (559, 26, 4, NULL), (559, 32, 1, NULL), (559, 29, 1, NULL), (559, 27, 1, NULL), (559, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 559;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 559;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 559;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 559;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 559;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (559, 10, 4850.00, 'Card', 'Completed', '2026-11-16 20:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 559;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (559, 'Pending', 'Preparing', 3, '2026-11-16 18:45:00'), (559, 'Preparing', 'Served', 3, '2026-11-16 19:12:00'), (559, 'Served', 'Closed', 10, '2026-11-16 20:01:00');
COMMIT;

-- order 560 | DineFlow Kadıköy table 3 | 2026-11-16 19:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (560, 3, 4, NULL, '2026-11-16 19:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (560, 17, 1, NULL), (560, 19, 1, NULL), (560, 20, 1, NULL), (560, 7, 1, NULL), (560, 9, 1, NULL), (560, 26, 3, NULL), (560, 27, 1, NULL), (560, 31, 1, NULL), (560, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 560;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 560;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 560;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 560;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 560;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (560, 9, 2185.00, 'Card', 'Completed', '2026-11-16 20:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 560;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (560, 'Pending', 'Preparing', 4, '2026-11-16 19:19:00'), (560, 'Preparing', 'Served', 4, '2026-11-16 19:37:00'), (560, 'Served', 'Closed', 9, '2026-11-16 20:11:00');
COMMIT;

-- order 561 | DineFlow Kadıköy table 3 | 2026-11-16 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (561, 3, 4, NULL, '2026-11-16 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (561, 21, 1, NULL), (561, 13, 2, NULL), (561, 31, 3, NULL), (561, 32, 1, NULL), (561, 30, 1, NULL), (561, 26, 1, NULL), (561, 23, 2, NULL), (561, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 561;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 561;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 561;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 561;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 561;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (561, 9, 2975.00, 'Card', 'Completed', '2026-11-16 21:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 561;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (561, 'Pending', 'Preparing', 4, '2026-11-16 20:47:00'), (561, 'Preparing', 'Served', 4, '2026-11-16 21:07:00'), (561, 'Served', 'Closed', 9, '2026-11-16 21:43:00');
COMMIT;

-- order 564 | DineFlow Beşiktaş table 3 | 2026-11-16 21:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (564, 13, 14, 21, '2026-11-16 21:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (564, 13, 1, NULL), (564, 20, 1, NULL), (564, 18, 1, NULL), (564, 21, 1, NULL), (564, 1, 1, NULL), (564, 28, 3, NULL), (564, 27, 1, NULL), (564, 26, 1, NULL), (564, 30, 1, NULL), (564, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 564;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 564;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 564;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 564;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 564;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (564, 18, 3030.00, 'Card', 'Completed', '2026-11-16 22:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 564;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (564, 'Pending', 'Preparing', 14, '2026-11-16 21:10:00'), (564, 'Preparing', 'Served', 14, '2026-11-16 21:26:00'), (564, 'Served', 'Closed', 18, '2026-11-16 22:09:00');
COMMIT;

-- order 566 | DineFlow Kadıköy table 1 | 2026-11-17 12:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (566, 1, 5, 4, '2026-11-17 12:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (566, 17, 1, NULL), (566, 13, 1, NULL), (566, 2, 1, NULL), (566, 28, 1, NULL), (566, 26, 2, NULL), (566, 31, 1, NULL), (566, 22, 1, NULL), (566, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 566;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 566;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 566;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 566;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 566;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (566, 10, 1805.00, 'Cash', 'Completed', '2026-11-17 14:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 566;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (566, 'Pending', 'Preparing', 5, '2026-11-17 12:50:00'), (566, 'Preparing', 'Served', 5, '2026-11-17 13:07:00'), (566, 'Served', 'Closed', 10, '2026-11-17 14:17:00');
COMMIT;

-- order 570 | DineFlow Şişli table 3 | 2026-11-17 14:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (570, 22, 21, NULL, '2026-11-17 14:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (570, 21, 2, NULL), (570, 20, 1, NULL), (570, 19, 1, NULL), (570, 2, 1, NULL), (570, 9, 1, NULL), (570, 5, 1, NULL), (570, 7, 1, NULL), (570, 28, 2, NULL), (570, 32, 2, NULL), (570, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 570;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 570;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 570;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 570;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 570;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (570, 25, 3830.00, 'Card', 'Completed', '2026-11-17 15:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 570;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (570, 'Pending', 'Preparing', 21, '2026-11-17 14:53:00'), (570, 'Preparing', 'Served', 21, '2026-11-17 15:16:00'), (570, 'Served', 'Closed', 25, '2026-11-17 15:59:00');
COMMIT;

-- order 571 | DineFlow Şişli table 3 | 2026-11-17 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (571, 22, 20, NULL, '2026-11-17 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (571, 19, 3, NULL), (571, 12, 1, NULL), (571, 27, 1, NULL), (571, 31, 3, NULL), (571, 32, 1, NULL), (571, 28, 2, NULL), (571, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 571;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 571;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 571;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 571;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 571;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (571, 25, 2055.00, 'Card', 'Completed', '2026-11-17 20:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 571;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (571, 'Pending', 'Preparing', 20, '2026-11-17 19:50:00'), (571, 'Preparing', 'Served', 20, '2026-11-17 20:11:00'), (571, 'Served', 'Closed', 25, '2026-11-17 20:43:00');
COMMIT;

-- order 567 | DineFlow Kadıköy table 3 | 2026-11-17 20:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (567, 3, 5, NULL, '2026-11-17 20:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (567, 10, 1, NULL), (567, 19, 1, NULL), (567, 4, 3, NULL), (567, 8, 2, NULL), (567, 28, 2, NULL), (567, 31, 1, NULL), (567, 26, 1, NULL), (567, 29, 1, NULL), (567, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 567;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 567;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 567;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 567;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 567;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (567, 9, 1037.00, 'Card', 'Completed', '2026-11-17 21:23:00'), (567, 9, 1038.00, 'Card', 'Completed', '2026-11-17 21:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 567;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (567, 'Pending', 'Preparing', 5, '2026-11-17 20:17:00'), (567, 'Preparing', 'Served', 5, '2026-11-17 20:29:00'), (567, 'Served', 'Closed', 9, '2026-11-17 21:25:00');
COMMIT;

-- order 569 | DineFlow Beşiktaş table 3 | 2026-11-17 21:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (569, 13, 13, 45, '2026-11-17 21:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (569, 21, 1, NULL), (569, 18, 1, NULL), (569, 20, 1, NULL), (569, 17, 1, NULL), (569, 5, 1, NULL), (569, 26, 1, NULL), (569, 32, 2, NULL), (569, 30, 1, NULL), (569, 28, 1, NULL), (569, 29, 2, NULL), (569, 27, 1, NULL), (569, 23, 1, NULL), (569, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 569;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 569;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 569;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 569;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 569;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (569, 18, 3470.00, 'Card', 'Completed', '2026-11-17 22:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 569;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (569, 'Pending', 'Preparing', 13, '2026-11-17 21:40:00'), (569, 'Preparing', 'Served', 13, '2026-11-17 22:00:00'), (569, 'Served', 'Closed', 18, '2026-11-17 23:00:00');
COMMIT;

-- order 568 | DineFlow Kadıköy table 6 | 2026-11-17 21:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (568, 6, 3, 30, '2026-11-17 21:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (568, 21, 2, NULL), (568, 10, 1, NULL), (568, 11, 1, NULL), (568, 12, 1, 'No tomatoes'), (568, 3, 1, NULL), (568, 1, 2, NULL), (568, 2, 2, NULL), (568, 28, 2, NULL), (568, 26, 4, NULL), (568, 32, 1, NULL), (568, 31, 2, NULL), (568, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 568;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 568;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 568;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 568;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 568;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (568, 9, 4110.00, 'Cash', 'Completed', '2026-11-17 23:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 568;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (568, 'Pending', 'Preparing', 3, '2026-11-17 22:02:00'), (568, 'Preparing', 'Served', 3, '2026-11-17 22:19:00'), (568, 'Served', 'Closed', 9, '2026-11-17 23:09:00');
COMMIT;

-- order 574 | DineFlow Şişli table 3 | 2026-11-18 18:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (574, 22, 22, NULL, '2026-11-18 18:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (574, 10, 1, NULL), (574, 19, 3, NULL), (574, 3, 1, NULL), (574, 5, 1, NULL), (574, 31, 3, NULL), (574, 32, 1, NULL), (574, 29, 1, NULL), (574, 28, 1, NULL), (574, 30, 1, NULL), (574, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 574;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 574;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 574;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 574;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 574;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (574, 25, 2695.00, 'Card', 'Completed', '2026-11-18 19:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 574;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (574, 'Pending', 'Preparing', 22, '2026-11-18 18:35:00'), (574, 'Preparing', 'Served', 22, '2026-11-18 18:53:00'), (574, 'Served', 'Closed', 25, '2026-11-18 19:39:00');
COMMIT;

-- order 573 | DineFlow Kadıköy table 1 | 2026-11-18 20:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (573, 1, 5, 30, '2026-11-18 20:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (573, 11, 1, NULL), (573, 1, 1, NULL), (573, 29, 1, NULL), (573, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 573;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 573;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 573;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 573;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 573;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (573, 9, 770.00, 'Card', 'Completed', '2026-11-18 21:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 573;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (573, 'Pending', 'Preparing', 5, '2026-11-18 20:20:00'), (573, 'Preparing', 'Served', 5, '2026-11-18 20:38:00'), (573, 'Served', 'Closed', 9, '2026-11-18 21:05:00');
COMMIT;

-- order 572 | DineFlow Kadıköy table 3 | 2026-11-18 20:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (572, 3, 2, NULL, '2026-11-18 20:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (572, 16, 1, NULL), (572, 19, 1, 'Well done'), (572, 20, 1, NULL), (572, 3, 1, NULL), (572, 1, 2, NULL), (572, 6, 1, NULL), (572, 26, 2, NULL), (572, 30, 1, NULL), (572, 28, 1, NULL), (572, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 572;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 572;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 572;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 572;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 572;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (572, 9, 1230.00, 'Card', 'Completed', '2026-11-18 21:37:00'), (572, 9, 1230.00, 'Card', 'Completed', '2026-11-18 21:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 572;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (572, 'Pending', 'Preparing', 2, '2026-11-18 20:29:00'), (572, 'Preparing', 'Served', 2, '2026-11-18 20:52:00'), (572, 'Served', 'Closed', 9, '2026-11-18 21:39:00');
COMMIT;

-- order 575 | DineFlow Kadıköy table 1 | 2026-11-19 17:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (575, 1, 3, NULL, '2026-11-19 17:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (575, 20, 1, NULL), (575, 13, 1, NULL), (575, 7, 1, NULL), (575, 29, 1, NULL), (575, 27, 1, NULL), (575, 26, 1, NULL), (575, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 575;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 575;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 575;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 575;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 575;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (575, 9, 1660.00, 'Card', 'Completed', '2026-11-19 18:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 575;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (575, 'Pending', 'Preparing', 3, '2026-11-19 17:36:00'), (575, 'Preparing', 'Served', 3, '2026-11-19 17:55:00'), (575, 'Served', 'Closed', 9, '2026-11-19 18:51:00');
COMMIT;

-- order 580 | DineFlow Şişli table 3 | 2026-11-19 18:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (580, 22, 21, NULL, '2026-11-19 18:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (580, 21, 1, NULL), (580, 16, 1, NULL), (580, 10, 1, NULL), (580, 1, 1, NULL), (580, 7, 1, NULL), (580, 28, 1, NULL), (580, 30, 2, NULL), (580, 32, 1, NULL), (580, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 580;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 580;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 580;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 580;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 580;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (580, 25, 2740.00, 'Card', 'Completed', '2026-11-19 19:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 580;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (580, 'Pending', 'Preparing', 21, '2026-11-19 18:05:00'), (580, 'Preparing', 'Served', 21, '2026-11-19 18:21:00'), (580, 'Served', 'Closed', 25, '2026-11-19 19:31:00');
COMMIT;

-- order 576 | DineFlow Kadıköy table 2 | 2026-11-19 18:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (576, 2, 4, 33, '2026-11-19 18:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (576, 21, 1, NULL), (576, 4, 1, NULL), (576, 6, 1, NULL), (576, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 576;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 576;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 576;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 576;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 576;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (576, 9, 1140.00, 'Cash', 'Completed', '2026-11-19 19:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 576;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (576, 'Pending', 'Preparing', 4, '2026-11-19 18:15:00'), (576, 'Preparing', 'Served', 4, '2026-11-19 18:34:00'), (576, 'Served', 'Closed', 9, '2026-11-19 19:34:00');
COMMIT;

-- order 577 | DineFlow Beşiktaş table 6 | 2026-11-19 18:28 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (577, 16, 12, NULL, '2026-11-19 18:28:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (577, 17, 1, NULL), (577, 19, 1, NULL), (577, 12, 1, 'Extra spicy'), (577, 18, 1, 'Sauce on the side'), (577, 16, 1, NULL), (577, 9, 1, NULL), (577, 29, 1, NULL), (577, 32, 1, NULL), (577, 26, 1, NULL), (577, 27, 1, NULL), (577, 28, 1, NULL), (577, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 577;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (577, 'Pending', 'Cancelled', 12, '2026-11-19 18:32:00');
COMMIT;

-- order 578 | DineFlow Beşiktaş table 3 | 2026-11-19 19:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (578, 13, 13, NULL, '2026-11-19 19:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (578, 11, 1, NULL), (578, 12, 1, NULL), (578, 13, 1, NULL), (578, 4, 2, NULL), (578, 8, 1, NULL), (578, 7, 1, NULL), (578, 31, 2, NULL), (578, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 578;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 578;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 578;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 578;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 578;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (578, 18, 706.00, 'Cash', 'Completed', '2026-11-19 20:54:00'), (578, 18, 706.00, 'Cash', 'Completed', '2026-11-19 20:55:00'), (578, 18, 708.00, 'Cash', 'Completed', '2026-11-19 20:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 578;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (578, 'Pending', 'Preparing', 13, '2026-11-19 19:29:00'), (578, 'Preparing', 'Served', 13, '2026-11-19 19:57:00'), (578, 'Served', 'Closed', 18, '2026-11-19 20:57:00');
COMMIT;

-- order 581 | DineFlow Şişli table 1 | 2026-11-19 21:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (581, 20, 21, 36, '2026-11-19 21:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (581, 12, 1, NULL), (581, 16, 1, NULL), (581, 26, 2, NULL), (581, 30, 1, NULL), (581, 27, 1, NULL), (581, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 581;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 581;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 581;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 581;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 581;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (581, 25, 1430.00, 'Card', 'Completed', '2026-11-19 22:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 581;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (581, 'Pending', 'Preparing', 21, '2026-11-19 21:26:00'), (581, 'Preparing', 'Served', 21, '2026-11-19 21:47:00'), (581, 'Served', 'Closed', 25, '2026-11-19 22:48:00');
COMMIT;

-- order 579 | DineFlow Beşiktaş table 1 | 2026-11-19 21:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (579, 11, 14, NULL, '2026-11-19 21:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (579, 18, 1, NULL), (579, 17, 1, NULL), (579, 6, 1, NULL), (579, 5, 1, NULL), (579, 28, 1, NULL), (579, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 579;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 579;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 579;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 579;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 579;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (579, 17, 785.00, 'Cash', 'Completed', '2026-11-19 22:31:00'), (579, 17, 785.00, 'Card', 'Completed', '2026-11-19 22:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 579;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (579, 'Pending', 'Preparing', 14, '2026-11-19 21:45:00'), (579, 'Preparing', 'Served', 14, '2026-11-19 21:59:00'), (579, 'Served', 'Closed', 17, '2026-11-19 22:33:00');
COMMIT;

-- EVENT 2026-11-20: waiter Hakan Kılıç leaves; history is kept (BR-02)
UPDATE Staff SET IsActive = FALSE WHERE StaffID = 2;
COMMIT;

-- order 583 | DineFlow Kadıköy table 3 | 2026-11-20 13:33
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (583, 3, 3, NULL, '2026-11-20 13:33:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (583, 20, 1, NULL), (583, 12, 1, NULL), (583, 14, 1, NULL), (583, 4, 3, NULL), (583, 8, 2, NULL), (583, 28, 1, NULL), (583, 27, 1, NULL), (583, 26, 1, NULL), (583, 29, 1, NULL), (583, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 583;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 583;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 583;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 583;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 583;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (583, 9, 2235.00, 'Card', 'Completed', '2026-11-20 14:43:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 583;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (583, 'Pending', 'Preparing', 3, '2026-11-20 13:37:00'), (583, 'Preparing', 'Served', 3, '2026-11-20 14:01:00'), (583, 'Served', 'Closed', 9, '2026-11-20 14:44:00');
COMMIT;

-- order 589 | DineFlow Şişli table 1 | 2026-11-20 13:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (589, 20, 22, 23, '2026-11-20 13:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (589, 12, 1, NULL), (589, 1, 1, NULL), (589, 4, 1, NULL), (589, 31, 1, NULL), (589, 28, 1, NULL), (589, 32, 1, NULL), (589, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 589;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 589;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 589;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 589;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 589;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (589, 25, 895.00, 'Cash', 'Completed', '2026-11-20 15:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 589;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (589, 'Pending', 'Preparing', 22, '2026-11-20 13:52:00'), (589, 'Preparing', 'Served', 22, '2026-11-20 14:18:00'), (589, 'Served', 'Closed', 25, '2026-11-20 15:18:00');
COMMIT;

-- order 582 | DineFlow Kadıköy table 1 | 2026-11-20 13:52
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (582, 1, 3, 40, '2026-11-20 13:52:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (582, 12, 1, NULL), (582, 1, 1, NULL), (582, 6, 1, NULL), (582, 26, 1, NULL), (582, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 582;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 582;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 582;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 582;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 582;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (582, 9, 430.00, 'Card', 'Completed', '2026-11-20 15:04:00'), (582, 9, 430.00, 'Cash', 'Completed', '2026-11-20 15:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 582;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (582, 'Pending', 'Preparing', 3, '2026-11-20 13:55:00'), (582, 'Preparing', 'Served', 3, '2026-11-20 14:25:00'), (582, 'Served', 'Closed', 9, '2026-11-20 15:06:00');
COMMIT;

-- order 588 | DineFlow Beşiktaş table 1 | 2026-11-20 15:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (588, 11, 13, NULL, '2026-11-20 15:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (588, 13, 1, NULL), (588, 4, 1, NULL), (588, 26, 2, NULL), (588, 29, 1, NULL), (588, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 588;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 588;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 588;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 588;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 588;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (588, 18, 910.00, 'Card', 'Completed', '2026-11-20 16:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 588;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (588, 'Pending', 'Preparing', 13, '2026-11-20 15:15:00'), (588, 'Preparing', 'Served', 13, '2026-11-20 15:40:00'), (588, 'Served', 'Closed', 18, '2026-11-20 16:43:00');
COMMIT;

-- order 584 | DineFlow Kadıköy table 1 | 2026-11-20 17:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (584, 1, 5, NULL, '2026-11-20 17:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (584, 21, 1, 'No onions'), (584, 20, 1, NULL), (584, 8, 1, NULL), (584, 9, 1, NULL), (584, 26, 1, NULL), (584, 27, 1, NULL), (584, 32, 1, NULL), (584, 29, 1, NULL), (584, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 584;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 584;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 584;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 584;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 584;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (584, 10, 2310.00, 'Card', 'Completed', '2026-11-20 18:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 584;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (584, 'Pending', 'Preparing', 5, '2026-11-20 17:30:00'), (584, 'Preparing', 'Served', 5, '2026-11-20 17:50:00'), (584, 'Served', 'Closed', 10, '2026-11-20 18:58:00');
COMMIT;

-- order 585 | DineFlow Kadıköy table 3 | 2026-11-20 19:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (585, 3, 3, 35, '2026-11-20 19:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (585, 16, 1, NULL), (585, 20, 2, NULL), (585, 2, 2, NULL), (585, 4, 2, NULL), (585, 6, 2, NULL), (585, 30, 1, NULL), (585, 29, 1, NULL), (585, 26, 2, NULL), (585, 28, 1, NULL), (585, 23, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 585;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 585;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 585;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 585;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 585;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (585, 10, 3290.00, 'Cash', 'Completed', '2026-11-20 20:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 585;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (585, 'Pending', 'Preparing', 3, '2026-11-20 19:23:00'), (585, 'Preparing', 'Served', 3, '2026-11-20 19:54:00'), (585, 'Served', 'Closed', 10, '2026-11-20 20:51:00');
COMMIT;

-- order 586 | DineFlow Kadıköy table 1 | 2026-11-20 20:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (586, 1, 3, 10, '2026-11-20 20:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (586, 19, 1, NULL), (586, 11, 1, NULL), (586, 1, 2, NULL), (586, 7, 1, NULL), (586, 8, 1, NULL), (586, 29, 2, NULL), (586, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 586;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 586;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 586;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 586;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 586;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (586, 9, 1670.00, 'Card', 'Completed', '2026-11-20 21:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 586;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (586, 'Pending', 'Preparing', 3, '2026-11-20 20:18:00'), (586, 'Preparing', 'Served', 3, '2026-11-20 20:40:00'), (586, 'Served', 'Closed', 9, '2026-11-20 21:29:00');
COMMIT;

-- order 591 | DineFlow Şişli table 3 | 2026-11-20 20:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (591, 22, 21, 25, '2026-11-20 20:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (591, 20, 1, NULL), (591, 13, 1, NULL), (591, 10, 1, NULL), (591, 12, 1, NULL), (591, 1, 2, NULL), (591, 9, 1, NULL), (591, 32, 1, NULL), (591, 26, 5, NULL), (591, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 591;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 591;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 591;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 591;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 591;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (591, 25, 2950.00, 'Card', 'Completed', '2026-11-20 21:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 591;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (591, 'Pending', 'Preparing', 21, '2026-11-20 20:40:00'), (591, 'Preparing', 'Served', 21, '2026-11-20 21:01:00'), (591, 'Served', 'Closed', 25, '2026-11-20 21:53:00');
COMMIT;

-- order 590 | DineFlow Şişli table 6 | 2026-11-20 20:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (590, 25, 22, 13, '2026-11-20 20:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (590, 18, 1, NULL), (590, 14, 1, NULL), (590, 19, 1, NULL), (590, 13, 1, NULL), (590, 3, 1, NULL), (590, 2, 1, NULL), (590, 1, 2, NULL), (590, 7, 1, NULL), (590, 26, 1, NULL), (590, 28, 4, NULL), (590, 27, 1, NULL), (590, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 590;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 590;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 590;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 590;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 590;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (590, 25, 3150.00, 'Card', 'Failed', '2026-11-20 21:52:00'), (590, 25, 3150.00, 'Cash', 'Completed', '2026-11-20 21:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 590;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (590, 'Pending', 'Preparing', 22, '2026-11-20 20:59:00'), (590, 'Preparing', 'Served', 22, '2026-11-20 21:24:00'), (590, 'Served', 'Closed', 25, '2026-11-20 21:54:00');
COMMIT;

-- order 587 | DineFlow Kadıköy table 6 | 2026-11-20 21:21
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (587, 6, 4, 10, '2026-11-20 21:21:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (587, 13, 1, NULL), (587, 11, 1, NULL), (587, 21, 1, NULL), (587, 20, 1, NULL), (587, 16, 1, NULL), (587, 12, 1, NULL), (587, 2, 1, NULL), (587, 1, 2, NULL), (587, 3, 1, NULL), (587, 9, 1, NULL), (587, 5, 1, NULL), (587, 27, 4, NULL), (587, 26, 1, NULL), (587, 31, 3, NULL), (587, 30, 1, NULL), (587, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 587;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 587;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 587;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 587;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 587;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (587, 9, 4685.00, 'Cash', 'Completed', '2026-11-20 22:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 587;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (587, 'Pending', 'Preparing', 4, '2026-11-20 21:24:00'), (587, 'Preparing', 'Served', 4, '2026-11-20 21:51:00'), (587, 'Served', 'Closed', 9, '2026-11-20 22:51:00');
COMMIT;

-- order 600 | DineFlow Şişli table 3 | 2026-11-21 11:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (600, 22, 22, NULL, '2026-11-21 11:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (600, 16, 1, NULL), (600, 18, 1, NULL), (600, 19, 1, NULL), (600, 8, 1, NULL), (600, 9, 1, NULL), (600, 27, 1, NULL), (600, 26, 1, NULL), (600, 32, 1, NULL), (600, 31, 2, NULL), (600, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 600;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 600;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 600;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 600;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 600;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (600, 25, 1100.00, 'Card', 'Completed', '2026-11-21 12:38:00'), (600, 25, 1100.00, 'Cash', 'Completed', '2026-11-21 12:39:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 600;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (600, 'Pending', 'Preparing', 22, '2026-11-21 11:38:00'), (600, 'Preparing', 'Served', 22, '2026-11-21 11:59:00'), (600, 'Served', 'Closed', 25, '2026-11-21 12:40:00');
COMMIT;

-- order 592 | DineFlow Kadıköy table 1 | 2026-11-21 14:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (592, 1, 3, NULL, '2026-11-21 14:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (592, 16, 1, 'Extra spicy'), (592, 1, 1, NULL), (592, 26, 1, NULL), (592, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 592;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 592;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 592;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 592;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 592;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (592, 10, 770.00, 'Card', 'Completed', '2026-11-21 16:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 592;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (592, 'Pending', 'Preparing', 3, '2026-11-21 14:54:00'), (592, 'Preparing', 'Served', 3, '2026-11-21 15:09:00'), (592, 'Served', 'Closed', 10, '2026-11-21 16:14:00');
COMMIT;

-- order 594 | DineFlow Kadıköy table 6 | 2026-11-21 18:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (594, 6, 4, NULL, '2026-11-21 18:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (594, 18, 1, NULL), (594, 19, 1, NULL), (594, 20, 1, NULL), (594, 13, 1, NULL), (594, 6, 1, NULL), (594, 9, 1, NULL), (594, 28, 4, NULL), (594, 30, 1, NULL), (594, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 594;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 594;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 594;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 594;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 594;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (594, 9, 2690.00, 'Card', 'Completed', '2026-11-21 19:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 594;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (594, 'Pending', 'Preparing', 4, '2026-11-21 18:19:00'), (594, 'Preparing', 'Served', 4, '2026-11-21 18:37:00'), (594, 'Served', 'Closed', 9, '2026-11-21 19:11:00');
COMMIT;

-- order 593 | DineFlow Kadıköy table 3 | 2026-11-21 18:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (593, 3, 3, NULL, '2026-11-21 18:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (593, 12, 1, NULL), (593, 21, 1, NULL), (593, 32, 1, NULL), (593, 27, 1, NULL), (593, 28, 1, NULL), (593, 31, 2, NULL), (593, 26, 1, NULL), (593, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 593;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 593;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 593;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 593;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 593;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (593, 10, 1720.00, 'Cash', 'Completed', '2026-11-21 19:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 593;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (593, 'Pending', 'Preparing', 3, '2026-11-21 19:02:00'), (593, 'Preparing', 'Served', 3, '2026-11-21 19:27:00'), (593, 'Served', 'Closed', 10, '2026-11-21 20:00:00');
COMMIT;

-- order 597 | DineFlow Beşiktaş table 3 | 2026-11-21 20:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (597, 13, 13, NULL, '2026-11-21 20:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (597, 13, 1, NULL), (597, 16, 1, NULL), (597, 20, 1, NULL), (597, 3, 1, NULL), (597, 5, 1, NULL), (597, 31, 1, NULL), (597, 28, 3, NULL), (597, 26, 2, NULL), (597, 22, 1, NULL), (597, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 597;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 597;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 597;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 597;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 597;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (597, 18, 2655.00, 'Card', 'Completed', '2026-11-21 21:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 597;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (597, 'Pending', 'Preparing', 13, '2026-11-21 20:28:00'), (597, 'Preparing', 'Served', 13, '2026-11-21 20:45:00'), (597, 'Served', 'Closed', 18, '2026-11-21 21:11:00');
COMMIT;

-- order 599 | DineFlow Beşiktaş table 8 | 2026-11-21 20:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (599, 18, 12, NULL, '2026-11-21 20:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (599, 14, 1, NULL), (599, 15, 1, NULL), (599, 4, 1, NULL), (599, 5, 1, NULL), (599, 26, 2, NULL), (599, 29, 1, NULL), (599, 28, 1, NULL), (599, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 599;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 599;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 599;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 599;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 599;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (599, 17, 1720.00, 'Card', 'Failed', '2026-11-21 21:20:00'), (599, 17, 1720.00, 'Cash', 'Completed', '2026-11-21 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 599;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (599, 'Pending', 'Preparing', 12, '2026-11-21 20:28:00'), (599, 'Preparing', 'Served', 12, '2026-11-21 20:49:00'), (599, 'Served', 'Closed', 17, '2026-11-21 21:22:00');
COMMIT;

-- order 596 | DineFlow Beşiktaş table 1 | 2026-11-21 20:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (596, 11, 12, NULL, '2026-11-21 20:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (596, 10, 1, NULL), (596, 26, 1, NULL), (596, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 596;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 596;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 596;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 596;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 596;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (596, 18, 650.00, 'Card', 'Failed', '2026-11-21 21:41:00'), (596, 18, 650.00, 'Cash', 'Completed', '2026-11-21 21:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 596;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (596, 'Pending', 'Preparing', 12, '2026-11-21 20:41:00'), (596, 'Preparing', 'Served', 12, '2026-11-21 21:08:00'), (596, 'Served', 'Closed', 18, '2026-11-21 21:43:00');
COMMIT;

-- order 598 | DineFlow Beşiktaş table 2 | 2026-11-21 20:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (598, 12, 13, 19, '2026-11-21 20:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (598, 20, 1, NULL), (598, 17, 1, 'Extra spicy'), (598, 1, 1, NULL), (598, 2, 1, NULL), (598, 5, 1, NULL), (598, 7, 1, NULL), (598, 28, 1, NULL), (598, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 598;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 598;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 598;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 598;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 598;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (598, 17, 1680.00, 'Cash', 'Completed', '2026-11-21 22:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 598;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (598, 'Pending', 'Preparing', 13, '2026-11-21 20:50:00'), (598, 'Preparing', 'Served', 13, '2026-11-21 21:10:00'), (598, 'Served', 'Closed', 17, '2026-11-21 22:19:00');
COMMIT;

-- order 595 | DineFlow Kadıköy table 3 | 2026-11-21 22:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (595, 3, 3, NULL, '2026-11-21 22:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (595, 16, 1, NULL), (595, 12, 1, NULL), (595, 11, 1, NULL), (595, 19, 1, NULL), (595, 7, 1, NULL), (595, 6, 1, NULL), (595, 9, 1, NULL), (595, 31, 2, NULL), (595, 32, 1, NULL), (595, 26, 4, NULL), (595, 30, 1, NULL), (595, 23, 2, NULL), (595, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 595;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 595;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 595;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 595;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 595;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (595, 10, 3290.00, 'Card', 'Completed', '2026-11-21 23:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 595;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (595, 'Pending', 'Preparing', 3, '2026-11-21 22:57:00'), (595, 'Preparing', 'Served', 3, '2026-11-21 23:18:00'), (595, 'Served', 'Closed', 10, '2026-11-21 23:49:00');
COMMIT;

-- order 601 | DineFlow Kadıköy table 1 | 2026-11-22 12:20
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (601, 1, 3, 27, '2026-11-22 12:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (601, 20, 1, NULL), (601, 7, 1, NULL), (601, 5, 1, NULL), (601, 26, 1, NULL), (601, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 601;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 601;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 601;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 601;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 601;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (601, 10, 1000.00, 'Card', 'Completed', '2026-11-22 13:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 601;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (601, 'Pending', 'Preparing', 3, '2026-11-22 12:24:00'), (601, 'Preparing', 'Served', 3, '2026-11-22 12:36:00'), (601, 'Served', 'Closed', 10, '2026-11-22 13:27:00');
COMMIT;

-- order 608 | DineFlow Şişli table 3 | 2026-11-22 13:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (608, 22, 22, NULL, '2026-11-22 13:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (608, 13, 2, NULL), (608, 20, 1, NULL), (608, 15, 1, 'Sauce on the side'), (608, 31, 2, NULL), (608, 26, 3, NULL), (608, 32, 3, NULL), (608, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 608;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 608;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 608;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 608;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 608;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (608, 25, 2600.00, 'Card', 'Completed', '2026-11-22 14:35:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 608;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (608, 'Pending', 'Preparing', 22, '2026-11-22 13:31:00'), (608, 'Preparing', 'Served', 22, '2026-11-22 13:53:00'), (608, 'Served', 'Closed', 25, '2026-11-22 14:36:00');
COMMIT;

-- order 602 | DineFlow Kadıköy table 6 | 2026-11-22 13:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (602, 6, 3, NULL, '2026-11-22 13:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (602, 20, 1, NULL), (602, 19, 1, NULL), (602, 17, 1, 'No tomatoes'), (602, 18, 1, NULL), (602, 16, 1, NULL), (602, 21, 1, NULL), (602, 6, 2, NULL), (602, 9, 1, NULL), (602, 26, 5, NULL), (602, 31, 3, NULL), (602, 28, 2, NULL), (602, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 602;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 602;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 602;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 602;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 602;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (602, 9, 2092.00, 'Card', 'Completed', '2026-11-22 14:55:00'), (602, 9, 2093.00, 'Card', 'Completed', '2026-11-22 14:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 602;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (602, 'Pending', 'Preparing', 3, '2026-11-22 13:48:00'), (602, 'Preparing', 'Served', 3, '2026-11-22 14:07:00'), (602, 'Served', 'Closed', 9, '2026-11-22 14:57:00');
COMMIT;

-- order 605 | DineFlow Beşiktaş table 1 | 2026-11-22 16:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (605, 11, 13, NULL, '2026-11-22 16:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (605, 20, 1, NULL), (605, 2, 1, NULL), (605, 6, 1, NULL), (605, 26, 2, NULL), (605, 30, 1, NULL), (605, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 605;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 605;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 605;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 605;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 605;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (605, 18, 1150.00, 'Other', 'Completed', '2026-11-22 17:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 605;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (605, 'Pending', 'Preparing', 13, '2026-11-22 16:20:00'), (605, 'Preparing', 'Served', 13, '2026-11-22 16:35:00'), (605, 'Served', 'Closed', 18, '2026-11-22 17:01:00');
COMMIT;

-- order 609 | DineFlow Şişli table 3 | 2026-11-22 17:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (609, 22, 21, NULL, '2026-11-22 17:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (609, 12, 1, NULL), (609, 13, 1, NULL), (609, 18, 1, NULL), (609, 2, 1, NULL), (609, 4, 1, NULL), (609, 31, 1, NULL), (609, 29, 1, NULL), (609, 26, 1, NULL), (609, 28, 1, NULL), (609, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 609;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 609;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 609;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 609;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 609;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (609, 25, 2545.00, 'Cash', 'Completed', '2026-11-22 18:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 609;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (609, 'Pending', 'Preparing', 21, '2026-11-22 17:23:00'), (609, 'Preparing', 'Served', 21, '2026-11-22 17:40:00'), (609, 'Served', 'Closed', 25, '2026-11-22 18:22:00');
COMMIT;

-- order 606 | DineFlow Beşiktaş table 1 | 2026-11-22 18:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (606, 11, 13, NULL, '2026-11-22 18:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (606, 12, 1, NULL), (606, 6, 1, NULL), (606, 9, 1, NULL), (606, 30, 1, NULL), (606, 26, 1, NULL), (606, 31, 1, NULL), (606, 28, 1, NULL), (606, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 606;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 606;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 606;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 606;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 606;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (606, 18, 1105.00, 'Card', 'Failed', '2026-11-22 20:08:00'), (606, 18, 1105.00, 'Cash', 'Completed', '2026-11-22 20:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 606;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (606, 'Pending', 'Preparing', 13, '2026-11-22 18:39:00'), (606, 'Preparing', 'Served', 13, '2026-11-22 19:07:00'), (606, 'Served', 'Closed', 18, '2026-11-22 20:10:00');
COMMIT;

-- order 607 | DineFlow Beşiktaş table 2 | 2026-11-22 19:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (607, 12, 14, NULL, '2026-11-22 19:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (607, 15, 1, NULL), (607, 21, 1, NULL), (607, 4, 1, NULL), (607, 9, 1, NULL), (607, 29, 2, NULL), (607, 24, 1, NULL), (607, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 607;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 607;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 607;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 607;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 607;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (607, 18, 1970.00, 'Card', 'Completed', '2026-11-22 21:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 607;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (607, 'Pending', 'Preparing', 14, '2026-11-22 19:52:00'), (607, 'Preparing', 'Served', 14, '2026-11-22 20:09:00'), (607, 'Served', 'Closed', 18, '2026-11-22 21:18:00');
COMMIT;

-- order 604 | DineFlow Kadıköy table 1 | 2026-11-22 20:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (604, 1, 3, NULL, '2026-11-22 20:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (604, 17, 1, 'Extra spicy'), (604, 14, 1, NULL), (604, 1, 2, NULL), (604, 6, 1, NULL), (604, 31, 2, NULL), (604, 28, 1, NULL), (604, 26, 1, NULL), (604, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 604;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 604;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 604;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 604;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 604;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (604, 9, 1910.00, 'Card', 'Completed', '2026-11-22 21:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 604;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (604, 'Pending', 'Preparing', 3, '2026-11-22 20:29:00'), (604, 'Preparing', 'Served', 3, '2026-11-22 20:51:00'), (604, 'Served', 'Closed', 9, '2026-11-22 21:18:00');
COMMIT;

-- order 603 | DineFlow Kadıköy table 3 | 2026-11-22 20:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (603, 3, 5, 45, '2026-11-22 20:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (603, 16, 1, NULL), (603, 19, 1, NULL), (603, 14, 2, NULL), (603, 2, 1, NULL), (603, 32, 1, NULL), (603, 26, 1, NULL), (603, 30, 2, NULL), (603, 28, 1, NULL), (603, 22, 2, NULL), (603, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 603;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 603;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 603;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 603;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 603;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (603, 9, 2890.00, 'Cash', 'Completed', '2026-11-22 21:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 603;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (603, 'Pending', 'Preparing', 5, '2026-11-22 20:48:00'), (603, 'Preparing', 'Served', 5, '2026-11-22 21:18:00'), (603, 'Served', 'Closed', 9, '2026-11-22 21:49:00');
COMMIT;

-- order 610 | DineFlow Şişli table 6 | 2026-11-22 20:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (610, 25, 22, 13, '2026-11-22 20:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (610, 14, 1, NULL), (610, 15, 1, NULL), (610, 19, 2, NULL), (610, 13, 1, NULL), (610, 16, 1, NULL), (610, 3, 1, NULL), (610, 1, 1, NULL), (610, 5, 1, NULL), (610, 8, 2, NULL), (610, 26, 2, NULL), (610, 31, 1, NULL), (610, 28, 3, NULL), (610, 29, 1, NULL), (610, 27, 1, NULL), (610, 22, 1, NULL), (610, 23, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 610;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 610;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 610;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 610;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 610;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (610, 25, 2432.00, 'Card', 'Completed', '2026-11-22 22:07:00'), (610, 25, 2433.00, 'Card', 'Completed', '2026-11-22 22:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 610;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (610, 'Pending', 'Preparing', 22, '2026-11-22 20:51:00'), (610, 'Preparing', 'Served', 22, '2026-11-22 21:10:00'), (610, 'Served', 'Closed', 25, '2026-11-22 22:09:00');
COMMIT;

-- order 612 | DineFlow Beşiktaş table 6 | 2026-11-23 12:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (612, 16, 14, NULL, '2026-11-23 12:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (612, 12, 1, NULL), (612, 15, 1, NULL), (612, 11, 2, NULL), (612, 26, 2, NULL), (612, 27, 3, NULL), (612, 28, 2, NULL), (612, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 612;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 612;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 612;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 612;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 612;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (612, 18, 2130.00, 'Card', 'Completed', '2026-11-23 13:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 612;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (612, 'Pending', 'Preparing', 14, '2026-11-23 12:08:00'), (612, 'Preparing', 'Served', 14, '2026-11-23 12:23:00'), (612, 'Served', 'Closed', 18, '2026-11-23 13:29:00');
COMMIT;

-- order 611 | DineFlow Kadıköy table 1 | 2026-11-23 12:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (611, 1, 3, 29, '2026-11-23 12:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (611, 21, 1, 'Extra spicy'), (611, 26, 1, NULL), (611, 32, 1, NULL), (611, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 611;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 611;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 611;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 611;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 611;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (611, 10, 940.00, 'Cash', 'Completed', '2026-11-23 13:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 611;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (611, 'Pending', 'Preparing', 3, '2026-11-23 12:18:00'), (611, 'Preparing', 'Served', 3, '2026-11-23 12:49:00'), (611, 'Served', 'Closed', 10, '2026-11-23 13:35:00');
COMMIT;

-- order 615 | DineFlow Şişli table 6 | 2026-11-23 13:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (615, 25, 20, 16, '2026-11-23 13:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (615, 19, 1, NULL), (615, 16, 2, NULL), (615, 13, 1, NULL), (615, 17, 1, NULL), (615, 12, 1, NULL), (615, 3, 1, NULL), (615, 1, 2, NULL), (615, 4, 2, NULL), (615, 2, 1, NULL), (615, 30, 1, NULL), (615, 28, 2, NULL), (615, 32, 2, NULL), (615, 26, 2, NULL), (615, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 615;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 615;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 615;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 615;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 615;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (615, 25, 4450.00, 'Card', 'Failed', '2026-11-23 15:09:00'), (615, 25, 4450.00, 'Cash', 'Completed', '2026-11-23 15:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 615;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (615, 'Pending', 'Preparing', 20, '2026-11-23 13:51:00'), (615, 'Preparing', 'Served', 20, '2026-11-23 14:09:00'), (615, 'Served', 'Closed', 25, '2026-11-23 15:11:00');
COMMIT;

-- order 616 | DineFlow Şişli table 1 | 2026-11-23 17:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (616, 20, 20, 5, '2026-11-23 17:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (616, 13, 1, NULL), (616, 11, 1, NULL), (616, 1, 1, NULL), (616, 8, 1, NULL), (616, 27, 2, NULL), (616, 22, 1, NULL), (616, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 616;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 616;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 616;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 616;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 616;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (616, 25, 1900.00, 'Card', 'Completed', '2026-11-23 18:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 616;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (616, 'Pending', 'Preparing', 20, '2026-11-23 17:16:00'), (616, 'Preparing', 'Served', 20, '2026-11-23 17:41:00'), (616, 'Served', 'Closed', 25, '2026-11-23 18:32:00');
COMMIT;

-- order 613 | DineFlow Beşiktaş table 6 | 2026-11-23 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (613, 16, 13, 9, '2026-11-23 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (613, 17, 1, NULL), (613, 16, 1, NULL), (613, 20, 1, NULL), (613, 15, 2, NULL), (613, 3, 1, NULL), (613, 7, 2, NULL), (613, 5, 1, NULL), (613, 28, 1, NULL), (613, 26, 2, NULL), (613, 31, 2, NULL), (613, 30, 1, NULL), (613, 23, 2, NULL), (613, 24, 1, NULL), (613, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 613;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 613;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 613;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 613;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 613;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (613, 18, 4340.00, 'Card', 'Completed', '2026-11-23 19:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 613;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (613, 'Pending', 'Preparing', 13, '2026-11-23 18:56:00'), (613, 'Preparing', 'Served', 13, '2026-11-23 19:23:00'), (613, 'Served', 'Closed', 18, '2026-11-23 19:50:00');
COMMIT;

-- order 617 | DineFlow Şişli table 3 | 2026-11-23 20:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (617, 22, 20, NULL, '2026-11-23 20:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (617, 17, 1, NULL), (617, 12, 1, NULL), (617, 19, 1, NULL), (617, 16, 1, NULL), (617, 4, 1, NULL), (617, 2, 2, NULL), (617, 5, 1, NULL), (617, 28, 1, NULL), (617, 32, 1, NULL), (617, 27, 1, NULL), (617, 30, 1, NULL), (617, 26, 1, NULL), (617, 31, 1, NULL), (617, 22, 1, NULL), (617, 24, 1, NULL), (617, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 617;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 617;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 617;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 617;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 617;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (617, 25, 3725.00, 'Card', 'Completed', '2026-11-23 22:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 617;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (617, 'Pending', 'Preparing', 20, '2026-11-23 20:31:00'), (617, 'Preparing', 'Served', 20, '2026-11-23 20:59:00'), (617, 'Served', 'Closed', 25, '2026-11-23 22:02:00');
COMMIT;

-- order 614 | DineFlow Beşiktaş table 1 | 2026-11-23 20:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (614, 11, 12, 10, '2026-11-23 20:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (614, 15, 1, NULL), (614, 20, 1, NULL), (614, 3, 1, NULL), (614, 8, 2, NULL), (614, 29, 2, NULL), (614, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 614;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 614;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 614;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 614;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 614;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (614, 18, 750.00, 'Card', 'Completed', '2026-11-23 22:09:00'), (614, 18, 750.00, 'Cash', 'Completed', '2026-11-23 22:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 614;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (614, 'Pending', 'Preparing', 12, '2026-11-23 20:45:00'), (614, 'Preparing', 'Served', 12, '2026-11-23 21:01:00'), (614, 'Served', 'Closed', 18, '2026-11-23 22:11:00');
COMMIT;

-- order 625 | DineFlow Şişli table 3 | 2026-11-24 12:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (625, 22, 22, 17, '2026-11-24 12:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (625, 17, 1, NULL), (625, 14, 2, NULL), (625, 4, 1, NULL), (625, 9, 1, NULL), (625, 7, 1, NULL), (625, 31, 2, NULL), (625, 26, 1, NULL), (625, 29, 1, NULL), (625, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 625;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 625;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 625;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 625;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 625;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (625, 25, 1890.00, 'Cash', 'Completed', '2026-11-24 13:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 625;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (625, 'Pending', 'Preparing', 22, '2026-11-24 12:12:00'), (625, 'Preparing', 'Served', 22, '2026-11-24 12:39:00'), (625, 'Served', 'Closed', 25, '2026-11-24 13:46:00');
COMMIT;

-- order 622 | DineFlow Beşiktaş table 3 | 2026-11-24 12:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (622, 13, 13, 23, '2026-11-24 12:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (622, 14, 1, NULL), (622, 19, 1, NULL), (622, 2, 1, NULL), (622, 4, 2, NULL), (622, 9, 1, NULL), (622, 26, 2, NULL), (622, 29, 1, NULL), (622, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 622;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 622;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 622;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 622;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 622;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (622, 17, 1540.00, 'Card', 'Completed', '2026-11-24 13:36:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 622;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (622, 'Pending', 'Preparing', 13, '2026-11-24 12:34:00'), (622, 'Preparing', 'Served', 13, '2026-11-24 13:02:00'), (622, 'Served', 'Closed', 17, '2026-11-24 13:37:00');
COMMIT;

-- order 623 | DineFlow Beşiktaş table 1 | 2026-11-24 14:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (623, 11, 12, NULL, '2026-11-24 14:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (623, 14, 1, NULL), (623, 1, 1, NULL), (623, 5, 1, NULL), (623, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 623;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 623;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 623;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 623;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 623;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (623, 18, 740.00, 'Card', 'Completed', '2026-11-24 15:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 623;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (623, 'Pending', 'Preparing', 12, '2026-11-24 14:09:00'), (623, 'Preparing', 'Served', 12, '2026-11-24 14:33:00'), (623, 'Served', 'Closed', 18, '2026-11-24 15:06:00');
COMMIT;

-- order 624 | DineFlow Beşiktaş table 3 | 2026-11-24 16:42 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (624, 13, 12, NULL, '2026-11-24 16:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (624, 13, 2, 'No tomatoes'), (624, 16, 1, NULL), (624, 18, 1, NULL), (624, 1, 2, NULL), (624, 8, 1, NULL), (624, 27, 1, NULL), (624, 28, 1, NULL), (624, 31, 3, NULL), (624, 29, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 624;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (624, 'Pending', 'Cancelled', 12, '2026-11-24 16:46:00');
COMMIT;

-- order 618 | DineFlow Kadıköy table 1 | 2026-11-24 18:38
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (618, 1, 3, 20, '2026-11-24 18:38:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (618, 16, 1, NULL), (618, 18, 1, NULL), (618, 1, 1, NULL), (618, 31, 2, NULL), (618, 27, 1, NULL), (618, 26, 1, NULL), (618, 24, 1, NULL), (618, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 618;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 618;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 618;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 618;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 618;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (618, 9, 1870.00, 'Cash', 'Completed', '2026-11-24 20:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 618;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (618, 'Pending', 'Preparing', 3, '2026-11-24 18:43:00'), (618, 'Preparing', 'Served', 3, '2026-11-24 19:08:00'), (618, 'Served', 'Closed', 9, '2026-11-24 20:18:00');
COMMIT;

-- order 619 | DineFlow Kadıköy table 3 | 2026-11-24 19:26
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (619, 3, 4, 40, '2026-11-24 19:26:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (619, 13, 2, NULL), (619, 19, 1, NULL), (619, 11, 1, NULL), (619, 5, 1, NULL), (619, 27, 1, NULL), (619, 26, 2, NULL), (619, 28, 1, NULL), (619, 30, 2, NULL), (619, 23, 1, NULL), (619, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 619;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 619;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 619;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 619;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 619;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (619, 10, 2960.00, 'Cash', 'Completed', '2026-11-24 20:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 619;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (619, 'Pending', 'Preparing', 4, '2026-11-24 19:29:00'), (619, 'Preparing', 'Served', 4, '2026-11-24 19:53:00'), (619, 'Served', 'Closed', 10, '2026-11-24 20:47:00');
COMMIT;

-- order 620 | DineFlow Kadıköy table 3 | 2026-11-24 21:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (620, 3, 5, NULL, '2026-11-24 21:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (620, 18, 1, NULL), (620, 17, 1, NULL), (620, 12, 1, NULL), (620, 3, 3, NULL), (620, 1, 1, NULL), (620, 9, 1, NULL), (620, 26, 1, NULL), (620, 28, 1, NULL), (620, 31, 1, NULL), (620, 32, 1, NULL), (620, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 620;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 620;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 620;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 620;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 620;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (620, 10, 2795.00, 'Cash', 'Completed', '2026-11-24 23:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 620;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (620, 'Pending', 'Preparing', 5, '2026-11-24 21:40:00'), (620, 'Preparing', 'Served', 5, '2026-11-24 22:09:00'), (620, 'Served', 'Closed', 10, '2026-11-24 23:01:00');
COMMIT;

-- order 621 | DineFlow Kadıköy table 1 | 2026-11-24 22:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (621, 1, 3, 28, '2026-11-24 22:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (621, 13, 1, NULL), (621, 8, 1, NULL), (621, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 621;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 621;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 621;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 621;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 621;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (621, 10, 820.00, 'Cash', 'Completed', '2026-11-24 23:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 621;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (621, 'Pending', 'Preparing', 3, '2026-11-24 22:38:00'), (621, 'Preparing', 'Served', 3, '2026-11-24 22:53:00'), (621, 'Served', 'Closed', 10, '2026-11-24 23:45:00');
COMMIT;

-- order 626 | DineFlow Kadıköy table 1 | 2026-11-25 11:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (626, 1, 4, NULL, '2026-11-25 11:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (626, 12, 1, 'No onions'), (626, 19, 1, NULL), (626, 4, 1, NULL), (626, 3, 1, NULL), (626, 9, 1, NULL), (626, 5, 1, NULL), (626, 28, 1, NULL), (626, 26, 3, NULL), (626, 22, 1, NULL), (626, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 626;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 626;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 626;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 626;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 626;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (626, 9, 2090.00, 'Other', 'Completed', '2026-11-25 12:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 626;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (626, 'Pending', 'Preparing', 4, '2026-11-25 11:04:00'), (626, 'Preparing', 'Served', 4, '2026-11-25 11:29:00'), (626, 'Served', 'Closed', 9, '2026-11-25 12:13:00');
COMMIT;

-- order 630 | DineFlow Şişli table 3 | 2026-11-25 11:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (630, 22, 20, NULL, '2026-11-25 11:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (630, 13, 1, NULL), (630, 16, 1, NULL), (630, 11, 1, NULL), (630, 15, 1, NULL), (630, 4, 1, NULL), (630, 1, 2, NULL), (630, 2, 1, NULL), (630, 9, 2, NULL), (630, 7, 1, NULL), (630, 26, 2, NULL), (630, 32, 1, NULL), (630, 30, 1, NULL), (630, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 630;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 630;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 630;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 630;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 630;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (630, 25, 3155.00, 'Card', 'Completed', '2026-11-25 13:01:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 630;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (630, 'Pending', 'Preparing', 20, '2026-11-25 12:01:00'), (630, 'Preparing', 'Served', 20, '2026-11-25 12:28:00'), (630, 'Served', 'Closed', 25, '2026-11-25 13:02:00');
COMMIT;

-- order 628 | DineFlow Beşiktaş table 1 | 2026-11-25 14:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (628, 11, 14, 22, '2026-11-25 14:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (628, 11, 1, NULL), (628, 18, 1, NULL), (628, 2, 2, NULL), (628, 27, 1, NULL), (628, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 628;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 628;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 628;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 628;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 628;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (628, 17, 1435.00, 'Card', 'Completed', '2026-11-25 15:23:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 628;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (628, 'Pending', 'Preparing', 14, '2026-11-25 14:22:00'), (628, 'Preparing', 'Served', 14, '2026-11-25 14:37:00'), (628, 'Served', 'Closed', 17, '2026-11-25 15:24:00');
COMMIT;

-- order 629 | DineFlow Beşiktaş table 3 | 2026-11-25 19:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (629, 13, 13, NULL, '2026-11-25 19:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (629, 16, 2, NULL), (629, 17, 1, NULL), (629, 1, 1, NULL), (629, 26, 3, NULL), (629, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 629;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 629;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 629;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 629;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 629;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (629, 17, 1870.00, 'Card', 'Completed', '2026-11-25 20:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 629;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (629, 'Pending', 'Preparing', 13, '2026-11-25 19:19:00'), (629, 'Preparing', 'Served', 13, '2026-11-25 19:38:00'), (629, 'Served', 'Closed', 17, '2026-11-25 20:22:00');
COMMIT;

-- order 627 | DineFlow Kadıköy table 1 | 2026-11-25 20:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (627, 1, 3, NULL, '2026-11-25 20:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (627, 21, 1, NULL), (627, 7, 1, NULL), (627, 28, 1, NULL), (627, 26, 1, NULL), (627, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 627;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 627;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 627;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 627;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 627;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (627, 10, 1110.00, 'Cash', 'Completed', '2026-11-25 21:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 627;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (627, 'Pending', 'Preparing', 3, '2026-11-25 20:36:00'), (627, 'Preparing', 'Served', 3, '2026-11-25 20:58:00'), (627, 'Served', 'Closed', 10, '2026-11-25 21:54:00');
COMMIT;

-- order 631 | DineFlow Kadıköy table 1 | 2026-11-26 12:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (631, 1, 4, 28, '2026-11-26 12:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (631, 12, 1, NULL), (631, 15, 1, NULL), (631, 3, 1, NULL), (631, 2, 1, NULL), (631, 9, 1, NULL), (631, 27, 1, NULL), (631, 28, 1, NULL), (631, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 631;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 631;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 631;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 631;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 631;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (631, 9, 1450.00, 'Card', 'Completed', '2026-11-26 13:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 631;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (631, 'Pending', 'Preparing', 4, '2026-11-26 12:18:00'), (631, 'Preparing', 'Served', 4, '2026-11-26 12:40:00'), (631, 'Served', 'Closed', 9, '2026-11-26 13:05:00');
COMMIT;

-- order 633 | DineFlow Beşiktaş table 6 | 2026-11-26 12:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (633, 16, 14, 6, '2026-11-26 12:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (633, 19, 2, NULL), (633, 13, 2, NULL), (633, 16, 1, NULL), (633, 12, 1, NULL), (633, 5, 1, NULL), (633, 31, 2, NULL), (633, 27, 3, NULL), (633, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 633;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 633;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 633;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 633;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 633;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (633, 17, 3540.00, 'Card', 'Completed', '2026-11-26 13:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 633;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (633, 'Pending', 'Preparing', 14, '2026-11-26 12:36:00'), (633, 'Preparing', 'Served', 14, '2026-11-26 12:52:00'), (633, 'Served', 'Closed', 17, '2026-11-26 13:31:00');
COMMIT;

-- order 634 | DineFlow Beşiktaş table 1 | 2026-11-26 13:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (634, 11, 12, NULL, '2026-11-26 13:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (634, 16, 1, NULL), (634, 19, 1, NULL), (634, 4, 1, NULL), (634, 9, 1, NULL), (634, 30, 1, NULL), (634, 28, 1, NULL), (634, 32, 1, NULL), (634, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 634;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 634;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 634;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 634;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 634;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (634, 17, 1600.00, 'Cash', 'Completed', '2026-11-26 14:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 634;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (634, 'Pending', 'Preparing', 12, '2026-11-26 13:25:00'), (634, 'Preparing', 'Served', 12, '2026-11-26 13:52:00'), (634, 'Served', 'Closed', 17, '2026-11-26 14:17:00');
COMMIT;

-- order 632 | DineFlow Kadıköy table 3 | 2026-11-26 19:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (632, 3, 5, NULL, '2026-11-26 19:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (632, 18, 1, NULL), (632, 20, 1, NULL), (632, 14, 1, 'Extra spicy'), (632, 15, 1, NULL), (632, 1, 1, NULL), (632, 9, 1, NULL), (632, 7, 1, NULL), (632, 31, 1, NULL), (632, 29, 1, NULL), (632, 26, 1, NULL), (632, 28, 1, NULL), (632, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 632;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 632;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 632;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 632;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 632;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (632, 9, 2495.00, 'Cash', 'Completed', '2026-11-26 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 632;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (632, 'Pending', 'Preparing', 5, '2026-11-26 19:34:00'), (632, 'Preparing', 'Served', 5, '2026-11-26 20:02:00'), (632, 'Served', 'Closed', 9, '2026-11-26 20:29:00');
COMMIT;

-- order 635 | DineFlow Beşiktaş table 1 | 2026-11-26 19:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (635, 11, 14, 31, '2026-11-26 19:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (635, 17, 1, NULL), (635, 16, 1, NULL), (635, 5, 2, NULL), (635, 31, 1, NULL), (635, 28, 1, NULL), (635, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 635;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 635;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 635;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 635;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 635;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (635, 17, 1695.00, 'Card', 'Completed', '2026-11-26 21:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 635;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (635, 'Pending', 'Preparing', 14, '2026-11-26 19:54:00'), (635, 'Preparing', 'Served', 14, '2026-11-26 20:15:00'), (635, 'Served', 'Closed', 17, '2026-11-26 21:11:00');
COMMIT;

-- order 636 | DineFlow Beşiktaş table 3 | 2026-11-26 20:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (636, 13, 13, NULL, '2026-11-26 20:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (636, 10, 2, NULL), (636, 21, 1, NULL), (636, 18, 1, NULL), (636, 1, 3, NULL), (636, 9, 2, NULL), (636, 5, 1, NULL), (636, 26, 2, NULL), (636, 31, 3, NULL), (636, 28, 1, NULL), (636, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 636;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 636;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 636;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 636;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 636;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (636, 18, 3645.00, 'Card', 'Completed', '2026-11-26 21:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 636;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (636, 'Pending', 'Preparing', 13, '2026-11-26 20:14:00'), (636, 'Preparing', 'Served', 13, '2026-11-26 20:38:00'), (636, 'Served', 'Closed', 18, '2026-11-26 21:41:00');
COMMIT;

-- order 637 | DineFlow Beşiktaş table 3 | 2026-11-27 11:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (637, 13, 13, 31, '2026-11-27 11:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (637, 13, 2, NULL), (637, 20, 1, NULL), (637, 27, 1, NULL), (637, 28, 1, NULL), (637, 30, 2, NULL), (637, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 637;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 637;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 637;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 637;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 637;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (637, 18, 1985.00, 'Card', 'Completed', '2026-11-27 13:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 637;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (637, 'Pending', 'Preparing', 13, '2026-11-27 11:55:00'), (637, 'Preparing', 'Served', 13, '2026-11-27 12:26:00'), (637, 'Served', 'Closed', 18, '2026-11-27 13:22:00');
COMMIT;

-- order 638 | DineFlow Beşiktaş table 4 | 2026-11-27 12:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (638, 14, 13, NULL, '2026-11-27 12:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (638, 13, 2, 'Extra spicy'), (638, 19, 2, 'Well done'), (638, 7, 1, NULL), (638, 29, 1, NULL), (638, 32, 1, NULL), (638, 26, 1, NULL), (638, 27, 2, NULL), (638, 31, 1, NULL), (638, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 638;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 638;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 638;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 638;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 638;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (638, 18, 2665.00, 'Card', 'Completed', '2026-11-27 14:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 638;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (638, 'Pending', 'Preparing', 13, '2026-11-27 12:58:00'), (638, 'Preparing', 'Served', 13, '2026-11-27 13:22:00'), (638, 'Served', 'Closed', 18, '2026-11-27 14:20:00');
COMMIT;

-- order 643 | DineFlow Şişli table 1 | 2026-11-27 13:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (643, 20, 20, 34, '2026-11-27 13:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (643, 20, 1, NULL), (643, 17, 1, NULL), (643, 4, 1, NULL), (643, 8, 1, NULL), (643, 31, 1, NULL), (643, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 643;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 643;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 643;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 643;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 643;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (643, 25, 1395.00, 'Other', 'Completed', '2026-11-27 14:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 643;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (643, 'Pending', 'Preparing', 20, '2026-11-27 13:22:00'), (643, 'Preparing', 'Served', 20, '2026-11-27 13:49:00'), (643, 'Served', 'Closed', 25, '2026-11-27 14:21:00');
COMMIT;

-- order 639 | DineFlow Beşiktaş table 3 | 2026-11-27 14:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (639, 13, 13, NULL, '2026-11-27 14:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (639, 20, 2, NULL), (639, 17, 1, NULL), (639, 3, 1, NULL), (639, 1, 2, NULL), (639, 4, 1, NULL), (639, 8, 1, NULL), (639, 27, 1, NULL), (639, 26, 1, NULL), (639, 31, 1, NULL), (639, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 639;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 639;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 639;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 639;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 639;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (639, 17, 2425.00, 'Cash', 'Completed', '2026-11-27 15:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 639;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (639, 'Pending', 'Preparing', 13, '2026-11-27 14:23:00'), (639, 'Preparing', 'Served', 13, '2026-11-27 14:41:00'), (639, 'Served', 'Closed', 17, '2026-11-27 15:22:00');
COMMIT;

-- order 640 | DineFlow Beşiktaş table 3 | 2026-11-27 19:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (640, 13, 12, 14, '2026-11-27 19:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (640, 17, 2, NULL), (640, 20, 1, NULL), (640, 11, 1, NULL), (640, 1, 1, NULL), (640, 5, 1, NULL), (640, 9, 1, NULL), (640, 31, 3, NULL), (640, 29, 2, NULL), (640, 27, 1, NULL), (640, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 640;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 640;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 640;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 640;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 640;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (640, 17, 1352.00, 'Card', 'Completed', '2026-11-27 21:03:00'), (640, 17, 1353.00, 'Card', 'Completed', '2026-11-27 21:04:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 640;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (640, 'Pending', 'Preparing', 12, '2026-11-27 19:58:00'), (640, 'Preparing', 'Served', 12, '2026-11-27 20:21:00'), (640, 'Served', 'Closed', 17, '2026-11-27 21:05:00');
COMMIT;

-- order 642 | DineFlow Beşiktaş table 2 | 2026-11-27 20:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (642, 12, 12, NULL, '2026-11-27 20:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (642, 11, 1, NULL), (642, 4, 1, NULL), (642, 1, 1, NULL), (642, 30, 1, NULL), (642, 29, 1, NULL), (642, 32, 1, NULL), (642, 27, 1, NULL), (642, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 642;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 642;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 642;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 642;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 642;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (642, 17, 1280.00, 'Card', 'Completed', '2026-11-27 21:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 642;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (642, 'Pending', 'Preparing', 12, '2026-11-27 20:26:00'), (642, 'Preparing', 'Served', 12, '2026-11-27 20:54:00'), (642, 'Served', 'Closed', 17, '2026-11-27 21:35:00');
COMMIT;

-- order 641 | DineFlow Beşiktaş table 1 | 2026-11-27 20:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (641, 11, 12, NULL, '2026-11-27 20:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (641, 13, 1, NULL), (641, 10, 1, NULL), (641, 31, 2, NULL), (641, 28, 1, NULL), (641, 29, 1, NULL), (641, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 641;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 641;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 641;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 641;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 641;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (641, 18, 1560.00, 'Cash', 'Completed', '2026-11-27 21:51:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 641;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (641, 'Pending', 'Preparing', 12, '2026-11-27 20:50:00'), (641, 'Preparing', 'Served', 12, '2026-11-27 21:10:00'), (641, 'Served', 'Closed', 18, '2026-11-27 21:52:00');
COMMIT;

-- order 648 | DineFlow Beşiktaş table 1 | 2026-11-28 14:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (648, 11, 14, NULL, '2026-11-28 14:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (648, 19, 1, 'Well done'), (648, 2, 1, NULL), (648, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 648;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 648;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 648;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 648;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 648;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (648, 17, 300.00, 'Card', 'Completed', '2026-11-28 15:27:00'), (648, 17, 300.00, 'Card', 'Completed', '2026-11-28 15:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 648;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (648, 'Pending', 'Preparing', 14, '2026-11-28 14:30:00'), (648, 'Preparing', 'Served', 14, '2026-11-28 14:47:00'), (648, 'Served', 'Closed', 17, '2026-11-28 15:29:00');
COMMIT;

-- order 650 | DineFlow Şişli table 3 | 2026-11-28 14:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (650, 22, 21, 42, '2026-11-28 14:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (650, 14, 1, NULL), (650, 16, 1, NULL), (650, 19, 1, NULL), (650, 15, 1, NULL), (650, 26, 2, NULL), (650, 31, 1, NULL), (650, 29, 1, NULL), (650, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 650;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 650;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 650;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 650;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 650;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (650, 25, 1915.00, 'Card', 'Failed', '2026-11-28 15:43:00'), (650, 25, 1915.00, 'Cash', 'Completed', '2026-11-28 15:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 650;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (650, 'Pending', 'Preparing', 21, '2026-11-28 14:27:00'), (650, 'Preparing', 'Served', 21, '2026-11-28 14:44:00'), (650, 'Served', 'Closed', 25, '2026-11-28 15:45:00');
COMMIT;

-- order 644 | DineFlow Kadıköy table 3 | 2026-11-28 17:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (644, 3, 3, NULL, '2026-11-28 17:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (644, 17, 1, NULL), (644, 11, 1, NULL), (644, 7, 1, NULL), (644, 31, 1, NULL), (644, 30, 1, NULL), (644, 32, 1, NULL), (644, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 644;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 644;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 644;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 644;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 644;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (644, 9, 1355.00, 'Card', 'Completed', '2026-11-28 18:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 644;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (644, 'Pending', 'Preparing', 3, '2026-11-28 17:36:00'), (644, 'Preparing', 'Served', 3, '2026-11-28 17:55:00'), (644, 'Served', 'Closed', 9, '2026-11-28 18:23:00');
COMMIT;

-- order 645 | DineFlow Kadıköy table 1 | 2026-11-28 17:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (645, 1, 5, NULL, '2026-11-28 17:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (645, 18, 1, NULL), (645, 16, 1, NULL), (645, 1, 1, NULL), (645, 4, 1, NULL), (645, 8, 2, NULL), (645, 31, 1, NULL), (645, 27, 1, NULL), (645, 30, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 645;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 645;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 645;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 645;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 645;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (645, 9, 2055.00, 'Cash', 'Completed', '2026-11-28 19:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 645;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (645, 'Pending', 'Preparing', 5, '2026-11-28 17:53:00'), (645, 'Preparing', 'Served', 5, '2026-11-28 18:13:00'), (645, 'Served', 'Closed', 9, '2026-11-28 19:14:00');
COMMIT;

-- order 646 | DineFlow Kadıköy table 4 | 2026-11-28 18:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (646, 4, 3, 9, '2026-11-28 18:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (646, 13, 2, NULL), (646, 21, 1, NULL), (646, 20, 1, NULL), (646, 1, 2, NULL), (646, 2, 1, NULL), (646, 3, 1, NULL), (646, 9, 2, NULL), (646, 7, 1, NULL), (646, 29, 1, NULL), (646, 28, 2, NULL), (646, 27, 1, NULL), (646, 30, 2, NULL), (646, 32, 2, NULL), (646, 22, 2, NULL), (646, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 646;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 646;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 646;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 646;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 646;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (646, 10, 4700.00, 'Card', 'Completed', '2026-11-28 19:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 646;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (646, 'Pending', 'Preparing', 3, '2026-11-28 18:27:00'), (646, 'Preparing', 'Served', 3, '2026-11-28 18:50:00'), (646, 'Served', 'Closed', 10, '2026-11-28 19:42:00');
COMMIT;

-- order 649 | DineFlow Beşiktaş table 3 | 2026-11-28 19:07
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (649, 13, 13, 25, '2026-11-28 19:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (649, 10, 1, NULL), (649, 20, 1, NULL), (649, 19, 1, NULL), (649, 1, 1, NULL), (649, 4, 1, NULL), (649, 2, 1, NULL), (649, 29, 3, NULL), (649, 26, 1, NULL), (649, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 649;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 649;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 649;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 649;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 649;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (649, 18, 2280.00, 'Card', 'Completed', '2026-11-28 19:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 649;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (649, 'Pending', 'Preparing', 13, '2026-11-28 19:13:00'), (649, 'Preparing', 'Served', 13, '2026-11-28 19:27:00'), (649, 'Served', 'Closed', 18, '2026-11-28 19:55:00');
COMMIT;

-- order 647 | DineFlow Kadıköy table 1 | 2026-11-28 19:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (647, 1, 4, NULL, '2026-11-28 19:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (647, 13, 1, NULL), (647, 1, 2, NULL), (647, 7, 1, NULL), (647, 8, 1, NULL), (647, 27, 3, NULL), (647, 32, 1, NULL), (647, 22, 1, NULL), (647, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 647;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 647;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 647;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 647;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 647;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (647, 9, 1020.00, 'Card', 'Completed', '2026-11-28 20:57:00'), (647, 9, 1020.00, 'Cash', 'Completed', '2026-11-28 20:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 647;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (647, 'Pending', 'Preparing', 4, '2026-11-28 19:30:00'), (647, 'Preparing', 'Served', 4, '2026-11-28 19:51:00'), (647, 'Served', 'Closed', 9, '2026-11-28 20:59:00');
COMMIT;

-- order 652 | DineFlow Beşiktaş table 3 | 2026-11-29 19:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (652, 13, 12, NULL, '2026-11-29 19:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (652, 12, 1, NULL), (652, 19, 1, NULL), (652, 18, 1, NULL), (652, 16, 1, NULL), (652, 2, 1, NULL), (652, 1, 1, NULL), (652, 4, 1, NULL), (652, 30, 1, NULL), (652, 28, 2, NULL), (652, 26, 2, NULL), (652, 32, 1, NULL), (652, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 652;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 652;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 652;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 652;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 652;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (652, 17, 2990.00, 'Cash', 'Completed', '2026-11-29 20:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 652;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (652, 'Pending', 'Preparing', 12, '2026-11-29 19:04:00'), (652, 'Preparing', 'Served', 12, '2026-11-29 19:20:00'), (652, 'Served', 'Closed', 17, '2026-11-29 20:19:00');
COMMIT;

-- order 654 | DineFlow Şişli table 1 | 2026-11-29 19:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (654, 20, 20, 43, '2026-11-29 19:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (654, 16, 1, NULL), (654, 14, 1, NULL), (654, 3, 1, NULL), (654, 7, 1, NULL), (654, 28, 2, NULL), (654, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 654;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 654;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 654;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 654;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 654;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (654, 25, 1570.00, 'Cash', 'Completed', '2026-11-29 20:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 654;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (654, 'Pending', 'Preparing', 20, '2026-11-29 19:19:00'), (654, 'Preparing', 'Served', 20, '2026-11-29 19:42:00'), (654, 'Served', 'Closed', 25, '2026-11-29 20:49:00');
COMMIT;

-- order 653 | DineFlow Beşiktaş table 3 | 2026-11-29 20:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (653, 13, 13, NULL, '2026-11-29 20:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (653, 20, 1, NULL), (653, 19, 1, NULL), (653, 32, 1, NULL), (653, 29, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 653;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 653;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 653;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 653;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 653;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (653, 17, 540.00, 'Card', 'Completed', '2026-11-29 22:07:00'), (653, 17, 540.00, 'Card', 'Completed', '2026-11-29 22:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 653;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (653, 'Pending', 'Preparing', 13, '2026-11-29 20:51:00'), (653, 'Preparing', 'Served', 13, '2026-11-29 21:17:00'), (653, 'Served', 'Closed', 17, '2026-11-29 22:09:00');
COMMIT;

-- order 651 | DineFlow Kadıköy table 3 | 2026-11-29 21:25
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (651, 3, 5, NULL, '2026-11-29 21:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (651, 12, 1, NULL), (651, 17, 1, NULL), (651, 15, 1, 'No tomatoes'), (651, 16, 1, NULL), (651, 2, 2, NULL), (651, 3, 1, NULL), (651, 9, 1, NULL), (651, 5, 2, NULL), (651, 26, 2, NULL), (651, 30, 1, NULL), (651, 28, 1, NULL), (651, 32, 1, NULL), (651, 31, 1, NULL), (651, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 651;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 651;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 651;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 651;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 651;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (651, 9, 1547.00, 'Card', 'Completed', '2026-11-29 22:15:00'), (651, 9, 1548.00, 'Card', 'Completed', '2026-11-29 22:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 651;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (651, 'Pending', 'Preparing', 5, '2026-11-29 21:29:00'), (651, 'Preparing', 'Served', 5, '2026-11-29 21:52:00'), (651, 'Served', 'Closed', 9, '2026-11-29 22:17:00');
COMMIT;

-- order 662 | DineFlow Beşiktaş table 1 | 2026-11-30 12:00
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (662, 11, 12, NULL, '2026-11-30 12:00:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (662, 19, 1, NULL), (662, 1, 1, NULL), (662, 26, 1, NULL), (662, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 662;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 662;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 662;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 662;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 662;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (662, 18, 690.00, 'Card', 'Completed', '2026-11-30 13:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 662;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (662, 'Pending', 'Preparing', 12, '2026-11-30 12:06:00'), (662, 'Preparing', 'Served', 12, '2026-11-30 12:29:00'), (662, 'Served', 'Closed', 18, '2026-11-30 13:19:00');
COMMIT;

-- order 655 | DineFlow Kadıköy table 1 | 2026-11-30 12:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (655, 1, 5, NULL, '2026-11-30 12:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (655, 20, 1, NULL), (655, 16, 1, NULL), (655, 2, 1, NULL), (655, 4, 1, NULL), (655, 32, 1, NULL), (655, 27, 1, NULL), (655, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 655;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 655;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 655;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 655;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 655;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (655, 10, 1470.00, 'Cash', 'Completed', '2026-11-30 13:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 655;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (655, 'Pending', 'Preparing', 5, '2026-11-30 12:09:00'), (655, 'Preparing', 'Served', 5, '2026-11-30 12:33:00'), (655, 'Served', 'Closed', 10, '2026-11-30 13:10:00');
COMMIT;

-- order 656 | DineFlow Kadıköy table 6 | 2026-11-30 13:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (656, 6, 4, NULL, '2026-11-30 13:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (656, 20, 1, NULL), (656, 17, 1, NULL), (656, 12, 1, NULL), (656, 19, 1, NULL), (656, 8, 1, NULL), (656, 30, 2, NULL), (656, 26, 1, NULL), (656, 32, 1, NULL), (656, 29, 1, NULL), (656, 28, 1, NULL), (656, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 656;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 656;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 656;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 656;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 656;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (656, 9, 2460.00, 'Cash', 'Completed', '2026-11-30 14:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 656;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (656, 'Pending', 'Preparing', 4, '2026-11-30 13:15:00'), (656, 'Preparing', 'Served', 4, '2026-11-30 13:32:00'), (656, 'Served', 'Closed', 9, '2026-11-30 14:21:00');
COMMIT;

-- order 657 | DineFlow Kadıköy table 1 | 2026-11-30 13:25 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (657, 1, 4, NULL, '2026-11-30 13:25:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (657, 19, 1, NULL), (657, 1, 1, NULL), (657, 3, 1, NULL), (657, 8, 1, NULL), (657, 30, 1, NULL), (657, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 657;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (657, 'Pending', 'Cancelled', 4, '2026-11-30 13:29:00');
COMMIT;

-- order 658 | DineFlow Kadıköy table 3 | 2026-11-30 15:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (658, 3, 5, NULL, '2026-11-30 15:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (658, 18, 2, 'No tomatoes'), (658, 13, 1, NULL), (658, 5, 2, NULL), (658, 26, 2, NULL), (658, 27, 1, NULL), (658, 28, 1, NULL), (658, 23, 2, NULL), (658, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 658;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 658;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 658;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 658;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 658;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (658, 9, 1490.00, 'Card', 'Completed', '2026-11-30 16:31:00'), (658, 9, 1490.00, 'Card', 'Completed', '2026-11-30 16:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 658;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (658, 'Pending', 'Preparing', 5, '2026-11-30 15:19:00'), (658, 'Preparing', 'Served', 5, '2026-11-30 15:41:00'), (658, 'Served', 'Closed', 9, '2026-11-30 16:33:00');
COMMIT;

-- order 659 | DineFlow Kadıköy table 1 | 2026-11-30 17:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (659, 1, 5, NULL, '2026-11-30 17:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (659, 16, 1, NULL), (659, 6, 1, NULL), (659, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 659;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 659;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 659;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 659;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 659;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (659, 9, 240.00, 'Card', 'Completed', '2026-11-30 18:40:00'), (659, 9, 240.00, 'Other', 'Completed', '2026-11-30 18:41:00'), (659, 9, 240.00, 'Card', 'Completed', '2026-11-30 18:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 659;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (659, 'Pending', 'Preparing', 5, '2026-11-30 17:32:00'), (659, 'Preparing', 'Served', 5, '2026-11-30 17:51:00'), (659, 'Served', 'Closed', 9, '2026-11-30 18:43:00');
COMMIT;

-- order 660 | DineFlow Kadıköy table 3 | 2026-11-30 20:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (660, 3, 5, NULL, '2026-11-30 20:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (660, 16, 2, NULL), (660, 15, 1, NULL), (660, 5, 1, NULL), (660, 7, 1, NULL), (660, 26, 4, NULL), (660, 30, 1, NULL), (660, 29, 1, NULL), (660, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 660;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 660;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 660;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 660;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 660;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (660, 9, 2180.00, 'Cash', 'Completed', '2026-11-30 21:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 660;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (660, 'Pending', 'Preparing', 5, '2026-11-30 20:12:00'), (660, 'Preparing', 'Served', 5, '2026-11-30 20:32:00'), (660, 'Served', 'Closed', 9, '2026-11-30 21:26:00');
COMMIT;

-- order 663 | DineFlow Beşiktaş table 6 | 2026-11-30 20:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (663, 16, 13, NULL, '2026-11-30 20:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (663, 18, 1, NULL), (663, 14, 1, NULL), (663, 10, 1, NULL), (663, 20, 1, NULL), (663, 15, 1, NULL), (663, 27, 3, NULL), (663, 26, 3, NULL), (663, 23, 1, NULL), (663, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 663;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 663;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 663;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 663;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 663;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (663, 18, 3230.00, 'Card', 'Completed', '2026-11-30 22:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 663;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (663, 'Pending', 'Preparing', 13, '2026-11-30 21:00:00'), (663, 'Preparing', 'Served', 13, '2026-11-30 21:17:00'), (663, 'Served', 'Closed', 18, '2026-11-30 22:19:00');
COMMIT;

-- order 661 | DineFlow Kadıköy table 4 | 2026-11-30 21:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (661, 4, 3, 20, '2026-11-30 21:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (661, 18, 1, NULL), (661, 11, 1, NULL), (661, 16, 1, NULL), (661, 12, 1, NULL), (661, 1, 1, NULL), (661, 30, 1, NULL), (661, 26, 1, NULL), (661, 28, 1, NULL), (661, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 661;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 661;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 661;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 661;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 661;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (661, 9, 2370.00, 'Card', 'Completed', '2026-11-30 22:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 661;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (661, 'Pending', 'Preparing', 3, '2026-11-30 21:26:00'), (661, 'Preparing', 'Served', 3, '2026-11-30 21:47:00'), (661, 'Served', 'Closed', 9, '2026-11-30 22:21:00');
COMMIT;

-- order 664 | DineFlow Beşiktaş table 1 | 2026-11-30 22:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (664, 11, 12, 9, '2026-11-30 22:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (664, 16, 2, NULL), (664, 1, 1, NULL), (664, 27, 1, NULL), (664, 28, 1, NULL), (664, 22, 1, NULL), (664, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 664;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 664;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 664;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 664;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 664;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (664, 17, 1750.00, 'Cash', 'Completed', '2026-12-01 00:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 664;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (664, 'Pending', 'Preparing', 12, '2026-11-30 22:57:00'), (664, 'Preparing', 'Served', 12, '2026-11-30 23:24:00'), (664, 'Served', 'Closed', 17, '2026-12-01 00:26:00');
COMMIT;

-- order 665 | DineFlow Kadıköy table 1 | 2026-12-01 14:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (665, 1, 3, 5, '2026-12-01 14:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (665, 16, 1, NULL), (665, 10, 1, NULL), (665, 26, 2, NULL), (665, 27, 1, NULL), (665, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 665;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 665;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 665;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 665;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 665;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (665, 9, 1730.00, 'Card', 'Completed', '2026-12-01 15:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 665;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (665, 'Pending', 'Preparing', 3, '2026-12-01 14:19:00'), (665, 'Preparing', 'Served', 3, '2026-12-01 14:40:00'), (665, 'Served', 'Closed', 9, '2026-12-01 15:14:00');
COMMIT;

-- order 667 | DineFlow Şişli table 6 | 2026-12-01 18:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (667, 25, 22, 7, '2026-12-01 18:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (667, 10, 2, NULL), (667, 16, 1, NULL), (667, 12, 1, NULL), (667, 11, 1, NULL), (667, 19, 1, NULL), (667, 7, 2, NULL), (667, 8, 1, NULL), (667, 30, 2, NULL), (667, 26, 6, NULL), (667, 28, 2, NULL), (667, 32, 1, NULL), (667, 27, 1, NULL), (667, 23, 1, NULL), (667, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 667;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 667;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 667;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 667;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 667;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (667, 25, 4540.00, 'Card', 'Completed', '2026-12-01 19:17:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 667;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (667, 'Pending', 'Preparing', 22, '2026-12-01 18:26:00'), (667, 'Preparing', 'Served', 22, '2026-12-01 18:49:00'), (667, 'Served', 'Closed', 25, '2026-12-01 19:18:00');
COMMIT;

-- order 666 | DineFlow Kadıköy table 1 | 2026-12-01 20:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (666, 1, 5, NULL, '2026-12-01 20:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (666, 16, 1, 'Extra spicy'), (666, 6, 1, NULL), (666, 26, 1, NULL), (666, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 666;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 666;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 666;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 666;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 666;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (666, 9, 395.00, 'Cash', 'Completed', '2026-12-01 21:31:00'), (666, 9, 395.00, 'Card', 'Completed', '2026-12-01 21:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 666;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (666, 'Pending', 'Preparing', 5, '2026-12-01 20:22:00'), (666, 'Preparing', 'Served', 5, '2026-12-01 20:46:00'), (666, 'Served', 'Closed', 9, '2026-12-01 21:33:00');
COMMIT;

-- order 668 | DineFlow Şişli table 3 | 2026-12-01 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (668, 22, 21, NULL, '2026-12-01 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (668, 14, 1, NULL), (668, 16, 1, NULL), (668, 20, 1, NULL), (668, 11, 1, NULL), (668, 7, 2, NULL), (668, 9, 1, NULL), (668, 31, 1, NULL), (668, 26, 2, NULL), (668, 28, 2, NULL), (668, 32, 1, NULL), (668, 22, 3, NULL), (668, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 668;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 668;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 668;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 668;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 668;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (668, 25, 3505.00, 'Cash', 'Completed', '2026-12-01 22:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 668;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (668, 'Pending', 'Preparing', 21, '2026-12-01 20:47:00'), (668, 'Preparing', 'Served', 21, '2026-12-01 21:03:00'), (668, 'Served', 'Closed', 25, '2026-12-01 22:08:00');
COMMIT;

-- order 671 | DineFlow Beşiktaş table 1 | 2026-12-02 11:32
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (671, 11, 13, 16, '2026-12-02 11:32:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (671, 16, 2, NULL), (671, 7, 1, NULL), (671, 32, 1, NULL), (671, 31, 1, NULL), (671, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 671;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 671;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 671;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 671;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 671;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (671, 18, 1375.00, 'Cash', 'Completed', '2026-12-02 12:53:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 671;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (671, 'Pending', 'Preparing', 13, '2026-12-02 11:35:00'), (671, 'Preparing', 'Served', 13, '2026-12-02 12:03:00'), (671, 'Served', 'Closed', 18, '2026-12-02 12:54:00');
COMMIT;

-- order 672 | DineFlow Beşiktaş table 3 | 2026-12-02 14:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (672, 13, 12, 43, '2026-12-02 14:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (672, 19, 1, NULL), (672, 18, 1, NULL), (672, 26, 1, NULL), (672, 30, 1, NULL), (672, 28, 1, NULL), (672, 22, 2, NULL), (672, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 672;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 672;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 672;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 672;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 672;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (672, 18, 1890.00, 'Card', 'Completed', '2026-12-02 16:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 672;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (672, 'Pending', 'Preparing', 12, '2026-12-02 14:46:00'), (672, 'Preparing', 'Served', 12, '2026-12-02 15:09:00'), (672, 'Served', 'Closed', 18, '2026-12-02 16:10:00');
COMMIT;

-- order 669 | DineFlow Kadıköy table 1 | 2026-12-02 19:34
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (669, 1, 3, NULL, '2026-12-02 19:34:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (669, 13, 1, NULL), (669, 1, 1, NULL), (669, 8, 1, NULL), (669, 28, 1, NULL), (669, 26, 1, NULL), (669, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 669;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 669;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 669;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 669;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 669;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (669, 9, 1230.00, 'Card', 'Completed', '2026-12-02 21:05:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 669;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (669, 'Pending', 'Preparing', 3, '2026-12-02 19:37:00'), (669, 'Preparing', 'Served', 3, '2026-12-02 20:01:00'), (669, 'Served', 'Closed', 9, '2026-12-02 21:06:00');
COMMIT;

-- order 673 | DineFlow Beşiktaş table 1 | 2026-12-02 19:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (673, 11, 13, NULL, '2026-12-02 19:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (673, 10, 1, NULL), (673, 28, 1, NULL), (673, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 673;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 673;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 673;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 673;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 673;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (673, 17, 880.00, 'Other', 'Completed', '2026-12-02 20:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 673;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (673, 'Pending', 'Preparing', 13, '2026-12-02 19:54:00'), (673, 'Preparing', 'Served', 13, '2026-12-02 20:18:00'), (673, 'Served', 'Closed', 17, '2026-12-02 20:46:00');
COMMIT;

-- order 675 | DineFlow Şişli table 3 | 2026-12-02 20:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (675, 22, 21, NULL, '2026-12-02 20:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (675, 17, 1, NULL), (675, 19, 1, NULL), (675, 16, 1, NULL), (675, 2, 2, NULL), (675, 1, 2, NULL), (675, 9, 1, NULL), (675, 5, 1, NULL), (675, 27, 1, NULL), (675, 32, 2, NULL), (675, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 675;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 675;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 675;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 675;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 675;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (675, 25, 2595.00, 'Cash', 'Completed', '2026-12-02 22:12:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 675;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (675, 'Pending', 'Preparing', 21, '2026-12-02 20:46:00'), (675, 'Preparing', 'Served', 21, '2026-12-02 21:07:00'), (675, 'Served', 'Closed', 25, '2026-12-02 22:13:00');
COMMIT;

-- order 670 | DineFlow Kadıköy table 3 | 2026-12-02 20:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (670, 3, 3, 29, '2026-12-02 20:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (670, 21, 2, 'No tomatoes'), (670, 14, 1, NULL), (670, 10, 1, NULL), (670, 6, 1, NULL), (670, 31, 1, NULL), (670, 26, 2, NULL), (670, 27, 1, NULL), (670, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 670;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 670;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 670;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 670;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 670;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (670, 9, 2875.00, 'Cash', 'Completed', '2026-12-02 21:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 670;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (670, 'Pending', 'Preparing', 3, '2026-12-02 20:56:00'), (670, 'Preparing', 'Served', 3, '2026-12-02 21:10:00'), (670, 'Served', 'Closed', 9, '2026-12-02 21:46:00');
COMMIT;

-- order 674 | DineFlow Beşiktaş table 1 | 2026-12-02 21:24
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (674, 11, 13, 23, '2026-12-02 21:24:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (674, 19, 1, NULL), (674, 9, 2, NULL), (674, 29, 1, NULL), (674, 31, 1, NULL), (674, 26, 1, NULL), (674, 22, 1, NULL), (674, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 674;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 674;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 674;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 674;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 674;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (674, 18, 1305.00, 'Card', 'Completed', '2026-12-02 22:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 674;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (674, 'Pending', 'Preparing', 13, '2026-12-02 21:30:00'), (674, 'Preparing', 'Served', 13, '2026-12-02 21:47:00'), (674, 'Served', 'Closed', 18, '2026-12-02 22:28:00');
COMMIT;

-- order 678 | DineFlow Kadıköy table 2 | 2026-12-03 12:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (678, 2, 3, 27, '2026-12-03 12:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (678, 16, 1, NULL), (678, 1, 1, NULL), (678, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 678;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 678;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 678;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 678;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 678;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (678, 10, 760.00, 'Cash', 'Completed', '2026-12-03 12:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 678;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (678, 'Pending', 'Preparing', 3, '2026-12-03 12:12:00'), (678, 'Preparing', 'Served', 3, '2026-12-03 12:28:00'), (678, 'Served', 'Closed', 10, '2026-12-03 12:59:00');
COMMIT;

-- order 677 | DineFlow Kadıköy table 1 | 2026-12-03 12:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (677, 1, 5, NULL, '2026-12-03 12:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (677, 19, 1, NULL), (677, 3, 1, NULL), (677, 9, 1, NULL), (677, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 677;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 677;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 677;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 677;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 677;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (677, 9, 405.00, 'Cash', 'Completed', '2026-12-03 13:46:00'), (677, 9, 405.00, 'Cash', 'Completed', '2026-12-03 13:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 677;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (677, 'Pending', 'Preparing', 5, '2026-12-03 12:16:00'), (677, 'Preparing', 'Served', 5, '2026-12-03 12:46:00'), (677, 'Served', 'Closed', 9, '2026-12-03 13:48:00');
COMMIT;

-- order 676 | DineFlow Kadıköy table 3 | 2026-12-03 12:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (676, 3, 5, 12, '2026-12-03 12:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (676, 17, 1, NULL), (676, 13, 1, NULL), (676, 18, 1, NULL), (676, 1, 2, NULL), (676, 6, 1, NULL), (676, 7, 1, NULL), (676, 27, 1, NULL), (676, 32, 1, NULL), (676, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 676;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 676;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 676;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 676;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 676;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (676, 9, 2520.00, 'Card', 'Completed', '2026-12-03 13:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 676;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (676, 'Pending', 'Preparing', 5, '2026-12-03 12:25:00'), (676, 'Preparing', 'Served', 5, '2026-12-03 12:50:00'), (676, 'Served', 'Closed', 9, '2026-12-03 13:20:00');
COMMIT;

-- order 680 | DineFlow Beşiktaş table 1 | 2026-12-03 12:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (680, 11, 13, NULL, '2026-12-03 12:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (680, 20, 1, NULL), (680, 19, 1, NULL), (680, 7, 1, NULL), (680, 31, 1, NULL), (680, 28, 1, NULL), (680, 30, 1, NULL), (680, 32, 1, NULL), (680, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 680;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 680;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 680;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 680;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 680;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (680, 17, 1535.00, 'Card', 'Completed', '2026-12-03 14:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 680;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (680, 'Pending', 'Preparing', 13, '2026-12-03 12:45:00'), (680, 'Preparing', 'Served', 13, '2026-12-03 13:03:00'), (680, 'Served', 'Closed', 17, '2026-12-03 14:11:00');
COMMIT;

-- order 679 | DineFlow Kadıköy table 3 | 2026-12-03 16:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (679, 3, 5, NULL, '2026-12-03 16:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (679, 12, 1, NULL), (679, 11, 1, NULL), (679, 20, 1, NULL), (679, 2, 1, NULL), (679, 1, 2, NULL), (679, 28, 1, NULL), (679, 27, 2, NULL), (679, 26, 3, NULL), (679, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 679;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 679;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 679;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 679;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 679;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (679, 9, 2110.00, 'Other', 'Completed', '2026-12-03 17:46:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 679;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (679, 'Pending', 'Preparing', 5, '2026-12-03 16:33:00'), (679, 'Preparing', 'Served', 5, '2026-12-03 16:52:00'), (679, 'Served', 'Closed', 9, '2026-12-03 17:47:00');
COMMIT;

-- order 681 | DineFlow Beşiktaş table 1 | 2026-12-03 18:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (681, 11, 13, NULL, '2026-12-03 18:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (681, 13, 1, NULL), (681, 12, 1, NULL), (681, 4, 1, NULL), (681, 2, 1, NULL), (681, 32, 1, NULL), (681, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 681;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 681;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 681;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 681;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 681;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (681, 17, 1375.00, 'Card', 'Completed', '2026-12-03 20:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 681;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (681, 'Pending', 'Preparing', 13, '2026-12-03 18:43:00'), (681, 'Preparing', 'Served', 13, '2026-12-03 19:07:00'), (681, 'Served', 'Closed', 17, '2026-12-03 20:17:00');
COMMIT;

-- order 682 | DineFlow Beşiktaş table 2 | 2026-12-03 19:15
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (682, 12, 12, 15, '2026-12-03 19:15:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (682, 17, 1, NULL), (682, 19, 1, NULL), (682, 1, 1, NULL), (682, 4, 1, NULL), (682, 9, 1, NULL), (682, 6, 1, NULL), (682, 26, 1, NULL), (682, 30, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 682;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 682;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 682;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 682;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 682;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (682, 17, 1640.00, 'Card', 'Completed', '2026-12-03 20:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 682;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (682, 'Pending', 'Preparing', 12, '2026-12-03 19:19:00'), (682, 'Preparing', 'Served', 12, '2026-12-03 19:39:00'), (682, 'Served', 'Closed', 17, '2026-12-03 20:29:00');
COMMIT;

-- order 683 | DineFlow Kadıköy table 3 | 2026-12-04 12:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (683, 3, 3, NULL, '2026-12-04 12:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (683, 10, 1, NULL), (683, 20, 1, NULL), (683, 13, 1, NULL), (683, 15, 1, NULL), (683, 5, 1, NULL), (683, 28, 2, NULL), (683, 29, 1, NULL), (683, 26, 1, NULL), (683, 27, 2, NULL), (683, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 683;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 683;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 683;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 683;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 683;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (683, 10, 2760.00, 'Cash', 'Completed', '2026-12-04 13:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 683;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (683, 'Pending', 'Preparing', 3, '2026-12-04 12:49:00'), (683, 'Preparing', 'Served', 3, '2026-12-04 13:02:00'), (683, 'Served', 'Closed', 10, '2026-12-04 13:51:00');
COMMIT;

-- order 693 | DineFlow Şişli table 6 | 2026-12-04 12:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (693, 25, 22, 7, '2026-12-04 12:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (693, 13, 1, NULL), (693, 12, 2, NULL), (693, 19, 2, NULL), (693, 26, 3, NULL), (693, 27, 3, NULL), (693, 28, 2, NULL), (693, 31, 1, NULL), (693, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 693;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 693;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 693;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 693;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 693;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (693, 25, 2805.00, 'Card', 'Completed', '2026-12-04 14:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 693;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (693, 'Pending', 'Preparing', 22, '2026-12-04 13:00:00'), (693, 'Preparing', 'Served', 22, '2026-12-04 13:26:00'), (693, 'Served', 'Closed', 25, '2026-12-04 14:33:00');
COMMIT;

-- order 691 | DineFlow Beşiktaş table 6 | 2026-12-04 13:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (691, 16, 13, NULL, '2026-12-04 13:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (691, 16, 1, NULL), (691, 13, 1, 'Well done'), (691, 12, 1, NULL), (691, 20, 1, NULL), (691, 10, 1, NULL), (691, 5, 1, NULL), (691, 7, 1, NULL), (691, 9, 1, NULL), (691, 26, 1, NULL), (691, 28, 3, NULL), (691, 30, 3, NULL), (691, 22, 1, NULL), (691, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 691;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 691;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 691;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 691;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 691;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (691, 18, 3870.00, 'Card', 'Completed', '2026-12-04 13:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 691;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (691, 'Pending', 'Preparing', 13, '2026-12-04 13:09:00'), (691, 'Preparing', 'Served', 13, '2026-12-04 13:29:00'), (691, 'Served', 'Closed', 18, '2026-12-04 14:00:00');
COMMIT;

-- order 690 | DineFlow Beşiktaş table 1 | 2026-12-04 13:07 | CANCELLED
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (690, 11, 12, NULL, '2026-12-04 13:07:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (690, 12, 2, 'Extra spicy'), (690, 1, 1, NULL), (690, 4, 1, NULL), (690, 7, 1, NULL), (690, 5, 1, NULL), (690, 32, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = 690;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (690, 'Pending', 'Cancelled', 12, '2026-12-04 13:11:00');
COMMIT;

-- order 694 | DineFlow Şişli table 3 | 2026-12-04 14:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (694, 22, 22, 42, '2026-12-04 14:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (694, 18, 1, NULL), (694, 16, 1, NULL), (694, 17, 1, NULL), (694, 15, 1, NULL), (694, 9, 1, NULL), (694, 5, 1, NULL), (694, 31, 2, NULL), (694, 29, 1, NULL), (694, 26, 2, NULL), (694, 24, 2, NULL), (694, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 694;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 694;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 694;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 694;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 694;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (694, 25, 3070.00, 'Cash', 'Completed', '2026-12-04 15:02:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 694;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (694, 'Pending', 'Preparing', 22, '2026-12-04 14:05:00'), (694, 'Preparing', 'Served', 22, '2026-12-04 14:21:00'), (694, 'Served', 'Closed', 25, '2026-12-04 15:03:00');
COMMIT;

-- order 684 | DineFlow Kadıköy table 1 | 2026-12-04 18:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (684, 1, 5, 6, '2026-12-04 18:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (684, 16, 1, NULL), (684, 7, 1, NULL), (684, 9, 1, NULL), (684, 31, 1, NULL), (684, 32, 1, NULL), (684, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 684;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 684;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 684;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 684;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 684;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (684, 10, 1075.00, 'Card', 'Completed', '2026-12-04 19:26:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 684;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (684, 'Pending', 'Preparing', 5, '2026-12-04 18:13:00'), (684, 'Preparing', 'Served', 5, '2026-12-04 18:39:00'), (684, 'Served', 'Closed', 10, '2026-12-04 19:27:00');
COMMIT;

-- order 692 | DineFlow Beşiktaş table 6 | 2026-12-04 18:30
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (692, 16, 14, NULL, '2026-12-04 18:30:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (692, 21, 1, NULL), (692, 17, 1, NULL), (692, 16, 2, NULL), (692, 1, 2, NULL), (692, 2, 2, NULL), (692, 4, 1, NULL), (692, 31, 1, NULL), (692, 32, 2, NULL), (692, 29, 1, NULL), (692, 26, 1, NULL), (692, 22, 1, NULL), (692, 23, 1, NULL), (692, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 692;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 692;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 692;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 692;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 692;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (692, 18, 1997.00, 'Card', 'Completed', '2026-12-04 19:19:00'), (692, 18, 1998.00, 'Card', 'Completed', '2026-12-04 19:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 692;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (692, 'Pending', 'Preparing', 14, '2026-12-04 18:33:00'), (692, 'Preparing', 'Served', 14, '2026-12-04 18:53:00'), (692, 'Served', 'Closed', 18, '2026-12-04 19:21:00');
COMMIT;

-- order 685 | DineFlow Kadıköy table 3 | 2026-12-04 18:54
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (685, 3, 4, NULL, '2026-12-04 18:54:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (685, 16, 3, NULL), (685, 4, 1, NULL), (685, 26, 3, NULL), (685, 32, 1, NULL), (685, 30, 1, NULL), (685, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 685;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 685;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 685;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 685;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 685;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (685, 9, 1115.00, 'Card', 'Completed', '2026-12-04 20:14:00'), (685, 9, 1115.00, 'Card', 'Completed', '2026-12-04 20:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 685;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (685, 'Pending', 'Preparing', 4, '2026-12-04 19:00:00'), (685, 'Preparing', 'Served', 4, '2026-12-04 19:14:00'), (685, 'Served', 'Closed', 9, '2026-12-04 20:16:00');
COMMIT;

-- order 687 | DineFlow Kadıköy table 4 | 2026-12-04 19:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (687, 4, 3, NULL, '2026-12-04 19:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (687, 10, 1, NULL), (687, 14, 1, NULL), (687, 7, 2, NULL), (687, 30, 1, NULL), (687, 26, 2, NULL), (687, 31, 1, NULL), (687, 32, 1, NULL), (687, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 687;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 687;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 687;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 687;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 687;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (687, 9, 1595.00, 'Cash', 'Completed', '2026-12-04 20:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 687;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (687, 'Pending', 'Preparing', 3, '2026-12-04 19:17:00'), (687, 'Preparing', 'Served', 3, '2026-12-04 19:29:00'), (687, 'Served', 'Closed', 9, '2026-12-04 20:12:00');
COMMIT;

-- order 695 | DineFlow Şişli table 3 | 2026-12-04 19:46
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (695, 22, 21, NULL, '2026-12-04 19:46:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (695, 18, 1, NULL), (695, 19, 1, NULL), (695, 9, 1, NULL), (695, 27, 2, NULL), (695, 29, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 695;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 695;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 695;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 695;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 695;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (695, 25, 1480.00, 'Card', 'Completed', '2026-12-04 20:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 695;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (695, 'Pending', 'Preparing', 21, '2026-12-04 19:51:00'), (695, 'Preparing', 'Served', 21, '2026-12-04 20:19:00'), (695, 'Served', 'Closed', 25, '2026-12-04 20:51:00');
COMMIT;

-- order 686 | DineFlow Kadıköy table 1 | 2026-12-04 19:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (686, 1, 5, NULL, '2026-12-04 19:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (686, 16, 1, NULL), (686, 27, 1, NULL), (686, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 686;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 686;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 686;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 686;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 686;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (686, 10, 880.00, 'Card', 'Completed', '2026-12-04 21:18:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 686;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (686, 'Pending', 'Preparing', 5, '2026-12-04 19:54:00'), (686, 'Preparing', 'Served', 5, '2026-12-04 20:12:00'), (686, 'Served', 'Closed', 10, '2026-12-04 21:19:00');
COMMIT;

-- order 689 | DineFlow Kadıköy table 2 | 2026-12-04 20:02
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (689, 2, 5, NULL, '2026-12-04 20:02:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (689, 13, 1, NULL), (689, 16, 1, NULL), (689, 30, 1, NULL), (689, 32, 1, NULL), (689, 26, 1, NULL), (689, 22, 1, NULL), (689, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 689;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 689;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 689;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 689;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 689;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (689, 9, 905.00, 'Card', 'Completed', '2026-12-04 21:20:00'), (689, 9, 905.00, 'Card', 'Completed', '2026-12-04 21:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 689;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (689, 'Pending', 'Preparing', 5, '2026-12-04 20:08:00'), (689, 'Preparing', 'Served', 5, '2026-12-04 20:25:00'), (689, 'Served', 'Closed', 9, '2026-12-04 21:22:00');
COMMIT;

-- order 688 | DineFlow Kadıköy table 3 | 2026-12-04 20:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (688, 3, 4, NULL, '2026-12-04 20:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (688, 13, 1, NULL), (688, 21, 1, NULL), (688, 11, 1, NULL), (688, 15, 1, NULL), (688, 7, 1, NULL), (688, 6, 1, NULL), (688, 29, 1, NULL), (688, 26, 3, NULL), (688, 28, 1, NULL), (688, 30, 1, NULL), (688, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 688;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 688;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 688;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 688;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 688;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (688, 10, 2840.00, 'Cash', 'Completed', '2026-12-04 22:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 688;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (688, 'Pending', 'Preparing', 4, '2026-12-04 21:00:00'), (688, 'Preparing', 'Served', 4, '2026-12-04 21:27:00'), (688, 'Served', 'Closed', 10, '2026-12-04 22:11:00');
COMMIT;

-- EVENT 2026-12-05: Kuzu Şiş taken off the menu; past lines are kept (BR-03)
UPDATE MenuItem SET IsAvailable = FALSE WHERE MenuItemID = 18;
COMMIT;

-- order 696 | DineFlow Kadıköy table 3 | 2026-12-05 12:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (696, 3, 5, NULL, '2026-12-05 12:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (696, 12, 1, NULL), (696, 17, 1, NULL), (696, 19, 1, NULL), (696, 7, 1, NULL), (696, 28, 1, NULL), (696, 30, 1, NULL), (696, 32, 1, NULL), (696, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 696;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 696;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 696;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 696;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 696;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (696, 9, 1770.00, 'Cash', 'Completed', '2026-12-05 13:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 696;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (696, 'Pending', 'Preparing', 5, '2026-12-05 12:36:00'), (696, 'Preparing', 'Served', 5, '2026-12-05 13:02:00'), (696, 'Served', 'Closed', 9, '2026-12-05 14:00:00');
COMMIT;

-- order 697 | DineFlow Kadıköy table 6 | 2026-12-05 12:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (697, 6, 3, 27, '2026-12-05 12:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (697, 16, 1, NULL), (697, 14, 1, NULL), (697, 12, 1, NULL), (697, 10, 1, NULL), (697, 7, 1, NULL), (697, 6, 1, NULL), (697, 32, 1, NULL), (697, 30, 2, NULL), (697, 26, 3, NULL), (697, 29, 2, NULL), (697, 28, 2, NULL), (697, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 697;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 697;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 697;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 697;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 697;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (697, 10, 2960.00, 'Card', 'Completed', '2026-12-05 13:31:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 697;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (697, 'Pending', 'Preparing', 3, '2026-12-05 12:49:00'), (697, 'Preparing', 'Served', 3, '2026-12-05 13:04:00'), (697, 'Served', 'Closed', 10, '2026-12-05 13:32:00');
COMMIT;

-- order 702 | DineFlow Şişli table 3 | 2026-12-05 17:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (702, 22, 21, NULL, '2026-12-05 17:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (702, 13, 1, NULL), (702, 17, 2, NULL), (702, 4, 1, NULL), (702, 1, 1, NULL), (702, 5, 1, NULL), (702, 28, 1, NULL), (702, 31, 1, NULL), (702, 27, 2, NULL), (702, 22, 2, NULL), (702, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 702;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 702;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 702;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 702;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 702;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (702, 25, 1038.00, 'Card', 'Completed', '2026-12-05 18:36:00'), (702, 25, 1038.00, 'Card', 'Completed', '2026-12-05 18:37:00'), (702, 25, 1039.00, 'Card', 'Completed', '2026-12-05 18:38:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 702;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (702, 'Pending', 'Preparing', 21, '2026-12-05 17:48:00'), (702, 'Preparing', 'Served', 21, '2026-12-05 18:09:00'), (702, 'Served', 'Closed', 25, '2026-12-05 18:39:00');
COMMIT;

-- order 698 | DineFlow Kadıköy table 1 | 2026-12-05 18:48
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (698, 1, 5, 4, '2026-12-05 18:48:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (698, 14, 1, NULL), (698, 12, 1, NULL), (698, 3, 1, NULL), (698, 2, 1, NULL), (698, 9, 1, NULL), (698, 26, 2, NULL), (698, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 698;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 698;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 698;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 698;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 698;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (698, 10, 1520.00, 'Cash', 'Completed', '2026-12-05 20:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 698;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (698, 'Pending', 'Preparing', 5, '2026-12-05 18:52:00'), (698, 'Preparing', 'Served', 5, '2026-12-05 19:10:00'), (698, 'Served', 'Closed', 10, '2026-12-05 20:14:00');
COMMIT;

-- order 699 | DineFlow Beşiktaş table 3 | 2026-12-05 19:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (699, 13, 14, NULL, '2026-12-05 19:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (699, 20, 1, NULL), (699, 17, 1, NULL), (699, 16, 1, 'Sauce on the side'), (699, 3, 1, NULL), (699, 2, 1, NULL), (699, 28, 1, NULL), (699, 26, 2, NULL), (699, 27, 1, NULL), (699, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 699;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 699;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 699;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 699;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 699;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (699, 18, 2100.00, 'Card', 'Completed', '2026-12-05 20:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 699;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (699, 'Pending', 'Preparing', 14, '2026-12-05 19:16:00'), (699, 'Preparing', 'Served', 14, '2026-12-05 19:38:00'), (699, 'Served', 'Closed', 18, '2026-12-05 20:04:00');
COMMIT;

-- order 703 | DineFlow Şişli table 1 | 2026-12-05 19:59
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (703, 20, 21, 36, '2026-12-05 19:59:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (703, 13, 2, NULL), (703, 29, 1, NULL), (703, 28, 1, NULL), (703, 31, 1, NULL), (703, 26, 1, NULL), (703, 22, 1, NULL), (703, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 703;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 703;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 703;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 703;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 703;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (703, 25, 585.00, 'Card', 'Completed', '2026-12-05 21:18:00'), (703, 25, 585.00, 'Card', 'Completed', '2026-12-05 21:19:00'), (703, 25, 585.00, 'Card', 'Completed', '2026-12-05 21:20:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 703;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (703, 'Pending', 'Preparing', 21, '2026-12-05 20:01:00'), (703, 'Preparing', 'Served', 21, '2026-12-05 20:24:00'), (703, 'Served', 'Closed', 25, '2026-12-05 21:21:00');
COMMIT;

-- order 704 | DineFlow Şişli table 3 | 2026-12-05 20:16
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (704, 22, 21, NULL, '2026-12-05 20:16:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (704, 14, 1, NULL), (704, 17, 1, NULL), (704, 10, 1, NULL), (704, 2, 1, NULL), (704, 6, 1, NULL), (704, 9, 1, NULL), (704, 30, 2, NULL), (704, 26, 1, NULL), (704, 27, 2, NULL), (704, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 704;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 704;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 704;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 704;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 704;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (704, 25, 2300.00, 'Cash', 'Completed', '2026-12-05 21:54:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 704;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (704, 'Pending', 'Preparing', 21, '2026-12-05 20:21:00'), (704, 'Preparing', 'Served', 21, '2026-12-05 20:48:00'), (704, 'Served', 'Closed', 25, '2026-12-05 21:55:00');
COMMIT;

-- order 700 | DineFlow Beşiktaş table 3 | 2026-12-05 20:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (700, 13, 13, NULL, '2026-12-05 20:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (700, 11, 2, NULL), (700, 16, 1, NULL), (700, 13, 1, NULL), (700, 1, 1, NULL), (700, 2, 1, NULL), (700, 28, 2, NULL), (700, 32, 2, NULL), (700, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 700;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 700;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 700;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 700;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 700;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (700, 18, 2510.00, 'Cash', 'Completed', '2026-12-05 21:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 700;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (700, 'Pending', 'Preparing', 13, '2026-12-05 20:25:00'), (700, 'Preparing', 'Served', 13, '2026-12-05 20:49:00'), (700, 'Served', 'Closed', 18, '2026-12-05 21:57:00');
COMMIT;

-- order 701 | DineFlow Beşiktaş table 1 | 2026-12-05 21:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (701, 11, 13, NULL, '2026-12-05 21:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (701, 13, 1, NULL), (701, 11, 1, NULL), (701, 32, 1, NULL), (701, 29, 1, NULL), (701, 31, 1, NULL), (701, 26, 1, NULL), (701, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 701;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 701;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 701;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 701;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 701;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (701, 17, 727.00, 'Card', 'Completed', '2026-12-05 22:14:00'), (701, 17, 728.00, 'Cash', 'Completed', '2026-12-05 22:15:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 701;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (701, 'Pending', 'Preparing', 13, '2026-12-05 21:22:00'), (701, 'Preparing', 'Served', 13, '2026-12-05 21:45:00'), (701, 'Served', 'Closed', 17, '2026-12-05 22:16:00');
COMMIT;

-- order 708 | DineFlow Şişli table 3 | 2026-12-06 13:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (708, 22, 22, 24, '2026-12-06 13:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (708, 16, 1, NULL), (708, 14, 1, NULL), (708, 32, 2, NULL), (708, 26, 2, NULL), (708, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 708;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 708;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 708;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 708;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 708;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (708, 25, 1105.00, 'Card', 'Completed', '2026-12-06 14:52:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 708;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (708, 'Pending', 'Preparing', 22, '2026-12-06 13:50:00'), (708, 'Preparing', 'Served', 22, '2026-12-06 14:16:00'), (708, 'Served', 'Closed', 25, '2026-12-06 14:53:00');
COMMIT;

-- order 705 | DineFlow Kadıköy table 3 | 2026-12-06 13:53
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (705, 3, 5, NULL, '2026-12-06 13:53:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (705, 12, 1, NULL), (705, 19, 1, NULL), (705, 17, 1, NULL), (705, 30, 1, NULL), (705, 26, 1, NULL), (705, 32, 1, NULL), (705, 28, 1, NULL), (705, 31, 1, NULL), (705, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 705;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 705;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 705;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 705;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 705;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (705, 10, 1805.00, 'Card', 'Completed', '2026-12-06 15:19:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 705;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (705, 'Pending', 'Preparing', 5, '2026-12-06 13:57:00'), (705, 'Preparing', 'Served', 5, '2026-12-06 14:22:00'), (705, 'Served', 'Closed', 10, '2026-12-06 15:20:00');
COMMIT;

-- order 709 | DineFlow Şişli table 1 | 2026-12-06 18:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (709, 20, 21, 18, '2026-12-06 18:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (709, 10, 1, 'No tomatoes'), (709, 20, 1, 'Sauce on the side'), (709, 3, 1, NULL), (709, 4, 1, NULL), (709, 26, 1, NULL), (709, 31, 1, NULL), (709, 23, 1, NULL), (709, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 709;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 709;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 709;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 709;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 709;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (709, 25, 902.00, 'Card', 'Completed', '2026-12-06 20:24:00'), (709, 25, 903.00, 'Card', 'Completed', '2026-12-06 20:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 709;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (709, 'Pending', 'Preparing', 21, '2026-12-06 18:58:00'), (709, 'Preparing', 'Served', 21, '2026-12-06 19:28:00'), (709, 'Served', 'Closed', 25, '2026-12-06 20:26:00');
COMMIT;

-- order 707 | DineFlow Kadıköy table 2 | 2026-12-06 20:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (707, 2, 3, NULL, '2026-12-06 20:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (707, 5, 1, NULL), (707, 7, 1, NULL), (707, 32, 1, NULL), (707, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 707;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 707;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 707;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 707;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 707;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (707, 9, 460.00, 'Card', 'Completed', '2026-12-06 21:14:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 707;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (707, 'Pending', 'Preparing', 3, '2026-12-06 20:24:00'), (707, 'Preparing', 'Served', 3, '2026-12-06 20:47:00'), (707, 'Served', 'Closed', 9, '2026-12-06 21:15:00');
COMMIT;

-- order 706 | DineFlow Kadıköy table 1 | 2026-12-06 20:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (706, 1, 5, 5, '2026-12-06 20:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (706, 16, 1, NULL), (706, 20, 1, NULL), (706, 28, 1, NULL), (706, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 706;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 706;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 706;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 706;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 706;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (706, 9, 1065.00, 'Card', 'Completed', '2026-12-06 21:48:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 706;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (706, 'Pending', 'Preparing', 5, '2026-12-06 20:43:00'), (706, 'Preparing', 'Served', 5, '2026-12-06 20:59:00'), (706, 'Served', 'Closed', 9, '2026-12-06 21:49:00');
COMMIT;

-- order 713 | DineFlow Beşiktaş table 1 | 2026-12-07 11:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (713, 11, 12, NULL, '2026-12-07 11:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (713, 20, 1, NULL), (713, 1, 1, NULL), (713, 4, 1, NULL), (713, 7, 1, NULL), (713, 6, 1, NULL), (713, 28, 1, NULL), (713, 26, 1, NULL), (713, 27, 1, NULL), (713, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 713;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 713;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 713;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 713;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 713;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (713, 17, 650.00, 'Cash', 'Completed', '2026-12-07 12:40:00'), (713, 17, 650.00, 'Cash', 'Completed', '2026-12-07 12:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 713;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (713, 'Pending', 'Preparing', 12, '2026-12-07 11:55:00'), (713, 'Preparing', 'Served', 12, '2026-12-07 12:10:00'), (713, 'Served', 'Closed', 17, '2026-12-07 12:42:00');
COMMIT;

-- order 710 | DineFlow Kadıköy table 1 | 2026-12-07 12:20
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (710, 1, 4, 27, '2026-12-07 12:20:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (710, 16, 1, NULL), (710, 10, 1, NULL), (710, 26, 1, NULL), (710, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 710;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 710;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 710;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 710;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 710;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (710, 9, 1180.00, 'Other', 'Completed', '2026-12-07 13:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 710;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (710, 'Pending', 'Preparing', 4, '2026-12-07 12:23:00'), (710, 'Preparing', 'Served', 4, '2026-12-07 12:39:00'), (710, 'Served', 'Closed', 9, '2026-12-07 13:43:00');
COMMIT;

-- order 711 | DineFlow Kadıköy table 3 | 2026-12-07 13:41
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (711, 3, 3, 34, '2026-12-07 13:41:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (711, 13, 1, NULL), (711, 10, 1, 'Extra spicy'), (711, 15, 1, NULL), (711, 28, 1, NULL), (711, 31, 3, NULL), (711, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 711;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 711;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 711;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 711;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 711;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (711, 9, 1685.00, 'Card', 'Completed', '2026-12-07 14:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 711;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (711, 'Pending', 'Preparing', 3, '2026-12-07 13:47:00'), (711, 'Preparing', 'Served', 3, '2026-12-07 14:03:00'), (711, 'Served', 'Closed', 9, '2026-12-07 14:43:00');
COMMIT;

-- order 718 | DineFlow Şişli table 3 | 2026-12-07 13:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (718, 22, 21, 15, '2026-12-07 13:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (718, 17, 1, NULL), (718, 10, 1, NULL), (718, 13, 1, NULL), (718, 26, 1, NULL), (718, 32, 1, NULL), (718, 27, 1, NULL), (718, 31, 1, NULL), (718, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 718;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 718;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 718;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 718;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 718;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (718, 25, 1955.00, 'Card', 'Completed', '2026-12-07 14:32:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 718;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (718, 'Pending', 'Preparing', 21, '2026-12-07 13:47:00'), (718, 'Preparing', 'Served', 21, '2026-12-07 14:03:00'), (718, 'Served', 'Closed', 25, '2026-12-07 14:33:00');
COMMIT;

-- order 714 | DineFlow Beşiktaş table 3 | 2026-12-07 17:01
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (714, 13, 14, 21, '2026-12-07 17:01:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (714, 11, 1, NULL), (714, 15, 1, NULL), (714, 20, 1, NULL), (714, 16, 1, NULL), (714, 4, 1, NULL), (714, 9, 1, NULL), (714, 5, 2, NULL), (714, 31, 1, NULL), (714, 26, 2, NULL), (714, 27, 3, NULL), (714, 32, 1, NULL), (714, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 714;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 714;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 714;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 714;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 714;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (714, 17, 2855.00, 'Card', 'Completed', '2026-12-07 18:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 714;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (714, 'Pending', 'Preparing', 14, '2026-12-07 17:07:00'), (714, 'Preparing', 'Served', 14, '2026-12-07 17:24:00'), (714, 'Served', 'Closed', 17, '2026-12-07 18:26:00');
COMMIT;

-- order 719 | DineFlow Şişli table 1 | 2026-12-07 18:12
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (719, 20, 21, 21, '2026-12-07 18:12:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (719, 17, 1, NULL), (719, 19, 1, NULL), (719, 31, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 719;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 719;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 719;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 719;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 719;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (719, 25, 505.00, 'Cash', 'Completed', '2026-12-07 19:06:00'), (719, 25, 505.00, 'Card', 'Completed', '2026-12-07 19:07:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 719;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (719, 'Pending', 'Preparing', 21, '2026-12-07 18:15:00'), (719, 'Preparing', 'Served', 21, '2026-12-07 18:43:00'), (719, 'Served', 'Closed', 25, '2026-12-07 19:08:00');
COMMIT;

-- order 716 | DineFlow Beşiktaş table 3 | 2026-12-07 19:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (716, 13, 14, NULL, '2026-12-07 19:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (716, 16, 1, NULL), (716, 14, 1, NULL), (716, 20, 1, NULL), (716, 2, 3, NULL), (716, 1, 1, NULL), (716, 9, 1, NULL), (716, 6, 1, NULL), (716, 7, 1, NULL), (716, 26, 1, NULL), (716, 30, 2, NULL), (716, 28, 1, NULL), (716, 27, 2, NULL), (716, 31, 1, NULL), (716, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 716;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 716;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 716;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 716;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 716;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (716, 18, 2875.00, 'Card', 'Completed', '2026-12-07 20:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 716;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (716, 'Pending', 'Preparing', 14, '2026-12-07 19:10:00'), (716, 'Preparing', 'Served', 14, '2026-12-07 19:39:00'), (716, 'Served', 'Closed', 18, '2026-12-07 20:12:00');
COMMIT;

-- order 715 | DineFlow Beşiktaş table 1 | 2026-12-07 19:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (715, 11, 14, NULL, '2026-12-07 19:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (715, 12, 1, NULL), (715, 14, 1, NULL), (715, 2, 1, NULL), (715, 1, 1, NULL), (715, 30, 1, NULL), (715, 27, 1, NULL), (715, 31, 1, NULL), (715, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 715;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 715;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 715;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 715;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 715;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (715, 18, 1715.00, 'Cash', 'Completed', '2026-12-07 20:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 715;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (715, 'Pending', 'Preparing', 14, '2026-12-07 19:30:00'), (715, 'Preparing', 'Served', 14, '2026-12-07 19:44:00'), (715, 'Served', 'Closed', 18, '2026-12-07 20:43:00');
COMMIT;

-- order 712 | DineFlow Kadıköy table 3 | 2026-12-07 19:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (712, 3, 4, 3, '2026-12-07 19:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (712, 14, 2, 'No tomatoes'), (712, 12, 2, NULL), (712, 9, 2, NULL), (712, 31, 1, NULL), (712, 27, 1, NULL), (712, 28, 1, NULL), (712, 32, 2, NULL), (712, 30, 2, NULL), (712, 26, 1, NULL), (712, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 712;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 712;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 712;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 712;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 712;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (712, 9, 2425.00, 'Cash', 'Completed', '2026-12-07 21:06:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 712;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (712, 'Pending', 'Preparing', 4, '2026-12-07 19:34:00'), (712, 'Preparing', 'Served', 4, '2026-12-07 20:04:00'), (712, 'Served', 'Closed', 9, '2026-12-07 21:07:00');
COMMIT;

-- order 720 | DineFlow Şişli table 3 | 2026-12-07 20:36
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (720, 22, 22, NULL, '2026-12-07 20:36:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (720, 14, 1, NULL), (720, 20, 1, 'Extra spicy'), (720, 16, 1, NULL), (720, 32, 3, NULL), (720, 31, 1, NULL), (720, 30, 1, NULL), (720, 28, 1, NULL), (720, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 720;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 720;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 720;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 720;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 720;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (720, 25, 2195.00, 'Card', 'Completed', '2026-12-07 21:24:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 720;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (720, 'Pending', 'Preparing', 22, '2026-12-07 20:39:00'), (720, 'Preparing', 'Served', 22, '2026-12-07 20:56:00'), (720, 'Served', 'Closed', 25, '2026-12-07 21:25:00');
COMMIT;

-- order 717 | DineFlow Beşiktaş table 1 | 2026-12-07 20:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (717, 11, 13, NULL, '2026-12-07 20:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (717, 4, 1, NULL), (717, 3, 1, NULL), (717, 9, 1, NULL), (717, 7, 1, NULL), (717, 32, 1, NULL), (717, 26, 1, NULL), (717, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 717;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 717;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 717;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 717;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 717;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (717, 17, 990.00, 'Card', 'Completed', '2026-12-07 21:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 717;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (717, 'Pending', 'Preparing', 13, '2026-12-07 21:01:00'), (717, 'Preparing', 'Served', 13, '2026-12-07 21:24:00'), (717, 'Served', 'Closed', 17, '2026-12-07 21:51:00');
COMMIT;

-- order 721 | DineFlow Kadıköy table 1 | 2026-12-08 11:09
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (721, 1, 5, NULL, '2026-12-08 11:09:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (721, 11, 1, NULL), (721, 20, 1, NULL), (721, 1, 1, NULL), (721, 30, 1, NULL), (721, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 721;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 721;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 721;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 721;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 721;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (721, 9, 570.00, 'Cash', 'Completed', '2026-12-08 12:39:00'), (721, 9, 570.00, 'Card', 'Completed', '2026-12-08 12:40:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 721;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (721, 'Pending', 'Preparing', 5, '2026-12-08 11:13:00'), (721, 'Preparing', 'Served', 5, '2026-12-08 11:37:00'), (721, 'Served', 'Closed', 9, '2026-12-08 12:41:00');
COMMIT;

-- order 724 | DineFlow Beşiktaş table 3 | 2026-12-08 13:17
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (724, 13, 12, 2, '2026-12-08 13:17:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (724, 20, 1, NULL), (724, 19, 1, 'No tomatoes'), (724, 14, 1, NULL), (724, 1, 4, NULL), (724, 9, 1, NULL), (724, 31, 2, NULL), (724, 28, 1, NULL), (724, 32, 1, NULL), (724, 26, 2, NULL), (724, 22, 1, NULL), (724, 24, 1, NULL), (724, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 724;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 724;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 724;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 724;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 724;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (724, 18, 2810.00, 'Card', 'Completed', '2026-12-08 14:22:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 724;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (724, 'Pending', 'Preparing', 12, '2026-12-08 13:20:00'), (724, 'Preparing', 'Served', 12, '2026-12-08 13:47:00'), (724, 'Served', 'Closed', 18, '2026-12-08 14:23:00');
COMMIT;

-- order 722 | DineFlow Kadıköy table 3 | 2026-12-08 13:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (722, 3, 3, 24, '2026-12-08 13:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (722, 13, 1, 'No onions'), (722, 19, 1, NULL), (722, 1, 2, NULL), (722, 4, 1, NULL), (722, 2, 1, NULL), (722, 7, 1, NULL), (722, 26, 2, NULL), (722, 28, 2, NULL), (722, 27, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 722;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 722;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 722;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 722;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 722;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (722, 10, 2100.00, 'Cash', 'Completed', '2026-12-08 15:11:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 722;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (722, 'Pending', 'Preparing', 3, '2026-12-08 13:53:00'), (722, 'Preparing', 'Served', 3, '2026-12-08 14:08:00'), (722, 'Served', 'Closed', 10, '2026-12-08 15:12:00');
COMMIT;

-- order 725 | DineFlow Şişli table 3 | 2026-12-08 14:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (725, 22, 20, NULL, '2026-12-08 14:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (725, 16, 1, NULL), (725, 13, 1, NULL), (725, 14, 1, NULL), (725, 8, 1, NULL), (725, 6, 1, NULL), (725, 27, 1, NULL), (725, 26, 3, NULL), (725, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 725;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 725;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 725;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 725;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 725;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (725, 25, 2000.00, 'Cash', 'Completed', '2026-12-08 16:16:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 725;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (725, 'Pending', 'Preparing', 20, '2026-12-08 14:55:00'), (725, 'Preparing', 'Served', 20, '2026-12-08 15:19:00'), (725, 'Served', 'Closed', 25, '2026-12-08 16:17:00');
COMMIT;

-- order 726 | DineFlow Şişli table 4 | 2026-12-08 15:08
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (726, 23, 20, NULL, '2026-12-08 15:08:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (726, 21, 1, NULL), (726, 14, 2, NULL), (726, 31, 1, NULL), (726, 28, 4, NULL), (726, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 726;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 726;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 726;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 726;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 726;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (726, 25, 1745.00, 'Cash', 'Completed', '2026-12-08 16:28:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 726;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (726, 'Pending', 'Preparing', 20, '2026-12-08 15:13:00'), (726, 'Preparing', 'Served', 20, '2026-12-08 15:30:00'), (726, 'Served', 'Closed', 25, '2026-12-08 16:29:00');
COMMIT;

-- order 727 | DineFlow Şişli table 3 | 2026-12-08 18:39
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (727, 22, 21, NULL, '2026-12-08 18:39:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (727, 17, 1, NULL), (727, 11, 1, NULL), (727, 10, 1, NULL), (727, 4, 1, NULL), (727, 29, 1, NULL), (727, 32, 1, NULL), (727, 27, 2, NULL), (727, 31, 1, NULL), (727, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 727;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 727;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 727;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 727;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 727;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (727, 25, 2055.00, 'Cash', 'Completed', '2026-12-08 19:25:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 727;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (727, 'Pending', 'Preparing', 21, '2026-12-08 18:43:00'), (727, 'Preparing', 'Served', 21, '2026-12-08 18:59:00'), (727, 'Served', 'Closed', 25, '2026-12-08 19:26:00');
COMMIT;

-- order 723 | DineFlow Kadıköy table 1 | 2026-12-08 20:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (723, 1, 5, 8, '2026-12-08 20:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (723, 13, 1, NULL), (723, 12, 1, NULL), (723, 7, 1, NULL), (723, 5, 1, NULL), (723, 26, 1, NULL), (723, 27, 3, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 723;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 723;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 723;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 723;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 723;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (723, 9, 1620.00, 'Cash', 'Completed', '2026-12-08 21:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 723;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (723, 'Pending', 'Preparing', 5, '2026-12-08 20:12:00'), (723, 'Preparing', 'Served', 5, '2026-12-08 20:40:00'), (723, 'Served', 'Closed', 9, '2026-12-08 21:30:00');
COMMIT;

-- order 731 | DineFlow Beşiktaş table 1 | 2026-12-09 12:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (731, 11, 14, NULL, '2026-12-09 12:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (731, 13, 1, NULL), (731, 1, 1, NULL), (731, 7, 1, NULL), (731, 9, 1, NULL), (731, 26, 2, NULL), (731, 22, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 731;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 731;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 731;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 731;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 731;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (731, 18, 1610.00, 'Cash', 'Completed', '2026-12-09 14:34:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 731;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (731, 'Pending', 'Preparing', 14, '2026-12-09 13:00:00'), (731, 'Preparing', 'Served', 14, '2026-12-09 13:28:00'), (731, 'Served', 'Closed', 18, '2026-12-09 14:35:00');
COMMIT;

-- order 732 | DineFlow Beşiktaş table 3 | 2026-12-09 13:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (732, 13, 14, NULL, '2026-12-09 13:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (732, 10, 1, NULL), (732, 20, 1, 'No tomatoes'), (732, 19, 1, NULL), (732, 1, 1, NULL), (732, 4, 2, NULL), (732, 31, 1, NULL), (732, 30, 1, NULL), (732, 27, 1, NULL), (732, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 732;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 732;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 732;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 732;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 732;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (732, 17, 2365.00, 'Card', 'Completed', '2026-12-09 14:45:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 732;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (732, 'Pending', 'Preparing', 14, '2026-12-09 13:34:00'), (732, 'Preparing', 'Served', 14, '2026-12-09 13:57:00'), (732, 'Served', 'Closed', 17, '2026-12-09 14:46:00');
COMMIT;

-- order 728 | DineFlow Kadıköy table 3 | 2026-12-09 14:44
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (728, 3, 3, NULL, '2026-12-09 14:44:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (728, 16, 1, NULL), (728, 13, 1, NULL), (728, 2, 1, NULL), (728, 4, 1, NULL), (728, 8, 1, NULL), (728, 7, 1, NULL), (728, 30, 1, NULL), (728, 26, 1, NULL), (728, 31, 1, NULL), (728, 32, 2, NULL), (728, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 728;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 728;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 728;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 728;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 728;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (728, 9, 2325.00, 'Card', 'Completed', '2026-12-09 16:13:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 728;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (728, 'Pending', 'Preparing', 3, '2026-12-09 14:50:00'), (728, 'Preparing', 'Served', 3, '2026-12-09 15:19:00'), (728, 'Served', 'Closed', 9, '2026-12-09 16:14:00');
COMMIT;

-- order 729 | DineFlow Kadıköy table 1 | 2026-12-09 17:35
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (729, 1, 5, NULL, '2026-12-09 17:35:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (729, 12, 1, NULL), (729, 8, 1, NULL), (729, 5, 1, NULL), (729, 32, 1, NULL), (729, 28, 2, NULL), (729, 29, 1, NULL), (729, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 729;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 729;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 729;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 729;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 729;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (729, 9, 1210.00, 'Card', 'Failed', '2026-12-09 18:29:00'), (729, 9, 1210.00, 'Cash', 'Completed', '2026-12-09 18:30:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 729;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (729, 'Pending', 'Preparing', 5, '2026-12-09 17:37:00'), (729, 'Preparing', 'Served', 5, '2026-12-09 17:55:00'), (729, 'Served', 'Closed', 9, '2026-12-09 18:31:00');
COMMIT;

-- order 730 | DineFlow Kadıköy table 6 | 2026-12-09 18:57
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (730, 6, 4, 2, '2026-12-09 18:57:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (730, 10, 1, NULL), (730, 20, 1, NULL), (730, 12, 1, NULL), (730, 19, 1, NULL), (730, 2, 1, NULL), (730, 1, 1, NULL), (730, 26, 3, NULL), (730, 32, 2, NULL), (730, 28, 2, NULL), (730, 31, 1, NULL), (730, 29, 1, NULL), (730, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 730;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 730;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 730;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 730;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 730;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (730, 9, 2795.00, 'Cash', 'Completed', '2026-12-09 19:56:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 730;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (730, 'Pending', 'Preparing', 4, '2026-12-09 19:00:00'), (730, 'Preparing', 'Served', 4, '2026-12-09 19:31:00'), (730, 'Served', 'Closed', 9, '2026-12-09 19:57:00');
COMMIT;

-- order 733 | DineFlow Şişli table 3 | 2026-12-09 19:14
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (733, 22, 20, NULL, '2026-12-09 19:14:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (733, 13, 1, NULL), (733, 20, 1, NULL), (733, 12, 1, NULL), (733, 17, 1, NULL), (733, 1, 2, NULL), (733, 3, 1, NULL), (733, 7, 1, NULL), (733, 28, 2, NULL), (733, 26, 2, NULL), (733, 31, 1, NULL), (733, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 733;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 733;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 733;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 733;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 733;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (733, 25, 2885.00, 'Card', 'Completed', '2026-12-09 20:43:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 733;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (733, 'Pending', 'Preparing', 20, '2026-12-09 19:19:00'), (733, 'Preparing', 'Served', 20, '2026-12-09 19:35:00'), (733, 'Served', 'Closed', 25, '2026-12-09 20:44:00');
COMMIT;

-- order 735 | DineFlow Kadıköy table 4 | 2026-12-10 12:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (735, 4, 3, 12, '2026-12-10 12:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (735, 16, 1, NULL), (735, 4, 1, NULL), (735, 2, 1, NULL), (735, 1, 1, NULL), (735, 27, 3, NULL), (735, 28, 2, NULL), (735, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 735;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 735;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 735;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 735;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 735;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (735, 9, 1570.00, 'Card', 'Completed', '2026-12-10 13:21:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 735;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (735, 'Pending', 'Preparing', 3, '2026-12-10 12:29:00'), (735, 'Preparing', 'Served', 3, '2026-12-10 12:54:00'), (735, 'Served', 'Closed', 9, '2026-12-10 13:22:00');
COMMIT;

-- order 734 | DineFlow Kadıköy table 3 | 2026-12-10 12:49
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (734, 3, 4, 6, '2026-12-10 12:49:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (734, 20, 2, NULL), (734, 13, 1, NULL), (734, 1, 1, NULL), (734, 31, 1, NULL), (734, 29, 2, NULL), (734, 22, 2, NULL), (734, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 734;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 734;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 734;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 734;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 734;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (734, 9, 2555.00, 'Card', 'Completed', '2026-12-10 14:10:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 734;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (734, 'Pending', 'Preparing', 4, '2026-12-10 12:55:00'), (734, 'Preparing', 'Served', 4, '2026-12-10 13:18:00'), (734, 'Served', 'Closed', 9, '2026-12-10 14:11:00');
COMMIT;

-- order 738 | DineFlow Beşiktaş table 1 | 2026-12-10 13:58
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (738, 11, 14, NULL, '2026-12-10 13:58:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (738, 10, 1, 'Well done'), (738, 2, 1, NULL), (738, 7, 1, NULL), (738, 26, 1, NULL), (738, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 738;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 738;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 738;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 738;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 738;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (738, 18, 980.00, 'Cash', 'Completed', '2026-12-10 15:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 738;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (738, 'Pending', 'Preparing', 14, '2026-12-10 14:04:00'), (738, 'Preparing', 'Served', 14, '2026-12-10 14:32:00'), (738, 'Served', 'Closed', 18, '2026-12-10 15:04:00');
COMMIT;

-- order 739 | DineFlow Beşiktaş table 2 | 2026-12-10 15:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (739, 12, 13, NULL, '2026-12-10 15:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (739, 19, 1, NULL), (739, 15, 1, NULL), (739, 8, 1, NULL), (739, 7, 1, NULL), (739, 31, 1, NULL), (739, 26, 1, NULL), (739, 30, 1, NULL), (739, 28, 1, NULL), (739, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 739;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 739;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 739;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 739;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 739;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (739, 18, 1585.00, 'Other', 'Completed', '2026-12-10 16:03:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 739;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (739, 'Pending', 'Preparing', 13, '2026-12-10 15:08:00'), (739, 'Preparing', 'Served', 13, '2026-12-10 15:25:00'), (739, 'Served', 'Closed', 18, '2026-12-10 16:04:00');
COMMIT;

-- order 736 | DineFlow Kadıköy table 1 | 2026-12-10 19:04
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (736, 1, 5, NULL, '2026-12-10 19:04:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (736, 19, 1, NULL), (736, 11, 1, NULL), (736, 26, 2, NULL), (736, 31, 1, NULL), (736, 28, 1, NULL), (736, 24, 1, NULL), (736, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 736;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 736;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 736;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 736;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 736;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (736, 10, 1375.00, 'Card', 'Completed', '2026-12-10 20:08:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 736;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (736, 'Pending', 'Preparing', 5, '2026-12-10 19:06:00'), (736, 'Preparing', 'Served', 5, '2026-12-10 19:29:00'), (736, 'Served', 'Closed', 10, '2026-12-10 20:09:00');
COMMIT;

-- order 740 | DineFlow Şişli table 1 | 2026-12-10 19:29
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (740, 20, 20, NULL, '2026-12-10 19:29:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (740, 19, 2, NULL), (740, 1, 1, NULL), (740, 2, 1, NULL), (740, 8, 1, NULL), (740, 9, 1, NULL), (740, 26, 1, NULL), (740, 29, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 740;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 740;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 740;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 740;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 740;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (740, 25, 1520.00, 'Cash', 'Completed', '2026-12-10 20:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 740;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (740, 'Pending', 'Preparing', 20, '2026-12-10 19:31:00'), (740, 'Preparing', 'Served', 20, '2026-12-10 19:49:00'), (740, 'Served', 'Closed', 25, '2026-12-10 20:50:00');
COMMIT;

-- order 737 | DineFlow Kadıköy table 3 | 2026-12-10 21:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (737, 3, 4, NULL, '2026-12-10 21:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (737, 15, 2, NULL), (737, 19, 1, NULL), (737, 10, 1, NULL), (737, 2, 1, NULL), (737, 4, 2, NULL), (737, 1, 1, NULL), (737, 9, 1, NULL), (737, 5, 1, NULL), (737, 6, 1, NULL), (737, 27, 1, NULL), (737, 32, 3, NULL), (737, 26, 1, NULL), (737, 28, 2, NULL), (737, 22, 2, NULL), (737, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 737;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 737;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 737;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 737;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 737;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (737, 9, 3850.00, 'Card', 'Completed', '2026-12-10 22:44:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 737;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (737, 'Pending', 'Preparing', 4, '2026-12-10 21:22:00'), (737, 'Preparing', 'Served', 4, '2026-12-10 21:47:00'), (737, 'Served', 'Closed', 9, '2026-12-10 22:45:00');
COMMIT;

-- order 741 | DineFlow Kadıköy table 3 | 2026-12-11 12:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (741, 3, 3, NULL, '2026-12-11 12:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (741, 15, 1, NULL), (741, 20, 1, NULL), (741, 10, 1, NULL), (741, 12, 1, NULL), (741, 9, 1, NULL), (741, 8, 1, NULL), (741, 27, 1, NULL), (741, 26, 2, NULL), (741, 28, 1, NULL), (741, 31, 1, NULL), (741, 32, 1, NULL), (741, 22, 2, NULL), (741, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 741;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 741;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 741;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 741;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 741;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (741, 9, 3145.00, 'Card', 'Completed', '2026-12-11 13:41:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 741;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (741, 'Pending', 'Preparing', 3, '2026-12-11 12:30:00'), (741, 'Preparing', 'Served', 3, '2026-12-11 12:47:00'), (741, 'Served', 'Closed', 9, '2026-12-11 13:42:00');
COMMIT;

-- order 742 | DineFlow Kadıköy table 1 | 2026-12-11 12:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (742, 1, 5, 2, '2026-12-11 12:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (742, 17, 1, 'Well done'), (742, 12, 1, NULL), (742, 3, 1, NULL), (742, 1, 1, NULL), (742, 28, 1, NULL), (742, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 742;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 742;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 742;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 742;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 742;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (742, 10, 1330.00, 'Card', 'Completed', '2026-12-11 14:00:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 742;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (742, 'Pending', 'Preparing', 5, '2026-12-11 13:00:00'), (742, 'Preparing', 'Served', 5, '2026-12-11 13:27:00'), (742, 'Served', 'Closed', 10, '2026-12-11 14:01:00');
COMMIT;

-- order 743 | DineFlow Kadıköy table 4 | 2026-12-11 13:50
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (743, 4, 5, 3, '2026-12-11 13:50:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (743, 16, 1, 'Sauce on the side'), (743, 12, 1, NULL), (743, 1, 1, NULL), (743, 2, 2, NULL), (743, 4, 1, NULL), (743, 26, 2, NULL), (743, 27, 1, NULL), (743, 28, 1, NULL), (743, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 743;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 743;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 743;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 743;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 743;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (743, 9, 862.00, 'Card', 'Completed', '2026-12-11 14:46:00'), (743, 9, 863.00, 'Card', 'Completed', '2026-12-11 14:47:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 743;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (743, 'Pending', 'Preparing', 5, '2026-12-11 13:55:00'), (743, 'Preparing', 'Served', 5, '2026-12-11 14:11:00'), (743, 'Served', 'Closed', 9, '2026-12-11 14:48:00');
COMMIT;

-- order 745 | DineFlow Kadıköy table 3 | 2026-12-11 17:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (745, 3, 4, 32, '2026-12-11 17:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (745, 20, 1, NULL), (745, 21, 1, 'No tomatoes'), (745, 2, 1, NULL), (745, 8, 1, NULL), (745, 30, 1, NULL), (745, 32, 1, NULL), (745, 31, 2, NULL), (745, 24, 1, NULL), (745, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 745;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 745;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 745;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 745;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 745;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (745, 9, 2170.00, 'Cash', 'Completed', '2026-12-11 18:50:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 745;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (745, 'Pending', 'Preparing', 4, '2026-12-11 17:46:00'), (745, 'Preparing', 'Served', 4, '2026-12-11 18:01:00'), (745, 'Served', 'Closed', 9, '2026-12-11 18:51:00');
COMMIT;

-- order 744 | DineFlow Kadıköy table 1 | 2026-12-11 17:43
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (744, 1, 5, NULL, '2026-12-11 17:43:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (744, 13, 1, NULL), (744, 2, 1, NULL), (744, 26, 1, NULL), (744, 28, 1, NULL), (744, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 744;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 744;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 744;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 744;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 744;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (744, 10, 525.00, 'Card', 'Completed', '2026-12-11 18:56:00'), (744, 10, 525.00, 'Cash', 'Completed', '2026-12-11 18:57:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 744;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (744, 'Pending', 'Preparing', 5, '2026-12-11 17:49:00'), (744, 'Preparing', 'Served', 5, '2026-12-11 18:06:00'), (744, 'Served', 'Closed', 10, '2026-12-11 18:58:00');
COMMIT;

-- order 748 | DineFlow Şişli table 3 | 2026-12-11 20:05
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (748, 22, 21, NULL, '2026-12-11 20:05:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (748, 11, 1, NULL), (748, 13, 1, NULL), (748, 16, 1, NULL), (748, 4, 2, NULL), (748, 6, 1, NULL), (748, 9, 1, NULL), (748, 26, 1, NULL), (748, 32, 1, NULL), (748, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 748;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 748;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 748;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 748;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 748;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (748, 25, 2235.00, 'Card', 'Completed', '2026-12-11 20:58:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 748;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (748, 'Pending', 'Preparing', 21, '2026-12-11 20:09:00'), (748, 'Preparing', 'Served', 21, '2026-12-11 20:29:00'), (748, 'Served', 'Closed', 25, '2026-12-11 20:59:00');
COMMIT;

-- order 746 | DineFlow Kadıköy table 3 | 2026-12-11 20:47
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (746, 3, 4, NULL, '2026-12-11 20:47:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (746, 14, 1, NULL), (746, 16, 1, NULL), (746, 15, 1, NULL), (746, 27, 1, NULL), (746, 31, 1, NULL), (746, 28, 1, NULL), (746, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 746;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 746;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 746;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 746;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 746;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (746, 10, 1445.00, 'Other', 'Completed', '2026-12-11 22:09:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 746;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (746, 'Pending', 'Preparing', 4, '2026-12-11 20:53:00'), (746, 'Preparing', 'Served', 4, '2026-12-11 21:14:00'), (746, 'Served', 'Closed', 10, '2026-12-11 22:10:00');
COMMIT;

-- order 747 | DineFlow Kadıköy table 4 | 2026-12-11 21:19
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (747, 4, 4, NULL, '2026-12-11 21:19:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (747, 14, 1, NULL), (747, 17, 1, NULL), (747, 16, 1, NULL), (747, 27, 1, NULL), (747, 31, 1, NULL), (747, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 747;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 747;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 747;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 747;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 747;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (747, 10, 1555.00, 'Card', 'Completed', '2026-12-11 22:33:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 747;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (747, 'Pending', 'Preparing', 4, '2026-12-11 21:24:00'), (747, 'Preparing', 'Served', 4, '2026-12-11 21:42:00'), (747, 'Served', 'Closed', 10, '2026-12-11 22:34:00');
COMMIT;

-- order 761 | DineFlow Şişli table 1 | 2026-12-12 12:42
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (761, 20, 20, NULL, '2026-12-12 12:42:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (761, 13, 1, NULL), (761, 8, 2, NULL), (761, 31, 1, NULL), (761, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 761;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 761;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 761;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 761;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 761;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (761, 25, 985.00, 'Card', 'Completed', '2026-12-12 13:29:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 761;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (761, 'Pending', 'Preparing', 20, '2026-12-12 12:45:00'), (761, 'Preparing', 'Served', 20, '2026-12-12 12:58:00'), (761, 'Served', 'Closed', 25, '2026-12-12 13:30:00');
COMMIT;

-- order 755 | DineFlow Beşiktaş table 4 | 2026-12-12 12:51
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (755, 14, 12, NULL, '2026-12-12 12:51:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (755, 16, 1, NULL), (755, 21, 1, NULL), (755, 26, 5, NULL), (755, 32, 1, NULL), (755, 24, 1, NULL), (755, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 755;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 755;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 755;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 755;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 755;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (755, 18, 2170.00, 'Cash', 'Completed', '2026-12-12 13:49:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 755;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (755, 'Pending', 'Preparing', 12, '2026-12-12 12:57:00'), (755, 'Preparing', 'Served', 12, '2026-12-12 13:18:00'), (755, 'Served', 'Closed', 18, '2026-12-12 13:50:00');
COMMIT;

-- order 754 | DineFlow Beşiktaş table 3 | 2026-12-12 12:56
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (754, 13, 13, NULL, '2026-12-12 12:56:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (754, 12, 1, NULL), (754, 17, 1, NULL), (754, 7, 1, NULL), (754, 31, 1, NULL), (754, 29, 1, NULL), (754, 32, 1, NULL), (754, 26, 1, NULL), (754, 22, 2, NULL), (754, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 754;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 754;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 754;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 754;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 754;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (754, 18, 1955.00, 'Card', 'Completed', '2026-12-12 14:27:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 754;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (754, 'Pending', 'Preparing', 13, '2026-12-12 13:01:00'), (754, 'Preparing', 'Served', 13, '2026-12-12 13:26:00'), (754, 'Served', 'Closed', 18, '2026-12-12 14:28:00');
COMMIT;

-- order 749 | DineFlow Kadıköy table 1 | 2026-12-12 13:10
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (749, 1, 4, 31, '2026-12-12 13:10:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (749, 10, 1, NULL), (749, 4, 1, NULL), (749, 7, 1, NULL), (749, 6, 1, NULL), (749, 26, 1, NULL), (749, 32, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 749;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 749;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 749;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 749;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 749;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (749, 9, 1130.00, 'Card', 'Completed', '2026-12-12 13:59:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 749;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (749, 'Pending', 'Preparing', 4, '2026-12-12 13:13:00'), (749, 'Preparing', 'Served', 4, '2026-12-12 13:33:00'), (749, 'Served', 'Closed', 9, '2026-12-12 14:00:00');
COMMIT;

-- order 762 | DineFlow Şişli table 3 | 2026-12-12 14:45
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (762, 22, 22, NULL, '2026-12-12 14:45:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (762, 21, 1, NULL), (762, 16, 1, NULL), (762, 13, 1, NULL), (762, 2, 2, NULL), (762, 27, 3, NULL), (762, 28, 2, NULL), (762, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 762;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 762;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 762;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 762;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 762;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (762, 25, 2590.00, 'Card', 'Completed', '2026-12-12 15:42:00');
UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = 762;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (762, 'Pending', 'Preparing', 22, '2026-12-12 14:50:00'), (762, 'Preparing', 'Served', 22, '2026-12-12 15:05:00'), (762, 'Served', 'Closed', 25, '2026-12-12 15:43:00');
COMMIT;

-- order 756 | DineFlow Beşiktaş table 1 | 2026-12-12 18:55
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (756, 11, 14, 26, '2026-12-12 18:55:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (756, 14, 1, NULL), (756, 12, 1, NULL), (756, 1, 1, NULL), (756, 2, 1, NULL), (756, 31, 1, NULL), (756, 32, 1, NULL), (756, 27, 1, NULL), (756, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 756;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 756;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 756;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 756;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 756;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (756, 'Pending', 'Preparing', 14, '2026-12-12 18:58:00'), (756, 'Preparing', 'Served', 14, '2026-12-12 19:15:00');
COMMIT;

-- order 765 | DineFlow Şişli table 8 | 2026-12-12 19:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (765, 27, 21, NULL, '2026-12-12 19:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (765, 14, 1, NULL), (765, 13, 1, NULL), (765, 9, 1, NULL), (765, 6, 1, NULL), (765, 26, 1, NULL), (765, 31, 1, NULL), (765, 28, 1, NULL), (765, 24, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 765;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 765;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 765;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 765;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 765;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (765, 'Pending', 'Preparing', 21, '2026-12-12 19:16:00'), (765, 'Preparing', 'Served', 21, '2026-12-12 19:30:00');
COMMIT;

-- order 750 | DineFlow Kadıköy table 3 | 2026-12-12 19:13
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (750, 3, 3, NULL, '2026-12-12 19:13:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (750, 20, 1, NULL), (750, 13, 1, NULL), (750, 6, 1, NULL), (750, 29, 1, NULL), (750, 27, 1, NULL), (750, 32, 1, NULL), (750, 26, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 750;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 750;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 750;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 750;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 750;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (750, 'Pending', 'Preparing', 3, '2026-12-12 19:16:00'), (750, 'Preparing', 'Served', 3, '2026-12-12 19:33:00');
COMMIT;

-- order 751 | DineFlow Kadıköy table 6 | 2026-12-12 19:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (751, 6, 5, NULL, '2026-12-12 19:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (751, 10, 1, NULL), (751, 19, 2, 'Sauce on the side'), (751, 12, 1, NULL), (751, 14, 1, NULL), (751, 17, 1, NULL), (751, 5, 1, NULL), (751, 32, 2, NULL), (751, 26, 2, NULL), (751, 29, 3, NULL), (751, 31, 2, NULL), (751, 30, 1, NULL), (751, 28, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 751;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 751;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 751;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 751;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 751;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (751, 'Pending', 'Preparing', 5, '2026-12-12 19:21:00'), (751, 'Preparing', 'Served', 5, '2026-12-12 19:47:00');
COMMIT;

-- order 753 | DineFlow Kadıköy table 5 | 2026-12-12 19:18
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (753, 5, 3, NULL, '2026-12-12 19:18:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (753, 20, 1, NULL), (753, 15, 1, 'Well done'), (753, 1, 1, NULL), (753, 2, 1, NULL), (753, 9, 1, NULL), (753, 5, 1, NULL), (753, 32, 1, NULL), (753, 28, 1, NULL), (753, 27, 1, NULL), (753, 31, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 753;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 753;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 753;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 753;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 753;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (753, 'Pending', 'Preparing', 3, '2026-12-12 19:24:00'), (753, 'Preparing', 'Served', 3, '2026-12-12 19:48:00');
COMMIT;

-- order 758 | DineFlow Beşiktaş table 3 | 2026-12-12 19:22
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (758, 13, 12, 23, '2026-12-12 19:22:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (758, 11, 1, NULL), (758, 20, 2, NULL), (758, 2, 1, NULL), (758, 4, 1, NULL), (758, 29, 2, NULL), (758, 27, 2, NULL), (758, 32, 1, NULL), (758, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 758;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 758;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 758;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 758;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 758;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (758, 'Pending', 'Preparing', 12, '2026-12-12 19:24:00'), (758, 'Preparing', 'Served', 12, '2026-12-12 19:51:00');
COMMIT;

-- order 759 | DineFlow Beşiktaş table 8 | 2026-12-12 19:23
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (759, 18, 14, NULL, '2026-12-12 19:23:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (759, 17, 1, NULL), (759, 4, 1, NULL), (759, 9, 1, NULL), (759, 26, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 759;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 759;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 759;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 759;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 759;
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (759, 'Pending', 'Preparing', 14, '2026-12-12 19:25:00'), (759, 'Preparing', 'Served', 14, '2026-12-12 19:44:00');
COMMIT;

-- order 752 | DineFlow Kadıköy table 4 | 2026-12-12 19:27
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (752, 4, 5, 43, '2026-12-12 19:27:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (752, 19, 1, NULL), (752, 14, 1, NULL), (752, 17, 1, NULL), (752, 1, 2, NULL), (752, 3, 1, NULL), (752, 26, 2, NULL), (752, 30, 1, NULL), (752, 22, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 752;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 752;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 752;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 752;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 752;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (752, 9, 1090.00, 'Cash', 'Completed', '2026-12-12 20:38:00');
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (752, 'Pending', 'Preparing', 5, '2026-12-12 19:32:00'), (752, 'Preparing', 'Served', 5, '2026-12-12 19:51:00');
COMMIT;

-- order 757 | DineFlow Beşiktaş table 2 | 2026-12-12 19:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (757, 12, 14, 14, '2026-12-12 19:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (757, 16, 1, NULL), (757, 7, 1, NULL), (757, 9, 1, NULL), (757, 26, 1, NULL), (757, 32, 1, NULL), (757, 23, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 757;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 757;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 757;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 757;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 757;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (757, 17, 705.00, 'Cash', 'Completed', '2026-12-12 20:38:00');
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (757, 'Pending', 'Preparing', 14, '2026-12-12 19:33:00'), (757, 'Preparing', 'Served', 14, '2026-12-12 20:00:00');
COMMIT;

-- order 763 | DineFlow Şişli table 1 | 2026-12-12 19:31
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (763, 20, 20, 29, '2026-12-12 19:31:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (763, 16, 1, NULL), (763, 7, 1, NULL), (763, 26, 1, NULL), (763, 27, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 763;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 763;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 763;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 763;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 763;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (763, 25, 410.00, 'Cash', 'Completed', '2026-12-12 20:55:00');
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (763, 'Pending', 'Preparing', 20, '2026-12-12 19:36:00'), (763, 'Preparing', 'Served', 20, '2026-12-12 20:06:00');
COMMIT;

-- order 764 | DineFlow Şişli table 2 | 2026-12-12 19:40
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (764, 21, 22, NULL, '2026-12-12 19:40:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (764, 12, 1, NULL), (764, 4, 1, NULL), (764, 27, 1, NULL), (764, 28, 2, NULL), (764, 26, 1, NULL), (764, 24, 2, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 764;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 764;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 764;
UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = 764;
UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = 764;
INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES (764, 25, 535.00, 'Cash', 'Completed', '2026-12-12 21:07:00');
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (764, 'Pending', 'Preparing', 22, '2026-12-12 19:46:00'), (764, 'Preparing', 'Served', 22, '2026-12-12 20:12:00');
COMMIT;

-- order 766 | DineFlow Şişli table 3 | 2026-12-12 20:06
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (766, 22, 22, NULL, '2026-12-12 20:06:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (766, 11, 1, NULL), (766, 15, 1, NULL), (766, 4, 1, NULL), (766, 2, 1, NULL), (766, 8, 1, NULL), (766, 7, 1, NULL), (766, 27, 3, NULL), (766, 26, 1, NULL), (766, 24, 1, NULL), (766, 23, 1, NULL);
UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = 766;
UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = 766;
UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = 766 AND MenuItemID IN (11, 15, 4, 2, 8);
INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES (766, 'Pending', 'Preparing', 22, '2026-12-12 20:09:00');
COMMIT;

-- order 760 | DineFlow Beşiktaş table 4 | 2026-12-12 20:11
INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES (760, 14, 12, NULL, '2026-12-12 20:11:00');
INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES (760, 21, 1, NULL), (760, 19, 1, NULL), (760, 3, 1, NULL), (760, 2, 1, NULL), (760, 5, 2, NULL), (760, 27, 2, NULL), (760, 26, 1, NULL), (760, 30, 1, NULL), (760, 24, 1, NULL), (760, 23, 1, NULL);
COMMIT;

SET autocommit = 1;
-- 766 orders generated; still open on 2026-12-12: 750, 751, 752, 753, 756, 757, 758, 759, 760, 763, 764, 765, 766
-- End of 02_data_seed.sql
