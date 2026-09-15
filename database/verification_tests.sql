
-- SYSTEM VERIFICATION & TEST SUITE


-- TEST 1: Dynamic Low-Stock Alert Calculation (FR-108)
-- Reorder Condition: Current Stock <= Safety Stock + (Avg Daily Usage * Lead Time)
SELECT 
    w.WarehouseName,
    p.ProductName,
    p.SKU,
    sl.Quantity AS CurrentStock,
    p.SafetyStock,
    (p.SafetyStock + (p.AvgDailyUsage * p.LeadTimeDays)) AS ReorderThreshold,
    CASE 
        WHEN sl.Quantity <= (p.SafetyStock + (p.AvgDailyUsage * p.LeadTimeDays)) THEN 'ALERT: REORDER NEEDED'
        ELSE 'Stock Level Safe'
    END AS ReorderStatus
FROM Stock_Levels sl
JOIN Products p ON sl.ProductID = p.ProductID
JOIN Warehouses w ON sl.WarehouseID = w.WarehouseID;

-- TEST 2: Global Stock Summary across All Warehouses (Logistics Manager View - FR-102)
SELECT 
    p.SKU,
    p.ProductName,
    SUM(sl.Quantity) AS TotalGlobalStock
FROM Products p
JOIN Stock_Levels sl ON p.ProductID = sl.ProductID
GROUP BY p.SKU, p.ProductName;

-- TEST 3: Verify ACID Transaction Constraints (Negative Stock Prevention - NFR-202)
-- Expectation: This statement should fail and throw a CHECK constraint violation error.
UPDATE Stock_Levels 
SET Quantity = -5 
WHERE WarehouseID = 1 AND ProductID = 101;