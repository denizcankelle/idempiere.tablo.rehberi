-- Receipts and payments by bank account. IsReceipt Y is a receipt, N a payment
SELECT ba.Name AS bank_account, c.ISO_Code,
       SUM(CASE WHEN p.IsReceipt = 'Y' THEN p.PayAmt ELSE 0 END) AS receipts,
       SUM(CASE WHEN p.IsReceipt = 'N' THEN p.PayAmt ELSE 0 END) AS payments,
       SUM(CASE WHEN p.IsReceipt = 'Y' THEN p.PayAmt ELSE -p.PayAmt END) AS net
FROM C_Payment p
JOIN C_BankAccount ba ON ba.C_BankAccount_ID = p.C_BankAccount_ID
JOIN C_Currency c ON c.C_Currency_ID = p.C_Currency_ID
WHERE p.AD_Client_ID = 1000000 AND p.DocStatus IN ('CO', 'CL')
  AND p.DateTrx >= DATE '2026-01-01' AND p.DateTrx < DATE '2027-01-01'
GROUP BY ba.Name, c.ISO_Code
ORDER BY 1, 2;
