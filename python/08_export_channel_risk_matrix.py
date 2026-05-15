# ============================================================
# File: 08_export_channel_risk_matrix.py
# Project: Hotel Booking Information Management Project
# Purpose: Export channel risk matrix results
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd

print("Running channel risk matrix analysis...")

project_root = Path(__file__).resolve().parents[1]

database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "06_channel_risk_matrix.sql"
output_path = project_root / "data" / "processed" / "channel_risk_matrix.csv"

if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

conn = sqlite3.connect(database_path)
cursor = conn.cursor()

cursor.executescript(sql_script)

risk_df = pd.read_sql_query(
    "SELECT * FROM vw_channel_risk_matrix;",
    conn
)

risk_df.to_csv(output_path, index=False, encoding="utf-8-sig")

conn.commit()
conn.close()

print("Channel risk matrix exported successfully.")
print(risk_df)
print(f"CSV saved to: {output_path}")