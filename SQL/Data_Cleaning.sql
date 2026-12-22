/*
IKEA Customer Analytics | Data cleaning and validation (SQL Server)

Reconstructed from the project documentation and the actual SSMS schema.
This script previews the cleaning workflow in temporary tables; it never
overwrites the existing dbo.RetailCombined or dbo.RetailCleaned tables.

Dataset: Chen, D. (2012). Online Retail II, UCI Machine Learning Repository.
https://doi.org/10.24432/C5CG6D | CC BY 4.0
Methodology adapted from the educational reference noted in the project README.

Select the EcommercecustomerAnalytics database in SSMS. The two imported
tables must have matching transaction fields. The first table's schema was
confirmed in SSMS; confirm the second table uses the same field names.
*/

SET NOCOUNT ON;

-- 1. Check the row counts of the two imported transaction sheets.
SELECT '2009-2010' AS SourceSheet, COUNT_BIG(*) AS RawRows
FROM dbo.[Year 2009 - 2010]
UNION ALL
SELECT '2010-2011', COUNT_BIG(*)
FROM dbo.[Year 2010 - 2011];

-- 2. Standardise dates and prices, then combine the two sheets.
-- Clear only the temporary preview tables, never the existing project tables.
DROP TABLE IF EXISTS #IKEA_Combined;
DROP TABLE IF EXISTS #IKEA_Cleaned;

SELECT Invoice, StockCode, Description, Quantity,
       COALESCE(
           TRY_CONVERT(datetime2, NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), InvoiceDate, 120))), ''), 120),
           TRY_CONVERT(datetime2, NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), InvoiceDate, 120))), ''), 105)
       ) AS InvoiceDate,
       TRY_CONVERT(decimal(10,2), NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), Price))), '')) AS Price,
       Customer_ID, Country, '2009-2010' AS SourceSheet
INTO #IKEA_Combined
FROM dbo.[Year 2009 - 2010]
UNION ALL
SELECT Invoice, StockCode, Description, Quantity,
       COALESCE(
           TRY_CONVERT(datetime2, NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), InvoiceDate, 120))), ''), 120),
           TRY_CONVERT(datetime2, NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), InvoiceDate, 120))), ''), 105)
       ),
       TRY_CONVERT(decimal(10,2), NULLIF(LTRIM(RTRIM(CONVERT(nvarchar(50), Price))), '')),
       Customer_ID, Country, '2010-2011'
FROM dbo.[Year 2010 - 2011];

-- 3. Data quality checks. Leave non-positive quantities and missing IDs
-- available for the downstream Python notebook to filter as appropriate.
SELECT COUNT_BIG(*) AS CombinedRows,
       COUNT_BIG(CASE WHEN InvoiceDate IS NULL THEN 1 END) AS MissingOrInvalidDates,
       COUNT_BIG(CASE WHEN Price IS NULL THEN 1 END) AS MissingOrInvalidPrices,
       COUNT_BIG(CASE WHEN Quantity IS NULL THEN 1 END) AS MissingQuantity,
       COUNT_BIG(CASE WHEN Customer_ID IS NULL THEN 1 END) AS MissingCustomerIDs,
       COUNT_BIG(CASE WHEN Description IS NULL THEN 1 END) AS MissingDescriptions,
       COUNT_BIG(CASE WHEN Quantity <= 0 THEN 1 END) AS NonPositiveQuantity,
       COUNT_BIG(CASE WHEN Price <= 0 THEN 1 END) AS NonPositivePrice
FROM #IKEA_Combined;

-- Stop if essential fields could not be converted.
IF EXISTS (
    SELECT 1 FROM #IKEA_Combined
    WHERE InvoiceDate IS NULL OR Price IS NULL OR Quantity IS NULL
)
BEGIN
    THROW 50001, 'Review missing or invalid dates, prices or quantities before deduplication.', 1;
END;

-- 4. Detect duplicate transaction groups after standardising types.
-- Reconstructed match rule: compare the eight business columns.
-- SourceSheet is excluded from the match and retained for provenance.
;WITH DuplicateGroups AS (
    SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price,
           Customer_ID, Country, COUNT_BIG(*) AS GroupSize
    FROM #IKEA_Combined
    GROUP BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price,
             Customer_ID, Country
    HAVING COUNT_BIG(*) > 1
)
SELECT COUNT_BIG(*) AS DuplicateGroups,
       COALESCE(SUM(GroupSize - 1), 0) AS ExtraRows
FROM DuplicateGroups;

-- 5. Deduplicate into a temporary table using a window function.
;WITH RankedTransactions AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY Invoice, StockCode, Description, Quantity,
                            InvoiceDate, Price, Customer_ID, Country
               ORDER BY SourceSheet
           ) AS DuplicateRank
    FROM #IKEA_Combined
)
SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price,
       Customer_ID, Country, SourceSheet
INTO #IKEA_Cleaned
FROM RankedTransactions
WHERE DuplicateRank = 1;

-- 6. Reconcile the reconstructed output against existing project results.
-- Existing counts were verified in SSMS: combined 1,067,371;
-- cleaned 1,033,036; net row count difference 34,335.
-- A matching row count alone is not proof of identical data.
SELECT (SELECT COUNT_BIG(*) FROM #IKEA_Combined) AS PreviewCombinedRows,
       (SELECT COUNT_BIG(*) FROM #IKEA_Cleaned) AS PreviewCleanedRows,
       (SELECT COUNT_BIG(*) FROM #IKEA_Combined)
       - (SELECT COUNT_BIG(*) FROM #IKEA_Cleaned) AS PreviewRowsRemoved;

IF OBJECT_ID(N'dbo.RetailCombined', N'U') IS NOT NULL
BEGIN
    SELECT COUNT_BIG(*) AS ExistingCombinedRows FROM dbo.RetailCombined;
END;

IF OBJECT_ID(N'dbo.RetailCleaned', N'U') IS NOT NULL
BEGIN
    SELECT COUNT_BIG(*) AS ExistingCleanedRows FROM dbo.RetailCleaned;
END;

-- 7. Inspect the reconstructed output.
SELECT TOP (100) Invoice, StockCode, Description, Quantity,
       InvoiceDate, Price, Customer_ID, Country, SourceSheet
FROM #IKEA_Cleaned
ORDER BY InvoiceDate, Invoice, StockCode;

-- Optional: in a NEW database where RetailCleaned does not already exist,
-- after validating the preview, uncomment this query to persist the result.
-- SELECT Invoice, StockCode, Description, Quantity, InvoiceDate, Price,
--        Customer_ID, Country, SourceSheet
-- INTO dbo.RetailCleaned
-- FROM #IKEA_Cleaned;
--
-- Export the nine columns in this order to RetailCleaned.csv.
-- The original notebook used header=None; either omit CSV headers or
-- modify the notebook's read_csv call accordingly.
