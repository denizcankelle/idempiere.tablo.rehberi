# Stock and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/04-stok.md) · 27 tables

| Table | Description |
|---|---|
| [`M_Warehouse`](#m_warehouse) | Warehouses |
| [`M_Warehouse_Acct`](#m_warehouse_acct) | Ledger accounts of a warehouse |
| [`M_Locator`](#m_locator) | Warehouse locators |
| [`M_LocatorType`](#m_locatortype) | Locator types |
| [`M_StorageOnHand`](#m_storageonhand) | Stock on hand |
| [`M_StorageReservation`](#m_storagereservation) | Reserved and ordered stock |
| [`M_StorageReservationLog`](#m_storagereservationlog) | Changes to reserved stock |
| [`M_Transaction`](#m_transaction) | Stock movements |
| [`M_TransactionAllocation`](#m_transactionallocation) | Matching of in and out movements |
| [`M_Inventory`](#m_inventory) | Stock counts and internal use |
| [`M_InventoryLine`](#m_inventoryline) | Stock count lines |
| [`M_InventoryLineMA`](#m_inventorylinema) | Lot breakdown of a count line |
| [`M_Movement`](#m_movement) | Inventory moves |
| [`M_MovementLine`](#m_movementline) | Inventory move lines |
| [`M_MovementLineMA`](#m_movementlinema) | Lot breakdown of a move line |
| [`M_MovementConfirm`](#m_movementconfirm) | Move confirmations |
| [`M_MovementLineConfirm`](#m_movementlineconfirm) | Move confirmation lines |
| [`M_Replenish`](#m_replenish) | Replenishment rules (minimum, maximum stock) |
| [`M_PerpetualInv`](#m_perpetualinv) | Perpetual inventory plans |
| [`DD_Order`](#dd_order) | Distribution orders |
| [`DD_OrderLine`](#dd_orderline) | Distribution order lines |
| [`DD_NetworkDistribution`](#dd_networkdistribution) | Distribution networks |
| [`DD_NetworkDistributionLine`](#dd_networkdistributionline) | Lines of a distribution network |
| [`M_DistributionList`](#m_distributionlist) | Distribution lists |
| [`M_DistributionListLine`](#m_distributionlistline) | Lines of a distribution list |
| [`M_DistributionRun`](#m_distributionrun) | Distribution runs |
| [`M_DistributionRunLine`](#m_distributionrunline) | Lines of a distribution run |

## M_Warehouse

Warehouses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Warehouse_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Warehouse_ID` | numeric | 10 | Record number (primary key) |
| `C_Location_ID` | numeric | 10 | Address |
| `Description` | varchar |  | Description |
| `IsDisallowNegativeInv` | char | 1 | Disallow Negative Inventory |
| `IsInTransit` | char | 1 | In Transit |
| `M_WarehouseSource_ID` | numeric | 10 | Source Warehouse |
| `Name` | varchar |  | Name |
| `Separator` | varchar |  | Element Separator |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |

## M_Warehouse_Acct

Ledger accounts of a warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `W_Differences_Acct` | numeric | 10 | Warehouse Differences |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `W_Differences_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## M_Locator

Warehouse locators

**Primary key:** `M_Locator_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Locator_ID` | numeric | 10 | Record number (primary key) |
| `IsDefault` | char | 1 | Default |
| `M_LocatorType_ID` | numeric | 10 | Locator Type |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `PriorityNo` | numeric | 10 | Relative Priority |
| `Value` | varchar |  | Search Key |
| `X` | varchar |  | Aisle (X) |
| `Y` | varchar |  | Bin (Y) |
| `Z` | varchar |  | Level (Z) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_LocatorType_ID` | [`M_LocatorType`](#m_locatortype) | matches M_LocatorType_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## M_LocatorType

Locator types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_LocatorType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_LocatorType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## M_StorageOnHand

Stock on hand

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateLastInventory` | timestamp |  | Date Last Inventory Count |
| `DateMaterialPolicy` | timestamp |  | Date  Material Policy |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `QtyOnHand` | numeric |  | On Hand Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_StorageReservation

Reserved and ordered stock

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateLastInventory` | timestamp |  | Date Last Inventory Count |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## M_StorageReservationLog

Changes to reserved stock

**Primary key:** `M_StorageReservationLog_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_StorageReservationLog_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `DeltaQty` | numeric |  | Delta Quantity |
| `DocumentNo` | varchar |  | Document No |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `LineNo` | numeric | 10 | Line |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `NewQty` | numeric |  | New Current Quantity |
| `OldQty` | numeric |  | Old Current Quantity |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## M_Transaction

Stock movements

**Primary key:** `M_Transaction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Transaction_ID` | numeric | 10 | Record number (primary key) |
| `C_ProjectIssue_ID` | numeric | 10 | Project Issue |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_MovementLine_ID` | numeric | 10 | Move Line |
| `M_Product_ID` | numeric | 10 | Product |
| `M_ProductionLine_ID` | numeric | 10 | Production Line |
| `MovementDate` | timestamp |  | Movement Date |
| `MovementQty` | numeric |  | Movement Quantity |
| `MovementType` | varchar |  | Movement Type (`C+` customer returns, `C-` customer shipment, `I+` inventory in, `I-` inventory out, `M+` movement to, `M-` movement from, `P+` production +, `P-` production -, `V+` vendor receipts, `V-` vendor returns, `W+` work order +, `W-` work order -) |
| `PP_Cost_Collector_ID` | numeric | 10 | Manufacturing Cost Collector |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](13-proje.md#c_projectissue) | matches C_ProjectIssue_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | matches M_InventoryLine_ID |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | matches M_MovementLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | matches M_ProductionLine_ID |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | matches PP_Cost_Collector_ID |

## M_TransactionAllocation

Matching of in and out movements

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IsAllocated` | char | 1 | Allocated |
| `IsManual` | char | 1 | Manual |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `M_Product_ID` | numeric | 10 | Product |
| `M_ProductionLine_ID` | numeric | 10 | Production Line |
| `M_Transaction_ID` | numeric | 10 | Inventory Transaction |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | matches M_InventoryLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | matches M_ProductionLine_ID |
| `M_Transaction_ID` | [`M_Transaction`](#m_transaction) | matches M_Transaction_ID |

## M_Inventory

Stock counts and internal use

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Inventory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Inventory_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Project_ID` | numeric | 10 | Project |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `M_PerpetualInv_ID` | numeric | 10 | Perpetual Inventory |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `MovementDate` | timestamp |  | Movement Date |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_PerpetualInv_ID` | [`M_PerpetualInv`](#m_perpetualinv) | matches M_PerpetualInv_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## M_InventoryLine

Stock count lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_InventoryLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_InventoryLine_ID` | numeric | 10 | Record number (primary key) |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CurrentCostPrice` | numeric |  | Current Cost Price |
| `Description` | varchar |  | Description |
| `InventoryType` | varchar |  | Inventory Type (`C` charge account, `D` inventory difference) |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Inventory_ID` | numeric | 10 | Phys.Inventory |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `NewCostPrice` | numeric |  | New Cost Price |
| `Processed` | char | 1 | Processed |
| `QtyBook` | numeric |  | Quantity book |
| `QtyCount` | numeric |  | Quantity count |
| `QtyEntered` | numeric |  | Quantity |
| `QtyInternalUse` | numeric |  | Internal Use Qty |
| `ReversalLine_ID` | numeric | 10 | Reversal Line |
| `UPC` | varchar |  | UPC/EAN |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Inventory_ID` | [`M_Inventory`](#m_inventory) | matches M_Inventory_ID |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_InventoryLineMA

Lot breakdown of a count line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Date  Material Policy |
| `IsAutoGenerated` | char | 1 | Auto Generated |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `MovementQty` | numeric |  | Movement Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | matches M_InventoryLine_ID |

## M_Movement

Inventory moves

**Primary key:** `M_Movement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Movement_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CreateFrom` | varchar |  | Create lines from |
| `DD_Order_ID` | numeric | 10 | Distribution Order |
| `DateReceived` | timestamp |  | Date Received |
| `DeliveryRule` | varchar |  | Delivery Rule (`A` availability, `F` force, `L` complete line, `M` manual, `O` complete order, `R` after payment) |
| `DeliveryViaRule` | varchar |  | Delivery Via (`D` delivery, `P` pickup, `S` shipper) |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `FreightAmt` | numeric |  | Freight Amount |
| `FreightCostRule` | varchar |  | Freight Cost Rule (`C` calculated, `F` fix price, `I` freight included, `L` line, `U` customer account) |
| `IsApproved` | char | 1 | Approved |
| `IsInTransit` | char | 1 | In Transit |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_WarehouseTo_ID` | numeric | 10 | Warehouse To |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `MovementDate` | timestamp |  | Movement Date |
| `POReference` | varchar |  | Order Reference |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `DD_Order_ID` | [`DD_Order`](#dd_order) | matches DD_Order_ID |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | matches M_Shipper_ID |
| `M_WarehouseTo_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## M_MovementLine

Inventory move lines

**Primary key:** `M_MovementLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_MovementLine_ID` | numeric | 10 | Record number (primary key) |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ConfirmedQty` | numeric |  | Confirmed Quantity |
| `DD_OrderLine_ID` | numeric | 10 | Distribution Order Line |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstanceTo_ID` | numeric | 10 | Attribute Set Instance To |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_LocatorTo_ID` | numeric | 10 | Locator To |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Movement_ID` | numeric | 10 | Inventory Move |
| `M_Product_ID` | numeric | 10 | Product |
| `MovementQty` | numeric |  | Movement Quantity |
| `Processed` | char | 1 | Processed |
| `QtyEntered` | numeric |  | Quantity |
| `ReversalLine_ID` | numeric | 10 | Reversal Line |
| `ScrappedQty` | numeric |  | Scrapped Quantity |
| `TargetQty` | numeric |  | Target Quantity |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `DD_OrderLine_ID` | [`DD_OrderLine`](#dd_orderline) | matches DD_OrderLine_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Movement_ID` | [`M_Movement`](#m_movement) | matches M_Movement_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_MovementLineMA

Lot breakdown of a move line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Date  Material Policy |
| `IsAutoGenerated` | char | 1 | Auto Generated |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_MovementLine_ID` | numeric | 10 | Move Line |
| `MovementQty` | numeric |  | Movement Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | matches M_MovementLine_ID |

## M_MovementConfirm

Move confirmations

**Primary key:** `M_MovementConfirm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_MovementConfirm_ID` | numeric | 10 | Record number (primary key) |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `M_Inventory_ID` | numeric | 10 | Phys.Inventory |
| `M_Movement_ID` | numeric | 10 | Inventory Move |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Inventory_ID` | [`M_Inventory`](#m_inventory) | matches M_Inventory_ID |
| `M_Movement_ID` | [`M_Movement`](#m_movement) | matches M_Movement_ID |

## M_MovementLineConfirm

Move confirmation lines

**Primary key:** `M_MovementLineConfirm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_MovementLineConfirm_ID` | numeric | 10 | Record number (primary key) |
| `ConfirmedQty` | numeric |  | Confirmed Quantity |
| `Description` | varchar |  | Description |
| `DifferenceQty` | numeric |  | Difference |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `M_MovementConfirm_ID` | numeric | 10 | Move Confirm |
| `M_MovementLine_ID` | numeric | 10 | Move Line |
| `Processed` | char | 1 | Processed |
| `ScrappedQty` | numeric |  | Scrapped Quantity |
| `TargetQty` | numeric |  | Target Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | matches M_InventoryLine_ID |
| `M_MovementConfirm_ID` | [`M_MovementConfirm`](#m_movementconfirm) | matches M_MovementConfirm_ID |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | matches M_MovementLine_ID |

## M_Replenish

Replenishment rules (minimum, maximum stock)

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Level_Max` | numeric |  | Maximum Level |
| `Level_Min` | numeric |  | Minimum Level |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_WarehouseSource_ID` | numeric | 10 | Source Warehouse |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `QtyBatchSize` | numeric |  | Qty Batch Size |
| `ReplenishType` | varchar |  | Replenish Type (`0` manual, `1` reorder below minimum level, `2` maintain maximum level, `9` custom) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_WarehouseSource_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## M_PerpetualInv

Perpetual inventory plans

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_PerpetualInv_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PerpetualInv_ID` | numeric | 10 | Record number (primary key) |
| `DateLastRun` | timestamp |  | Date Last Run |
| `DateNextRun` | timestamp |  | Date Next Run |
| `Description` | varchar |  | Description |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## DD_Order

Distribution orders

**Primary key:** `DD_Order_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DD_Order_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CreateConfirm` | varchar |  | Create Confirm |
| `CreateFrom` | varchar |  | Create lines from |
| `CreatePackage` | varchar |  | Create Package |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePrinted` | timestamp |  | Date Printed |
| `DatePromised` | timestamp |  | Date Promised |
| `DateReceived` | timestamp |  | Date Received |
| `DeliveryRule` | varchar |  | Delivery Rule (`A` availability, `F` force, `L` complete line, `M` manual, `O` complete order, `R` after payment) |
| `DeliveryViaRule` | varchar |  | Delivery Via (`D` delivery, `P` pickup, `S` shipper) |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `FreightAmt` | numeric |  | Freight Amount |
| `FreightCostRule` | varchar |  | Freight Cost Rule (`C` calculated, `F` fix price, `I` freight included, `L` line, `U` customer account) |
| `GenerateTo` | varchar |  | Generate To |
| `IsApproved` | char | 1 | Approved |
| `IsDelivered` | char | 1 | Delivered |
| `IsDropShip` | char | 1 | Drop Shipment |
| `IsInDispute` | char | 1 | In Dispute |
| `IsInTransit` | char | 1 | In Transit |
| `IsPrinted` | char | 1 | Printed |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsSelected` | char | 1 | Selected |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `NoPackages` | numeric | 10 | No Packages |
| `POReference` | varchar |  | Order Reference |
| `PickDate` | timestamp |  | Pick Date |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Ref_Order_ID` | numeric | 10 | Referenced Order |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `SendEMail` | char | 1 | Send EMail |
| `ShipDate` | timestamp |  | Ship Date |
| `TrackingNo` | varchar |  | Tracking No |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | matches M_Shipper_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `Ref_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## DD_OrderLine

Distribution order lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `DD_OrderLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DD_OrderLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_Project_ID` | numeric | 10 | Project |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ConfirmedQty` | numeric |  | Confirmed Quantity |
| `DD_Order_ID` | numeric | 10 | Distribution Order |
| `DateDelivered` | timestamp |  | Date Delivered |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePromised` | timestamp |  | Date Promised |
| `Description` | varchar |  | Description |
| `FreightAmt` | numeric |  | Freight Amount |
| `IsDescription` | char | 1 | Description Only |
| `IsInvoiced` | char | 1 | Invoiced |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `M_AttributeSetInstanceTo_ID` | numeric | 10 | Attribute Set Instance To |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_LocatorTo_ID` | numeric | 10 | Locator To |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `PickedQty` | numeric |  | Picked Quantity |
| `Processed` | char | 1 | Processed |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyEntered` | numeric |  | Quantity |
| `QtyOrdered` | numeric |  | Ordered Quantity |
| `QtyReserved` | numeric |  | Reserved Quantity |
| `ScrappedQty` | numeric |  | Scrapped Quantity |
| `TargetQty` | numeric |  | Target Quantity |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `DD_Order_ID` | [`DD_Order`](#dd_order) | matches DD_Order_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_LocatorTo_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | matches M_Shipper_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## DD_NetworkDistribution

Distribution networks

**Primary key:** `DD_NetworkDistribution_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DD_NetworkDistribution_ID` | numeric | 10 | Record number (primary key) |
| `CopyFrom` | varchar |  | Copy From |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `Help` | varchar |  | Comment/Help |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `Name` | varchar |  | Name |
| `Revision` | varchar |  | Revision |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | matches M_ChangeNotice_ID |

## DD_NetworkDistributionLine

Lines of a distribution network

**Primary key:** `DD_NetworkDistributionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DD_NetworkDistributionLine_ID` | numeric | 10 | Record number (primary key) |
| `DD_NetworkDistribution_ID` | numeric | 10 | Network Distribution |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_WarehouseSource_ID` | numeric | 10 | Source Warehouse |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Percent` | numeric |  | Percent |
| `PriorityNo` | numeric | 10 | Relative Priority |
| `TransfertTime` | numeric |  | Transfer Time |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DD_NetworkDistribution_ID` | [`DD_NetworkDistribution`](#dd_networkdistribution) | matches DD_NetworkDistribution_ID |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | matches M_Shipper_ID |
| `M_WarehouseSource_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | matches M_Warehouse_ID |

## M_DistributionList

Distribution lists

**Primary key:** `M_DistributionList_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DistributionList_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `RatioTotal` | numeric |  | Total Ratio |

## M_DistributionListLine

Lines of a distribution list

**Primary key:** `M_DistributionListLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DistributionListLine_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `Description` | varchar |  | Description |
| `M_DistributionList_ID` | numeric | 10 | Distribution List |
| `MinQty` | numeric |  | Minimum Quantity |
| `Ratio` | numeric |  | Ratio |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `M_DistributionList_ID` | [`M_DistributionList`](#m_distributionlist) | matches M_DistributionList_ID |

## M_DistributionRun

Distribution runs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_DistributionRun_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DistributionRun_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |

## M_DistributionRunLine

Lines of a distribution run

**Primary key:** `M_DistributionRunLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DistributionRunLine_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `M_DistributionList_ID` | numeric | 10 | Distribution List |
| `M_DistributionRun_ID` | numeric | 10 | Distribution Run |
| `M_Product_ID` | numeric | 10 | Product |
| `MinQty` | numeric |  | Minimum Quantity |
| `TotalQty` | numeric |  | Total Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_DistributionList_ID` | [`M_DistributionList`](#m_distributionlist) | matches M_DistributionList_ID |
| `M_DistributionRun_ID` | [`M_DistributionRun`](#m_distributionrun) | matches M_DistributionRun_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
