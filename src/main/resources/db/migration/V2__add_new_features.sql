ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);

ALTER TABLE business ADD COLUMN IF NOT EXISTS image_url TEXT;
ALTER TABLE business ADD COLUMN IF NOT EXISTS latitude DOUBLE PRECISION;
ALTER TABLE business ADD COLUMN IF NOT EXISTS longitude DOUBLE PRECISION;
ALTER TABLE tour_offers ADD COLUMN IF NOT EXISTS image_url TEXT;
ALTER TABLE tour_offers ADD COLUMN IF NOT EXISTS manager_id BIGINT;
ALTER TABLE tour_offers ADD CONSTRAINT IF NOT EXISTS fk_tour_manager FOREIGN KEY (manager_id) REFERENCES users(id);

CREATE TABLE IF NOT EXISTS monument (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    history TEXT,
    type VARCHAR(50),
    city_id BIGINT REFERENCES cities(id),
    image_url TEXT,
    latitude DOUBLE PRECISION,
    longitude DOUBLE PRECISION
    );

CREATE TABLE IF NOT EXISTS business_owners (
    id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    tax_number VARCHAR(100),
    contact_phone VARCHAR(50),
    user_id BIGINT REFERENCES users(id)
    );