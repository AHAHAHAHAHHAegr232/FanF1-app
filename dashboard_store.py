import sqlite3
from pathlib import Path
from contextlib import closing

from dashboard_models import DashboardPreferences

DB_Path = Path(__file__).parent / "fanf1.db"


def connect():
    connection = sqlite3.connect(DB_Path)

    connection.execute("""
        CREATE TABLE IF NOT EXISTS dashboard(
        id INTEGER PRIMARY KEY,
        preferences TEXT NOT NULL
         )
     """)

    return connection

def connect():
    fanf1_data = sqlite3.connect("fanf1.db")
    return fanf1_data

def save_dashboard(preferences: DashboardPreferences):
    with closing(connect()) as connection:
        with connection:
            connection.execute(
                "INSERT OR REPLACE INTO dashboard (id, preferences) VALUES (?, ?)",
                (1, preferences.model_dump_json())
            )
    
    return preferences

def load_dashboard():
    with closing(connect()) as connection:
        row = connection.execute(
            "SELECT preferences FROM dashboard WHERE id = ?",
            (1,)
        ).fetchone()

    if row is None:
        return DashboardPreferences()
    
    return DashboardPreferences.model_validate_json(row[0])