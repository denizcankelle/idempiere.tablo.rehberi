-- Tax base and tax by rate. IsSOTrx Y is sales, N purchases; credit memos are deducted
SELECT i.IsSOTrx, t.Name AS tax, t.Rate,
       SUM(it.TaxBaseAmt * CASE WHEN dt.DocBaseType IN ('ARC', 'APC') THEN -1 ELSE 1 END) AS tax_base,
       SUM(it.TaxAmt * CASE WHEN dt.DocBaseType IN ('ARC', 'APC') THEN -1 ELSE 1 END) AS tax_amount
FROM C_InvoiceTax it
JOIN C_Invoice i ON i.C_Invoice_ID = it.C_Invoice_ID
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN C_Tax t ON t.C_Tax_ID = it.C_Tax_ID
WHERE i.AD_Client_ID = 1000000 AND i.DocStatus IN ('CO', 'CL')
  AND i.DateInvoiced >= DATE '2026-01-01' AND i.DateInvoiced < DATE '2027-01-01'
GROUP BY i.IsSOTrx, t.Name, t.Rate
ORDER BY 1, 3;
