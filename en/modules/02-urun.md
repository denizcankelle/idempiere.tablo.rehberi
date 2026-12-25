# Product

[← Home](../README.md) · [Türkçe](../../moduller/02-urun.md) · 27 tables

| Table | Description |
|---|---|
| [`M_Product`](#m_product) | Products |
| [`M_Product_Category`](#m_product_category) | Product categories |
| [`M_Product_Category_Acct`](#m_product_category_acct) | Ledger accounts of a product category |
| [`M_Product_Acct`](#m_product_acct) | Ledger accounts of a product |
| [`M_Product_PO`](#m_product_po) | Vendor details of a product |
| [`M_Substitute`](#m_substitute) | Substitute products |
| [`M_RelatedProduct`](#m_relatedproduct) | Related products |
| [`M_BOMAlternative`](#m_bomalternative) | Alternative groups of a bill of materials |
| [`M_PartType`](#m_parttype) | Part types |
| [`M_CommodityShipment`](#m_commodityshipment) | Commodity codes for shipping |
| [`M_AttributeSet`](#m_attributeset) | Attribute sets |
| [`M_AttributeSetInstance`](#m_attributesetinstance) | Lot, serial and attribute records |
| [`M_Attribute`](#m_attribute) | Product attributes |
| [`M_AttributeValue`](#m_attributevalue) | Attribute values |
| [`M_AttributeUse`](#m_attributeuse) | Attributes of a set |
| [`M_AttributeInstance`](#m_attributeinstance) | Attribute values of a record |
| [`M_AttributeInstanceLine`](#m_attributeinstanceline) | Lines of an attribute value |
| [`M_Lot`](#m_lot) | Lots |
| [`M_LotCtl`](#m_lotctl) | Lot numbering rules |
| [`M_SerNoCtl`](#m_sernoctl) | Serial numbering rules |
| [`M_QualityTest`](#m_qualitytest) | Quality tests |
| [`M_QualityTestResult`](#m_qualitytestresult) | Quality test results |
| [`M_Product_QualityTest`](#m_product_qualitytest) | Quality tests of a product |
| [`QM_Specification`](#qm_specification) | Quality specifications |
| [`QM_SpecificationLine`](#qm_specificationline) | Lines of a quality specification |
| [`C_UOM`](#c_uom) | Units of measure |
| [`C_UOM_Conversion`](#c_uom_conversion) | Unit conversions |

## M_Product

Products

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Product_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Product_ID` | numeric | 10 | Record number (primary key) |
| `C_RevenueRecognition_ID` | numeric | 10 | Revenue Recognition |
| `C_SubscriptionType_ID` | numeric | 10 | Subscription Type |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_UOM_ID` | numeric | 10 | UOM |
| `Classification` | varchar |  | Classification |
| `CopyFrom` | varchar |  | Copy From |
| `CustomsTariffNumber` | varchar |  | Customs Tariff Number |
| `Description` | varchar |  | Description |
| `DescriptionURL` | varchar |  | Description URL |
| `Discontinued` | char | 1 | Discontinued |
| `DiscontinuedAt` | timestamp |  | Discontinued At |
| `DocumentNote` | varchar |  | Document Note |
| `GuaranteeDays` | numeric | 10 | Guarantee Days |
| `GuaranteeDaysMin` | numeric | 10 | Min Guarantee Days |
| `Help` | varchar |  | Comment/Help |
| `ImageURL` | varchar |  | Image URL |
| `IsAutoProduce` | char | 1 | Auto Produce |
| `IsBOM` | char | 1 | Bill of Materials |
| `IsDropShip` | char | 1 | Drop Shipment |
| `IsManufactured` | char | 1 | Manufactured |
| `IsPhantom` | char | 1 | Phantom |
| `IsPurchased` | char | 1 | Purchased |
| `IsSelfService` | char | 1 | Self-Service |
| `IsSold` | char | 1 | Sold |
| `IsStocked` | char | 1 | Stocked |
| `IsSummary` | char | 1 | Summary Level |
| `IsVerified` | char | 1 | Verified |
| `IsWebStoreFeatured` | char | 1 | Featured in Web Store |
| `LowLevel` | numeric | 10 | Low Level |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_AttributeSet_ID` | numeric | 10 | Attribute Set |
| `M_FreightCategory_ID` | numeric | 10 | Freight Category |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_PartType_ID` | numeric | 10 | Part Type |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `Name` | varchar |  | Name |
| `ProductType` | varchar |  | Product Type (`A` asset, `E` expense type, `I` item, `O` online, `R` resource, `S` service) |
| `R_MailText_ID` | numeric | 10 | Mail Template |
| `SKU` | varchar |  | SKU |
| `S_ExpenseType_ID` | numeric | 10 | Expense Type |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `ShelfDepth` | numeric | 10 | Shelf Depth |
| `ShelfHeight` | numeric |  | Shelf Height |
| `ShelfWidth` | numeric | 10 | Shelf Width |
| `UPC` | varchar |  | UPC/EAN |
| `UnitsPerPack` | numeric | 10 | Units Per Pack |
| `UnitsPerPallet` | numeric |  | Units Per Pallet |
| `Value` | varchar |  | Search Key |
| `VersionNo` | varchar |  | Version No |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](07-fatura.md#c_revenuerecognition) | matches C_RevenueRecognition_ID |
| `C_SubscriptionType_ID` | [`C_SubscriptionType`](07-fatura.md#c_subscriptiontype) | matches C_SubscriptionType_ID |
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | matches C_TaxCategory_ID |
| `C_UOM_ID` | [`C_UOM`](#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | matches M_AttributeSet_ID |
| `M_FreightCategory_ID` | [`M_FreightCategory`](05-siparis.md#m_freightcategory) | matches M_FreightCategory_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_PartType_ID` | [`M_PartType`](#m_parttype) | matches M_PartType_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](#m_product_category) | matches M_Product_Category_ID |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | matches R_MailText_ID |
| `S_ExpenseType_ID` | [`S_ExpenseType`](13-proje.md#s_expensetype) | matches S_ExpenseType_ID |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | matches S_Resource_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## M_Product_Category

Product categories

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Product_Category_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Product_Category_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `A_Asset_Group_ID` | numeric | 10 | Asset Group |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `IsSelfService` | char | 1 | Self-Service |
| `MMPolicy` | varchar |  | Material Policy (`F` FiFo, `L` LiFo) |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | matches A_Asset_Group_ID |

## M_Product_Category_Acct

Ledger accounts of a product category

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `CostingLevel` | varchar |  | Costing Level |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `P_Asset_Acct` | numeric | 10 | Product Asset |
| `P_AverageCostVariance_Acct` | numeric | 10 | Average Cost Variance |
| `P_COGS_Acct` | numeric | 10 | Product COGS |
| `P_CostAdjustment_Acct` | numeric | 10 | Cost Adjustment |
| `P_Expense_Acct` | numeric | 10 | Product Expense |
| `P_InventoryClearing_Acct` | numeric | 10 | Inventory Clearing |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Invoice Price Variance |
| `P_LandedCostClearing_Acct` | numeric | 10 | Landed Cost Clearing |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Purchase Price Variance |
| `P_RateVariance_Acct` | numeric | 10 | Rate Variance |
| `P_Revenue_Acct` | numeric | 10 | Product Revenue |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Trade Discount Granted |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Trade Discount Received |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](#m_product_category) | matches M_Product_Category_ID |
| `P_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_COGS_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_RateVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## M_Product_Acct

Ledger accounts of a product

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `M_Product_ID` | numeric | 10 | Product |
| `P_Asset_Acct` | numeric | 10 | Product Asset |
| `P_AverageCostVariance_Acct` | numeric | 10 | Average Cost Variance |
| `P_COGS_Acct` | numeric | 10 | Product COGS |
| `P_CostAdjustment_Acct` | numeric | 10 | Cost Adjustment |
| `P_Expense_Acct` | numeric | 10 | Product Expense |
| `P_InventoryClearing_Acct` | numeric | 10 | Inventory Clearing |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Invoice Price Variance |
| `P_LandedCostClearing_Acct` | numeric | 10 | Landed Cost Clearing |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Purchase Price Variance |
| `P_RateVariance_Acct` | numeric | 10 | Rate Variance |
| `P_Revenue_Acct` | numeric | 10 | Product Revenue |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Trade Discount Granted |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Trade Discount Received |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
| `P_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_COGS_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_RateVariance_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## M_Product_PO

Vendor details of a product

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CostPerOrder` | numeric |  | Cost per Order |
| `DeliveryTime_Actual` | numeric | 10 | Actual Delivery Time |
| `DeliveryTime_Promised` | numeric | 10 | Promised Delivery Time |
| `Discontinued` | char | 1 | Discontinued |
| `DiscontinuedAt` | timestamp |  | Discontinued At |
| `IsCurrentVendor` | char | 1 | Current vendor |
| `M_Product_ID` | numeric | 10 | Product |
| `Manufacturer` | varchar |  | Manufacturer |
| `Order_Min` | numeric |  | Minimum Order Qty |
| `Order_Pack` | numeric |  | Order Pack Qty |
| `PriceEffective` | timestamp |  | Price effective |
| `PriceLastInv` | numeric |  | Last Invoice Price |
| `PriceLastPO` | numeric |  | Last PO Price |
| `PriceList` | numeric |  | List Price |
| `PricePO` | numeric |  | PO Price |
| `QualityRating` | numeric | 10 | Quality Rating |
| `RoyaltyAmt` | numeric |  | Royalty Amount |
| `UPC` | varchar |  | UPC/EAN |
| `VendorCategory` | varchar |  | Partner Category |
| `VendorProductNo` | varchar |  | Partner Product Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_UOM_ID` | [`C_UOM`](#c_uom) | matches C_UOM_ID |
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_Substitute

Substitute products

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `Substitute_ID` | numeric | 10 | Substitute |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
| `Substitute_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_RelatedProduct

Related products

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `RelatedProduct_ID` | numeric | 10 | Related Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
| `RelatedProduct_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_BOMAlternative

Alternative groups of a bill of materials

**Primary key:** `M_BOMAlternative_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_BOMAlternative_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_PartType

Part types

**Primary key:** `M_PartType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PartType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## M_CommodityShipment

Commodity codes for shipping

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_CommodityShipment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CommodityShipment_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_AttributeSet

Attribute sets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_AttributeSet_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_AttributeSet_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `GuaranteeDays` | numeric | 10 | Guarantee Days |
| `IsGuaranteeDate` | char | 1 | Is a guarantee or expiry date kept? |
| `IsGuaranteeDateMandatory` | char | 1 | Mandatory Guarantee Date |
| `IsInstanceAttribute` | char | 1 | Instance Attribute |
| `IsLot` | char | 1 | Lot |
| `IsLotMandatory` | char | 1 | Mandatory Lot |
| `IsSerNo` | char | 1 | Serial No |
| `IsSerNoMandatory` | char | 1 | Mandatory Serial No |
| `M_LotCtl_ID` | numeric | 10 | Lot Control |
| `M_SerNoCtl_ID` | numeric | 10 | Serial No Control |
| `MandatoryType` | varchar |  | Mandatory Type (`N` not mandatory, `S` when shipping, `Y` always mandatory) |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_LotCtl_ID` | [`M_LotCtl`](#m_lotctl) | matches M_LotCtl_ID |
| `M_SerNoCtl_ID` | [`M_SerNoCtl`](#m_sernoctl) | matches M_SerNoCtl_ID |

## M_AttributeSetInstance

Lot, serial and attribute records

**Primary key:** `M_AttributeSetInstance_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_AttributeSetInstance_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `GuaranteeDate` | timestamp |  | Guarantee Date |
| `Lot` | varchar |  | Lot No |
| `M_AttributeSet_ID` | numeric | 10 | Attribute Set |
| `M_Lot_ID` | numeric | 10 | Lot |
| `SerNo` | varchar |  | Serial No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | matches M_AttributeSet_ID |
| `M_Lot_ID` | [`M_Lot`](#m_lot) | matches M_Lot_ID |

## M_Attribute

Product attributes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Attribute_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Attribute_ID` | numeric | 10 | Record number (primary key) |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `AttributeValueType` | varchar |  | Attribute Value Type |
| `DateFormat` | varchar |  | Date Format |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `IsInstanceAttribute` | char | 1 | Instance Attribute |
| `IsMandatory` | char | 1 | Mandatory |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | matches AD_Reference_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](18-sozluk.md#ad_val_rule) | matches AD_Val_Rule_ID |

## M_AttributeValue

Attribute values

**Primary key:** `M_AttributeValue_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_AttributeValue_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `M_Attribute_ID` | numeric | 10 | Attribute |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | matches M_Attribute_ID |

## M_AttributeUse

Attributes of a set

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DefaultValue` | varchar |  | Default Logic |
| `EntityType` | varchar |  | Entity Type |
| `M_AttributeSet_ID` | numeric | 10 | Attribute Set |
| `M_Attribute_ID` | numeric | 10 | Attribute |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | matches M_AttributeSet_ID |
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | matches M_Attribute_ID |

## M_AttributeInstance

Attribute values of a record

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_AttributeValue_ID` | numeric | 10 | Attribute Value |
| `M_Attribute_ID` | numeric | 10 | Attribute |
| `Value` | varchar |  | Search Key |
| `ValueNumber` | numeric |  | Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_AttributeValue_ID` | [`M_AttributeValue`](#m_attributevalue) | matches M_AttributeValue_ID |
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | matches M_Attribute_ID |

## M_AttributeInstanceLine

Lines of an attribute value

**Primary key:** `M_AttributeInstanceLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_AttributeInstanceLine_ID` | numeric | 10 | Record number (primary key) |
| `Line` | numeric | 10 | Line No |
| `M_AttributeValue_ID` | numeric | 10 | Attribute Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeValue_ID` | [`M_AttributeValue`](#m_attributevalue) | matches M_AttributeValue_ID |

## M_Lot

Lots

**Primary key:** `M_Lot_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Lot_ID` | numeric | 10 | Record number (primary key) |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_LotCtl_ID` | numeric | 10 | Lot Control |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_LotCtl_ID` | [`M_LotCtl`](#m_lotctl) | matches M_LotCtl_ID |
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |

## M_LotCtl

Lot numbering rules

**Primary key:** `M_LotCtl_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_LotCtl_ID` | numeric | 10 | Record number (primary key) |
| `CurrentNext` | numeric | 10 | Current Next |
| `Description` | varchar |  | Description |
| `IncrementNo` | numeric | 10 | Increment |
| `Name` | varchar |  | Name |
| `Prefix` | varchar |  | Prefix |
| `StartNo` | numeric | 10 | Start No |
| `Suffix` | varchar |  | Suffix |

## M_SerNoCtl

Serial numbering rules

**Primary key:** `M_SerNoCtl_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_SerNoCtl_ID` | numeric | 10 | Record number (primary key) |
| `CurrentNext` | numeric | 10 | Current Next |
| `Description` | varchar |  | Description |
| `IncrementNo` | numeric | 10 | Increment |
| `Name` | varchar |  | Name |
| `Prefix` | varchar |  | Prefix |
| `StartNo` | numeric | 10 | Start No |
| `Suffix` | varchar |  | Suffix |

## M_QualityTest

Quality tests

**Primary key:** `M_QualityTest_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_QualityTest_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## M_QualityTestResult

Quality test results

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_QualityTestResult_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_QualityTestResult_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `ExpectedResult` | varchar |  | Expected Result |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_QualityTest_ID` | numeric | 10 | Quality Test |
| `Processed` | char | 1 | Processed |
| `Result` | varchar |  | Result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_QualityTest_ID` | [`M_QualityTest`](#m_qualitytest) | matches M_QualityTest_ID |

## M_Product_QualityTest

Quality tests of a product

**Primary key:** `M_Product_QualityTest_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Product_QualityTest_ID` | numeric | 10 | Record number (primary key) |
| `ExpectedResult` | varchar |  | Expected Result |
| `M_Product_ID` | numeric | 10 | Product |
| `M_QualityTest_ID` | numeric | 10 | Quality Test |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
| `M_QualityTest_ID` | [`M_QualityTest`](#m_qualitytest) | matches M_QualityTest_ID |

## QM_Specification

Quality specifications

**Primary key:** `QM_Specification_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QM_Specification_ID` | numeric | 10 | Record number (primary key) |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Description` | varchar |  | Description |
| `M_AttributeSet_ID` | numeric | 10 | Attribute Set |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `M_AttributeSet_ID` | [`M_AttributeSet`](#m_attributeset) | matches M_AttributeSet_ID |
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](11-uretim.md#pp_product_bom) | matches PP_Product_BOM_ID |

## QM_SpecificationLine

Lines of a quality specification

**Primary key:** `QM_SpecificationLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QM_SpecificationLine_ID` | numeric | 10 | Record number (primary key) |
| `AndOr` | varchar |  | And/Or |
| `M_Attribute_ID` | numeric | 10 | Attribute |
| `Operation` | varchar |  | Operation |
| `QM_Specification_ID` | numeric | 10 | Quality Specification |
| `SeqNo` | numeric | 10 | Sequence |
| `ValidFrom` | varchar |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Attribute_ID` | [`M_Attribute`](#m_attribute) | matches M_Attribute_ID |
| `QM_Specification_ID` | [`QM_Specification`](#qm_specification) | matches QM_Specification_ID |

## C_UOM

Units of measure

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_UOM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_UOM_ID` | numeric | 10 | Record number (primary key) |
| `CostingPrecision` | numeric | 10 | Costing Precision |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |
| `StdPrecision` | numeric | 10 | Standard Precision |
| `UNCEFACT` | varchar |  | UN/CEFACT Code |
| `UOMSymbol` | varchar |  | Symbol |
| `X12DE355` | varchar |  | UOM Code |

## C_UOM_Conversion

Unit conversions

**Primary key:** `C_UOM_Conversion_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_UOM_Conversion_ID` | numeric | 10 | Record number (primary key) |
| `C_UOM_ID` | numeric | 10 | UOM |
| `C_UOM_To_ID` | numeric | 10 | UoM To |
| `DivideRate` | numeric |  | Divide Rate |
| `M_Product_ID` | numeric | 10 | Product |
| `MultiplyRate` | numeric |  | Multiply Rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](#c_uom) | matches C_UOM_ID |
| `C_UOM_To_ID` | [`C_UOM`](#c_uom) | matches C_UOM_ID |
| `M_Product_ID` | [`M_Product`](#m_product) | matches M_Product_ID |
