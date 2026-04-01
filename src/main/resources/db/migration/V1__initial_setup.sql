
CREATE TABLE users (
                       id BIGSERIAL PRIMARY KEY,
                       first_name VARCHAR(50) NOT NULL,
                       last_name VARCHAR(50) NOT NULL,
                       email VARCHAR(100) NOT NULL UNIQUE,
                       password VARCHAR(255) NOT NULL,
                       role VARCHAR(20) NOT NULL
);

CREATE TABLE countries (
                           id BIGSERIAL PRIMARY KEY,
                           name VARCHAR(100) NOT NULL,
                           description TEXT,
                           dominant_languages VARCHAR(255)
);

CREATE TABLE cities (
                        id BIGSERIAL PRIMARY KEY,
                        country_id BIGINT REFERENCES countries(id),
                        name VARCHAR(100) NOT NULL,
                        description TEXT
);

CREATE TABLE places (
                        id BIGSERIAL PRIMARY KEY,
                        city_id BIGINT REFERENCES cities(id),
                        name VARCHAR(255) NOT NULL,
                        category VARCHAR(50),
                        description TEXT
);

CREATE TABLE business (
                          id BIGSERIAL PRIMARY KEY,
                          city_id BIGINT REFERENCES cities(id),
                          name VARCHAR(255) NOT NULL,
                          type VARCHAR(50),
                          commission_rate DECIMAL(5,2) DEFAULT 5.00,
                          contact_info TEXT,
                          is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE tour_offers (
                             id BIGSERIAL PRIMARY KEY,
                             title VARCHAR(255) NOT NULL,
                             price DECIMAL(10,2),
                             start_date DATE,
                             end_date DATE,
                             description TEXT,
                             city_id BIGINT REFERENCES cities(id)
);

CREATE TABLE bookings (
                          id BIGSERIAL PRIMARY KEY,
                          user_id BIGINT NOT NULL REFERENCES users(id),
                          establishment_id BIGINT NOT NULL REFERENCES business(id),
                          check_in_date DATE NOT NULL,
                          check_out_date DATE NOT NULL,
                          guest_count INT NOT NULL,
                          total_price DECIMAL(10,2),
                          status VARCHAR(20) NOT NULL
);