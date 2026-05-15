# ============================================================
# File: 02_run_sql.py
# Project: Hotel Booking Information Management Project
# Purpose: Run SQL script to create analysis view
# ============================================================

import sqlite3
from pathlib import Path


# 1. Set project root path
project_root = Path(__file__).resolve().parents[1]

# 2. Set database path and SQL file path
database_path = project_root / "data" / "processed" / "hotel_booking.db"
sql_file_path = project_root / "sql" / "01_create_analysis_view.sql"

# 3. Check whether files exist
if not database_path.exists():
    raise FileNotFoundError(f"Database file not found: {database_path}")

if not sql_file_path.exists():
    raise FileNotFoundError(f"SQL file not found: {sql_file_path}")

# 4. Read SQL script
with open(sql_file_path, "r", encoding="utf-8") as file:
    sql_script = file.read()

# 5. Connect to SQLite database
conn = sqlite3.connect(database_path)
cursor = conn.cursor()

# 6. Execute SQL script
cursor.executescript(sql_script)

# 7. Test whether the view is created successfully
cursor.execute("SELECT COUNT(*) FROM vw_hotel_bookings_enriched;")
total_records = cursor.fetchone()[0]

# 8. Save and close
conn.commit()
conn.close()

print("SQL script executed successfully.")
print("View created: vw_hotel_bookings_enriched")
print(f"Total records in view: {total_records}")