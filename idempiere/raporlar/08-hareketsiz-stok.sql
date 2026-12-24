-- 180 gündür müşteriye sevk edilmemiş, elde kalan ürünler. MovementType C- müşteriye sevkiyattır
SELECT p.Value AS urun_kodu, p.Name AS urun, s.eldeki, t.son_cikis
FROM M_Product p
JOIN (SELECT M_Product_ID, SUM(QtyOnHand) AS eldeki FROM M_StorageOnHand GROUP BY M_Product_ID) s ON s.M_Product_ID = p.M_Product_ID
LEFT JOIN (SELECT M_Product_ID, MAX(MovementDate) AS son_cikis FROM M_Transaction WHERE MovementType = 'C-' GROUP BY M_Product_ID) t ON t.M_Product_ID = p.M_Product_ID
WHERE p.AD_Client_ID = 1000000 AND s.eldeki > 0
  AND (t.son_cikis IS NULL OR t.son_cikis < DATE '2026-12-31' - 180)
ORDER BY 3 DESC, 1;
