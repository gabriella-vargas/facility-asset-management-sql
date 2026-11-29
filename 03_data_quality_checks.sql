-- Portfolio extension: read-only checks; no records are merged or deleted.
-- Case-insensitive manufacturer duplicates
SELECT LOWER(TRIM(Name)) AS normalized_name, COUNT(*) AS record_count
FROM Manufacturer GROUP BY LOWER(TRIM(Name)) HAVING COUNT(*) > 1;

-- Potential duplicate products, including manufacturer spelling variants
SELECT p.CategoryID, LOWER(TRIM(m.Name)) AS manufacturer, p.ModelNum,
       COUNT(*) AS record_count
FROM Product p LEFT JOIN Manufacturer m ON p.ManufacturerID = m.ManufacturerID
GROUP BY p.CategoryID, LOWER(TRIM(m.Name)), p.ModelNum
HAVING COUNT(*) > 1;

-- Repeated asset names (not necessarily duplicates)
SELECT Name, COUNT(*) AS record_count
FROM Asset GROUP BY Name HAVING COUNT(*) > 1;

-- Repeated nonblank serial numbers (require verification)
SELECT SerialNumber, COUNT(*) AS record_count
FROM Asset WHERE SerialNumber IS NOT NULL AND TRIM(SerialNumber) <> ''
GROUP BY SerialNumber HAVING COUNT(*) > 1;

-- Missing asset identifiers
SELECT AssetID, Name, ProductID FROM Asset
WHERE SerialNumber IS NULL OR TRIM(SerialNumber) = '';
