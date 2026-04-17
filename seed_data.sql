USE egrama_db;

-- ============================================
-- INSERT PROVINCES (3 Provinces of Sri Lanka)
-- ============================================


INSERT INTO
    provinces (name, name_si, name_ta)
VALUES ('Western', 'බස්නාහිර', 'மேல்'),
    ('Central', 'මධ්‍යම', 'மத்திய'),
    ('Southern', 'දකුණු', 'தெற்கு');

-- ============================================
-- INSERT DISTRICTS (9 Districts)
-- ============================================

INSERT INTO
    districts (
        province_id,
        name,
        name_si,
        name_ta
    )
VALUES
    -- Western Province
    (1, 'Colombo', 'කොළඹ', 'கொழும்பு'),
    (1, 'Gampaha', 'ගම්පහ', 'கம்பஹா'),
    (1, 'Kalutara', 'කළුතර', 'களுத்துறை' ),
    
    -- Central Province
    (2, 'Kandy', 'මහනුවර', 'கண்டி'),
    (2, 'Matale','මාතලේ', 'மாத்தளை' ),
    (2,'Nuwara Eliya','නුවරඑළිය','நுவரெலியா'),
    
    -- Southern Province
    (3, 'Galle', 'ගාල්ල', 'காலி'),
    (3, 'Matara', 'මාතර','மாத்தறை'),
    (3, 'Hambantota', 'හම්බන්තොට', 'அம்பாந்தோட்டை');
   
-- ============================================
-- SAMPLE DS AREAS (Western Province)
-- ============================================

INSERT INTO
    ds_areas (
        district_id,
        name,
        contact_no,
        address
    )
VALUES
    -- Colombo district
    (1, 'Colombo','0112-345678','Colombo DS Office, Colombo'),
    (1, 'Thimbirigasyaya','0112-345679','Thimbirigasyaya DS Office, Colombo 05'),
    (1, 'Dehiwala','0112-345680','Dehiwala DS Office, Dehiwala'),
  
    -- Gampaha District
    (2, 'Gampaha','0332-222333','Gampaha DS Office, Gampaha'),
    (2, 'Negombo','0312-222333','Negombo DS Office, Negombo'),
    (2, 'Ja-Ela','0112-222333','Ja-Ela DS Office, Ja-Ela'),
    
     -- Kalutara District
    (3, 'Panadura','0382-233305','Panadura DS Office, Panadura'),
    (3, 'Bulathsinhala','0342-283185','Bulathsinhala DS Office, Bulathsinhala'),
    (3, 'Walallavita','0342-284038','Walallavita DS Office, Walallavita'),

-- --------------------------------------------
-- SAMPLE DS AREAS (Central Province)
-- --------------------------------------------

    -- Kandy District
    (4, 'Kandy Four Gravets', '0812-222333', 'Kandy DS Office, Kandy'),
    (4, 'Harispattuwa', '0812-222334', 'Harispattuwa DS Office, Kandy'),
    (4, 'Yatinuwara', '0812-222335', 'Yatinuwara DS Office, Kandy'),

    -- Matale District
    (5, 'Matale', '0662-222111', 'Matale DS Office, Matale'),
    (5, 'Dambulla', '0662-222112', 'Dambulla DS Office, Dambulla'),
    (5, 'Ukuwela', '0662-222113', 'Ukuwela DS Office, Matale'),
    
    -- Nuwara Eliya District
    (6, 'Nuwara Eliya', '0522-222111', 'Nuwara Eliya DS Office, Nuwara Eliya'),
    (6, 'Ambagamuwa', '0512-222112', 'Ambagamuwa DS Office, Hatton'),
    (6, 'Kotmale', '0522-222113', 'Kotmale DS Office, Talawakele'),

