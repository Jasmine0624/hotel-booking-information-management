# ============================================================
# File: 07_export_revenue_impact.py
# Project: Hotel Booking Information Management Project
# Purpose: Export revenue impact analysis results
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd

print("Running revenue impact analysis...")

project_root = Path(__file__).resolve().parents[1]

database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "05_revenue_impact_analysis.sql"
output_path = project_root / "data" / "processed" / "revenue_impact_analysis.csv"

if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

conn = sqlite3.connect(database_path)
cursor = conn.cursor()

cursor.executescript(sql_script)

revenue_df = pd.read_sql_query(
    """
    SELECT
        segment_type,
        segment_name,
        total_bookings,
        canceled_bookings,
        cancellation_rate,
        actual_revenue,
        potential_lost_revenue,
        ROUND(
            potential_lost_revenue * 100.0 /
            NULLIF(actual_revenue + potential_lost_revenue, 0),
            2
        ) AS revenue_at_risk_rate
    FROM vw_revenue_impact_analysis
    ORDER BY potential_lost_revenue DESC;
    """,
    conn
)

revenue_df.to_csv(output_path, index=False, encoding="utf-8-sig")

conn.commit()
conn.close()

print("Revenue impact analysis exported successfully.")
print(revenue_df.head(20))
print(f"CSV saved to: {output_path}")