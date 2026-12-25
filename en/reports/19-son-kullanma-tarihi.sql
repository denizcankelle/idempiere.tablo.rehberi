-- Lots that expire by the given date. The date is in M_AttributeSetInstance.GuaranteeDate
SELECT p.Value AS product_code, p.Name AS product, a.Lot, a.GuaranteeDate, w.Name AS warehouse,
       SUM(s.QtyOnHand) AS on_hand
FROM M_StorageOnHand s
JOIN M_AttributeSetInstance a ON a.M_AttributeSetInstance_ID = s.M_AttributeSetInstance_ID
JOIN M_Product p ON p.M_Product_ID = s.M_Product_ID
JOIN M_Locator l ON l.M_Locator_ID = s.M_Locator_ID
JOIN M_Warehouse w ON w.M_Warehouse_ID = l.M_Warehouse_ID
WHERE s.AD_Client_ID = 1000000 AND a.GuaranteeDate < DATE '2027-02-01'
GROUP BY p.Value, p.Name, a.Lot, a.GuaranteeDate, w.Name
HAVING SUM(s.QtyOnHand) > 0
ORDER BY a.GuaranteeDate, 1;
