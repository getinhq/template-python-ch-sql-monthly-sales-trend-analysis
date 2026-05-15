import sqlite3
from pathlib import Path
from src.monthly_sales import monthly_revenue

def test_monthly(retail_db):
    conn = sqlite3.connect(retail_db)
    rows = monthly_revenue(conn)
    assert len(rows) >= 1
    assert len(rows[0]) == 3
