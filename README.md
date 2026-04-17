# eGrama Demo Setup

eGrama is a Flask + SQLite web application for managing resident registration, GN-led service review, DS approvals, registrar workflows, and officer administration.

## Requirements
- Python 3.12+

## Install
```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

## Configure
Update `.env` if needed. The database will be created automatically as `egrama.db` in the project root.

## Database Setup
The database schema is created automatically when the app starts. To seed initial data:

```powershell
python seed.py
```

`app.py` also creates the super admin account automatically on first run if it does not already exist:

- `admin@egrama.lk / Admin@123`

## Demo Accounts
- Super Admin: `admin@egrama.lk / Admin@123`
- Resident: `resident@egrama.lk / Resident@123`
- Permanent Resident: `permanent.resident@gmail.com / Resident@123`
- GN Officer: `gn.officer@egrama.lk / Demo@123`
- DS Officer: `ds.officer@egrama.lk / Demo@123`
- Registrar: `registrar@egrama.lk / Demo@123`
- Admin GN Officer: `admin.gn@egrama.lk / Demo@123`

## Run
```powershell
# Activate the virtual environment first
.venv\Scripts\Activate.ps1

# Then start the app
python app.py
```

If you do not activate the virtual environment, use the full path:
```powershell
c:/Users/Thanuja/Desktop/GN-Project-main/.venv/Scripts/python.exe app.py
```

The app runs on `http://127.0.0.1:5000`.

## Uploads
- Uploaded files are stored under `static/uploads/`
- The app creates `profiles`, `nic`, and `documents` folders automatically at startup
- File paths are saved relative to the `static` folder so they can be opened directly from review pages

## Demo Scenarios Included In Seed Data
- Resident with temporary residency already registered
- Residency application in `appointment_scheduled`
- NIC renewal in `forwarded_to_ds`
- Birth certificate request in `forwarded_to_registrar`
- Character certificate already `completed`
- Electoral registration in `forwarded_to_registrar`
