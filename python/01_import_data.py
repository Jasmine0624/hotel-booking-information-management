# ============================================================
# File: 01_import_data.py
# Project: Hotel Booking Information Management Project
# Purpose: Import raw CSV data into a SQLite database
# ============================================================

import sqlite3
from pathlib import Path

import pandas as pd


# 1. 设置项目路径
# Path(__file__) 表示当前这个 Python 文件的位置
# parents[1] 表示回到项目根目录 hotel-information-management-project
project_root = Path(__file__).resolve().parents[1]

# 2. 设置原始数据路径和数据库保存路径
csv_path = project_root / "data" / "raw" / "hotel_bookings.csv"
database_path = project_root / "data" / "processed" / "hotel_booking.db"

# 3. 检查 CSV 文件是否存在
if not csv_path.exists():
    raise FileNotFoundError(f"CSV file not found: {csv_path}")

# 4. 读取 CSV 数据
print("Loading CSV file...")
df = pd.read_csv(csv_path)

# 5. 简单查看数据规模
print("CSV loaded successfully.")
print(f"Rows: {df.shape[0]}")
print(f"Columns: {df.shape[1]}")

# 6. 创建 processed 文件夹
database_path.parent.mkdir(parents=True, exist_ok=True)

# 7. 连接 SQLite 数据库
# 如果 hotel_booking.db 不存在，Python 会自动创建
conn = sqlite3.connect(database_path)

# 8. 把 DataFrame 写入数据库表
# 表名叫 hotel_bookings_raw，表示原始订单数据表
df.to_sql(
    name="hotel_bookings_raw",
    con=conn,
    if_exists="replace",
    index=False
)

# 9. 检查导入后的记录数量
query = "SELECT COUNT(*) AS total_records FROM hotel_bookings_raw;"
record_count = pd.read_sql_query(query, conn)

print("Data imported into SQLite successfully.")
print(record_count)

# 10. 关闭数据库连接
conn.close()

print(f"Database saved to: {database_path}")