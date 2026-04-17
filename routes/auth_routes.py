from flask import Blueprint, render_template, request, redirect, url_for, flash, session
from werkzeug.security import check_password_hash, generate_password_hash
from models.db import get_db
from forms import LoginForm, ResidentRegistrationForm

auth_bp = Blueprint('auth', __name__)

@auth_bp.route('/')
def index():
    return render_template('index.html')

@auth_bp.route('/login', methods=['GET', 'POST'])
def login():
    form = LoginForm()
    if form.validate_on_submit():
        email = form.email.data
        password = form.password.data

        db = get_db()
        cursor = db.cursor()
        cursor.execute("SELECT * FROM users WHERE email = ?", (email,))
        user = cursor.fetchone()

        if user and check_password_hash(user['password_hash'], password):
            session['user_id'] = user['user_id']
            session['role'] = user['role']
            return redirect(url_for('auth.dashboard'))
        else:
            flash('Invalid credentials', 'danger')

    return render_template('login.html', form=form)

@auth_bp.route('/dashboard')
def dashboard():
    if 'user_id' not in session:
        return redirect(url_for('auth.login'))

    role = session['role']
    if role == 'super_admin':
        return redirect(url_for('admin.dashboard'))
    elif role == 'resident':
        return redirect(url_for('resident.dashboard'))
    # Add other roles...

    return render_template('dashboard.html')

@auth_bp.route('/register', methods=['GET', 'POST'])
def register():
    form = ResidentRegistrationForm()
    db = get_db()
    cursor = db.cursor()

    # Populate district choices with Sri Lankan districts
    cursor.execute("SELECT district_id, name FROM districts GROUP BY name ORDER BY name")
    districts = cursor.fetchall()
    form.district_id.choices = [(d['district_id'], d['name']) for d in districts]

    # Populate DS and GN choices from submitted selection if available
    form.ds_area_id.choices = []
    form.gn_area_id.choices = []

    if form.district_id.data:
        cursor.execute("SELECT ds_area_id, name FROM ds_areas WHERE district_id = ? ORDER BY name", (form.district_id.data,))
        ds_areas = cursor.fetchall()
        form.ds_area_id.choices = [(ds['ds_area_id'], ds['name']) for ds in ds_areas]

    if form.ds_area_id.data:
        cursor.execute("SELECT gn_area_id, name FROM gn_areas WHERE ds_area_id = ? ORDER BY name", (form.ds_area_id.data,))
        gn_areas = cursor.fetchall()
        form.gn_area_id.choices = [(gn['gn_area_id'], gn['name']) for gn in gn_areas]

    if form.validate_on_submit():
        # Check if email or NIC already exists
        cursor.execute("SELECT user_id FROM users WHERE email = ?", (form.email.data,))
        if cursor.fetchone():
            flash('Email already registered', 'danger')
            return render_template('register.html', form=form)

        cursor.execute("SELECT resident_id FROM residents WHERE nic = ?", (form.nic.data,))
        if cursor.fetchone():
            flash('NIC already registered', 'danger')
            return render_template('register.html', form=form)

        # Create user
        password_hash = generate_password_hash(form.password.data)
        cursor.execute("""
            INSERT INTO users (email, password_hash, role, is_active, is_first_login, is_email_verified)
            VALUES (?, ?, 'resident', 1, 1, 0)
        """, (form.email.data, password_hash))
        user_id = cursor.lastrowid

        # Create resident
        cursor.execute("""
            INSERT INTO residents (
                user_id, full_name, name_with_initials, nic, date_of_birth, gender, address,
                mobile_no, residence_phone, district_id, ds_area_id, gn_area_id
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            user_id, form.full_name.data, form.name_with_initials.data, form.nic.data,
            form.date_of_birth.data, form.gender.data, form.address.data,
            form.mobile_no.data, form.residence_phone.data,
            form.district_id.data, form.ds_area_id.data, form.gn_area_id.data
        ))

        db.commit()
        flash('Registration successful! Please login.', 'success')
        return redirect(url_for('auth.login'))

    return render_template('register.html', form=form)

@auth_bp.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('auth.index'))