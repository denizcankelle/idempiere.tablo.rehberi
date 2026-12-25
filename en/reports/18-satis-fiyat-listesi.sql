-- The version of each sales price list valid on the given date
SELECT pl.Name AS price_list, v.Name AS list_version, p.Value AS product_code, p.Name AS product,
       pp.PriceList AS list_price, pp.PriceStd AS standard_price, c.ISO_Code
FROM M_PriceList pl
JOIN M_PriceList_Version v ON v.M_PriceList_ID = pl.M_PriceList_ID
JOIN M_ProductPrice pp ON pp.M_PriceList_Version_ID = v.M_PriceList_Version_ID
JOIN M_Product p ON p.M_Product_ID = pp.M_Product_ID
JOIN C_Currency c ON c.C_Currency_ID = pl.C_Currency_ID
WHERE pl.AD_Client_ID = 1000000 AND pl.IsSOPriceList = 'Y' AND pl.IsActive = 'Y' AND v.IsActive = 'Y' AND p.IsActive = 'Y'
  AND v.ValidFrom = (SELECT MAX(x.ValidFrom) FROM M_PriceList_Version x
                     WHERE x.M_PriceList_ID = pl.M_PriceList_ID AND x.IsActive = 'Y' AND x.ValidFrom <= DATE '2026-12-31')
ORDER BY 1, 3;
