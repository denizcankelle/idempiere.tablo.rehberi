# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 35 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`A_Asset`](#a_asset) | Duran varlıklar | 49 |
| [`A_Asset_Acct`](#a_asset_acct) | Varlığın muhasebe ayarları | 17 |
| [`A_Asset_Group`](#a_asset_group) | Varlık grupları | 11 |
| [`A_Asset_Group_Acct`](#a_asset_group_acct) | Varlık grubunun muhasebe ayarları | 19 |
| [`A_Asset_Class`](#a_asset_class) | Varlık sınıfları | 4 |
| [`A_Asset_Type`](#a_asset_type) | Varlık türleri | 7 |
| [`A_Asset_Addition`](#a_asset_addition) | Varlık ilaveleri | 37 |
| [`A_Asset_Change`](#a_asset_change) | Varlık değişiklik geçmişi | 45 |
| [`A_Asset_Disposed`](#a_asset_disposed) | Varlık çıkışları | 29 |
| [`A_Asset_Retirement`](#a_asset_retirement) | Eski varlık çıkış kayıtları | 5 |
| [`A_Asset_Transfer`](#a_asset_transfer) | Varlık hesap transferleri | 24 |
| [`A_Asset_Split`](#a_asset_split) | Varlık bölme kayıtları | 10 |
| [`A_Asset_Reval`](#a_asset_reval) | Varlık değerlemeleri | 15 |
| [`A_Asset_Reval_Entry`](#a_asset_reval_entry) | Değerleme fişleri | 13 |
| [`A_Asset_Reval_Index`](#a_asset_reval_index) | Değerleme endeksleri | 2 |
| [`A_Asset_Delivery`](#a_asset_delivery) | Varlığın müşteriye teslimleri | 14 |
| [`A_Asset_Product`](#a_asset_product) | Varlığın ürün bileşenleri | 7 |
| [`A_Asset_Use`](#a_asset_use) | Varlık kullanım kayıtları | 4 |
| [`A_Asset_Info_Fin`](#a_asset_info_fin) | Varlığın finansman bilgileri | 8 |
| [`A_Asset_Info_Ins`](#a_asset_info_ins) | Varlığın sigorta bilgileri | 8 |
| [`A_Asset_Info_Lic`](#a_asset_info_lic) | Varlığın ruhsat ve lisans bilgileri | 8 |
| [`A_Asset_Info_Oth`](#a_asset_info_oth) | Varlığın diğer bilgileri | 3 |
| [`A_Asset_Info_Tax`](#a_asset_info_tax) | Varlığın vergi bilgileri | 4 |
| [`A_Depreciation`](#a_depreciation) | Amortisman yöntemleri | 6 |
| [`A_Depreciation_Method`](#a_depreciation_method) | Amortisman hesaplama kuralları | 6 |
| [`A_Depreciation_Convention`](#a_depreciation_convention) | Amortisman başlangıç kuralları | 6 |
| [`A_Depreciation_Build`](#a_depreciation_build) | Amortisman planı oluşturma kayıtları | 7 |
| [`A_Depreciation_Workfile`](#a_depreciation_workfile) | Varlığın amortisman durumu | 25 |
| [`A_Depreciation_Exp`](#a_depreciation_exp) | Amortisman planı satırları | 26 |
| [`A_Depreciation_Entry`](#a_depreciation_entry) | Amortisman fişleri | 19 |
| [`A_Depreciation_Forecast`](#a_depreciation_forecast) | Amortisman tahminleri | 4 |
| [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | Amortisman oran tabloları | 4 |
| [`A_Depreciation_Table_Detail`](#a_depreciation_table_detail) | Amortisman oran tablosunun satırları | 5 |
| [`A_FundingMode`](#a_fundingmode) | Finansman kaynakları | 4 |
| [`A_FundingMode_Acct`](#a_fundingmode_acct) | Finansman kaynağının hesapları | 2 |

## A_Asset

Duran varlıklar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_AssetType` | varchar |  | Varlık türü |
| `A_Asset_Class_ID` | numeric | 10 | Varlık sınıfı |
| `A_Asset_CreateDate` | timestamp |  | Oluşturma tarihi |
| `A_Asset_Group_ID` | numeric | 10 | Varlık grubu |
| `A_Asset_RevalDate` | timestamp |  | Değerleme tarihi |
| `A_Asset_Status` | varchar |  | Varlık durumu |
| `A_Asset_Type_ID` | numeric | 10 | Varlık türü |
| `A_Parent_Asset_ID` | numeric | 10 | Üst varlık |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `AssetDepreciationDate` | timestamp |  | Son amortisman tarihi |
| `AssetDisposalDate` | timestamp |  | Elden çıkarma tarihi |
| `AssetServiceDate` | timestamp |  | Kullanıma alınma tarihi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_Project_ID` | numeric | 10 | Proje |
| `Description` | varchar |  | Açıklama |
| `GuaranteeDate` | timestamp |  | Garanti veya son kullanma tarihi |
| `Help` | varchar |  | Yardım metni |
| `InventoryNo` | varchar |  | Demirbaş numarası |
| `IsDepreciated` | char | 1 | Amortisman ayrılıyor mu? |
| `IsDisposed` | char | 1 | Elden çıkarıldı mı? |
| `IsFullyDepreciated` | char | 1 | Amortismanı bitti mi? |
| `IsInPosession` | char | 1 | Elimizde mi? |
| `IsOwned` | char | 1 | Sahip olunuyor mu? |
| `LastMaintenanceDate` | timestamp |  | Son bakım tarihi |
| `LeaseTerminationDate` | timestamp |  | Kira bitişi |
| `Lease_BPartner_ID` | numeric | 10 | Kiraya veren |
| `LifeUseUnits` | numeric | 10 | Toplam kullanım ömrü |
| `LocationComment` | varchar |  | Konum açıklaması |
| `Lot` | varchar |  | Lot numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Manufacturer` | varchar |  | Üretici |
| `Name` | varchar |  | Ad |
| `NextMaintenenceDate` | timestamp |  | Sonraki bakım tarihi |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |
| `SerNo` | varchar |  | Seri numarası |
| `UseLifeMonths` | numeric | 10 | Faydalı ömür (ay) |
| `UseLifeYears` | numeric |  | Faydalı ömür (yıl) |
| `UseUnits` | numeric | 10 | Kullanılan birim |
| `Value` | varchar |  | Arama kodu |
| `VersionNo` | varchar |  | Sürüm numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `A_Asset_Class_ID` | [`A_Asset_Class`](#a_asset_class) | A_Asset_Class_ID ile eşleşir |
| `A_Asset_Group_ID` | [`A_Asset_Group`](#a_asset_group) | A_Asset_Group_ID ile eşleşir |
| `A_Asset_Type_ID` | [`A_Asset_Type`](#a_asset_type) | A_Asset_Type_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `Lease_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## A_Asset_Acct

Varlığın muhasebe ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Acct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Acct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Birikmiş amortisman hesabı |
| `A_Asset_Acct` | numeric | 10 | Varlık hesabı |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Depreciation_Acct` | numeric | 10 | Amortisman gideri hesabı |
| `A_Depreciation_Conv_ID` | numeric | 10 | Amortisman başlangıç kuralı |
| `A_Depreciation_ID` | numeric | 10 | Amortisman yöntemi |
| `A_Depreciation_Method_ID` | numeric | 10 | Amortisman hesaplama yöntemi |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | Amortisman tablosu |
| `A_Disposal_Gain_Acct` | numeric | 10 | Varlık çıkış kârı hesabı |
| `A_Disposal_Loss_Acct` | numeric | 10 | Varlık çıkış zararı hesabı |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Varlık çıkış geliri hesabı |
| `A_Salvage_Value` | numeric |  | Hurda değeri |
| `A_Split_Percent` | numeric |  | Bölme yüzdesi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Depreciation_Conv_ID` | [`A_Depreciation_Convention`](#a_depreciation_convention) | A_Depreciation_Convention_ID ile eşleşir |
| `A_Depreciation_ID` | [`A_Depreciation`](#a_depreciation) | A_Depreciation_ID ile eşleşir |
| `A_Depreciation_Method_ID` | [`A_Depreciation_Method`](#a_depreciation_method) | A_Depreciation_Method_ID ile eşleşir |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | A_Depreciation_Table_Header_ID ile eşleşir |
| `A_Disposal_Gain_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## A_Asset_Group

Varlık grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Group_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Group_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_Class_ID` | numeric | 10 | Varlık sınıfı |
| `A_Asset_Type_ID` | numeric | 10 | Varlık türü |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsCreateAsActive` | char | 1 | Etkin olarak mı açılsın? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsDepreciated` | char | 1 | Amortisman ayrılıyor mu? |
| `IsOneAssetPerUOM` | char | 1 | Her birim için ayrı varlık mı? |
| `IsOwned` | char | 1 | Sahip olunuyor mu? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Class_ID` | [`A_Asset_Class`](#a_asset_class) | A_Asset_Class_ID ile eşleşir |
| `A_Asset_Type_ID` | [`A_Asset_Type`](#a_asset_type) | A_Asset_Type_ID ile eşleşir |

## A_Asset_Group_Acct

Varlık grubunun muhasebe ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Group_Acct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Group_Acct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Birikmiş amortisman hesabı |
| `A_Asset_Acct` | numeric | 10 | Varlık hesabı |
| `A_Asset_Group_ID` | numeric | 10 | Varlık grubu |
| `A_Depreciation_Acct` | numeric | 10 | Amortisman gideri hesabı |
| `A_Depreciation_Conv_ID` | numeric | 10 | Amortisman başlangıç kuralı |
| `A_Depreciation_ID` | numeric | 10 | Amortisman yöntemi |
| `A_Depreciation_Method_ID` | numeric | 10 | Amortisman hesaplama yöntemi |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | Amortisman tablosu |
| `A_Disposal_Gain_Acct` | numeric | 10 | Varlık çıkış kârı hesabı |
| `A_Disposal_Loss_Acct` | numeric | 10 | Varlık çıkış zararı hesabı |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Varlık çıkış geliri hesabı |
| `A_Split_Percent` | numeric |  | Bölme yüzdesi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `UseLifeMonths` | numeric | 10 | Faydalı ömür (ay) |
| `UseLifeMonths_F` | numeric | 10 | Faydalı ömür, ay (mali) |
| `UseLifeYears` | numeric |  | Faydalı ömür (yıl) |
| `UseLifeYears_F` | numeric |  | Faydalı ömür, yıl (mali) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Group_ID` | [`A_Asset_Group`](#a_asset_group) | A_Asset_Group_ID ile eşleşir |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Depreciation_Conv_ID` | [`A_Depreciation_Convention`](#a_depreciation_convention) | A_Depreciation_Convention_ID ile eşleşir |
| `A_Depreciation_ID` | [`A_Depreciation`](#a_depreciation) | A_Depreciation_ID ile eşleşir |
| `A_Depreciation_Method_ID` | [`A_Depreciation_Method`](#a_depreciation_method) | A_Depreciation_Method_ID ile eşleşir |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | A_Depreciation_Table_Header_ID ile eşleşir |
| `A_Disposal_Gain_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## A_Asset_Class

Varlık sınıfları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Class_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Class_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## A_Asset_Type

Varlık türleri

**Birincil anahtar:** `A_Asset_Type_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Type_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsDepreciable` | varchar |  | Amortismana tabi mi? |
| `IsInPosession` | varchar |  | Elimizde mi? |
| `IsOwned` | varchar |  | Sahip olunuyor mu? |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## A_Asset_Addition

Varlık ilaveleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Addition_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Addition_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_CapvsExp` | varchar |  | Aktife mi gidere mi alınacak? |
| `A_CreateAsset` | char | 1 | Varlık oluşturulsun mu? |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `A_Salvage_Value` | numeric |  | Hurda değeri |
| `AssetAmtEntered` | numeric |  | Girilen tutar |
| `AssetSourceAmt` | numeric |  | Kaynak tutar |
| `AssetValueAmt` | numeric |  | Varlık değeri |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Project_ID` | numeric | 10 | Proje |
| `CurrencyRate` | numeric |  | Oran |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `GL_JournalBatch_ID` | numeric | 10 | Yevmiye fişi grubu |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_MatchInv_ID` | numeric | 10 | Fatura eşleştirmesi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | GL_JournalBatch_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_MatchInv_ID` | [`M_MatchInv`](06-satinalma.md#m_matchinv) | M_MatchInv_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## A_Asset_Change

Varlık değişiklik geçmişi

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Change_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Change_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_Accumdepreciation_Acct` | numeric | 10 | Birikmiş amortisman hesabı |
| `A_Asset_Acct` | numeric | 10 | Varlık hesabı |
| `A_Asset_Acct_ID` | numeric | 10 | Varlık muhasebe ayarı |
| `A_Asset_Addition_ID` | numeric | 10 | Varlık ilavesi |
| `A_Asset_CreateDate` | timestamp |  | Oluşturma tarihi |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Asset_Retirement_ID` | numeric | 10 | Varlık çıkışı |
| `A_Asset_RevalDate` | timestamp |  | Değerleme tarihi |
| `A_Depreciation_Acct` | numeric | 10 | Amortisman gideri hesabı |
| `A_Depreciation_Table_Header_ID` | numeric | 10 | Amortisman tablosu |
| `A_Disposal_Loss_Acct` | numeric | 10 | Varlık çıkış zararı hesabı |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Varlık çıkış geliri hesabı |
| `A_Parent_Asset_ID` | numeric | 10 | Üst varlık |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `A_Salvage_Value` | numeric |  | Hurda değeri |
| `A_Split_Percent` | numeric |  | Bölme yüzdesi |
| `AssetDepreciationDate` | timestamp |  | Son amortisman tarihi |
| `AssetDisposalDate` | timestamp |  | Elden çıkarma tarihi |
| `AssetMarketValueAmt` | numeric |  | Piyasa değeri |
| `AssetServiceDate` | timestamp |  | Kullanıma alınma tarihi |
| `AssetValueAmt` | numeric |  | Varlık değeri |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_ValidCombination_ID` | numeric | 10 | Hesap birleşimi |
| `ChangeAmt` | numeric |  | Değişiklik tutarı |
| `ChangeDate` | timestamp |  | Değişiklik tarihi |
| `ChangeType` | varchar |  | Değişiklik türü (`ADD` ilave, `BAL` bakiye, `CRT` oluşturma, `DEP` amortisman, `DIS` çıkış, `EXP` gider, `FOR` tahmin, `IMP` içe aktarma, `RVL` değerleme, `SET` kurulum, `SPL` bölme, `TRN` transfer, `UPD` değişiklik, `USE` kullanım) |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `IsDepreciated` | char | 1 | Amortisman ayrılıyor mu? |
| `IsDisposed` | char | 1 | Elden çıkarıldı mı? |
| `IsFullyDepreciated` | char | 1 | Amortismanı bitti mi? |
| `IsInPosession` | char | 1 | Elimizde mi? |
| `IsOwned` | char | 1 | Sahip olunuyor mu? |
| `LifeUseUnits` | numeric | 10 | Toplam kullanım ömrü |
| `Lot` | varchar |  | Lot numarası |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `SerNo` | varchar |  | Seri numarası |
| `UseLifeMonths` | numeric | 10 | Faydalı ömür (ay) |
| `UseLifeYears` | numeric |  | Faydalı ömür (yıl) |
| `UseUnits` | numeric | 10 | Kullanılan birim |
| `VersionNo` | varchar |  | Sürüm numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | A_Asset_Acct_ID ile eşleşir |
| `A_Asset_Addition_ID` | [`A_Asset_Addition`](#a_asset_addition) | A_Asset_Addition_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_Asset_Retirement_ID` | [`A_Asset_Retirement`](#a_asset_retirement) | A_Asset_Retirement_ID ile eşleşir |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Depreciation_Table_Header_ID` | [`A_Depreciation_Table_Header`](#a_depreciation_table_header) | A_Depreciation_Table_Header_ID ile eşleşir |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Parent_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_ValidCombination_ID` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## A_Asset_Disposed

Varlık çıkışları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Disposed_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Disposed_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumulated_Depr` | numeric |  | Birikmiş amortisman |
| `A_Accumulated_Depr_Delta` | numeric |  | Birikmiş amortisman farkı |
| `A_Asset_Cost` | numeric |  | Varlık maliyeti |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Asset_Status` | varchar |  | Varlık durumu |
| `A_Disposal_Amt` | numeric |  | Çıkış tutarı |
| `A_Disposed_Date` | timestamp |  | Çıkış tarihi |
| `A_Disposed_Method` | varchar |  | Çıkış yöntemi |
| `A_Disposed_Reason` | varchar |  | Çıkış nedeni |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `Expense` | numeric |  | Amortisman gideri |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsDisposed` | char | 1 | Elden çıkarıldı mı? |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |

## A_Asset_Retirement

Eski varlık çıkış kayıtları

**Birincil anahtar:** `A_Asset_Retirement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Retirement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `AssetMarketValueAmt` | numeric |  | Piyasa değeri |
| `AssetValueAmt` | numeric |  | Varlık değeri |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |

## A_Asset_Transfer

Varlık hesap transferleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Transfer_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Transfer_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumdepreciation_Acct` | numeric | 10 | Birikmiş amortisman hesabı |
| `A_Accumulated_Depr_F` | numeric |  | Birikmiş amortisman (mali) |
| `A_Asset_Acct` | numeric | 10 | Varlık hesabı |
| `A_Asset_Acct_ID` | numeric | 10 | Varlık muhasebe ayarı |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_CapvsExp` | varchar |  | Aktife mi gidere mi alınacak? |
| `A_Depreciation_Acct` | numeric | 10 | Amortisman gideri hesabı |
| `A_Disposal_Loss_Acct` | numeric | 10 | Varlık çıkış zararı hesabı |
| `A_Disposal_Revenue_Acct` | numeric | 10 | Varlık çıkış geliri hesabı |
| `A_Split_Percent` | numeric |  | Bölme yüzdesi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Accumdepreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | A_Asset_Acct_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_Depreciation_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Loss_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `A_Disposal_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |

## A_Asset_Split

Varlık bölme kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Split_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Split_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_Acct_ID` | numeric | 10 | Varlık muhasebe ayarı |
| `A_Asset_Cost` | numeric |  | Varlık maliyeti |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Depreciation_Workfile_ID` | numeric | 10 | Amortisman çalışma kaydı |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Acct_ID` | [`A_Asset_Acct`](#a_asset_acct) | A_Asset_Acct_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_Depreciation_Workfile_ID` | [`A_Depreciation_Workfile`](#a_depreciation_workfile) | A_Depreciation_Workfile_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |

## A_Asset_Reval

Varlık değerlemeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Reval_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Reval_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumulated_Depr` | numeric |  | Birikmiş amortisman |
| `A_Asset_Cost` | numeric |  | Varlık maliyeti |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |

## A_Asset_Reval_Entry

Değerleme fişleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Reval_Entry_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Reval_Entry_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Effective_Date` | timestamp |  | Geçerlilik tarihi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](09-muhasebe.md#gl_category) | GL_Category_ID ile eşleşir |

## A_Asset_Reval_Index

Değerleme endeksleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Reval_Index_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Reval_Index_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Effective_Date` | timestamp |  | Geçerlilik tarihi |

## A_Asset_Delivery

Varlığın müşteriye teslimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Delivery_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Delivery_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `DeliveryConfirmation` | varchar |  | Teslim onayı |
| `Description` | varchar |  | Açıklama |
| `EMail` | varchar |  | E-posta adresi |
| `Lot` | varchar |  | Lot numarası |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `Remote_Addr` | varchar |  | Bağlanılan adres |
| `Remote_Host` | varchar |  | Bağlanılan bilgisayar |
| `SerNo` | varchar |  | Seri numarası |
| `URL` | varchar |  | Web adresi |
| `VersionNo` | varchar |  | Sürüm numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |

## A_Asset_Product

Varlığın ürün bileşenleri

**Birincil anahtar:** `A_Asset_Product_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Product_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `Description` | varchar |  | Açıklama |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## A_Asset_Use

Varlık kullanım kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Use_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Use_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Description` | varchar |  | Açıklama |
| `UseUnits` | numeric | 10 | Kullanılan birim |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |

## A_Asset_Info_Fin

Varlığın finansman bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Info_Fin_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Info_Fin_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Contract_Date` | timestamp |  | Sözleşme tarihi |
| `A_Monthly_Payment` | numeric |  | Aylık ödeme |
| `A_Purchase_Price` | numeric |  | Alış fiyatı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Processed` | char | 1 | İşlendi mi? |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |

## A_Asset_Info_Ins

Varlığın sigorta bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Info_Ins_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Info_Ins_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Ins_Premium` | numeric |  | Sigorta primi |
| `A_Ins_Value` | numeric |  | Sigorta değeri |
| `A_Insurance_Co` | varchar |  | Sigorta şirketi |
| `A_Policy_No` | varchar |  | Poliçe numarası |
| `A_Renewal_Date` | timestamp |  | Yenileme tarihi |
| `Text` | varchar |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |

## A_Asset_Info_Lic

Varlığın ruhsat ve lisans bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Info_Lic_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Info_Lic_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_License_Fee` | numeric |  | Lisans ücreti |
| `A_License_No` | varchar |  | Lisans numarası |
| `A_Renewal_Date` | timestamp |  | Yenileme tarihi |
| `A_State` | varchar |  | Hesap sahibinin bölgesi |
| `Processed` | char | 1 | İşlendi mi? |
| `Text` | varchar |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |

## A_Asset_Info_Oth

Varlığın diğer bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Info_Oth_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Info_Oth_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Text` | varchar |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |

## A_Asset_Info_Tax

Varlığın vergi bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Asset_Info_Tax_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Asset_Info_Tax_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_State` | varchar |  | Hesap sahibinin bölgesi |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |

## A_Depreciation

Amortisman yöntemleri

**Birincil anahtar:** `A_Depreciation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DepreciationType` | varchar |  | Amortisman türü |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |
| `Text` | varchar |  | Açıklama |

## A_Depreciation_Method

Amortisman hesaplama kuralları

**Birincil anahtar:** `A_Depreciation_Method_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Method_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DepreciationType` | varchar |  | Amortisman türü |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |
| `Text` | varchar |  | Açıklama |

## A_Depreciation_Convention

Amortisman başlangıç kuralları

**Birincil anahtar:** `A_Depreciation_Convention_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Convention_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ConventionType` | varchar |  | Amortisman başlangıç kuralı |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |
| `TextMsg` | varchar |  | Mesaj metni |

## A_Depreciation_Build

Amortisman planı oluşturma kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Build_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Build_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `PeriodNo` | numeric | 10 | Dönem numarası |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |

## A_Depreciation_Workfile

Varlığın amortisman durumu

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Workfile_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Workfile_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumulated_Depr` | numeric |  | Birikmiş amortisman |
| `A_Accumulated_Depr_F` | numeric |  | Birikmiş amortisman (mali) |
| `A_Asset_Cost` | numeric |  | Varlık maliyeti |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Asset_Life_Years` | numeric |  | Ömür (yıl) |
| `A_Asset_Remaining` | numeric |  | Kalan tutar |
| `A_Asset_Remaining_F` | numeric |  | Kalan tutar (mali) |
| `A_Current_Period` | numeric | 10 | Güncel dönem |
| `A_FundingMode_ID` | numeric | 10 | Finansman kaynakları kaydı |
| `A_Life_Period` | numeric | 10 | Ömür (dönem) |
| `A_QTY_Current` | numeric |  | Güncel miktar |
| `A_Salvage_Value` | numeric |  | Hurda değeri |
| `A_Tip_Finantare` | varchar |  | Finansman türü |
| `AssetDepreciationDate` | timestamp |  | Son amortisman tarihi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `IsDepreciated` | char | 1 | Amortisman ayrılıyor mu? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `UseLifeMonths` | numeric | 10 | Faydalı ömür (ay) |
| `UseLifeMonths_F` | numeric | 10 | Faydalı ömür, ay (mali) |
| `UseLifeYears` | numeric |  | Faydalı ömür (yıl) |
| `UseLifeYears_F` | numeric |  | Faydalı ömür, yıl (mali) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_FundingMode_ID` | [`A_FundingMode`](#a_fundingmode) | A_FundingMode_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## A_Depreciation_Exp

Amortisman planı satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Exp_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Exp_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Accumulated_Depr` | numeric |  | Birikmiş amortisman |
| `A_Accumulated_Depr_Delta` | numeric |  | Birikmiş amortisman farkı |
| `A_Accumulated_Depr_F` | numeric |  | Birikmiş amortisman (mali) |
| `A_Asset_Addition_ID` | numeric | 10 | Varlık ilavesi |
| `A_Asset_Cost` | numeric |  | Varlık maliyeti |
| `A_Asset_Disposed_ID` | numeric | 10 | Varlık çıkışı |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_Asset_Remaining` | numeric |  | Kalan tutar |
| `A_Asset_Remaining_F` | numeric |  | Kalan tutar (mali) |
| `A_Depreciation_Entry_ID` | numeric | 10 | Amortisman fişi |
| `A_Entry_Type` | varchar |  | Kayıt türü |
| `A_Period` | numeric | 10 | Amortisman dönemi |
| `CR_Account_ID` | numeric | 10 | Alacak hesabı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `DR_Account_ID` | numeric | 10 | Borç hesabı |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `Expense` | numeric |  | Amortisman gideri |
| `Expense_F` | numeric |  | Amortisman gideri (mali) |
| `Help` | varchar |  | Yardım metni |
| `IsDepreciated` | char | 1 | Amortisman ayrılıyor mu? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `UseLifeMonths` | numeric | 10 | Faydalı ömür (ay) |
| `UseLifeMonths_F` | numeric | 10 | Faydalı ömür, ay (mali) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Addition_ID` | [`A_Asset_Addition`](#a_asset_addition) | A_Asset_Addition_ID ile eşleşir |
| `A_Asset_Disposed_ID` | [`A_Asset_Disposed`](#a_asset_disposed) | A_Asset_Disposed_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](#a_asset) | A_Asset_ID ile eşleşir |
| `A_Depreciation_Entry_ID` | [`A_Depreciation_Entry`](#a_depreciation_entry) | A_Depreciation_Entry_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## A_Depreciation_Entry

Amortisman fişleri

**Birincil anahtar:** `A_Depreciation_Entry_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Entry_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Entry_Type` | varchar |  | Kayıt türü |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |

## A_Depreciation_Forecast

Amortisman tahminleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Forecast_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Forecast_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateDoc` | timestamp |  | Belge tarihi |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |

## A_Depreciation_Table_Header

Amortisman oran tabloları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Table_Header_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Table_Header_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Table_Rate_Type` | varchar |  | Tür |
| `Description` | varchar |  | Açıklama |
| `Processed` | char | 1 | İşlendi mi? |

## A_Depreciation_Table_Detail

Amortisman oran tablosunun satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `A_Depreciation_Table_Detail_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_Depreciation_Table_Detail_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Depreciation_Rate` | numeric |  | Oran |
| `A_Period` | numeric | 10 | Amortisman dönemi |
| `A_Table_Rate_Type` | varchar |  | Tür |
| `Processed` | char | 1 | İşlendi mi? |

## A_FundingMode

Finansman kaynakları

**Birincil anahtar:** `A_FundingMode_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_FundingMode_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## A_FundingMode_Acct

Finansman kaynağının hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `A_FundingMode_ID` | numeric | 10 | Finansman kaynakları kaydı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_FundingMode_ID` | [`A_FundingMode`](#a_fundingmode) | A_FundingMode_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
