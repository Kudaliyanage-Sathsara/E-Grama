from flask import Blueprint, jsonify
from models.db import get_db

api_bp = Blueprint('api', __name__)

@api_bp.route('/ds-areas/<int:district_id>')
def get_ds_areas(district_id):
    db = get_db()
    cursor = db.cursor()
    cursor.execute("SELECT ds_area_id, name FROM ds_areas WHERE district_id = ?", (district_id,))
    ds_areas = cursor.fetchall()
    return jsonify([dict(ds) for ds in ds_areas])

@api_bp.route('/gn-areas/<int:ds_area_id>')
def get_gn_areas(ds_area_id):
    db = get_db()
    cursor = db.cursor()
    cursor.execute("SELECT gn_area_id, name FROM gn_areas WHERE ds_area_id = ?", (ds_area_id,))
    gn_areas = cursor.fetchall()
    return jsonify([dict(gn) for gn in gn_areas])