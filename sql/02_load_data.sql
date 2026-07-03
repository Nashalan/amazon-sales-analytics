LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/amazon.csv'
INTO TABLE cleaned_amazon
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(OrderID, OrderDate, CustomerID, ProductName, Category, Country, Quantity, UnitPrice, TotalAmount);