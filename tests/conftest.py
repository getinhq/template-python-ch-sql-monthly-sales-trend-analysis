import sqlite3
from pathlib import Path
import pytest

@pytest.fixture(scope="session")
def retail_db(tmp_path_factory):
    base = Path(__file__).resolve().parents[1]
    db = base / "data" / "retail.db"
    sql = (base / "data" / "retail.sql").read_text()
    conn = sqlite3.connect(db)
    conn.executescript(sql)
    conn.commit()
    conn.close()
    return db
