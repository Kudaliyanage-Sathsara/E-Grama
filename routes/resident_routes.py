from flask import Blueprint, render_template, session, redirect, url_for, flash
from models.db import get_db
from forms import ServiceRequestForm

resident_bp = Blueprint('resident', __name__)

@resident_bp.route('/dashboard')
def dashboard():
    if session.get('role') != 'resident':
        return redirect(url_for('auth.login'))

    user_id = session['user_id']
    db = get_db()
    cursor = db.cursor()

    # Get resident info
    cursor.execute("""
        SELECT r.*, d.name as district_name, ds.name as ds_area_name, gn.name as gn_area_name
        FROM residents r
        JOIN districts d ON r.district_id = d.district_id
        JOIN ds_areas ds ON r.ds_area_id = ds.ds_area_id
        JOIN gn_areas gn ON r.gn_area_id = gn.gn_area_id
        WHERE r.user_id = ?
    """, (user_id,))
    resident = cursor.fetchone()

    # Get service requests
    cursor.execute("""
        SELECT sr.*, gn.name as gn_area_name
        FROM service_requests sr
        JOIN gn_areas gn ON sr.gn_area_id = gn.gn_area_id
        WHERE sr.resident_id = (SELECT resident_id FROM residents WHERE user_id = ?)
        ORDER BY sr.apply_date DESC
    """, (user_id,))
    requests = cursor.fetchall()

    # Request summary
    cursor.execute("""
        SELECT
            COUNT(*) AS total,
            SUM(CASE WHEN status = 'submitted' THEN 1 ELSE 0 END) AS submitted,
            SUM(CASE WHEN status = 'under_review' THEN 1 ELSE 0 END) AS under_review,
            SUM(CASE WHEN status = 'approved' THEN 1 ELSE 0 END) AS approved,
            SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed,
            SUM(CASE WHEN status = 'rejected' THEN 1 ELSE 0 END) AS rejected
        FROM service_requests
        WHERE resident_id = (SELECT resident_id FROM residents WHERE user_id = ?)
    """, (user_id,))
    summary = cursor.fetchone()

    return render_template('resident/dashboard_new.html', resident=resident, requests=requests, summary=summary)

@resident_bp.route('/request/<int:service_id>')
def request_detail(service_id):
    if session.get('role') != 'resident':
        return redirect(url_for('auth.login'))

    user_id = session['user_id']
    db = get_db()
    cursor = db.cursor()

    cursor.execute("""
        SELECT sr.*, r.full_name, d.name AS district_name, ds.name AS ds_area_name, gn.name AS gn_area_name
        FROM service_requests sr
        JOIN residents r ON sr.resident_id = r.resident_id
        JOIN districts d ON r.district_id = d.district_id
        JOIN ds_areas ds ON r.ds_area_id = ds.ds_area_id
        JOIN gn_areas gn ON sr.gn_area_id = gn.gn_area_id
        WHERE sr.service_id = ? AND r.user_id = ?
    """, (service_id, user_id))
    request = cursor.fetchone()

    if not request:
        flash('Service request not found', 'danger')
        return redirect(url_for('resident.dashboard'))

    return render_template('resident/request_detail.html', request=request)

@resident_bp.route('/request-service', methods=['GET', 'POST'])
def request_service():
    if session.get('role') != 'resident':
        return redirect(url_for('auth.login'))

    form = ServiceRequestForm()
    if form.validate_on_submit():
        user_id = session['user_id']
        db = get_db()
        cursor = db.cursor()

        # Get resident info
        cursor.execute("SELECT resident_id, gn_area_id FROM residents WHERE user_id = ?", (user_id,))
        resident = cursor.fetchone()

        if not resident:
            flash('Resident profile not found', 'danger')
            return redirect(url_for('resident.dashboard'))

        # Create service request
        cursor.execute("""
            INSERT INTO service_requests (resident_id, service_type, gn_area_id)
            VALUES (?, ?, ?)
        """, (resident['resident_id'], form.service_type.data, resident['gn_area_id']))

        db.commit()
        flash('Service request submitted successfully!', 'success')
        return redirect(url_for('resident.dashboard'))

    return render_template('resident/request_service.html', form=form)