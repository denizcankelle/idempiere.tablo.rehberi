-- Open customer invoices and ageing. Due date: invoice date + days of the payment term
-- Amounts are in the invoice currency.
WITH k AS (
    SELECT i.C_BPartner_ID, i.C_Currency_ID,
           DATE '2026-12-31' - (CAST(i.DateInvoiced AS DATE) + CAST(COALESCE(pt.NetDays, 0) AS INTEGER)) AS days,
           i.GrandTotal * CASE WHEN dt.DocBaseType IN ('ARC', 'APC') THEN -1 ELSE 1 END
           - COALESCE((SELECT SUM(al.Amount + al.DiscountAmt + al.WriteOffAmt)
                       FROM C_AllocationLine al
                       JOIN C_AllocationHdr ah ON ah.C_AllocationHdr_ID = al.C_AllocationHdr_ID
                       WHERE al.C_Invoice_ID = i.C_Invoice_ID AND ah.DocStatus IN ('CO', 'CL')), 0) AS remaining
    FROM C_Invoice i
    JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
    LEFT JOIN C_PaymentTerm pt ON pt.C_PaymentTerm_ID = i.C_PaymentTerm_ID
    WHERE i.AD_Client_ID = 1000000 AND i.DocStatus IN ('CO', 'CL') AND i.IsSOTrx = 'Y' AND i.IsPaid = 'N'
)
SELECT bp.Value AS customer_code, bp.Name AS customer, c.ISO_Code,
       SUM(k.remaining) AS total,
       SUM(CASE WHEN k.days <= 0 THEN k.remaining ELSE 0 END) AS not_due,
       SUM(CASE WHEN k.days BETWEEN 1 AND 30 THEN k.remaining ELSE 0 END) AS days_1_30,
       SUM(CASE WHEN k.days BETWEEN 31 AND 60 THEN k.remaining ELSE 0 END) AS days_31_60,
       SUM(CASE WHEN k.days BETWEEN 61 AND 90 THEN k.remaining ELSE 0 END) AS days_61_90,
       SUM(CASE WHEN k.days > 90 THEN k.remaining ELSE 0 END) AS over_90_days
FROM k
JOIN C_BPartner bp ON bp.C_BPartner_ID = k.C_BPartner_ID
JOIN C_Currency c ON c.C_Currency_ID = k.C_Currency_ID
GROUP BY bp.Value, bp.Name, c.ISO_Code
HAVING SUM(k.remaining) <> 0
ORDER BY 4 DESC, 1;
