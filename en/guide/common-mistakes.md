# Common Mistakes

[← Home](../README.md)

## Table or column not found

PostgreSQL stores the names in lower case. `C_Order` works without quotes, but `"C_Order"` in quotes is not found. The schema is usually `adempiere`.

```sql
SET search_path TO adempiere, public;
```

## Purchases are mixed into the sales total

Sales and purchases are in the same table. Add `IsSOTrx = 'Y'` to the query.

## Drafts and voided documents are counted

Take only completed and closed documents.

```sql
SELECT DocStatus, COUNT(*) FROM C_Invoice GROUP BY DocStatus ORDER BY 1;
```

## Credit memos increase the total

The amounts of credit memos are stored as positive. Use `DocBaseType` (`ARC`, `APC`) in [`C_DocType`](../modules/09-muhasebe.md#c_doctype) to find them and change the sign.

## The open balance is wrong

Payments of an invoice are tracked in [`C_AllocationLine`](../modules/08-odeme.md#c_allocationline), not directly in [`C_Payment`](../modules/08-odeme.md#c_payment). The discount (`DiscountAmt`) and the write-off (`WriteOffAmt`) also settle the invoice. The amounts are negative for vendor payments.

## The trial balance is doubled

With several accounting schemas every document is posted to each of them. Use one `C_AcctSchema_ID` and `PostingType = 'A'` in the [`Fact_Acct`](../modules/09-muhasebe.md#fact_acct) query.

```sql
SELECT C_AcctSchema_ID, Name FROM C_AcctSchema ORDER BY 1;
```

## The document is not in accounting

The accounting entry is created after the document is completed. If `Posted` is not `Y`, it has not been written yet.

```sql
SELECT DocumentNo, DateInvoiced, Posted
FROM C_Invoice
WHERE DocStatus IN ('CO', 'CL') AND Posted <> 'Y';
```

## The stock quantity is repeated

[`M_StorageOnHand`](../modules/04-stok.md#m_storageonhand) has a row per locator, lot and date for a product. Add up `QtyOnHand` for the product total.
