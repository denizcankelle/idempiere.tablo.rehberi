-- Stock on hand by warehouse
SELECT w.Name AS warehouse, p.Value AS product_code, p.Name AS product,
       SUM(s.QtyOnHand) AS on_hand
FROM M_StorageOnHand s
JOIN M_Locator l ON l.M_Locator_ID = s.M_Locator_ID
JOIN M_Warehouse w ON w.M_Warehouse_ID = l.M_Warehouse_ID
JOIN M_Product p ON p.M_Product_ID = s.M_Product_ID
WHERE s.AD_Client_ID = 1000000
GROUP BY w.Name, p.Value, p.Name
HAVING SUM(s.QtyOnHand) <> 0
ORDER BY 1, 2;
