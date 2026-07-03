CREATE DATABASE IF NOT EXISTS amazon_sales;
USE amazon_sales;

-- Main cleaned table
CREATE TABLE IF NOT EXISTS cleaned_amazon (
    OrderID VARCHAR(50),
    OrderDate DATE,
    CustomerID VARCHAR(50),
    ProductName VARCHAR(255),
    Category VARCHAR(100),
    Country VARCHAR(100),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalAmount DECIMAL(10,2)
);