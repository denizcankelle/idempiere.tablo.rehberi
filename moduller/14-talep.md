# Talep ve İletişim Modülü

[← Ana sayfa](../README.md) · 15 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`R_Request`](#r_request) | Talepler (destek, görev, şikâyet) | 56 |
| [`R_RequestUpdate`](#r_requestupdate) | Talebin güncellemeleri | 8 |
| [`R_RequestUpdates`](#r_requestupdates) | Talebi izleyen kişiler | 3 |
| [`R_RequestAction`](#r_requestaction) | Talebin değişiklik geçmişi | 37 |
| [`R_RequestType`](#r_requesttype) | Talep türleri | 9 |
| [`R_RequestTypeUpdates`](#r_requesttypeupdates) | Talep türünü izleyen kişiler | 3 |
| [`R_Status`](#r_status) | Talep durumları | 13 |
| [`R_StatusCategory`](#r_statuscategory) | Talep durumu kategorileri | 5 |
| [`R_Category`](#r_category) | Talep kategorileri | 5 |
| [`R_CategoryUpdates`](#r_categoryupdates) | Talep kategorisini izleyen kişiler | 3 |
| [`R_Group`](#r_group) | Talep grupları | 6 |
| [`R_GroupUpdates`](#r_groupupdates) | Talep grubunu izleyen kişiler | 3 |
| [`R_Resolution`](#r_resolution) | Çözüm türleri | 4 |
| [`R_StandardResponse`](#r_standardresponse) | Hazır cevaplar | 3 |
| [`R_MailText`](#r_mailtext) | E-posta şablonları | 5 |

## R_Request

Talepler (destek, görev, şikâyet)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_Request_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_Request_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `CloseDate` | timestamp |  | Kapanış tarihi |
| `ConfidentialType` | varchar |  | Gizlilik (`A` herkese açık, `C` cariye özel, `I` şirket içi, `P` kişiye özel) |
| `DateCompletePlan` | timestamp |  | Planlanan bitiş |
| `DateLastAction` | timestamp |  | Son işlem tarihi |
| `DateNextAction` | timestamp |  | Sonraki işlem tarihi |
| `DateStartPlan` | timestamp |  | Planlanan başlangıç |
| `DocumentNo` | varchar |  | Belge numarası |
| `DueType` | varchar |  | Vade durumu (`3` vadesi geçti, `5` vadesi geldi, `7` planlandı) |
| `EndTime` | timestamp |  | Bitiş zamanı |
| `IsEscalated` | char | 1 | Üst yöneticiye iletildi mi? |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `LastResult` | varchar |  | Son sonuç |
| `M_ChangeRequest_ID` | numeric | 10 | Değişiklik isteği |
| `M_FixChangeNotice_ID` | numeric | 10 | Düzeltildiği değişiklik |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_ProductSpent_ID` | numeric | 10 | Kullanılan ürün |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `NextAction` | varchar |  | Sonraki işlem (`F` takip et, `N` yok) |
| `Priority` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `PriorityUser` | varchar |  | Kullanıcı önceliği (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `QtyPlan` | numeric |  | Planlanan miktar |
| `QtySpent` | numeric |  | Kullanılan miktar |
| `R_Category_ID` | numeric | 10 | Kategori |
| `R_Group_ID` | numeric | 10 | Grup |
| `R_MailText_ID` | numeric | 10 | E-posta şablonu |
| `R_RequestRelated_ID` | numeric | 10 | İlişkili talep |
| `R_RequestType_ID` | numeric | 10 | Talep türü |
| `R_Resolution_ID` | numeric | 10 | Çözüm |
| `R_StandardResponse_ID` | numeric | 10 | Hazır cevap |
| `R_Status_ID` | numeric | 10 | Durum |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `RequestAmt` | numeric |  | Talep tutarı |
| `Result` | varchar |  | Sonuç |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `StartDate` | timestamp |  | Başlangıç tarihi |
| `StartTime` | timestamp |  | Başlangıç zamanı |
| `Summary` | varchar |  | Özet |
| `TaskStatus` | varchar |  | Görev durumu (`0` başlamadı, `2` başladı, `4` sürüyor, `6` iyi ilerliyor, `8` bitmek üzere, `9` bitiriliyor, `A` neredeyse bitti, `C` son düzeltmeler, `D` bitti) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_ChangeRequest_ID` | [`M_ChangeRequest`](11-uretim.md#m_changerequest) | M_ChangeRequest_ID ile eşleşir |
| `M_FixChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | M_InOut_ID ile eşleşir |
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | M_RMA_ID ile eşleşir |
| `R_Category_ID` | [`R_Category`](#r_category) | R_Category_ID ile eşleşir |
| `R_Group_ID` | [`R_Group`](#r_group) | R_Group_ID ile eşleşir |
| `R_MailText_ID` | [`R_MailText`](#r_mailtext) | R_MailText_ID ile eşleşir |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | R_RequestType_ID ile eşleşir |
| `R_Resolution_ID` | [`R_Resolution`](#r_resolution) | R_Resolution_ID ile eşleşir |
| `R_StandardResponse_ID` | [`R_StandardResponse`](#r_standardresponse) | R_StandardResponse_ID ile eşleşir |
| `R_Status_ID` | [`R_Status`](#r_status) | R_Status_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## R_RequestUpdate

Talebin güncellemeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_RequestUpdate_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_RequestUpdate_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `EndTime` | timestamp |  | Bitiş zamanı |
| `M_ProductSpent_ID` | numeric | 10 | Kullanılan ürün |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `QtySpent` | numeric |  | Kullanılan miktar |
| `R_Request_ID` | numeric | 10 | Talep |
| `Result` | varchar |  | Sonuç |
| `StartTime` | timestamp |  | Başlangıç zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `R_Request_ID` | [`R_Request`](#r_request) | R_Request_ID ile eşleşir |

## R_RequestUpdates

Talebi izleyen kişiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `IsSelfService` | char | 1 | Self servis mi? |
| `R_Request_ID` | numeric | 10 | Talep |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `R_Request_ID` | [`R_Request`](#r_request) | R_Request_ID ile eşleşir |

## R_RequestAction

Talebin değişiklik geçmişi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_RequestAction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_RequestAction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `ConfidentialType` | varchar |  | Gizlilik (`A` herkese açık, `C` cariye özel, `I` şirket içi, `P` kişiye özel) |
| `DateCompletePlan` | timestamp |  | Planlanan bitiş |
| `DateNextAction` | timestamp |  | Sonraki işlem tarihi |
| `DateStartPlan` | timestamp |  | Planlanan başlangıç |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `IsEscalated` | varchar |  | Üst yöneticiye iletildi mi? (`N` hayır, `Y` evet) |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `IsSelfService` | varchar |  | Self servis mi? (`N` hayır, `Y` evet) |
| `M_InOut_ID` | numeric | 10 | Sevkiyat veya mal kabul |
| `M_ProductSpent_ID` | numeric | 10 | Kullanılan ürün |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `Priority` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `PriorityUser` | varchar |  | Kullanıcı önceliği (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `QtyPlan` | numeric |  | Planlanan miktar |
| `QtySpent` | numeric |  | Kullanılan miktar |
| `R_Category_ID` | numeric | 10 | Kategori |
| `R_Group_ID` | numeric | 10 | Grup |
| `R_RequestType_ID` | numeric | 10 | Talep türü |
| `R_Request_ID` | numeric | 10 | Talep |
| `R_Resolution_ID` | numeric | 10 | Çözüm |
| `R_Status_ID` | numeric | 10 | Durum |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `StartDate` | timestamp |  | Başlangıç tarihi |
| `Summary` | varchar |  | Özet |
| `TaskStatus` | varchar |  | Görev durumu (`0` başlamadı, `2` başladı, `4` sürüyor, `6` iyi ilerliyor, `8` bitmek üzere, `9` bitiriliyor, `A` neredeyse bitti, `C` son düzeltmeler, `D` bitti) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | M_InOut_ID ile eşleşir |
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | M_RMA_ID ile eşleşir |
| `R_Category_ID` | [`R_Category`](#r_category) | R_Category_ID ile eşleşir |
| `R_Group_ID` | [`R_Group`](#r_group) | R_Group_ID ile eşleşir |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | R_RequestType_ID ile eşleşir |
| `R_Request_ID` | [`R_Request`](#r_request) | R_Request_ID ile eşleşir |
| `R_Resolution_ID` | [`R_Resolution`](#r_resolution) | R_Resolution_ID ile eşleşir |
| `R_Status_ID` | [`R_Status`](#r_status) | R_Status_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## R_RequestType

Talep türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_RequestType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_RequestType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ConfidentialType` | varchar |  | Gizlilik (`A` herkese açık, `C` cariye özel, `I` şirket içi, `P` kişiye özel) |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsIndexed` | char | 1 | İndeksli mi? |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `Name` | varchar |  | Ad |
| `R_StatusCategory_ID` | numeric | 10 | Durum kategorisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `R_StatusCategory_ID` | [`R_StatusCategory`](#r_statuscategory) | R_StatusCategory_ID ile eşleşir |

## R_RequestTypeUpdates

Talep türünü izleyen kişiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `IsSelfService` | char | 1 | Self servis mi? |
| `R_RequestType_ID` | numeric | 10 | Talep türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | R_RequestType_ID ile eşleşir |

## R_Status

Talep durumları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_Status_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_Status_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsClosed` | char | 1 | Kapalı durum mu? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsFinalClose` | char | 1 | Kesin kapalı mı? |
| `IsOpen` | char | 1 | Açık durum mu? |
| `Name` | varchar |  | Ad |
| `Next_Status_ID` | numeric | 10 | Sonraki durum |
| `R_StatusCategory_ID` | numeric | 10 | Durum kategorisi |
| `SeqNo` | numeric | 10 | Sıra |
| `TimeoutDays` | numeric | 10 | Süre sınırı (gün) |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `R_StatusCategory_ID` | [`R_StatusCategory`](#r_statuscategory) | R_StatusCategory_ID ile eşleşir |

## R_StatusCategory

Talep durumu kategorileri

**Birincil anahtar:** `R_StatusCategory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_StatusCategory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

## R_Category

Talep kategorileri

**Birincil anahtar:** `R_Category_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_Category_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## R_CategoryUpdates

Talep kategorisini izleyen kişiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `IsSelfService` | char | 1 | Self servis mi? |
| `R_Category_ID` | numeric | 10 | Kategori |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `R_Category_ID` | [`R_Category`](#r_category) | R_Category_ID ile eşleşir |

## R_Group

Talep grupları

**Birincil anahtar:** `R_Group_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_Group_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `Name` | varchar |  | Ad |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](11-uretim.md#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |

## R_GroupUpdates

Talep grubunu izleyen kişiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `IsSelfService` | char | 1 | Self servis mi? |
| `R_Group_ID` | numeric | 10 | Grup |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `R_Group_ID` | [`R_Group`](#r_group) | R_Group_ID ile eşleşir |

## R_Resolution

Çözüm türleri

**Birincil anahtar:** `R_Resolution_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_Resolution_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## R_StandardResponse

Hazır cevaplar

**Birincil anahtar:** `R_StandardResponse_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_StandardResponse_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Name` | varchar |  | Ad |
| `ResponseText` | varchar |  | Cevap metni |

## R_MailText

E-posta şablonları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `R_MailText_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `R_MailText_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `IsHtml` | char | 1 | HTML mi? |
| `MailHeader` | varchar |  | Konu |
| `MailText` | varchar |  | E-posta metni |
| `Name` | varchar |  | Ad |
