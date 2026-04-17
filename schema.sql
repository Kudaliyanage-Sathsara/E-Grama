-- eGrama Database Schema
-- Drop and recreate database
DROP DATABASE IF EXISTS egrama_db;

CREATE DATABASE egrama_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE egrama_db;

-- ============================================
-- LOCATION HIERARCHY TABLES
-- ============================================

-- Provinces
CREATE TABLE provinces (
    province_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    name_si VARCHAR(100),
    name_ta VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- Districts
CREATE TABLE districts (
    district_id INT AUTO_INCREMENT PRIMARY KEY,
    province_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    name_si VARCHAR(100),
    name_ta VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (province_id) REFERENCES provinces (province_id) ON DELETE CASCADE,
    UNIQUE KEY uk_district_name_province (name, province_id)
) ENGINE = InnoDB;

-- Divisional Secretary Areas
CREATE TABLE ds_areas (
    ds_area_id INT AUTO_INCREMENT PRIMARY KEY,
    district_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    contact_no VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (district_id) REFERENCES districts (district_id) ON DELETE CASCADE,
    UNIQUE KEY uk_ds_name_district (name, district_id)
) ENGINE = InnoDB;

-- Grama Niladhari Areas
CREATE TABLE gn_areas (
    gn_area_id INT AUTO_INCREMENT PRIMARY KEY,
    ds_area_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    gn_number VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id) ON DELETE CASCADE,
    UNIQUE KEY uk_gn_number_ds (gn_number, ds_area_id)
) ENGINE = InnoDB;

-- ============================================
-- USERS TABLE (Unified login for all user types)
-- ============================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM(
        'super_admin',
        'ds_officer',
        'admin_gn_officer',
        'gn_officer',
        'registrar',
        'resident'
    ) NOT NULL,
    is_active TINYINT(1) DEFAULT 1,
    is_first_login TINYINT(1) DEFAULT 1,
    is_email_verified TINYINT(1) DEFAULT 0,
    profile_photo VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- ============================================
-- OFFICER TABLES
-- ============================================

-- Divisional Secretary Officers
CREATE TABLE ds_officers (
    ds_officer_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    address TEXT,
    contact_no VARCHAR(20),
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- DS Officer Assignment History
CREATE TABLE ds_officer_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    ds_officer_id INT NOT NULL,
    ds_area_id INT NOT NULL,
    assignment_type ENUM('permanent', 'temporary') NOT NULL DEFAULT 'permanent',
    start_date DATE NOT NULL,
    end_date DATE,
    is_current TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ds_officer_id) REFERENCES ds_officers (ds_officer_id) ON DELETE CASCADE,
    FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Registrars
CREATE TABLE registrars (
    registrar_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    address TEXT,
    contact_no VARCHAR(20),
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Registrar Assignment History
CREATE TABLE registrar_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    registrar_id INT NOT NULL,
    ds_area_id INT NOT NULL,
    assignment_type ENUM('permanent', 'temporary') NOT NULL DEFAULT 'permanent',
    start_date DATE NOT NULL,
    end_date DATE,
    is_current TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (registrar_id) REFERENCES registrars (registrar_id) ON DELETE CASCADE,
    FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Administrative GN Officers
CREATE TABLE admin_gn_officers (
    admin_gn_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    address TEXT,
    contact_no VARCHAR(20),
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    working_days VARCHAR(100),
    working_time VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- Admin GN Officer Assignment History
CREATE TABLE admin_gn_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    admin_gn_id INT NOT NULL,
    ds_area_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_current TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_gn_id) REFERENCES admin_gn_officers (admin_gn_id) ON DELETE CASCADE,
    FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- GN Officers
CREATE TABLE gn_officers (
    gn_officer_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    name VARCHAR(200) NOT NULL,
    address TEXT,
    contact_no VARCHAR(20),
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- GN Officer Assignment History
CREATE TABLE gn_officer_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    gn_officer_id INT NOT NULL,
    gn_area_id INT NOT NULL,
    assignment_type ENUM('permanent', 'temporary') NOT NULL DEFAULT 'permanent',
    start_date DATE NOT NULL,
    end_date DATE,
    is_current TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (gn_officer_id) REFERENCES gn_officers (gn_officer_id) ON DELETE CASCADE,
    FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- RESIDENT TABLES
-- ============================================

CREATE TABLE residents (
    resident_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    full_name VARCHAR(300) NOT NULL,
    name_with_initials VARCHAR(200) NOT NULL,
    nic VARCHAR(20) NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    address TEXT NOT NULL,
    mobile_no VARCHAR(20),
    residence_phone VARCHAR(20),
    district_id INT NOT NULL,
    ds_area_id INT NOT NULL,
    gn_area_id INT NOT NULL,
    residency_status ENUM(
        'unverified',
        'temporary',
        'permanent'
    ) DEFAULT 'unverified',
    residency_approved_date DATE DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE,
    FOREIGN KEY (district_id) REFERENCES districts (district_id),
    FOREIGN KEY (ds_area_id) REFERENCES ds_areas (ds_area_id),
    FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id)
) ENGINE = InnoDB;

-- ============================================
-- HOUSES AND HOUSEHOLD
-- ============================================

CREATE TABLE houses (
    house_id INT AUTO_INCREMENT PRIMARY KEY,
    gn_area_id INT NOT NULL,
    address TEXT NOT NULL,
    location_lat DECIMAL(10, 8),
    location_lng DECIMAL(11, 8),
    head_of_household_id INT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id),
    FOREIGN KEY (head_of_household_id) REFERENCES residents (resident_id)
) ENGINE = InnoDB;

