CREATE TABLE fraud.customers (
    customer_id text PRIMARY KEY,
    customer_name text NOT NULL,
    gender text NOT NULL,
    age smallint NOT NULL,
    marital_status text NOT NULL,
    occupation text NOT NULL,
    annual_income numeric NOT NULL,
    customer_segment text NOT NULL,
    state text NOT NULL,
    city text NOT NULL,
    account_type text NOT NULL,
    customer_since date NOT NULL
);

\copy fraud.customers FROM 'data/raw/Cusmtomer_data.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
