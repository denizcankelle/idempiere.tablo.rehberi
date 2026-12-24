-- Trial balance. PostingType A is actual; choose one accounting schema if there are several
SELECT ev.Value AS account, ev.Name AS account_name,
       SUM(f.AmtAcctDr) AS debit, SUM(f.AmtAcctCr) AS credit, SUM(f.AmtAcctDr - f.AmtAcctCr) AS balance
FROM Fact_Acct f
JOIN C_ElementValue ev ON ev.C_ElementValue_ID = f.Account_ID
WHERE f.AD_Client_ID = 1000000 AND f.PostingType = 'A'
  AND f.C_AcctSchema_ID = (SELECT MIN(C_AcctSchema_ID) FROM C_AcctSchema WHERE AD_Client_ID = 1000000)
  AND f.DateAcct >= DATE '2026-01-01' AND f.DateAcct < DATE '2027-01-01'
GROUP BY ev.Value, ev.Name
ORDER BY 1;
