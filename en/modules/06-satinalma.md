# Purchasing and Requests for Quotation

[← Home](../README.md) · [Türkçe](../../moduller/06-satinalma.md) · 15 tables

| Table | Description |
|---|---|
| [`M_Requisition`](#m_requisition) | Purchase requisitions |
| [`M_RequisitionLine`](#m_requisitionline) | Purchase requisition lines |
| [`C_RfQ`](#c_rfq) | Requests for quotation |
| [`C_RfQLine`](#c_rfqline) | Request for quotation lines |
| [`C_RfQLineQty`](#c_rfqlineqty) | Quantities of an RfQ line |
| [`C_RfQResponse`](#c_rfqresponse) | Vendor responses |
| [`C_RfQResponseLine`](#c_rfqresponseline) | Lines of a vendor response |
| [`C_RfQResponseLineQty`](#c_rfqresponselineqty) | Quantities and prices of a response line |
| [`C_RfQ_Topic`](#c_rfq_topic) | RfQ topics |
| [`C_RfQ_TopicSubscriber`](#c_rfq_topicsubscriber) | Vendors subscribed to a topic |
| [`C_RfQ_TopicSubscriberOnly`](#c_rfq_topicsubscriberonly) | Product restrictions of a subscribed vendor |
| [`M_MatchPO`](#m_matchpo) | Matching of orders, receipts and invoices |
| [`M_MatchInv`](#m_matchinv) | Matching of receipts and invoices |
| [`C_LandedCost`](#c_landedcost) | Landed costs (freight, customs and so on) |
| [`C_LandedCostAllocation`](#c_landedcostallocation) | Allocation of landed costs to products |

## M_Requisition

Purchase requisitions

**Primary key:** `M_Requisition_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_Requisition_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `DateDoc` | timestamp |  | Document Date |
| `DateRequired` | timestamp |  | Date Required |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `Help` | varchar |  | Comment/Help |
| `IsApproved` | char | 1 | Approved |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Posted` | char | 1 | Posted |
| `PriorityRule` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `TotalLines` | numeric |  | Total Lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |

## M_RequisitionLine

Purchase requisition lines

**Primary key:** `M_RequisitionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_RequisitionLine_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_UOM_ID` | numeric | 10 | UOM |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Requisition_ID` | numeric | 10 | Requisition |
| `PriceActual` | numeric |  | Unit Price |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Requisition_ID` | [`M_Requisition`](#m_requisition) | matches M_Requisition_ID |

## C_RfQ

Requests for quotation

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RfQ_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQ_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Order_ID` | numeric | 10 | Order |
| `C_RfQ_Topic_ID` | numeric | 10 | RfQ Topic |
| `DateResponse` | timestamp |  | Response Date |
| `DateWorkComplete` | timestamp |  | Work Complete |
| `DateWorkStart` | timestamp |  | Work Start |
| `DeliveryDays` | numeric | 10 | Delivery Days |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `Help` | varchar |  | Comment/Help |
| `IsQuoteAllQty` | char | 1 | Quote All Quantities |
| `IsQuoteTotalAmt` | char | 1 | Quote Total Amt |
| `IsSelfService` | char | 1 | Self-Service |
| `Margin` | numeric |  | Margin % |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |
| `QuoteType` | varchar |  | RfQ Type |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_RfQ_Topic_ID` | [`C_RfQ_Topic`](#c_rfq_topic) | matches C_RfQ_Topic_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_RfQLine

Request for quotation lines

**Primary key:** `C_RfQLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQLine_ID` | numeric | 10 | Record number (primary key) |
| `C_RfQ_ID` | numeric | 10 | RfQ |
| `DateWorkComplete` | timestamp |  | Work Complete |
| `DateWorkStart` | timestamp |  | Work Start |
| `DeliveryDays` | numeric | 10 | Delivery Days |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RfQ_ID` | [`C_RfQ`](#c_rfq) | matches C_RfQ_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_RfQLineQty

Quantities of an RfQ line

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RfQLineQty_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQLineQty_ID` | numeric | 10 | Record number (primary key) |
| `BestResponseAmt` | numeric |  | Best Response Amount |
| `C_RfQLine_ID` | numeric | 10 | RfQ Line |
| `C_UOM_ID` | numeric | 10 | UOM |
| `IsOfferQty` | char | 1 | Is it an offer quantity? |
| `IsPurchaseQty` | char | 1 | Is it a purchase quantity? |
| `Margin` | numeric |  | Margin % |
| `OfferAmt` | numeric |  | Offer Amount |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RfQLine_ID` | [`C_RfQLine`](#c_rfqline) | matches C_RfQLine_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |

## C_RfQResponse

Vendor responses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RfQResponse_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQResponse_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Order_ID` | numeric | 10 | Order |
| `C_RfQ_ID` | numeric | 10 | RfQ |
| `DateResponse` | timestamp |  | Response Date |
| `DateWorkComplete` | timestamp |  | Work Complete |
| `DateWorkStart` | timestamp |  | Work Start |
| `DeliveryDays` | numeric | 10 | Delivery Days |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsComplete` | char | 1 | Complete |
| `IsSelectedWinner` | char | 1 | Selected Winner |
| `IsSelfService` | char | 1 | Self-Service |
| `Name` | varchar |  | Name |
| `Price` | numeric |  | Price |
| `Processed` | char | 1 | Processed |
| `Ranking` | numeric | 10 | Ranking |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_RfQ_ID` | [`C_RfQ`](#c_rfq) | matches C_RfQ_ID |

## C_RfQResponseLine

Lines of a vendor response

**Primary key:** `C_RfQResponseLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQResponseLine_ID` | numeric | 10 | Record number (primary key) |
| `C_RfQLine_ID` | numeric | 10 | RfQ Line |
| `C_RfQResponse_ID` | numeric | 10 | RfQ Response |
| `DateWorkComplete` | timestamp |  | Work Complete |
| `DateWorkStart` | timestamp |  | Work Start |
| `DeliveryDays` | numeric | 10 | Delivery Days |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsSelectedWinner` | char | 1 | Selected Winner |
| `IsSelfService` | char | 1 | Self-Service |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RfQLine_ID` | [`C_RfQLine`](#c_rfqline) | matches C_RfQLine_ID |
| `C_RfQResponse_ID` | [`C_RfQResponse`](#c_rfqresponse) | matches C_RfQResponse_ID |

## C_RfQResponseLineQty

Quantities and prices of a response line

**Primary key:** `C_RfQResponseLineQty_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQResponseLineQty_ID` | numeric | 10 | Record number (primary key) |
| `C_RfQLineQty_ID` | numeric | 10 | RfQ Line Quantity |
| `C_RfQResponseLine_ID` | numeric | 10 | RfQ Response Line |
| `Discount` | numeric |  | Discount % |
| `Price` | numeric |  | Price |
| `Ranking` | numeric | 10 | Ranking |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RfQLineQty_ID` | [`C_RfQLineQty`](#c_rfqlineqty) | matches C_RfQLineQty_ID |
| `C_RfQResponseLine_ID` | [`C_RfQResponseLine`](#c_rfqresponseline) | matches C_RfQResponseLine_ID |

## C_RfQ_Topic

RfQ topics

**Primary key:** `C_RfQ_Topic_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQ_Topic_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `Description` | varchar |  | Description |
| `IsSelfService` | char | 1 | Self-Service |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |

## C_RfQ_TopicSubscriber

Vendors subscribed to a topic

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RfQ_TopicSubscriber_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQ_TopicSubscriber_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_RfQ_Topic_ID` | numeric | 10 | RfQ Topic |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_RfQ_Topic_ID` | [`C_RfQ_Topic`](#c_rfq_topic) | matches C_RfQ_Topic_ID |

## C_RfQ_TopicSubscriberOnly

Product restrictions of a subscribed vendor

**Primary key:** `C_RfQ_TopicSubscriberOnly_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RfQ_TopicSubscriberOnly_ID` | numeric | 10 | Record number (primary key) |
| `C_RfQ_TopicSubscriber_ID` | numeric | 10 | RfQ Subscriber |
| `Description` | varchar |  | Description |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RfQ_TopicSubscriber_ID` | [`C_RfQ_TopicSubscriber`](#c_rfq_topicsubscriber) | matches C_RfQ_TopicSubscriber_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_MatchPO

Matching of orders, receipts and invoices

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_MatchPO_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_MatchPO_ID` | numeric | 10 | Record number (primary key) |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `DateAcct` | timestamp |  | Account Date |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Product_ID` | numeric | 10 | Product |
| `Posted` | char | 1 | Posted |
| `PriceMatchDifference` | numeric |  | Price Match Difference |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Qty` | numeric |  | Quantity |
| `Reversal_ID` | numeric | 10 | Reversal ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## M_MatchInv

Matching of receipts and invoices

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `M_MatchInv_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `M_MatchInv_ID` | numeric | 10 | Record number (primary key) |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `DateAcct` | timestamp |  | Account Date |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Product_ID` | numeric | 10 | Product |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Qty` | numeric |  | Quantity |
| `Reversal_ID` | numeric | 10 | Reversal ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_LandedCost

Landed costs (freight, customs and so on)

**Primary key:** `C_LandedCost_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_LandedCost_ID` | numeric | 10 | Record number (primary key) |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `Description` | varchar |  | Description |
| `LandedCostDistribution` | varchar |  | Cost Distribution (`C` costs, `L` line, `Q` quantity, `V` volume, `W` weight) |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_Product_ID` | numeric | 10 | Product |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | matches M_CostElement_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | matches M_InOut_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_LandedCostAllocation

Allocation of landed costs to products

**Primary key:** `C_LandedCostAllocation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_LandedCostAllocation_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `Base` | numeric |  | Base |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_CostElement_ID` | numeric | 10 | Cost Element |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Product_ID` | numeric | 10 | Product |
| `Qty` | numeric |  | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | matches C_InvoiceLine_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | matches M_CostElement_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
