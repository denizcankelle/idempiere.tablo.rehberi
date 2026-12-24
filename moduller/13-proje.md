# Proje ve Hizmet Modülü

[← Ana sayfa](../README.md) · 21 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`C_Project`](#c_project) | Projeler | 37 |
| [`C_ProjectPhase`](#c_projectphase) | Proje aşamaları | 18 |
| [`C_ProjectTask`](#c_projecttask) | Proje görevleri | 12 |
| [`C_ProjectLine`](#c_projectline) | Proje satırları | 22 |
| [`C_ProjectIssue`](#c_projectissue) | Projeye malzeme ve masraf çıkışları | 18 |
| [`C_ProjectIssueMA`](#c_projectissuema) | Proje çıkışının lot dağılımı | 3 |
| [`C_ProjectType`](#c_projecttype) | Proje türleri | 5 |
| [`C_Project_Acct`](#c_project_acct) | Projenin muhasebe hesapları | 4 |
| [`C_Phase`](#c_phase) | Standart proje aşamaları | 8 |
| [`C_Task`](#c_task) | Standart proje görevleri | 8 |
| [`C_Cycle`](#c_cycle) | Proje döngüleri | 4 |
| [`C_CycleStep`](#c_cyclestep) | Döngünün adımları | 5 |
| [`C_CyclePhase`](#c_cyclephase) | Döngü adımının aşamaları | 2 |
| [`C_ServiceLevel`](#c_servicelevel) | Hizmet düzeyleri | 7 |
| [`C_ServiceLevelLine`](#c_servicelevelline) | Hizmet düzeyi satırları | 6 |
| [`S_TimeExpense`](#s_timeexpense) | Süre ve masraf raporları | 12 |
| [`S_TimeExpenseLine`](#s_timeexpenseline) | Süre ve masraf raporu satırları | 31 |
| [`S_TimeType`](#s_timetype) | Süre türleri | 4 |
| [`S_ExpenseType`](#s_expensetype) | Masraf türleri | 8 |
| [`S_Training`](#s_training) | Eğitimler | 10 |
| [`S_Training_Class`](#s_training_class) | Eğitim sınıfları | 5 |

## C_Project

Projeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Project_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Project_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `C_Phase_ID` | numeric | 10 | Standart aşama |
| `C_ProjectType_ID` | numeric | 10 | Proje türü |
| `CommittedAmt` | numeric |  | Taahhüt edilen tutar |
| `CommittedQty` | numeric |  | Taahhüt edilen miktar |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `DateContract` | timestamp |  | Sözleşme tarihi |
| `DateFinish` | timestamp |  | Bitiş tarihi |
| `Description` | varchar |  | Açıklama |
| `GenerateTo` | varchar |  | Belge oluşturma düğmesi |
| `InvoicedAmt` | numeric |  | Faturalanan tutar |
| `InvoicedQty` | numeric |  | Faturalanan miktar |
| `IsCommitCeiling` | char | 1 | Taahhüt üst sınır mı? |
| `IsCommitment` | char | 1 | Taahhüt mü? |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `M_PriceList_Version_ID` | numeric | 10 | Fiyat listesi sürümü |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `Note` | varchar |  | Not |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PlannedAmt` | numeric |  | Planlanan tutar |
| `PlannedMarginAmt` | numeric |  | Planlanan marj |
| `PlannedQty` | numeric |  | Planlanan miktar |
| `Processed` | char | 1 | İşlendi mi? |
| `ProjInvoiceRule` | varchar |  | Faturalama kuralı |
| `ProjectBalanceAmt` | numeric |  | Proje bakiyesi |
| `ProjectCategory` | varchar |  | Proje kategorisi (`A` yatırım projesi, `N` genel, `S` hizmet projesi, `W` iş emri) |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | C_Phase_ID ile eşleşir |
| `C_ProjectType_ID` | [`C_ProjectType`](#c_projecttype) | C_ProjectType_ID ile eşleşir |
| `M_PriceList_Version_ID` | [`M_PriceList_Version`](03-fiyat.md#m_pricelist_version) | M_PriceList_Version_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_ProjectPhase

Proje aşamaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_ProjectPhase_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectPhase_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Phase_ID` | numeric | 10 | Standart aşama |
| `C_Project_ID` | numeric | 10 | Proje |
| `CommittedAmt` | numeric |  | Taahhüt edilen tutar |
| `Description` | varchar |  | Açıklama |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `Help` | varchar |  | Yardım metni |
| `IsCommitCeiling` | char | 1 | Taahhüt üst sınır mı? |
| `IsComplete` | char | 1 | Tamamlandı mı? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `PlannedAmt` | numeric |  | Planlanan tutar |
| `PriceActual` | numeric |  | Birim fiyat |
| `ProjInvoiceRule` | varchar |  | Faturalama kuralı |
| `Qty` | numeric |  | Miktar |
| `SeqNo` | numeric | 10 | Sıra |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | C_Phase_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](#c_project) | C_Project_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_ProjectTask

Proje görevleri

**Birincil anahtar:** `C_ProjectTask_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectTask_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_Task_ID` | numeric | 10 | Standart görev |
| `CommittedAmt` | numeric |  | Taahhüt edilen tutar |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `PlannedAmt` | numeric |  | Planlanan tutar |
| `ProjInvoiceRule` | varchar |  | Faturalama kuralı |
| `Qty` | numeric |  | Miktar |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_Task_ID` | [`C_Task`](#c_task) | C_Task_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_ProjectLine

Proje satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_ProjectLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_OrderPO_ID` | numeric | 10 | Satınalma siparişi |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_ProjectIssue_ID` | numeric | 10 | Proje çıkışı |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `CommittedAmt` | numeric |  | Taahhüt edilen tutar |
| `CommittedQty` | numeric |  | Taahhüt edilen miktar |
| `Description` | varchar |  | Açıklama |
| `InvoicedAmt` | numeric |  | Faturalanan tutar |
| `InvoicedQty` | numeric |  | Faturalanan miktar |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Production_ID` | numeric | 10 | Üretim |
| `PlannedAmt` | numeric |  | Planlanan tutar |
| `PlannedMarginAmt` | numeric |  | Planlanan marj |
| `PlannedPrice` | numeric |  | Planlanan fiyat |
| `PlannedQty` | numeric |  | Planlanan miktar |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_OrderPO_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](#c_projectissue) | C_ProjectIssue_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](#c_project) | C_Project_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Production_ID` | [`M_Production`](11-uretim.md#m_production) | M_Production_ID ile eşleşir |

## C_ProjectIssue

Projeye malzeme ve masraf çıkışları

**Birincil anahtar:** `C_ProjectIssue_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectIssue_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Project_ID` | numeric | 10 | Proje |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `MovementQty` | numeric |  | Hareket miktarı |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `S_TimeExpenseLine_ID` | numeric | 10 | Masraf satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Project_ID` | [`C_Project`](#c_project) | C_Project_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `S_TimeExpenseLine_ID` | [`S_TimeExpenseLine`](#s_timeexpenseline) | S_TimeExpenseLine_ID ile eşleşir |

## C_ProjectIssueMA

Proje çıkışının lot dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectIssue_ID` | numeric | 10 | Proje çıkışı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `MovementQty` | numeric |  | Hareket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](#c_projectissue) | C_ProjectIssue_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |

## C_ProjectType

Proje türleri

**Birincil anahtar:** `C_ProjectType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ProjectType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `ProjectCategory` | varchar |  | Proje kategorisi (`A` yatırım projesi, `N` genel, `S` hizmet projesi, `W` iş emri) |

## C_Project_Acct

Projenin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Project_ID` | numeric | 10 | Proje |
| `PJ_Asset_Acct` | numeric | 10 | Proje varlık hesabı |
| `PJ_WIP_Acct` | numeric | 10 | Devam eden iş hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](#c_project) | C_Project_ID ile eşleşir |
| `PJ_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PJ_WIP_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_Phase

Standart proje aşamaları

**Birincil anahtar:** `C_Phase_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Phase_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ProjectType_ID` | numeric | 10 | Proje türü |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `SeqNo` | numeric | 10 | Sıra |
| `StandardQty` | numeric |  | Standart miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ProjectType_ID` | [`C_ProjectType`](#c_projecttype) | C_ProjectType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_Task

Standart proje görevleri

**Birincil anahtar:** `C_Task_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Task_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Phase_ID` | numeric | 10 | Standart aşama |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `SeqNo` | numeric | 10 | Sıra |
| `StandardQty` | numeric |  | Standart miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Phase_ID` | [`C_Phase`](#c_phase) | C_Phase_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_Cycle

Proje döngüleri

**Birincil anahtar:** `C_Cycle_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Cycle_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_CycleStep

Döngünün adımları

**Birincil anahtar:** `C_CycleStep_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CycleStep_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Cycle_ID` | numeric | 10 | Proje döngüsü |
| `Name` | varchar |  | Ad |
| `RelativeWeight` | numeric |  | Göreli ağırlık |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Cycle_ID` | [`C_Cycle`](#c_cycle) | C_Cycle_ID ile eşleşir |

## C_CyclePhase

Döngü adımının aşamaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CycleStep_ID` | numeric | 10 | Döngü adımı |
| `C_Phase_ID` | numeric | 10 | Standart aşama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CycleStep_ID` | [`C_CycleStep`](#c_cyclestep) | C_CycleStep_ID ile eşleşir |
| `C_Phase_ID` | [`C_Phase`](#c_phase) | C_Phase_ID ile eşleşir |

## C_ServiceLevel

Hizmet düzeyleri

**Birincil anahtar:** `C_ServiceLevel_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ServiceLevel_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Gelir tahakkuk planı |
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Processed` | char | 1 | İşlendi mi? |
| `ServiceLevelInvoiced` | numeric |  | Faturalanan miktar |
| `ServiceLevelProvided` | numeric |  | Sağlanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RevenueRecognition_Plan_ID` | [`C_RevenueRecognition_Plan`](07-fatura.md#c_revenuerecognition_plan) | C_RevenueRecognition_Plan_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_ServiceLevelLine

Hizmet düzeyi satırları

**Birincil anahtar:** `C_ServiceLevelLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ServiceLevelLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ServiceLevel_ID` | numeric | 10 | Hizmet düzeyi |
| `Description` | varchar |  | Açıklama |
| `Processed` | char | 1 | İşlendi mi? |
| `ServiceDate` | timestamp |  | Hizmet tarihi |
| `ServiceLevelProvided` | numeric |  | Sağlanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ServiceLevel_ID` | [`C_ServiceLevel`](#c_servicelevel) | C_ServiceLevel_ID ile eşleşir |

## S_TimeExpense

Süre ve masraf raporları

**Birincil anahtar:** `S_TimeExpense_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_TimeExpense_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `DateReport` | timestamp |  | Rapor tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |

## S_TimeExpenseLine

Süre ve masraf raporu satırları

**Birincil anahtar:** `S_TimeExpenseLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_TimeExpenseLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ConvertedAmt` | numeric |  | Çevrilen tutar |
| `DateExpense` | timestamp |  | Masraf tarihi |
| `Description` | varchar |  | Açıklama |
| `ExpenseAmt` | numeric |  | Masraf tutarı |
| `InvoicePrice` | numeric |  | Fatura fiyatı |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `IsTimeReport` | char | 1 | Süre kaydı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Note` | varchar |  | Not |
| `PriceInvoiced` | numeric |  | Faturalanan fiyat |
| `PriceReimbursed` | numeric |  | Geri ödenen fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `QtyReimbursed` | numeric |  | Geri ödenen miktar |
| `S_ResourceAssignment_ID` | numeric | 10 | Kaynak ataması |
| `S_TimeExpense_ID` | numeric | 10 | Masraf raporu |
| `S_TimeType_ID` | numeric | 10 | Süre türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](#c_project) | C_Project_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | S_ResourceAssignment_ID ile eşleşir |
| `S_TimeExpense_ID` | [`S_TimeExpense`](#s_timeexpense) | S_TimeExpense_ID ile eşleşir |
| `S_TimeType_ID` | [`S_TimeType`](#s_timetype) | S_TimeType_ID ile eşleşir |

## S_TimeType

Süre türleri

**Birincil anahtar:** `S_TimeType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_TimeType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## S_ExpenseType

Masraf türleri

**Birincil anahtar:** `S_ExpenseType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_ExpenseType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `Description` | varchar |  | Açıklama |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |

## S_Training

Eğitimler

**Birincil anahtar:** `S_Training_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_Training_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `Description` | varchar |  | Açıklama |
| `DescriptionURL` | varchar |  | Açıklama adresi |
| `DocumentNote` | varchar |  | Belge notu |
| `Help` | varchar |  | Yardım metni |
| `ImageURL` | varchar |  | Resim adresi |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |

## S_Training_Class

Eğitim sınıfları

**Birincil anahtar:** `S_Training_Class_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_Training_Class_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `S_Training_ID` | numeric | 10 | Eğitim |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `S_Training_ID` | [`S_Training`](#s_training) | S_Training_ID ile eşleşir |
