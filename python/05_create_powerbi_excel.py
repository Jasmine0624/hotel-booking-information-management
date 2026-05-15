# ============================================================
# File: 05_create_powerbi_excel.py
# Project: Hotel Booking Information Management Project
# Purpose: Combine processed CSV files into one Excel workbook for Power BI
# ============================================================

from pathlib import Path
import pandas as pd

project_root = Path(__file__).resolve().parents[1]
processed_folder = project_root / "data" / "processed"
output_path = processed_folder / "powerbi_dashboard_data.xlsx"

csv_files = {
    "overall_kpi_summary": "overall_kpi_summary.csv",
    "data_quality_summary": "data_quality_summary.csv",
    "hotel_type_performance": "hotel_type_performance.csv",
    "channel_performance": "channel_performance.csv",
    "market_segment_performance": "market_segment_performance.csv",
    "customer_type_performance": "customer_type_performance.csv",
    "monthly_booking_trend": "monthly_booking_trend.csv",
    "deposit_type_cancellation": "deposit_type_cancellation.csv"
}

with pd.ExcelWriter(output_path, engine="openpyxl") as writer:
    for sheet_name, file_name in csv_files.items():
        file_path = processed_folder / file_name

        if file_path.exists():
            df = pd.read_csv(file_path)
            df.to_excel(writer, sheet_name=sheet_name, index=False)
            print(f"Added sheet: {sheet_name}")
        else:
            print(f"Missing file: {file_name}")

print(f"Excel workbook created successfully: {output_path}")