# Projects and Services

[← Home](../README.md) · [Türkçe](../../moduller/13-proje.md) · 21 tables

| Table | Description |
|---|---|
| [`C_Project`](#c_project) | Projects |
| [`C_ProjectPhase`](#c_projectphase) | Project phases |
| [`C_ProjectTask`](#c_projecttask) | Project tasks |
| [`C_ProjectLine`](#c_projectline) | Project lines |
| [`C_ProjectIssue`](#c_projectissue) | Material and expense issues to a project |
| [`C_ProjectIssueMA`](#c_projectissuema) | Lot breakdown of a project issue |
| [`C_ProjectType`](#c_projecttype) | Project types |
| [`C_Project_Acct`](#c_project_acct) | Ledger accounts of a project |
| [`C_Phase`](#c_phase) | Standard project phases |
| [`C_Task`](#c_task) | Standard project tasks |
| [`C_Cycle`](#c_cycle) | Project cycles |
| [`C_CycleStep`](#c_cyclestep) | Steps of a cycle |
| [`C_CyclePhase`](#c_cyclephase) | Phases of a cycle step |
| [`C_ServiceLevel`](#c_servicelevel) | Service levels |
| [`C_ServiceLevelLine`](#c_servicelevelline) | Service level lines |
| [`S_TimeExpense`](#s_timeexpense) | Time and expense reports |
| [`S_TimeExpenseLine`](#s_timeexpenseline) | Time and expense report lines |
| [`S_TimeType`](#s_timetype) | Time types |
| [`S_ExpenseType`](#s_expensetype) | Charge types |
| [`S_Training`](#s_training) | Trainings |
| [`S_Training_Class`](#s_training_class) | Training classes |

## C_Project

Projects

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Project_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Project_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `C_Phase_ID` | numeric | 10 | Standard Phase |
| `C_ProjectType_ID` | numeric | 10 | Project Type |
| `CommittedAmt` | numeric |  | Committed Amount |
| `CommittedQty` | numeric |  | Committed Quantity |
| `CopyFrom` | varchar |  | Copy From |
| `DateContract` | timestamp |  | Contract Date |
| `DateFinish` | timestamp |  | End Date |
| `Description` | varchar |  | Description |
| `GenerateTo` | varchar |  | Generate To |
| `InvoicedAmt` | numeric |  | Invoiced Amount |
| `InvoicedQty` | numeric |  | Quantity Invoiced |
| `IsCommitCeiling` | char | 1 | Commitment is Ceiling |
| `IsCommitment` | char | 1 | Commitment |
| `IsSummary` | char | 1 | Summary Level |
| `M_PriceList_Version_ID` | numeric | 10 | Price List Version |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `Note` | varchar |  | Note |
| `POReference` | varchar |  | Order Reference |
| `PlannedAmt` | numeric |  | Planned Amount |
| `PlannedMarginAmt` | numeric |  | Planned Margin |
| `PlannedQty` | numeric |  | Planned Quantity |
| `Processed` | char | 1 | Processed |
| `ProjInvoiceRule` | varchar |  | Invoice Rule |
| `ProjectBalanceAmt` | numeric |  | Project Balance |
| `ProjectCategory` | varchar |  | Project Category (`A` asset project, `N` general, `S` service (charge) project, `W` work order (job)) |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | matches C_PaymentTerm_ID |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | matches C_Phase_ID |
| `C_ProjectType_ID` | [`C_ProjectType`](#c_projecttype) | matches C_ProjectType_ID |
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](03-fiyat.md#m_pricelist_version) | matches M_PriceList_Version_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_ProjectPhase

Project phases

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_ProjectPhase_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectPhase_ID` | numeric | 10 | Record number (primary key) |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Phase_ID` | numeric | 10 | Standard Phase |
| `C_Project_ID` | numeric | 10 | Project |
| `CommittedAmt` | numeric |  | Committed Amount |
| `Description` | varchar |  | Description |
| `EndDate` | timestamp |  | End Date |
| `Help` | varchar |  | Comment/Help |
| `IsCommitCeiling` | char | 1 | Commitment is Ceiling |
| `IsComplete` | char | 1 | Complete |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `PlannedAmt` | numeric |  | Planned Amount |
| `PriceActual` | numeric |  | Unit Price |
| `ProjInvoiceRule` | varchar |  | Invoice Rule |
| `Qty` | numeric |  | Quantity |
| `SeqNo` | numeric | 10 | Sequence |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | matches C_Phase_ID |
| `C_Project_ID` | [`C_Project`](#c_project) | matches C_Project_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_ProjectTask

Project tasks

**Primary key:** `C_ProjectTask_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectTask_ID` | numeric | 10 | Record number (primary key) |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_Task_ID` | numeric | 10 | Standard Task |
| `CommittedAmt` | numeric |  | Committed Amount |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `PlannedAmt` | numeric |  | Planned Amount |
| `ProjInvoiceRule` | varchar |  | Invoice Rule |
| `Qty` | numeric |  | Quantity |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | matches C_ProjectPhase_ID |
| `C_Task_ID` | [`C_Task`](#c_task) | matches C_Task_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_ProjectLine

Project lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_ProjectLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectLine_ID` | numeric | 10 | Record number (primary key) |
| `C_OrderPO_ID` | numeric | 10 | Purchase Order |
| `C_Order_ID` | numeric | 10 | Order |
| `C_ProjectIssue_ID` | numeric | 10 | Project Issue |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `CommittedAmt` | numeric |  | Committed Amount |
| `CommittedQty` | numeric |  | Committed Quantity |
| `Description` | varchar |  | Description |
| `InvoicedAmt` | numeric |  | Invoiced Amount |
| `InvoicedQty` | numeric |  | Quantity Invoiced |
| `IsPrinted` | char | 1 | Printed |
| `Line` | numeric | 10 | Line No |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Production_ID` | numeric | 10 | Production |
| `PlannedAmt` | numeric |  | Planned Amount |
| `PlannedMarginAmt` | numeric |  | Planned Margin |
| `PlannedPrice` | numeric |  | Planned Price |
| `PlannedQty` | numeric |  | Planned Quantity |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_OrderPO_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](#c_projectissue) | matches C_ProjectIssue_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](#c_project) | matches C_Project_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Production_ID` | [`M_Production`](11-uretim.md#m_production) | matches M_Production_ID |

## C_ProjectIssue

Material and expense issues to a project

**Primary key:** `C_ProjectIssue_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectIssue_ID` | numeric | 10 | Record number (primary key) |
| `C_Project_ID` | numeric | 10 | Project |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `IsApproved` | char | 1 | Approved |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `MovementDate` | timestamp |  | Movement Date |
| `MovementQty` | numeric |  | Movement Quantity |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `S_TimeExpenseLine_ID` | numeric | 10 | Expense Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Project_ID` | [`C_Project`](#c_project) | matches C_Project_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `S_TimeExpenseLine_ID` | [`S_TimeExpenseLine`](#s_timeexpenseline) | matches S_TimeExpenseLine_ID |

## C_ProjectIssueMA

Lot breakdown of a project issue

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectIssue_ID` | numeric | 10 | Project Issue |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `MovementQty` | numeric |  | Movement Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](#c_projectissue) | matches C_ProjectIssue_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |

## C_ProjectType

Project types

**Primary key:** `C_ProjectType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ProjectType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `ProjectCategory` | varchar |  | Project Category (`A` asset project, `N` general, `S` service (charge) project, `W` work order (job)) |

## C_Project_Acct

Ledger accounts of a project

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Project_ID` | numeric | 10 | Project |
| `PJ_Asset_Acct` | numeric | 10 | Project Asset |
| `PJ_WIP_Acct` | numeric | 10 | Work In Progress |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Project_ID` | [`C_Project`](#c_project) | matches C_Project_ID |
| `PJ_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `PJ_WIP_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_Phase

Standard project phases

**Primary key:** `C_Phase_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Phase_ID` | numeric | 10 | Record number (primary key) |
| `C_ProjectType_ID` | numeric | 10 | Project Type |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `SeqNo` | numeric | 10 | Sequence |
| `StandardQty` | numeric |  | Standard Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ProjectType_ID` | [`C_ProjectType`](#c_projecttype) | matches C_ProjectType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_Task

Standard project tasks

**Primary key:** `C_Task_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Task_ID` | numeric | 10 | Record number (primary key) |
| `C_Phase_ID` | numeric | 10 | Standard Phase |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `SeqNo` | numeric | 10 | Sequence |
| `StandardQty` | numeric |  | Standard Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Phase_ID` | [`C_Phase`](#c_phase) | matches C_Phase_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_Cycle

Project cycles

**Primary key:** `C_Cycle_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Cycle_ID` | numeric | 10 | Record number (primary key) |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_CycleStep

Steps of a cycle

**Primary key:** `C_CycleStep_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CycleStep_ID` | numeric | 10 | Record number (primary key) |
| `C_Cycle_ID` | numeric | 10 | Project Cycle |
| `Name` | varchar |  | Name |
| `RelativeWeight` | numeric |  | Relative Weight |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Cycle_ID` | [`C_Cycle`](#c_cycle) | matches C_Cycle_ID |

## C_CyclePhase

Phases of a cycle step

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CycleStep_ID` | numeric | 10 | Cycle Step |
| `C_Phase_ID` | numeric | 10 | Standard Phase |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CycleStep_ID` | [`C_CycleStep`](#c_cyclestep) | matches C_CycleStep_ID |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | matches C_Phase_ID |

## C_ServiceLevel

Service levels

**Primary key:** `C_ServiceLevel_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ServiceLevel_ID` | numeric | 10 | Record number (primary key) |
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Revenue Recognition Plan |
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |
| `Processed` | char | 1 | Processed |
| `ServiceLevelInvoiced` | numeric |  | Quantity Invoiced |
| `ServiceLevelProvided` | numeric |  | Quantity Provided |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RevenueRecognition_Plan_ID` | [`C_RevenueRecognition_Plan`](07-fatura.md#c_revenuerecognition_plan) | matches C_RevenueRecognition_Plan_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_ServiceLevelLine

Service level lines

**Primary key:** `C_ServiceLevelLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ServiceLevelLine_ID` | numeric | 10 | Record number (primary key) |
| `C_ServiceLevel_ID` | numeric | 10 | Service Level |
| `Description` | varchar |  | Description |
| `Processed` | char | 1 | Processed |
| `ServiceDate` | timestamp |  | Service date |
| `ServiceLevelProvided` | numeric |  | Quantity Provided |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ServiceLevel_ID` | [`C_ServiceLevel`](#c_servicelevel) | matches C_ServiceLevel_ID |

## S_TimeExpense

Time and expense reports

**Primary key:** `S_TimeExpense_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_TimeExpense_ID` | numeric | 10 | Record number (primary key) |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `DateReport` | timestamp |  | Report Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |

## S_TimeExpenseLine

Time and expense report lines

**Primary key:** `S_TimeExpenseLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_TimeExpenseLine_ID` | numeric | 10 | Record number (primary key) |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ConvertedAmt` | numeric |  | Converted Amount |
| `DateExpense` | timestamp |  | Expense Date |
| `Description` | varchar |  | Description |
| `ExpenseAmt` | numeric |  | Charge amount |
| `InvoicePrice` | numeric |  | Invoice Price |
| `IsInvoiced` | char | 1 | Invoiced |
| `IsTimeReport` | char | 1 | Time Report |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `M_Product_ID` | numeric | 10 | Product |
| `Note` | varchar |  | Note |
| `PriceInvoiced` | numeric |  | Price Invoiced |
| `PriceReimbursed` | numeric |  | Price Reimbursed |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `QtyReimbursed` | numeric |  | Quantity Reimbursed |
| `S_ResourceAssignment_ID` | numeric | 10 | Resource Assignment |
| `S_TimeExpense_ID` | numeric | 10 | Expense Report |
| `S_TimeType_ID` | numeric | 10 | Time Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](#c_project) | matches C_Project_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | matches S_ResourceAssignment_ID |
| `S_TimeExpense_ID` | [`S_TimeExpense`](#s_timeexpense) | matches S_TimeExpense_ID |
| `S_TimeType_ID` | [`S_TimeType`](#s_timetype) | matches S_TimeType_ID |

## S_TimeType

Time types

**Primary key:** `S_TimeType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_TimeType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## S_ExpenseType

Charge types

**Primary key:** `S_ExpenseType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_ExpenseType_ID` | numeric | 10 | Record number (primary key) |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_UOM_ID` | numeric | 10 | UOM |
| `Description` | varchar |  | Description |
| `IsInvoiced` | char | 1 | Invoiced |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | matches C_TaxCategory_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |

## S_Training

Trainings

**Primary key:** `S_Training_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_Training_ID` | numeric | 10 | Record number (primary key) |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_UOM_ID` | numeric | 10 | UOM |
| `Description` | varchar |  | Description |
| `DescriptionURL` | varchar |  | Description URL |
| `DocumentNote` | varchar |  | Document Note |
| `Help` | varchar |  | Comment/Help |
| `ImageURL` | varchar |  | Image URL |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | matches C_TaxCategory_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |

## S_Training_Class

Training classes

**Primary key:** `S_Training_Class_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `S_Training_Class_ID` | numeric | 10 | Record number (primary key) |
| `EndDate` | timestamp |  | End Date |
| `M_Product_ID` | numeric | 10 | Product |
| `S_Training_ID` | numeric | 10 | Training |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `S_Training_ID` | [`S_Training`](#s_training) | matches S_Training_ID |
