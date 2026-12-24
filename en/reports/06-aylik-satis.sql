-- Monthly sales; credit memos (ARC) are deducted
SELECT TO_CHAR(i.DateInvoiced, 'YYYY-MM') AS mth, c.ISO_Code, COUNT(*) AS invoices,
       SUM(CASE WHEN dt.DocBaseType = 'ARC' THEN -i.TotalLines ELSE i.TotalLines END) AS lines_total,
       SUM(CASE WHEN dt.DocBaseType = 'ARC' THEN -i.GrandTotal ELSE i.GrandTotal END) AS grand_total
FROM C_Invoice i
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN C_Currency c ON c.C_Currency_ID = i.C_Currency_ID
WHERE i.AD_Client_ID = 1000000 AND i.DocStatus IN ('CO', 'CL') AND i.IsSOTrx = 'Y'
  AND i.DateInvoiced >= DATE '2026-01-01' AND i.DateInvoiced < DATE '2027-01-01'
GROUP BY TO_CHAR(i.DateInvoiced, 'YYYY-MM'), c.ISO_Code
ORDER BY 1, 2;
