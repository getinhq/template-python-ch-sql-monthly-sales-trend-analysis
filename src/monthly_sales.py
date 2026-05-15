import sqlite3

def monthly_revenue(conn: sqlite3.Connection) -> list[tuple[int, int, float]]:
    """Return (year, month, total_revenue) ordered chronologically."""
    raise NotImplementedError
