# Uygulama Sözlüğü ve İş Akışı Modülü

[← Ana sayfa](../README.md) · 46 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`AD_Table`](#ad_table) | Tablo tanımları | 16 |
| [`AD_Column`](#ad_column) | Sütun tanımları | 36 |
| [`AD_Element`](#ad_element) | Alan adı ve açıklama öğeleri | 8 |
| [`AD_Reference`](#ad_reference) | Alan türü ve liste tanımları | 8 |
| [`AD_Ref_List`](#ad_ref_list) | Liste değerleri (kod ve ad) | 8 |
| [`AD_Ref_Table`](#ad_ref_table) | Tabloya bağlı referanslar | 8 |
| [`AD_Val_Rule`](#ad_val_rule) | Dinamik doğrulama kuralları | 6 |
| [`AD_Window`](#ad_window) | Pencereler | 9 |
| [`AD_Tab`](#ad_tab) | Pencere sekmeleri | 20 |
| [`AD_Field`](#ad_field) | Sekmedeki alanlar | 35 |
| [`AD_FieldGroup`](#ad_fieldgroup) | Alan grupları | 3 |
| [`AD_Form`](#ad_form) | Özel formlar | 10 |
| [`AD_InfoWindow`](#ad_infowindow) | Bilgi pencereleri | 17 |
| [`AD_InfoColumn`](#ad_infocolumn) | Bilgi penceresinin sütunları | 23 |
| [`AD_StatusLine`](#ad_statusline) | Durum satırları | 4 |
| [`AD_Menu`](#ad_menu) | Menü | 15 |
| [`AD_Tree`](#ad_tree) | Ağaç yapıları | 5 |
| [`AD_TreeNode`](#ad_treenode) | Ağaç düğümleri | 4 |
| [`AD_TreeNodeBP`](#ad_treenodebp) | Cari ağacının düğümleri | 4 |
| [`AD_TreeNodePR`](#ad_treenodepr) | Ürün ağacı görünümünün düğümleri | 4 |
| [`AD_Message`](#ad_message) | Program mesajları | 5 |
| [`AD_Language`](#ad_language) | Diller | 10 |
| [`AD_EntityType`](#ad_entitytype) | Tanımın ait olduğu modüller | 6 |
| [`AD_Process`](#ad_process) | İşlemler ve raporlar | 17 |
| [`AD_Process_Para`](#ad_process_para) | İşlem parametreleri | 26 |
| [`AD_PInstance`](#ad_pinstance) | İşlem çalıştırma kayıtları | 15 |
| [`AD_PInstance_Para`](#ad_pinstance_para) | Çalıştırmada verilen parametreler | 6 |
| [`AD_PInstance_Log`](#ad_pinstance_log) | Çalıştırmanın sonuç satırları | 9 |
| [`AD_Rule`](#ad_rule) | Betik kuralları | 9 |
| [`AD_Task`](#ad_task) | İşletim sistemi görevleri | 7 |
| [`AD_PrintFormat`](#ad_printformat) | Baskı biçimleri | 15 |
| [`AD_PrintFormatItem`](#ad_printformatitem) | Baskı biçiminin alanları | 17 |
| [`AD_PrintForm`](#ad_printform) | Belgelerin baskı biçimi seçimleri | 4 |
| [`AD_ReportView`](#ad_reportview) | Rapor görünümleri | 7 |
| [`AD_ImpFormat`](#ad_impformat) | İçe aktarma biçimleri | 4 |
| [`AD_ImpFormat_Row`](#ad_impformat_row) | İçe aktarma biçiminin alanları | 11 |
| [`AD_Workflow`](#ad_workflow) | İş akışı ve üretim rotası tanımları | 38 |
| [`AD_WF_Node`](#ad_wf_node) | İş akışı adımları ve rota operasyonları | 44 |
| [`AD_WF_NodeNext`](#ad_wf_nodenext) | Adımlar arası geçişler | 6 |
| [`AD_WF_NextCondition`](#ad_wf_nextcondition) | Geçiş koşulları | 8 |
| [`AD_WF_Process`](#ad_wf_process) | Çalışan iş akışları | 11 |
| [`AD_WF_Activity`](#ad_wf_activity) | İş akışındaki işler (onaylar) | 13 |
| [`AD_WF_ActivityResult`](#ad_wf_activityresult) | İş akışı işinin sonuçları | 6 |
| [`AD_WF_EventAudit`](#ad_wf_eventaudit) | İş akışı olay geçmişi | 15 |
| [`AD_WF_Responsible`](#ad_wf_responsible) | İş akışı sorumluları | 6 |
| [`AD_WorkflowProcessor`](#ad_workflowprocessor) | İş akışı işleyicileri | 8 |

## AD_Table

Tablo tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Table_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Table_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsChangeLog` | char | 1 | Değişiklik günlüğü tutulsun mu? |
| `IsDeleteable` | char | 1 | Kayıtlar silinebilir mi? |
| `IsHighVolume` | char | 1 | Çok kayıtlı mı? |
| `IsView` | char | 1 | Görünüm mü? |
| `LoadSeq` | numeric | 10 | Sıra |
| `Name` | varchar |  | Ad |
| `PO_Window_ID` | numeric | 10 | Alış penceresi |
| `TableName` | varchar |  | Tablo adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |
| `PO_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |

## AD_Column

Sütun tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Column_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Column_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Element_ID` | numeric | 10 | Sistem öğesi |
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `Callout` | varchar |  | Alan değişince çalışan kod |
| `ColumnName` | varchar |  | Sütun adı |
| `ColumnSQL` | varchar |  | Hesaplanan sütunun SQL ifadesi |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `FieldLength` | numeric | 10 | Uzunluk |
| `FormatPattern` | varchar |  | Biçim kalıbı |
| `Help` | varchar |  | Yardım metni |
| `IsAllowCopy` | char | 1 | Kopyalansın mı? |
| `IsAlwaysUpdateable` | char | 1 | Her zaman değiştirilebilir mi? |
| `IsEncrypted` | varchar |  | Şifreli mi? |
| `IsHtml` | char | 1 | HTML mi? |
| `IsIdentifier` | char | 1 | Kaydın görünen adında mı? |
| `IsKey` | char | 1 | Anahtar sütun mu? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `IsParent` | char | 1 | Üst kayda bağlayan sütun mu? |
| `IsSelectionColumn` | char | 1 | Arama ölçütü mü? |
| `IsUpdateable` | char | 1 | Değiştirilebilir mi? |
| `MandatoryLogic` | varchar |  | Zorunluluk kuralı |
| `Name` | varchar |  | Ad |
| `Placeholder` | varchar |  | Alan içi ipucu |
| `ReadOnlyLogic` | varchar |  | Salt okunur kuralı |
| `SeqNo` | numeric | 10 | Sıra |
| `VFormat` | varchar |  | Değer biçimi |
| `ValueMax` | varchar |  | En büyük değer |
| `ValueMin` | varchar |  | En küçük değer |
| `Version` | numeric |  | Sürüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | AD_Element_ID ile eşleşir |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## AD_Element

Alan adı ve açıklama öğeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Element_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Element_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ColumnName` | varchar |  | Sütun adı |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Placeholder` | varchar |  | Alan içi ipucu |
| `PrintName` | varchar |  | Baskıdaki metin |

## AD_Reference

Alan türü ve liste tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Reference_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Reference_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Element_ID` | numeric | 10 | Sistem öğesi |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `VFormat` | varchar |  | Değer biçimi |
| `ValidationType` | varchar |  | Doğrulama türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | AD_Element_ID ile eşleşir |

## AD_Ref_List

Liste değerleri (kod ve ad)

**Birincil anahtar:** `AD_Ref_List_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Ref_List_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |

## AD_Ref_Table

Tabloya bağlı referanslar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Key` | numeric | 10 | Anahtar sütun mu? |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `OrderByClause` | varchar |  | SQL sıralaması |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Key` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |

## AD_Val_Rule

Dinamik doğrulama kuralları

**Birincil anahtar:** `AD_Val_Rule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Val_Rule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Code` | varchar |  | Doğrulama kodu |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |
| `Type` | varchar |  | Tür |

## AD_Window

Pencereler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Window_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Window_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Image_ID` | numeric | 10 | Resim |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsBetaFunctionality` | char | 1 | Deneme aşamasında mı? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | AD_Image_ID ile eşleşir |

## AD_Tab

Pencere sekmeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Tab_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Tab_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AD_Image_ID` | numeric | 10 | Resim |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Description` | varchar |  | Açıklama |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsHighVolume` | varchar |  | Çok kayıtlı mı? (`N` hayır, `Y` evet) |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `MaxQueryRecords` | numeric | 10 | En çok sorgu kaydı |
| `Name` | varchar |  | Ad |
| `OrderByClause` | varchar |  | SQL sıralaması |
| `ReadOnlyLogic` | varchar |  | Salt okunur kuralı |
| `SeqNo` | numeric | 10 | Sıra |
| `TabLevel` | numeric | 10 | Sekme düzeyi |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | AD_Image_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |

## AD_Field

Sekmedeki alanlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Field_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Field_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_FieldGroup_ID` | numeric | 10 | Alan grubu |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Tab_ID` | numeric | 10 | Sekme |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `ColumnSQL` | varchar |  | Hesaplanan sütunun SQL ifadesi |
| `ColumnSpan` | numeric | 10 | Sütun genişliği |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `DisplayLength` | numeric | 10 | Görünen uzunluk |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsAllowCopy` | varchar |  | Kopyalansın mı? (`N` hayır, `Y` evet) |
| `IsAlwaysUpdateable` | varchar |  | Her zaman değiştirilebilir mi? (`N` hayır, `Y` evet) |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsDisplayed` | char | 1 | Gösteriliyor mu? |
| `IsEncrypted` | char | 1 | Şifreli mi? |
| `IsHtml` | varchar |  | HTML mi? (`N` hayır, `Y` evet) |
| `IsMandatory` | varchar |  | Zorunlu mu? (`N` hayır, `Y` evet) |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `IsSameLine` | char | 1 | Aynı satırda mı? |
| `IsSelectionColumn` | varchar |  | Arama ölçütü mü? (`N` hayır, `Y` evet) |
| `IsUpdateable` | varchar |  | Değiştirilebilir mi? (`N` hayır, `Y` evet) |
| `MandatoryLogic` | varchar |  | Zorunluluk kuralı |
| `Name` | varchar |  | Ad |
| `NumLines` | numeric | 10 | Satır sayısı |
| `Placeholder` | varchar |  | Alan içi ipucu |
| `ReadOnlyLogic` | varchar |  | Salt okunur kuralı |
| `SeqNo` | numeric | 10 | Sıra |
| `SortNo` | numeric |  | Sıralama numarası |
| `VFormat` | varchar |  | Değer biçimi |
| `XPosition` | numeric | 10 | Yatay konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_FieldGroup_ID` | [`AD_FieldGroup`](#ad_fieldgroup) | AD_FieldGroup_ID ile eşleşir |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Tab_ID` | [`AD_Tab`](#ad_tab) | AD_Tab_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## AD_FieldGroup

Alan grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_FieldGroup_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_FieldGroup_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |

## AD_Form

Özel formlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Form_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Form_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Classname` | varchar |  | Java sınıfı |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `ImageURL` | varchar |  | Resim adresi |
| `IsBetaFunctionality` | char | 1 | Deneme aşamasında mı? |
| `Name` | varchar |  | Ad |

## AD_InfoWindow

Bilgi pencereleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_InfoWindow_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_InfoWindow_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `FromClause` | varchar |  | SQL kaynağı |
| `Help` | varchar |  | Yardım metni |
| `ImageURL` | varchar |  | Resim adresi |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsValid` | char | 1 | Geçerli mi? |
| `MaxQueryRecords` | numeric | 10 | En çok sorgu kaydı |
| `Name` | varchar |  | Ad |
| `OrderByClause` | varchar |  | SQL sıralaması |
| `PO_Window_ID` | numeric | 10 | Alış penceresi |
| `SeqNo` | numeric | 10 | Sıra |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |
| `PO_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |

## AD_InfoColumn

Bilgi penceresinin sütunları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_InfoColumn_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_InfoColumn_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Element_ID` | numeric | 10 | Sistem öğesi |
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `ColumnName` | varchar |  | Sütun adı |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsDisplayed` | char | 1 | Gösteriliyor mu? |
| `IsIdentifier` | char | 1 | Kaydın görünen adında mı? |
| `IsKey` | char | 1 | Anahtar sütun mu? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `IsRange` | char | 1 | Aralık mı? |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `Name` | varchar |  | Ad |
| `Placeholder` | varchar |  | Alan içi ipucu |
| `SelectClause` | varchar |  | SQL seçimi |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | AD_Element_ID ile eşleşir |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## AD_StatusLine

Durum satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_StatusLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_StatusLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Message_ID` | numeric | 10 | Mesaj |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | AD_Message_ID ile eşleşir |

## AD_Menu

Menü

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Menu_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Menu_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Task_ID` | numeric | 10 | İşletim sistemi görevi |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Action` | varchar |  | İşlem |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsReadOnly` | char | 1 | Salt okunur mu? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](#ad_form) | AD_Form_ID ile eşleşir |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Task_ID` | [`AD_Task`](#ad_task) | AD_Task_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_Tree

Ağaç yapıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Tree_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |

## AD_TreeNode

Ağaç düğümleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Ağaç |
| `Node_ID` | numeric | 10 | Adım |
| `Parent_ID` | numeric | 10 | Üst kayıt |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | AD_Tree_ID ile eşleşir |

## AD_TreeNodeBP

Cari ağacının düğümleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Ağaç |
| `Node_ID` | numeric | 10 | Adım |
| `Parent_ID` | numeric | 10 | Üst kayıt |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | AD_Tree_ID ile eşleşir |

## AD_TreeNodePR

Ürün ağacı görünümünün düğümleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Ağaç |
| `Node_ID` | numeric | 10 | Adım |
| `Parent_ID` | numeric | 10 | Üst kayıt |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | AD_Tree_ID ile eşleşir |

## AD_Message

Program mesajları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Message_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Message_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `MsgTip` | varchar |  | Mesaj ipucu |
| `MsgType` | varchar |  | Mesaj türü |
| `Value` | varchar |  | Arama kodu |

## AD_Language

Diller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Language_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Language_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Language` | varchar |  | Dil |
| `AD_PrintPaper_ID` | numeric | 10 | Kâğıt |
| `CountryCode` | varchar |  | ISO ülke kodu |
| `IsBaseLanguage` | char | 1 | Ana dil mi? |
| `IsDecimalPoint` | char | 1 | Ondalık ayırıcı nokta mı? |
| `IsSystemLanguage` | char | 1 | Sistem dili mi? |
| `LanguageISO` | varchar |  | ISO dil kodu |
| `Name` | varchar |  | Ad |
| `PrintName` | varchar |  | Baskıdaki metin |

## AD_EntityType

Tanımın ait olduğu modüller

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_EntityType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_EntityType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Version` | varchar |  | Sürüm |

## AD_Process

İşlemler ve raporlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Process_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Process_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `AD_ReportView_ID` | numeric | 10 | Rapor görünümü |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Classname` | varchar |  | Java sınıfı |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `FileNamePattern` | varchar |  | Dosya adı kalıbı |
| `Help` | varchar |  | Yardım metni |
| `IsBetaFunctionality` | char | 1 | Deneme aşamasında mı? |
| `IsReport` | char | 1 | Rapor mu? |
| `Name` | varchar |  | Ad |
| `ProcedureName` | varchar |  | Veritabanı yordamı |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](#ad_form) | AD_Form_ID ile eşleşir |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `AD_ReportView_ID` | [`AD_ReportView`](#ad_reportview) | AD_ReportView_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_Process_Para

İşlem parametreleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Process_Para_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Process_Para_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Element_ID` | numeric | 10 | Sistem öğesi |
| `AD_FieldGroup_ID` | numeric | 10 | Alan grubu |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Reference_ID` | numeric | 10 | Referans |
| `AD_Reference_Value_ID` | numeric | 10 | Referans listesi |
| `AD_Val_Rule_ID` | numeric | 10 | Dinamik doğrulama kuralı |
| `ColumnName` | varchar |  | Sütun adı |
| `DefaultValue` | varchar |  | Varsayılan değer kuralı |
| `Description` | varchar |  | Açıklama |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `FieldLength` | numeric | 10 | Uzunluk |
| `Help` | varchar |  | Yardım metni |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsEncrypted` | char | 1 | Şifreli mi? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `IsRange` | char | 1 | Aralık mı? |
| `MandatoryLogic` | varchar |  | Zorunluluk kuralı |
| `Name` | varchar |  | Ad |
| `Placeholder` | varchar |  | Alan içi ipucu |
| `ReadOnlyLogic` | varchar |  | Salt okunur kuralı |
| `SeqNo` | numeric | 10 | Sıra |
| `VFormat` | varchar |  | Değer biçimi |
| `ValueMax` | varchar |  | En büyük değer |
| `ValueMin` | varchar |  | En küçük değer |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | AD_Element_ID ile eşleşir |
| `AD_FieldGroup_ID` | [`AD_FieldGroup`](#ad_fieldgroup) | AD_FieldGroup_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | AD_Reference_ID ile eşleşir |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | AD_Val_Rule_ID ile eşleşir |

## AD_PInstance

İşlem çalıştırma kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_PInstance_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Language_ID` | numeric | 10 | Diller kaydı |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Session_ID` | numeric | 10 | Oturum |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `ErrorMsg` | varchar |  | Hata mesajı |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `JsonData` | varchar |  | JSON verisi |
| `Name` | varchar |  | Ad |
| `NotificationType` | varchar |  | Bildirim türü |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `ReportType` | varchar |  | Rapor türü |
| `Result` | numeric | 10 | Sonuç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Language_ID` | [`AD_Language`](#ad_language) | AD_Language_ID ile eşleşir |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Session_ID` | [`AD_Session`](17-sistem.md#ad_session) | AD_Session_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## AD_PInstance_Para

Çalıştırmada verilen parametreler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | İşlem çalıştırma kaydı |
| `Info` | varchar |  | Bilgi |
| `P_Date` | timestamp |  | Tarih parametresi |
| `P_Number` | numeric |  | Sayı parametresi |
| `ParameterName` | varchar |  | Parametre adı |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PInstance_ID` | [`AD_PInstance`](#ad_pinstance) | AD_PInstance_ID ile eşleşir |

## AD_PInstance_Log

Çalıştırmanın sonuç satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | İşlem çalıştırma kaydı |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `JsonData` | varchar |  | JSON verisi |
| `Log_ID` | numeric | 10 | Günlük kaydı |
| `PInstanceLogType` | varchar |  | Günlük türü |
| `P_Date` | timestamp |  | Tarih parametresi |
| `P_Msg` | varchar |  | İşlem mesajı |
| `P_Number` | numeric |  | Sayı parametresi |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PInstance_ID` | [`AD_PInstance`](#ad_pinstance) | AD_PInstance_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |

## AD_Rule

Betik kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Rule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Rule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `EventType` | varchar |  | Olay türü |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Script` | varchar |  | Betik |
| `Value` | varchar |  | Arama kodu |

## AD_Task

İşletim sistemi görevleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Task_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Task_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## AD_PrintFormat

Baskı biçimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_PrintFormat_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PrintFormat_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `AD_PrintFont_ID` | numeric | 10 | Yazı tipi |
| `AD_PrintPaper_ID` | numeric | 10 | Kâğıt |
| `AD_ReportView_ID` | numeric | 10 | Rapor görünümü |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `Description` | varchar |  | Açıklama |
| `FileNamePattern` | varchar |  | Dosya adı kalıbı |
| `FooterMargin` | numeric | 10 | Alt boşluk |
| `HeaderMargin` | numeric | 10 | Üst boşluk |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsForm` | char | 1 | Form |
| `Name` | varchar |  | Ad |
| `PrinterName` | varchar |  | Yazıcı adı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_ReportView_ID` | [`AD_ReportView`](#ad_reportview) | AD_ReportView_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |

## AD_PrintFormatItem

Baskı biçiminin alanları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_PrintFormatItem_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PrintFormatItem_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `AD_PrintFont_ID` | numeric | 10 | Yazı tipi |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `DisplayLogic` | varchar |  | Görüntüleme kuralı |
| `FormatPattern` | varchar |  | Biçim kalıbı |
| `ImageURL` | varchar |  | Resim adresi |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `Name` | varchar |  | Ad |
| `PrintName` | varchar |  | Baskıdaki metin |
| `Script` | varchar |  | Betik |
| `SeqNo` | numeric | 10 | Sıra |
| `SortNo` | numeric | 10 | Sıralama numarası |
| `XPosition` | numeric | 10 | Yatay konum |
| `YPosition` | numeric | 10 | Dikey konum |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | AD_PrintFormat_ID ile eşleşir |

## AD_PrintForm

Belgelerin baskı biçimi seçimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_PrintForm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_PrintForm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Invoice_PrintFormat_ID` | numeric | 10 | Fatura baskı biçimi |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Invoice_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | AD_PrintFormat_ID ile eşleşir |

## AD_ReportView

Rapor görünümleri

**Birincil anahtar:** `AD_ReportView_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_ReportView_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |
| `OrderByClause` | varchar |  | SQL sıralaması |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |

## AD_ImpFormat

İçe aktarma biçimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_ImpFormat_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_ImpFormat_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |

## AD_ImpFormat_Row

İçe aktarma biçiminin alanları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_ImpFormat_Row_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_ImpFormat_Row_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_ImpFormat_ID` | numeric | 10 | İçe aktarma biçimi |
| `Callout` | varchar |  | Alan değişince çalışan kod |
| `ConstantValue` | varchar |  | Sabit değer |
| `DataType` | varchar |  | Veri türü |
| `DecimalPoint` | varchar |  | Ondalık ayırıcı nokta mı? |
| `Name` | varchar |  | Ad |
| `Script` | varchar |  | Betik |
| `SeqNo` | numeric | 10 | Sıra |
| `StartNo` | numeric | 10 | Başlangıç numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_ImpFormat_ID` | [`AD_ImpFormat`](#ad_impformat) | AD_ImpFormat_ID ile eşleşir |

## AD_Workflow

İş akışı ve üretim rotası tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_Workflow_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_Workflow_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_WorkflowProcessor_ID` | numeric | 10 | İş akışı işleyicisi |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Author` | varchar |  | Yazan |
| `Cost` | numeric |  | Maliyet |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `Duration` | numeric | 10 | Süre |
| `DurationUnit` | varchar |  | Süre birimi |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsBetaFunctionality` | char | 1 | Deneme aşamasında mı? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsValid` | char | 1 | Geçerli mi? |
| `Limit` | numeric | 10 | Süre sınırı |
| `MovingTime` | numeric | 10 | Taşıma süresi |
| `Name` | varchar |  | Ad |
| `OverlapUnits` | numeric |  | Örtüşen birim |
| `Priority` | numeric | 10 | Öncelik |
| `ProcessType` | varchar |  | Üretim türü |
| `PublishStatus` | varchar |  | Yayın durumu (`R` yayımlandı, `T` deneme, `U` düzenleniyor, `V` iptal et) |
| `QtyBatchSize` | numeric |  | Parti büyüklüğü |
| `QueuingTime` | numeric | 10 | Kuyruk süresi |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SetupTime` | numeric | 10 | Hazırlık süresi |
| `UnitsCycles` | numeric |  | Çevrim başına birim |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |
| `Version` | numeric | 10 | Sürüm |
| `WaitingTime` | numeric | 10 | Bekleme süresi |
| `WorkflowType` | varchar |  | İş akışı türü |
| `WorkingTime` | numeric | 10 | Çalışma süresi |
| `Yield` | numeric | 10 | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_WorkflowProcessor_ID` | [`AD_WorkflowProcessor`](#ad_workflowprocessor) | AD_WorkflowProcessor_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | S_Resource_ID ile eşleşir |

## AD_WF_Node

İş akışı adımları ve rota operasyonları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WF_Node_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_Node_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_CtxHelp_ID` | numeric | 10 | Yardım konusu |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_Image_ID` | numeric | 10 | Resim |
| `AD_InfoWindow_ID` | numeric | 10 | Bilgi penceresi |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Task_ID` | numeric | 10 | İşletim sistemi görevi |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Action` | varchar |  | İşlem |
| `AttributeName` | varchar |  | Özellik adı |
| `AttributeValue` | varchar |  | Özellik değeri |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Cost` | numeric |  | Maliyet |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `Duration` | numeric | 10 | Süre |
| `EMail` | varchar |  | E-posta adresi |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsMilestone` | char | 1 | Kilometre taşı mı? |
| `IsSubcontracting` | char | 1 | Fason mu? |
| `Limit` | numeric | 10 | Süre sınırı |
| `MovingTime` | numeric | 10 | Taşıma süresi |
| `Name` | varchar |  | Ad |
| `OverlapUnits` | numeric | 10 | Örtüşen birim |
| `Priority` | numeric | 10 | Öncelik |
| `QueuingTime` | numeric | 10 | Kuyruk süresi |
| `R_MailText_ID` | numeric | 10 | E-posta şablonu |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SetupTime` | numeric | 10 | Hazırlık süresi |
| `UnitsCycles` | numeric |  | Çevrim başına birim |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |
| `WaitingTime` | numeric | 10 | Bekleme süresi |
| `Workflow_ID` | numeric | 10 | İş akışı |
| `WorkingTime` | numeric | 10 | Çalışma süresi |
| `XPosition` | numeric | 10 | Yatay konum |
| `YPosition` | numeric | 10 | Dikey konum |
| `Yield` | numeric | 10 | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Form_ID` | [`AD_Form`](#ad_form) | AD_Form_ID ile eşleşir |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | AD_Image_ID ile eşleşir |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | AD_InfoWindow_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Task_ID` | [`AD_Task`](#ad_task) | AD_Task_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | AD_Window_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | R_MailText_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | S_Resource_ID ile eşleşir |
| `Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_WF_NodeNext

Adımlar arası geçişler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WF_NodeNext_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_NodeNext_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_WF_Next_ID` | numeric | 10 | Sonraki adım |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_WF_Next_ID` | [`AD_WF_Node`](#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | AD_WF_Node_ID ile eşleşir |

## AD_WF_NextCondition

Geçiş koşulları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WF_NextCondition_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_NextCondition_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_WF_NodeNext_ID` | numeric | 10 | Adımlar arası geçişler kaydı |
| `AndOr` | varchar |  | Ve veya veya bağlacı |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Operation` | varchar |  | İşleç |
| `SeqNo` | numeric | 10 | Sıra |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | AD_Column_ID ile eşleşir |
| `AD_WF_NodeNext_ID` | [`AD_WF_NodeNext`](#ad_wf_nodenext) | AD_WF_NodeNext_ID ile eşleşir |

## AD_WF_Process

Çalışan iş akışları

**Birincil anahtar:** `AD_WF_Process_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_Process_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Message_ID` | numeric | 10 | Mesaj |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Priority` | numeric | 10 | Öncelik |
| `Processed` | char | 1 | İşlendi mi? |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `TextMsg` | varchar |  | Mesaj metni |
| `WFState` | varchar |  | İş akışı durumu (`CA` durduruldu, `CC` tamamlandı, `CT` sonlandırıldı, `ON` başlamadı, `OR` çalışıyor, `OS` askıda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | AD_Message_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_WF_Activity

İş akışındaki işler (onaylar)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WF_Activity_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_Activity_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Message_ID` | numeric | 10 | Mesaj |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `AD_WF_Process_ID` | numeric | 10 | Çalışan iş akışı |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Priority` | numeric | 10 | Öncelik |
| `Processed` | char | 1 | İşlendi mi? |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `TextMsg` | varchar |  | Mesaj metni |
| `WFState` | varchar |  | İş akışı durumu (`CA` durduruldu, `CC` tamamlandı, `CT` sonlandırıldı, `ON` başlamadı, `OR` çalışıyor, `OS` askıda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | AD_Message_ID ile eşleşir |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Process_ID` | [`AD_WF_Process`](#ad_wf_process) | AD_WF_Process_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | AD_Workflow_ID ile eşleşir |

## AD_WF_ActivityResult

İş akışı işinin sonuçları

**Birincil anahtar:** `AD_WF_ActivityResult_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_ActivityResult_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_WF_Activity_ID` | numeric | 10 | İş akışı adımı |
| `AttributeName` | varchar |  | Özellik adı |
| `AttributeValue` | varchar |  | Özellik değeri |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_WF_Activity_ID` | [`AD_WF_Activity`](#ad_wf_activity) | AD_WF_Activity_ID ile eşleşir |

## AD_WF_EventAudit

İş akışı olay geçmişi

**Birincil anahtar:** `AD_WF_EventAudit_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_EventAudit_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `AD_WF_Process_ID` | numeric | 10 | Çalışan iş akışı |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AttributeName` | varchar |  | Özellik adı |
| `Description` | varchar |  | Açıklama |
| `ElapsedTimeMS` | numeric |  | Geçen süre (milisaniye) |
| `EventType` | varchar |  | Olay türü |
| `NewValue` | varchar |  | Yeni değer |
| `OldValue` | varchar |  | Eski değer |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `TextMsg` | varchar |  | Mesaj metni |
| `WFState` | varchar |  | İş akışı durumu (`CA` durduruldu, `CC` tamamlandı, `CT` sonlandırıldı, `ON` başlamadı, `OR` çalışıyor, `OS` askıda) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | AD_Table_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Process_ID` | [`AD_WF_Process`](#ad_wf_process) | AD_WF_Process_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |

## AD_WF_Responsible

İş akışı sorumluları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WF_Responsible_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WF_Responsible_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## AD_WorkflowProcessor

İş akışı işleyicileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `AD_WorkflowProcessor_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_WorkflowProcessor_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Schedule_ID` | numeric | 10 | Zaman çizelgesi |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `DateNextRun` | timestamp |  | Sonraki çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `KeepLogDays` | numeric | 10 | Günlüğün saklanacağı gün |
| `Name` | varchar |  | Ad |
| `Supervisor_ID` | numeric | 10 | Yönetici |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Schedule_ID` | [`AD_Schedule`](17-sistem.md#ad_schedule) | AD_Schedule_ID ile eşleşir |
| `Supervisor_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
