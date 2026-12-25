-- Invoices, receipts and running balance of a customer; change the partner code. A single currency is assumed
WITH h AS (
    SELECT CAST(i.DateInvoiced AS DATE) AS move_date, i.DocumentNo AS document,
           i.GrandTotal * CASE WHEN dt.DocBaseType = 'ARC' THEN -1 ELSE 1 END AS amount
    FROM C_Invoice i
    JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
    JOIN C_BPartner bp ON bp.C_BPartner_ID = i.C_BPartner_ID
    WHERE i.AD_Client_ID = 1000000 AND bp.Value = 'C001' AND i.IsSOTrx = 'Y' AND i.DocStatus IN ('CO', 'CL')
    UNION ALL
    SELECT CAST(p.DateTrx AS DATE), p.DocumentNo, -p.PayAmt
    FROM C_Payment p
    JOIN C_BPartner bp ON bp.C_BPartner_ID = p.C_BPartner_ID
    WHERE p.AD_Client_ID = 1000000 AND bp.Value = 'C001' AND p.IsReceipt = 'Y' AND p.DocStatus IN ('CO', 'CL')
)
SELECT h.move_date, h.document, h.amount,
       SUM(h.amount) OVER (ORDER BY h.move_date, h.document) AS balance
FROM h
ORDER BY h.move_date, h.document;
