import sqlite3
import os
from werkzeug.security import generate_password_hash

# Connect to database
db_path = os.path.join(os.path.dirname(__file__), 'egrama.db')
conn = sqlite3.connect(db_path)
cursor = conn.cursor()

# Create tables (same as in models/db.py)
cursor.execute('''
    CREATE TABLE IF NOT EXISTS provinces (
        province_id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL UNIQUE,
        name_si TEXT,
        name_ta TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
''')

cursor.execute('''
    CREATE TABLE IF NOT EXISTS districts (
        district_id INTEGER PRIMARY KEY AUTOINCREMENT,
        province_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        name_si TEXT,
        name_ta TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (province_id) REFERENCES provinces (province_id)
    )
''')

cursor.execute('''
    CREATE TABLE IF NOT EXISTS ds_areas (
        ds_area_id INTEGER PRIMARY KEY AUTOINCREMENT,
        district_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        contact_no TEXT,
        address TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (district_id) REFERENCES districts (district_id)
    )
''')

cursor.execute('''
    CREATE TABLE IF NOT EXISTS gn_areas (
        gn_area_id INTEGER PRIMARY KEY AUTOINCREMENT,
        ds_area_id INTEGER NOT NULL,
        name TEXT NOT NULL,
        gn_number TEXT NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id)
    )
''')

cursor.execute('''
    CREATE TABLE IF NOT EXISTS users (
        user_id INTEGER PRIMARY KEY AUTOINCREMENT,
        email TEXT UNIQUE NOT NULL,
        password_hash TEXT NOT NULL,
        role TEXT NOT NULL,
        is_active INTEGER DEFAULT 1,
        is_first_login INTEGER DEFAULT 1,
        is_email_verified INTEGER DEFAULT 0,
        profile_photo TEXT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    )
''')

cursor.execute('''
    CREATE TABLE IF NOT EXISTS ds_officers (
        ds_officer_id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER NOT NULL UNIQUE,
        name TEXT NOT NULL,
        address TEXT,
        contact_no TEXT,
        gender TEXT NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY (user_id) REFERENCES users (user_id)
    )
''')

# Insert provinces
provinces = [
    ('Western', 'බස්නාහිර', 'மேல்'),
    ('Central', 'මධ්‍යම', 'மத்திய'),
    ('Southern', 'දකුණු', 'தெற்கு')
]
for name, name_si, name_ta in provinces:
    cursor.execute("SELECT province_id FROM provinces WHERE name = ?", (name,))
    if not cursor.fetchone():
        cursor.execute(
            "INSERT INTO provinces (name, name_si, name_ta) VALUES (?, ?, ?)",
            (name, name_si, name_ta)
        )

# Insert districts
districts = [
    (1, 'Colombo', 'කොළඹ', 'கொழும்பு'),
    (1, 'Gampaha', 'ගම්පහ', 'கம்பஹா'),
    (1, 'Kalutara', 'කළුතර', 'களுத்துறை'),
    (2, 'Kandy', 'මහනුවර', 'கண்டி'),
    (2, 'Matale', 'මාතලේ', 'மாத்தளை'),
    (2, 'Nuwara Eliya', 'නුවරඑළිය', 'நுவரெலியா'),
    (3, 'Galle', 'ගාල්ල', 'காலி'),
    (3, 'Matara', 'මාතර', 'மாத்தறை'),
    (3, 'Hambantota', 'හම්බන්තොට', 'அம்பாந்தோட்டை')
]
for province_id, name, name_si, name_ta in districts:
    cursor.execute("SELECT district_id FROM districts WHERE province_id = ? AND name = ?", (province_id, name))
    if not cursor.fetchone():
        cursor.execute(
            "INSERT INTO districts (province_id, name, name_si, name_ta) VALUES (?, ?, ?, ?)",
            (province_id, name, name_si, name_ta)
        )

# Insert DS areas
ds_areas = [
    (1, 'Colombo', '0112-345678', 'Colombo DS Office, Colombo'),
    (1, 'Thimbirigasyaya', '0112-345679', 'Thimbirigasyaya DS Office, Colombo 05'),
    (2, 'Gampaha', '0332-222333', 'Gampaha DS Office, Gampaha'),
    (3, 'Kalutara', '0342-222444', 'Kalutara DS Office, Kalutara'),
    (4, 'Kandy Four Gravets', '0812-222333', 'Kandy DS Office, Kandy'),
    (5, 'Matale', '0662-123456', 'Matale DS Office, Matale'),
    (6, 'Nuwara Eliya', '0522-654321', 'Nuwara Eliya DS Office, Nuwara Eliya'),
    (7, 'Galle Four Gravets', '0912-222111', 'Galle DS Office, Galle'),
    (8, 'Matara', '0412-223344', 'Matara DS Office, Matara'),
    (9, 'Hambantota', '0472-334455', 'Hambantota DS Office, Hambantota'),
]
for district_id, name, contact_no, address in ds_areas:
    cursor.execute("SELECT ds_area_id FROM ds_areas WHERE district_id = ? AND name = ?", (district_id, name))
    if not cursor.fetchone():
        cursor.execute(
            "INSERT INTO ds_areas (district_id, name, contact_no, address) VALUES (?, ?, ?, ?)",
            (district_id, name, contact_no, address)
        )

