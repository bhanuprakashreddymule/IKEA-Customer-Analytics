-- Validate combined data
SELECT COUNT(*) AS Combined_Rows
FROM dbo.RetailCombined;

-- Validate cleaned data
SELECT COUNT(*) AS Cleaned_Rows
FROM dbo.RetailCleaned;

-- Verify rows removed
SELECT
    (SELECT COUNT(*) FROM dbo.RetailCombined) -
    (SELECT COUNT(*) FROM dbo.RetailCleaned)
    AS Rows_Removed;

-- Validate missing values
SELECT
    COUNT(*) - COUNT(Customer_ID) AS Missing_Customers,
    COUNT(*) - COUNT(Description) AS Missing_Descriptions,
    COUNT(*) - COUNT(InvoiceDate) AS Missing_Dates,
    COUNT(*) - COUNT(Price) AS Missing_Prices
FROM dbo.RetailCleaned;