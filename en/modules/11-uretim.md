# Manufacturing and Planning

[← Home](../README.md) · [Türkçe](../../moduller/11-uretim.md) · 34 tables

| Table | Description |
|---|---|
| [`M_Production`](#m_production) | Simple productions |
| [`M_ProductionPlan`](#m_productionplan) | Production plan lines |
| [`M_ProductionLine`](#m_productionline) | Material and product lines of a production |
| [`M_ProductionLineMA`](#m_productionlinema) | Lot breakdown of a production line |
| [`PP_Product_BOM`](#pp_product_bom) | Bills of materials |
| [`PP_Product_BOMLine`](#pp_product_bomline) | Bill of materials lines |
| [`PP_Product_Planning`](#pp_product_planning) | Product planning data |
| [`PP_Order`](#pp_order) | Manufacturing orders |
| [`PP_Order_BOM`](#pp_order_bom) | Bill of materials of a manufacturing order |
| [`PP_Order_BOMLine`](#pp_order_bomline) | Materials of a manufacturing order |
| [`PP_Order_Cost`](#pp_order_cost) | Costs of a manufacturing order |
| [`PP_Order_Workflow`](#pp_order_workflow) | Routing of a manufacturing order |
| [`PP_Order_Node`](#pp_order_node) | Operations of a manufacturing order |
| [`PP_Order_NodeNext`](#pp_order_nodenext) | Order of operations |
| [`PP_Order_Node_Product`](#pp_order_node_product) | Products used in an operation |
| [`PP_Order_Node_Asset`](#pp_order_node_asset) | Assets used in an operation |
| [`PP_Cost_Collector`](#pp_cost_collector) | Material and time records of production |
| [`PP_Cost_CollectorMA`](#pp_cost_collectorma) | Lot breakdown of a production record |
| [`PP_MRP`](#pp_mrp) | Material requirements planning records |
| [`PP_WF_Node_Product`](#pp_wf_node_product) | Products of a routing step |
| [`PP_WF_Node_Asset`](#pp_wf_node_asset) | Assets of a routing step |
| [`M_ProductOperation`](#m_productoperation) | Product operations |
| [`M_OperationResource`](#m_operationresource) | Resources of an operation |
| [`M_Forecast`](#m_forecast) | Forecasts |
| [`M_ForecastLine`](#m_forecastline) | Forecast lines |
| [`M_Demand`](#m_demand) | Demands |
| [`M_DemandLine`](#m_demandline) | Demand lines |
| [`M_DemandDetail`](#m_demanddetail) | Sources of a demand line |
| [`M_ChangeNotice`](#m_changenotice) | Change notices |
| [`M_ChangeRequest`](#m_changerequest) | Change requests |
| [`S_Resource`](#s_resource) | Resources (people, machines) |
| [`S_ResourceType`](#s_resourcetype) | Resource types |
| [`S_ResourceAssignment`](#s_resourceassignment) | Resource assignments |
| [`S_ResourceUnAvailable`](#s_resourceunavailable) | Times a resource is unavailable |

## M_Production

Simple productions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Production_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Production_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `CreateFrom` | varchar |  | Create lines from |
| `DatePromised` | timestamp |  | Date Promised |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsComplete` | char | 1 | Complete |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `MovementDate` | timestamp |  | Movement Date |
| `Name` | varchar |  | Name |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `ProductionQty` | numeric |  | Production Quantity |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | matches PP_Product_BOM_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## M_ProductionPlan

Production plan lines

**Primary key:** `M_ProductionPlan_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ProductionPlan_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Production_ID` | numeric | 10 | Production |
| `Processed` | char | 1 | Processed |
| `ProductionQty` | numeric |  | Production Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Production_ID` | [`M_Production`](#m_production) | matches M_Production_ID |

## M_ProductionLine

Material and product lines of a production

**Primary key:** `M_ProductionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ProductionLine_ID` | numeric | 10 | Record number (primary key) |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `Description` | varchar |  | Description |
| `IsEndProduct` | char | 1 | End Product |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_ProductionPlan_ID` | numeric | 10 | Production Plan |
| `M_Production_ID` | numeric | 10 | Production |
| `MovementQty` | numeric |  | Movement Quantity |
| `PlannedQty` | numeric |  | Planned Quantity |
| `Processed` | char | 1 | Processed |
| `QtyUsed` | numeric |  | Quantity Used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_ProductionPlan_ID` | [`M_ProductionPlan`](#m_productionplan) | matches M_ProductionPlan_ID |
| `M_Production_ID` | [`M_Production`](#m_production) | matches M_Production_ID |

## M_ProductionLineMA

Lot breakdown of a production line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Date  Material Policy |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_ProductionLine_ID` | numeric | 10 | Production Line |
| `MovementQty` | numeric |  | Movement Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_ProductionLine_ID` | [`M_ProductionLine`](#m_productionline) | matches M_ProductionLine_ID |

## PP_Product_BOM

Bills of materials

**Primary key:** `PP_Product_BOM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Product_BOM_ID` | numeric | 10 | Record number (primary key) |
| `BOMType` | varchar |  | BOM Type (`A` current active, `C` product configure, `F` future, `K` Make-To-Kit, `M` maintenance, `O` Make-To-Order, `P` previous, `R` repair, `S` previous, spare) |
| `BOMUse` | varchar |  | BOM Use (`A` master, `E` engineering, `M` manufacturing, `P` planning, `Q` quality) |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CopyFrom` | varchar |  | Copy From |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `Revision` | varchar |  | Revision |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## PP_Product_BOMLine

Bill of materials lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Product_BOMLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Product_BOMLine_ID` | numeric | 10 | Record number (primary key) |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ComponentType` | varchar |  | Component Type (`BY` By-Product, `CO` component, `CP` Co-Product, `OP` option, `PH` phantom, `PK` packing, `PL` planning, `TL` tools, `VA` variant) |
| `CostAllocationPerc` | numeric |  | Cost Allocation Percent |
| `Description` | varchar |  | Description |
| `Forecast` | numeric |  | Forecast |
| `Help` | varchar |  | Comment/Help |
| `IsCritical` | char | 1 | Is Critical Component |
| `IsQtyPercentage` | char | 1 | Is Qty Percentage |
| `IssueMethod` | varchar |  | Issue Method (`0` issue, `1` backflush, `2` floor stock) |
| `LeadTimeOffset` | numeric | 10 | Lead Time Offset |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `M_Product_ID` | numeric | 10 | Product |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `QtyBOM` | numeric |  | Quantity |
| `QtyBatch` | numeric |  | Quantity in % |
| `Scrap` | numeric |  | Scrap % |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | matches PP_Product_BOM_ID |

## PP_Product_Planning

Product planning data

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Product_Planning_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Product_Planning_ID` | numeric | 10 | Record number (primary key) |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `DD_NetworkDistribution_ID` | numeric | 10 | Network Distribution |
| `DeliveryTime_Promised` | numeric |  | Promised Delivery Time |
| `IsPhantom` | char | 1 | Phantom |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Order_Max` | numeric |  | Maximum Order Qty |
| `Order_Min` | numeric |  | Minimum Order Qty |
| `Order_Pack` | numeric |  | Order Pack Qty |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `Planner_ID` | numeric | 10 | Planner |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SafetyStock` | numeric |  | Safety Stock Qty |
| `TransfertTime` | numeric |  | Transfer Time |
| `WorkingTime` | numeric |  | Working Time |
| `Yield` | numeric | 10 | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `DD_NetworkDistribution_ID` | [`DD_NetworkDistribution`](04-stok.md#dd_networkdistribution) | matches DD_NetworkDistribution_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | matches PP_Product_BOM_ID |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |

## PP_Order

Manufacturing orders

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocTypeTarget_ID` | numeric | 10 | Target Document Type |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_Project_ID` | numeric | 10 | Project |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CopyFrom` | varchar |  | Copy From |
| `DateConfirm` | timestamp |  | Date Confirm |
| `DateDelivered` | timestamp |  | Date Delivered |
| `DateFinish` | timestamp |  | End Date |
| `DateFinishSchedule` | timestamp |  | Date Finish Schedule |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePromised` | timestamp |  | Date Promised |
| `DateStart` | timestamp |  | Start Date |
| `DateStartSchedule` | timestamp |  | Date Start Schedule |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `IsPrinted` | char | 1 | Printed |
| `IsQtyPercentage` | char | 1 | Is Qty Percentage |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsSelected` | char | 1 | Selected |
| `Line` | numeric | 10 | Line No |
| `Lot` | varchar |  | Lot No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `OrderType` | varchar |  | Order Type |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `Planner_ID` | numeric | 10 | Planner |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `QtyBatchSize` | numeric |  | Qty Batch Size |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyEntered` | numeric |  | Quantity |
| `QtyOrdered` | numeric |  | Ordered Quantity |
| `QtyReject` | numeric |  | Qty Reject |
| `QtyReserved` | numeric |  | Reserved Quantity |
| `QtyScrap` | numeric |  | Scrap % |
| `S_Resource_ID` | numeric | 10 | Resource |
| `ScheduleType` | varchar |  | Schedule Type |
| `SerNo` | varchar |  | Serial No |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `Yield` | numeric |  | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | matches PP_Product_BOM_ID |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## PP_Order_BOM

Bill of materials of a manufacturing order

**Primary key:** `PP_Order_BOM_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_BOM_ID` | numeric | 10 | Record number (primary key) |
| `BOMType` | varchar |  | BOM Type (`A` current active, `C` product configure, `F` future, `K` Make-To-Kit, `M` maintenance, `O` Make-To-Order, `P` previous, `R` repair, `S` previous, spare) |
| `BOMUse` | varchar |  | BOM Use (`A` master, `E` engineering, `M` manufacturing, `P` planning, `Q` quality) |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CopyFrom` | varchar |  | Copy From |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `Help` | varchar |  | Comment/Help |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `Revision` | varchar |  | Revision |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |

## PP_Order_BOMLine

Materials of a manufacturing order

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_BOMLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_BOMLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ComponentType` | varchar |  | Component Type (`BY` By-Product, `CO` component, `CP` Co-Product, `OP` option, `PH` phantom, `PK` packing, `PL` planning, `TL` tools, `VA` variant) |
| `CostAllocationPerc` | numeric |  | Cost Allocation Percent |
| `DateDelivered` | timestamp |  | Date Delivered |
| `Description` | varchar |  | Description |
| `Forecast` | numeric |  | Forecast |
| `Help` | varchar |  | Comment/Help |
| `IsCritical` | char | 1 | Is Critical Component |
| `IsQtyPercentage` | char | 1 | Is Qty Percentage |
| `IssueMethod` | varchar |  | Issue Method (`0` issue, `1` backflush, `2` floor stock) |
| `LeadTimeOffset` | numeric | 10 | Lead Time Offset |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `PP_Order_BOM_ID` | numeric | 10 | Manufacturing Order BOM |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `QtyBOM` | numeric |  | Quantity |
| `QtyBatch` | numeric |  | Quantity in % |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyEntered` | numeric |  | Quantity |
| `QtyReject` | numeric |  | Qty Reject |
| `QtyRequiered` | numeric |  | Qty Required |
| `QtyReserved` | numeric |  | Reserved Quantity |
| `QtyScrap` | numeric |  | Scrap % |
| `Scrap` | numeric |  | Scrap % |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Order_BOM_ID` | [`PP_Order_BOM`](#pp_order_bom) | matches PP_Order_BOM_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |

## PP_Order_Cost

Costs of a manufacturing order

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_Cost_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_Cost_ID` | numeric | 10 | Record number (primary key) |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `CumulatedAmt` | numeric |  | Accumulated Amt |
| `CumulatedQty` | numeric |  | Accumulated Qty |
| `CurrentCostPrice` | numeric |  | Current Cost Price |
| `CurrentCostPriceLL` | numeric |  | Current Cost Price Lower Level |
| `CurrentQty` | numeric |  | Current Quantity |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_CostType_ID` | numeric | 10 | Cost Type |
| `M_Product_ID` | numeric | 10 | Product |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | matches M_CostElement_ID |
| `M_CostType_ID` | [`M_CostType`](10-maliyet.md#m_costtype) | matches M_CostType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |

## PP_Order_Workflow

Routing of a manufacturing order

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_Workflow_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_Workflow_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_WorkflowProcessor_ID` | numeric | 10 | Workflow Processor |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Author` | varchar |  | Author |
| `Cost` | numeric |  | Cost |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `Duration` | numeric | 10 | Duration |
| `DurationUnit` | varchar |  | Duration Unit |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsDefault` | char | 1 | Default |
| `Limit` | numeric | 10 | Duration Limit |
| `MovingTime` | numeric | 10 | Moving Time |
| `Name` | varchar |  | Name |
| `OverlapUnits` | numeric |  | Overlap Units |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Node_ID` | numeric | 10 | Manufacturing Order Activity |
| `Priority` | numeric | 10 | Priority |
| `ProcessType` | varchar |  | Process Type |
| `PublishStatus` | varchar |  | Publication Status (`R` released, `T` test, `U` under revision, `V` void) |
| `QtyBatchSize` | numeric |  | Qty Batch Size |
| `QueuingTime` | numeric | 10 | Queuing Time |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SetupTime` | numeric | 10 | Setup Time |
| `UnitsCycles` | numeric |  | Units by Cycles |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |
| `Version` | numeric | 10 | Version |
| `WaitingTime` | numeric | 10 | Waiting Time |
| `WorkflowType` | varchar |  | Workflow Type |
| `WorkingTime` | numeric | 10 | Working Time |
| `Yield` | numeric | 10 | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](18-sozluk.md#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_WorkflowProcessor_ID` | [`AD_WorkflowProcessor`](18-sozluk.md#ad_workflowprocessor) | matches AD_WorkflowProcessor_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |

## PP_Order_Node

Operations of a manufacturing order

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_Node_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_Node_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_Image_ID` | numeric | 10 | Image |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Task_ID` | numeric | 10 | OS Task |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_Window_ID` | numeric | 10 | Window |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Action` | varchar |  | Action |
| `AttributeName` | varchar |  | Attribute Name |
| `AttributeValue` | varchar |  | Attribute Value |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Cost` | numeric |  | Cost |
| `DateFinish` | timestamp |  | End Date |
| `DateFinishSchedule` | timestamp |  | Date Finish Schedule |
| `DateStart` | timestamp |  | Start Date |
| `DateStartSchedule` | timestamp |  | Date Start Schedule |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `Duration` | numeric | 10 | Duration |
| `DurationReal` | numeric | 10 | Duration Real |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsMilestone` | char | 1 | Is Milestone |
| `IsSubcontracting` | char | 1 | Is Subcontracting |
| `Limit` | numeric | 10 | Duration Limit |
| `MovingTime` | numeric | 10 | Moving Time |
| `Name` | varchar |  | Name |
| `OverlapUnits` | numeric | 10 | Overlap Units |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Workflow_ID` | numeric | 10 | Manufacturing Order Workflow |
| `Priority` | numeric | 10 | Priority |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyReject` | numeric |  | Qty Reject |
| `QtyRequiered` | numeric |  | Qty Required |
| `QtyScrap` | numeric |  | Scrap % |
| `QueuingTime` | numeric | 10 | Queuing Time |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SetupTime` | numeric | 10 | Setup Time |
| `SetupTimeReal` | numeric | 10 | Setup Time Real |
| `UnitsCycles` | numeric | 10 | Units by Cycles |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |
| `WaitingTime` | numeric | 10 | Waiting Time |
| `Workflow_ID` | numeric | 10 | Workflow |
| `WorkingTime` | numeric | 10 | Working Time |
| `XPosition` | numeric | 10 | X Position |
| `YPosition` | numeric | 10 | Y Position |
| `Yield` | numeric | 10 | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | matches AD_Column_ID |
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | matches AD_Form_ID |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | matches AD_Image_ID |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_Task_ID` | [`AD_Task`](18-sozluk.md#ad_task) | matches AD_Task_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](18-sozluk.md#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | matches PP_Order_Workflow_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |
| `Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |

## PP_Order_NodeNext

Order of operations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Order_NodeNext_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_NodeNext_ID` | numeric | 10 | Record number (primary key) |
| `AD_WF_Next_ID` | numeric | 10 | Next Node |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Next_ID` | numeric | 10 | Manufacturing Order Activity Next |
| `PP_Order_Node_ID` | numeric | 10 | Manufacturing Order Activity |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_WF_Next_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Next_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |

## PP_Order_Node_Product

Products used in an operation

**Primary key:** `PP_Order_Node_Product_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_Node_Product_ID` | numeric | 10 | Record number (primary key) |
| `IsSubcontracting` | char | 1 | Is Subcontracting |
| `M_Product_ID` | numeric | 10 | Product |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Node_ID` | numeric | 10 | Manufacturing Order Activity |
| `PP_Order_Workflow_ID` | numeric | 10 | Manufacturing Order Workflow |
| `Qty` | numeric |  | Quantity |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | matches PP_Order_Workflow_ID |

## PP_Order_Node_Asset

Assets used in an operation

**Primary key:** `PP_Order_Node_Asset_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Order_Node_Asset_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Node_ID` | numeric | 10 | Manufacturing Order Activity |
| `PP_Order_Workflow_ID` | numeric | 10 | Manufacturing Order Workflow |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | matches PP_Order_Workflow_ID |

## PP_Cost_Collector

Material and time records of production

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_Cost_Collector_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Cost_Collector_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_DocTypeTarget_ID` | numeric | 10 | Target Document Type |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Project_ID` | numeric | 10 | Project |
| `C_UOM_ID` | numeric | 10 | UOM |
| `CostCollectorType` | varchar |  | Cost Collector Type (`100` material receipt, `110` component issue, `120` usage variance, `130` method change variance, `140` rate variance, `150` mix variance, `160` activity control) |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `DurationReal` | numeric |  | Duration Real |
| `IsSubcontracting` | char | 1 | Is Subcontracting |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `MovementDate` | timestamp |  | Movement Date |
| `MovementQty` | numeric |  | Movement Quantity |
| `PP_Order_BOMLine_ID` | numeric | 10 | Manufacturing Order BOM Line |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `PP_Order_Node_ID` | numeric | 10 | Manufacturing Order Activity |
| `PP_Order_Workflow_ID` | numeric | 10 | Manufacturing Order Workflow |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `QtyReject` | numeric |  | Qty Reject |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `S_Resource_ID` | numeric | 10 | Resource |
| `ScrappedQty` | numeric |  | Scrapped Quantity |
| `SetupTimeReal` | numeric |  | Setup Time Real |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Order_BOMLine_ID` | [`PP_Order_BOMLine`](#pp_order_bomline) | matches PP_Order_BOMLine_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | matches PP_Order_Node_ID |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | matches PP_Order_Workflow_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |
| `User1_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User2_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## PP_Cost_CollectorMA

Lot breakdown of a production record

**Primary key:** `PP_Cost_CollectorMA_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_Cost_CollectorMA_ID` | numeric | 10 | Record number (primary key) |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `MovementQty` | numeric |  | Movement Quantity |
| `PP_Cost_Collector_ID` | numeric | 10 | Manufacturing Cost Collector |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](#pp_cost_collector) | matches PP_Cost_Collector_ID |

## PP_MRP

Material requirements planning records

**Primary key:** `PP_MRP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_MRP_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_Order_ID` | numeric | 10 | Order |
| `DD_OrderLine_ID` | numeric | 10 | Distribution Order Line |
| `DD_Order_ID` | numeric | 10 | Distribution Order |
| `DateConfirm` | timestamp |  | Date Confirm |
| `DateFinishSchedule` | timestamp |  | Date Finish Schedule |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePromised` | timestamp |  | Date Promised |
| `DateSimulation` | timestamp |  | Date Simulation |
| `DateStart` | timestamp |  | Start Date |
| `DateStartSchedule` | timestamp |  | Date Start Schedule |
| `Description` | varchar |  | Description |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `IsAvailable` | char | 1 | Available |
| `M_ForecastLine_ID` | numeric | 10 | Forecast Line |
| `M_Forecast_ID` | numeric | 10 | Forecast |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RequisitionLine_ID` | numeric | 10 | Requisition Line |
| `M_Requisition_ID` | numeric | 10 | Requisition |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `OrderType` | varchar |  | Order Type (`DOO` distribution order, `FCT` forecast, `MOP` manufacturing order, `POO` purchase order, `POR` material requisition, `SOO` sales order, `STK` safety stock) |
| `PP_Order_BOMLine_ID` | numeric | 10 | Manufacturing Order BOM Line |
| `PP_Order_ID` | numeric | 10 | Manufacturing Order |
| `Planner_ID` | numeric | 10 | Planner |
| `Priority` | varchar |  | Priority |
| `Qty` | numeric |  | Quantity |
| `S_Resource_ID` | numeric | 10 | Resource |
| `TypeMRP` | varchar |  | MRP Type (`D` demand, `S` supply) |
| `Value` | varchar |  | Search Key |
| `Version` | numeric |  | Version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `DD_OrderLine_ID` | [`DD_OrderLine`](04-stok.md#dd_orderline) | matches DD_OrderLine_ID |
| `DD_Order_ID` | [`DD_Order`](04-stok.md#dd_order) | matches DD_Order_ID |
| `M_ForecastLine_ID` | [`M_ForecastLine`](#m_forecastline) | matches M_ForecastLine_ID |
| `M_Forecast_ID` | [`M_Forecast`](#m_forecast) | matches M_Forecast_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RequisitionLine_ID` | [`M_RequisitionLine`](06-satinalma.md#m_requisitionline) | matches M_RequisitionLine_ID |
| `M_Requisition_ID` | [`M_Requisition`](06-satinalma.md#m_requisition) | matches M_Requisition_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Order_BOMLine_ID` | [`PP_Order_BOMLine`](#pp_order_bomline) | matches PP_Order_BOMLine_ID |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | matches PP_Order_ID |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |

## PP_WF_Node_Product

Products of a routing step

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PP_WF_Node_Product_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_WF_Node_Product_ID` | numeric | 10 | Record number (primary key) |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `EntityType` | varchar |  | Entity Type |
| `IsSubcontracting` | char | 1 | Is Subcontracting |
| `M_Product_ID` | numeric | 10 | Product |
| `Qty` | numeric |  | Quantity |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## PP_WF_Node_Asset

Assets of a routing step

**Primary key:** `PP_WF_Node_Asset_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PP_WF_Node_Asset_ID` | numeric | 10 | Record number (primary key) |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `A_Asset_ID` | numeric | 10 | Asset |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | matches AD_WF_Node_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |

## M_ProductOperation

Product operations

**Primary key:** `M_ProductOperation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ProductOperation_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `SetupTime` | numeric |  | Setup Time |
| `TeardownTime` | numeric |  | Teardown Time |
| `UnitRuntime` | numeric |  | Runtime per Unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_OperationResource

Resources of an operation

**Primary key:** `M_OperationResource_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_OperationResource_ID` | numeric | 10 | Record number (primary key) |
| `A_Asset_ID` | numeric | 10 | Asset |
| `C_Job_ID` | numeric | 10 | Position |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_ProductOperation_ID` | numeric | 10 | Product Operation |
| `Name` | varchar |  | Name |
| `SetupTime` | numeric |  | Setup Time |
| `TeardownTime` | numeric |  | Teardown Time |
| `UnitRuntime` | numeric |  | Runtime per Unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_Job_ID` | [`C_Job`](15-ik.md#c_job) | matches C_Job_ID |
| `M_ProductOperation_ID` | [`M_ProductOperation`](#m_productoperation) | matches M_ProductOperation_ID |

## M_Forecast

Forecasts

**Primary key:** `M_Forecast_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Forecast_ID` | numeric | 10 | Record number (primary key) |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `C_Year_ID` | numeric | 10 | Year |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsDefault` | char | 1 | Default |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |
| `C_Year_ID` | [`C_Year`](09-muhasebe.md#c_year) | matches C_Year_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |

## M_ForecastLine

Forecast lines

**Primary key:** `M_ForecastLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ForecastLine_ID` | numeric | 10 | Record number (primary key) |
| `C_Period_ID` | numeric | 10 | Period |
| `DatePromised` | timestamp |  | Date Promised |
| `M_Forecast_ID` | numeric | 10 | Forecast |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Qty` | numeric |  | Quantity |
| `QtyCalculated` | numeric |  | Calculated Quantity |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |
| `M_Forecast_ID` | [`M_Forecast`](#m_forecast) | matches M_Forecast_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## M_Demand

Demands

**Primary key:** `M_Demand_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Demand_ID` | numeric | 10 | Record number (primary key) |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `C_Year_ID` | numeric | 10 | Year |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |
| `C_Year_ID` | [`C_Year`](09-muhasebe.md#c_year) | matches C_Year_ID |

## M_DemandLine

Demand lines

**Primary key:** `M_DemandLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DemandLine_ID` | numeric | 10 | Record number (primary key) |
| `C_Period_ID` | numeric | 10 | Period |
| `M_Demand_ID` | numeric | 10 | Demand |
| `M_Product_ID` | numeric | 10 | Product |
| `Qty` | numeric |  | Quantity |
| `QtyCalculated` | numeric |  | Calculated Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | matches C_Period_ID |
| `M_Demand_ID` | [`M_Demand`](#m_demand) | matches M_Demand_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_DemandDetail

Sources of a demand line

**Primary key:** `M_DemandDetail_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_DemandDetail_ID` | numeric | 10 | Record number (primary key) |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `M_DemandLine_ID` | numeric | 10 | Demand Line |
| `M_ForecastLine_ID` | numeric | 10 | Forecast Line |
| `M_RequisitionLine_ID` | numeric | 10 | Requisition Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `M_DemandLine_ID` | [`M_DemandLine`](#m_demandline) | matches M_DemandLine_ID |
| `M_ForecastLine_ID` | [`M_ForecastLine`](#m_forecastline) | matches M_ForecastLine_ID |
| `M_RequisitionLine_ID` | [`M_RequisitionLine`](06-satinalma.md#m_requisitionline) | matches M_RequisitionLine_ID |

## M_ChangeNotice

Change notices

**Primary key:** `M_ChangeNotice_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ChangeNotice_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `DetailInfo` | varchar |  | Detail Information |
| `Help` | varchar |  | Comment/Help |
| `IsApproved` | char | 1 | Approved |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |

## M_ChangeRequest

Change requests

**Primary key:** `M_ChangeRequest_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ChangeRequest_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `DetailInfo` | varchar |  | Detail Information |
| `DocumentNo` | varchar |  | Document No |
| `Help` | varchar |  | Comment/Help |
| `IsApproved` | char | 1 | Approved |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `M_FixChangeNotice_ID` | numeric | 10 | Fixed in |
| `Name` | varchar |  | Name |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `M_FixChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | matches M_ChangeNotice_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | matches PP_Product_BOM_ID |

## S_Resource

Resources (people, machines)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `S_Resource_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_Resource_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `ChargeableQty` | numeric |  | Chargeable Quantity |
| `Description` | varchar |  | Description |
| `IsAvailable` | char | 1 | Available |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `PlanningHorizon` | numeric | 10 | Planning Horizon |
| `QueuingTime` | numeric |  | Queuing Time |
| `S_ResourceType_ID` | numeric | 10 | Resource Type |
| `Value` | varchar |  | Search Key |
| `WaitingTime` | numeric |  | Waiting Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `S_ResourceType_ID` | [`S_ResourceType`](#s_resourcetype) | matches S_ResourceType_ID |

## S_ResourceType

Resource types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `S_ResourceType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_ResourceType_ID` | numeric | 10 | Record number (primary key) |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ChargeableQty` | numeric | 10 | Chargeable Quantity |
| `Description` | varchar |  | Description |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `Name` | varchar |  | Name |
| `OnFriday` | char | 1 | Friday |
| `OnMonday` | char | 1 | Monday |
| `OnSaturday` | char | 1 | Saturday |
| `OnSunday` | char | 1 | Sunday |
| `OnThursday` | char | 1 | Thursday |
| `OnTuesday` | char | 1 | Tuesday |
| `OnWednesday` | char | 1 | Wednesday |
| `TimeSlotEnd` | timestamp |  | Slot End |
| `TimeSlotStart` | timestamp |  | Slot Start |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | matches C_TaxCategory_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |

## S_ResourceAssignment

Resource assignments

**Primary key:** `S_ResourceAssignment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_ResourceAssignment_ID` | numeric | 10 | Record number (primary key) |
| `AssignDateFrom` | timestamp |  | Assign From |
| `AssignDateTo` | timestamp |  | Assign To |
| `Description` | varchar |  | Description |
| `IsConfirmed` | char | 1 | Approved |
| `Name` | varchar |  | Name |
| `Qty` | numeric |  | Quantity |
| `S_Resource_ID` | numeric | 10 | Resource |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |

## S_ResourceUnAvailable

Times a resource is unavailable

**Primary key:** `S_ResourceUnAvailable_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_ResourceUnAvailable_ID` | numeric | 10 | Record number (primary key) |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |
| `Description` | varchar |  | Description |
| `S_Resource_ID` | numeric | 10 | Resource |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `S_Resource_ID` | [`S_Resource`](#s_resource) | matches S_Resource_ID |
