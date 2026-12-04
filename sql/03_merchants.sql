CREATE TABLE fraud.merchants (
    merchant_id text PRIMARY KEY,
    merchant_name text NOT NULL,
    merchant_category text NOT NULL,
    state text NOT NULL,
    city text NOT NULL,
    merchant_risk_level text NOT NULL,
    merchant_rating numeric NOT NULL,
    merchant_status text NOT NULL,
    merchant_since date NOT NULL
);

\copy fraud.merchants FROM 'data/raw/merchant_table.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
