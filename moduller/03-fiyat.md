# Fiyat ve İskonto Modülü

[← Ana sayfa](../README.md) · 8 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_PriceList`](#m_pricelist) | Fiyat listeleri | 11 |
| [`M_PriceList_Version`](#m_pricelist_version) | Fiyat listesi sürümleri | 7 |
| [`M_ProductPrice`](#m_productprice) | Ürün fiyatları | 6 |
| [`M_ProductPriceVendorBreak`](#m_productpricevendorbreak) | Satıcıya ve miktara göre fiyatlar | 8 |
| [`M_BP_Price`](#m_bp_price) | Cariye özel fiyatlar | 13 |
| [`M_DiscountSchema`](#m_discountschema) | İskonto şemaları | 9 |
| [`M_DiscountSchemaBreak`](#m_discountschemabreak) | İskonto kademeleri | 9 |
| [`M_DiscountSchemaLine`](#m_discountschemaline) | Fiyat hesaplama satırları | 11 |

## M_PriceList

Fiyat listeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_PriceList_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PriceList_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BasePriceList_ID` | numeric | 10 | Temel fiyat listesi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Description` | varchar |  | Açıklama |
| `EnforcePriceLimit` | char | 1 | En düşük fiyat uygulansın mı? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `IsSOPriceList` | char | 1 | Satış fiyat listesi mi? |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `Name` | varchar |  | Ad |
| `PricePrecision` | numeric | 10 | Fiyat ondalığı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## M_PriceList_Version

Fiyat listesi sürümleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_PriceList_Version_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PriceList_Version_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `M_DiscountSchema_ID` | numeric | 10 | İskonto şeması |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_Pricelist_Version_Base_ID` | numeric | 10 | Temel fiyat listesi |
| `Name` | varchar |  | Ad |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](#m_pricelist) | M_PriceList_ID ile eşleşir |

## M_ProductPrice

Ürün fiyatları

**Birincil anahtar:** `M_ProductPrice_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ProductPrice_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `M_PriceList_Version_ID` | numeric | 10 | Fiyat listesi sürümü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PriceLimit` | numeric |  | En düşük fiyat |
| `PriceList` | numeric |  | Liste fiyatı |
| `PriceStd` | numeric |  | Standart fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](#m_pricelist_version) | M_PriceList_Version_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_ProductPriceVendorBreak

Satıcıya ve miktara göre fiyatlar

**Birincil anahtar:** `M_ProductPriceVendorBreak_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ProductPriceVendorBreak_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BreakValue` | numeric |  | Başlangıç değeri |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `M_PriceList_Version_ID` | numeric | 10 | Fiyat listesi sürümü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PriceLimit` | numeric |  | En düşük fiyat |
| `PriceList` | numeric |  | Liste fiyatı |
| `PriceStd` | numeric |  | Standart fiyat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](#m_pricelist_version) | M_PriceList_Version_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_BP_Price

Cariye özel fiyatlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_BP_Price_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_BP_Price_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BreakValue` | numeric |  | Başlangıç değeri |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Comments` | varchar |  | Yorumlar |
| `Discount` | numeric |  | İskonto yüzdesi |
| `IsNetPrice` | char | 1 | Net fiyat |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PriceLimit` | numeric |  | En düşük fiyat |
| `PriceList` | numeric |  | Liste fiyatı |
| `PriceStd` | numeric |  | Standart fiyat |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_DiscountSchema

İskonto şemaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_DiscountSchema_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DiscountSchema_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `DiscountType` | varchar |  | İskonto türü (`B` kademeli, `F` sabit yüzde, `P` fiyat listesi, `S` formül) |
| `FlatDiscount` | numeric |  | Sabit iskonto yüzdesi |
| `IsBPartnerFlatDiscount` | char | 1 | Cari iskontosu kullanılsın mı? |
| `IsQuantityBased` | char | 1 | Miktara göre mi? |
| `Name` | varchar |  | Ad |
| `Script` | varchar |  | Betik |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |

## M_DiscountSchemaBreak

İskonto kademeleri

**Birincil anahtar:** `M_DiscountSchemaBreak_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DiscountSchemaBreak_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BreakDiscount` | numeric |  | Kademe iskontosu yüzdesi |
| `BreakValue` | numeric |  | Başlangıç değeri |
| `FixedPrice` | numeric |  | Sabit fiyat |
| `IsBPartnerFlatDiscount` | char | 1 | Cari iskontosu kullanılsın mı? |
| `M_DiscountSchema_ID` | numeric | 10 | İskonto şeması |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_DiscountSchemaLine

Fiyat hesaplama satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_DiscountSchemaLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DiscountSchemaLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `Classification` | varchar |  | Sınıf |
| `ConversionDate` | timestamp |  | Çevrim tarihi |
| `Description` | varchar |  | Açıklama |
| `M_DiscountSchema_ID` | numeric | 10 | İskonto şeması |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `SeqNo` | numeric | 10 | Sıra |
| `VendorCategory` | varchar |  | Carideki kategori |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
