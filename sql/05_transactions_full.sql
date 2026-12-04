CREATE TABLE fraud.transactions_full AS
SELECT
    tx.*,
    customer.customer_name,
    customer.gender,
    customer.age,
    customer.marital_status,
    customer.occupation,
    customer.annual_income,
    customer.customer_segment,
    customer.state AS customer_state_reference,
    customer.city AS customer_city_reference,
    customer.account_type,
    customer.customer_since,
    card.card_type,
    card.card_network,
    card.credit_limit,
    card.card_status,
    card.contactless,
    card.card_mode,
    card.issue_date,
    card.expiry_date,
    merchant.merchant_name,
    merchant.merchant_category AS merchant_category_reference,
    merchant.state AS merchant_state_reference,
    merchant.city AS merchant_city_reference,
    merchant.merchant_risk_level AS merchant_risk_level_reference,
    merchant.merchant_rating,
    merchant.merchant_status,
    merchant.merchant_since
FROM fraud.transactions AS tx
JOIN fraud.customers AS customer ON customer.customer_id = tx.customer_id
JOIN fraud.cards AS card ON card.card_id = tx.card_id AND card.customer_id = tx.customer_id
JOIN fraud.merchants AS merchant ON merchant.merchant_id = tx.merchant_id;

ALTER TABLE fraud.transactions_full ADD PRIMARY KEY (transaction_id);
