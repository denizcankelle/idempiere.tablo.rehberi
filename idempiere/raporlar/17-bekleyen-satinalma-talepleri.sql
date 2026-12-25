-- Onaylanmış ama siparişe bağlanmamış satınalma talebi satırları
SELECT r.DocumentNo, r.DateDoc, r.DateRequired, u.Name AS talep_eden, p.Value AS urun_kodu,
       COALESCE(p.Name, l.Description) AS urun, l.Qty AS miktar, l.LineNetAmt AS tutar
FROM M_Requisition r
JOIN M_RequisitionLine l ON l.M_Requisition_ID = r.M_Requisition_ID
LEFT JOIN AD_User u ON u.AD_User_ID = r.AD_User_ID
LEFT JOIN M_Product p ON p.M_Product_ID = l.M_Product_ID
WHERE r.AD_Client_ID = 1000000 AND r.DocStatus = 'CO' AND l.C_OrderLine_ID IS NULL
ORDER BY r.DateRequired, r.DocumentNo, l.Line;
