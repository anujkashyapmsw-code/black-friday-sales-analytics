
-- Step 3: Database & Table Schema (Black Friday Sales Analysis)

CREATE DATABASE IF NOT EXISTS black_friday_db;
USE black_friday_db;

DROP TABLE IF EXISTS black_friday_data;

CREATE TABLE black_friday_data (
    Transaction_ID INT AUTO_INCREMENT PRIMARY KEY,
    User_ID INT NOT NULL,
    Product_ID VARCHAR(20) NOT NULL,
    Gender CHAR(1) NOT NULL,
    Age VARCHAR(10) NOT NULL,
    Occupation INT NOT NULL,
    City_Category CHAR(1) NOT NULL,
    Stay_In_Current_City_Years VARCHAR(5) NOT NULL,
    Marital_Status TINYINT NOT NULL,
    Product_Category_1 INT NOT NULL,
    Product_Category_2 INT DEFAULT 0,
    Product_Category_3 INT DEFAULT 0,
    Purchase INT NOT NULL,
    CONSTRAINT chk_purchase_positive CHECK (Purchase > 0),
    CONSTRAINT chk_gender CHECK (Gender IN ('M', 'F')),
    CONSTRAINT chk_city CHECK (City_Category IN ('A', 'B', 'C'))
);

-- Indexes to speed up Step 5 analytical queries & Power BI
CREATE INDEX idx_user_id ON black_friday_data(User_ID);
CREATE INDEX idx_product_id ON black_friday_data(Product_ID);
CREATE INDEX idx_city_category ON black_friday_data(City_Category);


-- Optional Analytical Views (Recommended by Project Brief)

-- 1. Customer Demographics View
CREATE OR REPLACE VIEW customer_info AS
SELECT DISTINCT
    User_ID,
    Gender,
    Age,
    Occupation,
    City_Category,
    Stay_In_Current_City_Years,
    Marital_Status
FROM black_friday_data;

-- 2. Product Categories View
CREATE OR REPLACE VIEW product_info AS
SELECT DISTINCT
    Product_ID,
    Product_Category_1,
    Product_Category_2,
    Product_Category_3
FROM black_friday_data;

-- 3. Transactions View
CREATE OR REPLACE VIEW transaction_data AS
SELECT
    Transaction_ID,
    User_ID,
    Product_ID,
    Purchase
FROM black_friday_data;