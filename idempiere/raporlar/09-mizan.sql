-- Mizan. PostingType A gerçekleşen kayıttır; birden çok muhasebe şeması varsa birini seçin
SELECT ev.Value AS hesap, ev.Name AS hesap_adi,
       SUM(f.AmtAcctDr) AS borc, SUM(f.AmtAcctCr) AS alacak, SUM(f.AmtAcctDr - f.AmtAcctCr) AS bakiye
FROM Fact_Acct f
JOIN C_ElementValue ev ON ev.C_ElementValue_ID = f.Account_ID
WHERE f.AD_Client_ID = 1000000 AND f.PostingType = 'A'
  AND f.C_AcctSchema_ID = (SELECT MIN(C_AcctSchema_ID) FROM C_AcctSchema WHERE AD_Client_ID = 1000000)
  AND f.DateAcct >= DATE '2026-01-01' AND f.DateAcct < DATE '2027-01-01'
GROUP BY ev.Value, ev.Name
ORDER BY 1;
