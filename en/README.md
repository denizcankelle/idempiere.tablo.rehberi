[Türkçe](../README.md)

# iDempiere Table Guide

English reference for the database of the open source iDempiere ERP (PostgreSQL, Oracle), split into modules. 504 tables and 6,079 fields with their types, descriptions, codes and relations. Based on version 13.

> **Note:** The descriptions were prepared with the help of AI. This is not official documentation and may contain mistakes. Tables vary by version and installed plug-ins. Check against your own database before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/idempiere.tablo.rehberi/en/)** (works on phones too).

## Modules

| Module | Tables |
|---|---|
| [Business Partners and Addresses](modules/01-cari.md) | 26 |
| [Products](modules/02-urun.md) | 27 |
| [Prices and Discounts](modules/03-fiyat.md) | 8 |
| [Stock and Warehouses](modules/04-stok.md) | 27 |
| [Orders and Shipping](modules/05-siparis.md) | 24 |
| [Purchasing and Requests for Quotation](modules/06-satinalma.md) | 15 |
| [Invoices and Taxes](modules/07-fatura.md) | 46 |
| [Payments, Bank and Cash](modules/08-odeme.md) | 30 |
| [Accounting](modules/09-muhasebe.md) | 42 |
| [Costing](modules/10-maliyet.md) | 6 |
| [Manufacturing and Planning](modules/11-uretim.md) | 34 |
| [Fixed Assets](modules/12-varlik.md) | 35 |
| [Projects and Services](modules/13-proje.md) | 21 |
| [Requests and Communication](modules/14-talep.md) | 15 |
| [Human Resources and Payroll](modules/15-ik.md) | 25 |
| [Financial Reports and Goals](modules/16-rapor.md) | 20 |
| [System, Users and Access](modules/17-sistem.md) | 57 |
| [Application Dictionary and Workflow](modules/18-sozluk.md) | 46 |

## Other files

- [List of all tables](https://denizcankelle.github.io/idempiere.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, basic concepts and codes](guide/tables.md)
- [Ready-made reports](reports/README.md): customer ageing, payables, stock, open orders, sales, trial balance, receipts, tax, production, minimum stock, shipments not invoiced, unallocated payments, requisitions, price list, expiry dates, statement
- [Table relations](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/idempiere.html))
- [Common mistakes](guide/common-mistakes.md)
- [Checking against your own system](../dogrulama/README.md) (in Turkish)
- [Changelog](CHANGELOG.md)

Search all programs together and compare their tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- **Fields found in every table:** `AD_Client_ID`, `AD_Org_ID`, `IsActive`, `Created`, `CreatedBy`, `Updated`, `UpdatedBy` and the field ending in `_UU` are not repeated in each table. Their meanings are on the [Most used tables](guide/tables.md) page.
- **Types:** general types. `numeric(10)` is a number, `numeric` an amount or quantity, and `char(1)` holds `Y` and `N`.
- **Not included:** temporary tables, import (`I_`) tables, views and some technical fields.
- **ADempiere and Compiere:** iDempiere comes from these programs, so most tables exist there under the same names, but the fields may differ.
- The sample queries only read data.

## How it was prepared

Tables, fields, types, codes and links were read by a script from the table definitions in the version 13 source code of iDempiere. The descriptions were written for this guide. The reports were run with made-up data in a PostgreSQL database, on tables created with the same names and types, and the results were compared with values worked out by hand.

## Sources

- [idempiere/idempiere](https://github.com/idempiere/idempiere), branch `release-13`, GNU GPL v2

Only facts such as names, types, codes, screen labels and relations were taken. No code or description texts were copied from the source.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/idempiere.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details. The English texts are in `ceviri/en.json`; after a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order. GitHub runs the same check automatically.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

iDempiere is an open source community project. This guide is not affiliated with the iDempiere project.
