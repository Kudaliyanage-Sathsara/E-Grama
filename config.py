import os
from dotenv import load_dotenv

load_dotenv()


class Config:
    SECRET_KEY = os.environ.get('SECRET_KEY', 'egrama-super-secret-key-2024')
    WTF_CSRF_SECRET_KEY = os.environ.get('WTF_CSRF_SECRET_KEY', 'egrama-csrf-secret-key-2024')

    # SQLite Configuration (file-based database)
    DATABASE = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'egrama.db')

    # Upload Configuration
    UPLOAD_FOLDER = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'static', 'uploads')
    MAX_CONTENT_LENGTH = 5 * 1024 * 1024  # 5MB max file size
    ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg', 'pdf'}

    # Session Configuration
    PERMANENT_SESSION_LIFETIME = 3600  # 1 hour