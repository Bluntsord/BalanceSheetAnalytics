import os
import glob
import pandas as pd
from sqlalchemy import create_engine

# Database Connection String
# Ensure your IP is whitelisted in pg_hba.conf for this server
DB_URL = "postgresql://postgres:quant_pass_2026@45.80.181.43:5432/BalanceSheetDB"
CSV_DIR = "Data/csv_files"

def get_engine():
    try:
        engine = create_engine(DB_URL)
        return engine
    except Exception as e:
        print(f"Failed to create engine: {e}")
        return None

def process_fx_rate(file_path, engine):
    """
    Process FX Rate.csv
    Expected columns: CCY, Rate
    Target Table: fx_rates_new (inferred)
    """
    print(f"Processing {file_path}...")
    try:
        df = pd.read_csv(file_path)
        # Rename columns to snake_case for DB
        df = df.rename(columns={'CCY': 'currency', 'Rate': 'rate'})
        
        table_name = 'fx_rates_new'
        df.to_sql(table_name, engine, if_exists='append', index=False)
        print(f"Successfully populated '{table_name}' with {len(df)} rows.")
    except Exception as e:
        print(f"Error processing {file_path}: {e}")

def process_policy_rates(file_path, engine):
    """
    Process PolicyRates.csv
    Expected columns: Date, Currency, Policy Rate
    Target Table: policy_rates (inferred)
    """
    print(f"Processing {file_path}...")
    try:
        df = pd.read_csv(file_path)
        df = df.rename(columns={
            'Date': 'date', 
            'Currency': 'currency', 
            'Policy Rate': 'policy_rate'
        })
        
        # Parse Dates (assuming dayfirst based on 25/12/2025)
        df['date'] = pd.to_datetime(df['date'], dayfirst=True)
        
        table_name = 'policy_rates'
        df.to_sql(table_name, engine, if_exists='append', index=False)
        print(f"Successfully populated '{table_name}' with {len(df)} rows.")
    except Exception as e:
        print(f"Error processing {file_path}: {e}")

def process_tgap(file_path, engine):
    """
    Process TGAP files (e.g., TGAP 20251206.csv)
    Expected columns: Currency, Rate, Amount, Deal Type, Instrument, ...
    Target Table: tgap_ledger (inferred)
    """
    print(f"Processing {file_path}...")
    try:
        df = pd.read_csv(file_path)
        
        # Normalize column names: "Deal Type" -> "deal_type"
        df.columns = [c.strip().lower().replace(' ', '_') for c in df.columns]
        
        # Convert Date columns
        date_cols = ['trade_date', 'value_date', 'maturity_date', 'report_date']
        for col in date_cols:
            if col in df.columns:
                df[col] = pd.to_datetime(df[col], errors='coerce')
        
        table_name = 'tgap_ledger'
        df.to_sql(table_name, engine, if_exists='append', index=False)
        print(f"Successfully populated '{table_name}' with {len(df)} rows.")
    except Exception as e:
        print(f"Error processing {file_path}: {e}")

def main():
    engine = get_engine()
    if not engine:
        return

    # Check if CSV directory exists
    if not os.path.exists(CSV_DIR):
        print(f"Directory {CSV_DIR} not found.")
        return

    # Find all CSV files
    csv_files = glob.glob(os.path.join(CSV_DIR, "*.csv"))
    
    if not csv_files:
        print("No CSV files found.")
        return

    print(f"Found {len(csv_files)} CSV files.")

    for file_path in csv_files:
        filename = os.path.basename(file_path)
        
        if "FX Rate" in filename:
            process_fx_rate(file_path, engine)
        elif "PolicyRates" in filename:
            process_policy_rates(file_path, engine)
        elif "TGAP" in filename:
            process_tgap(file_path, engine)
        else:
            print(f"Skipping unrecognized file: {filename}")

if __name__ == "__main__":
    main()
