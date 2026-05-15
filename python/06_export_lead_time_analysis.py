# ============================================================
# File: 06_export_lead_time_analysis.py
# Project: Hotel Booking Information Management Project
# Purpose: Export lead time cancellation risk analysis
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd

print("Running lead time risk analysis...")

project_root = Path(__file__).resolve().parents[1]

database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "04_lead_time_risk_analysis.sql"
output_path = project_root / "data" / "processed" / "lead_time_cancellation_risk.csv"

if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

conn = sqlite3.connect(database_path)
cursor = conn.cursor()

cursor.executescript(sql_script)

lead_time_df = pd.read_sql_query(
    "SELECT * FROM vw_lead_time_cancellation_risk ORDER BY lead_time_order;",
    conn
)

lead_time_df.to_csv(output_path, index=False, encoding="utf-8-sig")

conn.commit()
conn.close()

print("Lead time cancellation risk analysis exported successfully.")
print(lead_time_df)
print(f"CSV saved to: {output_path}")