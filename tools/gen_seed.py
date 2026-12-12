"""Generates sql/02_data_seed.sql for DineFlow.

Every order is written in the order a real restaurant would produce it
(open -> lines -> kitchen -> served -> paid -> closed), so the seed passes
every trigger in 01_schema_ddl.sql. Run:  python3 tools/gen_seed.py
"""
import random
from datetime import datetime, timedelta, date

import bcrypt

random.seed(2026)
OUT = 'sql/02_data_seed.sql'
START = date(2026, 9, 14)          # 90 days of history
TODAY = date(2026, 12, 12)
NOW = datetime(2026, 12, 12, 20, 15)

# ---------------------------------------------------------------- master data
branches = [  # id, name, address, phone, traffic weight
    (1, 'DineFlow Kadıköy', 'Caferağa Mah. Moda Cad. No:42, Kadıköy, İstanbul', '+902163450101', 1.35),
    (2, 'DineFlow Beşiktaş', 'Sinanpaşa Mah. Ortabahçe Cad. No:17, Beşiktaş, İstanbul', '+902122270202', 1.10),
    (3, 'DineFlow Şişli', 'Halaskargazi Cad. No:210, Şişli, İstanbul', '+902122310303', 0.85),
    (4, 'DineFlow Ankara Kızılay', 'Ziya Gökalp Cad. No:8, Çankaya, Ankara', '+903124180404', 0.60),
]
BRANCH4_CLOSED = date(2026, 10, 31)   # branch 4 stops trading, deactivated Nov 1

tables_per_branch = {1: 10, 2: 9, 3: 8, 4: 6}
capacities = [2, 2, 4, 4, 4, 6, 4, 2, 8, 4]

first_m = ['Ahmet', 'Mehmet', 'Mustafa', 'Emre', 'Burak', 'Can', 'Kerem', 'Murat', 'Oğuz', 'Serkan', 'Hakan', 'Onur', 'Tolga', 'Barış', 'Cem', 'Deniz']
first_f = ['Ayşe', 'Elif', 'Zeynep', 'Merve', 'Esra', 'Selin', 'Büşra', 'Ceren', 'Gizem', 'İrem', 'Damla', 'Ebru', 'Pınar', 'Seda', 'Tuğba', 'Özge']
last = ['Yılmaz', 'Kaya', 'Demir', 'Şahin', 'Çelik', 'Yıldız', 'Aydın', 'Öztürk', 'Arslan', 'Doğan', 'Koç', 'Kurt', 'Özdemir', 'Aksoy', 'Polat', 'Erdem', 'Güneş', 'Tekin', 'Kılıç', 'Çetin']

def phone():
    return '+905' + random.choice(['32', '33', '35', '42', '44', '53', '55', '05', '06']) + ''.join(random.choice('0123456789') for _ in range(7))

used_names = set()
_firsts = []
def person():
    global _firsts
    while True:
        if not _firsts:
            _firsts = first_m + first_f
            random.shuffle(_firsts)
        f = _firsts.pop(); l = random.choice(last)
        if (f, l) not in used_names:
            used_names.add((f, l)); return f, l

staff = []          # dicts
roles_plan = {1: ['Manager', 'Waiter', 'Waiter', 'Waiter', 'Waiter', 'Kitchen Staff', 'Kitchen Staff', 'Kitchen Staff', 'Cashier', 'Cashier'],
              2: ['Manager', 'Waiter', 'Waiter', 'Waiter', 'Kitchen Staff', 'Kitchen Staff', 'Cashier', 'Cashier'],
              3: ['Manager', 'Waiter', 'Waiter', 'Waiter', 'Kitchen Staff', 'Kitchen Staff', 'Cashier'],
              4: ['Manager', 'Waiter', 'Waiter', 'Kitchen Staff', 'Cashier']}
sid = 0
for b, roles in roles_plan.items():
    for r in roles:
        sid += 1
        f, l = person()
        staff.append(dict(id=sid, branch=b, first=f, last=l, role=r,
                          phone=phone() if random.random() < 0.85 else None,
                          skill=random.uniform(0.7, 1.4)))
# one waiter in Kadıköy leaves on 2026-11-20 (BR-02: inactive staff cannot open orders)
LEAVER = next(s for s in staff if s['branch'] == 1 and s['role'] == 'Waiter')
LEAVER_DATE = date(2026, 11, 20)

