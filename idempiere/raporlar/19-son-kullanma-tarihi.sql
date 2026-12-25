-- Verilen tarihe kadar süresi dolacak lotlar. Tarih M_AttributeSetInstance.GuaranteeDate alanındadır
SELECT p.Value AS urun_kodu, p.Name AS urun, a.Lot, a.GuaranteeDate, w.Name AS depo,
       SUM(s.QtyOnHand) AS eldeki
FROM M_StorageOnHand s
JOIN M_AttributeSetInstance a ON a.M_AttributeSetInstance_ID = s.M_AttributeSetInstance_ID
JOIN M_Product p ON p.M_Product_ID = s.M_Product_ID
JOIN M_Locator l ON l.M_Locator_ID = s.M_Locator_ID
JOIN M_Warehouse w ON w.M_Warehouse_ID = l.M_Warehouse_ID
WHERE s.AD_Client_ID = 1000000 AND a.GuaranteeDate < DATE '2027-02-01'
GROUP BY p.Value, p.Name, a.Lot, a.GuaranteeDate, w.Name
HAVING SUM(s.QtyOnHand) > 0
ORDER BY a.GuaranteeDate, 1;
