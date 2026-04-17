"""eGrama - Grama Niladhari Service Automation System."""

import os
from flask import Flask, render_template
from config import Config
from models.db import init_db, mysql, get_db
from werkzeug.security import generate_password_hash
from flask_wtf.csrf import CSRFProtect

def create_app():
    """Application factory."""
    app = Flask(__name__)
    app.config.from_object(Config)

    # Initialize CSRF protection
    csrf = CSRFProtect(app)

    # Ensure upload directories exist
    upload_dirs = ['profiles', 'nic', 'documents']
    for d in upload_dirs:
        os.makedirs(os.path.join(app.config['UPLOAD_FOLDER'], d), exist_ok=True)

    # Initialize database
    init_db(app)
    with app.app_context():
        from models.service_model import ServiceModel
        ServiceModel.ensure_character_certificate_schema()

    # Register blueprints (will add step by step)
    from routes.auth_routes import auth_bp
    from routes.admin_routes import admin_bp
    from routes.api_routes import api_bp
    from routes.resident_routes import resident_bp
    from routes.gn_officer_routes import gn_bp
    from routes.ds_routes import ds_bp
    from routes.registrar_routes import registrar_bp
    from routes.admin_gn_routes import admin_gn_bp

    app.register_blueprint(auth_bp)
    app.register_blueprint(admin_bp, url_prefix='/admin')
    app.register_blueprint(api_bp, url_prefix='/api')
    app.register_blueprint(resident_bp, url_prefix='/resident')
    app.register_blueprint(gn_bp, url_prefix='/gn')
    app.register_blueprint(ds_bp, url_prefix='/ds')
    app.register_blueprint(registrar_bp, url_prefix='/registrar')
    app.register_blueprint(admin_gn_bp, url_prefix='/admin-gn')

    # Register main routes
    @app.route('/terms')
    def terms():
        return render_template('terms.html')

    @app.route('/privacy')
    def privacy():
        return render_template('privacy.html')

    @app.route('/data_privacy')
    def data_privacy():
        return render_template('data_privacy.html')

    return app


def init_super_admin():
    """Create super admin if not exists. Run once during setup."""
    db = get_db()
    cursor = db.cursor()
    cursor.execute("SELECT user_id FROM users WHERE role = 'super_admin' LIMIT 1")
    if not cursor.fetchone():
        password_hash = generate_password_hash('Admin@123')
        cursor.execute(
            "INSERT INTO users (email, password_hash, role, is_active, is_first_login, is_email_verified) "
            "VALUES (?, ?, ?, ?, ?, ?)",
            ('admin@egrama.lk', password_hash, 'super_admin', 1, 0, 1)
        )
        db.commit()
        print("Super admin created: admin@egrama.lk / Admin@123")


if __name__ == '__main__':
    app = create_app()
    with app.app_context():
        init_super_admin()
    app.run(debug=True, port=5000)
