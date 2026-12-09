-- Run only in a disposable test database after schema.sql.
BEGIN;
INSERT INTO demo_invoice(invoice_number) VALUES ('DEMO-TEST-001');
INSERT INTO demo_invoice_line(invoice_id, description, quantity, unit_price, tax_percent)
SELECT id, 'Synthetic line item', 2, 100.00, 18.00
FROM demo_invoice WHERE invoice_number = 'DEMO-TEST-001';
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM demo_invoice_totals
        WHERE invoice_number = 'DEMO-TEST-001' AND net = 200 AND tax = 36 AND total = 236
    ) THEN
        RAISE EXCEPTION 'Invoice totals mismatch';
    END IF;
    BEGIN
        INSERT INTO demo_invoice_line(invoice_id, description, quantity, unit_price, tax_percent)
        SELECT id, 'Invalid quantity', 0, 10, 0 FROM demo_invoice WHERE invoice_number = 'DEMO-TEST-001';
        RAISE EXCEPTION 'Expected quantity check to reject insert';
    EXCEPTION WHEN check_violation THEN
        NULL;
    END;
END $$;
ROLLBACK;
