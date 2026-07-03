-- 1. Total Revenue
SELECT SUM(TotalAmount) AS total_revenue
FROM cleaned_amazon;

-- 2. Average Order Value
SELECT AVG(TotalAmount) AS avg_order_value
FROM cleaned_amazon;

-- 3. Total Orders
SELECT COUNT(*) AS total_orders
FROM cleaned_amazon;

-- 4. Top 5 Products by Revenue
SELECT ProductName, SUM(TotalAmount) AS revenue
FROM cleaned_amazon
GROUP BY ProductName
ORDER BY revenue DESC
LIMIT 5;

-- 5. Sales by Category
SELECT Category, SUM(TotalAmount) AS revenue
FROM cleaned_amazon
GROUP BY Category
ORDER BY revenue DESC;

-- 6. Orders by Country
SELECT Country, COUNT(*) AS total_orders
FROM cleaned_amazon
GROUP BY Country
ORDER BY total_orders DESC;

-- 7. Top Customers
SELECT CustomerID, SUM(TotalAmount) AS total_spent
FROM cleaned_amazon
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 5;

-- 8. Monthly Sales Trend
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m') AS month,
    SUM(TotalAmount) AS revenue
FROM cleaned_amazon
GROUP BY month
ORDER BY month;