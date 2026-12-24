# Sipariş ve Sevkiyat Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`C_Order`](#c_order) | Satış ve satınalma siparişleri | 80 |
| [`C_OrderLine`](#c_orderline) | Sipariş satırları | 48 |
| [`C_OrderTax`](#c_ordertax) | Siparişin vergi toplamları | 7 |
| [`C_OrderPaySchedule`](#c_orderpayschedule) | Siparişin ödeme planı | 9 |
| [`C_OrderSource`](#c_ordersource) | Sipariş kaynakları | 5 |
| [`C_OrderLandedCost`](#c_orderlandedcost) | Siparişin tahmini ek maliyetleri | 7 |
| [`C_OrderLandedCostAllocation`](#c_orderlandedcostallocation) | Tahmini ek maliyetin dağılımı | 7 |
| [`M_InOut`](#m_inout) | Sevkiyatlar ve mal kabuller | 66 |
| [`M_InOutLine`](#m_inoutline) | Sevkiyat ve mal kabul satırları | 32 |
| [`M_InOutLineMA`](#m_inoutlinema) | Sevkiyat satırının lot dağılımı | 5 |
| [`M_InOutConfirm`](#m_inoutconfirm) | Sevkiyat ve kabul onayları | 16 |
| [`M_InOutLineConfirm`](#m_inoutlineconfirm) | Sevkiyat onayı satırları | 12 |
| [`M_RMA`](#m_rma) | Müşteri ve satıcı iade yetkileri | 21 |
| [`M_RMALine`](#m_rmaline) | İade yetkisi satırları | 16 |
| [`M_RMATax`](#m_rmatax) | İade yetkisinin vergi toplamları | 7 |
| [`M_RMAType`](#m_rmatype) | İade türleri | 4 |
| [`M_Package`](#m_package) | Sevkiyat paketleri | 32 |
| [`M_PackageLine`](#m_packageline) | Paket satırları | 7 |
| [`M_PackageMPS`](#m_packagemps) | Çok parçalı paketler | 15 |
| [`M_Shipper`](#m_shipper) | Taşıyıcılar | 5 |
| [`M_ShippingTransaction`](#m_shippingtransaction) | Taşıyıcı sistemi işlemleri | 41 |
| [`M_ShippingTransactionLine`](#m_shippingtransactionline) | Taşıyıcı işleminin satırları | 14 |
| [`M_Freight`](#m_freight) | Navlun tarifeleri | 10 |
| [`M_FreightCategory`](#m_freightcategory) | Navlun kategorileri | 5 |

## C_Order

Satış ve satınalma siparişleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Order_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Order_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Bill_BPartner_ID` | numeric | 10 | Faturalanan cari |
| `Bill_Location_ID` | numeric | 10 | Fatura adresi |
| `Bill_User_ID` | numeric | 10 | Faturadaki ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashLine_ID` | numeric | 10 | Kasa hareketi |
| `C_CashPlanLine_ID` | numeric | 10 | Nakit planı satırı |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocTypeTarget_ID` | numeric | 10 | Hedef belge tipi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Opportunity_ID` | numeric | 10 | Satış fırsatı |
| `C_OrderSource_ID` | numeric | 10 | Siparişin kaynağı |
| `C_POS_ID` | numeric | 10 | POS terminali |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePrinted` | timestamp |  | Yazdırılma tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `DeliveryRule` | varchar |  | Teslim kuralı (`A` stok oldukça, `F` stoka bakmadan, `L` satır tamamlanınca, `M` elle, `O` sipariş tamamlanınca, `R` ödemeden sonra) |
| `DeliveryViaRule` | varchar |  | Teslim yolu (`D` teslimat, `P` müşteri alır, `S` taşıyıcı) |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `DropShip_BPartner_ID` | numeric | 10 | Doğrudan sevk edilen cari |
| `DropShip_Location_ID` | numeric | 10 | Doğrudan sevk adresi |
| `DropShip_User_ID` | numeric | 10 | Doğrudan sevk edilen kişi |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `FreightCostRule` | varchar |  | Navlun kuralı (`C` hesaplanan, `F` sabit fiyat, `I` navlun dahil, `L` satır, `U` müşterinin taşıyıcı hesabı) |
| `GrandTotal` | numeric |  | Genel toplam |
| `InvoiceRule` | varchar |  | Faturalama kuralı (`D` teslimden sonra, `I` hemen, `O` siparişin tamamı teslim edilince, `S` müşterinin fatura takvimine göre) |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsCreditApproved` | char | 1 | Kredi onaylandı mı? |
| `IsDelivered` | char | 1 | Teslim edildi mi? |
| `IsDiscountPrinted` | char | 1 | İskonto yazdırılsın mı? |
| `IsDropShip` | char | 1 | Doğrudan sevkiyat mı? |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `IsPayScheduleValid` | char | 1 | Ödeme planı geçerli mi? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsSelected` | char | 1 | Seçildi mi? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `IsTransferred` | char | 1 | Aktarıldı mı? |
| `Link_Order_ID` | numeric | 10 | Bağlantılı sipariş |
| `M_FreightCategory_ID` | numeric | 10 | Navlun kategorisi |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `Pay_BPartner_ID` | numeric | 10 | Ödeyecek cari |
| `Pay_Location_ID` | numeric | 10 | Ödeme adresi |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `PromotionCode` | varchar |  | Promosyon kodu |
| `QuotationOrder_ID` | numeric | 10 | Teklif siparişi |
| `Ref_Order_ID` | numeric | 10 | Bağlantılı sipariş |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `SendEMail` | char | 1 | E-posta gönderilsin mi? |
| `TotalLines` | numeric |  | Satır toplamı |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `Bill_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `Bill_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `Bill_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashLine_ID` | [`C_CashLine`](08-odeme.md#c_cashline) | C_CashLine_ID ile eşleşir |
| `C_CashPlanLine_ID` | [`C_CashPlanLine`](08-odeme.md#c_cashplanline) | C_CashPlanLine_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Opportunity_ID` | [`C_Opportunity`](01-cari.md#c_opportunity) | C_Opportunity_ID ile eşleşir |
| `C_OrderSource_ID` | [`C_OrderSource`](#c_ordersource) | C_OrderSource_ID ile eşleşir |
| `C_POS_ID` | [`C_POS`](08-odeme.md#c_pos) | C_POS_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `DropShip_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `DropShip_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `DropShip_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `M_FreightCategory_ID` | [`M_FreightCategory`](#m_freightcategory) | M_FreightCategory_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_OrderLine

Sipariş satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_OrderLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_OrderLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `DateDelivered` | timestamp |  | Teslim tarihi |
| `DateInvoiced` | timestamp |  | Fatura tarihi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `Description` | varchar |  | Açıklama |
| `Discount` | numeric |  | İskonto yüzdesi |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `IsDescription` | char | 1 | Yalnızca açıklama satırı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `Link_OrderLine_ID` | numeric | 10 | Bağlantılı sipariş satırı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `PP_Cost_Collector_ID` | numeric | 10 | Üretim maliyet kaydı |
| `PriceActual` | numeric |  | Birim fiyat |
| `PriceCost` | numeric |  | Maliyet fiyatı |
| `PriceEntered` | numeric |  | Fiyat |
| `PriceLimit` | numeric |  | En düşük fiyat |
| `PriceList` | numeric |  | Liste fiyatı |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyEntered` | numeric |  | Miktar |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `QtyLostSales` | numeric |  | Kaçırılan satış miktarı |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `QtyReserved` | numeric |  | Ayrılan miktar |
| `Ref_OrderLine_ID` | numeric | 10 | Referans sipariş satırı |
| `S_ResourceAssignment_ID` | numeric | 10 | Kaynak ataması |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | PP_Cost_Collector_ID ile eşleşir |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | S_ResourceAssignment_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_OrderTax

Siparişin vergi toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_TaxProvider_ID` | numeric | 10 | Vergi hesaplama sağlayıcısı |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TaxBaseAmt` | numeric |  | Vergi matrahı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |

## C_OrderPaySchedule

Siparişin ödeme planı

**Birincil anahtar:** `C_OrderPaySchedule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_OrderPaySchedule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_PaySchedule_ID` | numeric | 10 | Ödeme planı |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `DiscountDate` | timestamp |  | İskonto için son tarih |
| `DueAmt` | numeric |  | Ödenecek tutar |
| `DueDate` | timestamp |  | Vade tarihi |
| `IsValid` | char | 1 | Geçerli mi? |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `C_PaySchedule_ID` | [`C_PaySchedule`](07-fatura.md#c_payschedule) | C_PaySchedule_ID ile eşleşir |

## C_OrderSource

Sipariş kaynakları

**Birincil anahtar:** `C_OrderSource_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_OrderSource_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_OrderLandedCost

Siparişin tahmini ek maliyetleri

**Birincil anahtar:** `C_OrderLandedCost_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_OrderLandedCost_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `Description` | varchar |  | Açıklama |
| `LandedCostDistribution` | varchar |  | Maliyet dağıtımı (`C` maliyete göre, `L` satır, `Q` miktar, `V` hacim, `W` ağırlık) |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | M_CostElement_ID ile eşleşir |

## C_OrderLandedCostAllocation

Tahmini ek maliyetin dağılımı

**Birincil anahtar:** `C_OrderLandedCostAllocation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_OrderLandedCostAllocation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `Base` | numeric |  | Temel |
| `C_OrderLandedCost_ID` | numeric | 10 | Tahmini ek maliyet |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_OrderLandedCost_ID` | [`C_OrderLandedCost`](#c_orderlandedcost) | C_OrderLandedCost_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](#c_orderline) | C_OrderLine_ID ile eşleşir |

## M_InOut

Sevkiyatlar ve mal kabuller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_InOut_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_InOut_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CreateConfirm` | varchar |  | Onay belgesi oluşturma düğmesi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CreateLinesFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CreatePackage` | varchar |  | Paket oluşturma düğmesi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePrinted` | timestamp |  | Yazdırılma tarihi |
| `DateReceived` | timestamp |  | Teslim alma tarihi |
| `DeliveryRule` | varchar |  | Teslim kuralı (`A` stok oldukça, `F` stoka bakmadan, `L` satır tamamlanınca, `M` elle, `O` sipariş tamamlanınca, `R` ödemeden sonra) |
| `DeliveryViaRule` | varchar |  | Teslim yolu (`D` teslimat, `P` müşteri alır, `S` taşıyıcı) |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `DropShip_BPartner_ID` | numeric | 10 | Doğrudan sevk edilen cari |
| `DropShip_Location_ID` | numeric | 10 | Doğrudan sevk adresi |
| `DropShip_User_ID` | numeric | 10 | Doğrudan sevk edilen kişi |
| `FOB` | varchar |  | Teslim şekli |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `FreightCharges` | varchar |  | Navlunu ödeyen |
| `FreightCostRule` | varchar |  | Navlun kuralı (`C` hesaplanan, `F` sabit fiyat, `I` navlun dahil, `L` satır, `U` müşterinin taşıyıcı hesabı) |
| `GenerateTo` | varchar |  | Belge oluşturma düğmesi |
| `Insurance` | varchar |  | Sigorta |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsDropShip` | char | 1 | Doğrudan sevkiyat mı? |
| `IsInDispute` | char | 1 | İtirazlı mı? |
| `IsInTransit` | char | 1 | Yolda mı? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `MovementType` | varchar |  | Hareket türü (`C+` müşteri iadesi, `C-` müşteriye sevkiyat, `I+` sayım girişi, `I-` sayım çıkışı, `M+` transfer girişi, `M-` transfer çıkışı, `P+` üretim girişi, `P-` üretim çıkışı, `V+` satıcıdan mal kabul, `V-` satıcıya iade, `W+` iş emri girişi, `W-` iş emri çıkışı) |
| `NoPackages` | numeric | 10 | Paket sayısı |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PickDate` | timestamp |  | Toplama tarihi |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `SendEMail` | char | 1 | E-posta gönderilsin mi? |
| `ShipDate` | timestamp |  | Sevk tarihi |
| `ShipperAccount` | varchar |  | Taşıyıcı hesap numarası |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `DropShip_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `DropShip_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `DropShip_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | M_RMA_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## M_InOutLine

Sevkiyat ve mal kabul satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_InOutLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_InOutLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ConfirmedQty` | numeric |  | Onaylanan miktar |
| `Description` | varchar |  | Açıklama |
| `IsAutoProduce` | char | 1 | Kendiliğinden üretilsin mi? |
| `IsDescription` | char | 1 | Yalnızca açıklama satırı mı? |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RMALine_ID` | numeric | 10 | İade yetkisi satırı |
| `MovementQty` | numeric |  | Hareket miktarı |
| `PickedQty` | numeric |  | Toplanan miktar |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyEntered` | numeric |  | Miktar |
| `ReversalLine_ID` | numeric | 10 | Ters satır |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `TargetQty` | numeric |  | Hedef miktar |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | M_InOut_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RMALine_ID` | [`M_RMALine`](#m_rmaline) | M_RMALine_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## M_InOutLineMA

Sevkiyat satırının lot dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Stok yöntemi (FIFO, LIFO) tarihi |
| `IsAutoGenerated` | char | 1 | Kendiliğinden mi oluştu? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `MovementQty` | numeric |  | Hareket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | M_InOutLine_ID ile eşleşir |

## M_InOutConfirm

Sevkiyat ve kabul onayları

**Birincil anahtar:** `M_InOutConfirm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_InOutConfirm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `ConfirmType` | varchar |  | Onay türü (`DS` doğrudan sevkiyat onayı, `PC` toplama veya kalite onayı, `SC` sevkiyat veya kabul onayı, `XC` müşteri onayı, `XV` satıcı onayı) |
| `ConfirmationNo` | varchar |  | Onay numarası |
| `CreatePackage` | varchar |  | Paket oluşturma düğmesi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsCancelled` | char | 1 | İptal edildi mi? |
| `IsInDispute` | char | 1 | İtirazlı mı? |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_Inventory_ID` | numeric | 10 | Stok sayımı |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | M_InOut_ID ile eşleşir |
| `M_Inventory_ID` | [`M_Inventory`](04-stok.md#m_inventory) | M_Inventory_ID ile eşleşir |

## M_InOutLineConfirm

Sevkiyat onayı satırları

**Birincil anahtar:** `M_InOutLineConfirm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_InOutLineConfirm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `ConfirmationNo` | varchar |  | Onay numarası |
| `ConfirmedQty` | numeric |  | Onaylanan miktar |
| `Description` | varchar |  | Açıklama |
| `DifferenceQty` | numeric |  | Fark |
| `M_InOutConfirm_ID` | numeric | 10 | Sevkiyat veya kabul onayı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `Processed` | char | 1 | İşlendi mi? |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `TargetQty` | numeric |  | Hedef miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `M_InOutConfirm_ID` | [`M_InOutConfirm`](#m_inoutconfirm) | M_InOutConfirm_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_InventoryLine_ID` | [`M_InventoryLine`](04-stok.md#m_inventoryline) | M_InventoryLine_ID ile eşleşir |

## M_RMA

Müşteri ve satıcı iade yetkileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_RMA_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_RMA_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CreateLinesFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `GenerateTo` | varchar |  | Belge oluşturma düğmesi |
| `Help` | varchar |  | Yardım metni |
| `InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `M_RMAType_ID` | numeric | 10 | İade türü |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `InOut_ID` | [`M_InOut`](#m_inout) | M_InOut_ID ile eşleşir |
| `M_RMAType_ID` | [`M_RMAType`](#m_rmatype) | M_RMAType_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## M_RMALine

İade yetkisi satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_RMALine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_RMALine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | M_RMA_ID ile eşleşir |

## M_RMATax

İade yetkisinin vergi toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxProvider_ID` | numeric | 10 | Vergi hesaplama sağlayıcısı |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `Processed` | char | 1 | İşlendi mi? |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TaxBaseAmt` | numeric |  | Vergi matrahı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](#m_rma) | M_RMA_ID ile eşleşir |

## M_RMAType

İade türleri

**Birincil anahtar:** `M_RMAType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_RMAType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## M_Package

Sevkiyat paketleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Package_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Package_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BoxCount` | numeric | 10 | Koli sayısı |
| `C_BP_ShippingAcct_ID` | numeric | 10 | Carinin taşıyıcı hesabı |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_UOM_Length_ID` | numeric | 10 | Uzunluk birimi |
| `C_UOM_Weight_ID` | numeric | 10 | Ağırlık birimi |
| `DateReceived` | timestamp |  | Teslim alma tarihi |
| `DeliveryConfirmation` | char | 1 | Teslim onayı |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `EstimatedWeight` | numeric |  | Tahmini ağırlık |
| `FOB` | varchar |  | Teslim şekli |
| `FreightCharges` | varchar |  | Navlunu ödeyen |
| `Height` | numeric |  | Yükseklik |
| `HomeDeliveryPremiumDate` | timestamp |  | Tarih |
| `Insurance` | varchar |  | Sigorta |
| `Length` | numeric |  | Uzunluk |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_ShippingProcessor_ID` | numeric | 10 | Sevkiyat sağlayıcısı |
| `NotificationType` | varchar |  | Bildirim türü |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Price` | numeric |  | Fiyat |
| `PriceActual` | numeric |  | Birim fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `ShipDate` | timestamp |  | Sevk tarihi |
| `ShipperAccount` | varchar |  | Taşıyıcı hesap numarası |
| `ShippingRespMessage` | varchar |  | Cevap mesajı |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `Weight` | numeric |  | Ağırlık |
| `Width` | numeric |  | Genişlik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BP_ShippingAcct_ID` | [`C_BP_ShippingAcct`](01-cari.md#c_bp_shippingacct) | C_BP_ShippingAcct_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | M_InOut_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |

## M_PackageLine

Paket satırları

**Birincil anahtar:** `M_PackageLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PackageLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_PackageMPS_ID` | numeric | 10 | Çok parçalı paketler kaydı |
| `M_Package_ID` | numeric | 10 | Paket |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_InOutLine_ID` | [`M_InOutLine`](#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_PackageMPS_ID` | [`M_PackageMPS`](#m_packagemps) | M_PackageMPS_ID ile eşleşir |
| `M_Package_ID` | [`M_Package`](#m_package) | M_Package_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_PackageMPS

Çok parçalı paketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_PackageMPS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PackageMPS_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_UOM_Length_ID` | numeric | 10 | Uzunluk birimi |
| `C_UOM_Weight_ID` | numeric | 10 | Ağırlık birimi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `Description` | varchar |  | Açıklama |
| `EstimatedWeight` | numeric |  | Tahmini ağırlık |
| `Height` | numeric |  | Yükseklik |
| `Length` | numeric |  | Uzunluk |
| `M_Package_ID` | numeric | 10 | Paket |
| `Price` | numeric |  | Fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `SeqNo` | numeric | 10 | Sıra |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `Weight` | numeric |  | Ağırlık |
| `Width` | numeric |  | Genişlik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_Package_ID` | [`M_Package`](#m_package) | M_Package_ID ile eşleşir |

## M_Shipper

Taşıyıcılar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Shipper_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Shipper_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `M_ShippingProcessor_ID` | numeric | 10 | Sevkiyat sağlayıcısı |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |

## M_ShippingTransaction

Taşıyıcı sistemi işlemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_ShippingTransaction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ShippingTransaction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Action` | varchar |  | İşlem |
| `Bill_Location_ID` | numeric | 10 | Fatura adresi |
| `BoxCount` | numeric | 10 | Koli sayısı |
| `C_BP_ShippingAcct_ID` | numeric | 10 | Carinin taşıyıcı hesabı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_UOM_Length_ID` | numeric | 10 | Uzunluk birimi |
| `C_UOM_Weight_ID` | numeric | 10 | Ağırlık birimi |
| `DateReceived` | timestamp |  | Teslim alma tarihi |
| `DeliveryConfirmation` | char | 1 | Teslim onayı |
| `Description` | varchar |  | Açıklama |
| `FOB` | varchar |  | Teslim şekli |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `FreightCharges` | varchar |  | Navlunu ödeyen |
| `Height` | numeric |  | Yükseklik |
| `HomeDeliveryPremiumDate` | timestamp |  | Tarih |
| `Insurance` | varchar |  | Sigorta |
| `Length` | numeric |  | Uzunluk |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_Package_ID` | numeric | 10 | Paket |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_ShippingProcessor_ID` | numeric | 10 | Sevkiyat sağlayıcısı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `NotificationType` | varchar |  | Bildirim türü |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Price` | numeric |  | Fiyat |
| `PriceActual` | numeric |  | Birim fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `ShipDate` | timestamp |  | Sevk tarihi |
| `ShipperAccount` | varchar |  | Taşıyıcı hesap numarası |
| `ShippingRespMessage` | varchar |  | Cevap mesajı |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `Weight` | numeric |  | Ağırlık |
| `Width` | numeric |  | Genişlik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `Bill_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_BP_ShippingAcct_ID` | [`C_BP_ShippingAcct`](01-cari.md#c_bp_shippingacct) | C_BP_ShippingAcct_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](#c_order) | C_Order_ID ile eşleşir |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](#m_inout) | M_InOut_ID ile eşleşir |
| `M_Package_ID` | [`M_Package`](#m_package) | M_Package_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## M_ShippingTransactionLine

Taşıyıcı işleminin satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_ShippingTransactionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ShippingTransactionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_UOM_Length_ID` | numeric | 10 | Uzunluk birimi |
| `C_UOM_Weight_ID` | numeric | 10 | Ağırlık birimi |
| `Description` | varchar |  | Açıklama |
| `Height` | numeric |  | Yükseklik |
| `Length` | numeric |  | Uzunluk |
| `M_PackageMPS_ID` | numeric | 10 | Çok parçalı paketler kaydı |
| `M_ShippingTransaction_ID` | numeric | 10 | Sevkiyat işlemi |
| `Price` | numeric |  | Fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `SeqNo` | numeric | 10 | Sıra |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `Weight` | numeric |  | Ağırlık |
| `Width` | numeric |  | Genişlik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_PackageMPS_ID` | [`M_PackageMPS`](#m_packagemps) | M_PackageMPS_ID ile eşleşir |
| `M_ShippingTransaction_ID` | [`M_ShippingTransaction`](#m_shippingtransaction) | M_ShippingTransaction_ID ile eşleşir |

## M_Freight

Navlun tarifeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Freight_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Freight_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Country_ID` | numeric | 10 | Ülke |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Region_ID` | numeric | 10 | Bölge veya il |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `M_FreightCategory_ID` | numeric | 10 | Navlun kategorisi |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `To_Country_ID` | numeric | 10 | Bitiş |
| `To_Region_ID` | numeric | 10 | Bitiş |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | C_Country_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Region_ID` | [`C_Region`](01-cari.md#c_region) | C_Region_ID ile eşleşir |
| `M_FreightCategory_ID` | [`M_FreightCategory`](#m_freightcategory) | M_FreightCategory_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](#m_shipper) | M_Shipper_ID ile eşleşir |
| `To_Region_ID` | [`C_Region`](01-cari.md#c_region) | C_Region_ID ile eşleşir |

## M_FreightCategory

Navlun kategorileri

**Birincil anahtar:** `M_FreightCategory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_FreightCategory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |
