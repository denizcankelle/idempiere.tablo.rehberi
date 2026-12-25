-- Depo bazında en az seviyenin altındaki ürünler. Seviyeler M_Replenish tablosundadır
SELECT w.Name AS depo, p.Value AS urun_kodu, p.Name AS urun,
       r.Level_Min AS en_az, r.Level_Max AS en_cok, COALESCE(s.eldeki, 0) AS eldeki
FROM M_Replenish r
JOIN M_Warehouse w ON w.M_Warehouse_ID = r.M_Warehouse_ID
JOIN M_Product p ON p.M_Product_ID = r.M_Product_ID
LEFT JOIN (SELECT l.M_Warehouse_ID, so.M_Product_ID, SUM(so.QtyOnHand) AS eldeki
           FROM M_StorageOnHand so
           JOIN M_Locator l ON l.M_Locator_ID = so.M_Locator_ID
           GROUP BY l.M_Warehouse_ID, so.M_Product_ID) s
       ON s.M_Warehouse_ID = r.M_Warehouse_ID AND s.M_Product_ID = r.M_Product_ID
WHERE r.AD_Client_ID = 1000000 AND r.IsActive = 'Y' AND r.Level_Min > 0
  AND COALESCE(s.eldeki, 0) < r.Level_Min
ORDER BY 1, 2;
