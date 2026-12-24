# Business Partners and Addresses

[← Home](../README.md) · [Türkçe](../../moduller/01-cari.md) · 26 tables

| Table | Description |
|---|---|
| [`C_BPartner`](#c_bpartner) | Business partners (customers, vendors, employees) |
| [`C_BPartner_Location`](#c_bpartner_location) | Business partner addresses |
| [`C_BP_Group`](#c_bp_group) | Business partner groups |
| [`C_BP_Group_Acct`](#c_bp_group_acct) | Ledger accounts of a business partner group |
| [`C_BP_Customer_Acct`](#c_bp_customer_acct) | Ledger accounts of a customer |
| [`C_BP_Vendor_Acct`](#c_bp_vendor_acct) | Ledger accounts of a vendor |
| [`C_BP_Employee_Acct`](#c_bp_employee_acct) | Ledger accounts of an employee |
| [`C_BP_BankAccount`](#c_bp_bankaccount) | Business partner bank accounts |
| [`C_BP_Relation`](#c_bp_relation) | Relations between business partners |
| [`C_BP_ShippingAcct`](#c_bp_shippingacct) | Shipping accounts of a business partner |
| [`C_BP_Withholding`](#c_bp_withholding) | Withholding settings of a business partner |
| [`C_BPartner_Product`](#c_bpartner_product) | Product codes used by a business partner |
| [`C_Location`](#c_location) | Addresses |
| [`C_City`](#c_city) | Cities |
| [`C_Region`](#c_region) | Regions |
| [`C_Country`](#c_country) | Countries |
| [`C_CountryGroup`](#c_countrygroup) | Country groups |
| [`C_CountryGroupCountry`](#c_countrygroupcountry) | Countries of a group |
| [`C_Greeting`](#c_greeting) | Greetings |
| [`C_SalesRegion`](#c_salesregion) | Sales regions |
| [`C_ContactActivity`](#c_contactactivity) | Contact activities |
| [`C_Opportunity`](#c_opportunity) | Sales opportunities |
| [`C_SalesStage`](#c_salesstage) | Sales stages |
| [`C_Campaign`](#c_campaign) | Marketing campaigns |
| [`C_Channel`](#c_channel) | Marketing channels |
| [`C_InterOrg_Acct`](#c_interorg_acct) | Inter-organization accounts |

## C_BPartner

Business partners (customers, vendors, employees)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BPartner_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Record number (primary key) |
| `AD_Language` | varchar |  | Language |
| `AD_OrgBP_ID` | numeric | 10 | Linked Organization |
| `AcqusitionCost` | numeric |  | Acquisition Cost |
| `ActualLifeTimeValue` | numeric |  | Actual Life Time Value |
| `BPartner_Parent_ID` | numeric | 10 | Partner Parent |
| `C_BP_Group_ID` | numeric | 10 | Business Partner Group |
| `C_Dunning_ID` | numeric | 10 | Dunning |
| `C_Greeting_ID` | numeric | 10 | Greeting |
| `C_InvoiceSchedule_ID` | numeric | 10 | Invoice Schedule |
| `C_PaymentTerm_ID` | numeric | 10 | Payment Term |
| `C_TaxGroup_ID` | numeric | 10 | Tax Group |
| `DUNS` | varchar |  | D-U-N-S |
| `DeliveryRule` | varchar |  | Delivery Rule (`A` availability, `F` force, `L` complete line, `M` manual, `O` complete order, `R` after payment) |
| `DeliveryViaRule` | varchar |  | Delivery Via (`D` delivery, `P` pickup, `S` shipper) |
| `Description` | varchar |  | Description |
| `DocumentCopies` | numeric | 10 | Document Copies |
| `FirstSale` | timestamp |  | First Sale |
| `FlatDiscount` | numeric |  | Flat Discount % |
| `FreightCostRule` | varchar |  | Freight Cost Rule (`C` calculated, `F` fix price, `I` freight included, `L` line, `U` customer account) |
| `InvoiceRule` | varchar |  | Invoice Rule (`D` after delivery, `I` immediate, `O` after order delivered, `S` customer schedule after delivery) |
| `Invoice_PrintFormat_ID` | numeric | 10 | Invoice Print Format |
| `IsCustomer` | char | 1 | Customer |
| `IsDiscountPrinted` | char | 1 | Discount Printed |
| `IsEmployee` | char | 1 | Employee |
| `IsManufacturer` | char | 1 | Is Manufacturer |
| `IsOneTime` | char | 1 | One time transaction |
| `IsPOTaxExempt` | char | 1 | PO Tax exempt |
| `IsProspect` | char | 1 | Prospect |
| `IsSalesRep` | char | 1 | Sales Representative |
| `IsSummary` | char | 1 | Summary Level |
| `IsTaxExempt` | char | 1 | SO Tax exempt |
| `IsVendor` | char | 1 | Vendor |
| `Logo_ID` | numeric | 10 | Logo |
| `M_DiscountSchema_ID` | numeric | 10 | Discount Schema |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `NAICS` | varchar |  | NAICS/SIC |
| `Name` | varchar |  | Name |
| `Name2` | varchar |  | Name 2 |
| `NumberEmployees` | numeric | 10 | Employees |
| `POReference` | varchar |  | Order Reference |
| `PO_DiscountSchema_ID` | numeric | 10 | PO Discount Schema |
| `PO_PaymentTerm_ID` | numeric | 10 | PO Payment Term |
| `PO_PriceList_ID` | numeric | 10 | Purchase Price List |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `PaymentRulePO` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `PotentialLifeTimeValue` | numeric |  | Potential Life Time Value |
| `Rating` | varchar |  | Rating |
| `ReferenceNo` | varchar |  | Reference No |
| `SOCreditStatus` | varchar |  | Credit Status (`H` credit hold, `O` credit OK, `S` credit stop, `W` credit watch, `X` no credit check) |
| `SO_CreditLimit` | numeric |  | Credit Limit |
| `SO_CreditUsed` | numeric |  | Credit Used |
| `SO_Description` | varchar |  | Order Description |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `SalesVolume` | numeric | 10 | Sales Volume in 1.000 |
| `SendEMail` | char | 1 | Send EMail |
| `ShareOfCustomer` | numeric | 10 | Share |
| `ShelfLifeMinPct` | numeric | 10 | Min Shelf Life % |
| `TaxID` | varchar |  | Tax ID |
| `TotalOpenBalance` | numeric |  | Open balance (receivables minus payables, accounting currency) |
| `URL` | varchar |  | URL |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](#c_bp_group) | matches C_BP_Group_ID |
| `C_Dunning_ID` | [`C_Dunning`](07-fatura.md#c_dunning) | matches C_Dunning_ID |
| `C_Greeting_ID` | [`C_Greeting`](#c_greeting) | matches C_Greeting_ID |
| `C_InvoiceSchedule_ID` | [`C_InvoiceSchedule`](07-fatura.md#c_invoiceschedule) | matches C_InvoiceSchedule_ID |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | matches C_PaymentTerm_ID |
| `C_TaxGroup_ID` | [`C_TaxGroup`](07-fatura.md#c_taxgroup) | matches C_TaxGroup_ID |
| `Invoice_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | matches M_DiscountSchema_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `PO_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | matches M_DiscountSchema_ID |
| `PO_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | matches C_PaymentTerm_ID |
| `PO_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_BPartner_Location

Business partner addresses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BPartner_Location_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BPartner_Location_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Location_ID` | numeric | 10 | Address |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `Fax` | varchar |  | Fax |
| `ISDN` | varchar |  | ISDN |
| `IsBillTo` | char | 1 | Invoice Address |
| `IsPayFrom` | char | 1 | Pay-From |
| `IsRemitTo` | char | 1 | Remit-To Address |
| `IsShipTo` | char | 1 | Ship Address |
| `Name` | varchar |  | Name |
| `Phone` | varchar |  | Phone |
| `Phone2` | varchar |  | 2nd Phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_Location_ID` | [`C_Location`](#c_location) | matches C_Location_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](#c_salesregion) | matches C_SalesRegion_ID |

## C_BP_Group

Business partner groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BP_Group_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BP_Group_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `C_Dunning_ID` | numeric | 10 | Dunning |
| `CreditWatchPercent` | numeric |  | Credit Watch % |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `M_DiscountSchema_ID` | numeric | 10 | Discount Schema |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `Name` | varchar |  | Name |
| `PO_DiscountSchema_ID` | numeric | 10 | PO Discount Schema |
| `PO_PriceList_ID` | numeric | 10 | Purchase Price List |
| `PriceMatchTolerance` | numeric |  | Price Match Tolerance |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Dunning_ID` | [`C_Dunning`](07-fatura.md#c_dunning) | matches C_Dunning_ID |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | matches M_DiscountSchema_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `PO_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | matches M_DiscountSchema_ID |
| `PO_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |

## C_BP_Group_Acct

Ledger accounts of a business partner group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BP_Group_ID` | numeric | 10 | Business Partner Group |
| `C_Prepayment_Acct` | numeric | 10 | Customer Prepayment |
| `C_Receivable_Acct` | numeric | 10 | Customer Receivables |
| `C_Receivable_Services_Acct` | numeric | 10 | Receivable Services |
| `NotInvoicedReceipts_Acct` | numeric | 10 | Not-invoiced Receipts |
| `PayDiscount_Exp_Acct` | numeric | 10 | Payment Discount Expense |
| `PayDiscount_Rev_Acct` | numeric | 10 | Payment Discount Revenue |
| `UnEarnedRevenue_Acct` | numeric | 10 | Unearned Revenue |
| `V_Liability_Acct` | numeric | 10 | Vendor Liability |
| `V_Liability_Services_Acct` | numeric | 10 | Vendor Service Liability |
| `V_Prepayment_Acct` | numeric | 10 | Vendor Prepayment |
| `WriteOff_Acct` | numeric | 10 | Write-off |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BP_Group_ID` | [`C_BP_Group`](#c_bp_group) | matches C_BP_Group_ID |
| `C_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `NotInvoicedReceipts_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `PayDiscount_Exp_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `PayDiscount_Rev_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `V_Liability_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `V_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `WriteOff_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_BP_Customer_Acct

Ledger accounts of a customer

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Prepayment_Acct` | numeric | 10 | Customer Prepayment |
| `C_Receivable_Acct` | numeric | 10 | Customer Receivables |
| `C_Receivable_Services_Acct` | numeric | 10 | Receivable Services |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_BP_Vendor_Acct

Ledger accounts of a vendor

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `V_Liability_Acct` | numeric | 10 | Vendor Liability |
| `V_Liability_Services_Acct` | numeric | 10 | Vendor Service Liability |
| `V_Prepayment_Acct` | numeric | 10 | Vendor Prepayment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `V_Liability_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `V_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |

## C_BP_Employee_Acct

Ledger accounts of an employee

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BPartner_ID` | numeric | 10 | Business Partner |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |

## C_BP_BankAccount

Business partner bank accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BP_BankAccount_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BP_BankAccount_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_City` | varchar |  | Account City |
| `A_Country` | varchar |  | Account Country |
| `A_EMail` | varchar |  | Account EMail |
| `A_Name` | varchar |  | Account Name |
| `A_State` | varchar |  | Account State |
| `A_Street` | varchar |  | Account Street |
| `A_Zip` | varchar |  | Account Zip/Postal |
| `AccountNo` | varchar |  | Account No |
| `BPBankAcctUse` | varchar |  | Account Usage (`B` both, `D` direct debit, `N` none, `T` direct deposit) |
| `BankAccountType` | varchar |  | Bank Account Type (`B` cash, `C` checking, `D` card, `S` savings) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Bank_ID` | numeric | 10 | Bank |
| `C_PaymentProcessor_ID` | numeric | 10 | Payment Processor |
| `CreditCardExpMM` | numeric | 10 | Exp. Month |
| `CreditCardExpYY` | numeric | 10 | Exp. Year |
| `CreditCardNumber` | varchar |  | Number |
| `CreditCardType` | varchar |  | Credit Card |
| `IBAN` | varchar |  | IBAN |
| `IsACH` | char | 1 | ACH |
| `RoutingNo` | varchar |  | Routing No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_Bank_ID` | [`C_Bank`](08-odeme.md#c_bank) | matches C_Bank_ID |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](08-odeme.md#c_paymentprocessor) | matches C_PaymentProcessor_ID |

## C_BP_Relation

Relations between business partners

**Primary key:** `C_BP_Relation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BP_Relation_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartnerRelation_ID` | numeric | 10 | Related Partner |
| `C_BPartnerRelation_Location_ID` | numeric | 10 | Related Partner Location |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `Description` | varchar |  | Description |
| `IsBillTo` | char | 1 | Invoice Address |
| `IsPayFrom` | char | 1 | Pay-From |
| `IsRemitTo` | char | 1 | Remit-To Address |
| `IsShipTo` | char | 1 | Ship Address |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartnerRelation_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_BPartnerRelation_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | matches C_BPartner_Location_ID |

## C_BP_ShippingAcct

Shipping accounts of a business partner

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BP_ShippingAcct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BP_ShippingAcct_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `M_ShippingProcessor_ID` | numeric | 10 | Shipping Processor |
| `ShipperAccount` | varchar |  | Shipper Account Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | matches C_BPartner_Location_ID |

## C_BP_Withholding

Withholding settings of a business partner

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Withholding_ID` | numeric | 10 | Withholding |
| `ExemptReason` | varchar |  | Exempt reason |
| `IsMandatoryWithholding` | char | 1 | Mandatory Withholding |
| `IsTemporaryExempt` | char | 1 | Temporary exempt |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_Withholding_ID` | [`C_Withholding`](07-fatura.md#c_withholding) | matches C_Withholding_ID |

## C_BPartner_Product

Product codes used by a business partner

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Description` | varchar |  | Description |
| `IsManufacturer` | char | 1 | Is Manufacturer |
| `M_Product_ID` | numeric | 10 | Product |
| `Manufacturer` | varchar |  | Manufacturer |
| `QualityRating` | numeric |  | Quality Rating |
| `ShelfLifeMinDays` | numeric | 10 | Min Shelf Life Days |
| `ShelfLifeMinPct` | numeric | 10 | Min Shelf Life % |
| `VendorCategory` | varchar |  | Partner Category |
| `VendorProductNo` | varchar |  | Partner Product Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## C_Location

Addresses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Location_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Location_ID` | numeric | 10 | Record number (primary key) |
| `Address1` | varchar |  | Address 1 |
| `Address2` | varchar |  | Address 2 |
| `Address3` | varchar |  | Address 3 |
| `Address4` | varchar |  | Address 4 |
| `Address5` | varchar |  | Address 5 |
| `C_City_ID` | numeric | 10 | City |
| `C_Country_ID` | numeric | 10 | Country |
| `C_Region_ID` | numeric | 10 | Region |
| `City` | varchar |  | City |
| `Comments` | varchar |  | Comments |
| `IsValid` | char | 1 | Valid |
| `Postal` | varchar |  | ZIP |
| `RegionName` | varchar |  | Region |
| `Result` | varchar |  | Result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_City_ID` | [`C_City`](#c_city) | matches C_City_ID |
| `C_Country_ID` | [`C_Country`](#c_country) | matches C_Country_ID |
| `C_Region_ID` | [`C_Region`](#c_region) | matches C_Region_ID |

## C_City

Cities

**Primary key:** `C_City_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_City_ID` | numeric | 10 | Record number (primary key) |
| `AreaCode` | varchar |  | Area Code |
| `C_Country_ID` | numeric | 10 | Country |
| `C_Region_ID` | numeric | 10 | Region |
| `Coordinates` | varchar |  | Coordinates |
| `Locode` | varchar |  | Locode |
| `Name` | varchar |  | Name |
| `Postal` | varchar |  | ZIP |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Country_ID` | [`C_Country`](#c_country) | matches C_Country_ID |
| `C_Region_ID` | [`C_Region`](#c_region) | matches C_Region_ID |

## C_Region

Regions

**Primary key:** `C_Region_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Region_ID` | numeric | 10 | Record number (primary key) |
| `C_Country_ID` | numeric | 10 | Country |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Country_ID` | [`C_Country`](#c_country) | matches C_Country_ID |

## C_Country

Countries

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Country_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Country_ID` | numeric | 10 | Record number (primary key) |
| `AD_Language` | varchar |  | Language |
| `C_Currency_ID` | numeric | 10 | Currency |
| `CountryCode` | varchar |  | ISO Country Code |
| `Description` | varchar |  | Description |
| `DisplaySequence` | varchar |  | Address Print Format |
| `ExpressionPostal` | varchar |  | Postal Code Format |
| `HasPostal_Add` | char | 1 | Additional Postal code |
| `HasRegion` | char | 1 | Country has Region |
| `Name` | varchar |  | Name |
| `RegionName` | varchar |  | Region |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_CountryGroup

Country groups

**Primary key:** `C_CountryGroup_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CountryGroup_ID` | numeric | 10 | Record number (primary key) |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_CountryGroupCountry

Countries of a group

**Primary key:** `C_CountryGroupCountry_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CountryGroupCountry_ID` | numeric | 10 | Record number (primary key) |
| `C_CountryGroup_ID` | numeric | 10 | Country Group |
| `C_Country_ID` | numeric | 10 | Country |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_CountryGroup_ID` | [`C_CountryGroup`](#c_countrygroup) | matches C_CountryGroup_ID |
| `C_Country_ID` | [`C_Country`](#c_country) | matches C_Country_ID |

## C_Greeting

Greetings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Greeting_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Greeting_ID` | numeric | 10 | Record number (primary key) |
| `Greeting` | varchar |  | Greeting |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

## C_SalesRegion

Sales regions

**Primary key:** `C_SalesRegion_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_SalesRegion_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_ContactActivity

Contact activities

**Primary key:** `C_ContactActivity_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ContactActivity_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_Opportunity_ID` | numeric | 10 | Sales Opportunity |
| `Comments` | varchar |  | Comments |
| `ContactActivityType` | varchar |  | Activity Type (`EM` email, `ME` meeting, `PC` phone call, `TA` task) |
| `Description` | varchar |  | Description |
| `EndDate` | timestamp |  | End Date |
| `IsComplete` | char | 1 | Complete |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_Opportunity_ID` | [`C_Opportunity`](#c_opportunity) | matches C_Opportunity_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_Opportunity

Sales opportunities

**Primary key:** `C_Opportunity_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Opportunity_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Order_ID` | numeric | 10 | Order |
| `C_SalesStage_ID` | numeric | 10 | Sales Stage |
| `CloseDate` | timestamp |  | Close Date |
| `Comments` | varchar |  | Comments |
| `Cost` | numeric |  | Cost |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `ExpectedCloseDate` | timestamp |  | Expected Close Date |
| `OpportunityAmt` | numeric |  | Opportunity Amount |
| `Probability` | numeric |  | Probability |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `WeightedAmt` | numeric |  | Weighted Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](#c_campaign) | matches C_Campaign_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_SalesStage_ID` | [`C_SalesStage`](#c_salesstage) | matches C_SalesStage_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_SalesStage

Sales stages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_SalesStage_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_SalesStage_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsClosed` | char | 1 | Closed Status |
| `Name` | varchar |  | Name |
| `Probability` | numeric |  | Probability |
| `Value` | varchar |  | Search Key |

## C_Campaign

Marketing campaigns

**Primary key:** `C_Campaign_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Campaign_ID` | numeric | 10 | Record number (primary key) |
| `C_Channel_ID` | numeric | 10 | Channel |
| `Costs` | numeric |  | Costs |
| `Description` | varchar |  | Description |
| `EndDate` | timestamp |  | End Date |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |
| `StartDate` | timestamp |  | Start Date |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Channel_ID` | [`C_Channel`](#c_channel) | matches C_Channel_ID |

## C_Channel

Marketing channels

**Primary key:** `C_Channel_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Channel_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## C_InterOrg_Acct

Inter-organization accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `IntercompanyDueFrom_Acct` | numeric | 10 | Intercompany Due From Acct |
| `IntercompanyDueTo_Acct` | numeric | 10 | Intercompany Due To Acct |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `IntercompanyDueFrom_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `IntercompanyDueTo_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
