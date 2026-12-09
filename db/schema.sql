-- Standalone PostgreSQL invoice data model reference. Not a GST-compliant production schema.
BEGIN;
CREATE TABLE IF NOT EXISTS demo_invoice (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_number text NOT NULL UNIQUE CHECK (length(trim(invoice_number)) BETWEEN 1 AND 50),
    currency char(3) NOT NULL DEFAULT 'INR' CHECK (currency = 'INR'),
    created_at timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE IF NOT EXISTS demo_invoice_line (
    id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES demo_invoice(id) ON DELETE RESTRICT,
    description text NOT NULL CHECK (length(trim(description)) BETWEEN 1 AND 500),
    quantity integer NOT NULL CHECK (quantity > 0),
    unit_price numeric(12,2) NOT NULL CHECK (unit_price >= 0 AND unit_price <> 'NaN'::numeric),
    tax_percent numeric(5,2) NOT NULL CHECK (tax_percent BETWEEN 0 AND 100),
    net_amount numeric GENERATED ALWAYS AS (round(unit_price * quantity, 2)) STORED,
    tax_amount numeric GENERATED ALWAYS AS (round(round(unit_price * quantity, 2) * tax_percent / 100, 2)) STORED
);
CREATE OR REPLACE VIEW demo_invoice_totals AS
SELECT i.id, i.invoice_number, i.currency,
       coalesce(sum(l.net_amount), 0) AS net,
       coalesce(sum(l.tax_amount), 0) AS tax,
       coalesce(sum(l.net_amount + l.tax_amount), 0) AS total
FROM demo_invoice i LEFT JOIN demo_invoice_line l ON i.id = l.invoice_id
GROUP BY i.id, i.invoice_number, i.currency;
COMMIT;
