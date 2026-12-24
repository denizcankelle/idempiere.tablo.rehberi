-- Products in stock not shipped to customers for 180 days. MovementType C- is a customer shipment
SELECT p.Value AS product_code, p.Name AS product, s.on_hand, t.last_shipment
FROM M_Product p
JOIN (SELECT M_Product_ID, SUM(QtyOnHand) AS on_hand FROM M_StorageOnHand GROUP BY M_Product_ID) s ON s.M_Product_ID = p.M_Product_ID
LEFT JOIN (SELECT M_Product_ID, MAX(MovementDate) AS last_shipment FROM M_Transaction WHERE MovementType = 'C-' GROUP BY M_Product_ID) t ON t.M_Product_ID = p.M_Product_ID
WHERE p.AD_Client_ID = 1000000 AND s.on_hand > 0
  AND (t.last_shipment IS NULL OR t.last_shipment < DATE '2026-12-31' - 180)
ORDER BY 3 DESC, 1;
