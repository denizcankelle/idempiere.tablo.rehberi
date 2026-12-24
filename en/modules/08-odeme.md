# Payments, Bank and Cash

[← Home](../README.md) · [Türkçe](../../moduller/08-odeme.md) · 30 tables

| Table | Description |
|---|---|
| [`C_Payment`](#c_payment) | Receipts and payments |
| [`C_PaymentAllocate`](#c_paymentallocate) | Invoices paid by a payment |
| [`C_AllocationHdr`](#c_allocationhdr) | Invoice and payment allocations |
| [`C_AllocationLine`](#c_allocationline) | Allocation lines |
| [`C_PaymentTransaction`](#c_paymenttransaction) | Online payment transactions |
| [`C_PaymentBatch`](#c_paymentbatch) | Payment batches |
| [`C_PaymentProcessor`](#c_paymentprocessor) | Payment processors |
| [`C_PaySelection`](#c_payselection) | Payment selections |
| [`C_PaySelectionLine`](#c_payselectionline) | Invoices selected for payment |
| [`C_PaySelectionCheck`](#c_payselectioncheck) | Prepared cheques and payments |
| [`C_DepositBatch`](#c_depositbatch) | Deposit batches |
| [`C_DepositBatchLine`](#c_depositbatchline) | Payments of a deposit batch |
| [`C_Bank`](#c_bank) | Banks |
| [`C_BankAccount`](#c_bankaccount) | Bank and cash accounts |
| [`C_BankAccountDoc`](#c_bankaccountdoc) | Cheque numbers of a bank account |
| [`C_BankAccount_Acct`](#c_bankaccount_acct) | Ledger accounts of a bank account |
| [`C_BankAccount_Processor`](#c_bankaccount_processor) | Payment processor settings of a bank account |
| [`C_BankStatement`](#c_bankstatement) | Bank statements |
| [`C_BankStatementLine`](#c_bankstatementline) | Bank statement lines |
| [`C_BankTransfer`](#c_banktransfer) | Transfers between bank accounts |
| [`C_CashBook`](#c_cashbook) | Cash books |
| [`C_CashBook_Acct`](#c_cashbook_acct) | Ledger accounts of a cash book |
| [`C_Cash`](#c_cash) | Cash journals |
| [`C_CashLine`](#c_cashline) | Cash journal lines |
| [`C_CashPlan`](#c_cashplan) | Cash plans |
| [`C_CashPlanLine`](#c_cashplanline) | Cash plan lines |
| [`C_POS`](#c_pos) | POS terminals |
| [`C_POSPayment`](#c_pospayment) | POS payments |
| [`C_POSTenderType`](#c_postendertype) | POS tender types |
| [`C_POSKey`](#c_poskey) | POS screen keys |

## C_Payment

Receipts and payments

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Payment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Payment_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_City` | varchar |  | Account City |
| `A_Country` | varchar |  | Account Country |
| `A_EMail` | varchar |  | Account EMail |
| `A_Name` | varchar |  | Account Name |
| `A_State` | varchar |  | Account State |
| `A_Street` | varchar |  | Account Street |
| `A_Zip` | varchar |  | Account Zip/Postal |
| `AccountNo` | varchar |  | Account No |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BP_BankAccount_ID` | numeric | 10 | Partner Bank Account |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_BankTransfer_ID` | numeric | 10 | Bank Transfer |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CashBook_ID` | numeric | 10 | Cash Book |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DepositBatch_ID` | numeric | 10 | Deposit Batch |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_POSTenderType_ID` | numeric | 10 | POS Tender Type |
| `C_PaymentBatch_ID` | numeric | 10 | Payment Batch |
| `C_PaymentProcessor_ID` | numeric | 10 | Payment Processor |
| `C_Project_ID` | numeric | 10 | Project |
| `ChargeAmt` | numeric |  | Charge amount |
| `CheckNo` | varchar |  | Check No |
| `ConvertedAmt` | numeric |  | Converted Amount |
| `CreditCardExpMM` | numeric | 10 | Exp. Month |
| `CreditCardExpYY` | numeric | 10 | Exp. Year |
| `CreditCardNumber` | varchar |  | Number |
| `CreditCardType` | varchar |  | Credit Card |
| `CurrencyRate` | numeric |  | Ratio |
| `DateAcct` | timestamp |  | Account Date |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `DiscountAmt` | numeric |  | Discount Amount |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IBAN` | varchar |  | IBAN |
| `IsAllocated` | char | 1 | Allocated |
| `IsApproved` | char | 1 | Approved |
| `IsOverUnderPayment` | char | 1 | Over/Under Payment |
| `IsOverrideCurrencyRate` | char | 1 | Override Currency Conversion Rate |
| `IsPrepayment` | char | 1 | Prepayment |
| `IsReceipt` | char | 1 | Receipt |
| `IsReconciled` | char | 1 | Reconciled |
| `IsSelfService` | char | 1 | Self-Service |
| `IsVoided` | char | 1 | Cancelled |
| `OverUnderAmt` | numeric |  | Over/Under Payment |
| `PONum` | varchar |  | Order Reference |
| `PayAmt` | numeric |  | Payment amount |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `R_AuthCode` | varchar |  | Authorization Code |
| `R_Info` | varchar |  | Info |
| `R_PnRef` | varchar |  | Reference |
| `R_RespMsg` | varchar |  | Response Message |
| `R_Result` | varchar |  | Result |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `RoutingNo` | varchar |  | Routing No |
| `SwiftCode` | varchar |  | Swift code |
| `TaxAmt` | numeric |  | Tax Amount |
| `TenderType` | varchar |  | Tender type (`A` direct deposit, `C` credit card, `D` direct debit, `K` check, `T` account, `X` cash) |
| `TrxType` | varchar |  | Transaction Type |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `VoiceAuthCode` | varchar |  | Voice authorization code |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | matches C_BP_BankAccount_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_BankTransfer_ID` | [`C_BankTransfer`](#c_banktransfer) | matches C_BankTransfer_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | matches C_CashBook_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | matches C_DepositBatch_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | matches C_POSTenderType_ID |
| `C_PaymentBatch_ID` | [`C_PaymentBatch`](#c_paymentbatch) | matches C_PaymentBatch_ID |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | matches C_PaymentProcessor_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_PaymentAllocate

Invoices paid by a payment

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaymentAllocate_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaymentAllocate_ID` | numeric | 10 | Record number (primary key) |
| `Amount` | numeric |  | Amount |
| `C_AllocationLine_ID` | numeric | 10 | Allocation Line |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Payment_ID` | numeric | 10 | Payment |
| `DiscountAmt` | numeric |  | Discount Amount |
| `OverUnderAmt` | numeric |  | Over/Under Payment |
| `RemainingAmt` | numeric |  | Remaining Amt |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AllocationLine_ID` | [`C_AllocationLine`](#c_allocationline) | matches C_AllocationLine_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_AllocationHdr

Invoice and payment allocations

**Primary key:** `C_AllocationHdr_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AllocationHdr_ID` | numeric | 10 | Record number (primary key) |
| `ApprovalAmt` | numeric |  | Approval Amount |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `DateAcct` | timestamp |  | Account Date |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `IsApproved` | char | 1 | Approved |
| `IsManual` | char | 1 | Manual |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |

## C_AllocationLine

Allocation lines

**Primary key:** `C_AllocationLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AllocationLine_ID` | numeric | 10 | Record number (primary key) |
| `Amount` | numeric |  | Amount |
| `C_AllocationHdr_ID` | numeric | 10 | Allocation |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BankTransfer_ID` | numeric | 10 | Bank Transfer |
| `C_CashLine_ID` | numeric | 10 | Cash Journal Line |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Payment_ID` | numeric | 10 | Payment |
| `DateTrx` | timestamp |  | Transaction Date |
| `DiscountAmt` | numeric |  | Discount Amount |
| `IsManual` | char | 1 | Manual |
| `OverUnderAmt` | numeric |  | Over/Under Payment |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AllocationHdr_ID` | [`C_AllocationHdr`](#c_allocationhdr) | matches C_AllocationHdr_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BankTransfer_ID` | [`C_BankTransfer`](#c_banktransfer) | matches C_BankTransfer_ID |
| `C_CashLine_ID` | [`C_CashLine`](#c_cashline) | matches C_CashLine_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_PaymentTransaction

Online payment transactions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaymentTransaction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaymentTransaction_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_City` | varchar |  | Account City |
| `A_Country` | varchar |  | Account Country |
| `A_EMail` | varchar |  | Account EMail |
| `A_Name` | varchar |  | Account Name |
| `A_State` | varchar |  | Account State |
| `A_Street` | varchar |  | Account Street |
| `A_Zip` | varchar |  | Account Zip/Postal |
| `AccountNo` | varchar |  | Account No |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BP_BankAccount_ID` | numeric | 10 | Partner Bank Account |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CashBook_ID` | numeric | 10 | Cash Book |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_POSTenderType_ID` | numeric | 10 | POS Tender Type |
| `C_PaymentBatch_ID` | numeric | 10 | Payment Batch |
| `C_PaymentProcessor_ID` | numeric | 10 | Payment Processor |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `CheckNo` | varchar |  | Check No |
| `CreditCardExpMM` | numeric | 10 | Exp. Month |
| `CreditCardExpYY` | numeric | 10 | Exp. Year |
| `CreditCardNumber` | varchar |  | Number |
| `CreditCardType` | varchar |  | Credit Card |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `IBAN` | varchar |  | IBAN |
| `IsApproved` | char | 1 | Approved |
| `IsReceipt` | char | 1 | Receipt |
| `IsSelfService` | char | 1 | Self-Service |
| `IsVoided` | char | 1 | Cancelled |
| `PONum` | varchar |  | Order Reference |
| `PayAmt` | numeric |  | Payment amount |
| `Processed` | char | 1 | Processed |
| `R_AuthCode` | varchar |  | Authorization Code |
| `R_Info` | varchar |  | Info |
| `R_PnRef` | varchar |  | Reference |
| `R_RespMsg` | varchar |  | Response Message |
| `R_Result` | varchar |  | Result |
| `RoutingNo` | varchar |  | Routing No |
| `SwiftCode` | varchar |  | Swift code |
| `TaxAmt` | numeric |  | Tax Amount |
| `TenderType` | varchar |  | Tender type (`A` direct deposit, `C` credit card, `D` direct debit, `K` check, `T` account, `X` cash) |
| `TrxType` | varchar |  | Transaction Type |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `VoiceAuthCode` | varchar |  | Voice authorization code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | matches C_BP_BankAccount_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | matches C_CashBook_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | matches C_POSTenderType_ID |
| `C_PaymentBatch_ID` | [`C_PaymentBatch`](#c_paymentbatch) | matches C_PaymentBatch_ID |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | matches C_PaymentProcessor_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_PaymentBatch

Payment batches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaymentBatch_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaymentBatch_ID` | numeric | 10 | Record number (primary key) |
| `C_PaymentProcessor_ID` | numeric | 10 | Payment Processor |
| `DocumentNo` | varchar |  | Document No |
| `Name` | varchar |  | Name |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | matches C_PaymentProcessor_ID |

## C_PaymentProcessor

Payment processors

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaymentProcessor_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaymentProcessor_ID` | numeric | 10 | Record number (primary key) |
| `AD_Sequence_ID` | numeric | 10 | Sequence |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Commission` | numeric |  | Commission % |
| `CostPerTrx` | numeric |  | Cost per transaction |
| `Description` | varchar |  | Description |
| `MinimumAmt` | numeric |  | Min Amount |
| `Name` | varchar |  | Name |
| `TrxType` | varchar |  | Transaction Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](17-sistem.md#ad_sequence) | matches AD_Sequence_ID |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_PaySelection

Payment selections

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaySelection_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaySelection_ID` | numeric | 10 | Record number (primary key) |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `CreateFrom` | varchar |  | Create lines from |
| `Description` | varchar |  | Description |
| `IsApproved` | char | 1 | Approved |
| `Name` | varchar |  | Name |
| `PayDate` | timestamp |  | Payment date |
| `Processed` | char | 1 | Processed |
| `TotalAmt` | numeric |  | Total Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |

## C_PaySelectionLine

Invoices selected for payment

**Primary key:** `C_PaySelectionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaySelectionLine_ID` | numeric | 10 | Record number (primary key) |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_PaySelectionCheck_ID` | numeric | 10 | Pay Selection Check |
| `C_PaySelection_ID` | numeric | 10 | Payment Selection |
| `Description` | varchar |  | Description |
| `DifferenceAmt` | numeric |  | Difference |
| `DiscountAmt` | numeric |  | Discount Amount |
| `IsManual` | char | 1 | Manual |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `Line` | numeric | 10 | Line No |
| `OpenAmt` | numeric |  | Open Amount |
| `PayAmt` | numeric |  | Payment amount |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Processed` | char | 1 | Processed |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_PaySelectionCheck_ID` | [`C_PaySelectionCheck`](#c_payselectioncheck) | matches C_PaySelectionCheck_ID |
| `C_PaySelection_ID` | [`C_PaySelection`](#c_payselection) | matches C_PaySelection_ID |

## C_PaySelectionCheck

Prepared cheques and payments

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_PaySelectionCheck_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PaySelectionCheck_ID` | numeric | 10 | Record number (primary key) |
| `C_BP_BankAccount_ID` | numeric | 10 | Partner Bank Account |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_PaySelection_ID` | numeric | 10 | Payment Selection |
| `C_Payment_ID` | numeric | 10 | Payment |
| `DiscountAmt` | numeric |  | Discount Amount |
| `DocumentNo` | varchar |  | Document No |
| `IsPrinted` | char | 1 | Printed |
| `IsReceipt` | char | 1 | Receipt |
| `PayAmt` | numeric |  | Payment amount |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric | 10 | Quantity |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | matches C_BP_BankAccount_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_PaySelection_ID` | [`C_PaySelection`](#c_payselection) | matches C_PaySelection_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_DepositBatch

Deposit batches

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DepositBatch_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DepositBatch_ID` | numeric | 10 | Record number (primary key) |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `CreateFrom` | varchar |  | Create lines from |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |

## C_DepositBatchLine

Payments of a deposit batch

**Primary key:** `C_DepositBatchLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DepositBatchLine_ID` | numeric | 10 | Record number (primary key) |
| `C_DepositBatch_ID` | numeric | 10 | Deposit Batch |
| `C_Payment_ID` | numeric | 10 | Payment |
| `Line` | numeric | 10 | Line No |
| `PayAmt` | numeric |  | Payment amount |
| `Processed` | char | 1 | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | matches C_DepositBatch_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_Bank

Banks

**Primary key:** `C_Bank_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Bank_ID` | numeric | 10 | Record number (primary key) |
| `C_Location_ID` | numeric | 10 | Address |
| `Description` | varchar |  | Description |
| `IsOwnBank` | char | 1 | Own Bank |
| `Name` | varchar |  | Name |
| `RoutingNo` | varchar |  | Routing No |
| `SwiftCode` | varchar |  | Swift code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |

## C_BankAccount

Bank and cash accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BankAccount_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankAccount_ID` | numeric | 10 | Record number (primary key) |
| `AccountNo` | varchar |  | Account No |
| `BBAN` | varchar |  | BBAN |
| `BankAccountType` | varchar |  | Bank Account Type (`B` cash, `C` checking, `D` card, `S` savings) |
| `C_Bank_ID` | numeric | 10 | Bank |
| `C_Currency_ID` | numeric | 10 | Currency |
| `CreditLimit` | numeric |  | Credit Limit |
| `CurrentBalance` | numeric |  | Current balance |
| `Description` | varchar |  | Description |
| `IBAN` | varchar |  | IBAN |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Bank_ID` | [`C_Bank`](#c_bank) | matches C_Bank_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_BankAccountDoc

Cheque numbers of a bank account

**Primary key:** `C_BankAccountDoc_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankAccountDoc_ID` | numeric | 10 | Record number (primary key) |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `Check_PrintFormat_ID` | numeric | 10 | Check Print Format |
| `CurrentNext` | numeric | 10 | Current Next |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `PaymentRule` | varchar |  | Payment Rule (`B` cash, `D` direct debit, `K` credit card, `M` mixed POS payment, `P` on credit, `S` check, `T` direct deposit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `Check_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |

## C_BankAccount_Acct

Ledger accounts of a bank account

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `B_Asset_Acct` | numeric | 10 | Bank Asset |
| `B_InTransit_Acct` | numeric | 10 | Bank In Transit |
| `B_InterestExp_Acct` | numeric | 10 | Bank Interest Expense |
| `B_InterestRev_Acct` | numeric | 10 | Bank Interest Revenue |
| `B_PaymentSelect_Acct` | numeric | 10 | Payment Selection |
| `B_UnallocatedCash_Acct` | numeric | 10 | Unallocated Cash |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `B_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `B_InTransit_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `B_InterestExp_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `B_InterestRev_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `B_PaymentSelect_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `B_UnallocatedCash_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |

## C_BankAccount_Processor

Payment processor settings of a bank account

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_PaymentProcessor_ID` | numeric | 10 | Payment Processor |
| `MinimumAmt` | numeric |  | Min Amount |
| `Password` | varchar |  | Password |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | matches C_PaymentProcessor_ID |

## C_BankStatement

Bank statements

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BankStatement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankStatement_ID` | numeric | 10 | Record number (primary key) |
| `BeginningBalance` | numeric |  | Beginning Balance |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `CopyFrom` | varchar |  | Copy From |
| `CreateFrom` | varchar |  | Create lines from |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `EndingBalance` | numeric |  | Ending balance |
| `IsApproved` | char | 1 | Approved |
| `IsManual` | char | 1 | Manual |
| `Name` | varchar |  | Name |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `StatementDate` | timestamp |  | Statement date |
| `StatementDifference` | numeric |  | Statement difference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |

## C_BankStatementLine

Bank statement lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BankStatementLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankStatementLine_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BankStatement_ID` | numeric | 10 | Bank Statement |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DepositBatch_ID` | numeric | 10 | Deposit Batch |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Payment_ID` | numeric | 10 | Payment |
| `ChargeAmt` | numeric |  | Charge amount |
| `CreatePayment` | varchar |  | Create Payment |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `EftAmt` | numeric |  | EFT Amount |
| `EftCheckNo` | varchar |  | EFT Check No |
| `EftMemo` | varchar |  | EFT Memo |
| `EftPayee` | varchar |  | EFT Payee |
| `EftReference` | varchar |  | EFT Reference |
| `EftTrxID` | varchar |  | EFT Trx ID |
| `InterestAmt` | numeric |  | Interest Amount |
| `IsManual` | char | 1 | Manual |
| `IsReversal` | char | 1 | Reversal |
| `Line` | numeric | 10 | Line No |
| `Memo` | varchar |  | Memo |
| `Processed` | char | 1 | Processed |
| `ReferenceNo` | varchar |  | Reference No |
| `StatementLineDate` | timestamp |  | Statement Line Date |
| `StmtAmt` | numeric |  | Statement amount |
| `TrxAmt` | numeric |  | Transaction Amount |
| `ValutaDate` | timestamp |  | Effective date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BankStatement_ID` | [`C_BankStatement`](#c_bankstatement) | matches C_BankStatement_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | matches C_DepositBatch_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_BankTransfer

Transfers between bank accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_BankTransfer_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_BankTransfer_ID` | numeric | 10 | Record number (primary key) |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `From_AD_Org_ID` | numeric | 10 | From Organization |
| `From_Amt` | numeric |  | From Amount |
| `From_C_BPartner_ID` | numeric | 10 | From Business Partner |
| `From_C_BankAccount_ID` | numeric | 10 | From Bank Account |
| `From_C_Currency_ID` | numeric | 10 | From Bank Currency |
| `IsOverrideCurrencyRate` | char | 1 | Override Currency Conversion Rate |
| `PayDate` | timestamp |  | Payment date |
| `Processed` | char | 1 | Processed |
| `Rate` | numeric |  | Ratio |
| `To_AD_Org_ID` | numeric | 10 | To Organization |
| `To_Amt` | numeric |  | To Amount |
| `To_C_BPartner_ID` | numeric | 10 | To Business Partner |
| `To_C_BankAccount_ID` | numeric | 10 | To Bank Account |
| `To_C_Currency_ID` | numeric | 10 | To Bank Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | matches C_ConversionType_ID |
| `From_C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `From_C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `From_C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `To_C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `To_C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `To_C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_CashBook

Cash books

**Primary key:** `C_CashBook_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CashBook_ID` | numeric | 10 | Record number (primary key) |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |

## C_CashBook_Acct

Ledger accounts of a cash book

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CB_Asset_Acct` | numeric | 10 | Cash Book Asset |
| `CB_CashTransfer_Acct` | numeric | 10 | Cash Transfer |
| `CB_Differences_Acct` | numeric | 10 | Cash Book Differences |
| `CB_Expense_Acct` | numeric | 10 | Cash Book Expense |
| `CB_Receipt_Acct` | numeric | 10 | Cash Book Receipt |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_CashBook_ID` | numeric | 10 | Cash Book |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CB_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `CB_CashTransfer_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Differences_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Receipt_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | matches C_CashBook_ID |

## C_Cash

Cash journals

**Primary key:** `C_Cash_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Cash_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `BeginningBalance` | numeric |  | Beginning Balance |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CashBook_ID` | numeric | 10 | Cash Book |
| `C_Project_ID` | numeric | 10 | Project |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `EndingBalance` | numeric |  | Ending balance |
| `IsApproved` | char | 1 | Approved |
| `Name` | varchar |  | Name |
| `Posted` | char | 1 | Posted |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `StatementDate` | timestamp |  | Statement date |
| `StatementDifference` | numeric |  | Statement difference |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | matches C_CashBook_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_CashLine

Cash journal lines

**Primary key:** `C_CashLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CashLine_ID` | numeric | 10 | Record number (primary key) |
| `Amount` | numeric |  | Amount |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Cash_ID` | numeric | 10 | Cash Journal |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Payment_ID` | numeric | 10 | Payment |
| `CashType` | varchar |  | Cash Type (`C` charge, `D` difference, `E` general expense, `I` invoice, `R` general receipts, `T` bank account transfer) |
| `Description` | varchar |  | Description |
| `DiscountAmt` | numeric |  | Discount Amount |
| `IsGenerated` | char | 1 | Generated |
| `Line` | numeric | 10 | Line No |
| `Processed` | char | 1 | Processed |
| `WriteOffAmt` | numeric |  | Write-off Amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_Cash_ID` | [`C_Cash`](#c_cash) | matches C_Cash_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_CashPlan

Cash plans

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_CashPlan_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CashPlan_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Project_ID` | numeric | 10 | Project |
| `CashFlowType` | varchar |  | Cash Flow Type (`F` financing, `I` investment, `O` operational) |
| `CopyFrom` | varchar |  | Copy From |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `GrandTotal` | numeric |  | Grand Total |
| `IsApproved` | char | 1 | Approved |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `Processed` | char | 1 | Processed |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_CashPlanLine

Cash plan lines

**Primary key:** `C_CashPlanLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CashPlanLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CashPlan_ID` | numeric | 10 | Cash Plan |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `Line` | numeric | 10 | Line No |
| `LineTotalAmt` | numeric |  | Line Total |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `Probability` | numeric |  | Probability |
| `Processed` | char | 1 | Processed |
| `QtyEntered` | numeric |  | Quantity |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CashPlan_ID` | [`C_CashPlan`](#c_cashplan) | matches C_CashPlan_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |

## C_POS

POS terminals

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_POS_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_POS_ID` | numeric | 10 | Record number (primary key) |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_CashBook_ID` | numeric | 10 | Cash Book |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_PriceList_ID` | numeric | 10 | Price List |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `PrinterName` | varchar |  | Printer Name |
| `SalesRep_ID` | numeric | 10 | Sales Representative |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | matches C_BankAccount_ID |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | matches C_CashBook_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | matches M_PriceList_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_POSPayment

POS payments

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_POSPayment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_POSPayment_ID` | numeric | 10 | Record number (primary key) |
| `A_Name` | varchar |  | Account Name |
| `AccountNo` | varchar |  | Account No |
| `C_Order_ID` | numeric | 10 | Order |
| `C_POSTenderType_ID` | numeric | 10 | POS Tender Type |
| `C_Payment_ID` | numeric | 10 | Payment |
| `CheckNo` | varchar |  | Check No |
| `CreditCardNumber` | varchar |  | Number |
| `CreditCardType` | varchar |  | Credit Card |
| `DatePromised` | timestamp |  | Date Promised |
| `Help` | varchar |  | Comment/Help |
| `IBAN` | varchar |  | IBAN |
| `PayAmt` | numeric |  | Payment amount |
| `Processed` | char | 1 | Processed |
| `RoutingNo` | varchar |  | Routing No |
| `SwiftCode` | varchar |  | Swift code |
| `TenderType` | varchar |  | Tender type (`A` direct deposit, `C` credit card, `D` direct debit, `K` check, `T` account, `X` cash) |
| `VoiceAuthCode` | varchar |  | Voice authorization code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | matches C_POSTenderType_ID |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | matches C_Payment_ID |

## C_POSTenderType

POS tender types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_POSTenderType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_POSTenderType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `TenderType` | varchar |  | Tender type (`A` direct deposit, `C` credit card, `D` direct debit, `K` check, `T` account, `X` cash) |
| `Value` | varchar |  | Search Key |

## C_POSKey

POS screen keys

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_POSKey_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_POSKey_ID` | numeric | 10 | Record number (primary key) |
| `AD_Image_ID` | numeric | 10 | Image |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `AD_PrintFont_ID` | numeric | 10 | Print Font |
| `Description` | varchar |  | Description |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `Qty` | numeric |  | Quantity |
| `SeqNo` | numeric | 10 | Sequence |
| `Text` | varchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | matches AD_Image_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
