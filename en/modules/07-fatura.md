# Invoices and Taxes

[← Home](../README.md) · [Türkçe](../../moduller/07-fatura.md) · 46 tables

| Table | Description |
|---|---|
| [`C_Invoice`](#c_invoice) | Sales and purchase invoices |
| [`C_InvoiceLine`](#c_invoiceline) | Invoice lines |
| [`C_InvoiceTax`](#c_invoicetax) | Tax totals of an invoice |
| [`C_InvoicePaySchedule`](#c_invoicepayschedule) | Payment schedule of an invoice |
| [`C_InvoiceBatch`](#c_invoicebatch) | Invoice batches |
| [`C_InvoiceBatchLine`](#c_invoicebatchline) | Lines of an invoice batch |
| [`C_InvoiceSchedule`](#c_invoiceschedule) | Invoice schedules |
| [`C_PaymentTerm`](#c_paymentterm) | Payment terms |
| [`C_PaySchedule`](#c_payschedule) | Instalments of a payment term |
| [`C_Tax`](#c_tax) | Tax rates |
| [`C_Tax_Acct`](#c_tax_acct) | Ledger accounts of a tax |
| [`C_TaxCategory`](#c_taxcategory) | Tax categories |
| [`C_TaxBase`](#c_taxbase) | Tax base types |
| [`C_TaxDefinition`](#c_taxdefinition) | Tax determination rules |
| [`C_TaxGroup`](#c_taxgroup) | Tax groups |
| [`C_TaxType`](#c_taxtype) | Tax types |
| [`C_TaxPostal`](#c_taxpostal) | Taxes by postcode |
| [`C_TaxDeclaration`](#c_taxdeclaration) | Tax declarations |
| [`C_TaxDeclarationLine`](#c_taxdeclarationline) | Tax declaration lines |
| [`C_TaxDeclarationAcct`](#c_taxdeclarationacct) | Ledger entries of a tax declaration |
| [`C_Withholding`](#c_withholding) | Withholding definitions |
| [`C_Withholding_Acct`](#c_withholding_acct) | Ledger accounts of a withholding |
| [`C_Charge`](#c_charge) | Charges |
| [`C_Charge_Acct`](#c_charge_acct) | Ledger accounts of a charge |
| [`C_ChargeType`](#c_chargetype) | Charge types |
| [`C_ChargeType_DocType`](#c_chargetype_doctype) | Document types a charge type applies to |
| [`C_Dunning`](#c_dunning) | Dunning definitions |
| [`C_DunningLevel`](#c_dunninglevel) | Dunning levels |
| [`C_DunningRun`](#c_dunningrun) | Dunning runs |
| [`C_DunningRunEntry`](#c_dunningrunentry) | Dunning entries by business partner |
| [`C_DunningRunLine`](#c_dunningrunline) | Invoices of a dunning entry |
| [`C_RevenueRecognition`](#c_revenuerecognition) | Revenue recognition methods |
| [`C_RevenueRecognition_Plan`](#c_revenuerecognition_plan) | Revenue recognition plans |
| [`C_RevenueRecognition_Run`](#c_revenuerecognition_run) | Revenue recognition runs |
| [`C_RevenueRecog_Service`](#c_revenuerecog_service) | Revenue recognition by service |
| [`C_Commission`](#c_commission) | Commission definitions |
| [`C_CommissionLine`](#c_commissionline) | Commission lines |
| [`C_CommissionRun`](#c_commissionrun) | Commission runs |
| [`C_CommissionAmt`](#c_commissionamt) | Commission amounts |
| [`C_CommissionDetail`](#c_commissiondetail) | Commission details |
| [`C_Recurring`](#c_recurring) | Recurring documents |
| [`C_Recurring_Run`](#c_recurring_run) | Recurring document runs |
| [`C_RecurringGroup`](#c_recurringgroup) | Recurring document groups |
| [`C_Subscription`](#c_subscription) | Subscriptions |
| [`C_SubscriptionType`](#c_subscriptiontype) | Subscription types |
| [`C_Subscription_Delivery`](#c_subscription_delivery) | Subscription deliveries |

## C_Invoice

Sales and purchase invoices

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Invoice_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Invoice_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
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
| `C_DunningLevel_ID` | numeric | 10 | Dunning Level |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_Order_ID` | numeric | 10 | Order |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CopyFrom` | varchar |  | Copy From |
| `CreateFrom` | varchar |  | Create lines from |
| `CreateLinesFrom` | varchar |  | Create lines from |
| `CurrencyRate` | numeric |  | Ratio |
| `DateAcct` | timestamp |  | Account Date |
| `DateInvoiced` | timestamp |  | Date Invoiced |
| `DateOrdered` | timestamp |  | Date Ordered |
| `DatePrinted` | timestamp |  | Date Printed |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocBaseType` | varchar |  | Document Base Type |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `GenerateTo` | varchar |  | Generate To |
| `GrandTotal` | numeric |  | Grand Total |
| `InvoiceCollectionType` | varchar |  | Collection Status (`C` collection agency, `D` dunning, `L` legal procedure, `U` uncollectable) |
| `IsApproved` | char | 1 | Approved |
| `IsDiscountPrinted` | char | 1 | Discount Printed |
| `IsFixedAssetInvoice` | char | 1 | Is Fixed Asset Invoice |
| `IsInDispute` | char | 1 | In Dispute |
| `IsOverrideCurrencyRate` | char | 1 | Override Currency Conversion Rate |
| `IsPaid` | char | 1 | Paid? (`Y` fully settled) |
| `IsPayScheduleValid` | char | 1 | Pay Schedule valid |
| `IsPrinted` | char | 1 | Printed |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsSelfService` | char | 1 | Self-Service |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `IsTransferred` | char | 1 | Transferred |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_RMA_ID` | numeric | 10 | RMA |
| `POReference` | varchar |  | Order Reference |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `SendEMail` | char | 1 | Send EMail |
| `TotalLines` | numeric |  | Total Lines |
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
| `C_CashLine_ID` | [`C_CashLine`](08-odeme.md#c_cashline) | matches C_CashLine_ID |
| `C_CashPlanLine_ID` | [`C_CashPlanLine`](08-odeme.md#c_cashplanline) | matches C_CashPlanLine_ID |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | matches C_DunningLevel_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | matches C_PaymentTerm_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | matches M_RMA_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_InvoiceLine

Invoice lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_InvoiceLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_InvoiceLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_Asset_Group_ID` | numeric | 10 | Asset Group |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_CapvsExp` | varchar |  | Capital/Expense |
| `A_CreateAsset` | char | 1 | Create Asset |
| `A_Processed` | char | 1 | Processed |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_Tax_ID` | numeric | 10 | Tax |
| `C_UOM_ID` | numeric | 10 | UOM |
| `Description` | varchar |  | Description |
| `IsDescription` | char | 1 | Description Only |
| `IsFixedAssetInvoice` | char | 1 | Is Fixed Asset Invoice |
| `IsPrinted` | char | 1 | Printed |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `LineTotalAmt` | numeric |  | Line Total |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_InOutLine_ID` | numeric | 10 | Shipment/Receipt Line |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RMALine_ID` | numeric | 10 | RMA Line |
| `PriceActual` | numeric |  | Unit Price |
| `PriceEntered` | numeric |  | Price |
| `PriceLimit` | numeric |  | Limit Price |
| `PriceList` | numeric |  | List Price |
| `Processed` | char | 1 | Processed |
| `QtyEntered` | numeric |  | Quantity |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `S_ResourceAssignment_ID` | numeric | 10 | Resource Assignment |
| `TaxAmt` | numeric |  | Tax Amount |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | matches A_Asset_Group_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | matches M_InOutLine_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RMALine_ID` | [`M_RMALine`](05-siparis.md#m_rmaline) | matches M_RMALine_ID |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | matches S_ResourceAssignment_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_InvoiceTax

Tax totals of an invoice

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_TaxProvider_ID` | numeric | 10 | Tax Provider |
| `C_Tax_ID` | numeric | 10 | Tax |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `Processed` | char | 1 | Processed |
| `TaxAmt` | numeric |  | Tax Amount |
| `TaxBaseAmt` | numeric |  | Tax base Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |

## C_InvoicePaySchedule

Payment schedule of an invoice

**Primary key:** `C_InvoicePaySchedule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_InvoicePaySchedule_ID` | numeric | 10 | Record number (primary key) |
| `C_Invoice_ID` | numeric | 10 | Invoice |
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
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_PaySchedule_ID` | [`C_PaySchedule`](#c_payschedule) | matches C_PaySchedule_ID |

## C_InvoiceBatch

Invoice batches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_InvoiceBatch_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_InvoiceBatch_ID` | numeric | 10 | Record number (primary key) |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_Currency_ID` | numeric | 10 | Currency |
| `ControlAmt` | numeric |  | Control Amount |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `Processed` | char | 1 | Processed |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_InvoiceBatchLine

Lines of an invoice batch

**Primary key:** `C_InvoiceBatchLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_InvoiceBatchLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_InvoiceBatch_ID` | numeric | 10 | Invoice Batch |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Project_ID` | numeric | 10 | Project |
| `C_Tax_ID` | numeric | 10 | Tax |
| `DateAcct` | timestamp |  | Account Date |
| `DateInvoiced` | timestamp |  | Date Invoiced |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `Line` | numeric | 10 | Line No |
| `LineNetAmt` | numeric |  | Line Amount |
| `LineTotalAmt` | numeric |  | Line Total |
| `PriceEntered` | numeric |  | Price |
| `Processed` | char | 1 | Processed |
| `QtyEntered` | numeric |  | Quantity |
| `TaxAmt` | numeric |  | Tax Amount |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_InvoiceBatch_ID` | [`C_InvoiceBatch`](#c_invoicebatch) | matches C_InvoiceBatch_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_InvoiceSchedule

Invoice schedules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_InvoiceSchedule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_InvoiceSchedule_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `Description` | varchar |  | Description |
| `InvoiceDay` | numeric | 10 | Invoice Day |
| `InvoiceFrequency` | varchar |  | Invoice Frequency (`D` daily, `M` monthly, `T` twice monthly, `W` weekly) |
| `InvoiceWeekDay` | varchar |  | Invoice Week Day (`1` monday, `2` tuesday, `3` wednesday, `4` thursday, `5` friday, `6` saturday, `7` sunday) |
| `IsAmount` | char | 1 | Amount Limit |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

## C_PaymentTerm

Payment terms

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaymentTerm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaymentTerm_ID` | numeric | 10 | Record number (primary key) |
| `AfterDelivery` | char | 1 | After Delivery |
| `Description` | varchar |  | Description |
| `Discount` | numeric |  | Discount % |
| `Discount2` | numeric |  | Discount 2 % |
| `DiscountDays` | numeric | 10 | Discount Days |
| `DiscountDays2` | numeric | 10 | Discount Days 2 |
| `DocumentNote` | varchar |  | Document Note |
| `FixMonthCutoff` | numeric | 10 | Fix month cutoff |
| `FixMonthDay` | numeric | 10 | Fix month day |
| `FixMonthOffset` | numeric | 10 | Fix month offset |
| `GraceDays` | numeric | 10 | Grace Days |
| `IsDefault` | char | 1 | Default |
| `IsDueFixed` | char | 1 | Fixed due date |
| `IsNextBusinessDay` | char | 1 | Next Business Day |
| `IsValid` | char | 1 | Valid |
| `Name` | varchar |  | Name |
| `NetDays` | numeric | 10 | Net Days |
| `PaymentTermUsage` | varchar |  | Payment Term Usage (`B` both, `P` purchases, `S` sales) |
| `Value` | varchar |  | Search Key |

## C_PaySchedule

Instalments of a payment term

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaySchedule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaySchedule_ID` | numeric | 10 | Record number (primary key) |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `Discount` | numeric |  | Discount % |
| `DiscountDays` | numeric | 10 | Discount Days |
| `GraceDays` | numeric | 10 | Grace Days |
| `IsValid` | char | 1 | Valid |
| `NetDays` | numeric | 10 | Net Days |
| `Percentage` | numeric |  | Percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | matches C_PaymentTerm_ID |

## C_Tax

Tax rates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Tax_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Tax_ID` | numeric | 10 | Record number (primary key) |
| `AD_Rule_ID` | numeric | 10 | Rule |
| `C_Country_ID` | numeric | 10 | Country |
| `C_Region_ID` | numeric | 10 | Region |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_TaxProvider_ID` | numeric | 10 | Tax Provider |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `IsDocumentLevel` | char | 1 | Document Level |
| `IsSalesTax` | char | 1 | Sales Tax |
| `IsSummary` | char | 1 | Summary Level |
| `IsTaxExempt` | char | 1 | SO Tax exempt |
| `Name` | varchar |  | Name |
| `Parent_Tax_ID` | numeric | 10 | Parent Tax |
| `Rate` | numeric |  | Ratio |
| `SOPOType` | varchar |  | SO/PO Type (`B` both, `P` purchase tax, `S` sales tax) |
| `TaxIndicator` | varchar |  | Tax Indicator |
| `TaxPostingIndicator` | varchar |  | Posting Indicator |
| `To_Country_ID` | numeric | 10 | To |
| `To_Region_ID` | numeric | 10 | To |
| `ValidFrom` | timestamp |  | Valid from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Rule_ID` | [`AD_Rule`](18-sozluk.md#ad_rule) | matches AD_Rule_ID |
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | matches C_Country_ID |
| `C_Region_ID` | [`C_Region`](01-cari.md#c_region) | matches C_Region_ID |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | matches C_TaxCategory_ID |
| `To_Region_ID` | [`C_Region`](01-cari.md#c_region) | matches C_Region_ID |

## C_Tax_Acct

Ledger accounts of a tax

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Tax_ID` | numeric | 10 | Tax |
| `T_Credit_Acct` | numeric | 10 | Tax Credit |
| `T_Due_Acct` | numeric | 10 | Tax Due |
| `T_Expense_Acct` | numeric | 10 | Tax Expense |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |
| `T_Credit_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `T_Due_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `T_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_TaxCategory

Tax categories

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_TaxCategory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxCategory_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

## C_TaxBase

Tax base types

**Primary key:** `C_TaxBase_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxBase_ID` | numeric | 10 | Record number (primary key) |
| `Base` | varchar |  | Base (`C` cost, `P` price, `Q` quantity, `W` weight) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Percentage` | numeric | 10 | Percentage |
| `Value` | varchar |  | Search Key |

## C_TaxDefinition

Tax determination rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_TaxDefinition_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxDefinition_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgType_ID` | numeric | 10 | Organization Type |
| `C_BP_Group_ID` | numeric | 10 | Business Partner Group |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_TaxBase_ID` | numeric | 10 | Tax Base |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `C_TaxGroup_ID` | numeric | 10 | Tax Group |
| `C_TaxType_ID` | numeric | 10 | Tax Type |
| `C_Tax_ID` | numeric | 10 | Tax |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsInvoiced` | char | 1 | Invoiced |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `SeqNo` | numeric | 10 | Sequence |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_OrgType_ID` | [`AD_OrgType`](17-sistem.md#ad_orgtype) | matches AD_OrgType_ID |
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | matches C_BP_Group_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_TaxBase_ID` | [`C_TaxBase`](#c_taxbase) | matches C_TaxBase_ID |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | matches C_TaxCategory_ID |
| `C_TaxGroup_ID` | [`C_TaxGroup`](#c_taxgroup) | matches C_TaxGroup_ID |
| `C_TaxType_ID` | [`C_TaxType`](#c_taxtype) | matches C_TaxType_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_TaxGroup

Tax groups

**Primary key:** `C_TaxGroup_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxGroup_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_TaxType

Tax types

**Primary key:** `C_TaxType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_TaxPostal

Taxes by postcode

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_TaxPostal_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxPostal_ID` | numeric | 10 | Record number (primary key) |
| `C_Tax_ID` | numeric | 10 | Tax |
| `Postal` | varchar |  | ZIP |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |

## C_TaxDeclaration

Tax declarations

**Primary key:** `C_TaxDeclaration_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxDeclaration_ID` | numeric | 10 | Record number (primary key) |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |

## C_TaxDeclarationLine

Tax declaration lines

**Primary key:** `C_TaxDeclarationLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxDeclarationLine_ID` | numeric | 10 | Record number (primary key) |
| `C_AllocationLine_ID` | numeric | 10 | Allocation Line |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_TaxDeclaration_ID` | numeric | 10 | Tax Declaration |
| `C_Tax_ID` | numeric | 10 | Tax |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `IsManual` | char | 1 | Manual |
| `Line` | numeric | 10 | Line No |
| `TaxAmt` | numeric |  | Tax Amount |
| `TaxBaseAmt` | numeric |  | Tax base Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AllocationLine_ID` | [`C_AllocationLine`](08-odeme.md#c_allocationline) | matches C_AllocationLine_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_TaxDeclaration_ID` | [`C_TaxDeclaration`](#c_taxdeclaration) | matches C_TaxDeclaration_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |

## C_TaxDeclarationAcct

Ledger entries of a tax declaration

**Primary key:** `C_TaxDeclarationAcct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_TaxDeclarationAcct_ID` | numeric | 10 | Record number (primary key) |
| `Account_ID` | numeric | 10 | Account |
| `AmtAcctCr` | numeric |  | Accounted Credit |
| `AmtAcctDr` | numeric |  | Accounted Debit |
| `AmtSourceCr` | numeric |  | Source Credit |
| `AmtSourceDr` | numeric |  | Source Debit |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_TaxDeclaration_ID` | numeric | 10 | Tax Declaration |
| `C_Tax_ID` | numeric | 10 | Tax |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `Fact_Acct_ID` | numeric | 10 | Accounting Fact |
| `Line` | numeric | 10 | Line No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_TaxDeclaration_ID` | [`C_TaxDeclaration`](#c_taxdeclaration) | matches C_TaxDeclaration_ID |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | matches C_Tax_ID |
| `Fact_Acct_ID` | [`Fact_Acct`](09-muhasebe.md#fact_acct) | matches Fact_Acct_ID |

## C_Withholding

Withholding definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Withholding_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Withholding_ID` | numeric | 10 | Record number (primary key) |
| `Beneficiary` | numeric | 10 | Beneficiary |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `Description` | varchar |  | Description |
| `FixAmt` | numeric |  | Fix amount |
| `IsPercentWithholding` | char | 1 | Percent withholding |
| `IsTaxWithholding` | char | 1 | Tax withholding |
| `MaxAmt` | numeric |  | Max Amount |
| `MinAmt` | numeric |  | Min Amount |
| `Name` | varchar |  | Name |
| `Percent` | numeric |  | Percent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Beneficiary` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | matches C_PaymentTerm_ID |

## C_Withholding_Acct

Ledger accounts of a withholding

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Withholding_ID` | numeric | 10 | Withholding |
| `Withholding_Acct` | numeric | 10 | Withholding |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Withholding_ID` | [`C_Withholding`](#c_withholding) | matches C_Withholding_ID |
| `Withholding_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_Charge

Charges

**Primary key:** `C_Charge_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Charge_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_ChargeType_ID` | numeric | 10 | Expense Type |
| `C_TaxCategory_ID` | numeric | 10 | Tax Category |
| `ChargeAmt` | numeric |  | Charge amount |
| `Description` | varchar |  | Description |
| `IsExcludedFromDiscount` | char | 1 | Exclude from Payment Discount |
| `IsSameCurrency` | char | 1 | Same Currency |
| `IsSameTax` | char | 1 | Same Tax |
| `IsTaxIncluded` | char | 1 | Price includes Tax |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_ChargeType_ID` | [`C_ChargeType`](#c_chargetype) | matches C_ChargeType_ID |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | matches C_TaxCategory_ID |

## C_Charge_Acct

Ledger accounts of a charge

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Charge_ID` | numeric | 10 | Charge |
| `Ch_Expense_Acct` | numeric | 10 | Charge Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | matches C_Charge_ID |
| `Ch_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_ChargeType

Charge types

**Primary key:** `C_ChargeType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ChargeType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_ChargeType_DocType

Document types a charge type applies to

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ChargeType_ID` | numeric | 10 | Expense Type |
| `C_DocType_ID` | numeric | 10 | Document Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ChargeType_ID` | [`C_ChargeType`](#c_chargetype) | matches C_ChargeType_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |

## C_Dunning

Dunning definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Dunning_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Dunning_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

## C_DunningLevel

Dunning levels

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DunningLevel_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DunningLevel_ID` | numeric | 10 | Record number (primary key) |
| `C_Dunning_ID` | numeric | 10 | Dunning |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `ChargeFee` | char | 1 | Charge fee |
| `ChargeInterest` | char | 1 | Charge Interest |
| `DaysAfterDue` | numeric |  | Days after due date |
| `DaysBetweenDunning` | numeric | 10 | Days between dunning |
| `Description` | varchar |  | Description |
| `InterestPercent` | numeric |  | Interest in percent |
| `InvoiceCollectionType` | varchar |  | Collection Status (`C` collection agency, `D` dunning, `L` legal procedure, `U` uncollectable) |
| `IsSetCreditStop` | char | 1 | Credit Stop |
| `IsShowAllDue` | char | 1 | Show All Due |
| `IsShowNotDue` | char | 1 | Show Not Due |
| `Name` | varchar |  | Name |
| `Note` | varchar |  | Note |
| `PrintName` | varchar |  | Print Text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Dunning_ID` | [`C_Dunning`](#c_dunning) | matches C_Dunning_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | matches C_PaymentTerm_ID |

## C_DunningRun

Dunning runs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DunningRun_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DunningRun_ID` | numeric | 10 | Record number (primary key) |
| `C_DunningLevel_ID` | numeric | 10 | Dunning Level |
| `C_Dunning_ID` | numeric | 10 | Dunning |
| `Description` | varchar |  | Description |
| `DunningDate` | timestamp |  | Dunning Date |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | matches C_DunningLevel_ID |
| `C_Dunning_ID` | [`C_Dunning`](#c_dunning) | matches C_Dunning_ID |

## C_DunningRunEntry

Dunning entries by business partner

**Primary key:** `C_DunningRunEntry_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DunningRunEntry_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Amt` | numeric |  | Amount |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DunningLevel_ID` | numeric | 10 | Dunning Level |
| `C_DunningRun_ID` | numeric | 10 | Dunning Run |
| `Note` | varchar |  | Note |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | matches C_DunningLevel_ID |
| `C_DunningRun_ID` | [`C_DunningRun`](#c_dunningrun) | matches C_DunningRun_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_DunningRunLine

Invoices of a dunning entry

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DunningRunLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DunningRunLine_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `C_DunningRunEntry_ID` | numeric | 10 | Dunning Run Entry |
| `C_InvoicePaySchedule_ID` | numeric | 10 | Invoice Payment Schedule |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Payment_ID` | numeric | 10 | Payment |
| `ConvertedAmt` | numeric |  | Converted Amount |
| `DaysDue` | numeric | 10 | Days due |
| `InterestAmt` | numeric |  | Interest Amount |
| `IsInDispute` | char | 1 | In Dispute |
| `OpenAmt` | numeric |  | Open Amount |
| `Processed` | char | 1 | Processed |
| `TimesDunned` | numeric | 10 | Times Dunned |
| `TotalAmt` | numeric |  | Total Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_DunningRunEntry_ID` | [`C_DunningRunEntry`](#c_dunningrunentry) | matches C_DunningRunEntry_ID |
| `C_InvoicePaySchedule_ID` | [`C_InvoicePaySchedule`](#c_invoicepayschedule) | matches C_InvoicePaySchedule_ID |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |

## C_RevenueRecognition

Revenue recognition methods

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RevenueRecognition_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RevenueRecognition_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsTimeBased` | char | 1 | Time based |
| `Name` | varchar |  | Name |

## C_RevenueRecognition_Plan

Revenue recognition plans

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RevenueRecognition_Plan_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_RevenueRecognition_ID` | numeric | 10 | Revenue Recognition |
| `P_Revenue_Acct` | numeric | 10 | Product Revenue |
| `TotalAmt` | numeric |  | Total Amount |
| `UnEarnedRevenue_Acct` | numeric | 10 | Unearned Revenue |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](#c_revenuerecognition) | matches C_RevenueRecognition_ID |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_RevenueRecognition_Run

Revenue recognition runs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_RevenueRecognition_Run_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RevenueRecognition_Run_ID` | numeric | 10 | Record number (primary key) |
| `C_RevenueRecog_Service_ID` | numeric | 10 | Revenue Recognition Service |
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Revenue Recognition Plan |
| `GL_Journal_ID` | numeric | 10 | Journal |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RevenueRecog_Service_ID` | [`C_RevenueRecog_Service`](#c_revenuerecog_service) | matches C_RevenueRecog_Service_ID |
| `C_RevenueRecognition_Plan_ID` | [`C_RevenueRecognition_Plan`](#c_revenuerecognition_plan) | matches C_RevenueRecognition_Plan_ID |
| `GL_Journal_ID` | [`GL_Journal`](09-muhasebe.md#gl_journal) | matches GL_Journal_ID |

## C_RevenueRecog_Service

Revenue recognition by service

**Primary key:** `C_RevenueRecog_Service_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RevenueRecog_Service_ID` | numeric | 10 | Record number (primary key) |
| `C_RevenueRecognition_ID` | numeric | 10 | Revenue Recognition |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `Percent` | numeric |  | Percent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](#c_revenuerecognition) | matches C_RevenueRecognition_ID |

## C_Commission

Commission definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Commission_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Commission_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_Currency_ID` | numeric | 10 | Currency |
| `CreateFrom` | varchar |  | Create lines from |
| `DateLastRun` | timestamp |  | Date Last Run |
| `Description` | varchar |  | Description |
| `DocBasisType` | varchar |  | Calculation Basis (`I` invoice, `O` order, `R` receipt) |
| `FrequencyType` | varchar |  | Frequency Type (`M` monthly, `Q` quarterly, `W` weekly, `Y` yearly) |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | matches C_Charge_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_CommissionLine

Commission lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_CommissionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CommissionLine_ID` | numeric | 10 | Record number (primary key) |
| `AmtMultiplier` | numeric |  | Multiplier Amount |
| `AmtSubtract` | numeric |  | Subtract Amount |
| `C_BP_Group_ID` | numeric | 10 | Business Partner Group |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Commission_ID` | numeric | 10 | Commission |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `Description` | varchar |  | Description |
| `IsPositiveOnly` | char | 1 | Positive only |
| `Line` | numeric | 10 | Line No |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `Org_ID` | numeric | 10 | Organization |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | matches C_BP_Group_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Commission_ID` | [`C_Commission`](#c_commission) | matches C_Commission_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_CommissionRun

Commission runs

**Primary key:** `C_CommissionRun_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CommissionRun_ID` | numeric | 10 | Record number (primary key) |
| `C_Commission_ID` | numeric | 10 | Commission |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `GrandTotal` | numeric |  | Grand Total |
| `Processed` | char | 1 | Processed |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Commission_ID` | [`C_Commission`](#c_commission) | matches C_Commission_ID |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |

## C_CommissionAmt

Commission amounts

**Primary key:** `C_CommissionAmt_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CommissionAmt_ID` | numeric | 10 | Record number (primary key) |
| `ActualQty` | numeric |  | Actual Quantity |
| `C_CommissionLine_ID` | numeric | 10 | Commission Line |
| `C_CommissionRun_ID` | numeric | 10 | Commission Run |
| `CommissionAmt` | numeric |  | Commission Amount |
| `ConvertedAmt` | numeric |  | Converted Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CommissionLine_ID` | [`C_CommissionLine`](#c_commissionline) | matches C_CommissionLine_ID |
| `C_CommissionRun_ID` | [`C_CommissionRun`](#c_commissionrun) | matches C_CommissionRun_ID |

## C_CommissionDetail

Commission details

**Primary key:** `C_CommissionDetail_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CommissionDetail_ID` | numeric | 10 | Record number (primary key) |
| `ActualAmt` | numeric |  | Actual Amount |
| `ActualQty` | numeric |  | Actual Quantity |
| `C_CommissionAmt_ID` | numeric | 10 | Commission Amount |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_InvoiceLine_ID` | numeric | 10 | Invoice Line |
| `C_OrderLine_ID` | numeric | 10 | Sales Order Line |
| `ConvertedAmt` | numeric |  | Converted Amount |
| `Info` | varchar |  | Info |
| `Reference` | varchar |  | Reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CommissionAmt_ID` | [`C_CommissionAmt`](#c_commissionamt) | matches C_CommissionAmt_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | matches C_InvoiceLine_ID |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | matches C_OrderLine_ID |

## C_Recurring

Recurring documents

**Primary key:** `C_Recurring_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Recurring_ID` | numeric | 10 | Record number (primary key) |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `C_RecurringGroup_ID` | numeric | 10 | Recurring Group |
| `DateLastRun` | timestamp |  | Date Last Run |
| `DateNextRun` | timestamp |  | Date Next Run |
| `Description` | varchar |  | Description |
| `Frequency` | numeric | 10 | Frequency |
| `FrequencyType` | varchar |  | Frequency Type (`D` daily, `M` monthly, `Q` quarterly, `W` weekly) |
| `GL_JournalBatch_ID` | numeric | 10 | Journal Batch |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `RecurringType` | varchar |  | Recurring Type (`G` GL journal, `I` invoice, `J` project, `O` order, `P` payment) |
| `RunsMax` | numeric | 10 | Maximum Runs |
| `RunsRemaining` | numeric | 10 | Remaining Runs |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_RecurringGroup_ID` | [`C_RecurringGroup`](#c_recurringgroup) | matches C_RecurringGroup_ID |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | matches GL_JournalBatch_ID |

## C_Recurring_Run

Recurring document runs

**Primary key:** `C_Recurring_Run_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Recurring_Run_ID` | numeric | 10 | Record number (primary key) |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `C_Recurring_ID` | numeric | 10 | Recurring |
| `DateDoc` | timestamp |  | Document Date |
| `GL_JournalBatch_ID` | numeric | 10 | Journal Batch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_Recurring_ID` | [`C_Recurring`](#c_recurring) | matches C_Recurring_ID |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | matches GL_JournalBatch_ID |

## C_RecurringGroup

Recurring document groups

**Primary key:** `C_RecurringGroup_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_RecurringGroup_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_Subscription

Subscriptions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Subscription_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Subscription_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_SubscriptionType_ID` | numeric | 10 | Subscription Type |
| `IsDue` | char | 1 | Due |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `PaidUntilDate` | timestamp |  | Paid Until |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_SubscriptionType_ID` | [`C_SubscriptionType`](#c_subscriptiontype) | matches C_SubscriptionType_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_SubscriptionType

Subscription types

**Primary key:** `C_SubscriptionType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_SubscriptionType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Frequency` | numeric | 10 | Frequency |
| `FrequencyType` | varchar |  | Frequency Type (`D` day, `H` hour, `M` minute) |
| `Name` | varchar |  | Name |

## C_Subscription_Delivery

Subscription deliveries

**Primary key:** `C_Subscription_Delivery_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Subscription_Delivery_ID` | numeric | 10 | Record number (primary key) |
| `C_Subscription_ID` | numeric | 10 | Subscription |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Subscription_ID` | [`C_Subscription`](#c_subscription) | matches C_Subscription_ID |
