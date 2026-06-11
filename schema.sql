CREATE TABLE dim_fund (
    amfi_code INTEGER PRIMARY KEY,
    fund_house TEXT,
    scheme_name TEXT,
    category TEXT
);

CREATE TABLE fact_nav (
    amfi_code INTEGER,
    date TEXT,
    nav REAL
);

CREATE TABLE fact_transactions (
    investor_id TEXT,
    date TEXT,
    amfi_code INTEGER,
    transaction_type TEXT,
    amount REAL,
    state TEXT
);

CREATE TABLE fact_performance (
    amfi_code INTEGER,
    return_1yr REAL,
    return_3yr REAL,
    expense_ratio REAL
);