-- House Members
CREATE TABLE house_members (
    id INT AUTO_INCREMENT PRIMARY KEY,
    house_id INT NOT NULL,
    resident_id INT NOT NULL,
    relationship_to_head VARCHAR(100),
    joined_date DATE DEFAULT(CURRENT_DATE),
    left_date DATE DEFAULT NULL,
    is_current TINYINT(1) DEFAULT 1,
    FOREIGN KEY (house_id) REFERENCES houses (house_id),
    FOREIGN KEY (resident_id) REFERENCES residents (resident_id),
    UNIQUE KEY uk_house_resident (
        house_id,
        resident_id,
        is_current
    )
) ENGINE = InnoDB;

-- ============================================
-- SERVICE REQUESTS
-- ============================================

CREATE TABLE service_requests (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    resident_id INT NOT NULL,
    service_type ENUM(
        'residency_temp',
        'residency_perm',
        'character_cert',
        'nic_renewal',
        'nic_change',
        'nic_lost',
        'birth_cert',
        'death_cert',
        'electoral_reg'
    ) NOT NULL,
    status ENUM(
        'submitted',
        'under_review',
        'appointment_scheduled',
        'verified_by_gn',
        'forwarded_to_ds',
        'forwarded_to_registrar',
        'approved',
        'rejected',
        'completed'
    ) DEFAULT 'submitted',
    gn_area_id INT NOT NULL,
    assigned_gn_officer_id INT DEFAULT NULL,
    assigned_ds_officer_id INT DEFAULT NULL,
    assigned_registrar_id INT DEFAULT NULL,
    gn_remarks TEXT,
    ds_remarks TEXT,
    registrar_remarks TEXT,
    apply_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    complete_date TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (resident_id) REFERENCES residents (resident_id),
    FOREIGN KEY (gn_area_id) REFERENCES gn_areas (gn_area_id),
    FOREIGN KEY (assigned_gn_officer_id) REFERENCES gn_officers (gn_officer_id),
    FOREIGN KEY (assigned_ds_officer_id) REFERENCES ds_officers (ds_officer_id),
    FOREIGN KEY (assigned_registrar_id) REFERENCES registrars (registrar_id)
) ENGINE = InnoDB;

-- ============================================
-- TEMPORARY RESIDENCY APPLICATION DETAILS
-- ============================================

