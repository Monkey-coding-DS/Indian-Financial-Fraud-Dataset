-- Run from the project root using psql, connecting initially to postgres.
\set ON_ERROR_STOP on

SELECT 'CREATE DATABASE indian_financial_fraud'
WHERE NOT EXISTS (
    SELECT 1 FROM pg_database WHERE datname = 'indian_financial_fraud'
)
\gexec

\connect -reuse-previous=on indian_financial_fraud

BEGIN;
SET LOCAL DateStyle TO 'ISO, YMD';
CREATE SCHEMA fraud;

\ir 01_customers.sql
\ir 02_cards.sql
\ir 03_merchants.sql
\ir 04_transactions.sql
\ir 05_transactions_full.sql

DO $$
DECLARE
    mismatches text;
BEGIN
    SELECT string_agg(format('%s: expected %s, got %s', table_name, expected, actual), '; ')
    INTO mismatches
    FROM (VALUES
        ('customers', 25000, (SELECT count(*) FROM fraud.customers)),
        ('cards', 32457, (SELECT count(*) FROM fraud.cards)),
        ('merchants', 500, (SELECT count(*) FROM fraud.merchants)),
        ('transactions', 250000, (SELECT count(*) FROM fraud.transactions)),
        ('transactions_full', 250000, (SELECT count(*) FROM fraud.transactions_full))
    ) AS counts(table_name, expected, actual)
    WHERE actual <> expected;

    IF mismatches IS NOT NULL THEN
        RAISE EXCEPTION 'Unexpected row counts: %', mismatches;
    END IF;
END;
$$;

COMMIT;

SELECT current_database() AS database_name,
       inet_server_port() AS server_port,
       (SELECT count(*) FROM fraud.customers) AS customers,
       (SELECT count(*) FROM fraud.cards) AS cards,
       (SELECT count(*) FROM fraud.merchants) AS merchants,
       (SELECT count(*) FROM fraud.transactions) AS transactions,
       count(*) AS combined_rows,
       count(DISTINCT transaction_id) AS unique_transactions
FROM fraud.transactions_full;
