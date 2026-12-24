# Cost

[← Home](../README.md) · [Türkçe](../../moduller/10-maliyet.md) · 6 tables

| Table | Description |
|---|---|
| [`M_Cost`](#m_cost) | Current cost of a product |
| [`M_CostDetail`](#m_costdetail) | Cost details |
| [`M_CostHistory`](#m_costhistory) | Cost change history |
| [`M_CostQueue`](#m_costqueue) | FIFO and LIFO cost queue |
| [`M_CostElement`](#m_costelement) | Cost elements |
| [`M_CostType`](#m_costtype) | Cost types |

## M_Cost

Current cost of a product

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `CumulatedAmt` | numeric |  | Accumulated Amt |
| `CumulatedQty` | numeric |  | Accumulated Qty |
| `CurrentCostPrice` | numeric |  | Current Cost Price |
| `CurrentCostPriceLL` | numeric |  | Current Cost Price Lower Level |
| `CurrentQty` | numeric |  | Current Quantity |
| `Description` | varchar |  | Description |
| `IsCostFrozen` | char | 1 | Cost Frozen |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_CostType_ID` | numeric | 10 | Cost Type |
| `M_Product_ID` | numeric | 10 | Product |
| `Percent` | numeric | 10 | Percent |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | matches M_CostElement_ID |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | matches M_CostType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_CostDetail

Cost details

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_CostDetail_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CostDetail_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `BackDateProcessedOn` | timestamp |  | Back-Date Processed On |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_ProjectIssue_ID` | numeric | 10 | Project Issue |
| `CumulatedAmt` | numeric |  | Accumulated Amt |
| `CumulatedQty` | numeric |  | Accumulated Qty |
| `CurrentCostPrice` | numeric |  | Current Cost Price |
| `CurrentQty` | numeric |  | Current Quantity |
| `DateAcct` | timestamp |  | Account Date |
| `DeltaAmt` | numeric |  | Delta Amount |
| `DeltaQty` | numeric |  | Delta Quantity |
| `Description` | varchar |  | Description |
| `IsBackDate` | char | 1 | Back-Date |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `M_MatchInv_ID` | numeric | 10 | Match Invoice |
| `M_MovementLine_ID` | numeric | 10 | Move Line |
| `M_Product_ID` | numeric | 10 | Product |
| `M_ProductionLine_ID` | numeric | 10 | Production Line |
| `PP_Cost_Collector_ID` | numeric | 10 | Manufacturing Cost Collector |
| `Price` | numeric |  | Price |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](13-proje.md#c_projectissue) | matches C_ProjectIssue_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | matches M_CostElement_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_InventoryLine_ID` | [`M_InventoryLine`](04-stok.md#m_inventoryline) | matches M_InventoryLine_ID |
| `M_MatchInv_ID` | [`M_MatchInv`](06-satinalma.md#m_matchinv) | matches M_MatchInv_ID |
| `M_MovementLine_ID` | [`M_MovementLine`](04-stok.md#m_movementline) | matches M_MovementLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | matches M_ProductionLine_ID |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | matches PP_Cost_Collector_ID |

## M_CostHistory

Cost change history

**Primary key:** `M_CostHistory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CostHistory_ID` | numeric | 10 | Record number (primary key) |
| `BackDateProcessedOn` | timestamp |  | Back-Date Processed On |
| `DateAcct` | timestamp |  | Account Date |
| `IsBackDate` | char | 1 | Back-Date |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostDetail_ID` | numeric | 10 | Cost Detail |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_CostType_ID` | numeric | 10 | Cost Type |
| `M_Product_ID` | numeric | 10 | Product |
| `NewCAmt` | numeric |  | New Accumulated Amt |
| `NewCQty` | numeric |  | New Accumulated Qty |
| `NewCostPrice` | numeric |  | New Cost Price |
| `NewQty` | numeric |  | New Current Quantity |
| `OldCAmt` | numeric |  | Old Accumulated Amt |
| `OldCQty` | numeric |  | Old Accumulated Qty |
| `OldCostPrice` | numeric |  | Old Current Cost Price |
| `OldQty` | numeric |  | Old Current Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostDetail_ID` | [`M_CostDetail`](#m_costdetail) | matches M_CostDetail_ID |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | matches M_CostElement_ID |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | matches M_CostType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_CostQueue

FIFO and LIFO cost queue

**Primary key:** `M_CostQueue_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CostQueue_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `CurrentCostPrice` | numeric |  | Current Cost Price |
| `CurrentQty` | numeric |  | Current Quantity |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_CostType_ID` | numeric | 10 | Cost Type |
| `M_Product_ID` | numeric | 10 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | matches M_CostElement_ID |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | matches M_CostType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_CostElement

Cost elements

**Primary key:** `M_CostElement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CostElement_ID` | numeric | 10 | Record number (primary key) |
| `CostElementType` | varchar |  | Cost Element Type (`B` burden (M.Overhead), `M` material, `O` overhead, `R` resource, `X` outside processing) |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `Description` | varchar |  | Description |
| `IsCalculated` | char | 1 | Calculated |
| `Name` | varchar |  | Name |

## M_CostType

Cost types

**Primary key:** `M_CostType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_CostType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
