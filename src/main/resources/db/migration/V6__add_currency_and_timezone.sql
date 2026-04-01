ALTER TABLE countries ADD COLUMN IF NOT EXISTS currency_code VARCHAR(10);
ALTER TABLE countries ADD COLUMN IF NOT EXISTS iso_code VARCHAR(5);

UPDATE countries SET currency_code = 'AZN' WHERE name = 'Azərbaycan';
UPDATE countries SET currency_code = 'TRY' WHERE name = 'Türkiyə';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'İtaliya';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'Fransa';
UPDATE countries SET currency_code = 'EUR' WHERE name = 'İspaniya';

ALTER TABLE bookings ADD COLUMN IF NOT EXISTS paid_amount DOUBLE PRECISION DEFAULT 0.0;


UPDATE bookings SET status = 'AWAITING_CONFIRMATION' WHERE status = 'AWAITING_PAYMENT';