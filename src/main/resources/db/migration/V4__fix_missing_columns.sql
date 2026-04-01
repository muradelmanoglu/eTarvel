
ALTER TABLE business ADD COLUMN IF NOT EXISTS price_per_day DOUBLE PRECISION;
ALTER TABLE business ADD COLUMN IF NOT EXISTS description TEXT;

ALTER TABLE bookings ADD COLUMN IF NOT EXISTS notes TEXT;

ALTER TABLE bookings ALTER COLUMN establishment_id DROP NOT NULL;

ALTER TABLE bookings ADD COLUMN IF NOT EXISTS tour_package_id BIGINT;

INSERT INTO cities (country_id, name, description)
SELECT 1, 'Sumqayıt', 'Azərbaycanın sənaye şəhəri, Xəzər sahilindədir.'
    WHERE NOT EXISTS (SELECT 1 FROM cities WHERE name = 'Sumqayıt');