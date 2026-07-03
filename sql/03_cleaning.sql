SELECT * FROM cleaned_amazon
WHERE OrderID IS NULL
   OR ProductName IS NULL
   OR TotalAmount IS NULL;

-- Remove duplicate records
DELETE FROM cleaned_amazon
WHERE OrderID IN (
    SELECT OrderID FROM (
        SELECT OrderID
        FROM cleaned_amazon
        GROUP BY OrderID
        HAVING COUNT(*) > 1
    ) AS temp
);

-- Ensure correct data types (if needed)
-- Example: fix negative values
DELETE FROM cleaned_amazon
WHERE TotalAmount < 0;

-- Check dataset size
SELECT COUNT(*) AS total_rows FROM cleaned_amazon;