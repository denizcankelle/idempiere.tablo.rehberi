-- Ürün bazında satış, iadeler düşülmüş
SELECT p.Value AS urun_kodu, p.Name AS urun,
       SUM(CASE WHEN dt.DocBaseType = 'ARC' THEN -il.QtyInvoiced ELSE il.QtyInvoiced END) AS miktar,
       SUM(CASE WHEN dt.DocBaseType = 'ARC' THEN -il.LineNetAmt ELSE il.LineNetAmt END) AS tutar
FROM C_InvoiceLine il
JOIN C_Invoice i ON i.C_Invoice_ID = il.C_Invoice_ID
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN M_Product p ON p.M_Product_ID = il.M_Product_ID
WHERE i.AD_Client_ID = 1000000 AND i.DocStatus IN ('CO', 'CL') AND i.IsSOTrx = 'Y'
  AND i.DateInvoiced >= DATE '2026-01-01' AND i.DateInvoiced < DATE '2027-01-01'
GROUP BY p.Value, p.Name
ORDER BY 4 DESC, 1;
