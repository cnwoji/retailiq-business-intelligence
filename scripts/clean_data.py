from pathlib import Path
import pandas as pd

# Find the project folder and load the original data
root = Path(__file__).resolve().parents[1]
raw_file = next((root / "data" / "raw").glob("*.xls*"))
df = pd.read_excel(raw_file, sheet_name="Orders")

# Simpler column names, e.g. "Order ID" becomes "order_id"
df.columns = df.columns.str.lower().str.replace(r"[ /-]", "_", regex=True)

# Postal codes are labels, not numbers. US codes need 5 digits.
df["postal_code"] = df["postal_code"].astype(str)
us = df["country_region"] == "United States"
df.loc[us, "postal_code"] = df.loc[us, "postal_code"].str.zfill(5)

# Keep repeated rows, but mark them
df["possible_duplicate"] = df.drop(columns="row_id").duplicated(keep=False)

# How long each order took to ship
df["shipping_days"] = (df["ship_date"] - df["order_date"]).dt.days

output = root / "data" / "processed" / "orders_clean.csv"
df.to_csv(output, index=False)
print(f"Saved {len(df)} rows to {output.name}")