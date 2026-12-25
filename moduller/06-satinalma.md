# Satınalma ve Teklif İsteği Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_Requisition`](#m_requisition) | Satınalma talepleri | 18 |
| [`M_RequisitionLine`](#m_requisitionline) | Satınalma talebi satırları | 13 |
| [`C_RfQ`](#c_rfq) | Teklif istekleri | 22 |
| [`C_RfQLine`](#c_rfqline) | Teklif isteği satırları | 10 |
| [`C_RfQLineQty`](#c_rfqlineqty) | Teklif isteği satırının miktarları | 9 |
| [`C_RfQResponse`](#c_rfqresponse) | Satıcı teklifleri | 20 |
| [`C_RfQResponseLine`](#c_rfqresponseline) | Satıcı teklifinin satırları | 10 |
| [`C_RfQResponseLineQty`](#c_rfqresponselineqty) | Teklif satırının miktar ve fiyatları | 6 |
| [`C_RfQ_Topic`](#c_rfq_topic) | Teklif isteği konuları | 5 |
| [`C_RfQ_TopicSubscriber`](#c_rfq_topicsubscriber) | Konuya abone satıcılar | 5 |
| [`C_RfQ_TopicSubscriberOnly`](#c_rfq_topicsubscriberonly) | Abone satıcının ürün kısıtları | 5 |
| [`M_MatchPO`](#m_matchpo) | Sipariş, mal kabul ve fatura eşleştirmesi | 17 |
| [`M_MatchInv`](#m_matchinv) | Mal kabul ve fatura eşleştirmesi | 14 |
| [`C_LandedCost`](#c_landedcost) | Ek maliyetler (navlun, gümrük gibi) | 9 |
| [`C_LandedCostAllocation`](#c_landedcostallocation) | Ek maliyetin ürünlere dağılımı | 9 |

## M_Requisition

Satınalma talepleri

**Birincil anahtar:** `M_Requisition_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Requisition_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `DateRequired` | timestamp |  | Gereken tarih |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `Help` | varchar |  | Yardım metni |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `TotalLines` | numeric |  | Satır toplamı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_RequisitionLine

Satınalma talebi satırları

**Birincil anahtar:** `M_RequisitionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_RequisitionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Requisition_ID` | numeric | 10 | Satınalma talebi |
| `PriceActual` | numeric |  | Birim fiyat |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Requisition_ID` | [`M_Requisition`](#m_requisition) | M_Requisition_ID ile eşleşir |

## C_RfQ

Teklif istekleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RfQ_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQ_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_RfQ_Topic_ID` | numeric | 10 | Teklif isteği konusu |
| `DateResponse` | timestamp |  | Cevap tarihi |
| `DateWorkComplete` | timestamp |  | İş bitişi |
| `DateWorkStart` | timestamp |  | İş başlangıcı |
| `DeliveryDays` | numeric | 10 | Teslim süresi (gün) |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `Help` | varchar |  | Yardım metni |
| `IsQuoteAllQty` | char | 1 | Bütün miktarlara teklif gerekli mi? |
| `IsQuoteTotalAmt` | char | 1 | Toplam tutara teklif gerekli mi? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `Margin` | numeric |  | Marj yüzdesi |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |
| `QuoteType` | varchar |  | Teklif isteği türü |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_RfQ_Topic_ID` | [`C_RfQ_Topic`](#c_rfq_topic) | C_RfQ_Topic_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_RfQLine

Teklif isteği satırları

**Birincil anahtar:** `C_RfQLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RfQ_ID` | numeric | 10 | Teklif isteği |
| `DateWorkComplete` | timestamp |  | İş bitişi |
| `DateWorkStart` | timestamp |  | İş başlangıcı |
| `DeliveryDays` | numeric | 10 | Teslim süresi (gün) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RfQ_ID` | [`C_RfQ`](#c_rfq) | C_RfQ_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_RfQLineQty

Teklif isteği satırının miktarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RfQLineQty_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQLineQty_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BestResponseAmt` | numeric |  | En iyi teklif tutarı |
| `C_RfQLine_ID` | numeric | 10 | Teklif isteği satırı |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `IsOfferQty` | char | 1 | Teklif miktarı mı? |
| `IsPurchaseQty` | char | 1 | Alınacak miktar mı? |
| `Margin` | numeric |  | Marj yüzdesi |
| `OfferAmt` | numeric |  | Teklif tutarı |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RfQLine_ID` | [`C_RfQLine`](#c_rfqline) | C_RfQLine_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |

## C_RfQResponse

Satıcı teklifleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RfQResponse_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQResponse_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_RfQ_ID` | numeric | 10 | Teklif isteği |
| `DateResponse` | timestamp |  | Cevap tarihi |
| `DateWorkComplete` | timestamp |  | İş bitişi |
| `DateWorkStart` | timestamp |  | İş başlangıcı |
| `DeliveryDays` | numeric | 10 | Teslim süresi (gün) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsComplete` | char | 1 | Tamamlandı mı? |
| `IsSelectedWinner` | char | 1 | Seçilen teklif mi? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `Name` | varchar |  | Ad |
| `Price` | numeric |  | Fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `Ranking` | numeric | 10 | Sıralama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_RfQ_ID` | [`C_RfQ`](#c_rfq) | C_RfQ_ID ile eşleşir |

## C_RfQResponseLine

Satıcı teklifinin satırları

**Birincil anahtar:** `C_RfQResponseLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQResponseLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RfQLine_ID` | numeric | 10 | Teklif isteği satırı |
| `C_RfQResponse_ID` | numeric | 10 | Teklif cevabı |
| `DateWorkComplete` | timestamp |  | İş bitişi |
| `DateWorkStart` | timestamp |  | İş başlangıcı |
| `DeliveryDays` | numeric | 10 | Teslim süresi (gün) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsSelectedWinner` | char | 1 | Seçilen teklif mi? |
| `IsSelfService` | char | 1 | Self servis mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RfQLine_ID` | [`C_RfQLine`](#c_rfqline) | C_RfQLine_ID ile eşleşir |
| `C_RfQResponse_ID` | [`C_RfQResponse`](#c_rfqresponse) | C_RfQResponse_ID ile eşleşir |

## C_RfQResponseLineQty

Teklif satırının miktar ve fiyatları

**Birincil anahtar:** `C_RfQResponseLineQty_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQResponseLineQty_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RfQLineQty_ID` | numeric | 10 | Teklif isteği satırının miktarları kaydı |
| `C_RfQResponseLine_ID` | numeric | 10 | Teklif cevabı satırı |
| `Discount` | numeric |  | İskonto yüzdesi |
| `Price` | numeric |  | Fiyat |
| `Ranking` | numeric | 10 | Sıralama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RfQLineQty_ID` | [`C_RfQLineQty`](#c_rfqlineqty) | C_RfQLineQty_ID ile eşleşir |
| `C_RfQResponseLine_ID` | [`C_RfQResponseLine`](#c_rfqresponseline) | C_RfQResponseLine_ID ile eşleşir |

## C_RfQ_Topic

Teklif isteği konuları

**Birincil anahtar:** `C_RfQ_Topic_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQ_Topic_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `Description` | varchar |  | Açıklama |
| `IsSelfService` | char | 1 | Self servis mi? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |

## C_RfQ_TopicSubscriber

Konuya abone satıcılar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RfQ_TopicSubscriber_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQ_TopicSubscriber_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_RfQ_Topic_ID` | numeric | 10 | Teklif isteği konusu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_RfQ_Topic_ID` | [`C_RfQ_Topic`](#c_rfq_topic) | C_RfQ_Topic_ID ile eşleşir |

## C_RfQ_TopicSubscriberOnly

Abone satıcının ürün kısıtları

**Birincil anahtar:** `C_RfQ_TopicSubscriberOnly_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RfQ_TopicSubscriberOnly_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RfQ_TopicSubscriber_ID` | numeric | 10 | Konuya abone satıcılar kaydı |
| `Description` | varchar |  | Açıklama |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RfQ_TopicSubscriber_ID` | [`C_RfQ_TopicSubscriber`](#c_rfq_topicsubscriber) | C_RfQ_TopicSubscriber_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_MatchPO

Sipariş, mal kabul ve fatura eşleştirmesi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_MatchPO_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_MatchPO_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriceMatchDifference` | numeric |  | Fiyat eşleştirme farkı |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Qty` | numeric |  | Miktar |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_MatchInv

Mal kabul ve fatura eşleştirmesi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_MatchInv_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_MatchInv_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Qty` | numeric |  | Miktar |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_LandedCost

Ek maliyetler (navlun, gümrük gibi)

**Birincil anahtar:** `C_LandedCost_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_LandedCost_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `Description` | varchar |  | Açıklama |
| `LandedCostDistribution` | varchar |  | Maliyet dağıtımı (`C` maliyete göre, `L` satır, `Q` miktar, `V` hacim, `W` ağırlık) |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | M_InOut_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_LandedCostAllocation

Ek maliyetin ürünlere dağılımı

**Birincil anahtar:** `C_LandedCostAllocation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_LandedCostAllocation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `Base` | numeric |  | Temel |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
