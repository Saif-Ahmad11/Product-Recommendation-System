from sqlalchemy import create_engine, text
import os

DB_USER = os.getenv('DB_USER', 'root')
DB_PASS = os.getenv('DB_PASS', '')
DB_HOST = os.getenv('DB_HOST', '127.0.0.1')
DB_PORT = os.getenv('DB_PORT', '3308')
DB_NAME = os.getenv('DB_NAME', 'recommender_db')

DATABASE_URL = f"mysql+mysqlconnector://{DB_USER}:{DB_PASS}@{DB_HOST}:{DB_PORT}/{DB_NAME}"

engine = create_engine(DATABASE_URL, pool_pre_ping=True, pool_size=10, max_overflow=20)

def get_engine():
    return engine

def run_sql(sql, params=None):
    with engine.connect() as conn:
        return conn.execute(text(sql), params or {})
