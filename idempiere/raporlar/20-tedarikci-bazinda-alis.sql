-- Tedarikçi bazında alış, iadeler düşülmüş. Vergi dahil fiyat listesi kullanılıyorsa tutar da vergi dahildir
SELECT bp.Value AS cari_kodu, bp.Name AS tedarikci, c.ISO_Code, COUNT(*) AS belge_sayisi,
       SUM(i.TotalLines * CASE WHEN dt.DocBaseType = 'APC' THEN -1 ELSE 1 END) AS net_alis
FROM C_Invoice i
JOIN C_DocType dt ON dt.C_DocType_ID = i.C_DocType_ID
JOIN C_BPartner bp ON bp.C_BPartner_ID = i.C_BPartner_ID
JOIN C_Currency c ON c.C_Currency_ID = i.C_Currency_ID
WHERE i.AD_Client_ID = 1000000 AND i.IsSOTrx = 'N' AND i.DocStatus IN ('CO', 'CL')
  AND i.DateInvoiced >= DATE '2026-01-01' AND i.DateInvoiced < DATE '2027-01-01'
GROUP BY bp.Value, bp.Name, c.ISO_Code
ORDER BY 5 DESC, 1;
