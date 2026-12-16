-- 1. Create database — already executed; do not run again
CREATE DATABASE rpa_sales_entry;

-- 2. Create schema — run in rpa_sales_entry
CREATE SCHEMA IF NOT EXISTS production;

-- 3. Job owners
CREATE TABLE IF NOT EXISTS production.job_owners (
    job_owner_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    owner_name VARCHAR(100) NOT NULL
);

-- 4. Customers
CREATE TABLE IF NOT EXISTS production.customers (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL
);

-- 5. Processes
CREATE TABLE IF NOT EXISTS production.processes (
    process_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    process_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(200) NOT NULL
);

-- 6. Jobs
CREATE TABLE IF NOT EXISTS production.jobs (
    job_number VARCHAR(4) PRIMARY KEY,
    job_owner_id INTEGER NOT NULL
        REFERENCES production.job_owners (job_owner_id),
    customer_id INTEGER NOT NULL
        REFERENCES production.customers (customer_id),
    delivery_date DATE NOT NULL,
    CHECK (job_number ~ '^[0-9]{4}$')
);

-- 7. Job items
CREATE TABLE IF NOT EXISTS production.job_items (
    job_number VARCHAR(4) NOT NULL
        REFERENCES production.jobs (job_number),
    item_code VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    PRIMARY KEY (job_number, item_code)
);

-- 8. Item processes
CREATE TABLE IF NOT EXISTS production.job_item_processes (
    job_number VARCHAR(4) NOT NULL,
    item_code VARCHAR(50) NOT NULL,
    process_id INTEGER NOT NULL
        REFERENCES production.processes (process_id),
    PRIMARY KEY (job_number, item_code, process_id),
    FOREIGN KEY (job_number, item_code)
        REFERENCES production.job_items (job_number, item_code)
);