customers = []
for cid in range(1, 46):
    f, l = person()
    customers.append((cid, f, l, phone() if random.random() < 0.8 else None))

categories = [
    (1, 'Soups', 'Daily soups served with bread'),
    (2, 'Starters', 'Cold and hot meze'),
    (3, 'Main Courses', 'Home-style Turkish dishes'),
    (4, 'Grills', 'Charcoal-grilled kebabs and meat'),
    (5, 'Desserts', 'Traditional Turkish desserts'),
    (6, 'Drinks', 'Hot and cold beverages'),
]
# id, cat, name, description, price (VAT incl.), popularity weight
menu = [
    (1, 1, 'Mercimek Çorbası', 'Red lentil soup', 140, 9),
    (2, 1, 'Ezogelin Çorbası', 'Lentil and bulgur soup', 140, 6),
    (3, 1, 'İşkembe Çorbası', 'Tripe soup with garlic vinegar', 180, 3),
    (4, 1, 'Yayla Çorbası', 'Yoghurt and mint soup', 150, 4),
    (5, 2, 'Humus', 'Chickpea purée with tahini', 160, 6),
    (6, 2, 'Haydari', 'Strained yoghurt with herbs', 140, 5),
    (7, 2, 'Sigara Böreği', 'Crispy cheese rolls (4 pcs)', 170, 7),
    (8, 2, 'Patlıcan Ezmesi', 'Smoked aubergine salad', 160, 4),
    (9, 2, 'Çoban Salatası', 'Tomato, cucumber and onion salad', 130, 7),
    (10, 3, 'Hünkar Beğendi', 'Lamb stew on smoked aubergine purée', 520, 5),
    (11, 3, 'Karnıyarık', 'Stuffed aubergine with minced meat', 380, 5),
    (12, 3, 'Mantı', 'Kayseri dumplings with yoghurt', 360, 7),
    (13, 3, 'İskender Kebap', 'Döner on pide with tomato sauce and butter', 540, 9),
    (14, 3, 'Etli Kuru Fasulye', 'White beans with beef, served with rice', 320, 4),
    (15, 3, 'Tavuk Sote', 'Chicken sauté with peppers', 340, 4),
    (16, 4, 'Adana Kebap', 'Spicy minced lamb kebab', 480, 10),
    (17, 4, 'Urfa Kebap', 'Mild minced lamb kebab', 480, 6),
    (18, 4, 'Kuzu Şiş', 'Lamb skewer', 560, 5),
    (19, 4, 'Tavuk Şiş', 'Chicken skewer', 390, 8),
    (20, 4, 'Izgara Köfte', 'Grilled meatballs', 420, 8),
    (21, 4, 'Karışık Izgara', 'Mixed grill platter for one', 720, 4),
    (22, 5, 'Baklava', 'Pistachio baklava (4 pcs)', 260, 7),
    (23, 5, 'Künefe', 'Hot shredded pastry with cheese', 240, 7),
    (24, 5, 'Sütlaç', 'Oven-baked rice pudding', 150, 5),
    (25, 5, 'Kazandibi', 'Caramelised milk pudding', 160, 3),
    (26, 6, 'Çay', 'Turkish tea', 30, 14),
    (27, 6, 'Türk Kahvesi', 'Turkish coffee', 90, 8),
    (28, 6, 'Ayran', 'Salted yoghurt drink', 50, 10),
    (29, 6, 'Şalgam', 'Fermented turnip juice', 60, 4),
    (30, 6, 'Limonata', 'Homemade lemonade', 90, 5),
    (31, 6, 'Su', 'Still water 0.5 L', 25, 9),
    (32, 6, 'Kola', 'Cola 330 ml', 70, 6),
]
price = {m[0]: m[4] for m in menu}
weight = {m[0]: m[5] for m in menu}
cat_of = {m[0]: m[1] for m in menu}
PRICE_RISE_DAY = date(2026, 11, 16)          # BR-09 demo: 10% price rise on grills and mains
PRICE_RISE_ITEMS = [m[0] for m in menu if m[1] in (3, 4)]
UNAVAILABLE_DAY = date(2026, 12, 5)          # BR-03 demo: Kuzu Şiş taken off the menu
UNAVAILABLE_ITEM = 18
NEVER_SOLD = 25                              # Kazandibi: added but never ordered (LEFT JOIN demo)
weight[NEVER_SOLD] = 0

