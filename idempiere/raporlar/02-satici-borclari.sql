-- Ödenmemiş alış faturaları. Eşleştirme satırlarında alış ödemeleri eksi tutardır, bu yüzden toplanır
SELECT bp.Name AS satici, i.DocumentNo, i.DateInvoiced, c.ISO_Code, i.GrandTotal,
       i.GrandTotal * CASE WHEN dt.DocBaseType = 'APC' THEN -1 ELSE 1 END
       + COALESCE((SELECT SUM(al.Amount + al.DiscountAmt + al.WriteOffAmt)
                   FROM C_AllocationLine al
                   JOIN C_AllocationHdr ah ON ah.C_AllocationHdr_ID = al.C_AllocationHdr_ID
                   WHERE al.C_Invoice_ID = i.C_Invoice_ID AND ah.DocStatus IN ('CO', 'CL')), 0) AS kalan
FROM C_Invoice i
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN C_BPartner bp ON bp.C_BPartner_ID = i.C_BPartner_ID
JOIN C_Currency c ON c.C_Currency_ID = i.C_Currency_ID
WHERE i.AD_Client_ID = 1000000 AND i.DocStatus IN ('CO', 'CL') AND i.IsSOTrx = 'N' AND i.IsPaid = 'N'
ORDER BY i.DateInvoiced, bp.Name;
