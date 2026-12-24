# Sistem, Kullanıcı ve Yetki Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AD_Client`](#ad_client) | Şirketler (kiracılar) | 11 |
| [`AD_ClientInfo`](#ad_clientinfo) | Şirketin ayrıntıları | 16 |
| [`AD_Org`](#ad_org) | Organizasyonlar (şubeler) | 4 |
| [`AD_OrgInfo`](#ad_orginfo) | Organizasyonun ayrıntıları | 14 |
| [`AD_OrgType`](#ad_orgtype) | Organizasyon türleri | 4 |
| [`AD_User`](#ad_user) | Kullanıcılar ve carinin ilgili kişileri | 37 |
| [`AD_User_Roles`](#ad_user_roles) | Kullanıcının rolleri | 2 |
| [`AD_User_OrgAccess`](#ad_user_orgaccess) | Kullanıcının organizasyon yetkileri | 2 |
| [`AD_User_Substitute`](#ad_user_substitute) | Kullanıcının vekilleri | 7 |
| [`AD_UserBPAccess`](#ad_userbpaccess) | Carideki kişinin portal yetkileri | 5 |
| [`AD_UserMail`](#ad_usermail) | Kullanıcıya giden e-postalar | 8 |
| [`AD_UserPreference`](#ad_userpreference) | Kullanıcı tercihleri | 2 |
| [`AD_UserQuery`](#ad_userquery) | Kaydedilmiş sorgular | 10 |
| [`AD_Role`](#ad_role) | Roller | 18 |
| [`AD_Role_Included`](#ad_role_included) | Role dahil edilen roller | 2 |
| [`AD_Role_OrgAccess`](#ad_role_orgaccess) | Rolün organizasyon yetkileri | 2 |
| [`AD_Window_Access`](#ad_window_access) | Rolün pencere yetkileri | 3 |
| [`AD_Process_Access`](#ad_process_access) | Rolün işlem ve rapor yetkileri | 3 |
| [`AD_Form_Access`](#ad_form_access) | Rolün form yetkileri | 3 |
| [`AD_Workflow_Access`](#ad_workflow_access) | Rolün iş akışı yetkileri | 3 |
| [`AD_Table_Access`](#ad_table_access) | Rolün tablo yetkileri | 5 |
| [`AD_Record_Access`](#ad_record_access) | Rolün kayıt yetkileri | 5 |
| [`AD_Private_Access`](#ad_private_access) | Kilitli (kişiye özel) kayıtlar | 3 |
| [`AD_Document_Action_Access`](#ad_document_action_access) | Rolün belge işlemi yetkileri | 3 |
| [`AD_PasswordRule`](#ad_passwordrule) | Şifre kuralları | 3 |
| [`AD_Password_History`](#ad_password_history) | Eski şifreler | 4 |
| [`AD_Session`](#ad_session) | Oturumlar | 9 |
| [`AD_AccessLog`](#ad_accesslog) | Erişim günlüğü | 9 |
| [`AD_ChangeLog`](#ad_changelog) | Kayıt değişiklik günlüğü | 10 |
| [`AD_Issue`](#ad_issue) | Sistem hataları | 24 |
| [`AD_Sequence`](#ad_sequence) | Belge ve kayıt numara sayaçları | 15 |
| [`AD_Sequence_No`](#ad_sequence_no) | Yıla ve aya göre sayaçlar | 2 |
| [`AD_Sequence_Audit`](#ad_sequence_audit) | Sayaç kullanım kayıtları | 4 |
| [`AD_SysConfig`](#ad_sysconfig) | Sistem ayarları | 5 |
| [`AD_System`](#ad_system) | Sistem bilgisi | 12 |
| [`AD_Preference`](#ad_preference) | Varsayılan değer tercihleri | 8 |
| [`AD_Archive`](#ad_archive) | Arşivlenen belge çıktıları | 11 |
| [`AD_Attachment`](#ad_attachment) | Kayıtlara eklenen dosyalar | 7 |
| [`AD_AttachmentNote`](#ad_attachmentnote) | Ek dosya notları | 5 |
| [`AD_StorageProvider`](#ad_storageprovider) | Dosya depolama sağlayıcıları | 7 |
| [`AD_Image`](#ad_image) | Resimler | 7 |
| [`AD_Note`](#ad_note) | Kullanıcı bildirimleri | 11 |
| [`AD_BroadcastMessage`](#ad_broadcastmessage) | Duyurular | 11 |
| [`AD_RecentItem`](#ad_recentitem) | Son açılan kayıtlar | 7 |
| [`AD_Label`](#ad_label) | Etiketler | 4 |
| [`AD_LabelAssignment`](#ad_labelassignment) | Kayda verilen etiketler | 5 |
| [`AD_LabelCategory`](#ad_labelcategory) | Etiket kategorileri | 3 |
| [`AD_Attribute`](#ad_attribute) | Ek özellik tanımları | 22 |
| [`AD_Attribute_Value`](#ad_attribute_value) | Ek özellik değerleri | 4 |
| [`AD_SMTP`](#ad_smtp) | E-posta sunucuları | 5 |
| [`AD_Alert`](#ad_alert) | Uyarı tanımları | 7 |
| [`AD_AlertRule`](#ad_alertrule) | Uyarının SQL kuralları | 9 |
| [`AD_AlertRecipient`](#ad_alertrecipient) | Uyarının alıcıları | 4 |
| [`AD_Scheduler`](#ad_scheduler) | Zamanlanmış işlemler | 13 |
| [`AD_SchedulerLog`](#ad_schedulerlog) | Zamanlanmış işlem günlüğü | 8 |
| [`AD_Scheduler_Para`](#ad_scheduler_para) | Zamanlanmış işlemin parametreleri | 3 |
| [`AD_Schedule`](#ad_schedule) | Zaman çizelgeleri | 6 |

## AD_Client

Şirketler (kiracılar)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Client_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Language` | varchar |  | Dil |
| `AD_PasswordRule_ID` | numeric | 10 | Şifre kuralı |
| `AuthenticationType` | varchar |  | Kimlik doğrulama türü |
| `Description` | varchar |  | Açıklama |
| `MMPolicy` | varchar |  | Stok yöntemi (`F` FIFO, `L` LIFO) |
| `Name` | varchar |  | Ad |
| `RequestEMail` | varchar |  | Sistem e-postası |
| `RequestUser` | varchar |  | E-posta kullanıcısı |
| `SMTPHost` | varchar |  | E-posta sunucusu |
| `SMTPPort` | numeric | 10 | SMTP portu |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PasswordRule_ID` | [`AD_PasswordRule`](#ad_passwordrule) | AD_PasswordRule_ID ile eşleşir |

## AD_ClientInfo

Şirketin ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_StorageProvider_ID` | numeric | 10 | Depolama sağlayıcısı |
| `AD_Tree_Activity_ID` | numeric | 10 | Faaliyet ağacı |
| `AD_Tree_BPartner_ID` | numeric | 10 | Cari ağacı |
| `AD_Tree_Campaign_ID` | numeric | 10 | Kampanya ağacı |
| `AD_Tree_Menu_ID` | numeric | 10 | Menü ağacı |
| `AD_Tree_Org_ID` | numeric | 10 | Organizasyon ağacı |
| `AD_Tree_Product_ID` | numeric | 10 | Ürün ağacı görünümü |
| `AD_Tree_Project_ID` | numeric | 10 | Proje ağacı |
| `AD_Tree_SalesRegion_ID` | numeric | 10 | Satış bölgesi ağacı |
| `C_AcctSchema1_ID` | numeric | 10 | Ana muhasebe şeması |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `C_UOM_Length_ID` | numeric | 10 | Uzunluk birimi |
| `C_UOM_Weight_ID` | numeric | 10 | Ağırlık birimi |
| `KeepLogDays` | numeric | 10 | Günlüğün saklanacağı gün |
| `Logo_ID` | numeric | 10 | Logo |
| `TimeZone` | varchar |  | Saat dilimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | AD_StorageProvider_ID ile eşleşir |
| `AD_Tree_Activity_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_BPartner_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Campaign_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Menu_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Product_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Project_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_SalesRegion_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `C_AcctSchema1_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |

## AD_Org

Organizasyonlar (şubeler)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Org_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Description` | varchar |  | Açıklama |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## AD_OrgInfo

Organizasyonun ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_OrgType_ID` | numeric | 10 | Organizasyon türü |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `C_Location_ID` | numeric | 10 | Adres |
| `DUNS` | varchar |  | D-U-N-S numarası |
| `EMail` | varchar |  | E-posta adresi |
| `Fax` | varchar |  | Faks |
| `Logo_ID` | numeric | 10 | Logo |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Parent_Org_ID` | numeric | 10 | Üst organizasyon |
| `Phone` | varchar |  | Telefon |
| `Phone2` | varchar |  | İkinci telefon |
| `Supervisor_ID` | numeric | 10 | Yönetici |
| `TaxID` | varchar |  | Vergi numarası |
| `TimeZone` | varchar |  | Saat dilimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_OrgType_ID` | [`AD_OrgType`](#ad_orgtype) | AD_OrgType_ID ile eşleşir |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `Supervisor_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_OrgType

Organizasyon türleri

**Birincil anahtar:** `AD_OrgType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_OrgType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## AD_User

Kullanıcılar ve carinin ilgili kişileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_User_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Image_ID` | numeric | 10 | Resim |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AuthenticationType` | varchar |  | Kimlik doğrulama türü |
| `Birthday` | timestamp |  | Doğum tarihi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Greeting_ID` | numeric | 10 | Hitap |
| `C_Job_ID` | numeric | 10 | Pozisyon |
| `C_Location_ID` | numeric | 10 | Adres |
| `Comments` | varchar |  | Yorumlar |
| `DateAccountLocked` | timestamp |  | Hesabın kilitlendiği tarih |
| `DateLastLogin` | timestamp |  | Son giriş tarihi |
| `DatePasswordChanged` | timestamp |  | Şifrenin değiştiği tarih |
| `Description` | varchar |  | Açıklama |
| `EMail` | varchar |  | E-posta adresi |
| `FailedLoginCount` | numeric | 10 | Hatalı giriş sayısı |
| `Fax` | varchar |  | Faks |
| `IsBillTo` | char | 1 | Fatura adresi mi? |
| `IsExpired` | char | 1 | Süresi doldu mu? |
| `IsInPayroll` | char | 1 | Bordroda mı? |
| `IsLocked` | char | 1 | Hesap kilitli mi? |
| `IsSalesLead` | char | 1 | Satış adayı mı? |
| `IsShipTo` | char | 1 | Sevk adresi mi? |
| `LastResult` | varchar |  | Son sonuç |
| `LeadSource` | varchar |  | Adayın kaynağı |
| `LeadStatus` | varchar |  | Aday durumu |
| `Name` | varchar |  | Ad |
| `NotificationType` | varchar |  | Bildirim türü |
| `Password` | varchar |  | Şifre |
| `Phone` | varchar |  | Telefon |
| `Phone2` | varchar |  | İkinci telefon |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `Supervisor_ID` | numeric | 10 | Yönetici |
| `Title` | varchar |  | Başlık |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](#ad_image) | AD_Image_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Greeting_ID` | [`C_Greeting`](01-cari.md#c_greeting) | C_Greeting_ID ile eşleşir |
| `C_Job_ID` | [`C_Job`](15-ik.md#c_job) | C_Job_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |

## AD_User_Roles

Kullanıcının rolleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_User_OrgAccess

Kullanıcının organizasyon yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `IsReadOnly` | char | 1 | Salt okunur mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_User_Substitute

Kullanıcının vekilleri

**Birincil anahtar:** `AD_User_Substitute_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_User_Substitute_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Substitute_ID` | numeric | 10 | Yerine geçen ürün |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `Substitute_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_UserBPAccess

Carideki kişinin portal yetkileri

**Birincil anahtar:** `AD_UserBPAccess_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_UserBPAccess_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `BPAccessType` | varchar |  | Erişim türü |
| `DocBaseType` | varchar |  | Temel belge türü |
| `R_RequestType_ID` | numeric | 10 | Talep türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `R_RequestType_ID` | [`R_RequestType`](14-talep.md#r_requesttype) | R_RequestType_ID ile eşleşir |

## AD_UserMail

Kullanıcıya giden e-postalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_UserMail_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_UserMail_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `DeliveryConfirmation` | varchar |  | Teslim onayı |
| `IsDelivered` | varchar |  | Teslim edildi mi? (`N` hayır, `Y` evet) |
| `MailText` | varchar |  | E-posta metni |
| `R_MailText_ID` | numeric | 10 | E-posta şablonu |
| `RecipientTo` | varchar |  | Bitiş |
| `Subject` | varchar |  | Konu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | R_MailText_ID ile eşleşir |

## AD_UserPreference

Kullanıcı tercihleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_UserPreference_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_UserPreference_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_UserQuery

Kaydedilmiş sorgular

**Birincil anahtar:** `AD_UserQuery_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_UserQuery_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Tab_ID` | numeric | 10 | Sekme |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Code` | varchar |  | Doğrulama kodu |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Tab_ID` | [`AD_Tab`](18-sozluk.md#ad_tab) | AD_Tab_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |

## AD_Role

Roller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Role_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Tree_Menu_ID` | numeric | 10 | Menü ağacı |
| `AD_Tree_Org_ID` | numeric | 10 | Organizasyon ağacı |
| `AmtApproval` | numeric |  | Onay tutarı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Description` | varchar |  | Açıklama |
| `IsAccessAllOrgs` | char | 1 | Bütün organizasyonlara erişim var mı? |
| `IsCanApproveOwnDoc` | char | 1 | Kendi belgesini onaylayabilir mi? |
| `IsCanExport` | char | 1 | Dışa aktarabilir mi? |
| `IsCanReport` | char | 1 | Rapor alabilir mi? |
| `IsChangeLog` | char | 1 | Değişiklik günlüğü tutulsun mu? |
| `IsClientAdministrator` | char | 1 | Şirket yöneticisi mi? |
| `IsManual` | char | 1 | Elle mi girildi? |
| `IsShowAcct` | char | 1 | Muhasebeyi görebilir mi? |
| `MaxQueryRecords` | numeric | 10 | En çok sorgu kaydı |
| `Name` | varchar |  | Ad |
| `Supervisor_ID` | numeric | 10 | Yönetici |
| `UserLevel` | varchar |  | Kullanıcı düzeyi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_Menu_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `Supervisor_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_Role_Included

Role dahil edilen roller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |

## AD_Role_OrgAccess

Rolün organizasyon yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `IsReadOnly` | char | 1 | Salt okunur mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |

## AD_Window_Access

Rolün pencere yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `IsReadWrite` | char | 1 | Yazma yetkisi var mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |

## AD_Process_Access

Rolün işlem ve rapor yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Role_ID` | numeric | 10 | Rol |
| `IsReadWrite` | char | 1 | Yazma yetkisi var mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |

## AD_Form_Access

Rolün form yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_Role_ID` | numeric | 10 | Rol |
| `IsReadWrite` | char | 1 | Yazma yetkisi var mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | AD_Form_ID ile eşleşir |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |

## AD_Workflow_Access

Rolün iş akışı yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `IsReadWrite` | char | 1 | Yazma yetkisi var mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_Table_Access

Rolün tablo yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AccessTypeRule` | varchar |  | Erişim türü |
| `IsExclude` | char | 1 | Hariç tutulsun mu? |
| `IsReadOnly` | char | 1 | Salt okunur mu? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_Record_Access

Rolün kayıt yetkileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `IsExclude` | char | 1 | Hariç tutulsun mu? |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_Private_Access

Kilitli (kişiye özel) kayıtlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_Document_Action_Access

Rolün belge işlemi yetkileri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Ref_List_ID` | numeric | 10 | Liste değeri |
| `AD_Role_ID` | numeric | 10 | Rol |
| `C_DocType_ID` | numeric | 10 | Belge tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Ref_List_ID` | [`AD_Ref_List`](18-sozluk.md#ad_ref_list) | AD_Ref_List_ID ile eşleşir |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |

## AD_PasswordRule

Şifre kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_PasswordRule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PasswordRule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `MaxLength` | numeric | 10 | En çok uzunluk |
| `Name` | varchar |  | Ad |

## AD_Password_History

Eski şifreler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Password_History_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Password_History_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `DatePasswordChanged` | timestamp |  | Şifrenin değiştiği tarih |
| `Password` | varchar |  | Şifre |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_Session

Oturumlar

**Birincil anahtar:** `AD_Session_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Session_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `Description` | varchar |  | Açıklama |
| `LoginDate` | timestamp |  | Giriş tarihi |
| `Processed` | char | 1 | İşlendi mi? |
| `Remote_Addr` | varchar |  | Bağlanılan adres |
| `Remote_Host` | varchar |  | Bağlanılan bilgisayar |
| `ServerName` | varchar |  | Sunucu adı |
| `WebSession` | varchar |  | Web oturumu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |

## AD_AccessLog

Erişim günlüğü

**Birincil anahtar:** `AD_AccessLog_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_AccessLog_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `Remote_Addr` | varchar |  | Bağlanılan adres |
| `Remote_Host` | varchar |  | Bağlanılan bilgisayar |
| `Reply` | varchar |  | Cevap |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_ChangeLog

Kayıt değişiklik günlüğü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_ChangeLog_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_ChangeLog_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_Session_ID` | numeric | 10 | Oturum |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `EventChangeLog` | varchar |  | Değişiklik türü (`D` silme, `I` ekleme, `U` değişiklik) |
| `NewValue` | varchar |  | Yeni değer |
| `OldValue` | varchar |  | Eski değer |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `TrxName` | varchar |  | İşlem |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Session_ID` | [`AD_Session`](#ad_session) | AD_Session_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_Issue

Sistem hataları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Issue_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Issue_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Comments` | varchar |  | Yorumlar |
| `DBAddress` | varchar |  | Veritabanı adresi |
| `ErrorTrace` | varchar |  | Hata izi |
| `IssueSummary` | varchar |  | Sorunun özeti |
| `LineNo` | numeric | 10 | Satır |
| `Name` | varchar |  | Ad |
| `OperatingSystemInfo` | varchar |  | İşletim sistemi |
| `Processed` | char | 1 | İşlendi mi? |
| `R_Request_ID` | numeric | 10 | Talep |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `ReleaseNo` | varchar |  | Sürüm numarası |
| `Remote_Addr` | varchar |  | Bağlanılan adres |
| `Remote_Host` | varchar |  | Bağlanılan bilgisayar |
| `ResponseText` | varchar |  | Cevap metni |
| `SourceClassName` | varchar |  | Kaynak sınıf |
| `StackTrace` | varchar |  | Hata yığını |
| `SystemStatus` | varchar |  | Sistem durumu |
| `UserName` | varchar |  | Kullanıcı adı |
| `Version` | varchar |  | Sürüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | AD_Form_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `R_Request_ID` | [`R_Request`](14-talep.md#r_request) | R_Request_ID ile eşleşir |

## AD_Sequence

Belge ve kayıt numara sayaçları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Sequence_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CurrentNext` | numeric | 10 | Sonraki numara |
| `DateColumn` | varchar |  | Tarih sütunu |
| `Description` | varchar |  | Açıklama |
| `IncrementNo` | numeric | 10 | Artış |
| `IsAutoSequence` | char | 1 | Kendiliğinden mi numara verir? |
| `IsTableID` | char | 1 | Kayıt numarası için mi? |
| `Name` | varchar |  | Ad |
| `OrgColumn` | varchar |  | Organizasyon sütunu |
| `Prefix` | varchar |  | Ön ek |
| `StartNewMonth` | char | 1 | Her ay baştan mı başlar? |
| `StartNewYear` | char | 1 | Her yıl baştan mı başlar? |
| `StartNo` | numeric | 10 | Başlangıç numarası |
| `Suffix` | varchar |  | Son ek |
| `VFormat` | varchar |  | Değer biçimi |

## AD_Sequence_No

Yıla ve aya göre sayaçlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Sıra |
| `CurrentNext` | numeric | 10 | Sonraki numara |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](#ad_sequence) | AD_Sequence_ID ile eşleşir |

## AD_Sequence_Audit

Sayaç kullanım kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Sıra |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `DocumentNo` | varchar |  | Belge numarası |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](#ad_sequence) | AD_Sequence_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_SysConfig

Sistem ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_SysConfig_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_SysConfig_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## AD_System

Sistem bilgisi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_System_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_System_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DBAddress` | varchar |  | Veritabanı adresi |
| `Description` | varchar |  | Açıklama |
| `Info` | varchar |  | Bilgi |
| `Name` | varchar |  | Ad |
| `Password` | varchar |  | Şifre |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `ReleaseNo` | varchar |  | Sürüm numarası |
| `Summary` | varchar |  | Özet |
| `SystemStatus` | varchar |  | Sistem durumu |
| `UserName` | varchar |  | Kullanıcı adı |
| `Version` | varchar |  | Sürüm |

## AD_Preference

Varsayılan değer tercihleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Preference_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Preference_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Attribute` | varchar |  | Özellik |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | AD_Form_ID ile eşleşir |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](18-sozluk.md#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |

## AD_Archive

Arşivlenen belge çıktıları

**Birincil anahtar:** `AD_Archive_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Archive_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_StorageProvider_ID` | numeric | 10 | Depolama sağlayıcısı |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `BinaryData` | - |  | İkili veri |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsReport` | char | 1 | Rapor mu? |
| `Name` | varchar |  | Ad |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | AD_StorageProvider_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |

## AD_Attachment

Kayıtlara eklenen dosyalar

**Birincil anahtar:** `AD_Attachment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Attachment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_StorageProvider_ID` | numeric | 10 | Depolama sağlayıcısı |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `BinaryData` | - |  | İkili veri |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `TextMsg` | varchar |  | Mesaj metni |
| `Title` | varchar |  | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | AD_StorageProvider_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_AttachmentNote

Ek dosya notları

**Birincil anahtar:** `AD_AttachmentNote_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_AttachmentNote_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Attachment_ID` | numeric | 10 | Ek dosya |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `TextMsg` | varchar |  | Mesaj metni |
| `Title` | varchar |  | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Attachment_ID` | [`AD_Attachment`](#ad_attachment) | AD_Attachment_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_StorageProvider

Dosya depolama sağlayıcıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_StorageProvider_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_StorageProvider_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Method` | varchar |  | Yöntem |
| `Name` | varchar |  | Ad |
| `Password` | varchar |  | Şifre |
| `URL` | varchar |  | Web adresi |
| `UserName` | varchar |  | Kullanıcı adı |

## AD_Image

Resimler

**Birincil anahtar:** `AD_Image_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Image_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_StorageProvider_ID` | numeric | 10 | Depolama sağlayıcısı |
| `BinaryData` | - |  | İkili veri |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `ImageURL` | varchar |  | Resim adresi |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | AD_StorageProvider_ID ile eşleşir |

## AD_Note

Kullanıcı bildirimleri

**Birincil anahtar:** `AD_Note_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Note_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_BroadcastMessage_ID` | numeric | 10 | Duyuru |
| `AD_Message_ID` | numeric | 10 | Mesaj |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_WF_Activity_ID` | numeric | 10 | İş akışı adımı |
| `Description` | varchar |  | Açıklama |
| `Processed` | char | 1 | İşlendi mi? |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `Reference` | varchar |  | Referans |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_BroadcastMessage_ID` | [`AD_BroadcastMessage`](#ad_broadcastmessage) | AD_BroadcastMessage_ID ile eşleşir |
| `AD_Message_ID` | [`AD_Message`](18-sozluk.md#ad_message) | AD_Message_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `AD_WF_Activity_ID` | [`AD_WF_Activity`](18-sozluk.md#ad_wf_activity) | AD_WF_Activity_ID ile eşleşir |

## AD_BroadcastMessage

Duyurular

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_BroadcastMessage_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_BroadcastMessage_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `BroadcastMessage` | varchar |  | Duyuru |
| `BroadcastType` | varchar |  | Duyuru türü |
| `Expiration` | timestamp |  | Bitiş zamanı |
| `Expired` | char | 1 | Süresi doldu mu? |
| `IsPublished` | char | 1 | Yayımlandı mı? |
| `Processed` | char | 1 | İşlendi mi? |
| `Target` | varchar |  | Hedef kitle |
| `Title` | varchar |  | Başlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_RecentItem

Son açılan kayıtlar

**Birincil anahtar:** `AD_RecentItem_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_RecentItem_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_Tab_ID` | numeric | 10 | Sekme |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_Tab_ID` | [`AD_Tab`](18-sozluk.md#ad_tab) | AD_Tab_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |

## AD_Label

Etiketler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Label_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Label_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_LabelCategory_ID` | numeric | 10 | Etiket kategorisi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_LabelCategory_ID` | [`AD_LabelCategory`](#ad_labelcategory) | AD_LabelCategory_ID ile eşleşir |

## AD_LabelAssignment

Kayda verilen etiketler

**Birincil anahtar:** `AD_LabelAssignment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_LabelAssignment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Label_ID` | numeric | 10 | Etiket |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Label_ID` | [`AD_Label`](#ad_label) | AD_Label_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_LabelCategory

Etiket kategorileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_LabelCategory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_LabelCategory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## AD_Attribute

Ek özellik tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Attribute_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Attribute_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `Callout` | varchar |  | Alan değişince çalışan kod |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `DisplayLength` | numeric | 10 | Görünen uzunluk |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `FieldLength` | numeric | 10 | Uzunluk |
| `Help` | varchar |  | Yardım metni |
| `IsEncrypted` | char | 1 | Şifreli mi? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `IsSameLine` | char | 1 | Aynı satırda mı? |
| `IsUpdateable` | char | 1 | Değiştirilebilir mi? |
| `Name` | varchar |  | Ad |
| `SeqNo` | numeric | 10 | Sıra |
| `VFormat` | varchar |  | Değer biçimi |
| `ValueMax` | varchar |  | En büyük değer |
| `ValueMin` | varchar |  | En küçük değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](18-sozluk.md#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## AD_Attribute_Value

Ek özellik değerleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Attribute_ID` | numeric | 10 | Ek özellik tanımları kaydı |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `V_Date` | timestamp |  | Tarih |
| `V_Number` | varchar |  | Numara |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Attribute_ID` | [`AD_Attribute`](#ad_attribute) | AD_Attribute_ID ile eşleşir |

## AD_SMTP

E-posta sunucuları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_SMTP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_SMTP_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Name` | varchar |  | Ad |
| `RequestUser` | varchar |  | E-posta kullanıcısı |
| `SMTPHost` | varchar |  | E-posta sunucusu |
| `SMTPPort` | numeric | 10 | SMTP portu |

## AD_Alert

Uyarı tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Alert_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Alert_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AlertMessage` | varchar |  | Uyarı mesajı |
| `AlertSubject` | varchar |  | Uyarı konusu |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsValid` | char | 1 | Geçerli mi? |
| `Name` | varchar |  | Ad |

## AD_AlertRule

Uyarının SQL kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_AlertRule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_AlertRule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Alert_ID` | numeric | 10 | Uyarı |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `ErrorMsg` | varchar |  | Hata mesajı |
| `FromClause` | varchar |  | SQL kaynağı |
| `IsValid` | char | 1 | Geçerli mi? |
| `Name` | varchar |  | Ad |
| `SelectClause` | varchar |  | SQL seçimi |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Alert_ID` | [`AD_Alert`](#ad_alert) | AD_Alert_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## AD_AlertRecipient

Uyarının alıcıları

**Birincil anahtar:** `AD_AlertRecipient_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_AlertRecipient_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Alert_ID` | numeric | 10 | Uyarı |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Alert_ID` | [`AD_Alert`](#ad_alert) | AD_Alert_ID ile eşleşir |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_Scheduler

Zamanlanmış işlemler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Scheduler_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Scheduler_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Schedule_ID` | numeric | 10 | Zaman çizelgesi |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `DateNextRun` | timestamp |  | Sonraki çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `KeepLogDays` | numeric | 10 | Günlüğün saklanacağı gün |
| `Name` | varchar |  | Ad |
| `R_MailText_ID` | numeric | 10 | E-posta şablonu |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `Supervisor_ID` | numeric | 10 | Yönetici |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Schedule_ID` | [`AD_Schedule`](#ad_schedule) | AD_Schedule_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | R_MailText_ID ile eşleşir |
| `Supervisor_ID` | [`AD_User`](#ad_user) | AD_User_ID ile eşleşir |

## AD_SchedulerLog

Zamanlanmış işlem günlüğü

**Birincil anahtar:** `AD_SchedulerLog_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_SchedulerLog_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Scheduler_ID` | numeric | 10 | Zamanlayıcı |
| `BinaryData` | - |  | İkili veri |
| `Description` | varchar |  | Açıklama |
| `IsError` | char | 1 | Hata mı? |
| `Reference` | varchar |  | Referans |
| `Summary` | varchar |  | Özet |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Scheduler_ID` | [`AD_Scheduler`](#ad_scheduler) | AD_Scheduler_ID ile eşleşir |

## AD_Scheduler_Para

Zamanlanmış işlemin parametreleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Process_Para_ID` | numeric | 10 | İşlem parametresi |
| `AD_Scheduler_ID` | numeric | 10 | Zamanlayıcı |
| `Description` | varchar |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Process_Para_ID` | [`AD_Process_Para`](18-sozluk.md#ad_process_para) | AD_Process_Para_ID ile eşleşir |
| `AD_Scheduler_ID` | [`AD_Scheduler`](#ad_scheduler) | AD_Scheduler_ID ile eşleşir |

## AD_Schedule

Zaman çizelgeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Schedule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Schedule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Frequency` | numeric | 10 | Sıklık |
| `FrequencyType` | varchar |  | Sıklık türü (`D` gün, `H` saat, `M` dakika) |
| `Name` | varchar |  | Ad |
| `ScheduleType` | varchar |  | Plan türü |
