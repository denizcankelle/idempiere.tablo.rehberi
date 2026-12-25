[English](en/README.md)

# iDempiere Tablo Rehberi

Açık kaynaklı iDempiere ERP programının veritabanı (PostgreSQL, Oracle) için modüllere ayrılmış Türkçe başvuru kaynağı. 504 tablo ve 6.079 alan; tipleri, açıklamaları, kodları ve ilişkileriyle burada. Sürüm 13'e göre hazırlandı.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje resmî doküman değildir ve hata içerebilir. Tablolar sürüme ve yüklenen eklentilere göre değişir. Kullanmadan önce kendi veritabanınızda kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/idempiere.tablo.rehberi/)** (telefonda da çalışır).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Cari ve Adres](moduller/01-cari.md) | 26 |
| [Ürün](moduller/02-urun.md) | 27 |
| [Fiyat ve İskonto](moduller/03-fiyat.md) | 8 |
| [Stok ve Depo](moduller/04-stok.md) | 27 |
| [Sipariş ve Sevkiyat](moduller/05-siparis.md) | 24 |
| [Satınalma ve Teklif İsteği](moduller/06-satinalma.md) | 15 |
| [Fatura ve Vergi](moduller/07-fatura.md) | 46 |
| [Ödeme, Banka ve Kasa](moduller/08-odeme.md) | 30 |
| [Muhasebe](moduller/09-muhasebe.md) | 42 |
| [Maliyet](moduller/10-maliyet.md) | 6 |
| [Üretim ve Planlama](moduller/11-uretim.md) | 34 |
| [Duran Varlık](moduller/12-varlik.md) | 35 |
| [Proje ve Hizmet](moduller/13-proje.md) | 21 |
| [Talep ve İletişim](moduller/14-talep.md) | 15 |
| [İnsan Kaynakları ve Bordro](moduller/15-ik.md) | 25 |
| [Finansal Rapor ve Hedef](moduller/16-rapor.md) | 20 |
| [Sistem, Kullanıcı ve Yetki](moduller/17-sistem.md) | 57 |
| [Uygulama Sözlüğü ve İş Akışı](moduller/18-sozluk.md) | 46 |

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/idempiere.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç: en çok kullanılan tablolar, temel kavramlar ve kodlar](idempiere/tablolar.md)
- [Hazır raporlar](idempiere/raporlar/README.md): müşteri yaşlandırma, satıcı borçları, stok, açık siparişler, satış, mizan, tahsilat, vergi, üretim, asgari stok, faturalanmamış sevkiyat, eşleşmemiş ödeme, talep, fiyat listesi, son kullanma, ekstre
- [Tablo ilişki şeması](idempiere/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/idempiere.html))
- [Sık yapılan hatalar](idempiere/sik-yapilan-hatalar.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Bütün programlarda birden arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/)

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- **Her tabloda bulunan alanlar:** `AD_Client_ID`, `AD_Org_ID`, `IsActive`, `Created`, `CreatedBy`, `Updated`, `UpdatedBy` ve `_UU` ile biten alan tablolara tek tek yazılmadı. Anlamları [Sık kullanılan tablolar](idempiere/tablolar.md) sayfasındadır.
- **Tipler:** genel tiptir. `numeric(10)` numara, `numeric` tutar veya miktar, `char(1)` ise `Y` ve `N` değerlerini tutar.
- **Alınmayanlar:** geçici tablolar, içe aktarma (`I_`) tabloları, görünümler ve bazı teknik alanlar.
- **ADempiere ve Compiere:** iDempiere bu programlardan geldiği için tabloların çoğu onlarda da aynı adla bulunur, ama alanlar değişebilir.
- Örnek sorgular yalnızca okuma yapar.

## Nasıl hazırlandı?

Tablo, alan, tip, kod ve bağlantılar iDempiere'in sürüm 13 kaynak kodundaki tablo tanımlarından bir betikle okundu. Açıklamalar bu rehber için yazıldı. Hazır raporlar bir PostgreSQL veritabanında, aynı ad ve tiplerle kurulan tablolarda uydurma veriyle çalıştırıldı ve sonuçlar elle hesaplanan değerlerle karşılaştırıldı.

## Kaynaklar

- [idempiere/idempiere](https://github.com/idempiere/idempiere), `release-13` dalı, GNU GPL v2

Yalnızca ad, tip, kod, ekran etiketi ve ilişki gibi olgular alındı. Kaynaktan kod veya açıklama metni kopyalanmadı.

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/idempiere.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

iDempiere, açık kaynaklı bir topluluk projesidir. Bu rehber iDempiere projesiyle bağlantılı değildir.
