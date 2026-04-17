from flask import Blueprint, render_template, session, redirect, url_for
from models.db import get_db

admin_bp = Blueprint('admin', __name__)

@admin_bp.route('/dashboard')
def dashboard():
    if session.get('role') != 'super_admin':
        return redirect(url_for('auth.login'))

    db = get_db()
    cursor = db.cursor()

    cursor.execute('SELECT COUNT(*) as total FROM residents')
    total_residents = cursor.fetchone()['total']

    cursor.execute('SELECT COUNT(*) as total FROM service_requests')
    total_requests = cursor.fetchone()['total']

    cursor.execute('SELECT status, COUNT(*) as count FROM service_requests GROUP BY status')
    status_summary = cursor.fetchall()

    cursor.execute('SELECT service_type, COUNT(*) as count FROM service_requests GROUP BY service_type')
    service_counts = cursor.fetchall()

    cursor.execute('''
        SELECT sr.service_id, sr.service_type, sr.status, sr.apply_date,
               r.full_name, d.name AS district_name, gn.name AS gn_area_name
        FROM service_requests sr
        JOIN residents r ON sr.resident_id = r.resident_id
        JOIN districts d ON r.district_id = d.district_id
        JOIN gn_areas gn ON sr.gn_area_id = gn.gn_area_id
        ORDER BY sr.apply_date DESC
        LIMIT 10
    ''')
    recent_requests = cursor.fetchall()

    cursor.execute('''
        SELECT d.name AS district_name, COUNT(*) AS resident_count
        FROM residents r
        JOIN districts d ON r.district_id = d.district_id
        GROUP BY d.name
        ORDER BY resident_count DESC
        LIMIT 5
    ''')
    top_districts = cursor.fetchall()

    return render_template(
        'admin/dashboard_new.html',
        total_residents=total_residents,
        total_requests=total_requests,
        status_summary=status_summary,
        service_counts=service_counts,
        recent_requests=recent_requests,
        top_districts=top_districts
    )