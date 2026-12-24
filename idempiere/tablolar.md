# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Müşteri, satıcı, çalışan | [`C_BPartner`](../moduller/01-cari.md#c_bpartner) |
| Adres, ilgili kişi | [`C_BPartner_Location`](../moduller/01-cari.md#c_bpartner_location), [`C_Location`](../moduller/01-cari.md#c_location), [`AD_User`](../moduller/17-sistem.md#ad_user) |
| Ürün | [`M_Product`](../moduller/02-urun.md#m_product), [`M_Product_Category`](../moduller/02-urun.md#m_product_category) |
| Fiyat listesi | [`M_PriceList`](../moduller/03-fiyat.md#m_pricelist), [`M_PriceList_Version`](../moduller/03-fiyat.md#m_pricelist_version), [`M_ProductPrice`](../moduller/03-fiyat.md#m_productprice) |
| Stok miktarı | [`M_StorageOnHand`](../moduller/04-stok.md#m_storageonhand), [`M_StorageReservation`](../moduller/04-stok.md#m_storagereservation) |
| Stok hareketi | [`M_Transaction`](../moduller/04-stok.md#m_transaction) |
| Depo, raf | [`M_Warehouse`](../moduller/04-stok.md#m_warehouse), [`M_Locator`](../moduller/04-stok.md#m_locator) |
| Parti, seri, özellik | [`M_AttributeSetInstance`](../moduller/02-urun.md#m_attributesetinstance) |
| Sipariş (satış ve alış) | [`C_Order`](../moduller/05-siparis.md#c_order), [`C_OrderLine`](../moduller/05-siparis.md#c_orderline) |
| Sevkiyat, mal kabul | [`M_InOut`](../moduller/05-siparis.md#m_inout), [`M_InOutLine`](../moduller/05-siparis.md#m_inoutline) |
| Fatura (satış ve alış) | [`C_Invoice`](../moduller/07-fatura.md#c_invoice), [`C_InvoiceLine`](../moduller/07-fatura.md#c_invoiceline), [`C_InvoiceTax`](../moduller/07-fatura.md#c_invoicetax) |
| Tahsilat, ödeme | [`C_Payment`](../moduller/08-odeme.md#c_payment) |
| Fatura kapama | [`C_AllocationHdr`](../moduller/08-odeme.md#c_allocationhdr), [`C_AllocationLine`](../moduller/08-odeme.md#c_allocationline) |
| Banka, ekstre | [`C_BankAccount`](../moduller/08-odeme.md#c_bankaccount), [`C_BankStatement`](../moduller/08-odeme.md#c_bankstatement), [`C_BankStatementLine`](../moduller/08-odeme.md#c_bankstatementline) |
| Muhasebe kayıtları | [`Fact_Acct`](../moduller/09-muhasebe.md#fact_acct) |
| Hesap planı | [`C_ElementValue`](../moduller/09-muhasebe.md#c_elementvalue), [`C_AcctSchema`](../moduller/09-muhasebe.md#c_acctschema) |
| Yevmiye fişi | [`GL_Journal`](../moduller/09-muhasebe.md#gl_journal), [`GL_JournalLine`](../moduller/09-muhasebe.md#gl_journalline) |
| Maliyet | [`M_Cost`](../moduller/10-maliyet.md#m_cost), [`M_CostDetail`](../moduller/10-maliyet.md#m_costdetail) |
| Ürün ağacı, üretim | [`PP_Product_BOM`](../moduller/11-uretim.md#pp_product_bom), [`PP_Product_BOMLine`](../moduller/11-uretim.md#pp_product_bomline), [`M_Production`](../moduller/11-uretim.md#m_production), [`M_ProductionLine`](../moduller/11-uretim.md#m_productionline) |
| Duran varlık | [`A_Asset`](../moduller/12-varlik.md#a_asset) |
| Proje | [`C_Project`](../moduller/13-proje.md#c_project) |
| Talep | [`R_Request`](../moduller/14-talep.md#r_request) |
| Belge tipi | [`C_DocType`](../moduller/09-muhasebe.md#c_doctype) |
| Kullanıcı, rol | [`AD_User`](../moduller/17-sistem.md#ad_user), [`AD_Role`](../moduller/17-sistem.md#ad_role) |
| Tablo ve alan sözlüğü | [`AD_Table`](../moduller/18-sozluk.md#ad_table), [`AD_Column`](../moduller/18-sozluk.md#ad_column) |

## Temel kavramlar

### Satış ve alış aynı tabloda

Sipariş, sevkiyat ve faturada satış ile alış aynı tablodadır. Ayrım `IsSOTrx` alanındadır: `Y` satış, `N` alış.

### Şirket ve organizasyon

`AD_Client_ID` şirketin (client), `AD_Org_ID` organizasyonun numarasıdır. `0` değeri sistemi veya bütün organizasyonları gösterir.

```sql
SELECT AD_Client_ID, Value, Name FROM AD_Client ORDER BY 1;
```

### Her tabloda bulunan alanlar

| Alan | Anlamı |
|---|---|
| `AD_Client_ID` | Şirket |
| `AD_Org_ID` | Organizasyon |
| `IsActive` | Etkin mi? (`Y`, `N`) |
| `Created`, `CreatedBy` | Oluşturulma zamanı ve kullanıcı |
| `Updated`, `UpdatedBy` | Son değişiklik zamanı ve kullanıcı |
| `TabloAdı_UU` | Kaydın evrensel kimliği (UUID) |

### Tablo ön ekleri

| Ön ek | Konu |
|---|---|
| `C_` | Cari, sipariş, fatura, ödeme gibi ortak işler |
| `M_` | Ürün, stok, sevkiyat |
| `AD_` | Uygulama sözlüğü, kullanıcı, yetki |
| `GL_`, `Fact_` | Muhasebe |
| `PP_`, `S_` | Üretim ve kaynak |
| `A_` | Duran varlık |
| `R_` | Talep |
| `HR_` | İnsan kaynakları, bordro |
| `PA_` | Finansal rapor, hedef |

### Kendi sözlüğünüzden okuyun

Şirketinizin eklediği tablo ve alanlar da [`AD_Table`](../moduller/18-sozluk.md#ad_table) ve [`AD_Column`](../moduller/18-sozluk.md#ad_column) içinde yazılıdır.

```sql
SELECT t.TableName, c.ColumnName, c.Name, c.FieldLength
FROM AD_Table t
JOIN AD_Column c ON c.AD_Table_ID = t.AD_Table_ID
WHERE LOWER(t.TableName) = 'c_order'
ORDER BY c.ColumnName;
```

## Kod listeleri

### `C_Order.DocStatus`: belge durumu (bütün belgelerde aynı)

| Kod | Anlamı |
|---|---|
| ?? | Bilinmiyor |
| AP | Onaylandı |
| CL | Kapandı |
| CO | Tamamlandı |
| DR | Taslak |
| IN | Geçersiz |
| IP | İşlemde |
| NA | Onaylanmadı |
| RE | Ters çevrildi |
| VO | İptal edildi |
| WC | Onay bekliyor |
| WP | Ödeme bekliyor |

### `C_Order.DocAction`: belge işlemi

| Kod | Anlamı |
|---|---|
| -- | Yok |
| AP | Onayla |
| CL | Kapat |
| CO | Tamamla |
| IN | Geçersiz kıl |
| PO | Muhasebeleştir |
| PR | Hazırla |
| RA | Yeni tarihle ters çevir |
| RC | Aynı tarihle ters çevir |
| RE | Yeniden aç |
| RJ | Reddet |
| VO | İptal et |
| WC | Tamamlanmayı bekle |
| XL | Kilidi aç |

### `C_DocType.DocSubTypeSO`: satış siparişi türü

| Kod | Anlamı |
|---|---|
| OB | Teklif (stok ayırır) |
| ON | Teklif (stok ayırmaz) |
| PR | Peşin ödemeli sipariş |
| RM | İade |
| SO | Standart sipariş |
| WI | Vadeli sipariş |
| WP | Depo siparişi |
| WR | POS siparişi |

### `M_Transaction.MovementType`: stok hareketi türü

| Kod | Anlamı |
|---|---|
| C+ | Müşteri iadesi |
| C- | Müşteriye sevkiyat |
| I+ | Sayım girişi |
| I- | Sayım çıkışı |
| M+ | Transfer girişi |
| M- | Transfer çıkışı |
| P+ | Üretim girişi |
| P- | Üretim çıkışı |
| V+ | Satıcıdan mal kabul |
| V- | Satıcıya iade |
| W+ | İş emri girişi |
| W- | İş emri çıkışı |

### `Fact_Acct.PostingType`: kayıt türü

| Kod | Anlamı |
|---|---|
| A | Gerçekleşen |
| B | Bütçe |
| E | Taahhüt |
| R | Rezervasyon |
| S | İstatistik |

### `C_ElementValue.AccountType`: hesap türü

| Kod | Anlamı |
|---|---|
| A | Varlık |
| E | Gider |
| L | Yükümlülük |
| M | Nazım |
| O | Özkaynak |
| R | Gelir |

### `M_Product.ProductType`: ürün türü

| Kod | Anlamı |
|---|---|
| A | Varlık |
| E | Masraf türü |
| I | Stok ürünü |
| O | Çevrim içi |
| R | Kaynak |
| S | Hizmet |

### `C_Payment.TenderType`: ödeme aracı

| Kod | Anlamı |
|---|---|
| A | Havale |
| C | Kredi kartı |
| D | Otomatik tahsilat |
| K | Çek |
| T | Hesap |
| X | Nakit |

### `C_Order.PaymentRule`: ödeme şekli

| Kod | Anlamı |
|---|---|
| B | Nakit |
| D | Otomatik tahsilat |
| K | Kredi kartı |
| M | Karma POS ödemesi |
| P | Veresiye (vadeli) |
| S | Çek |
| T | Havale |

### `C_Order.InvoiceRule`: faturalama kuralı

| Kod | Anlamı |
|---|---|
| D | Teslimden sonra |
| I | Hemen |
| O | Siparişin tamamı teslim edilince |
| S | Müşterinin fatura takvimine göre |

### `C_Order.DeliveryRule`: teslim kuralı

| Kod | Anlamı |
|---|---|
| A | Stok oldukça |
| F | Stoka bakmadan |
| L | Satır tamamlanınca |
| M | Elle |
| O | Sipariş tamamlanınca |
| R | Ödemeden sonra |

### `C_BPartner.SOCreditStatus`: müşteri kredi durumu

| Kod | Anlamı |
|---|---|
| H | Yeni sipariş kapalı |
| O | Uygun |
| S | Durduruldu |
| W | İzlemede |
| X | Kontrol yok |

### `C_PeriodControl.PeriodStatus`: dönem durumu

| Kod | Anlamı |
|---|---|
| C | Kapandı |
| D | Belgeler kapandı |
| N | Hiç açılmadı |
| O | Açık |
| P | Kalıcı kapalı |

### `C_DocType.DocBaseType`: temel belge türü

| Kod | Anlamı |
|---|---|
| SOO | Satış siparişi |
| POO | Satınalma siparişi |
| POR | Satınalma talebi |
| ARI | Satış faturası |
| ARC | Satış iade faturası |
| ARF | Satış proforma faturası |
| API | Alış faturası |
| APC | Alış iade faturası |
| ARR | Tahsilat |
| APP | Ödeme |
| MMS | Sevkiyat |
| MMR | Mal kabul |
| MMI | Stok sayımı |
| MMM | Stok transferi |
| MMP | Üretim |
| CMA | Fatura kapama |
| CMB | Banka ekstresi |
| CMC | Kasa |
| GLJ | Yevmiye fişi |