# ---------------------------------------------------------------- helpers
def q(v):
    if v is None: return 'NULL'
    if isinstance(v, bool): return 'TRUE' if v else 'FALSE'
    if isinstance(v, (int,)): return str(v)
    if isinstance(v, float): return f'{v:.2f}'
    if isinstance(v, datetime): return "'" + v.strftime('%Y-%m-%d %H:%M:%S') + "'"
    if isinstance(v, date): return "'" + v.isoformat() + "'"
    return "'" + str(v).replace("'", "''") + "'"

def money(kurus):
    return f'{kurus // 100}.{kurus % 100:02d}'

out = []
w = out.append

w('-- =====================================================================')
w('-- DineFlow: Multi-Branch Restaurant Operations Platform')
w('-- 02_data_seed.sql  -  Seed data (run after 01_schema_ddl.sql)')
w('-- Squad 04 - Database Systems I - Lab 3')
w('--')
w('-- 90 days of trading (2026-09-14 .. 2026-12-12) for 4 branches.')
w('-- Every order is written in real life-cycle order (open -> lines ->')
w('-- kitchen -> served -> paid -> closed), so all rows pass the triggers')
w('-- of 01_schema_ddl.sql: the seed itself proves the rules hold.')
w('-- Built-in events used by the analytics queries:')
w('--   2026-10-31  Ankara Kızılay branch closes (Branch.IsActive = FALSE)')
w('--   2026-11-16  10% price rise on Main Courses and Grills (BR-09 snapshot)')
w('--   2026-11-20  one Kadıköy waiter leaves (Staff.IsActive = FALSE)')
w('--   2026-12-05  Kuzu Şiş taken off the menu (MenuItem.IsAvailable = FALSE)')
w('--   Kazandibi is on the menu but has never been ordered (LEFT JOIN demo)')
w('--   2026-12-12  several orders are still open (kitchen screen demo)')
w('-- Demo login for every staff account: password  dineflow123')
w('-- =====================================================================')
w('USE dineflow;')
w('SET autocommit = 0;')
w('')

w('-- ---------------------------------------------------------------- branches')
w('INSERT INTO Branch (BranchID, BranchName, Address, Phone, IsActive) VALUES')
w(',\n'.join(f'  ({b[0]}, {q(b[1])}, {q(b[2])}, {q(b[3])}, TRUE)' for b in branches) + ';')
w('')
w('-- ---------------------------------------------------------------- staff')
w('INSERT INTO Staff (StaffID, BranchID, FirstName, LastName, Role, Phone, IsActive) VALUES')
w(',\n'.join(f"  ({s['id']}, {s['branch']}, {q(s['first'])}, {q(s['last'])}, {q(s['role'])}, {q(s['phone'])}, TRUE)" for s in staff) + ';')
w('')
w('-- ---------------------------------------------------------------- staff accounts')
w('-- Kitchen staff use the kitchen display without a personal login (1:0..1).')
w('-- PasswordHash = bcrypt("dineflow123"); plain-text passwords are never stored.')
acc_rows = []
aid = 0
used_usernames = set()
pwd_hash = bcrypt.hashpw(b'dineflow123', bcrypt.gensalt(rounds=10)).decode()
tr = str.maketrans('çğıöşüÇĞİÖŞÜ', 'cgiosuCGIOSU')
for s in staff:
    if s['role'] == 'Kitchen Staff':
        continue
    aid += 1
    uname = (s['first'][0] + s['last']).lower().translate(tr)
    if s['role'] == 'Manager':
        uname = f"manager.b{s['branch']}"
    base, k = uname, 2
    while uname in used_usernames:
        uname = f'{base}{k}'; k += 1
    used_usernames.add(uname)
    last_login = None if s is LEAVER else datetime(2026, 12, random.randint(1, 12), random.randint(9, 23), random.randint(0, 59))
    acc_rows.append(f"  ({aid}, {s['id']}, {q(uname)}, {q(pwd_hash)}, {q(last_login)})")
