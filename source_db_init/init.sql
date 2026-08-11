CREATE TABLE merchants(
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ 
);

INSERT INTO merchants(first_name, last_name, email, country, city, created_at, updated_at) VALUES
('John', 'Doe', 'john@mail.com', 'GH', 'Accra', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Sarah', 'Peters', 'sarah.p@gmail.com', 'NG', 'Lagos', '2026-04-29T00:00:00.000000Z', '2026-04-29T00:00:00.000000Z'),
('Henry', 'Smith', 'henry.s@mail.com', 'GH', 'Takoradi', '2025-12-11T00:00:00.000000Z', '2025-12-11T00:00:00.000000Z'),
('Kwame', 'Zanutey', 'kwame.z@outlook.com', 'GH', 'Takoradi', '2025-11-29T00:00:00.000000Z', '2025-11-29T00:00:00.000000Z'),
('Samuel', 'Fiatse', 'samuel.f@gmail.com', 'GH', 'Kumasi', '2025-03-13T00:00:00.000000Z', '2025-03-13T00:00:00.000000Z'),
('Nancy', 'Danhoui', 'nancy.d@proton.me', 'GH', 'Accra', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Mark', 'Odo', 'mark.a@mail.com', 'NG', 'Lagos', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Victoria', 'Kwofie', 'victoria.k@gmail.com', 'GH', 'Takoradi', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Set', 'Essimah', 'set.e@gmail.com', 'GH', 'Central', '2026-04-29T00:00:00.000000Z', '2026-04-29T00:00:00.000000Z'),
('Destiny', 'Krah', 'destiny.k@outlook.com', 'GH', 'Accra', '2025-01-12T00:00:00.000000Z', '2025-01-12T00:00:00.000000Z');

CREATE TABLE customers(
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ 
);

INSERT INTO customers(first_name, last_name, email, country, city, created_at, updated_at) VALUES
('Jeff', 'Deal', 'jeff.d@mail.com', 'GH', 'Accra', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Ange', 'Money', 'ange.m@gmail.com', 'NG', 'Lagos', '2026-04-29T00:00:00.000000Z', '2026-04-29T00:00:00.000000Z'),
('Beauty', 'Addo', 'beauty.a@mail.com', 'GH', 'Takoradi', '2025-12-11T00:00:00.000000Z', '2025-12-11T00:00:00.000000Z'),
('Rebecca', 'Adjei', 'rebecca.a@outlook.com', 'GH', 'Takoradi', '2025-11-29T00:00:00.000000Z', '2025-11-29T00:00:00.000000Z'),
('Lovelace', 'White', 'lovelace.w@gmail.com', 'GH', 'Kumasi', '2025-03-13T00:00:00.000000Z', '2025-03-13T00:00:00.000000Z'),
('John', 'Friendly', 'john.f@proton.me', 'GH', 'Accra', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Racheal', 'Tai', 'racheal.t@mail.com', 'NG', 'Lagos', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Happy', 'Doo', 'happy.doo@gmail.com', 'GH', 'Takoradi', '2026-07-29T00:00:00.000000Z', '2026-07-29T00:00:00.000000Z'),
('Kesse', 'Cool', 'kesse.c@gmail.com', 'GH', 'Central', '2026-04-29T00:00:00.000000Z', '2026-04-29T00:00:00.000000Z'),
('Daniel', 'Addo', 'daniel.a@outlook.com', 'GH', 'Accra', '2025-01-12T00:00:00.000000Z', '2025-01-12T00:00:00.000000Z');

CREATE TABLE merchant_balance_history(
    id SERIAL PRIMARY KEY,
    merchant_id INTEGER REFERENCES merchants(id) NOT NULL,
    balance_before DECIMAL(5,2) NOT NULL,
    balance_after DECIMAL(5,2) NOT NULL,
    note VARCHAR(150) NOT NULL,
    created_at TIMESTAMPTZ
);

INSERT INTO merchant_balance_history(merchant_id, balance_before, balance_after, note, created_at) VALUES
(1, 0, 100, 'customer payment', '2026-07-30T11:05:20.123456Z'),
(1, 100, 200, 'customer payment', '2026-07-30T11:15:20.123456Z'),
(2, 0, 50, 'customer payment', '2026-07-30T11:16:20.123456Z'),
(2, 50, 100, 'customer payment', '2026-07-29T11:17:20.123456Z'),
(2, 100, 180, 'customer payment', '2026-07-30T11:17:30.123456Z'),
(3, 0, 150, 'customer payment', '2026-07-29T11:18:20.123456Z'),
(4, 0, 100, 'customer payment', '2026-07-30T11:19:20.123456Z'),
(5, 0, 20, 'customer payment', '2026-07-30T11:20:20.123456Z'),
(6, 0, 15, 'customer payment', '2026-07-30T11:21:20.123456Z'),
(7, 0, 400, 'customer payment', '2026-07-30T12:05:20.123456Z');

CREATE TABLE merchant_transactions(
    id SERIAL PRIMARY KEY,
    merchant_id INTEGER REFERENCES merchants(id) NOT NULL,
    customer_id INTEGER REFERENCES customers(id) NOT NULL,
    amount_received DECIMAL(5,2) NOT NULL,
    payment_method VARCHAR(20) NOT NULL,
    transaction_status VARCHAR(30) NOT NULL,
    created_at TIMESTAMPTZ,
    updated_at TIMESTAMPTZ 
);

INSERT INTO merchant_transactions(merchant_id, customer_id, amount_received, payment_method, transaction_status, created_at, updated_at) VALUES
(1, 1, 100, 'MOMO', 'SUCCESSFUL', '2026-07-30T11:04:20.123456Z', '2026-07-30T11:05:10.123456Z'),
(1, 2, 100, 'CARD', 'SUCCESSFUL', '2026-07-30T11:14:20.123456Z', '2026-07-30T11:15:10.123456Z'),
(2, 3, 50, 'MOMO', 'SUCCESSFUL', '2026-07-30T11:15:20.123456Z', '2026-07-30T11:15:00.123456Z'),
(2, 1, 100, 'MOMO', 'SUCCESSFUL', '2026-07-29T11:16:20.123456Z', '2026-07-29T11:16:00.123456Z'),
(2, 1, 100, 'MOMO', 'SUCCESSFUL', '2026-07-30T11:17:10.123456Z', '2026-07-30T11:17:20.123456Z'),
(3, 4, 150, 'CARD', 'SUCCESSFUL', '2026-07-29T11:17:45.123456Z', '2026-07-29T11:18:00.123456Z'),
(3, 4, 100, 'CARD', 'FAILED', '2026-07-30T11:17:55.123456Z', '2026-07-30T11:18:20.123456Z'),
(4, 5, 100, 'MOMO', 'SUCCESSFUL', '2026-07-30T11:19:00.123456Z', '2026-07-30T11:19:20.123456Z'),
(5, 1, 20, 'MOMO', 'SUCCESSFUL', '2026-07-29T11:04:20.123456Z', '2026-07-29T11:15:20.123456Z'),
(6, 1, 15, 'MOMO', 'SUCCESSFUL', '2026-07-29T11:20:20.123456Z', '2026-07-29T11:20:55.123456Z'),
(7, 1, 400, 'MOMO', 'SUCCESSFUL', '2026-07-29T12:04:20.123456Z', '2026-07-29T12:05:10.123456Z');







