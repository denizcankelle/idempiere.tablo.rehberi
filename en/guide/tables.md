# Most Used Tables and Codes

[← Home](../README.md)

## Where to start

| Looking for | Table |
|---|---|
| Customers, vendors, employees | [`C_BPartner`](../modules/01-cari.md#c_bpartner) |
| Addresses, contacts | [`C_BPartner_Location`](../modules/01-cari.md#c_bpartner_location), [`C_Location`](../modules/01-cari.md#c_location), [`AD_User`](../modules/17-sistem.md#ad_user) |
| Products | [`M_Product`](../modules/02-urun.md#m_product), [`M_Product_Category`](../modules/02-urun.md#m_product_category) |
| Price lists | [`M_PriceList`](../modules/03-fiyat.md#m_pricelist), [`M_PriceList_Version`](../modules/03-fiyat.md#m_pricelist_version), [`M_ProductPrice`](../modules/03-fiyat.md#m_productprice) |
| Stock quantity | [`M_StorageOnHand`](../modules/04-stok.md#m_storageonhand), [`M_StorageReservation`](../modules/04-stok.md#m_storagereservation) |
| Stock movements | [`M_Transaction`](../modules/04-stok.md#m_transaction) |
| Warehouses, locators | [`M_Warehouse`](../modules/04-stok.md#m_warehouse), [`M_Locator`](../modules/04-stok.md#m_locator) |
| Lots, serials, attributes | [`M_AttributeSetInstance`](../modules/02-urun.md#m_attributesetinstance) |
| Orders (sales and purchase) | [`C_Order`](../modules/05-siparis.md#c_order), [`C_OrderLine`](../modules/05-siparis.md#c_orderline) |
| Shipments, receipts | [`M_InOut`](../modules/05-siparis.md#m_inout), [`M_InOutLine`](../modules/05-siparis.md#m_inoutline) |
| Invoices (sales and purchase) | [`C_Invoice`](../modules/07-fatura.md#c_invoice), [`C_InvoiceLine`](../modules/07-fatura.md#c_invoiceline), [`C_InvoiceTax`](../modules/07-fatura.md#c_invoicetax) |
| Receipts, payments | [`C_Payment`](../modules/08-odeme.md#c_payment) |
| Allocations | [`C_AllocationHdr`](../modules/08-odeme.md#c_allocationhdr), [`C_AllocationLine`](../modules/08-odeme.md#c_allocationline) |
| Banks, statements | [`C_BankAccount`](../modules/08-odeme.md#c_bankaccount), [`C_BankStatement`](../modules/08-odeme.md#c_bankstatement), [`C_BankStatementLine`](../modules/08-odeme.md#c_bankstatementline) |
| Accounting entries | [`Fact_Acct`](../modules/09-muhasebe.md#fact_acct) |
| Chart of accounts | [`C_ElementValue`](../modules/09-muhasebe.md#c_elementvalue), [`C_AcctSchema`](../modules/09-muhasebe.md#c_acctschema) |
| Journals | [`GL_Journal`](../modules/09-muhasebe.md#gl_journal), [`GL_JournalLine`](../modules/09-muhasebe.md#gl_journalline) |
| Costs | [`M_Cost`](../modules/10-maliyet.md#m_cost), [`M_CostDetail`](../modules/10-maliyet.md#m_costdetail) |
| Bills of materials, production | [`PP_Product_BOM`](../modules/11-uretim.md#pp_product_bom), [`PP_Product_BOMLine`](../modules/11-uretim.md#pp_product_bomline), [`M_Production`](../modules/11-uretim.md#m_production), [`M_ProductionLine`](../modules/11-uretim.md#m_productionline) |
| Fixed assets | [`A_Asset`](../modules/12-varlik.md#a_asset) |
| Projects | [`C_Project`](../modules/13-proje.md#c_project) |
| Requests | [`R_Request`](../modules/14-talep.md#r_request) |
| Document types | [`C_DocType`](../modules/09-muhasebe.md#c_doctype) |
| Users, roles | [`AD_User`](../modules/17-sistem.md#ad_user), [`AD_Role`](../modules/17-sistem.md#ad_role) |
| Table and column dictionary | [`AD_Table`](../modules/18-sozluk.md#ad_table), [`AD_Column`](../modules/18-sozluk.md#ad_column) |

## Basic concepts

### Sales and purchases share tables

Sales and purchases are in the same tables for orders, shipments and invoices. `IsSOTrx` separates them: `Y` is sales, `N` is purchasing.

### Client and organization

`AD_Client_ID` is the number of the client and `AD_Org_ID` of the organization. The value `0` means the system or all organizations.

```sql
SELECT AD_Client_ID, Value, Name FROM AD_Client ORDER BY 1;
```

### Fields found in every table

| Field | Meaning |
|---|---|
| `AD_Client_ID` | Client |
| `AD_Org_ID` | Organization |
| `IsActive` | Active? (`Y`, `N`) |
| `Created`, `CreatedBy` | Creation time and user |
| `Updated`, `UpdatedBy` | Time and user of the last change |
| `TableName_UU` | Universal identifier of the record (UUID) |

### Table prefixes

| Prefix | Subject |
|---|---|
| `C_` | Common functions such as partners, orders, invoices and payments |
| `M_` | Products, stock, shipping |
| `AD_` | Application dictionary, users, access |
| `GL_`, `Fact_` | Accounting |
| `PP_`, `S_` | Manufacturing and resources |
| `A_` | Fixed assets |
| `R_` | Requests |
| `HR_` | Human resources, payroll |
| `PA_` | Financial reports, goals |

### Read your own dictionary

Tables and columns added by your company are also recorded in [`AD_Table`](../modules/18-sozluk.md#ad_table) and [`AD_Column`](../modules/18-sozluk.md#ad_column).

```sql
SELECT t.TableName, c.ColumnName, c.Name, c.FieldLength
FROM AD_Table t
JOIN AD_Column c ON c.AD_Table_ID = t.AD_Table_ID
WHERE LOWER(t.TableName) = 'c_order'
ORDER BY c.ColumnName;
```

## Code lists

### `C_Order.DocStatus`: document status (same for all documents)

| Code | Meaning |
|---|---|
| ?? | Unknown |
| AP | Approved |
| CL | Closed |
| CO | Completed |
| DR | Drafted |
| IN | Invalid |
| IP | In Progress |
| NA | Not Approved |
| RE | Reversed |
| VO | Voided |
| WC | Waiting Confirmation |
| WP | Waiting Payment |

### `C_Order.DocAction`: document action

| Code | Meaning |
|---|---|
| -- | <None> |
| AP | Approve |
| CL | Close |
| CO | Complete |
| IN | Invalidate |
| PO | Post |
| PR | Prepare |
| RA | Reverse - Accrual |
| RC | Reverse - Correct |
| RE | Re-activate |
| RJ | Reject |
| VO | Void |
| WC | Wait Complete |
| XL | Unlock |

### `C_DocType.DocSubTypeSO`: sales order type

| Code | Meaning |
|---|---|
| OB | Quotation |
| ON | Proposal |
| PR | Prepay Order |
| RM | Return Material |
| SO | Standard Order |
| WI | On Credit Order |
| WP | Warehouse Order |
| WR | POS Order |

### `M_Transaction.MovementType`: stock movement type

| Code | Meaning |
|---|---|
| C+ | Customer Returns |
| C- | Customer Shipment |
| I+ | Inventory In |
| I- | Inventory Out |
| M+ | Movement To |
| M- | Movement From |
| P+ | Production + |
| P- | Production - |
| V+ | Vendor Receipts |
| V- | Vendor Returns |
| W+ | Work Order + |
| W- | Work Order - |

### `Fact_Acct.PostingType`: posting type

| Code | Meaning |
|---|---|
| A | Actual |
| B | Budget |
| E | Commitment |
| R | Reservation |
| S | Statistical |

### `C_ElementValue.AccountType`: account type

| Code | Meaning |
|---|---|
| A | Asset |
| E | Expense |
| L | Liability |
| M | Memo |
| O | Owner's Equity |
| R | Revenue |

### `M_Product.ProductType`: product type

| Code | Meaning |
|---|---|
| A | Asset |
| E | Expense type |
| I | Item |
| O | Online |
| R | Resource |
| S | Service |

### `C_Payment.TenderType`: tender type

| Code | Meaning |
|---|---|
| A | Direct Deposit |
| C | Credit Card |
| D | Direct Debit |
| K | Check |
| T | Account |
| X | Cash |

### `C_Order.PaymentRule`: payment rule

| Code | Meaning |
|---|---|
| B | Cash |
| D | Direct Debit |
| K | Credit Card |
| M | Mixed POS Payment |
| P | On Credit |
| S | Check |
| T | Direct Deposit |

### `C_Order.InvoiceRule`: invoice rule

| Code | Meaning |
|---|---|
| D | After Delivery |
| I | Immediate |
| O | After Order delivered |
| S | Customer Schedule after Delivery |

### `C_Order.DeliveryRule`: delivery rule

| Code | Meaning |
|---|---|
| A | Availability |
| F | Force |
| L | Complete Line |
| M | Manual |
| O | Complete Order |
| R | After Payment |

### `C_BPartner.SOCreditStatus`: customer credit status

| Code | Meaning |
|---|---|
| H | Credit Hold |
| O | Credit OK |
| S | Credit Stop |
| W | Credit Watch |
| X | No Credit Check |

### `C_PeriodControl.PeriodStatus`: period status

| Code | Meaning |
|---|---|
| C | Closed |
| D | Document closed |
| N | Never opened |
| O | Open |
| P | Permanently closed |

### `C_DocType.DocBaseType`: document base type

| Code | Meaning |
|---|---|
| SOO | Sales order |
| POO | Purchase order |
| POR | Purchase requisition |
| ARI | Customer invoice |
| ARC | Customer credit memo |
| ARF | Customer pro forma invoice |
| API | Vendor invoice |
| APC | Vendor credit memo |
| ARR | Receipt |
| APP | Payment |
| MMS | Shipment |
| MMR | Material receipt |
| MMI | Physical inventory |
| MMM | Inventory movement |
| MMP | Production |
| CMA | Allocation |
| CMB | Bank statement |
| CMC | Cash journal |
| GLJ | GL journal |
