-- Satış fiyat listelerinin verilen tarihte geçerli olan sürümü
SELECT pl.Name AS liste, v.Name AS surum, p.Value AS urun_kodu, p.Name AS urun,
       pp.PriceList AS liste_fiyati, pp.PriceStd AS standart_fiyat, c.ISO_Code
FROM M_PriceList pl
JOIN M_PriceList_Version v ON v.M_PriceList_ID = pl.M_PriceList_ID
JOIN M_ProductPrice pp ON pp.M_PriceList_Version_ID = v.M_PriceList_Version_ID
JOIN M_Product p ON p.M_Product_ID = pp.M_Product_ID
JOIN C_Currency c ON c.C_Currency_ID = pl.C_Currency_ID
WHERE pl.AD_Client_ID = 1000000 AND pl.IsSOPriceList = 'Y' AND pl.IsActive = 'Y' AND v.IsActive = 'Y' AND p.IsActive = 'Y'
  AND v.ValidFrom = (SELECT MAX(x.ValidFrom) FROM M_PriceList_Version x
                     WHERE x.M_PriceList_ID = pl.M_PriceList_ID AND x.IsActive = 'Y' AND x.ValidFrom <= DATE '2026-12-31')
ORDER BY 1, 3;
