# Sık Yapılan Hatalar

[← Ana sayfa](../README.md)

## Tablo veya alan bulunamadı

PostgreSQL adları küçük harfle saklar. `C_Order` diye tırnaksız yazınca çalışır, `"C_Order"` diye tırnaklı yazınca bulunamaz. Şema adı genellikle `adempiere` olur.

```sql
SET search_path TO adempiere, public;
```

## Satış toplamına alışlar karışıyor

Satış ve alış aynı tablodadır. Sorguya `IsSOTrx = 'Y'` ekleyin.

## Taslak ve iptal belgeler toplama giriyor

Yalnızca tamamlanan ve kapanan belgeleri alın.

```sql
SELECT DocStatus, COUNT(*) FROM C_Invoice GROUP BY DocStatus ORDER BY 1;
```

## İadeler toplamı artırıyor

İade faturalarının tutarı artı yazılır. Türü [`C_DocType`](../moduller/09-muhasebe.md#c_doctype) tablosundaki `DocBaseType` alanından (`ARC`, `APC`) anlayıp tutarı eksiye çevirin.

## Açık bakiye yanlış

Faturaya yapılan ödeme doğrudan [`C_Payment`](../moduller/08-odeme.md#c_payment) ile değil, [`C_AllocationLine`](../moduller/08-odeme.md#c_allocationline) ile izlenir. İskonto (`DiscountAmt`) ve silinen tutar (`WriteOffAmt`) da faturayı kapatır. Alış ödemelerinde tutar eksidir.

## Mizan iki kat çıkıyor

Birden çok muhasebe şeması varsa her belge her şemaya ayrı yazılır. [`Fact_Acct`](../moduller/09-muhasebe.md#fact_acct) sorgusunda tek `C_AcctSchema_ID` ve `PostingType = 'A'` kullanın.

```sql
SELECT C_AcctSchema_ID, Name FROM C_AcctSchema ORDER BY 1;
```

## Belge muhasebede yok

Belge tamamlansa da muhasebe kaydı sonradan oluşur. `Posted` alanı `Y` değilse kayıt henüz yazılmamıştır.

```sql
SELECT DocumentNo, DateInvoiced, Posted
FROM C_Invoice
WHERE DocStatus IN ('CO', 'CL') AND Posted <> 'Y';
```

## Stok miktarı tekrar ediyor

[`M_StorageOnHand`](../moduller/04-stok.md#m_storageonhand) ürün için raf, parti ve tarih başına ayrı satır tutar. Ürün toplamı için `QtyOnHand` alanını toplayın.
