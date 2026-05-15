# ============================================================
# File: 04_export_business_analysis.py
# Project: Hotel Booking Information Management Project
# Purpose: Run business analysis SQL and export dashboard-ready CSV files
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd

print("Running business analysis SQL...")

project_root = Path(__file__).resolve().parents[1]

database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "03_business_analysis.sql"
output_folder = project_root / "data" / "processed"

if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

conn = sqlite3.connect(database_path)
cursor = conn.cursor()
cursor.executescript(sql_script)

views_to_export = {
    "vw_overall_kpi_summary": "overall_kpi_summary.csv",
    "vw_hotel_type_performance": "hotel_type_performance.csv",
    "vw_channel_performance": "channel_performance.csv",
    "vw_market_segment_performance": "market_segment_performance.csv",
    "vw_customer_type_performance": "customer_type_performance.csv",
    "vw_monthly_booking_trend": "monthly_booking_trend.csv",
    "vw_deposit_type_cancellation": "deposit_type_cancellation.csv"
}

for view_name, file_name in views_to_export.items():
    df = pd.read_sql_query(f"SELECT * FROM {view_name};", conn)
    output_path = output_folder / file_name
    df.to_csv(output_path, index=False, encoding="utf-8-sig")
    print(f"Exported {file_name}: {df.shape[0]} rows")

conn.commit()
conn.close()

print("Business analysis files exported successfully.")