w('INSERT INTO StaffAccount (AccountID, StaffID, Username, PasswordHash, LastLoginAt) VALUES')
w(',\n'.join(acc_rows) + ';')
w('')
w('-- ---------------------------------------------------------------- tables')
tables = []   # (id, branch, number, capacity)
tid = 0
for b, n in tables_per_branch.items():
    for num in range(1, n + 1):
        tid += 1
        tables.append((tid, b, num, capacities[(num - 1) % len(capacities)]))
w('INSERT INTO RestaurantTable (TableID, BranchID, TableNumber, Capacity) VALUES')
w(',\n'.join(f'  ({t[0]}, {t[1]}, {t[2]}, {t[3]})' for t in tables) + ';')
w('')
w('-- ---------------------------------------------------------------- customers')
w('INSERT INTO Customer (CustomerID, FirstName, LastName, Phone) VALUES')
w(',\n'.join(f'  ({c[0]}, {q(c[1])}, {q(c[2])}, {q(c[3])})' for c in customers) + ';')
w('')
w('-- ---------------------------------------------------------------- menu')
w('INSERT INTO Category (CategoryID, CategoryName, Description) VALUES')
w(',\n'.join(f'  ({c[0]}, {q(c[1])}, {q(c[2])})' for c in categories) + ';')
w('INSERT INTO MenuItem (MenuItemID, CategoryID, ItemName, Description, Price, IsAvailable) VALUES')
w(',\n'.join(f'  ({m[0]}, {m[1]}, {q(m[2])}, {q(m[3])}, {m[4]:.2f}, TRUE)' for m in menu) + ';')
w('COMMIT;')
w('')

# ---------------------------------------------------------------- order simulation
hour_weights = {11: 2, 12: 9, 13: 10, 14: 5, 15: 2, 16: 2, 17: 3, 18: 6, 19: 10, 20: 10, 21: 7, 22: 3}
DAILY_BASE = 2.3   # average orders per branch per weekday at weight 1.0

def staff_of(branch, role, day):
    res = [s for s in staff if s['branch'] == branch and s['role'] == role]
    if role == 'Waiter':
        res = [s for s in res if not (s is LEAVER and day >= LEAVER_DATE)]
    return res

