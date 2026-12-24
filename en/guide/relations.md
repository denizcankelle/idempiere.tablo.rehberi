# Table Relations

[← Home](../README.md)

The relations come from the table definitions in the source code. The joining field is usually the name of the target table followed by `_ID`.

## Sales and purchasing

```mermaid
erDiagram
    C_BPartner ||--o{ C_Order : "C_BPartner_ID"
    C_DocType ||--o{ C_Order : "C_DocType_ID"
    C_Order ||--o{ C_OrderLine : "C_Order_ID"
    C_OrderLine ||--o{ M_InOutLine : "C_OrderLine_ID"
    M_InOut ||--o{ M_InOutLine : "M_InOut_ID"
    C_OrderLine ||--o{ C_InvoiceLine : "C_OrderLine_ID"
    C_Invoice ||--o{ C_InvoiceLine : "C_Invoice_ID"
    M_Product ||--o{ C_OrderLine : "M_Product_ID"
```

## Payments and allocations

```mermaid
erDiagram
    C_BPartner ||--o{ C_Payment : "C_BPartner_ID"
    C_BankAccount ||--o{ C_Payment : "C_BankAccount_ID"
    C_Payment ||--o{ C_AllocationLine : "C_Payment_ID"
    C_AllocationHdr ||--o{ C_AllocationLine : "C_AllocationHdr_ID"
    C_Invoice ||--o{ C_AllocationLine : "C_Invoice_ID"
    C_BankStatement ||--o{ C_BankStatementLine : "C_BankStatement_ID"
    C_Payment ||--o{ C_BankStatementLine : "C_Payment_ID"
```

## Stock and manufacturing

```mermaid
erDiagram
    M_Product ||--o{ M_StorageOnHand : "M_Product_ID"
    M_Locator ||--o{ M_StorageOnHand : "M_Locator_ID"
    M_Warehouse ||--o{ M_Locator : "M_Warehouse_ID"
    M_Product ||--o{ M_Transaction : "M_Product_ID"
    M_Production ||--o{ M_ProductionLine : "M_Production_ID"
    PP_Product_BOM ||--o{ PP_Product_BOMLine : "PP_Product_BOM_ID"
```

## Accounting

```mermaid
erDiagram
    C_AcctSchema ||--o{ Fact_Acct : "C_AcctSchema_ID"
    C_ElementValue ||--o{ Fact_Acct : "Account_ID"
    C_Period ||--o{ Fact_Acct : "C_Period_ID"
    AD_Table ||--o{ Fact_Acct : "AD_Table_ID"
    GL_Journal ||--o{ GL_JournalLine : "GL_Journal_ID"
```
