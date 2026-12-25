-- Lines shipped to customers (C-) but not invoiced
SELECT io.DocumentNo, io.MovementDate, bp.Name AS customer, p.Value AS product_code, p.Name AS product,
       l.MovementQty AS quantity, DATE '2026-12-31' - CAST(io.MovementDate AS DATE) AS days_waiting
FROM M_InOut io
JOIN M_InOutLine l ON l.M_InOut_ID = io.M_InOut_ID
JOIN C_BPartner bp ON bp.C_BPartner_ID = io.C_BPartner_ID
JOIN M_Product p ON p.M_Product_ID = l.M_Product_ID
WHERE io.AD_Client_ID = 1000000 AND io.MovementType = 'C-' AND io.DocStatus IN ('CO', 'CL')
  AND l.IsInvoiced = 'N'
ORDER BY io.MovementDate, io.DocumentNo;
