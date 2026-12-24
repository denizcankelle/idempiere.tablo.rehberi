-- Completed simple productions by product
SELECT p.Value AS product_code, p.Name AS product, COUNT(*) AS productions, SUM(m.ProductionQty) AS quantity
FROM M_Production m
JOIN M_Product p ON p.M_Product_ID = m.M_Product_ID
WHERE m.AD_Client_ID = 1000000 AND m.DocStatus IN ('CO', 'CL')
  AND m.MovementDate >= DATE '2026-01-01' AND m.MovementDate < DATE '2027-01-01'
GROUP BY p.Value, p.Name
ORDER BY 4 DESC, 1;
