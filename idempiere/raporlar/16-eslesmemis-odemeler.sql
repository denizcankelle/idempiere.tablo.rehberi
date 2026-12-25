-- Tamamı faturayla eşleşmemiş tahsilat ve ödemeler; kalan tutar eşleşme satırlarından bulunur
SELECT p.DocumentNo, p.DateTrx, bp.Name AS cari, p.IsReceipt, c.ISO_Code, p.PayAmt AS tutar,
       p.PayAmt - ABS(COALESCE((SELECT SUM(al.Amount)
                                FROM C_AllocationLine al
                                JOIN C_AllocationHdr ah ON ah.C_AllocationHdr_ID = al.C_AllocationHdr_ID
                                WHERE al.C_Payment_ID = p.C_Payment_ID AND ah.DocStatus IN ('CO', 'CL')), 0)) AS eslesmeyen
FROM C_Payment p
JOIN C_Currency c ON c.C_Currency_ID = p.C_Currency_ID
LEFT JOIN C_BPartner bp ON bp.C_BPartner_ID = p.C_BPartner_ID
WHERE p.AD_Client_ID = 1000000 AND p.DocStatus IN ('CO', 'CL') AND p.IsAllocated = 'N'
ORDER BY p.DateTrx, p.DocumentNo;
