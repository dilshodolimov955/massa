CREATE TABLE IF NOT EXISTS brand (
    id SMALLSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE IF NOT EXISTS model (
    id SMALLSERIAL PRIMARY KEY,
    brand_id SMALLINT NOT NULL REFERENCES brand(id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE IF NOT EXISTS phone (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    brand_id SMALLINT NOT NULL REFERENCES brand(id) ON DELETE CASCADE,
    model_id SMALLINT NOT NULL REFERENCES model(id) ON DELETE CASCADE,
    color VARCHAR(30) CHECK (color IN ('black','white','blue','red','silver','gold')),
    display DECIMAL(3,1) NOT NULL,
    ram VARCHAR(20) NOT NULL,
    memory VARCHAR(20) NOT NULL
);
CREATE TABLE IF NOT EXISTS customer (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20) UNIQUE NOT NULL
);
CREATE TABLE IF NOT EXISTS orders (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customer(id) ON DELETE CASCADE,
    total_price DECIMAL(12,2) NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    order_status VARCHAR(20) CHECK (order_status IN ('pending','shipped','completed','cancelled')) DEFAULT 'pending'
);
CREATE TABLE IF NOT EXISTS order_detail (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    phone_id BIGINT NOT NULL REFERENCES phone(id) ON DELETE CASCADE,
    quantity SMALLINT NOT NULL CHECK (quantity > 0)
);


