# Hazır Raporlar

[← Ana sayfa](../../README.md)

| Rapor | Ne gösterir |
|---|---|
| [Müşteri yaşlandırma](01-musteri-yaslandirma.sql) | Açık faturaların vadeye göre 30/60/90 gün dağılımı |
| [Satıcı borçları](02-satici-borclari.sql) | Ödenmemiş alış faturaları |
| [Stok durumu](03-stok-durumu.sql) | Depo bazında eldeki miktar |
| [Açık satış siparişleri](04-acik-siparisler.sql) | Teslim edilmemiş sipariş satırları |
| [Açık satınalma siparişleri](05-acik-satinalma-siparisleri.sql) | Teslim alınmamış satınalma satırları |
| [Aylık satış](06-aylik-satis.sql) | İadeler düşülmüş aylık satış |
| [En çok satan ürünler](07-en-cok-satan-urunler.sql) | Ürün bazında miktar ve tutar, iadeler düşülmüş |
| [Hareketsiz stoklar](08-hareketsiz-stok.sql) | 180 gündür müşteriye çıkışı olmayan stoklar |
| [Mizan](09-mizan.sql) | Hesap bazında borç, alacak ve bakiye |
| [Tahsilat ve ödeme özeti](10-banka-hareketleri.sql) | Banka hesabı bazında tahsilat ve ödeme toplamı |
| [Vergi özeti](11-vergi-ozeti.sql) | Satış ve alış faturalarında vergi oranına göre matrah ve vergi |
| [Üretim özeti](12-uretim-fisleri.sql) | Ürün bazında tamamlanan üretim miktarı |
| [Asgari stokun altındakiler](13-asgari-stok.sql) | İkmal tanımındaki en az miktarın altına düşen ürünler |
| [Satış temsilcisi cirosu](14-satis-temsilcisi-cirosu.sql) | Faturadaki satış temsilcisi bazında net satış |
| [Faturalanmamış sevkiyatlar](15-faturalanmamis-sevkiyatlar.sql) | Müşteriye çıkan ama faturalanmayan sevkiyat satırları |
| [Eşleşmemiş ödemeler](16-eslesmemis-odemeler.sql) | Faturaya bağlanmamış tahsilat ve ödemeler |
| [Bekleyen satınalma talepleri](17-bekleyen-satinalma-talepleri.sql) | Siparişe dönüşmemiş talep satırları |
| [Satış fiyat listesi](18-satis-fiyat-listesi.sql) | Her satış listesinin geçerli sürümündeki fiyatlar |
| [Son kullanma tarihi yaklaşanlar](19-son-kullanma-tarihi.sql) | Lot bazında son kullanma tarihi ve eldeki miktar |
| [Tedarikçi bazında alış](20-tedarikci-bazinda-alis.sql) | Satıcı faturalarının tedarikçiye göre toplamı |
| [Müşteri ekstresi](21-musteri-ekstresi.sql) | Faturalar ve tahsilatlar, yürüyen bakiyeyle |

## Çalıştırmadan önce

- Sorgular **PostgreSQL** içindir. Tablolar genellikle `adempiere` şemasındadır; bulunamazsa önce `SET search_path TO adempiere, public;` çalıştırın.
- `AD_Client_ID = 1000000` yerine kendi şirket numaranızı yazın.
- Tutarlar belgenin para birimindedir. Mizan muhasebe para birimindedir.
- Tarihleri sorgunun içinden değiştirin.
- Sorgular iDempiere'in rol ve yetki kurallarını uygulamaz. Yalnızca okuma yetkisi olan bir veritabanı kullanıcısı kullanın.