CREATE TABLE residency_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    salutation VARCHAR(20),
    initial_name VARCHAR(200),
    names_denoted_by_initials VARCHAR(300),
    nic VARCHAR(20),
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other'),
    religion VARCHAR(50),
    email VARCHAR(255),
    mobile_no VARCHAR(20),
    telephone_residence VARCHAR(20),
    private_address TEXT,
    postal_address TEXT,
    move_in_date DATE,
    length_of_residence_months INT DEFAULT NULL,
    proof_of_address VARCHAR(255),
    residency_type ENUM(
        'temporary',
        'permanent'
    ) DEFAULT NULL,
    gn_determined_type ENUM(
        'temporary',
        'permanent'
    ) DEFAULT NULL,
    gn_verified_move_in_date DATE DEFAULT NULL,
    gn_verification_notes TEXT,
    perm_district_id INT,
    perm_ds_area_id INT,
    perm_gn_area_id INT,
    father_name VARCHAR(300),
    father_address TEXT,
    father_contact VARCHAR(20),
    mother_name VARCHAR(300),
    mother_address TEXT,
    mother_contact VARCHAR(20),
    nic_front_photo VARCHAR(255),
    nic_back_photo VARCHAR(255),
    earlier_district_id INT,
    earlier_ds_area_id INT,
    earlier_gn_area_id INT,
    residence_change_letter VARCHAR(255),
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE,
    FOREIGN KEY (perm_district_id) REFERENCES districts (district_id),
    FOREIGN KEY (perm_ds_area_id) REFERENCES ds_areas (ds_area_id),
    FOREIGN KEY (perm_gn_area_id) REFERENCES gn_areas (gn_area_id),
    FOREIGN KEY (earlier_district_id) REFERENCES districts (district_id),
    FOREIGN KEY (earlier_ds_area_id) REFERENCES ds_areas (ds_area_id),
    FOREIGN KEY (earlier_gn_area_id) REFERENCES gn_areas (gn_area_id)
) ENGINE = InnoDB;

-- ============================================
-- CHARACTER CERTIFICATE APPLICATION
-- ============================================

CREATE TABLE character_cert_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    reason TEXT NOT NULL,
    nic_front_photo VARCHAR(255),
    nic_back_photo VARCHAR(255),
    marriage_status ENUM(
        'single',
        'married',
        'divorced',
        'widowed'
    ),
    affidavit_upload VARCHAR(255) DEFAULT NULL,
    certificate_title VARCHAR(255) DEFAULT NULL,
    district_name VARCHAR(150) DEFAULT NULL,
    ds_division_name VARCHAR(150) DEFAULT NULL,
    gn_division_name VARCHAR(150) DEFAULT NULL,
    gn_division_number VARCHAR(50) DEFAULT NULL,
    known_personally ENUM('yes', 'no') DEFAULT NULL,
    known_since VARCHAR(100) DEFAULT NULL,
    applicant_name VARCHAR(255) DEFAULT NULL,
    applicant_address TEXT DEFAULT NULL,
    applicant_sex VARCHAR(20) DEFAULT NULL,
    applicant_age INT DEFAULT NULL,
    civil_status ENUM('single', 'married') DEFAULT NULL,
    is_sri_lankan ENUM('yes', 'no') DEFAULT NULL,
    religion_type VARCHAR(50) DEFAULT NULL,
    present_occupation VARCHAR(150) DEFAULT NULL,
    period_of_residence_village VARCHAR(150) DEFAULT NULL,
    father_name_address TEXT DEFAULT NULL,
    period_of_residence_gn_division VARCHAR(150) DEFAULT NULL,
    residence_evidence TEXT DEFAULT NULL,
    court_conviction ENUM('yes', 'no') DEFAULT NULL,
    community_activities TEXT DEFAULT NULL,
    applicant_character VARCHAR(100) DEFAULT NULL,
    certificate_remark TEXT DEFAULT NULL,
    certificate_issue_date DATE DEFAULT NULL,
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- NIC APPLICATION DETAILS
-- ============================================

CREATE TABLE nic_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    full_name VARCHAR(300),
    date_of_birth DATE,
    address TEXT,
    category ENUM(
        'renewal',
        'details_change',
        'lost'
    ) NOT NULL,
    -- Renewal fields
    photos_number VARCHAR(50),
    photos_reg_slip VARCHAR(255),
    current_nic_front VARCHAR(255),
    current_nic_back VARCHAR(255),
    -- Details change fields
    changing_field ENUM(
        'name',
        'date_of_birth',
        'address',
        'photo'
    ) DEFAULT NULL,
    change_description TEXT,
    correct_name VARCHAR(300),
    correct_address TEXT,
    correct_dob DATE,
    -- Lost fields
    lost_nic_photo VARCHAR(255),
    police_report VARCHAR(255),
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- BIRTH CERTIFICATE APPLICATION
-- ============================================

