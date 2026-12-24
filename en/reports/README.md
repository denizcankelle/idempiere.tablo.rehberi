# Reports

[← Home](../README.md)

| Report | What it shows |
|---|---|
| [Customer ageing](01-musteri-yaslandirma.sql) | Open invoices by days overdue: 30/60/90 |
| [Payables](02-satici-borclari.sql) | Unpaid vendor invoices |
| [Stock on hand](03-stok-durumu.sql) | Quantity on hand by warehouse |
| [Open sales orders](04-acik-siparisler.sql) | Order lines not delivered yet |
| [Open purchase orders](05-acik-satinalma-siparisleri.sql) | Purchase order lines not received yet |
| [Monthly sales](06-aylik-satis.sql) | Monthly sales net of credit memos |
| [Best-selling products](07-en-cok-satan-urunler.sql) | Quantity and amount by product, net of credit memos |
| [Slow-moving stock](08-hareketsiz-stok.sql) | Products with no customer shipments for 180 days |
| [Trial balance](09-mizan.sql) | Debit, credit and balance by account |
| [Receipts and payments](10-banka-hareketleri.sql) | Receipts and payments by bank account |
| [Tax summary](11-vergi-ozeti.sql) | Tax base and tax by rate on sales and purchase invoices |
| [Production summary](12-uretim-fisleri.sql) | Completed production quantity by product |

## Before you run them

- The queries are for **PostgreSQL**. The tables are usually in the `adempiere` schema; if they are not found, first run `SET search_path TO adempiere, public;`.
- Replace `AD_Client_ID = 1000000` with your own client number.
- Amounts are in the currency of the document. The trial balance is in the accounting currency.
- Change the dates inside the query.
- The queries do not apply the roles and access rules of iDempiere. Use a database user with read-only rights.