-- --------------------------------------------
-- SAMPLE DS AREAS (Southern Province)
-- --------------------------------------------

    -- Galle District
    (7, 'Galle Four Gravets', '0912-222111', 'Galle DS Office, Galle'),
    (7, 'Balapitiya', '0912-222112', 'Balapitiya DS Office, Balapitiya'),
    (7, 'Ambalangoda', '0912-222113', 'Ambalangoda DS Office, Ambalangoda'),
    
    -- Matara District
    (8, 'Matara', '0412-222111', 'Matara DS Office, Matara'),
    (8, 'Weligama', '0412-222112', 'Weligama DS Office, Weligama'),
    (8, 'Akuressa', '0412-222113', 'Akuressa DS Office, Akuressa'),
    
    -- Hambantota District
    (9, 'Hambantota', '0472-222111', 'Hambantota DS Office, Hambantota'),
    (9, 'Tangalle', '0472-222112', 'Tangalle DS Office, Tangalle'),
    (9, 'Beliatta', '0472-222113', 'Beliatta DS Office, Beliatta');

-- ============================================
-- SAMPLE GN AREAS
-- ============================================

INSERT INTO
    gn_areas (ds_area_id, name, gn_number)
VALUES
-- -----------------------------------------Colombo District-----------
    -- Colombo DS Area
    (1, 'Slave Island', '501'),
    (1, 'Kompannavidiya', '502'),
    (1, 'Fort', '503'),
    -- Thimbirigasyaya DS Area
    (2, 'Narahenpita', '520A'),
    (2, 'Kirulapone', '520B'),
    (2, 'Pamankada', '520C'),
    -- Dehiwala DS Area
    (3, 'Dehiwala North', '530A'),
    (3, 'Dehiwala South', '530B'),
    (3, 'Kalubowila', '530C'),
-- -----------------------------------------Gampaha District-----------
    -- Gampaha DS Area
    (4, 'Gampaha Town', '180A'),
    (4, 'Yakkala', '180B'),
    (4, 'Asgiriya', '180C'),
    -- Negombo DS Area
    (5, 'Negombo Town', '181A'),
    (5, 'Periyamulla', '181B'),
    (5, 'Dalupotha', '181C'),
    -- Ja-Ela DS Area
    (6, 'Ja-Ela South', '182A'),
    (6, 'Ekala', '182B'),
    (6, 'Kandana', '182C'),
-- -----------------------------------------Kalutara District-----------
    -- Panadura DS Area
    (7, 'Panadura North', '191A'),
    (7, 'Panadura South', '191B'),
    (7, 'Walana', '191C'),
    -- Bulathsinhala DS Area
    (8, 'Bulathsinhala North', '190A'),
    (8, 'Bulathsinhala South', '190B'),
    (8, 'Millewa', '190C'),
     -- Walallavita DS Area
    (9, 'Meegahatenna', '192A'),
    (9, 'Yatadolawatta', '192B'),
    (9, 'Pitigala', '192C'),
-- -----------------------------------------Kandy District---------------
    -- Kandy DS Area
    (10, 'Kandy Town', '300A'),
    (10, 'Peradeniya', '300B'),
    (10, 'Bahirawakanda', '300C'),
    -- Harispattuwa DS Area
    (11, 'Katugastota', '301A'),
    (11, 'Alawathugoda', '301B'),
    (11, 'Udugoda', '301C'),
    -- Yatinuwara DS Area
    (12, 'Pilimathalawa', '302A'),
    (12, 'Galagedara', '302B'),
    (12, 'Gampola Road', '302C'),
-- -----------------------------------------Matale District---------------
    -- Matale DS Area
    (13, 'Matale Town', '310A'),
    (13, 'Ukuwela Road', '310B'),
    (13, 'Warakamura', '310C'),
    -- Dambulla DS Area
    (14, 'Dambulla Town', '311A'),
    (14, 'Ibbankatuwa', '311B'),
    (14, 'Kandalama', '311C'),
    -- Ukuwela DS Area
    (15, 'Elkaduwa', '312A'),
    (15, 'Ukuwela North', '312B'),
    (15, 'Ukuwela South', '312C'),
-- -----------------------------------------Nuwara Eliya District-----------
    -- Nuwara Eliya DS Area
    (16, 'Nuwara Eliya Town', '320A'),
    (16, 'Hawa Eliya', '320B'),
    (16, 'Blackpool', '320C'),
    -- Ambagamuwa DS Area
    (17, 'Hatton Town', '321A'),
    (17, 'Dimbula', '321B'),
    (17, 'Dickoya', '321C'),
    -- Kotmale DS Area
    (18, 'Talawakele', '322A'),
    (18, 'Kotmale West', '322B'),
    (18, 'Kotmale East', '322C'),
-- -----------------------------------------Galle District---------------
    -- Galle DS Area
    (19, 'Galle Town', '330A'),
    (19, 'Richmond Hill', '330B'),
    (19, 'Dadalla', '330C'),
    -- Balapitiya DS Area
    (20, 'Balapitiya Town', '331A'),
    (20, 'Ahungalla', '331B'),
    (20, 'Maduganga', '331C'),
    -- Ambalangoda DS Area
    (21, 'Ambalangoda Town', '332A'),
    (21, 'Urawatta', '332B'),
    (21, 'Dharga Town South', '332C'),
-- -----------------------------------------Matara District---------------
    -- Matara DS Area
    (22, 'Matara Town', '340A'),
    (22, 'Nupe', '340B'),
    (22, 'Weragampita', '340C'),
    -- Weligama DS Area
    (23, 'Weligama Town', '341A'),
    (23, 'Pelena', '341B'),
    (23, 'Midigama', '341C'),
    -- Akuressa DS Area
    (24, 'Akuressa Town', '342A'),
    (24, 'Godapitiya', '342B'),
    (24, 'Kamburupitiya Road', '342C'),
-- -----------------------------------------Hambantota District---------------
    -- Hambantota DS Area
    (25, 'Hambantota Town', '350A'),
    (25, 'Siribopura', '350B'),
    (25, 'Mirijjawila', '350C'),
    -- Tangalle DS Area
    (26, 'Tangalle Town', '351A'),
    (26, 'Weeraketiya Road', '351B'),
    (26, 'Pallikkudawa', '351C'),
    -- Beliatta DS Area
    (27, 'Beliatta Town', '352A'),
    (27, 'Dikwella Road', '352B'),
    (27, 'Malewana', '352C');

-- ============================================
-- CREATE SUPER ADMIN USER
-- Password: Admin@123 (hashed with werkzeug)
-- ============================================

--INSERT INTO
    --users (
       -- email,
       -- password_hash,
        --role,
        --is_active,
       --is_first_login,
       ---is_email_verified
    --)
--VALUES (
        --'admin@egrama.lk',
        --'pbkdf2:sha256:600000$superadminsalt$e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
        --'super_admin',
        --1,
        --0,
        --1
    --);

-- ============================================
-- DEMO USERS, OFFICERS, AND SAMPLE WORKFLOWS
-- Credentials:
--   resident@egrama.lk / Resident@123
--   permanent.resident@gmail.com / Resident@123
--   gn.officer@egrama.lk / Demo@123
--   ds.officer@egrama.lk / Demo@123
--   registrar@egrama.lk / Demo@123
--   admin.gn@egrama.lk / Demo@123
-- ============================================

INSERT INTO
    users (
        email,
        password_hash,
        role,
        is_active,
        is_first_login,
        is_email_verified
    )
VALUES (
        'resident@egrama.lk',
        'scrypt:32768:8:1$mpW2OmQ68vba4XSx$b4d944c65c79bd330f919e64e7ec3569306fc89f1b757d404fc07f1e39ebb511fa8a72c2c8151c450979d72486a4a2683768dbfe0e676e5cc8c2136198948182',
        'resident',
        1,
        0,
        1
    ),
    (
        'permanent.resident@gmail.com',
        'scrypt:32768:8:1$mpW2OmQ68vba4XSx$b4d944c65c79bd330f919e64e7ec3569306fc89f1b757d404fc07f1e39ebb511fa8a72c2c8151c450979d72486a4a2683768dbfe0e676e5cc8c2136198948182',
        'resident',
        1,
        0,
        1
    ),
    (
        'gn.officer@egrama.lk',
        'scrypt:32768:8:1$vfwzDfe60Wi7Aqu2$b7d517a31ad43afec8576ca43d49d17ee1700603854bbc50d26e2a879cfc3b2f3f6850eaa3857a7075b5b73a33e40dd3a48cfac1048f42790cd721efe667040d',
        'gn_officer',
        1,
        0,
        1
    ),
    (
        'ds.officer@egrama.lk',
        'scrypt:32768:8:1$vfwzDfe60Wi7Aqu2$b7d517a31ad43afec8576ca43d49d17ee1700603854bbc50d26e2a879cfc3b2f3f6850eaa3857a7075b5b73a33e40dd3a48cfac1048f42790cd721efe667040d',
        'ds_officer',
        1,
        0,
        1
    ),
    (
        'registrar@egrama.lk',
        'scrypt:32768:8:1$vfwzDfe60Wi7Aqu2$b7d517a31ad43afec8576ca43d49d17ee1700603854bbc50d26e2a879cfc3b2f3f6850eaa3857a7075b5b73a33e40dd3a48cfac1048f42790cd721efe667040d',
        'registrar',
        1,
        0,
        1
    ),
    (
        'admin.gn@egrama.lk',
        'scrypt:32768:8:1$vfwzDfe60Wi7Aqu2$b7d517a31ad43afec8576ca43d49d17ee1700603854bbc50d26e2a879cfc3b2f3f6850eaa3857a7075b5b73a33e40dd3a48cfac1048f42790cd721efe667040d',
        'admin_gn_officer',
        1,
        0,
        1
    );

INSERT INTO
    residents (
        user_id,
        full_name,
        name_with_initials,
        nic,
        date_of_birth,
        gender,
        address,
        mobile_no,
        residence_phone,
        district_id,
        ds_area_id,
        gn_area_id,
        residency_status,
        residency_approved_date
    )
SELECT
    user_id,
    'Thanusha Perera',
    'T. Perera',
    '200012345678',
    '2000-05-02',
    'Female',
    '123, Lake Road, Narahenpita',
    '0771234567',
    '0112345678',
    1,
    2,
    4,
    'temporary',
    CURDATE() - INTERVAL 90 DAY
FROM users
WHERE email = 'resident@egrama.lk';

INSERT INTO
    residents (
        user_id,
        full_name,
        name_with_initials,
        nic,
        date_of_birth,
        gender,
        address,
        mobile_no,
        residence_phone,
        district_id,
        ds_area_id,
        gn_area_id,
        residency_status,
        residency_approved_date
    )
SELECT
    user_id,
    'Nadeesha Silva',
    'N. Silva',
    '199512345679',
    '1995-05-03',
    'Female',
    '45, Temple Road, Narahenpita',
    '0779876543',
    '0112987654',
    1,
    2,
    4,
    'permanent',
    CURDATE() - INTERVAL 365 DAY
FROM users
WHERE email = 'permanent.resident@gmail.com';

INSERT INTO
    gn_officers (
        user_id,
        name,
        address,
        contact_no,
        gender
    )
SELECT
    user_id,
    'Kamal Senanayake',
    'GN Office, Narahenpita',
    '0711111111',
    'Male'
FROM users
WHERE email = 'gn.officer@egrama.lk';

INSERT INTO
    ds_officers (
        user_id,
        name,
        address,
        contact_no,
        gender
    )
SELECT
    user_id,
    'Nadeeka Fernando',
    'Thimbirigasyaya DS Office',
    '0712222222',
    'Female'
FROM users
WHERE email = 'ds.officer@egrama.lk';

INSERT INTO
    registrars (
        user_id,
        name,
        address,
        contact_no,
        gender
    )
SELECT
    user_id,
    'Ruwan Jayasinghe',
    'Registrar Office, Colombo 05',
    '0713333333',
    'Male'
FROM users
WHERE email = 'registrar@egrama.lk';

INSERT INTO
    admin_gn_officers (
        user_id,
        name,
        address,
        contact_no,
        gender,
        working_days,
        working_time
    )
SELECT
    user_id,
    'Sashini De Silva',
    'Admin GN Unit, Thimbirigasyaya',
    '0714444444',
    'Female',
    'Monday - Friday',
    '8:30 AM - 4:30 PM'
FROM users
WHERE email = 'admin.gn@egrama.lk';

INSERT INTO
    gn_officer_assignments (
        gn_officer_id,
        gn_area_id,
        assignment_type,
        start_date
    )
SELECT
    gn_officer_id,
    4,
    'permanent',
    CURDATE() - INTERVAL 180 DAY
FROM gn_officers
WHERE user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk');

INSERT INTO
    ds_officer_assignments (
        ds_officer_id,
        ds_area_id,
        assignment_type,
        start_date
    )
SELECT
    ds_officer_id,
    2,
    'permanent',
    CURDATE() - INTERVAL 180 DAY
FROM ds_officers
WHERE user_id = (SELECT user_id FROM users WHERE email = 'ds.officer@egrama.lk');

INSERT INTO
    registrar_assignments (
        registrar_id,
        ds_area_id,
        assignment_type,
        start_date
    )
SELECT
    registrar_id,
    2,
    'permanent',
    CURDATE() - INTERVAL 180 DAY
FROM registrars
WHERE user_id = (SELECT user_id FROM users WHERE email = 'registrar@egrama.lk');

INSERT INTO
    admin_gn_assignments (
        admin_gn_id,
        ds_area_id,
        start_date
    )
SELECT
    admin_gn_id,
    2,
    CURDATE() - INTERVAL 180 DAY
FROM admin_gn_officers
WHERE user_id = (SELECT user_id FROM users WHERE email = 'admin.gn@egrama.lk');

INSERT INTO
    service_requests (
        resident_id,
        service_type,
        status,
        gn_area_id,
        assigned_gn_officer_id,
        assigned_ds_officer_id,
        assigned_registrar_id,
        gn_remarks,
        ds_remarks,
        registrar_remarks,
        apply_date,
        complete_date
    )
SELECT
    r.resident_id,
    'residency_temp',
    'appointment_scheduled',
    4,
    go.gn_officer_id,
    NULL,
    NULL,
    'Application reviewed and field visit scheduled.',
    NULL,
    NULL,
    NOW() - INTERVAL 5 DAY,
    NULL
FROM residents r
JOIN gn_officers go ON go.user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk')
WHERE r.user_id = (SELECT user_id FROM users WHERE email = 'resident@egrama.lk');

INSERT INTO
    service_requests (
        resident_id,
        service_type,
        status,
        gn_area_id,
        assigned_gn_officer_id,
        assigned_ds_officer_id,
        assigned_registrar_id,
        gn_remarks,
        ds_remarks,
        registrar_remarks,
        apply_date,
        complete_date
    )
SELECT
    r.resident_id,
    'nic_renewal',
    'forwarded_to_ds',
    4,
    go.gn_officer_id,
    dso.ds_officer_id,
    NULL,
    'Identity confirmed and forwarded to DS office.',
    NULL,
    NULL,
    NOW() - INTERVAL 8 DAY,
    NULL
FROM residents r
JOIN gn_officers go ON go.user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk')
JOIN ds_officers dso ON dso.user_id = (SELECT user_id FROM users WHERE email = 'ds.officer@egrama.lk')
WHERE r.user_id = (SELECT user_id FROM users WHERE email = 'resident@egrama.lk');

INSERT INTO
    service_requests (
        resident_id,
        service_type,
        status,
        gn_area_id,
        assigned_gn_officer_id,
        assigned_ds_officer_id,
        assigned_registrar_id,
        gn_remarks,
        ds_remarks,
        registrar_remarks,
        apply_date,
        complete_date
    )
SELECT
    r.resident_id,
    'birth_cert',
    'forwarded_to_registrar',
    4,
    go.gn_officer_id,
    NULL,
    rg.registrar_id,
    'Forwarded to registrar after GN document review.',
    NULL,
    NULL,
    NOW() - INTERVAL 6 DAY,
    NULL
FROM residents r
JOIN gn_officers go ON go.user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk')
JOIN registrars rg ON rg.user_id = (SELECT user_id FROM users WHERE email = 'registrar@egrama.lk')
WHERE r.user_id = (SELECT user_id FROM users WHERE email = 'resident@egrama.lk');

INSERT INTO
    service_requests (
        resident_id,
        service_type,
        status,
        gn_area_id,
        assigned_gn_officer_id,
        assigned_ds_officer_id,
        assigned_registrar_id,
        gn_remarks,
        ds_remarks,
        registrar_remarks,
        apply_date,
        complete_date
    )
SELECT
    r.resident_id,
    'character_cert',
    'completed',
    4,
    go.gn_officer_id,
    NULL,
    NULL,
    'Character certificate issued after resident interview.',
    NULL,
    NULL,
    NOW() - INTERVAL 15 DAY,
    NOW() - INTERVAL 13 DAY
FROM residents r
JOIN gn_officers go ON go.user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk')
WHERE r.user_id = (SELECT user_id FROM users WHERE email = 'resident@egrama.lk');

INSERT INTO
    service_requests (
        resident_id,
        service_type,
        status,
        gn_area_id,
        assigned_gn_officer_id,
        assigned_ds_officer_id,
        assigned_registrar_id,
        gn_remarks,
        ds_remarks,
        registrar_remarks,
        apply_date,
        complete_date
    )
SELECT
    r.resident_id,
    'electoral_reg',
    'forwarded_to_registrar',
    4,
    go.gn_officer_id,
    NULL,
    rg.registrar_id,
    'Polling division recommendation added and forwarded to registrar.',
    NULL,
    NULL,
    NOW() - INTERVAL 4 DAY,
    NULL
FROM residents r
JOIN gn_officers go ON go.user_id = (SELECT user_id FROM users WHERE email = 'gn.officer@egrama.lk')
JOIN registrars rg ON rg.user_id = (SELECT user_id FROM users WHERE email = 'registrar@egrama.lk')
WHERE r.user_id = (SELECT user_id FROM users WHERE email = 'resident@egrama.lk');

INSERT INTO
    residency_applications (
        service_id,
        salutation,
        initial_name,
        names_denoted_by_initials,
        nic,
        date_of_birth,
        gender,
        religion,
        email,
        mobile_no,
        telephone_residence,
        private_address,
        postal_address,
        move_in_date,
        length_of_residence_months,
        proof_of_address,
        residency_type,
        father_name,
        father_address,
        father_contact,
        mother_name,
        mother_address,
        mother_contact
    )
SELECT
    service_id,
    'Ms',
    'T. Perera',
    'Thanusha Perera',
    '200012345678',
    '2000-05-02',
    'Female',
    'Buddhist',
    'resident@egrama.lk',
    '0771234567',
    '0112345678',
    '123, Lake Road, Narahenpita',
    '123, Lake Road, Narahenpita',
    CURDATE() - INTERVAL 18 MONTH,
    18,
    NULL,
    'temporary',
    'Sunil Perera',
    '123, Lake Road, Narahenpita',
    '0715555555',
    'Malkanthi Perera',
    '123, Lake Road, Narahenpita',
    '0716666666'
FROM service_requests
WHERE service_type = 'residency_temp'
LIMIT 1;

