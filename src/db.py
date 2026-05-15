import sqlite3
from pathlib import Path

def connect() -> sqlite3.Connection:
    db_path = Path(__file__).resolve().parents[1] / "data" / "retail.db"
    if not db_path.exists():
        raise FileNotFoundError("run tests once to build retail.db")
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row
    return conn
