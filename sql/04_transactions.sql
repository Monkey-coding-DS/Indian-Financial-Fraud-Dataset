CREATE TABLE fraud.transactions (
    transaction_id text PRIMARY KEY,
    customer_id text NOT NULL,
    card_id text NOT NULL,
    merchant_id text NOT NULL REFERENCES fraud.merchants (merchant_id),
    transaction_date date NOT NULL,
    transaction_time time NOT NULL,
    transaction_amount numeric NOT NULL,
    payment_method text NOT NULL,
    transaction_channel text NOT NULL,
    device_type text NOT NULL,
    transaction_status text NOT NULL,
    is_international smallint NOT NULL CHECK (is_international IN (0, 1)),
    fraud_flag smallint NOT NULL CHECK (fraud_flag IN (0, 1)),
    fraud_reason text NOT NULL,
    merchant_risk_level text NOT NULL,
    merchant_category text NOT NULL,
    customer_state text NOT NULL,
    customer_city text NOT NULL,
    merchant_state text NOT NULL,
    merchant_city text NOT NULL,
    FOREIGN KEY (card_id, customer_id) REFERENCES fraud.cards (card_id, customer_id)
);

\copy fraud.transactions FROM 'data/raw/Transaction_Data_250k.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
