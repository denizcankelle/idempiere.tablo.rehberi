-- Sales by sales representative, credit memos deducted. Amounts are in document currency
SELECT COALESCE(u.Name, '-') AS representative, c.ISO_Code, COUNT(*) AS document_count,
       SUM(i.TotalLines * CASE WHEN dt.DocBaseType = 'ARC' THEN -1 ELSE 1 END) AS net_sales
FROM C_Invoice i
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN C_Currency c ON c.C_Currency_ID = i.C_Currency_ID
LEFT JOIN AD_User u ON u.AD_User_ID = i.SalesRep_ID
WHERE i.AD_Client_ID = 1000000 AND i.IsSOTrx = 'Y' AND i.DocStatus IN ('CO', 'CL')
  AND i.DateInvoiced >= DATE '2026-01-01' AND i.DateInvoiced < DATE '2027-01-01'
GROUP BY COALESCE(u.Name, '-'), c.ISO_Code
ORDER BY 4 DESC, 1;
