import sqlite3
import os
from flask import g, current_app
from contextlib import contextmanager

DATABASE = 'egrama.db'

def get_db():
    """Get database connection."""
    if 'db' not in g:
        g.db = sqlite3.connect(
            os.path.join(current_app.root_path, DATABASE),
            detect_types=sqlite3.PARSE_DECLTYPES
        )
        g.db.row_factory = sqlite3.Row
    return g.db

def close_db(e=None):
    """Close database connection."""
    db = g.pop('db', None)
    if db is not None:
        db.close()

def init_db(app):
    """Initialize database."""
    app.teardown_appcontext(close_db)

    # Create tables if they don't exist
    with app.app_context():
        db = get_db()
        cursor = db.cursor()

        # Users table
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

        # Provinces table
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS provinces (
                province_id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL UNIQUE,
                name_si TEXT,
                name_ta TEXT,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        ''')

        # Districts table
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

        # DS Areas table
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

        # GN Areas table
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

        # DS Officers table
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

        # DS Officer Assignments
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS ds_officer_assignments (
                assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
                ds_officer_id INTEGER NOT NULL,
                ds_area_id INTEGER NOT NULL,
                assignment_type TEXT NOT NULL DEFAULT 'permanent',
                start_date DATE NOT NULL,
                end_date DATE,
                is_current INTEGER DEFAULT 1,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (ds_officer_id) REFERENCES ds_officers (ds_officer_id),
                FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id)
            )
        ''')

        # Registrars table
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS registrars (
                registrar_id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER NOT NULL UNIQUE,
                name TEXT NOT NULL,
                address TEXT,
                contact_no TEXT,
                gender TEXT NOT NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (user_id) REFERENCES users (user_id)
            )
        ''')

        # Registrar Assignments
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS registrar_assignments (
                assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
                registrar_id INTEGER NOT NULL,
                ds_area_id INTEGER NOT NULL,
                assignment_type TEXT NOT NULL DEFAULT 'permanent',
                start_date DATE NOT NULL,
                end_date DATE,
                is_current INTEGER DEFAULT 1,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (registrar_id) REFERENCES registrars (registrar_id),
                FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id)
            )
        ''')

        # Admin GN Officers
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS admin_gn_officers (
                admin_gn_id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER NOT NULL UNIQUE,
                name TEXT NOT NULL,
                address TEXT,
                contact_no TEXT,
                gender TEXT NOT NULL,
                working_days TEXT,
                working_time TEXT,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (user_id) REFERENCES users (user_id)
            )
        ''')

        # Admin GN Assignments
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS admin_gn_assignments (
                assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
                admin_gn_id INTEGER NOT NULL,
                ds_area_id INTEGER NOT NULL,
                start_date DATE NOT NULL,
                end_date DATE,
                is_current INTEGER DEFAULT 1,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (admin_gn_id) REFERENCES admin_gn_officers (admin_gn_id),
                FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id)
            )
        ''')

        # GN Officers
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS gn_officers (
                gn_officer_id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER NOT NULL UNIQUE,
                name TEXT NOT NULL,
                address TEXT,
                contact_no TEXT,
                gender TEXT NOT NULL,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (user_id) REFERENCES users (user_id)
            )
        ''')

        # GN Officer Assignments
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS gn_officer_assignments (
                assignment_id INTEGER PRIMARY KEY AUTOINCREMENT,
                gn_officer_id INTEGER NOT NULL,
                gn_area_id INTEGER NOT NULL,
                assignment_type TEXT NOT NULL DEFAULT 'permanent',
                start_date DATE NOT NULL,
                end_date DATE,
                is_current INTEGER DEFAULT 1,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (gn_officer_id) REFERENCES gn_officers (gn_officer_id),
                FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id)
            )
        ''')

        # Residents table
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS residents (
                resident_id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER NOT NULL UNIQUE,
                full_name TEXT NOT NULL,
                name_with_initials TEXT NOT NULL,
                nic TEXT NOT NULL UNIQUE,
                date_of_birth DATE NOT NULL,
                gender TEXT,
                address TEXT NOT NULL,
                mobile_no TEXT,
                residence_phone TEXT,
                district_id INTEGER NOT NULL,
                ds_area_id INTEGER NOT NULL,
                gn_area_id INTEGER NOT NULL,
                residency_status TEXT DEFAULT 'unverified',
                residency_approved_date DATE,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (user_id) REFERENCES users (user_id),
                FOREIGN KEY (district_id) REFERENCES districts (district_id),
                FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id),
                FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id)
            )
        ''')

        # Houses table
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS houses (
                house_id INTEGER PRIMARY KEY AUTOINCREMENT,
                gn_area_id INTEGER NOT NULL,
                address TEXT NOT NULL,
                location_lat REAL,
                location_lng REAL,
                head_of_household_id INTEGER,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id),
                FOREIGN KEY (head_of_household_id) REFERENCES residents (resident_id)
            )
        ''')

        # House Members
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS house_members (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                house_id INTEGER NOT NULL,
                resident_id INTEGER NOT NULL,
                relationship_to_head TEXT,
                joined_date DATE DEFAULT CURRENT_DATE,
                left_date DATE,
                is_current INTEGER DEFAULT 1,
                FOREIGN KEY (house_id) REFERENCES houses (house_id),
                FOREIGN KEY (resident_id) REFERENCES residents (resident_id)
            )
        ''')

        # Service Requests
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS service_requests (
                service_id INTEGER PRIMARY KEY AUTOINCREMENT,
                resident_id INTEGER NOT NULL,
                service_type TEXT NOT NULL,
                status TEXT DEFAULT 'submitted',
                gn_area_id INTEGER NOT NULL,
                assigned_gn_officer_id INTEGER,
                assigned_ds_officer_id INTEGER,
                assigned_registrar_id INTEGER,
                gn_remarks TEXT,
                ds_remarks TEXT,
                registrar_remarks TEXT,
                apply_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                complete_date TIMESTAMP,
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (resident_id) REFERENCES residents (resident_id),
                FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id),
                FOREIGN KEY (assigned_gn_officer_id) REFERENCES gn_officers (gn_officer_id),
                FOREIGN KEY (assigned_ds_officer_id) REFERENCES ds_officers (ds_officer_id),
                FOREIGN KEY (assigned_registrar_id) REFERENCES registrars (registrar_id)
            )
        ''')

        # Residency Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS residency_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                salutation TEXT,
                initial_name TEXT,
                names_denoted_by_initials TEXT,
                nic TEXT,
                date_of_birth DATE,
                gender TEXT,
                religion TEXT,
                email TEXT,
                mobile_no TEXT,
                telephone_residence TEXT,
                private_address TEXT,
                postal_address TEXT,
                move_in_date DATE,
                length_of_residence_months INTEGER,
                proof_of_address TEXT,
                residency_type TEXT,
                gn_determined_type TEXT,
                gn_verified_move_in_date DATE,
                gn_verification_notes TEXT,
                perm_district_id INTEGER,
                perm_ds_area_id INTEGER,
                perm_gn_area_id INTEGER,
                father_name TEXT,
                father_address TEXT,
                father_contact TEXT,
                mother_name TEXT,
                mother_address TEXT,
                mother_contact TEXT,
                nic_front_photo TEXT,
                nic_back_photo TEXT,
                earlier_district_id INTEGER,
                earlier_ds_area_id INTEGER,
                earlier_gn_area_id INTEGER,
                residence_change_letter TEXT,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id),
                FOREIGN KEY (perm_district_id) REFERENCES districts (district_id),
                FOREIGN KEY (perm_ds_area_id) REFERENCES ds_areas (ds_area_id),
                FOREIGN KEY (perm_gn_area_id) REFERENCES gn_areas (gn_area_id),
                FOREIGN KEY (earlier_district_id) REFERENCES districts (district_id),
                FOREIGN KEY (earlier_ds_area_id) REFERENCES ds_areas (ds_area_id),
                FOREIGN KEY (earlier_gn_area_id) REFERENCES gn_areas (gn_area_id)
            )
        ''')

        # Character Certificate Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS character_cert_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                reason TEXT NOT NULL,
                nic_front_photo TEXT,
                nic_back_photo TEXT,
                marriage_status TEXT,
                affidavit_upload TEXT,
                certificate_title TEXT,
                district_name TEXT,
                ds_division_name TEXT,
                gn_division_name TEXT,
                gn_division_number TEXT,
                known_personally TEXT,
                known_since TEXT,
                applicant_name TEXT,
                applicant_address TEXT,
                applicant_sex TEXT,
                applicant_age INTEGER,
                civil_status TEXT,
                is_sri_lankan TEXT,
                religion_type TEXT,
                present_occupation TEXT,
                period_of_residence_village TEXT,
                father_name_address TEXT,
                period_of_residence_gn_division TEXT,
                residence_evidence TEXT,
                court_conviction TEXT,
                community_activities TEXT,
                applicant_character TEXT,
                certificate_remark TEXT,
                certificate_issue_date DATE,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        # NIC Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS nic_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                full_name TEXT,
                date_of_birth DATE,
                address TEXT,
                category TEXT NOT NULL,
                photos_number TEXT,
                photos_reg_slip TEXT,
                current_nic_front TEXT,
                current_nic_back TEXT,
                changing_field TEXT,
                change_description TEXT,
                correct_name TEXT,
                correct_address TEXT,
                correct_dob DATE,
                lost_nic_photo TEXT,
                police_report TEXT,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        # Birth Certificate Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS birth_cert_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                applicant_name TEXT,
                applicant_address TEXT,
                person_full_name TEXT,
                sex TEXT,
                copies_required INTEGER DEFAULT 1,
                date_of_birth DATE,
                place_of_occurrence TEXT,
                registrar_division TEXT,
                revenue_district TEXT,
                registration_entry_no TEXT,
                registration_entry_date DATE,
                search_period TEXT,
                father_full_name TEXT,
                mother_full_name TEXT,
                amount_paid REAL,
                hospital_report TEXT,
                gn_report TEXT,
                health_chart TEXT,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        # Death Certificate Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS death_cert_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                applicant_name TEXT,
                applicant_address TEXT,
                deceased_full_name TEXT,
                sex TEXT,
                date_of_death DATE,
                place_of_occurrence TEXT,
                cause_of_death TEXT,
                copies_required INTEGER DEFAULT 1,
                father_full_name TEXT,
                mother_full_name TEXT,
                registrar_division TEXT,
                revenue_district TEXT,
                registration_entry_no TEXT,
                registration_entry_date DATE,
                search_period TEXT,
                amount_paid REAL,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        # Electoral Applications
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS electoral_applications (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                full_name TEXT,
                nic TEXT,
                date_of_birth DATE,
                address TEXT,
                gender TEXT,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        # Character Certificates (existing)
        cursor.execute('''
            CREATE TABLE IF NOT EXISTS character_certificates (
                cert_id INTEGER PRIMARY KEY AUTOINCREMENT,
                service_id INTEGER NOT NULL UNIQUE,
                certificate_number TEXT UNIQUE,
                issue_date DATE NOT NULL,
                expiry_date DATE,
                status TEXT DEFAULT 'active',
                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                FOREIGN KEY (service_id) REFERENCES service_requests (service_id)
            )
        ''')

        db.commit()

@contextmanager
def get_db_cursor():
    """Context manager for database cursor."""
    db = get_db()
    cursor = db.cursor()
    try:
        yield cursor
        db.commit()
    except Exception as e:
        db.rollback()
        raise e
    finally:
        cursor.close()

def commit_db():
    """Commit database changes."""
    db = get_db()
    db.commit()

# For compatibility with existing code that uses mysql
class MySQLCompat:
    def connection(self):
        return get_db()

mysql = MySQLCompat()