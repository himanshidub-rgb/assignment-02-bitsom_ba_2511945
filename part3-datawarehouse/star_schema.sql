-- Create Dimension Tables
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    quarter INT NOT NULL
);

CREATE TABLE dim_store (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255) NOT NULL,
    store_city VARCHAR(255) NOT NULL
);

CREATE TABLE dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL
);

-- Create Fact Table
CREATE TABLE fact_sales (
    transaction_id VARCHAR(50) PRIMARY KEY,
    date_id INT NOT NULL,
    store_id INT NOT NULL,
    product_id INT NOT NULL,
    customer_id VARCHAR(50) NOT NULL,
    units_sold INT NOT NULL,
    total_price DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    FOREIGN KEY (store_id) REFERENCES dim_store(store_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

-- Populate Dimension Tables
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230110, '2023-01-10', 10, 1, 2023, 1);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230205, '2023-02-05', 5, 2, 2023, 1);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230504, '2023-05-04', 4, 5, 2023, 2);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230608, '2023-06-08', 8, 6, 2023, 2);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230614, '2023-06-14', 14, 6, 2023, 2);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20230829, '2023-08-29', 29, 8, 2023, 3);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20231104, '2023-11-04', 4, 11, 2023, 4);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20231105, '2023-11-05', 5, 11, 2023, 4);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20231208, '2023-12-08', 8, 12, 2023, 4);
INSERT INTO dim_date (date_id, full_date, day, month, year, quarter) VALUES (20231212, '2023-12-12', 12, 12, 2023, 4);

INSERT INTO dim_store (store_id, store_name, store_city) VALUES (1, 'Chennai Anna', 'Chennai');

INSERT INTO dim_product (product_id, product_name, category, unit_price) VALUES (1, 'Speaker', 'electronics', 49262.78);
INSERT INTO dim_product (product_id, product_name, category, unit_price) VALUES (2, 'Tablet', 'electronics', 23226.12);
INSERT INTO dim_product (product_id, product_name, category, unit_price) VALUES (3, 'Phone', 'electronics', 48703.39);

-- Populate Fact Table (Sample Data)
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5000', 20230829, 1, 1, 'CUST045', 3, 147788.34);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5258', 20230504, 1, 1, 'CUST046', 10, 492627.8);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5001', 20231212, 1, 2, 'CUST021', 11, 255487.32);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5038', 20230614, 1, 2, 'CUST009', 3, 69678.36);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5065', 20230608, 1, 2, 'CUST022', 13, 301939.56);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5111', 20231105, 1, 2, 'CUST021', 14, 325165.68);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5123', 20231208, 1, 2, 'CUST036', 11, 255487.32);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5002', 20230205, 1, 3, 'CUST019', 20, 974067.8);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5046', 20231104, 1, 3, 'CUST037', 10, 487033.9);
INSERT INTO fact_sales (transaction_id, date_id, store_id, product_id, customer_id, units_sold, total_price) VALUES ('TXN5061', 20230110, 1, 3, 'CUST021', 14, 681847.46);