-- DDL to create tables if they don't exist

-- Table for TGAP Deals
CREATE TABLE IF NOT EXISTS tgap_ledger (
    id SERIAL PRIMARY KEY,
    currency VARCHAR(10),
    rate DECIMAL,
    amount DECIMAL,
    deal_type VARCHAR(50),  -- e.g., 'Loan', 'Deposit'
    instrument VARCHAR(50),
    category VARCHAR(50),
    trade_date DATE,
    value_date DATE,
    maturity_date DATE,
    report_date DATE
);

-- Table for FX Rates
CREATE TABLE IF NOT EXISTS fx_rates_new (
    id SERIAL PRIMARY KEY,
    currency VARCHAR(10),
    rate DECIMAL
);

-- Table for Policy Rates
CREATE TABLE IF NOT EXISTS policy_rates (
    id SERIAL PRIMARY KEY,
    date DATE,
    currency VARCHAR(10),
    policy_rate DECIMAL
);
