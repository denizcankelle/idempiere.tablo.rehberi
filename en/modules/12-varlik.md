# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/12-varlik.md) · 35 tables

| Table | Description |
|---|---|
| [`A_Asset`](#a_asset) | Assets |
| [`A_Asset_Acct`](#a_asset_acct) | Accounting settings of an asset |
| [`A_Asset_Group`](#a_asset_group) | Asset groups |
| [`A_Asset_Group_Acct`](#a_asset_group_acct) | Accounting settings of an asset group |
| [`A_Asset_Class`](#a_asset_class) | Asset classes |
| [`A_Asset_Type`](#a_asset_type) | Asset types |
| [`A_Asset_Addition`](#a_asset_addition) | Asset additions |
| [`A_Asset_Change`](#a_asset_change) | Asset change history |
| [`A_Asset_Disposed`](#a_asset_disposed) | Asset disposals |
| [`A_Asset_Retirement`](#a_asset_retirement) | Old asset retirement records |
| [`A_Asset_Transfer`](#a_asset_transfer) | Asset account transfers |
| [`A_Asset_Split`](#a_asset_split) | Asset splits |
| [`A_Asset_Reval`](#a_asset_reval) | Asset revaluations |
| [`A_Asset_Reval_Entry`](#a_asset_reval_entry) | Revaluation entries |
| [`A_Asset_Reval_Index`](#a_asset_reval_index) | Revaluation indexes |
| [`A_Asset_Delivery`](#a_asset_delivery) | Deliveries of an asset to customers |
| [`A_Asset_Product`](#a_asset_product) | Product components of an asset |
| [`A_Asset_Use`](#a_asset_use) | Asset use records |
| [`A_Asset_Info_Fin`](#a_asset_info_fin) | Financing details of an asset |
| [`A_Asset_Info_Ins`](#a_asset_info_ins) | Insurance details of an asset |
| [`A_Asset_Info_Lic`](#a_asset_info_lic) | Licence details of an asset |
| [`A_Asset_Info_Oth`](#a_asset_info_oth) | Other details of an asset |
| [`A_Asset_Info_Tax`](#a_asset_info_tax) | Tax details of an asset |
| [`A_Depreciation`](#a_depreciation) | Depreciation methods |
| [`A_Depreciation_Method`](#a_depreciation_method) | Depreciation calculation rules |
| [`A_Depreciation_Convention`](#a_depreciation_convention) | Depreciation conventions |
| [`A_Depreciation_Build`](#a_depreciation_build) | Depreciation build records |
| [`A_Depreciation_Workfile`](#a_depreciation_workfile) | Depreciation status of an asset |
| [`A_Depreciation_Exp`](#a_depreciation_exp) | Depreciation schedule lines |
| [`A_Depreciation_Entry`](#a_depreciation_entry) | Depreciation entries |
| [`A_Depreciation_Forecast`](#a_depreciation_forecast) | Depreciation forecasts |
| [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | Depreciation rate tables |
| [`A_Depreciation_Table_Detail`](#a_depreciation_table_detail) | Lines of a depreciation rate table |
| [`A_FundingMode`](#a_fundingmode) | Funding modes |
| [`A_FundingMode_Acct`](#a_fundingmode_acct) | Ledger accounts of a funding mode |

## A_Asset

Assets

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_AssetType` | varchar |  | Asset Type |
| `A_Asset_Class_ID` | numeric | 10 | Asset class |
| `A_Asset_CreateDate` | timestamp |  | Create Date |
| `A_Asset_Group_ID` | numeric | 10 | Asset Group |
| `A_Asset_RevalDate` | timestamp |  | Revaluation Date |
| `A_Asset_Status` | varchar |  | Asset Status |
| `A_Asset_Type_ID` | numeric | 10 | Asset Type |
| `A_Parent_Asset_ID` | numeric | 10 | Parent Asset |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `AssetDepreciationDate` | timestamp |  | Asset Depreciation Date |
| `AssetDisposalDate` | timestamp |  | Asset Disposal Date |
| `AssetServiceDate` | timestamp |  | In Service Date |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Location_ID` | numeric | 10 | Address |
| `C_Project_ID` | numeric | 10 | Project |
| `Description` | varchar |  | Description |
| `GuaranteeDate` | timestamp |  | Guarantee Date |
| `Help` | varchar |  | Comment/Help |
| `InventoryNo` | varchar |  | Inventory No |
| `IsDepreciated` | char | 1 | Depreciate |
| `IsDisposed` | char | 1 | Disposed |
| `IsFullyDepreciated` | char | 1 | Fully depreciated |
| `IsInPosession` | char | 1 | In Possession |
| `IsOwned` | char | 1 | Owned |
| `LastMaintenanceDate` | timestamp |  | Last Maintenance |
| `LeaseTerminationDate` | timestamp |  | Lease Termination |
| `Lease_BPartner_ID` | numeric | 10 | Lessor |
| `LifeUseUnits` | numeric | 10 | Life use |
| `LocationComment` | varchar |  | Location comment |
| `Lot` | varchar |  | Lot No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `Manufacturer` | varchar |  | Manufacturer |
| `Name` | varchar |  | Name |
| `NextMaintenenceDate` | timestamp |  | Next Maintenance |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |
| `SerNo` | varchar |  | Serial No |
| `UseLifeMonths` | numeric | 10 | Usable Life - Months |
| `UseLifeYears` | numeric |  | Usable Life - Years |
| `UseUnits` | numeric | 10 | Use units |
| `Value` | varchar |  | Search Key |
| `VersionNo` | varchar |  | Version No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `A_Asset_Class_ID` | [`A_Asset_Class`](#a_asset_class) | matches A_Asset_Class_ID |
| `A_Asset_Group_ID` | [`A_Asset_Group`](#a_asset_group) | matches A_Asset_Group_ID |
| `A_Asset_Type_ID` | [`A_Asset_Type`](#a_asset_type) | matches A_Asset_Type_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `Lease_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## A_Asset_Acct

Accounting settings of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Acct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Acct_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Accumulated Depreciation Account |
| `A_Asset_Acct` | numeric | 10 | Asset Acct |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Depreciation_Acct` | numeric | 10 | Depreciation Account |
| `A_Depreciation_Conv_ID` | numeric | 10 | Convention Type |
| `A_Depreciation_ID` | numeric | 10 | Depreciation |
| `A_Depreciation_Method_ID` | numeric | 10 | Depreciation Method |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | A_Depreciation_Table_Header_ID |
| `A_Disposal_Gain_Acct` | numeric | 10 | Disposal Gain Acct |
| `A_Disposal_Loss_Acct` | numeric | 10 | Disposal Loss Acct |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Disposal Revenue Acct |
| `A_Salvage_Value` | numeric |  | Asset Salvage Value |
| `A_Split_Percent` | numeric |  | Split Percent |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `ValidFrom` | timestamp |  | Valid from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Depreciation_Conv_ID` | [`A_Depreciation_Convention`](#a_depreciation_convention) | matches A_Depreciation_Convention_ID |
| `A_Depreciation_ID` | [`A_Depreciation`](#a_depreciation) | matches A_Depreciation_ID |
| `A_Depreciation_Method_ID` | [`A_Depreciation_Method`](#a_depreciation_method) | matches A_Depreciation_Method_ID |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | matches A_Depreciation_Table_Header_ID |
| `A_Disposal_Gain_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |

## A_Asset_Group

Asset groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Group_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Group_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_Class_ID` | numeric | 10 | Asset class |
| `A_Asset_Type_ID` | numeric | 10 | Asset Type |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsCreateAsActive` | char | 1 | Create As Active |
| `IsDefault` | char | 1 | Default |
| `IsDepreciated` | char | 1 | Depreciate |
| `IsOneAssetPerUOM` | char | 1 | One Asset Per UOM |
| `IsOwned` | char | 1 | Owned |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Class_ID` | [`A_Asset_Class`](#a_asset_class) | matches A_Asset_Class_ID |
| `A_Asset_Type_ID` | [`A_Asset_Type`](#a_asset_type) | matches A_Asset_Type_ID |

## A_Asset_Group_Acct

Accounting settings of an asset group

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Group_Acct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Group_Acct_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Accumulated Depreciation Account |
| `A_Asset_Acct` | numeric | 10 | Asset Acct |
| `A_Asset_Group_ID` | numeric | 10 | Asset Group |
| `A_Depreciation_Acct` | numeric | 10 | Depreciation Account |
| `A_Depreciation_Conv_ID` | numeric | 10 | Convention Type |
| `A_Depreciation_ID` | numeric | 10 | Depreciation |
| `A_Depreciation_Method_ID` | numeric | 10 | Depreciation Method |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | A_Depreciation_Table_Header_ID |
| `A_Disposal_Gain_Acct` | numeric | 10 | Disposal Gain Acct |
| `A_Disposal_Loss_Acct` | numeric | 10 | Disposal Loss Acct |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Disposal Revenue Acct |
| `A_Split_Percent` | numeric |  | Split Percent |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `UseLifeMonths` | numeric | 10 | Usable Life - Months |
| `UseLifeMonths_F` | numeric | 10 | Use Life - Months (fiscal) |
| `UseLifeYears` | numeric |  | Usable Life - Years |
| `UseLifeYears_F` | numeric |  | Use Life - Years (fiscal) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Group_ID` | [`A_Asset_Group`](#a_asset_group) | matches A_Asset_Group_ID |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Depreciation_Conv_ID` | [`A_Depreciation_Convention`](#a_depreciation_convention) | matches A_Depreciation_Convention_ID |
| `A_Depreciation_ID` | [`A_Depreciation`](#a_depreciation) | matches A_Depreciation_ID |
| `A_Depreciation_Method_ID` | [`A_Depreciation_Method`](#a_depreciation_method) | matches A_Depreciation_Method_ID |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | matches A_Depreciation_Table_Header_ID |
| `A_Disposal_Gain_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |

## A_Asset_Class

Asset classes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Class_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Class_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## A_Asset_Type

Asset types

**Primary key:** `A_Asset_Type_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Type_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsDepreciable` | varchar |  | Is Depreciable |
| `IsInPosession` | varchar |  | In Possession |
| `IsOwned` | varchar |  | Owned |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## A_Asset_Addition

Asset additions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Addition_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Addition_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_CapvsExp` | varchar |  | Capital/Expense |
| `A_CreateAsset` | char | 1 | Create Asset |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `A_Salvage_Value` | numeric |  | Asset Salvage Value |
| `AssetAmtEntered` | numeric |  | Entered Amount |
| `AssetSourceAmt` | numeric |  | Source Amount |
| `AssetValueAmt` | numeric |  | Asset value |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Project_ID` | numeric | 10 | Project |
| `CurrencyRate` | numeric |  | Ratio |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `GL_JournalBatch_ID` | numeric | 10 | Journal Batch |
| `IsApproved` | char | 1 | Approved |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_MatchInv_ID` | numeric | 10 | Match Invoice |
| `M_Product_ID` | numeric | 10 | Product |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | matches GL_JournalBatch_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_MatchInv_ID` | [`M_MatchInv`](06-satinalma.md#m_matchinv) | matches M_MatchInv_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## A_Asset_Change

Asset change history

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Change_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Change_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_Accumdepreciation_Acct` | numeric | 10 | Accumulated Depreciation Account |
| `A_Asset_Acct` | numeric | 10 | Asset Acct |
| `A_Asset_Acct_ID` | numeric | 10 | A_Asset_Acct_ID |
| `A_Asset_Addition_ID` | numeric | 10 | Asset Addition |
| `A_Asset_CreateDate` | timestamp |  | Create Date |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Asset_Retirement_ID` | numeric | 10 | Asset Retirement |
| `A_Asset_RevalDate` | timestamp |  | Revaluation Date |
| `A_Depreciation_Acct` | numeric | 10 | Depreciation Account |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | A_Depreciation_Table_Header_ID |
| `A_Disposal_Loss_Acct` | numeric | 10 | Disposal Loss Acct |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Disposal Revenue Acct |
| `A_Parent_Asset_ID` | numeric | 10 | Parent Asset |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `A_Salvage_Value` | numeric |  | Asset Salvage Value |
| `A_Split_Percent` | numeric |  | Split Percent |
| `AssetDepreciationDate` | timestamp |  | Asset Depreciation Date |
| `AssetDisposalDate` | timestamp |  | Asset Disposal Date |
| `AssetMarketValueAmt` | numeric |  | Market value Amount |
| `AssetServiceDate` | timestamp |  | In Service Date |
| `AssetValueAmt` | numeric |  | Asset value |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Location_ID` | numeric | 10 | Address |
| `C_ValidCombination_ID` | numeric | 10 | Combination |
| `ChangeAmt` | numeric |  | Change Amt |
| `ChangeDate` | timestamp |  | Change Date |
| `ChangeType` | varchar |  | Change Type (`ADD` addition, `BAL` balance, `CRT` create, `DEP` depreciation, `DIS` disposal, `EXP` expense, `FOR` forecast, `IMP` import, `RVL` revaluation, `SET` setup, `SPL` split, `TRN` transfer, `UPD` update, `USE` usage) |
| `DateAcct` | timestamp |  | Account Date |
| `IsDepreciated` | char | 1 | Depreciate |
| `IsDisposed` | char | 1 | Disposed |
| `IsFullyDepreciated` | char | 1 | Fully depreciated |
| `IsInPosession` | char | 1 | In Possession |
| `IsOwned` | char | 1 | Owned |
| `LifeUseUnits` | numeric | 10 | Life use |
| `Lot` | varchar |  | Lot No |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `SerNo` | varchar |  | Serial No |
| `UseLifeMonths` | numeric | 10 | Usable Life - Months |
| `UseLifeYears` | numeric |  | Usable Life - Years |
| `UseUnits` | numeric | 10 | Use units |
| `VersionNo` | varchar |  | Version No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | matches A_Asset_Acct_ID |
| `A_Asset_Addition_ID` | [`A_Asset_Addition`](#a_asset_addition) | matches A_Asset_Addition_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_Asset_Retirement_ID` | [`A_Asset_Retirement`](#a_asset_retirement) | matches A_Asset_Retirement_ID |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | matches A_Depreciation_Table_Header_ID |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Parent_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_ValidCombination_ID` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## A_Asset_Disposed

Asset disposals

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Disposed_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Disposed_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumulated_Depr` | numeric |  | Accumulated Depreciation |
| `A_Accumulated_Depr_Delta` | numeric |  | Accumulated Depreciation (delta) |
| `A_Asset_Cost` | numeric |  | Asset Cost |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Asset_Status` | varchar |  | Asset Status |
| `A_Disposal_Amt` | numeric |  | From Amount |
| `A_Disposed_Date` | timestamp |  | Disposed Date |
| `A_Disposed_Method` | varchar |  | Disposed Method |
| `A_Disposed_Reason` | varchar |  | Disposed Reason |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `Expense` | numeric |  | Expense |
| `IsApproved` | char | 1 | Approved |
| `IsDisposed` | char | 1 | Disposed |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |

## A_Asset_Retirement

Old asset retirement records

**Primary key:** `A_Asset_Retirement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Retirement_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `AssetMarketValueAmt` | numeric |  | Market value Amount |
| `AssetValueAmt` | numeric |  | Asset value |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |

## A_Asset_Transfer

Asset account transfers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Transfer_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Transfer_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Accumulated Depreciation Account |
| `A_Accumulated_Depr_F` | numeric |  | Accumulated Depreciation (fiscal) |
| `A_Asset_Acct` | numeric | 10 | Asset Acct |
| `A_Asset_Acct_ID` | numeric | 10 | A_Asset_Acct_ID |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_CapvsExp` | varchar |  | Capital/Expense |
| `A_Depreciation_Acct` | numeric | 10 | Depreciation Account |
| `A_Disposal_Loss_Acct` | numeric | 10 | Disposal Loss Acct |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Disposal Revenue Acct |
| `A_Split_Percent` | numeric |  | Split Percent |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | matches A_Asset_Acct_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |

## A_Asset_Split

Asset splits

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Split_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Split_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_Acct_ID` | numeric | 10 | A_Asset_Acct_ID |
| `A_Asset_Cost` | numeric |  | Asset Cost |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Depreciation_Workfile_ID` | numeric | 10 | A_Depreciation_Workfile_ID |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | matches A_Asset_Acct_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_Depreciation_Workfile_ID` | [`A_Depreciation_Workfile`](#a_depreciation_workfile) | matches A_Depreciation_Workfile_ID |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |

## A_Asset_Reval

Asset revaluations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Reval_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Reval_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumulated_Depr` | numeric |  | Accumulated Depreciation |
| `A_Asset_Cost` | numeric |  | Asset Cost |
| `A_Asset_ID` | numeric | 10 | Asset |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |

## A_Asset_Reval_Entry

Revaluation entries

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Reval_Entry_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Reval_Entry_ID` | numeric | 10 | Record number (primary key) |
| `A_Effective_Date` | timestamp |  | Effective date |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |
| `GL_Category_ID` | [`GL_Category`](09-muhasebe.md#gl_category) | matches GL_Category_ID |

## A_Asset_Reval_Index

Revaluation indexes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Reval_Index_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Reval_Index_ID` | numeric | 10 | Record number (primary key) |
| `A_Effective_Date` | timestamp |  | Effective date |

## A_Asset_Delivery

Deliveries of an asset to customers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Delivery_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Delivery_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_Asset_ID` | numeric | 10 | Asset |
| `DeliveryConfirmation` | varchar |  | Delivery Confirmation |
| `Description` | varchar |  | Description |
| `EMail` | varchar |  | EMail Address |
| `Lot` | varchar |  | Lot No |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `MovementDate` | timestamp |  | Movement Date |
| `Remote_Addr` | varchar |  | Remote Addr |
| `Remote_Host` | varchar |  | Remote Host |
| `SerNo` | varchar |  | Serial No |
| `URL` | varchar |  | URL |
| `VersionNo` | varchar |  | Version No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |

## A_Asset_Product

Product components of an asset

**Primary key:** `A_Asset_Product_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Product_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `Description` | varchar |  | Description |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## A_Asset_Use

Asset use records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Use_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Use_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Description` | varchar |  | Description |
| `UseUnits` | numeric | 10 | Use units |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |

## A_Asset_Info_Fin

Financing details of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Info_Fin_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Info_Fin_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Contract_Date` | timestamp |  | Contract Date |
| `A_Monthly_Payment` | numeric |  | Asset Monthly Payment |
| `A_Purchase_Price` | numeric |  | PO Price |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Processed` | char | 1 | Processed |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |

## A_Asset_Info_Ins

Insurance details of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Info_Ins_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Info_Ins_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Ins_Premium` | numeric |  | Asset Insurance Premium |
| `A_Ins_Value` | numeric |  | Asset Insurance Value |
| `A_Insurance_Co` | varchar |  | Insurance Company |
| `A_Policy_No` | varchar |  | Asset Policy No |
| `A_Renewal_Date` | timestamp |  | Asset Renewal Date |
| `Text` | varchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |

## A_Asset_Info_Lic

Licence details of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Info_Lic_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Info_Lic_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_License_Fee` | numeric |  | Asset License Fee |
| `A_License_No` | varchar |  | Asset License No |
| `A_Renewal_Date` | timestamp |  | Asset Renewal Date |
| `A_State` | varchar |  | Account State |
| `Processed` | char | 1 | Processed |
| `Text` | varchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |

## A_Asset_Info_Oth

Other details of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Info_Oth_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Info_Oth_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Text` | varchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |

## A_Asset_Info_Tax

Tax details of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Asset_Info_Tax_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Asset_Info_Tax_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_State` | varchar |  | Account State |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |

## A_Depreciation

Depreciation methods

**Primary key:** `A_Depreciation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_ID` | numeric | 10 | Record number (primary key) |
| `DepreciationType` | varchar |  | Depreciation Type |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |
| `Text` | varchar |  | Description |

## A_Depreciation_Method

Depreciation calculation rules

**Primary key:** `A_Depreciation_Method_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Method_ID` | numeric | 10 | Record number (primary key) |
| `DepreciationType` | varchar |  | Depreciation Type |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |
| `Text` | varchar |  | Description |

## A_Depreciation_Convention

Depreciation conventions

**Primary key:** `A_Depreciation_Convention_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Convention_ID` | numeric | 10 | Record number (primary key) |
| `ConventionType` | varchar |  | Convention Type |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |
| `TextMsg` | varchar |  | Text Message |

## A_Depreciation_Build

Depreciation build records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Build_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Build_ID` | numeric | 10 | Record number (primary key) |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `PeriodNo` | numeric | 10 | Period No |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |

## A_Depreciation_Workfile

Depreciation status of an asset

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Workfile_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Workfile_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumulated_Depr` | numeric |  | Accumulated Depreciation |
| `A_Accumulated_Depr_F` | numeric |  | Accumulated Depreciation (fiscal) |
| `A_Asset_Cost` | numeric |  | Asset Cost |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Asset_Life_Years` | numeric |  | Life Years |
| `A_Asset_Remaining` | numeric |  | Remaining Amt |
| `A_Asset_Remaining_F` | numeric |  | Remaining Amt (fiscal) |
| `A_Current_Period` | numeric | 10 | Current Period |
| `A_FundingMode_ID` | numeric | 10 | Asset Funding Mode |
| `A_Life_Period` | numeric | 10 | Life Periods |
| `A_QTY_Current` | numeric |  | Current Quantity |
| `A_Salvage_Value` | numeric |  | Asset Salvage Value |
| `A_Tip_Finantare` | varchar |  | Financing Type |
| `AssetDepreciationDate` | timestamp |  | Asset Depreciation Date |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `IsDepreciated` | char | 1 | Depreciate |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `UseLifeMonths` | numeric | 10 | Usable Life - Months |
| `UseLifeMonths_F` | numeric | 10 | Use Life - Months (fiscal) |
| `UseLifeYears` | numeric |  | Usable Life - Years |
| `UseLifeYears_F` | numeric |  | Use Life - Years (fiscal) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_FundingMode_ID` | [`A_FundingMode`](#a_fundingmode) | matches A_FundingMode_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |

## A_Depreciation_Exp

Depreciation schedule lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Exp_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Exp_ID` | numeric | 10 | Record number (primary key) |
| `A_Accumulated_Depr` | numeric |  | Accumulated Depreciation |
| `A_Accumulated_Depr_Delta` | numeric |  | Accumulated Depreciation (delta) |
| `A_Accumulated_Depr_F` | numeric |  | Accumulated Depreciation (fiscal) |
| `A_Asset_Addition_ID` | numeric | 10 | Asset Addition |
| `A_Asset_Cost` | numeric |  | Asset Cost |
| `A_Asset_Disposed_ID` | numeric | 10 | Asset Retirement |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_Asset_Remaining` | numeric |  | Remaining Amt |
| `A_Asset_Remaining_F` | numeric |  | Remaining Amt (fiscal) |
| `A_Depreciation_Entry_ID` | numeric | 10 | Depreciation Entry |
| `A_Entry_Type` | varchar |  | Posting Type |
| `A_Period` | numeric | 10 | Asset Period |
| `CR_Account_ID` | numeric | 10 | Account (credit) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `DR_Account_ID` | numeric | 10 | Account (debit) |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `Expense` | numeric |  | Expense |
| `Expense_F` | numeric |  | Expense (fiscal) |
| `Help` | varchar |  | Comment/Help |
| `IsDepreciated` | char | 1 | Depreciate |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `UseLifeMonths` | numeric | 10 | Usable Life - Months |
| `UseLifeMonths_F` | numeric | 10 | Use Life - Months (fiscal) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Addition_ID` | [`A_Asset_Addition`](#a_asset_addition) | matches A_Asset_Addition_ID |
| `A_Asset_Disposed_ID` | [`A_Asset_Disposed`](#a_asset_disposed) | matches A_Asset_Disposed_ID |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | matches A_Asset_ID |
| `A_Depreciation_Entry_ID` | [`A_Depreciation_Entry`](#a_depreciation_entry) | matches A_Depreciation_Entry_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |

## A_Depreciation_Entry

Depreciation entries

**Primary key:** `A_Depreciation_Entry_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Entry_ID` | numeric | 10 | Record number (primary key) |
| `A_Entry_Type` | varchar |  | Posting Type |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Period_ID` | numeric | 10 | Period |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |

## A_Depreciation_Forecast

Depreciation forecasts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Forecast_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Forecast_ID` | numeric | 10 | Record number (primary key) |
| `DateDoc` | timestamp |  | Document Date |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |

## A_Depreciation_Table_Header

Depreciation rate tables

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Table_Header_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Table_Header_ID` | numeric | 10 | Record number (primary key) |
| `A_Table_Rate_Type` | varchar |  | Type |
| `Description` | varchar |  | Description |
| `Processed` | char | 1 | Processed |

## A_Depreciation_Table_Detail

Lines of a depreciation rate table

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `A_Depreciation_Table_Detail_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_Depreciation_Table_Detail_ID` | numeric | 10 | Record number (primary key) |
| `A_Depreciation_Rate` | numeric |  | Ratio |
| `A_Period` | numeric | 10 | Asset Period |
| `A_Table_Rate_Type` | varchar |  | Type |
| `Processed` | char | 1 | Processed |

## A_FundingMode

Funding modes

**Primary key:** `A_FundingMode_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_FundingMode_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## A_FundingMode_Acct

Ledger accounts of a funding mode

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `A_FundingMode_ID` | numeric | 10 | Asset Funding Mode |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_FundingMode_ID` | [`A_FundingMode`](#a_fundingmode) | matches A_FundingMode_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
