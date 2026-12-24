# Orders and Shipping

[← Home](../README.md) · [Türkçe](../../moduller/05-siparis.md) · 24 tables

| Table | Description |
|---|---|
| [`C_Order`](#c_order) | Sales and purchase orders |
| [`C_OrderLine`](#c_orderline) | Order lines |
| [`C_OrderTax`](#c_ordertax) | Tax totals of an order |
| [`C_OrderPaySchedule`](#c_orderpayschedule) | Payment schedule of an order |
| [`C_OrderSource`](#c_ordersource) | Order sources |
| [`C_OrderLandedCost`](#c_orderlandedcost) | Estimated landed costs of an order |
| [`C_OrderLandedCostAllocation`](#c_orderlandedcostallocation) | Allocation of estimated landed costs |
| [`M_InOut`](#m_inout) | Shipments and receipts |
| [`M_InOutLine`](#m_inoutline) | Shipment and receipt lines |
| [`M_InOutLineMA`](#m_inoutlinema) | Lot breakdown of a shipment line |
| [`M_InOutConfirm`](#m_inoutconfirm) | Shipment and receipt confirmations |
| [`M_InOutLineConfirm`](#m_inoutlineconfirm) | Shipment confirmation lines |
| [`M_RMA`](#m_rma) | Return authorizations |
| [`M_RMALine`](#m_rmaline) | Return authorization lines |
| [`M_RMATax`](#m_rmatax) | Tax totals of a return authorization |
| [`M_RMAType`](#m_rmatype) | Return types |
| [`M_Package`](#m_package) | Shipment packages |
| [`M_PackageLine`](#m_packageline) | Package lines |
| [`M_PackageMPS`](#m_packagemps) | Multi-piece packages |
| [`M_Shipper`](#m_shipper) | Shippers |
| [`M_ShippingTransaction`](#m_shippingtransaction) | Shipper system transactions |
| [`M_ShippingTransactionLine`](#m_shippingtransactionline) | Lines of a shipper transaction |
| [`M_Freight`](#m_freight) | Freight rates |
| [`M_FreightCategory`](#m_freightcategory) | Freight categories |

## C_Order

Sales and purchase orders

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Order_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Order_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Bill_BPartner_ID` | numeric | 10 | Invoice Partner |
| `Bill_Location_ID` | numeric | 10 | Invoice Location |
| `Bill_User_ID` | numeric | 10 | Invoice Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CashLine_ID` | numeric | 10 | Cash Journal Line |
| `C_CashPlanLine_ID` | numeric | 10 | Cash Plan Line |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocTypeTarget_ID` | numeric | 10 | Target Document Type |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Opportunity_ID` | numeric | 10 | Sales Opportunity |
| `C_OrderSource_ID` | numeric | 10 | Order Source |
| `C_POS_ID` | numeric | 10 | POS Terminal |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CopyFrom` | varchar |  | Copy From |
| `DateAcct` | timestamp |  | Account Date |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePrinted` | timestamp |  | Date Printed |
| `DatePromised` | timestamp |  | Date Promised |
| `DeliveryRule` | varchar |  | Delivery Rule (`A` availability, `F` force, `L` complete line, `M` manual, `O` complete order, `R` after payment) |
| `DeliveryViaRule` | varchar |  | Delivery Via (`D` delivery, `P` pickup, `S` shipper) |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `DropShip_BPartner_ID` | numeric | 10 | Drop Ship Business Partner |
| `DropShip_Location_ID` | numeric | 10 | Drop Shipment Location |
| `DropShip_User_ID` | numeric | 10 | Drop Shipment Contact |
| `FreightAmt` | numeric |  | Freight Amount |
| `FreightCostRule` | varchar |  | Freight Cost Rule (`C` calculated, `F` fix price, `I` freight included, `L` line, `U` customer account) |
| `GrandTotal` | numeric |  | Grand Total |
| `InvoiceRule` | varchar |  | Invoice Rule (`D` after delivery, `I` immediate, `O` after order delivered, `S` customer schedule after delivery) |
| `IsApproved` | char | 1 | Approved |
| `IsCreditApproved` | char | 1 | Credit Approved |
| `IsDelivered` | char | 1 | Delivered |
| `IsDiscountPrinted` | char | 1 | Discount Printed |
| `IsDropShip` | char | 1 | Drop Shipment |
| `IsInvoiced` | char | 1 | Invoiced |
| `IsPayScheduleValid` | char | 1 | Pay Schedule valid |
| `IsPrinted` | char | 1 | Printed |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsSelected` | char | 1 | Selected |
| `IsSelfService` | char | 1 | Self-Service |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `IsTransferred` | char | 1 | Transferred |
| `Link_Order_ID` | numeric | 10 | Referenced Order |
| `M_FreightCategory_ID` | numeric | 10 | Freight Category |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `POReference` | varchar |  | Order Reference |
| `Pay_BPartner_ID` | numeric | 10 | Payment BPartner |
| `Pay_Location_ID` | numeric | 10 | Payment Location |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `PromotionCode` | varchar |  | Promotion Code |
| `QuotationOrder_ID` | numeric | 10 | Quotation |
| `Ref_Order_ID` | numeric | 10 | Referenced Order |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `SendEMail` | char | 1 | Send EMail |
| `TotalLines` | numeric |  | Total Lines |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `Volume` | numeric |  | Volume |
| `Weight` | numeric |  | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `Bill_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `Bill_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `Bill_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CashLine_ID` | [`C_CashLine`](08-odeme.md#c_cashline) | matches C_CashLine_ID |
| `C_CashPlanLine_ID` | [`C_CashPlanLine`](08-odeme.md#c_cashplanline) | matches C_CashPlanLine_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Opportunity_ID` | [`C_Opportunity`](01-cari.md#c_opportunity) | matches C_Opportunity_ID |
| `C_OrderSource_ID` | [`C_OrderSource`](#c_ordersource) | matches C_OrderSource_ID |
| `C_POS_ID` | [`C_POS`](08-odeme.md#c_pos) | matches C_POS_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | matches C_PaymentTerm_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `DropShip_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `DropShip_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `DropShip_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `M_FreightCategory_ID` | [`M_FreightCategory`](#m_freightcategory) | matches M_FreightCategory_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_OrderLine

Order lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_OrderLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_OrderLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Order_ID` | numeric | 10 | Order |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_Tax_ID` | numeric | 10 | Tax |
| `C_UOM_ID` | numeric | 10 | UOM |
| `DateDelivered` | timestamp |  | Date Delivered |
| `DateInvoiced` | timestamp |  | Date Invoiced |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePromised` | timestamp |  | Date Promised |
| `Description` | varchar |  | Description |
| `Discount` | numeric |  | Discount % |
| `FreightAmt` | numeric |  | Freight Amount |
| `IsDescription` | char | 1 | Description Only |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `Link_OrderLine_ID` | numeric | 10 | Linked Order Line |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `PP_Cost_Collector_ID` | numeric | 10 | Manufacturing Cost Collector |
| `PriceActual` | numeric |  | Unit Price |
| `PriceCost` | numeric |  | Cost Price |
| `PriceEntered` | numeric |  | Price |
| `PriceLimit` | numeric |  | Limit Price |
| `PriceList` | numeric |  | List Price |
| `Processed` | char | 1 | Processed |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyEntered` | numeric |  | Quantity |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `QtyLostSales` | numeric |  | Lost Sales Qty |
| `QtyOrdered` | numeric |  | Ordered Quantity |
| `QtyReserved` | numeric |  | Reserved Quantity |
| `Ref_OrderLine_ID` | numeric | 10 | Referenced Order Line |
| `S_ResourceAssignment_ID` | numeric | 10 | Resource Assignment |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | matches PP_Cost_Collector_ID |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | matches S_ResourceAssignment_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_OrderTax

Tax totals of an order

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Order_ID` | numeric | 10 | Order |
| `C_TaxProvider_ID` | numeric | 10 | Tax Provider |
| `C_Tax_ID` | numeric | 10 | Tax |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `Processed` | char | 1 | Processed |
| `TaxAmt` | numeric |  | Tax Amount |
| `TaxBaseAmt` | numeric |  | Tax base Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |

## C_OrderPaySchedule

Payment schedule of an order

**Primary key:** `C_OrderPaySchedule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_OrderPaySchedule_ID` | numeric | 10 | Record number (primary key) |
| `C_Order_ID` | numeric | 10 | Order |
| `C_PaySchedule_ID` | numeric | 10 | Payment Schedule |
| `DiscountAmt` | numeric |  | Discount Amount |
| `DiscountDate` | timestamp |  | Discount Date |
| `DueAmt` | numeric |  | Amount due |
| `DueDate` | timestamp |  | Due Date |
| `IsValid` | char | 1 | Valid |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `C_PaySchedule_ID` | [`C_PaySchedule`](07-fatura.md#c_payschedule) | matches C_PaySchedule_ID |

## C_OrderSource

Order sources

**Primary key:** `C_OrderSource_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_OrderSource_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_OrderLandedCost

Estimated landed costs of an order

**Primary key:** `C_OrderLandedCost_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_OrderLandedCost_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `C_Order_ID` | numeric | 10 | Order |
| `Description` | varchar |  | Description |
| `LandedCostDistribution` | varchar |  | Cost Distribution (`C` costs, `L` line, `Q` quantity, `V` volume, `W` weight) |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | matches M_CostElement_ID |

## C_OrderLandedCostAllocation

Allocation of estimated landed costs

**Primary key:** `C_OrderLandedCostAllocation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_OrderLandedCostAllocation_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `Base` | numeric |  | Base |
| `C_OrderLandedCost_ID` | numeric | 10 | Estimated Landed Cost |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_OrderLandedCost_ID` | [`C_OrderLandedCost`](#c_orderlandedcost) | matches C_OrderLandedCost_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](#c_orderline) | matches C_OrderLine_ID |

## M_InOut

Shipments and receipts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_InOut_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_InOut_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CreateConfirm` | varchar |  | Create Confirm |
| `CreateFrom` | varchar |  | Create lines from |
| `CreateLinesFrom` | varchar |  | Create lines from |
| `CreatePackage` | varchar |  | Create Package |
| `DateAcct` | timestamp |  | Account Date |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePrinted` | timestamp |  | Date Printed |
| `DateReceived` | timestamp |  | Date Received |
| `DeliveryRule` | varchar |  | Delivery Rule (`A` availability, `F` force, `L` complete line, `M` manual, `O` complete order, `R` after payment) |
| `DeliveryViaRule` | varchar |  | Delivery Via (`D` delivery, `P` pickup, `S` shipper) |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `DropShip_BPartner_ID` | numeric | 10 | Drop Ship Business Partner |
| `DropShip_Location_ID` | numeric | 10 | Drop Shipment Location |
| `DropShip_User_ID` | numeric | 10 | Drop Shipment Contact |
| `FOB` | varchar |  | Freight Terms |
| `FreightAmt` | numeric |  | Freight Amount |
| `FreightCharges` | varchar |  | Freight Charges |
| `FreightCostRule` | varchar |  | Freight Cost Rule (`C` calculated, `F` fix price, `I` freight included, `L` line, `U` customer account) |
| `GenerateTo` | varchar |  | Generate To |
| `Insurance` | varchar |  | Insurance |
| `IsApproved` | char | 1 | Approved |
| `IsDropShip` | char | 1 | Drop Shipment |
| `IsInDispute` | char | 1 | In Dispute |
| `IsInTransit` | char | 1 | In Transit |
| `IsPrinted` | char | 1 | Printed |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `M_RMA_ID` | numeric | 10 | RMA |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `MovementDate` | timestamp |  | Movement Date |
| `MovementType` | varchar |  | Movement Type (`C+` customer returns, `C-` customer shipment, `I+` inventory in, `I-` inventory out, `M+` movement to, `M-` movement from, `P+` production +, `P-` production -, `V+` vendor receipts, `V-` vendor returns, `W+` work order +, `W-` work order -) |
| `NoPackages` | numeric | 10 | No Packages |
| `POReference` | varchar |  | Order Reference |
| `PickDate` | timestamp |  | Pick Date |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `SendEMail` | char | 1 | Send EMail |
| `ShipDate` | timestamp |  | Ship Date |
| `ShipperAccount` | varchar |  | Shipper Account Number |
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
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `DropShip_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `DropShip_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `DropShip_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | matches M_RMA_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## M_InOutLine

Shipment and receipt lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_InOutLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_InOutLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_UOM_ID` | numeric | 10 | UOM |
| `ConfirmedQty` | numeric |  | Confirmed Quantity |
| `Description` | varchar |  | Description |
| `IsAutoProduce` | char | 1 | Auto Produce |
| `IsDescription` | char | 1 | Description Only |
| `IsInvoiced` | char | 1 | Invoiced |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RMALine_ID` | numeric | 10 | RMA Line |
| `MovementQty` | numeric |  | Movement Quantity |
| `PickedQty` | numeric |  | Picked Quantity |
| `Processed` | char | 1 | Processed |
| `QtyEntered` | numeric |  | Quantity |
| `ReversalLine_ID` | numeric | 10 | Reversal Line |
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
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](#c_orderline) | matches C_OrderLine_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | matches M_InOut_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RMALine_ID` | [`M_RMALine`](#m_rmaline) | matches M_RMALine_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## M_InOutLineMA

Lot breakdown of a shipment line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Date  Material Policy |
| `IsAutoGenerated` | char | 1 | Auto Generated |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `MovementQty` | numeric |  | Movement Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | matches M_InOutLine_ID |

## M_InOutConfirm

Shipment and receipt confirmations

**Primary key:** `M_InOutConfirm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_InOutConfirm_ID` | numeric | 10 | Record number (primary key) |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `ConfirmType` | varchar |  | Confirmation Type (`DS` drop ship confirm, `PC` Pick/QA confirm, `SC` Ship/Receipt confirm, `XC` customer confirmation, `XV` vendor confirmation) |
| `ConfirmationNo` | varchar |  | Confirmation No |
| `CreatePackage` | varchar |  | Create Package |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `IsCancelled` | char | 1 | Cancelled |
| `IsInDispute` | char | 1 | In Dispute |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_Inventory_ID` | numeric | 10 | Phys.Inventory |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | matches M_InOut_ID |
| `M_Inventory_ID` | [`M_Inventory`](04-stok.md#m_inventory) | matches M_Inventory_ID |

## M_InOutLineConfirm

Shipment confirmation lines

**Primary key:** `M_InOutLineConfirm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_InOutLineConfirm_ID` | numeric | 10 | Record number (primary key) |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `ConfirmationNo` | varchar |  | Confirmation No |
| `ConfirmedQty` | numeric |  | Confirmed Quantity |
| `Description` | varchar |  | Description |
| `DifferenceQty` | numeric |  | Difference |
| `M_InOutConfirm_ID` | numeric | 10 | Ship/Receipt Confirmation |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_InventoryLine_ID` | numeric | 10 | Phys.Inventory Line |
| `Processed` | char | 1 | Processed |
| `ScrappedQty` | numeric |  | Scrapped Quantity |
| `TargetQty` | numeric |  | Target Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `M_InOutConfirm_ID` | [`M_InOutConfirm`](#m_inoutconfirm) | matches M_InOutConfirm_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | matches M_InOutLine_ID |
| `M_InventoryLine_ID` | [`M_InventoryLine`](04-stok.md#m_inventoryline) | matches M_InventoryLine_ID |

## M_RMA

Return authorizations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_RMA_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_RMA_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Order_ID` | numeric | 10 | Order |
| `CreateFrom` | varchar |  | Create lines from |
| `CreateLinesFrom` | varchar |  | Create lines from |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `GenerateTo` | varchar |  | Generate To |
| `Help` | varchar |  | Comment/Help |
| `InOut_ID` | numeric | 10 | Shipment/Receipt |
| `IsApproved` | char | 1 | Approved |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `M_RMAType_ID` | numeric | 10 | RMA Type |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `InOut_ID` | [`M_InOut`](#m_inout) | matches M_InOut_ID |
| `M_RMAType_ID` | [`M_RMAType`](#m_rmatype) | matches M_RMAType_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## M_RMALine

Return authorization lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_RMALine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_RMALine_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Tax_ID` | numeric | 10 | Tax |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RMA_ID` | numeric | 10 | RMA |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |
| `QtyDelivered` | numeric |  | Delivered Quantity |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | matches M_InOutLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | matches M_RMA_ID |

## M_RMATax

Tax totals of a return authorization

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxProvider_ID` | numeric | 10 | Tax Provider |
| `C_Tax_ID` | numeric | 10 | Tax |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `M_RMA_ID` | numeric | 10 | RMA |
| `Processed` | char | 1 | Processed |
| `TaxAmt` | numeric |  | Tax Amount |
| `TaxBaseAmt` | numeric |  | Tax base Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | matches M_RMA_ID |

## M_RMAType

Return types

**Primary key:** `M_RMAType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_RMAType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## M_Package

Shipment packages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Package_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Package_ID` | numeric | 10 | Record number (primary key) |
| `BoxCount` | numeric | 10 | Box Count |
| `C_BP_ShippingAcct_ID` | numeric | 10 | Business Partner Shipping Account |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_UOM_Length_ID` | numeric | 10 | UOM for Length |
| `C_UOM_Weight_ID` | numeric | 10 | UOM for Weight |
| `DateReceived` | timestamp |  | Date Received |
| `DeliveryConfirmation` | char | 1 | Delivery Confirmation |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `EstimatedWeight` | numeric |  | Estimated Weight |
| `FOB` | varchar |  | Freight Terms |
| `FreightCharges` | varchar |  | Freight Charges |
| `Height` | numeric |  | Height |
| `HomeDeliveryPremiumDate` | timestamp |  | Date |
| `Insurance` | varchar |  | Insurance |
| `Length` | numeric |  | Length |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_ShippingProcessor_ID` | numeric | 10 | Shipping Processor |
| `NotificationType` | varchar |  | Notification Type |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Price` | numeric |  | Price |
| `PriceActual` | numeric |  | Unit Price |
| `Processed` | char | 1 | Processed |
| `ShipDate` | timestamp |  | Ship Date |
| `ShipperAccount` | varchar |  | Shipper Account Number |
| `ShippingRespMessage` | varchar |  | Response Message |
| `TrackingNo` | varchar |  | Tracking No |
| `Weight` | numeric |  | Weight |
| `Width` | numeric |  | Width |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BP_ShippingAcct_ID` | [`C_BP_ShippingAcct`](01-cari.md#c_bp_shippingacct) | matches C_BP_ShippingAcct_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | matches M_InOut_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |

## M_PackageLine

Package lines

**Primary key:** `M_PackageLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PackageLine_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_PackageMPS_ID` | numeric | 10 | Package MPS |
| `M_Package_ID` | numeric | 10 | Package |
| `M_Product_ID` | numeric | 10 | Product |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | matches M_InOutLine_ID |
| `M_PackageMPS_ID` | [`M_PackageMPS`](#m_packagemps) | matches M_PackageMPS_ID |
| `M_Package_ID` | [`M_Package`](#m_package) | matches M_Package_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_PackageMPS

Multi-piece packages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_PackageMPS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_PackageMPS_ID` | numeric | 10 | Record number (primary key) |
| `C_UOM_Length_ID` | numeric | 10 | UOM for Length |
| `C_UOM_Weight_ID` | numeric | 10 | UOM for Weight |
| `CreateFrom` | varchar |  | Create lines from |
| `Description` | varchar |  | Description |
| `EstimatedWeight` | numeric |  | Estimated Weight |
| `Height` | numeric |  | Height |
| `Length` | numeric |  | Length |
| `M_Package_ID` | numeric | 10 | Package |
| `Price` | numeric |  | Price |
| `Processed` | char | 1 | Processed |
| `SeqNo` | numeric | 10 | Sequence |
| `TrackingNo` | varchar |  | Tracking No |
| `Weight` | numeric |  | Weight |
| `Width` | numeric |  | Width |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_Package_ID` | [`M_Package`](#m_package) | matches M_Package_ID |

## M_Shipper

Shippers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Shipper_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Shipper_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `CreateFrom` | varchar |  | Create lines from |
| `M_ShippingProcessor_ID` | numeric | 10 | Shipping Processor |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |

## M_ShippingTransaction

Shipper system transactions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_ShippingTransaction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ShippingTransaction_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Action` | varchar |  | Action |
| `Bill_Location_ID` | numeric | 10 | Invoice Location |
| `BoxCount` | numeric | 10 | Box Count |
| `C_BP_ShippingAcct_ID` | numeric | 10 | Business Partner Shipping Account |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_UOM_Length_ID` | numeric | 10 | UOM for Length |
| `C_UOM_Weight_ID` | numeric | 10 | UOM for Weight |
| `DateReceived` | timestamp |  | Date Received |
| `DeliveryConfirmation` | char | 1 | Delivery Confirmation |
| `Description` | varchar |  | Description |
| `FOB` | varchar |  | Freight Terms |
| `FreightAmt` | numeric |  | Freight Amount |
| `FreightCharges` | varchar |  | Freight Charges |
| `Height` | numeric |  | Height |
| `HomeDeliveryPremiumDate` | timestamp |  | Date |
| `Insurance` | varchar |  | Insurance |
| `Length` | numeric |  | Length |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_Package_ID` | numeric | 10 | Package |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `M_ShippingProcessor_ID` | numeric | 10 | Shipping Processor |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `NotificationType` | varchar |  | Notification Type |
| `POReference` | varchar |  | Order Reference |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Price` | numeric |  | Price |
| `PriceActual` | numeric |  | Unit Price |
| `Processed` | char | 1 | Processed |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `ShipDate` | timestamp |  | Ship Date |
| `ShipperAccount` | varchar |  | Shipper Account Number |
| `ShippingRespMessage` | varchar |  | Response Message |
| `TrackingNo` | varchar |  | Tracking No |
| `Weight` | numeric |  | Weight |
| `Width` | numeric |  | Width |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `Bill_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_BP_ShippingAcct_ID` | [`C_BP_ShippingAcct`](01-cari.md#c_bp_shippingacct) | matches C_BP_ShippingAcct_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](#c_order) | matches C_Order_ID |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | matches M_InOut_ID |
| `M_Package_ID` | [`M_Package`](#m_package) | matches M_Package_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## M_ShippingTransactionLine

Lines of a shipper transaction

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_ShippingTransactionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_ShippingTransactionLine_ID` | numeric | 10 | Record number (primary key) |
| `C_UOM_Length_ID` | numeric | 10 | UOM for Length |
| `C_UOM_Weight_ID` | numeric | 10 | UOM for Weight |
| `Description` | varchar |  | Description |
| `Height` | numeric |  | Height |
| `Length` | numeric |  | Length |
| `M_PackageMPS_ID` | numeric | 10 | Package MPS |
| `M_ShippingTransaction_ID` | numeric | 10 | Shipping Transaction |
| `Price` | numeric |  | Price |
| `Processed` | char | 1 | Processed |
| `SeqNo` | numeric | 10 | Sequence |
| `TrackingNo` | varchar |  | Tracking No |
| `Weight` | numeric |  | Weight |
| `Width` | numeric |  | Width |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_PackageMPS_ID` | [`M_PackageMPS`](#m_packagemps) | matches M_PackageMPS_ID |
| `M_ShippingTransaction_ID` | [`M_ShippingTransaction`](#m_shippingtransaction) | matches M_ShippingTransaction_ID |

## M_Freight

Freight rates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_Freight_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Freight_ID` | numeric | 10 | Record number (primary key) |
| `C_Country_ID` | numeric | 10 | Country |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Region_ID` | numeric | 10 | Region |
| `FreightAmt` | numeric |  | Freight Amount |
| `M_FreightCategory_ID` | numeric | 10 | Freight Category |
| `M_Shipper_ID` | numeric | 10 | Shipper |
| `To_Country_ID` | numeric | 10 | To |
| `To_Region_ID` | numeric | 10 | To |
| `ValidFrom` | timestamp |  | Valid from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | matches C_Country_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Region_ID` | [`C_Region`](01-cari.md#c_region) | matches C_Region_ID |
| `M_FreightCategory_ID` | [`M_FreightCategory`](#m_freightcategory) | matches M_FreightCategory_ID |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | matches M_Shipper_ID |
| `To_Region_ID` | [`C_Region`](01-cari.md#c_region) | matches C_Region_ID |

## M_FreightCategory

Freight categories

**Primary key:** `M_FreightCategory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_FreightCategory_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |
