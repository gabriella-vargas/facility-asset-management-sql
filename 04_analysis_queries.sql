-- Original assignment query
SELECT
    Asset.AssetID,
    Asset.Name AS AssetName,
    Product.Name AS ProductName,
    Asset.SerialNumber
FROM Asset
JOIN Product
    ON Asset.ProductID = Product.ProductID
ORDER BY Asset.AssetID;

-- Portfolio extension: equipment inventory by category
SELECT c.Name AS Category, COUNT(a.AssetID) AS asset_count
FROM Category c LEFT JOIN Product p ON c.CategoryID = p.CategoryID
LEFT JOIN Asset a ON p.ProductID = a.ProductID
GROUP BY c.CategoryID, c.Name ORDER BY asset_count DESC;

-- Inventory by manufacturer (case variants grouped for reporting only)
SELECT COALESCE(LOWER(TRIM(m.Name)), 'unknown') AS manufacturer,
       COUNT(a.AssetID) AS asset_count
FROM Asset a LEFT JOIN Product p ON a.ProductID = p.ProductID
LEFT JOIN Manufacturer m ON p.ManufacturerID = m.ManufacturerID
GROUP BY COALESCE(LOWER(TRIM(m.Name)), 'unknown') ORDER BY asset_count DESC;

-- Serial number completeness
SELECT COUNT(*) AS total_assets,
       SUM(CASE WHEN SerialNumber IS NULL OR TRIM(SerialNumber) = '' THEN 1 ELSE 0 END) AS missing_serials,
       ROUND(100.0 * SUM(CASE WHEN SerialNumber IS NULL OR TRIM(SerialNumber) = '' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS missing_percent
FROM Asset;

-- Products associated with multiple assets
SELECT p.ProductID, p.Name, COUNT(a.AssetID) AS asset_count
FROM Product p JOIN Asset a ON p.ProductID = a.ProductID
GROUP BY p.ProductID, p.Name HAVING COUNT(a.AssetID) > 1
ORDER BY asset_count DESC;

-- Inventory by building system (uses the original three-level hierarchy)
SELECT COALESCE(parent.Name, 'Unclassified') AS building_system,
       COUNT(a.AssetID) AS asset_count
FROM Asset a LEFT JOIN Product p ON a.ProductID = p.ProductID
LEFT JOIN Category c ON p.CategoryID = c.CategoryID
LEFT JOIN Category parent ON c.ParentID = parent.CategoryID
GROUP BY COALESCE(parent.Name, 'Unclassified') ORDER BY asset_count DESC;
