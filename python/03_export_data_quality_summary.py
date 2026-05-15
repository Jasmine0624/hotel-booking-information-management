# ============================================================
# File: 03_export_data_quality_summary.py
# Project: Hotel Booking Information Management Project
# Purpose: Run data quality SQL and export summary results
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd

print("Running data quality summary SQL...")

# 1. Set project root path
project_root = Path(__file__).resolve().parents[1]

# 2. Set file paths
database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "02_data_quality_summary.sql"
output_path = project_root / "data" / "processed" / "data_quality_summary.csv"

# 3. Check files
if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

# 4. Read SQL script
with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

# 5. Connect to database and run SQL
conn = sqlite3.connect(database_path)
cursor = conn.cursor()
cursor.executescript(sql_script)

# 6. Read data quality summary view
summary_df = pd.read_sql_query(
    "SELECT * FROM vw_data_quality_summary ORDER BY issue_count DESC;",
    conn
)

# 7. Export result as CSV
summary_df.to_csv(output_path, index=False, encoding="utf-8-sig")

conn.commit()
conn.close()

print("Data quality summary created successfully.")
print(summary_df)
print(f"Summary CSV saved to: {output_path}")