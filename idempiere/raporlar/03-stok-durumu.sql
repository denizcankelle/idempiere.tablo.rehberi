-- Depo bazında eldeki stok
SELECT w.Name AS depo, p.Value AS urun_kodu, p.Name AS urun,
       SUM(s.QtyOnHand) AS eldeki
FROM M_StorageOnHand s
JOIN M_Locator l ON l.M_Locator_ID = s.M_Locator_ID
JOIN M_Warehouse w ON w.M_Warehouse_ID = l.M_Warehouse_ID
JOIN M_Product p ON p.M_Product_ID = s.M_Product_ID
WHERE s.AD_Client_ID = 1000000
GROUP BY w.Name, p.Value, p.Name
HAVING SUM(s.QtyOnHand) <> 0
ORDER BY 1, 2;
