#!/usr/bin/env python
# coding: utf-8

import pandas as pd
import re
import argparse

# ------------------------------
# 1. Command-line arguments
# ------------------------------
parser = argparse.ArgumentParser(description="Clean Airbnb CSV and convert price to EUR.")
parser.add_argument("input_csv", help="Path to the input CSV file")
parser.add_argument("--output_csv", help="Path to save the cleaned CSV", default=None)
parser.add_argument("--usd_to_eur", type=float, default=0.85, help="Conversion rate USD -> EUR")
args = parser.parse_args()

file_path = args.input_csv

# ------------------------------
# 2. Load CSV
# ------------------------------
df = pd.read_csv(file_path)
print(f"Loaded {file_path} with shape {df.shape}")

# ------------------------------
# 3. Drop unwanted columns
# ------------------------------
cols_to_drop = [
    "neighborhood_overview", 
    "host_location", 
    "neighbourhood",
    "host_neighbourhood",
    "calendar_updated",
    "requires_license",
    "license",
    "region_parent_id",
    "region_parent_name",
    "region_parent_parent_id",
    "region_parent_parent_name"
]

df = df.drop(columns=[c for c in cols_to_drop if c in df.columns])
print(f"After dropping columns: {df.shape}")

# ------------------------------
# 4. Convert booleans
# ------------------------------
bool_cols = [
    'host_is_superhost', 
    'host_has_profile_pic', 
    'host_identity_verified',
    'has_availability', 
    'instant_bookable'
]

for col in bool_cols:
    if col in df.columns:
        df[col] = df[col].replace({'t': True, 'f': False})

print("Boolean columns types:")
print(df[bool_cols].dtypes)

# ------------------------------
# 5. Fill bathrooms from bathrooms_text
# ------------------------------
def extract_numeric(text):
    if pd.isnull(text):
        return None
    match = re.search(r'\d+(\.\d+)?', str(text))
    if match:
        return float(match.group())
    return None

if 'bathrooms' in df.columns and 'bathrooms_text' in df.columns:
    df['bathrooms'] = df.apply(
        lambda row: extract_numeric(row['bathrooms_text']) 
                    if pd.isnull(row['bathrooms']) else row['bathrooms'], axis=1
    )

# ------------------------------
# 6. Convert price to EUR
# ------------------------------
def clean_price(x):
    if pd.isnull(x):
        return None
    try:
        x = str(x).replace('$', '').replace(',', '')
        return int(float(x) * args.usd_to_eur)
    except:
        return None

if 'price' in df.columns:
    df['price_eur'] = df['price'].apply(clean_price)

# ------------------------------
# 7. Save cleaned CSV
# ------------------------------
if args.output_csv:
    df.to_csv(args.output_csv, index=False)
    print(f"Saved cleaned CSV to {args.output_csv}")
else:
    print("No output path provided, cleaned DataFrame not saved.")