CREATE TABLE birth_cert_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    applicant_name VARCHAR(300),
    applicant_address TEXT,
    person_full_name VARCHAR(300),
    sex ENUM('Male', 'Female', 'Other'),
    copies_required INT DEFAULT 1,
    date_of_birth DATE,
    place_of_occurrence TEXT,
    registrar_division VARCHAR(150),
    revenue_district VARCHAR(100),
    registration_entry_no VARCHAR(50),
    registration_entry_date DATE,
    search_period VARCHAR(100),
    father_full_name VARCHAR(300),
    mother_full_name VARCHAR(300),
    amount_paid DECIMAL(10, 2),
    hospital_report VARCHAR(255),
    gn_report VARCHAR(255),
    health_chart VARCHAR(255),
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- DEATH CERTIFICATE APPLICATION
-- ============================================

CREATE TABLE death_cert_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    applicant_name VARCHAR(300),
    applicant_address TEXT,
    deceased_full_name VARCHAR(300),
    sex ENUM('Male', 'Female', 'Other'),
    date_of_death DATE,
    place_of_occurrence TEXT,
    cause_of_death TEXT,
    copies_required INT DEFAULT 1,
    father_full_name VARCHAR(300),
    mother_full_name VARCHAR(300),
    registrar_division VARCHAR(150),
    revenue_district VARCHAR(100),
    registration_entry_no VARCHAR(50),
    registration_entry_date DATE,
    search_period VARCHAR(100),
    amount_paid DECIMAL(10, 2),
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- ELECTORAL REGISTRATION APPLICATION
-- ============================================

CREATE TABLE electoral_applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL UNIQUE,
    full_name_nic VARCHAR(300),
    nic_no VARCHAR(20),
    date_of_birth DATE,
    gender ENUM('Male', 'Female', 'Other'),
    relationship_to_chief VARCHAR(100),
    nic_front_photo VARCHAR(255),
    nic_back_photo VARCHAR(255),
    chief_occupant_name VARCHAR(300),
    chief_occupant_nic VARCHAR(20),
    chief_occupant_address TEXT,
    chief_occupant_phone VARCHAR(20),
    chief_occupant_whatsapp VARCHAR(20),
    -- GN fills these
    electoral_district VARCHAR(100),
    polling_division VARCHAR(100),
    polling_division_no VARCHAR(20),
    gn_division VARCHAR(100),
    village_street VARCHAR(200),
    household_no VARCHAR(20),
    recommendation ENUM('qualified', 'disqualified') DEFAULT NULL,
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ============================================
-- APPOINTMENTS
-- ============================================

CREATE TABLE appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL,
    resident_id INT NOT NULL,
    gn_officer_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason TEXT,
    status ENUM(
        'proposed',
        'confirmed',
        'reschedule_requested',
        'completed',
        'cancelled'
    ) DEFAULT 'proposed',
    resident_remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id),
    FOREIGN KEY (resident_id) REFERENCES residents (resident_id),
    FOREIGN KEY (gn_officer_id) REFERENCES gn_officers (gn_officer_id)
) ENGINE = InnoDB;

-- ============================================
-- SERVICE STATUS LOG (Audit Trail)
-- ============================================

CREATE TABLE service_status_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    service_id INT NOT NULL,
    old_status VARCHAR(50),
    new_status VARCHAR(50) NOT NULL,
    changed_by INT NOT NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (service_id) REFERENCES service_requests (service_id),
    FOREIGN KEY (changed_by) REFERENCES users (user_id)
) ENGINE = InnoDB;

-- ============================================
-- NOTIFICATIONS 
-- ============================================

---CREATE TABLE notifications (
    --id INT AUTO_INCREMENT PRIMARY KEY,
   -- user_id INT,
   -- message TEXT,
   -- status ENUM('unread','read') DEFAULT 'unread',
   -- created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
   -- FOREIGN KEY (user_id) REFERENCES users(user_id)
--);

-- ============================================
-- INDEXES FOR PERFORMANCE
-- ============================================

CREATE INDEX idx_residents_gn_area ON residents (gn_area_id);

CREATE INDEX idx_residents_nic ON residents (nic);

CREATE INDEX idx_service_requests_resident ON service_requests (resident_id);

CREATE INDEX idx_service_requests_status ON service_requests (status);

CREATE INDEX idx_service_requests_gn_area ON service_requests (gn_area_id);

CREATE INDEX idx_appointments_date ON appointments (appointment_date);

CREATE INDEX idx_gn_assignments_current ON gn_officer_assignments (is_current, gn_area_id);

CREATE INDEX idx_ds_assignments_current ON ds_officer_assignments (is_current, ds_area_id);