INSERT INTO
    nic_applications (
        service_id,
        full_name,
        date_of_birth,
        address,
        category,
        photos_number,
        change_description
    )
SELECT
    service_id,
    'Thanusha Perera',
    '2000-05-02',
    '123, Lake Road, Narahenpita',
    'renewal',
    'PR-2026-104',
    'Renewal due to card wear and tear'
FROM service_requests
WHERE service_type = 'nic_renewal'
LIMIT 1;

INSERT INTO
    birth_cert_applications (
        service_id,
        applicant_name,
        applicant_address,
        person_full_name,
        sex,
        copies_required,
        date_of_birth,
        place_of_occurrence,
        registrar_division,
        revenue_district,
        registration_entry_no,
        registration_entry_date,
        search_period,
        father_full_name,
        mother_full_name,
        amount_paid
    )
SELECT
    service_id,
    'Thanusha Perera',
    '123, Lake Road, Narahenpita',
    'Thanusha Perera',
    'Female',
    2,
    '2000-05-02',
    'Colombo South Teaching Hospital',
    'Colombo',
    'Colombo',
    'BC-2000-452',
    '2000-05-12',
    '2000',
    'Sunil Perera',
    'Malkanthi Perera',
    100.00
FROM service_requests
WHERE service_type = 'birth_cert'
LIMIT 1;

INSERT INTO
    character_cert_applications (
        service_id,
        reason,
        marriage_status
    )
SELECT
    service_id,
    'Employment purpose',
    'single'
FROM service_requests
WHERE service_type = 'character_cert'
LIMIT 1;

INSERT INTO
    electoral_applications (
        service_id,
        full_name_nic,
        nic_no,
        date_of_birth,
        gender,
        relationship_to_chief,
        chief_occupant_name,
        chief_occupant_nic,
        chief_occupant_address,
        chief_occupant_phone,
        chief_occupant_whatsapp,
        electoral_district,
        polling_division,
        polling_division_no,
        gn_division,
        village_street,
        household_no,
        recommendation
    )
SELECT
    service_id,
    'Thanusha Perera',
    '200012345678',
    '2000-05-02',
    'Female',
    'Daughter',
    'Sunil Perera',
    '781234567V',
    '123, Lake Road, Narahenpita',
    '0715555555',
    '0715555555',
    'Colombo',
    'Borella',
    'PD-12',
    'Narahenpita 520A',
    'Lake Road',
    '14',
    'qualified'
FROM service_requests
WHERE service_type = 'electoral_reg'
LIMIT 1;

INSERT INTO
    appointments (
        service_id,
        resident_id,
        gn_officer_id,
        appointment_date,
        appointment_time,
        reason,
        status,
        resident_remarks
    )
SELECT
    sr.service_id,
    sr.resident_id,
    sr.assigned_gn_officer_id,
    CURDATE() + INTERVAL 2 DAY,
    '09:30:00',
    'Residence verification visit',
    'proposed',
    NULL
FROM service_requests sr
WHERE sr.service_type = 'residency_temp'
LIMIT 1;

INSERT INTO
    appointments (
        service_id,
        resident_id,
        gn_officer_id,
        appointment_date,
        appointment_time,
        reason,
        status,
        resident_remarks
    )
SELECT
    sr.service_id,
    sr.resident_id,
    sr.assigned_gn_officer_id,
    CURDATE() - INTERVAL 14 DAY,
    '10:00:00',
    'Interview for character certificate',
    'completed',
    'Interview completed successfully'
FROM service_requests sr
WHERE sr.service_type = 'character_cert'
LIMIT 1;

INSERT INTO
    service_status_log (
        service_id,
        old_status,
        new_status,
        changed_by,
        remarks
    )
SELECT
    sr.service_id,
    'submitted',
    sr.status,
    u.user_id,
    sr.gn_remarks
FROM service_requests sr
JOIN users u ON u.email = 'gn.officer@egrama.lk';
