# Ürün Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_Product`](#m_product) | Ürünler | 53 |
| [`M_Product_Category`](#m_product_category) | Ürün kategorileri | 9 |
| [`M_Product_Category_Acct`](#m_product_category_acct) | Kategorinin muhasebe hesapları | 17 |
| [`M_Product_Acct`](#m_product_acct) | Ürünün muhasebe hesapları | 15 |
| [`M_Product_PO`](#m_product_po) | Ürünün satıcı bilgileri | 23 |
| [`M_Substitute`](#m_substitute) | Yerine geçen ürünler | 4 |
| [`M_RelatedProduct`](#m_relatedproduct) | İlişkili ürünler | 4 |
| [`M_BOMAlternative`](#m_bomalternative) | Ürün ağacı seçenek grupları | 4 |
| [`M_PartType`](#m_parttype) | Parça türleri | 3 |
| [`M_CommodityShipment`](#m_commodityshipment) | Gümrük ürün kodları | 3 |
| [`M_AttributeSet`](#m_attributeset) | Özellik setleri | 15 |
| [`M_AttributeSetInstance`](#m_attributesetinstance) | Lot, seri ve özellik kayıtları | 7 |
| [`M_Attribute`](#m_attribute) | Ürün özellikleri | 12 |
| [`M_AttributeValue`](#m_attributevalue) | Özellik değerleri | 6 |
| [`M_AttributeUse`](#m_attributeuse) | Setteki özellikler | 5 |
| [`M_AttributeInstance`](#m_attributeinstance) | Kaydın özellik değerleri | 5 |
| [`M_AttributeInstanceLine`](#m_attributeinstanceline) | Özellik değerinin satırları | 3 |
| [`M_Lot`](#m_lot) | Lotlar | 8 |
| [`M_LotCtl`](#m_lotctl) | Lot numara kuralları | 8 |
| [`M_SerNoCtl`](#m_sernoctl) | Seri numara kuralları | 8 |
| [`M_QualityTest`](#m_qualitytest) | Kalite testleri | 4 |
| [`M_QualityTestResult`](#m_qualitytestresult) | Kalite testi sonuçları | 7 |
| [`M_Product_QualityTest`](#m_product_qualitytest) | Ürüne uygulanan kalite testleri | 4 |
| [`QM_Specification`](#qm_specification) | Kalite şartnameleri | 10 |
| [`QM_SpecificationLine`](#qm_specificationline) | Kalite şartnamesinin satırları | 9 |
| [`C_UOM`](#c_uom) | Ölçü birimleri | 9 |
| [`C_UOM_Conversion`](#c_uom_conversion) | Birim çevrimleri | 6 |

## M_Product

Ürünler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Product_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Product_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RevenueRecognition_ID` | numeric | 10 | Gelir tahakkuk yöntemi |
| `C_SubscriptionType_ID` | numeric | 10 | Abonelik türü |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `Classification` | varchar |  | Sınıf |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `CustomsTariffNumber` | varchar |  | GTİP numarası |
| `Description` | varchar |  | Açıklama |
| `DescriptionURL` | varchar |  | Açıklama adresi |
| `Discontinued` | char | 1 | Üretimden kalktı mı? |
| `DiscontinuedAt` | timestamp |  | Üretimden kalkış tarihi |
| `DocumentNote` | varchar |  | Belge notu |
| `GuaranteeDays` | numeric | 10 | Garanti günü |
| `GuaranteeDaysMin` | numeric | 10 | En az garanti günü |
| `Help` | varchar |  | Yardım metni |
| `ImageURL` | varchar |  | Resim adresi |
| `IsAutoProduce` | char | 1 | Kendiliğinden üretilsin mi? |
| `IsBOM` | char | 1 | Ürün ağacı var mı? |
| `IsDropShip` | char | 1 | Doğrudan sevkiyat mı? |
| `IsManufactured` | char | 1 | Üretiliyor mu? |
| `IsPhantom` | char | 1 | Hayalet (ara) ürün mü? |
| `IsPurchased` | char | 1 | Satın alınıyor mu? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `IsSold` | char | 1 | Satılıyor mu? |
| `IsStocked` | char | 1 | Stokta tutuluyor mu? |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `IsVerified` | char | 1 | Ürün ağacı doğrulandı mı? |
| `IsWebStoreFeatured` | char | 1 | Web mağazasında öne çıkıyor mu? |
| `LowLevel` | numeric | 10 | En alt düzey |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_AttributeSet_ID` | numeric | 10 | Özellik seti |
| `M_FreightCategory_ID` | numeric | 10 | Navlun kategorisi |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_PartType_ID` | numeric | 10 | Parça türü |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `Name` | varchar |  | Ad |
| `ProductType` | varchar |  | Ürün türü (`A` varlık, `E` masraf türü, `I` stok ürünü, `O` çevrim içi, `R` kaynak, `S` hizmet) |
| `R_MailText_ID` | numeric | 10 | E-posta şablonu |
| `SKU` | varchar |  | Stok takip kodu |
| `S_ExpenseType_ID` | numeric | 10 | Masraf türü |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `ShelfDepth` | numeric | 10 | Raf derinliği |
| `ShelfHeight` | numeric |  | Raf yüksekliği |
| `ShelfWidth` | numeric | 10 | Raf genişliği |
| `UPC` | varchar |  | Barkod (UPC, EAN) |
| `UnitsPerPack` | numeric | 10 | Paketteki adet |
| `UnitsPerPallet` | numeric |  | Paletteki adet |
| `Value` | varchar |  | Arama kodu |
| `VersionNo` | varchar |  | Sürüm numarası |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](07-fatura.md#c_revenuerecognition) | C_RevenueRecognition_ID ile eşleşir |
| `C_SubscriptionType_ID` | [`C_SubscriptionType`](07-fatura.md#c_subscriptiontype) | C_SubscriptionType_ID ile eşleşir |
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | M_AttributeSet_ID ile eşleşir |
| `M_FreightCategory_ID` | [`M_FreightCategory`](05-siparis.md#m_freightcategory) | M_FreightCategory_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_PartType_ID` | [`M_PartType`](#m_parttype) | M_PartType_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](#m_product_category) | M_Product_Category_ID ile eşleşir |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | R_MailText_ID ile eşleşir |
| `S_ExpenseType_ID` | [`S_ExpenseType`](13-proje.md#s_expensetype) | S_ExpenseType_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | S_Resource_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## M_Product_Category

Ürün kategorileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Product_Category_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Product_Category_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `A_Asset_Group_ID` | numeric | 10 | Varlık grubu |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `MMPolicy` | varchar |  | Stok yöntemi (`F` FIFO, `L` LIFO) |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | A_Asset_Group_ID ile eşleşir |

## M_Product_Category_Acct

Kategorinin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `CostingLevel` | varchar |  | Maliyet düzeyi |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `P_Asset_Acct` | numeric | 10 | Stok hesabı |
| `P_AverageCostVariance_Acct` | numeric | 10 | Ortalama maliyet farkı hesabı |
| `P_COGS_Acct` | numeric | 10 | Satılan malın maliyeti hesabı |
| `P_CostAdjustment_Acct` | numeric | 10 | Maliyet düzeltme hesabı |
| `P_Expense_Acct` | numeric | 10 | Ürün gideri hesabı |
| `P_InventoryClearing_Acct` | numeric | 10 | Stok geçiş hesabı |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Fatura fiyat farkı hesabı |
| `P_LandedCostClearing_Acct` | numeric | 10 | Ek maliyet geçiş hesabı |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Alış fiyat farkı hesabı |
| `P_RateVariance_Acct` | numeric | 10 | Oran farkı hesabı |
| `P_Revenue_Acct` | numeric | 10 | Ürün geliri hesabı |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Verilen iskonto hesabı |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Alınan iskonto hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](#m_product_category) | M_Product_Category_ID ile eşleşir |
| `P_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_COGS_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_RateVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## M_Product_Acct

Ürünün muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `M_Product_ID` | numeric | 10 | Ürün |
| `P_Asset_Acct` | numeric | 10 | Stok hesabı |
| `P_AverageCostVariance_Acct` | numeric | 10 | Ortalama maliyet farkı hesabı |
| `P_COGS_Acct` | numeric | 10 | Satılan malın maliyeti hesabı |
| `P_CostAdjustment_Acct` | numeric | 10 | Maliyet düzeltme hesabı |
| `P_Expense_Acct` | numeric | 10 | Ürün gideri hesabı |
| `P_InventoryClearing_Acct` | numeric | 10 | Stok geçiş hesabı |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Fatura fiyat farkı hesabı |
| `P_LandedCostClearing_Acct` | numeric | 10 | Ek maliyet geçiş hesabı |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Alış fiyat farkı hesabı |
| `P_RateVariance_Acct` | numeric | 10 | Oran farkı hesabı |
| `P_Revenue_Acct` | numeric | 10 | Ürün geliri hesabı |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Verilen iskonto hesabı |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Alınan iskonto hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
| `P_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_COGS_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_RateVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## M_Product_PO

Ürünün satıcı bilgileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CostPerOrder` | numeric |  | Sipariş başına maliyet |
| `DeliveryTime_Actual` | numeric | 10 | Gerçekleşen teslim süresi |
| `DeliveryTime_Promised` | numeric | 10 | Söz verilen teslim süresi |
| `Discontinued` | char | 1 | Üretimden kalktı mı? |
| `DiscontinuedAt` | timestamp |  | Üretimden kalkış tarihi |
| `IsCurrentVendor` | char | 1 | Güncel satıcı mı? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Manufacturer` | varchar |  | Üretici |
| `Order_Min` | numeric |  | En az sipariş miktarı |
| `Order_Pack` | numeric |  | Sipariş paket miktarı |
| `PriceEffective` | timestamp |  | Fiyatın geçerlilik tarihi |
| `PriceLastInv` | numeric |  | Son fatura fiyatı |
| `PriceLastPO` | numeric |  | Son sipariş fiyatı |
| `PriceList` | numeric |  | Liste fiyatı |
| `PricePO` | numeric |  | Alış fiyatı |
| `QualityRating` | numeric | 10 | Kalite puanı |
| `RoyaltyAmt` | numeric |  | Lisans bedeli |
| `UPC` | varchar |  | Barkod (UPC, EAN) |
| `VendorCategory` | varchar |  | Carideki kategori |
| `VendorProductNo` | varchar |  | Carinin ürün kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_Substitute

Yerine geçen ürünler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `Substitute_ID` | numeric | 10 | Yerine geçen ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
| `Substitute_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_RelatedProduct

İlişkili ürünler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `RelatedProduct_ID` | numeric | 10 | İlişkili ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
| `RelatedProduct_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_BOMAlternative

Ürün ağacı seçenek grupları

**Birincil anahtar:** `M_BOMAlternative_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_BOMAlternative_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_PartType

Parça türleri

**Birincil anahtar:** `M_PartType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PartType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## M_CommodityShipment

Gümrük ürün kodları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_CommodityShipment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CommodityShipment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_AttributeSet

Özellik setleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_AttributeSet_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_AttributeSet_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `GuaranteeDays` | numeric | 10 | Garanti günü |
| `IsGuaranteeDate` | char | 1 | Garanti veya son kullanma tarihi tutuluyor mu? |
| `IsGuaranteeDateMandatory` | char | 1 | Garanti tarihi zorunlu mu? |
| `IsInstanceAttribute` | char | 1 | Kayıt bazında mı? |
| `IsLot` | char | 1 | Lot |
| `IsLotMandatory` | char | 1 | Lot zorunlu mu? |
| `IsSerNo` | char | 1 | Seri numarası |
| `IsSerNoMandatory` | char | 1 | Seri numarası zorunlu mu? |
| `M_LotCtl_ID` | numeric | 10 | Lot numara kuralı |
| `M_SerNoCtl_ID` | numeric | 10 | Seri numara kuralı |
| `MandatoryType` | varchar |  | Zorunluluk türü (`N` zorunlu değil, `S` sevkte zorunlu, `Y` her zaman zorunlu) |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_LotCtl_ID` | [`M_LotCtl`](#m_lotctl) | M_LotCtl_ID ile eşleşir |
| `M_SerNoCtl_ID` | [`M_SerNoCtl`](#m_sernoctl) | M_SerNoCtl_ID ile eşleşir |

## M_AttributeSetInstance

Lot, seri ve özellik kayıtları

**Birincil anahtar:** `M_AttributeSetInstance_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_AttributeSetInstance_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `GuaranteeDate` | timestamp |  | Garanti veya son kullanma tarihi |
| `Lot` | varchar |  | Lot numarası |
| `M_AttributeSet_ID` | numeric | 10 | Özellik seti |
| `M_Lot_ID` | numeric | 10 | Lot |
| `SerNo` | varchar |  | Seri numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | M_AttributeSet_ID ile eşleşir |
| `M_Lot_ID` | [`M_Lot`](#m_lot) | M_Lot_ID ile eşleşir |

## M_Attribute

Ürün özellikleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Attribute_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Attribute_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `AttributeValueType` | varchar |  | Özellik değer türü |
| `DateFormat` | varchar |  | Tarih biçimi |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `IsInstanceAttribute` | char | 1 | Kayıt bazında mı? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](18-sozluk.md#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## M_AttributeValue

Özellik değerleri

**Birincil anahtar:** `M_AttributeValue_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_AttributeValue_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `M_Attribute_ID` | numeric | 10 | Özellik |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | M_Attribute_ID ile eşleşir |

## M_AttributeUse

Setteki özellikler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `M_AttributeSet_ID` | numeric | 10 | Özellik seti |
| `M_Attribute_ID` | numeric | 10 | Özellik |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | M_AttributeSet_ID ile eşleşir |
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | M_Attribute_ID ile eşleşir |

## M_AttributeInstance

Kaydın özellik değerleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_AttributeValue_ID` | numeric | 10 | Özellik değeri |
| `M_Attribute_ID` | numeric | 10 | Özellik |
| `Value` | varchar |  | Arama kodu |
| `ValueNumber` | numeric |  | Değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_AttributeValue_ID` | [`M_AttributeValue`](#m_attributevalue) | M_AttributeValue_ID ile eşleşir |
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | M_Attribute_ID ile eşleşir |

## M_AttributeInstanceLine

Özellik değerinin satırları

**Birincil anahtar:** `M_AttributeInstanceLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_AttributeInstanceLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeValue_ID` | numeric | 10 | Özellik değeri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeValue_ID` | [`M_AttributeValue`](#m_attributevalue) | M_AttributeValue_ID ile eşleşir |

## M_Lot

Lotlar

**Birincil anahtar:** `M_Lot_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Lot_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_LotCtl_ID` | numeric | 10 | Lot numara kuralı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_LotCtl_ID` | [`M_LotCtl`](#m_lotctl) | M_LotCtl_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |

## M_LotCtl

Lot numara kuralları

**Birincil anahtar:** `M_LotCtl_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_LotCtl_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CurrentNext` | numeric | 10 | Sonraki numara |
| `Description` | varchar |  | Açıklama |
| `IncrementNo` | numeric | 10 | Artış |
| `Name` | varchar |  | Ad |
| `Prefix` | varchar |  | Ön ek |
| `StartNo` | numeric | 10 | Başlangıç numarası |
| `Suffix` | varchar |  | Son ek |

## M_SerNoCtl

Seri numara kuralları

**Birincil anahtar:** `M_SerNoCtl_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_SerNoCtl_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CurrentNext` | numeric | 10 | Sonraki numara |
| `Description` | varchar |  | Açıklama |
| `IncrementNo` | numeric | 10 | Artış |
| `Name` | varchar |  | Ad |
| `Prefix` | varchar |  | Ön ek |
| `StartNo` | numeric | 10 | Başlangıç numarası |
| `Suffix` | varchar |  | Son ek |

## M_QualityTest

Kalite testleri

**Birincil anahtar:** `M_QualityTest_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_QualityTest_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## M_QualityTestResult

Kalite testi sonuçları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_QualityTestResult_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_QualityTestResult_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `ExpectedResult` | varchar |  | Beklenen sonuç |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_QualityTest_ID` | numeric | 10 | Kalite testi |
| `Processed` | char | 1 | İşlendi mi? |
| `Result` | varchar |  | Sonuç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_QualityTest_ID` | [`M_QualityTest`](#m_qualitytest) | M_QualityTest_ID ile eşleşir |

## M_Product_QualityTest

Ürüne uygulanan kalite testleri

**Birincil anahtar:** `M_Product_QualityTest_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Product_QualityTest_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ExpectedResult` | varchar |  | Beklenen sonuç |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_QualityTest_ID` | numeric | 10 | Kalite testi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
| `M_QualityTest_ID` | [`M_QualityTest`](#m_qualitytest) | M_QualityTest_ID ile eşleşir |

## QM_Specification

Kalite şartnameleri

**Birincil anahtar:** `QM_Specification_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QM_Specification_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Description` | varchar |  | Açıklama |
| `M_AttributeSet_ID` | numeric | 10 | Özellik seti |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | M_AttributeSet_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](11-uretim.md#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |

## QM_SpecificationLine

Kalite şartnamesinin satırları

**Birincil anahtar:** `QM_SpecificationLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `QM_SpecificationLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AndOr` | varchar |  | Ve veya veya bağlacı |
| `M_Attribute_ID` | numeric | 10 | Özellik |
| `Operation` | varchar |  | İşleç |
| `QM_Specification_ID` | numeric | 10 | Kalite şartnamesi |
| `SeqNo` | numeric | 10 | Sıra |
| `ValidFrom` | varchar |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | M_Attribute_ID ile eşleşir |
| `QM_Specification_ID` | [`QM_Specification`](#qm_specification) | QM_Specification_ID ile eşleşir |

## C_UOM

Ölçü birimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_UOM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_UOM_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CostingPrecision` | numeric | 10 | Maliyet ondalığı |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |
| `StdPrecision` | numeric | 10 | Standart ondalık |
| `UNCEFACT` | varchar |  | UN/CEFACT birim kodu |
| `UOMSymbol` | varchar |  | Simge |
| `X12DE355` | varchar |  | Birim kodu |

## C_UOM_Conversion

Birim çevrimleri

**Birincil anahtar:** `C_UOM_Conversion_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_UOM_Conversion_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `C_UOM_To_ID` | numeric | 10 | Hedef birim |
| `DivideRate` | numeric |  | Bölen kur |
| `M_Product_ID` | numeric | 10 | Ürün |
| `MultiplyRate` | numeric |  | Çarpan kur |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_To_ID` | [`C_UOM`](#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](#m_product) | M_Product_ID ile eşleşir |
