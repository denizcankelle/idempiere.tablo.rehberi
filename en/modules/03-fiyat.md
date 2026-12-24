# Prices and Discounts

[← Home](../README.md) · [Türkçe](../../moduller/03-fiyat.md) · 8 tables

| Table | Description |
|---|---|
| [`M_PriceList`](#m_pricelist) | Price lists |
| [`M_PriceList_Version`](#m_pricelist_version) | Price list versions |
| [`M_ProductPrice`](#m_productprice) | Product prices |
| [`M_ProductPriceVendorBreak`](#m_productpricevendorbreak) | Prices by vendor and quantity |
| [`M_BP_Price`](#m_bp_price) | Business partner prices |
| [`M_DiscountSchema`](#m_discountschema) | Discount schemas |
| [`M_DiscountSchemaBreak`](#m_discountschemabreak) | Discount breaks |
| [`M_DiscountSchemaLine`](#m_discountschemaline) | Price calculation lines |

## M_PriceList

Price lists

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_PriceList_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PriceList_ID` | numeric | 10 | Record number (primary key) |
| `BasePriceList_ID` | numeric | 10 | Base Price List |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Description` | varchar |  | Description |
| `EnforcePriceLimit` | char | 1 | Enforce price limit |
| `IsDefault` | char | 1 | Default |
| `IsMandatory` | char | 1 | Mandatory |
| `IsSOPriceList` | char | 1 | Sales Price list |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `Name` | varchar |  | Name |
| `PricePrecision` | numeric | 10 | Price Precision |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## M_PriceList_Version

Price list versions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_PriceList_Version_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PriceList_Version_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `M_DiscountSchema_ID` | numeric | 10 | Discount Schema |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_Pricelist_Version_Base_ID` | numeric | 10 | Base Price List |
| `Name` | varchar |  | Name |
| `ValidFrom` | timestamp |  | Valid from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | matches M_DiscountSchema_ID |
| `M_PriceList_ID` | [`M_PriceList`](#m_pricelist) | matches M_PriceList_ID |

## M_ProductPrice

Product prices

**Primary key:** `M_ProductPrice_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ProductPrice_ID` | numeric | 10 | Record number (primary key) |
| `M_PriceList_Version_ID` | numeric | 10 | Price List Version |
| `M_Product_ID` | numeric | 10 | Product |
| `PriceLimit` | numeric |  | Limit Price |
| `PriceList` | numeric |  | List Price |
| `PriceStd` | numeric |  | Standard Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](#m_pricelist_version) | matches M_PriceList_Version_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_ProductPriceVendorBreak

Prices by vendor and quantity

**Primary key:** `M_ProductPriceVendorBreak_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ProductPriceVendorBreak_ID` | numeric | 10 | Record number (primary key) |
| `BreakValue` | numeric |  | Break Value |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `M_PriceList_Version_ID` | numeric | 10 | Price List Version |
| `M_Product_ID` | numeric | 10 | Product |
| `PriceLimit` | numeric |  | Limit Price |
| `PriceList` | numeric |  | List Price |
| `PriceStd` | numeric |  | Standard Price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](#m_pricelist_version) | matches M_PriceList_Version_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_BP_Price

Business partner prices

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_BP_Price_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_BP_Price_ID` | numeric | 10 | Record number (primary key) |
| `BreakValue` | numeric |  | Break Value |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Comments` | varchar |  | Comments |
| `Discount` | numeric |  | Discount % |
| `IsNetPrice` | char | 1 | Net Price |
| `M_Product_ID` | numeric | 10 | Product |
| `PriceLimit` | numeric |  | Limit Price |
| `PriceList` | numeric |  | List Price |
| `PriceStd` | numeric |  | Standard Price |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_DiscountSchema

Discount schemas

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_DiscountSchema_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DiscountSchema_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `DiscountType` | varchar |  | Discount Type (`B` breaks, `F` flat percent, `P` pricelist, `S` formula) |
| `FlatDiscount` | numeric |  | Flat Discount % |
| `IsBPartnerFlatDiscount` | char | 1 | B.Partner Flat Discount |
| `IsQuantityBased` | char | 1 | Quantity based |
| `Name` | varchar |  | Name |
| `Script` | varchar |  | Script |
| `ValidFrom` | timestamp |  | Valid from |

## M_DiscountSchemaBreak

Discount breaks

**Primary key:** `M_DiscountSchemaBreak_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DiscountSchemaBreak_ID` | numeric | 10 | Record number (primary key) |
| `BreakDiscount` | numeric |  | Break Discount % |
| `BreakValue` | numeric |  | Break Value |
| `FixedPrice` | numeric |  | Fixed Price |
| `IsBPartnerFlatDiscount` | char | 1 | B.Partner Flat Discount |
| `M_DiscountSchema_ID` | numeric | 10 | Discount Schema |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | matches M_DiscountSchema_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_DiscountSchemaLine

Price calculation lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_DiscountSchemaLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DiscountSchemaLine_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `Classification` | varchar |  | Classification |
| `ConversionDate` | timestamp |  | Conversion Date |
| `Description` | varchar |  | Description |
| `M_DiscountSchema_ID` | numeric | 10 | Discount Schema |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `SeqNo` | numeric | 10 | Sequence |
| `VendorCategory` | varchar |  | Partner Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](#m_discountschema) | matches M_DiscountSchema_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