def pick_items(party):
    """Returns {menu_id: qty}. A party orders mains, sides, drinks and maybe dessert."""
    items = {}
    avail = [m for m in price if weight[m] > 0]
    def add(cat_ids, k):
        pool = [m for m in avail if cat_of[m] in cat_ids]
        for _ in range(k):
            m = random.choices(pool, weights=[weight[x] for x in pool])[0]
            items[m] = min(20, items.get(m, 0) + 1)
    mains = max(1, party - (1 if random.random() < 0.3 else 0))
    add((3, 4), mains)
    if random.random() < 0.55: add((1,), random.randint(1, party))
    if random.random() < 0.6: add((2,), random.randint(1, max(1, party // 2 + 1)))
    add((6,), party + random.randint(0, party))
    if random.random() < 0.45: add((5,), random.randint(1, party))
    return items

table_free_at = {t[0]: datetime(2000, 1, 1) for t in tables}
order_id = 0
pay_id_counter = 0
blocks = []        # (timestamp, sql) so global events can be interleaved
open_today = []    # orders deliberately left open

def emit(ts, sql):
    blocks.append((ts, sql))

events = [
    (datetime.combine(BRANCH4_CLOSED, datetime.min.time()) + timedelta(days=1, hours=1),
     "-- EVENT 2026-11-01: the Ankara Kızılay branch has closed (BR-15)\n"
     "UPDATE Staff  SET IsActive = FALSE WHERE BranchID = 4;\n"
     "UPDATE Branch SET IsActive = FALSE WHERE BranchID = 4;\nCOMMIT;"),
    (datetime.combine(PRICE_RISE_DAY, datetime.min.time()) + timedelta(hours=6),
     "-- EVENT 2026-11-16: 10% price rise on Main Courses and Grills.\n"
     "-- Lines ordered before today keep their old UnitPrice (BR-09).\n"
     "UPDATE MenuItem SET Price = ROUND(Price * 1.10, -1) WHERE CategoryID IN (3, 4);\nCOMMIT;"),
    (datetime.combine(LEAVER_DATE, datetime.min.time()) + timedelta(hours=6),
     f"-- EVENT 2026-11-20: waiter {LEAVER['first']} {LEAVER['last']} leaves; history is kept (BR-02)\n"
     f"UPDATE Staff SET IsActive = FALSE WHERE StaffID = {LEAVER['id']};\nCOMMIT;"),
    (datetime.combine(UNAVAILABLE_DAY, datetime.min.time()) + timedelta(hours=6),
     "-- EVENT 2026-12-05: Kuzu Şiş taken off the menu; past lines are kept (BR-03)\n"
     f"UPDATE MenuItem SET IsAvailable = FALSE WHERE MenuItemID = {UNAVAILABLE_ITEM};\nCOMMIT;"),
]

def current_price(m, ts):
    p = price[m]
    if m in PRICE_RISE_ITEMS and ts.date() >= PRICE_RISE_DAY:
        p = round(p * 1.10, -1)
    return int(round(p * 100))

def available(m, ts):
    return not (m == UNAVAILABLE_ITEM and ts.date() >= UNAVAILABLE_DAY) and weight[m] > 0

day = START
while day <= TODAY:
    weekend = day.weekday() >= 4   # Fri, Sat, Sun
    for b in branches:
        bid, bweight = b[0], b[4]
        if bid == 4 and day > BRANCH4_CLOSED:
            continue
        lam = DAILY_BASE * bweight * (1.45 if weekend else 1.0) * (1.08 if day.month == 12 else 1.0)
        n = max(0, int(random.gauss(lam, lam ** 0.5)))
        hours = random.choices(list(hour_weights), weights=list(hour_weights.values()), k=n)
        if day == TODAY:
            hours += [19, 19, 19, 20]   # busy Saturday evening: open orders for the demo
        for h in sorted(hours):
            t0 = datetime.combine(day, datetime.min.time()) + timedelta(hours=h, minutes=random.randint(0, 59))
            if t0 > NOW:
                continue
            party = random.choices([1, 2, 3, 4, 5, 6], weights=[2, 6, 3, 4, 1, 1])[0]
            cand = [t for t in tables if t[1] == bid and t[3] >= party and table_free_at[t[0]] <= t0]
            if not cand:
                continue
            tbl = min(cand, key=lambda t: t[3])
            waiters = staff_of(bid, 'Waiter', day)
            waiter = random.choices(waiters, weights=[s['skill'] for s in waiters])[0]
            cashier = random.choice(staff_of(bid, 'Cashier', day))
            cust = random.choice(customers)[0] if random.random() < 0.3 else None
            order_id += 1
            oid = order_id
            items = {m: qn for m, qn in pick_items(party).items() if available(m, t0)}
            if not items:
                items = {26: party}
            total = sum(current_price(m, t0) * qn for m, qn in items.items())

            t_prep = t0 + timedelta(minutes=random.randint(2, 6))
            t_ready = t_prep + timedelta(minutes=random.randint(10, 25))
            t_serv = t_ready + timedelta(minutes=random.randint(2, 6))
            t_close = t_serv + timedelta(minutes=random.randint(25, 70))
            is_live = day == TODAY and t_close > NOW
            cancelled = (not is_live) and random.random() < 0.035

            s = [f'-- order {oid} | {b[1]} table {tbl[2]} | {t0:%Y-%m-%d %H:%M}' + (' | CANCELLED' if cancelled else '')]
            s.append(f'INSERT INTO RestaurantOrder (OrderID, TableID, StaffID, CustomerID, OrderDate) VALUES ({oid}, {tbl[0]}, {waiter["id"]}, {q(cust)}, {q(t0)});')
            notes = {}
            for m in items:
                if cat_of[m] in (3, 4) and random.random() < 0.08:
                    notes[m] = random.choice(['No onions', 'Extra spicy', 'Well done', 'No tomatoes', 'Sauce on the side'])
            s.append('INSERT INTO OrderItem (OrderID, MenuItemID, Quantity, Notes) VALUES ' +
                     ', '.join(f'({oid}, {m}, {qn}, {q(notes.get(m))})' for m, qn in items.items()) + ';')

            if cancelled:
                s.append(f"UPDATE RestaurantOrder SET OrderStatus = 'Cancelled' WHERE OrderID = {oid};")
                s.append(f"INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES ({oid}, 'Pending', 'Cancelled', {waiter['id']}, {q(t0 + timedelta(minutes=4))});")
                table_free_at[tbl[0]] = t0 + timedelta(minutes=5)
                s.append('COMMIT;'); emit(t0, '\n'.join(s)); continue

            # how far does this order get? (live orders today stop part-way)
            stage = 'closed'
            if is_live:
                if t_prep > NOW:
                    stage = 'pending'
                elif t_serv > NOW:
                    stage = 'preparing'
                else:
                    stage = random.choice(['served', 'partpaid'])
            hist = []
            if stage != 'pending':
                s.append(f"UPDATE RestaurantOrder SET OrderStatus = 'Preparing' WHERE OrderID = {oid};")
                hist.append(f"({oid}, 'Pending', 'Preparing', {waiter['id']}, {q(t_prep)})")
                s.append(f"UPDATE OrderItem SET ItemStatus = 'Preparing' WHERE OrderID = {oid};")
                if stage == 'preparing':
                    ready_ids = list(items)[: max(1, len(items) // 2)]
                    s.append(f"UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = {oid} AND MenuItemID IN ({', '.join(map(str, ready_ids))});")
                else:
                    s.append(f"UPDATE OrderItem SET ItemStatus = 'Ready' WHERE OrderID = {oid};")
                    s.append(f"UPDATE OrderItem SET ItemStatus = 'Served' WHERE OrderID = {oid};")
                    s.append(f"UPDATE RestaurantOrder SET OrderStatus = 'Served' WHERE OrderID = {oid};")
                    hist.append(f"({oid}, 'Preparing', 'Served', {waiter['id']}, {q(t_serv)})")

            if stage in ('closed', 'partpaid'):
                pays = []
                r = random.random()
                if stage == 'partpaid':
                    part = (total // 2) // 100 * 100 or total
                    pays.append(('Cash', part, 'Completed'))
                elif r < 0.22 and total >= 40000:   # split bill: 2-3 guests pay separately
                    k = random.choice([2, 2, 3])
                    base = total // k // 100 * 100
                    parts = [base] * (k - 1) + [total - base * (k - 1)]
                    for p in parts:
                        pays.append((random.choices(['Card', 'Cash', 'Other'], weights=[65, 30, 5])[0], p, 'Completed'))
                else:
                    method = random.choices(['Card', 'Cash', 'Other'], weights=[65, 30, 5])[0]
                    if method == 'Card' and random.random() < 0.05:   # declined card, then cash
                        pays.append(('Card', total, 'Failed'))
                        method = 'Cash'
                    pays.append((method, total, 'Completed'))
                rows = []
                for i, (mth, amt, st) in enumerate(pays):
                    rows.append(f"({oid}, {cashier['id']}, {money(amt)}, '{mth}', '{st}', {q(t_close - timedelta(minutes=len(pays) - i))})")
                s.append('INSERT INTO Payment (OrderID, RecordedByStaffID, Amount, PaymentMethod, PaymentStatus, PaymentDate) VALUES ' + ', '.join(rows) + ';')
                if stage == 'closed':
                    s.append(f"UPDATE RestaurantOrder SET OrderStatus = 'Closed' WHERE OrderID = {oid};")
                    hist.append(f"({oid}, 'Served', 'Closed', {cashier['id']}, {q(t_close)})")
            if hist:
                s.append('INSERT INTO OrderStatusHistory (OrderID, OldStatus, NewStatus, ChangedByStaffID, ChangedAt) VALUES ' + ', '.join(hist) + ';')
            s.append('COMMIT;')
            table_free_at[tbl[0]] = t_close + timedelta(minutes=10) if stage == 'closed' else datetime(2100, 1, 1)
            if stage != 'closed':
                open_today.append(oid)
            emit(t0, '\n'.join(s))
    day += timedelta(days=1)

for ev in events:
    emit(*ev)
blocks.sort(key=lambda x: x[0])
w('-- ---------------------------------------------------------------- orders (chronological)')
for _, sql in blocks:
    w(sql)
    w('')
w('SET autocommit = 1;')
w(f'-- {order_id} orders generated; still open on 2026-12-12: {", ".join(map(str, open_today))}')
w('-- End of 02_data_seed.sql')
open(OUT, 'w', encoding='utf-8').write('\n'.join(out) + '\n')
print(order_id, 'orders; open today:', open_today)