# Insert GN areas for Sri Lanka
gn_areas = [
    ('Colombo', 'Colombo West', 'GN-01'),
    ('Colombo', 'Colombo East', 'GN-02'),
    ('Colombo', 'Fort', 'GN-03'),
    ('Thimbirigasyaya', 'Borella', 'GN-04'),
    ('Thimbirigasyaya', 'Nugegoda', 'GN-05'),
    ('Thimbirigasyaya', 'Maharagama', 'GN-06'),
    ('Gampaha', 'Gampaha Town', 'GN-07'),
    ('Gampaha', 'Negombo', 'GN-08'),
    ('Kalutara', 'Kalutara North', 'GN-13'),
    ('Kalutara', 'Kalutara South', 'GN-14'),
    ('Kandy Four Gravets', 'Kandy Central', 'GN-09'),
    ('Kandy Four Gravets', 'Kandy North', 'GN-10'),
    ('Matale', 'Matale Town', 'GN-15'),
    ('Matale', 'Dambulla', 'GN-16'),
    ('Nuwara Eliya', 'Nuwara Eliya Town', 'GN-17'),
    ('Nuwara Eliya', 'Hatton', 'GN-18'),
    ('Galle Four Gravets', 'Galle Central', 'GN-11'),
    ('Galle Four Gravets', 'Galle Fort', 'GN-12'),
    ('Matara', 'Matara Town', 'GN-19'),
    ('Matara', 'Weligama', 'GN-20'),
    ('Hambantota', 'Hambantota Town', 'GN-21'),
    ('Hambantota', 'Tangalle', 'GN-22'),
]
for ds_name, gn_name, gn_number in gn_areas:
    cursor.execute("SELECT ds_area_id FROM ds_areas WHERE name = ?", (ds_name,))
    ds_area = cursor.fetchone()
    if ds_area:
        ds_area_id = ds_area[0]
        cursor.execute("SELECT gn_area_id FROM gn_areas WHERE ds_area_id = ? AND name = ?", (ds_area_id, gn_name))
        if not cursor.fetchone():
            cursor.execute(
                "INSERT INTO gn_areas (ds_area_id, name, gn_number) VALUES (?, ?, ?)",
                (ds_area_id, gn_name, gn_number)
            )

conn.commit()
conn.close()

# Now add demo accounts
db_path = os.path.join(os.path.dirname(__file__), 'egrama.db')
conn = sqlite3.connect(db_path)
conn.row_factory = sqlite3.Row
cursor = conn.cursor()

# Demo accounts: email, password, role
demo_accounts = [
    ('resident@egrama.lk', 'Resident@123', 'resident'),
    ('permanent.resident@gmail.com', 'Resident@123', 'resident'),
    ('gn.officer@egrama.lk', 'Demo@123', 'gn_officer'),
    ('ds.officer@egrama.lk', 'Demo@123', 'ds_officer'),
    ('registrar@egrama.lk', 'Demo@123', 'registrar'),
    ('admin.gn@egrama.lk', 'Demo@123', 'admin_gn'),
]

for email, password, role in demo_accounts:
    cursor.execute("SELECT user_id FROM users WHERE email = ?", (email,))
    if not cursor.fetchone():
        password_hash = generate_password_hash(password)
        cursor.execute(
            "INSERT INTO users (email, password_hash, role, is_active, is_first_login, is_email_verified) VALUES (?, ?, ?, 1, 1, 1)",
            (email, password_hash, role)
        )
        conn.commit()
        print(f"Created demo account: {email}")

# Create resident profile for resident@egrama.lk
cursor.execute("SELECT user_id FROM users WHERE email = 'resident@egrama.lk'")
resident_user = cursor.fetchone()
if resident_user:
    cursor.execute("SELECT resident_id FROM residents WHERE user_id = ?", (resident_user['user_id'],))
    if not cursor.fetchone():
        # Get a sample GN area for the resident
        cursor.execute("SELECT gn_area_id, ds_area_id FROM gn_areas LIMIT 1")
        gn_row = cursor.fetchone()
        if gn_row:
            cursor.execute("SELECT ds_area_id, district_id FROM ds_areas WHERE ds_area_id = ?", (gn_row['ds_area_id'],))
            ds_row = cursor.fetchone()
            if ds_row:
                cursor.execute(
                    """INSERT INTO residents 
                    (user_id, full_name, name_with_initials, nic, date_of_birth, gender, address, mobile_no, residence_phone, district_id, ds_area_id, gn_area_id, residency_status)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'unverified')""",
                    (resident_user['user_id'], 'Sample Resident', 'S.R.', '199012345678', '1990-01-01', 'Male', 
                     '123 Main Street, Colombo', '0771234567', '0112345678', ds_row['district_id'], ds_row['ds_area_id'], gn_row['gn_area_id'])
                )
                conn.commit()
                print("Created sample resident profile")

conn.close()

print("Database seeded successfully!")