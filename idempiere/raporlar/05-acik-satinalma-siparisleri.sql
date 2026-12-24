-- Teslim alınmamış satınalma siparişi satırları
SELECT o.DocumentNo, o.DateOrdered, ol.DatePromised, bp.Name AS satici, p.Value AS urun_kodu,
       ol.QtyOrdered, ol.QtyDelivered, ol.QtyOrdered - ol.QtyDelivered AS kalan
FROM C_Order o
JOIN C_OrderLine ol ON ol.C_Order_ID = o.C_Order_ID
JOIN C_BPartner bp ON bp.C_BPartner_ID = o.C_BPartner_ID
JOIN M_Product p ON p.M_Product_ID = ol.M_Product_ID
WHERE o.AD_Client_ID = 1000000 AND o.IsSOTrx = 'N' AND o.DocStatus = 'CO'
  AND ol.QtyOrdered > ol.QtyDelivered
ORDER BY ol.DatePromised, o.DocumentNo;
