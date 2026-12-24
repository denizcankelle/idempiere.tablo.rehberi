# Finansal Rapor ve Hedef Modülü

[← Ana sayfa](../README.md) · 20 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`PA_Report`](#pa_report) | Finansal raporlar | 9 |
| [`PA_ReportLineSet`](#pa_reportlineset) | Rapor satır setleri | 3 |
| [`PA_ReportLine`](#pa_reportline) | Rapor satırları | 15 |
| [`PA_ReportColumnSet`](#pa_reportcolumnset) | Rapor sütun setleri | 3 |
| [`PA_ReportColumn`](#pa_reportcolumn) | Rapor sütunları | 33 |
| [`PA_ReportSource`](#pa_reportsource) | Rapor satırının hesapları | 16 |
| [`PA_ReportCube`](#pa_reportcube) | Rapor küpleri | 5 |
| [`PA_Hierarchy`](#pa_hierarchy) | Raporlama hiyerarşileri | 12 |
| [`PA_Goal`](#pa_goal) | Performans hedefleri | 15 |
| [`PA_GoalRestriction`](#pa_goalrestriction) | Hedefin kısıtları | 9 |
| [`PA_Measure`](#pa_measure) | Performans ölçüleri | 12 |
| [`PA_MeasureCalc`](#pa_measurecalc) | Ölçü hesaplamaları | 9 |
| [`PA_Achievement`](#pa_achievement) | Başarı kayıtları | 8 |
| [`PA_Benchmark`](#pa_benchmark) | Karşılaştırma ölçütleri | 5 |
| [`PA_BenchmarkData`](#pa_benchmarkdata) | Karşılaştırma ölçütü değerleri | 6 |
| [`PA_Ratio`](#pa_ratio) | Mali oranlar | 5 |
| [`PA_RatioElement`](#pa_ratioelement) | Mali oranın öğeleri | 11 |
| [`PA_SLA_Criteria`](#pa_sla_criteria) | Hizmet düzeyi ölçütleri | 6 |
| [`PA_SLA_Goal`](#pa_sla_goal) | Hizmet düzeyi hedefleri | 12 |
| [`PA_SLA_Measure`](#pa_sla_measure) | Hizmet düzeyi ölçümleri | 8 |

## PA_Report

Finansal raporlar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_Report_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Report_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `PA_ReportColumnSet_ID` | numeric | 10 | Rapor sütun seti |
| `PA_ReportCube_ID` | numeric | 10 | Rapor küpü |
| `PA_ReportLineSet_ID` | numeric | 10 | Rapor satır seti |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |
| `PA_ReportColumnSet_ID` | [`PA_ReportColumnSet`](#pa_reportcolumnset) | PA_ReportColumnSet_ID ile eşleşir |
| `PA_ReportCube_ID` | [`PA_ReportCube`](#pa_reportcube) | PA_ReportCube_ID ile eşleşir |
| `PA_ReportLineSet_ID` | [`PA_ReportLineSet`](#pa_reportlineset) | PA_ReportLineSet_ID ile eşleşir |

## PA_ReportLineSet

Rapor satır setleri

**Birincil anahtar:** `PA_ReportLineSet_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportLineSet_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## PA_ReportLine

Rapor satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_ReportLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CalculationType` | varchar |  | Hesaplama |
| `Description` | varchar |  | Açıklama |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `Multiplier` | numeric |  | Çarpan |
| `Name` | varchar |  | Ad |
| `Oper_1_ID` | numeric | 10 | İşlenen 1 |
| `Oper_2_ID` | numeric | 10 | İşlenen 2 |
| `PAAmountType` | varchar |  | Tutar türü (`B` bakiye (beklenen yönle), `C` yalnızca alacak, `D` yalnızca borç, `Q` miktar (beklenen yönle), `R` miktar (kayıt yönüyle), `S` bakiye (kayıt yönüyle)) |
| `PAPeriodType` | varchar |  | Dönem türü (`N` doğal, `P` dönem, `T` toplam, `Y` yıl) |
| `PA_ReportLineSet_ID` | numeric | 10 | Rapor satır seti |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `RoundFactor` | numeric | 10 | Yuvarlama katsayısı |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `GL_Budget_ID` | [`GL_Budget`](09-muhasebe.md#gl_budget) | GL_Budget_ID ile eşleşir |
| `PA_ReportLineSet_ID` | [`PA_ReportLineSet`](#pa_reportlineset) | PA_ReportLineSet_ID ile eşleşir |

## PA_ReportColumnSet

Rapor sütun setleri

**Birincil anahtar:** `PA_ReportColumnSet_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportColumnSet_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## PA_ReportColumn

Rapor sütunları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_ReportColumn_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportColumn_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `CalculationType` | varchar |  | Hesaplama |
| `ColumnType` | varchar |  | Sütun türü |
| `CurrencyType` | varchar |  | Kur türü |
| `Description` | varchar |  | Açıklama |
| `ElementType` | varchar |  | Tür |
| `Factor` | varchar |  | Çarpan |
| `FormatPattern` | varchar |  | Biçim kalıbı |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Multiplier` | numeric |  | Çarpan |
| `Name` | varchar |  | Ad |
| `Oper_1_ID` | numeric | 10 | İşlenen 1 |
| `Oper_2_ID` | numeric | 10 | İşlenen 2 |
| `Org_ID` | numeric | 10 | Organizasyon |
| `PAAmountType` | varchar |  | Tutar türü (`B` bakiye (beklenen yönle), `C` yalnızca alacak, `D` yalnızca borç, `Q` miktar (beklenen yönle), `R` miktar (kayıt yönüyle), `S` bakiye (kayıt yönüyle)) |
| `PAPeriodType` | varchar |  | Dönem türü (`N` doğal, `P` dönem, `T` toplam, `Y` yıl) |
| `PA_ReportColumnSet_ID` | numeric | 10 | Rapor sütun seti |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `RoundFactor` | numeric | 10 | Yuvarlama katsayısı |
| `SeqNo` | numeric | 10 | Sıra |
| `UserElement1_ID` | numeric | 10 | Kullanıcı alanı 1 |
| `UserElement2_ID` | numeric | 10 | Kullanıcı alanı 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_ElementValue_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `GL_Budget_ID` | [`GL_Budget`](09-muhasebe.md#gl_budget) | GL_Budget_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PA_ReportColumnSet_ID` | [`PA_ReportColumnSet`](#pa_reportcolumnset) | PA_ReportColumnSet_ID ile eşleşir |

## PA_ReportSource

Rapor satırının hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_ReportSource_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportSource_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `Description` | varchar |  | Açıklama |
| `ElementType` | varchar |  | Tür |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Org_ID` | numeric | 10 | Organizasyon |
| `PA_ReportLine_ID` | numeric | 10 | Rapor satırı |
| `UserElement1_ID` | numeric | 10 | Kullanıcı alanı 1 |
| `UserElement2_ID` | numeric | 10 | Kullanıcı alanı 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_ElementValue_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PA_ReportLine_ID` | [`PA_ReportLine`](#pa_reportline) | PA_ReportLine_ID ile eşleşir |

## PA_ReportCube

Rapor küpleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_ReportCube_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_ReportCube_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `Description` | varchar |  | Açıklama |
| `LastRecalculated` | timestamp |  | Son hesaplama |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |

## PA_Hierarchy

Raporlama hiyerarşileri

**Birincil anahtar:** `PA_Hierarchy_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Hierarchy_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Tree_Account_ID` | numeric | 10 | Hesap ağacı |
| `AD_Tree_Activity_ID` | numeric | 10 | Faaliyet ağacı |
| `AD_Tree_BPartner_ID` | numeric | 10 | Cari ağacı |
| `AD_Tree_Campaign_ID` | numeric | 10 | Kampanya ağacı |
| `AD_Tree_Org_ID` | numeric | 10 | Organizasyon ağacı |
| `AD_Tree_Product_ID` | numeric | 10 | Ürün ağacı görünümü |
| `AD_Tree_Project_ID` | numeric | 10 | Proje ağacı |
| `AD_Tree_SalesRegion_ID` | numeric | 10 | Satış bölgesi ağacı |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_Account_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Activity_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_BPartner_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Campaign_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Product_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_Project_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |
| `AD_Tree_SalesRegion_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |

## PA_Goal

Performans hedefleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_Goal_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Goal_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Role_ID` | numeric | 10 | Rol |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `DateFrom` | timestamp |  | Tarihten |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `DateTo` | timestamp |  | Tarihe |
| `Description` | varchar |  | Açıklama |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `MeasureActual` | numeric |  | Gerçekleşen |
| `MeasureTarget` | numeric |  | Hedef |
| `Name` | varchar |  | Ad |
| `Note` | varchar |  | Not |
| `PA_Measure_ID` | numeric | 10 | Ölçü |
| `RelativeWeight` | numeric |  | Göreli ağırlık |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | AD_Role_ID ile eşleşir |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `PA_Measure_ID` | [`PA_Measure`](#pa_measure) | PA_Measure_ID ile eşleşir |

## PA_GoalRestriction

Hedefin kısıtları

**Birincil anahtar:** `PA_GoalRestriction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_GoalRestriction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BP_Group_ID` | numeric | 10 | Cari grubu |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `GoalRestrictionType` | varchar |  | Kısıt türü |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `Org_ID` | numeric | 10 | Organizasyon |
| `PA_Goal_ID` | numeric | 10 | Hedef |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | C_BP_Group_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PA_Goal_ID` | [`PA_Goal`](#pa_goal) | PA_Goal_ID ile eşleşir |

## PA_Measure

Performans ölçüleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_Measure_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Measure_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ProjectType_ID` | numeric | 10 | Proje türü |
| `Description` | varchar |  | Açıklama |
| `ManualNote` | varchar |  | Not |
| `MeasureDataType` | varchar |  | Ölçü veri türü |
| `MeasureType` | varchar |  | Ölçü türü |
| `Name` | varchar |  | Ad |
| `PA_Benchmark_ID` | numeric | 10 | Karşılaştırma ölçütü |
| `PA_Hierarchy_ID` | numeric | 10 | Raporlama hiyerarşisi |
| `PA_MeasureCalc_ID` | numeric | 10 | Ölçü hesaplaması |
| `PA_Ratio_ID` | numeric | 10 | Oran |
| `R_RequestType_ID` | numeric | 10 | Talep türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ProjectType_ID` | [`C_ProjectType`](13-proje.md#c_projecttype) | C_ProjectType_ID ile eşleşir |
| `PA_Benchmark_ID` | [`PA_Benchmark`](#pa_benchmark) | PA_Benchmark_ID ile eşleşir |
| `PA_Hierarchy_ID` | [`PA_Hierarchy`](#pa_hierarchy) | PA_Hierarchy_ID ile eşleşir |
| `PA_MeasureCalc_ID` | [`PA_MeasureCalc`](#pa_measurecalc) | PA_MeasureCalc_ID ile eşleşir |
| `PA_Ratio_ID` | [`PA_Ratio`](#pa_ratio) | PA_Ratio_ID ile eşleşir |
| `R_RequestType_ID` | [`R_RequestType`](14-talep.md#r_requesttype) | R_RequestType_ID ile eşleşir |

## PA_MeasureCalc

Ölçü hesaplamaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_MeasureCalc_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_MeasureCalc_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `DateColumn` | varchar |  | Tarih sütunu |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Name` | varchar |  | Ad |
| `OrgColumn` | varchar |  | Organizasyon sütunu |
| `SelectClause` | varchar |  | SQL seçimi |
| `WhereClause` | varchar |  | SQL koşulu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |

## PA_Achievement

Başarı kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_Achievement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Achievement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `IsAchieved` | char | 1 | Başarıldı mı? |
| `Name` | varchar |  | Ad |
| `Note` | varchar |  | Not |
| `PA_Measure_ID` | numeric | 10 | Ölçü |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PA_Measure_ID` | [`PA_Measure`](#pa_measure) | PA_Measure_ID ile eşleşir |

## PA_Benchmark

Karşılaştırma ölçütleri

**Birincil anahtar:** `PA_Benchmark_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Benchmark_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AccumulationType` | varchar |  | Biriktirme türü (`A` ortalama, `S` toplam) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## PA_BenchmarkData

Karşılaştırma ölçütü değerleri

**Birincil anahtar:** `PA_BenchmarkData_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_BenchmarkData_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BenchmarkDate` | timestamp |  | Tarih |
| `BenchmarkValue` | numeric |  | Değer |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `PA_Benchmark_ID` | numeric | 10 | Karşılaştırma ölçütü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `PA_Benchmark_ID` | [`PA_Benchmark`](#pa_benchmark) | PA_Benchmark_ID ile eşleşir |

## PA_Ratio

Mali oranlar

**Birincil anahtar:** `PA_Ratio_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_Ratio_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## PA_RatioElement

Mali oranın öğeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PA_RatioElement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_RatioElement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Account_ID` | numeric | 10 | Hesap |
| `ConstantValue` | numeric |  | Sabit değer |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `PA_MeasureCalc_ID` | numeric | 10 | Ölçü hesaplaması |
| `PA_Ratio_ID` | numeric | 10 | Oran |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `RatioElementType` | varchar |  | Boyut türü |
| `RatioOperand` | varchar |  | İşlenen (`D` bölme, `M` çarpma, `N` çıkarma, `P` toplama) |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `PA_MeasureCalc_ID` | [`PA_MeasureCalc`](#pa_measurecalc) | PA_MeasureCalc_ID ile eşleşir |
| `PA_Ratio_ID` | [`PA_Ratio`](#pa_ratio) | PA_Ratio_ID ile eşleşir |

## PA_SLA_Criteria

Hizmet düzeyi ölçütleri

**Birincil anahtar:** `PA_SLA_Criteria_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_SLA_Criteria_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Classname` | varchar |  | Java sınıfı |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsManual` | char | 1 | Elle mi girildi? |
| `Name` | varchar |  | Ad |

## PA_SLA_Goal

Hizmet düzeyi hedefleri

**Birincil anahtar:** `PA_SLA_Goal_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_SLA_Goal_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `MeasureActual` | numeric |  | Gerçekleşen |
| `MeasureTarget` | numeric |  | Hedef |
| `Name` | varchar |  | Ad |
| `PA_SLA_Criteria_ID` | numeric | 10 | Hizmet düzeyi ölçütleri kaydı |
| `Processed` | char | 1 | İşlendi mi? |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `PA_SLA_Criteria_ID` | [`PA_SLA_Criteria`](#pa_sla_criteria) | PA_SLA_Criteria_ID ile eşleşir |

## PA_SLA_Measure

Hizmet düzeyi ölçümleri

**Birincil anahtar:** `PA_SLA_Measure_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PA_SLA_Measure_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `MeasureActual` | numeric |  | Gerçekleşen |
| `PA_SLA_Goal_ID` | numeric | 10 | Hizmet düzeyi hedefleri kaydı |
| `Processed` | char | 1 | İşlendi mi? |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `PA_SLA_Goal_ID` | [`PA_SLA_Goal`](#pa_sla_goal) | PA_SLA_Goal_ID ile eşleşir |
