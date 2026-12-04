CREATE TABLE fraud.cards (
    card_id text PRIMARY KEY,
    customer_id text NOT NULL REFERENCES fraud.customers (customer_id),
    card_type text NOT NULL,
    card_network text NOT NULL,
    credit_limit numeric NOT NULL,
    card_status text NOT NULL,
    contactless text NOT NULL,
    card_mode text NOT NULL,
    issue_date date NOT NULL,
    expiry_date date NOT NULL,
    UNIQUE (card_id, customer_id)
);

\copy fraud.cards FROM 'data/raw/Cards_Data.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')
