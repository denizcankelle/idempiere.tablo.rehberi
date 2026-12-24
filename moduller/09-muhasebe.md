# Muhasebe Modülü

[← Ana sayfa](../README.md) · 42 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Fact_Acct`](#fact_acct) | Muhasebe kayıtları (yevmiye satırları) | 44 |
| [`Fact_Acct_Summary`](#fact_acct_summary) | Muhasebe kayıtlarının özetleri | 33 |
| [`Fact_Reconciliation`](#fact_reconciliation) | Hesap mutabakat eşleştirmeleri | 7 |
| [`C_ElementValue`](#c_elementvalue) | Hesap planı hesapları | 19 |
| [`C_Element`](#c_element) | Hesap planları | 8 |
| [`C_ValidCombination`](#c_validcombination) | Geçerli hesap birleşimleri | 21 |
| [`C_SubAcct`](#c_subacct) | Alt hesaplar | 6 |
| [`C_AcctSchema`](#c_acctschema) | Muhasebe şemaları | 21 |
| [`C_AcctSchema_Element`](#c_acctschema_element) | Muhasebe şemasının boyutları | 25 |
| [`C_AcctSchema_GL`](#c_acctschema_gl) | Muhasebe şemasının genel hesapları | 6 |
| [`C_AcctSchema_Default`](#c_acctschema_default) | Muhasebe şemasının varsayılan hesapları | 47 |
| [`C_AcctProcessor`](#c_acctprocessor) | Muhasebeleştirme işleyicileri | 10 |
| [`C_AcctProcessorLog`](#c_acctprocessorlog) | Muhasebeleştirme günlüğü | 8 |
| [`GL_Journal`](#gl_journal) | Yevmiye fişleri | 27 |
| [`GL_JournalLine`](#gl_journalline) | Yevmiye fişi satırları | 41 |
| [`GL_JournalBatch`](#gl_journalbatch) | Yevmiye fişi grupları | 19 |
| [`GL_JournalGenerator`](#gl_journalgenerator) | Yevmiye fişi üreticiler | 8 |
| [`GL_JournalGeneratorLine`](#gl_journalgeneratorline) | Fiş üreticinin satırları | 8 |
| [`GL_JournalGeneratorSource`](#gl_journalgeneratorsource) | Fiş üreticinin kaynak hesapları | 7 |
| [`GL_Category`](#gl_category) | Muhasebe kategorileri | 7 |
| [`GL_Budget`](#gl_budget) | Bütçeler | 5 |
| [`GL_BudgetControl`](#gl_budgetcontrol) | Bütçe kontrolleri | 6 |
| [`GL_Fund`](#gl_fund) | Fonlar | 8 |
| [`GL_FundRestriction`](#gl_fundrestriction) | Fon kısıtları | 5 |
| [`GL_Distribution`](#gl_distribution) | Hesap dağıtım kuralları | 32 |
| [`GL_DistributionLine`](#gl_distributionline) | Hesap dağıtımının satırları | 25 |
| [`C_Calendar`](#c_calendar) | Mali takvimler | 3 |
| [`C_Year`](#c_year) | Mali yıllar | 4 |
| [`C_Period`](#c_period) | Mali dönemler | 7 |
| [`C_PeriodControl`](#c_periodcontrol) | Belge türüne göre dönem açma ve kapama | 5 |
| [`C_NonBusinessDay`](#c_nonbusinessday) | Tatil günleri | 5 |
| [`C_Activity`](#c_activity) | Faaliyet (masraf) merkezleri | 6 |
| [`C_CostCenter`](#c_costcenter) | Maliyet merkezleri | 3 |
| [`C_Department`](#c_department) | Departmanlar | 3 |
| [`C_Currency`](#c_currency) | Para birimleri | 6 |
| [`C_Currency_Acct`](#c_currency_acct) | Kur farkı hesapları | 2 |
| [`C_Conversion_Rate`](#c_conversion_rate) | Döviz kurları | 8 |
| [`C_ConversionType`](#c_conversiontype) | Kur türleri | 5 |
| [`C_DocType`](#c_doctype) | Belge tipleri | 27 |
| [`C_DocTypeCounter`](#c_doctypecounter) | Karşı belge kuralları | 7 |
| [`C_DocBaseGroup`](#c_docbasegroup) | Temel belge türü grupları | 4 |
| [`C_DocBaseGroupLine`](#c_docbasegroupline) | Grubun temel belge türleri | 3 |

## Fact_Acct

Muhasebe kayıtları (yevmiye satırları)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `Fact_Acct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Fact_Acct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Account_ID` | numeric | 10 | Hesap |
| `AmtAcctCr` | numeric |  | Alacak (muhasebe para birimi) |
| `AmtAcctDr` | numeric |  | Borç (muhasebe para birimi) |
| `AmtSourceCr` | numeric |  | Alacak (belge para birimi) |
| `AmtSourceDr` | numeric |  | Borç (belge para birimi) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Period_ID` | numeric | 10 | Dönem |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `C_SubAcct_ID` | numeric | 10 | Alt hesap |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Qty` | numeric |  | Miktar |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `UserElement1_ID` | numeric | 10 | Kullanıcı alanı 1 |
| `UserElement2_ID` | numeric | 10 | Kullanıcı alanı 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | C_SubAcct_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | GL_Budget_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## Fact_Acct_Summary

Muhasebe kayıtlarının özetleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Account_ID` | numeric | 10 | Hesap |
| `AmtAcctCr` | numeric |  | Alacak (muhasebe para birimi) |
| `AmtAcctDr` | numeric |  | Borç (muhasebe para birimi) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Period_ID` | numeric | 10 | Dönem |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `C_SubAcct_ID` | numeric | 10 | Alt hesap |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `PA_ReportCube_ID` | numeric | 10 | Rapor küpü |
| `PostingType` | char | 1 | Kayıt türü |
| `Qty` | numeric |  | Miktar |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `UserElement1_ID` | numeric | 10 | Kullanıcı alanı 1 |
| `UserElement2_ID` | numeric | 10 | Kullanıcı alanı 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | C_SubAcct_ID ile eşleşir |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | GL_Budget_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PA_ReportCube_ID` | [`PA_ReportCube`](16-rapor.md#pa_reportcube) | PA_ReportCube_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## Fact_Reconciliation

Hesap mutabakat eşleştirmeleri

**Birincil anahtar:** `Fact_Reconciliation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Fact_Reconciliation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Account_ID` | numeric | 10 | Hesap |
| `AmtAcct` | numeric |  | Muhasebe tutarı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Fact_Acct_ID` | numeric | 10 | Muhasebe kaydı |
| `MatchCode` | varchar |  | Eşleştirme kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `Fact_Acct_ID` | [`Fact_Acct`](#fact_acct) | Fact_Acct_ID ile eşleşir |

## C_ElementValue

Hesap planı hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_ElementValue_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ElementValue_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AccountSign` | varchar |  | Hesabın bakiye yönü (`C` alacak, `D` borç, `N` doğal) |
| `AccountType` | varchar |  | Hesap türü (`A` varlık, `E` gider, `L` yükümlülük, `M` nazım, `O` özkaynak, `R` gelir) |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Element_ID` | numeric | 10 | Hesap planı |
| `Description` | varchar |  | Açıklama |
| `IsBankAccount` | char | 1 | Banka hesabı |
| `IsDocControlled` | char | 1 | Yalnızca belgelerle mi çalışır? |
| `IsForeignCurrency` | char | 1 | Dövizli hesap mı? |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |
| `PostActual` | char | 1 | Gerçekleşen kayıt girilebilir mi? |
| `PostBudget` | char | 1 | Bütçe kaydı girilebilir mi? |
| `PostEncumbrance` | char | 1 | Taahhüt kaydı girilebilir mi? |
| `PostStatistical` | char | 1 | İstatistik kaydı girilebilir mi? |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](08-odeme.md#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_Element_ID` | [`C_Element`](#c_element) | C_Element_ID ile eşleşir |

## C_Element

Hesap planları

**Birincil anahtar:** `C_Element_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Element_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Tree_ID` | numeric | 10 | Ağaç |
| `Description` | varchar |  | Açıklama |
| `ElementType` | varchar |  | Tür |
| `IsBalancing` | char | 1 | Dengelensin mi? |
| `IsNaturalAccount` | char | 1 | Ana hesap mı? |
| `Name` | varchar |  | Ad |
| `VFormat` | varchar |  | Değer biçimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | AD_Tree_ID ile eşleşir |

## C_ValidCombination

Geçerli hesap birleşimleri

**Birincil anahtar:** `C_ValidCombination_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ValidCombination_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `Account_ID` | numeric | 10 | Hesap |
| `Alias` | varchar |  | Kısa ad |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `C_SubAcct_ID` | numeric | 10 | Alt hesap |
| `Combination` | varchar |  | Hesap birleşimi |
| `Description` | varchar |  | Açıklama |
| `IsFullyQualified` | char | 1 | Hesap birleşimi tam mı? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `UserElement1_ID` | numeric | 10 | Kullanıcı alanı 1 |
| `UserElement2_ID` | numeric | 10 | Kullanıcı alanı 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | C_SubAcct_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_SubAcct

Alt hesaplar

**Birincil anahtar:** `C_SubAcct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_SubAcct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_AcctSchema

Muhasebe şemaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_AcctSchema_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AutoPeriodControl` | char | 1 | Dönemler kendiliğinden açılsın mı? |
| `BackDateDay` | numeric | 10 | Geriye tarih izin günü |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Period_ID` | numeric | 10 | Dönem |
| `CostingLevel` | varchar |  | Maliyet düzeyi |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `Description` | varchar |  | Açıklama |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `GAAP` | varchar |  | Muhasebe standardı |
| `IsAccrual` | char | 1 | Tahakkuk esaslı mı? |
| `IsAllowNegativePosting` | char | 1 | Eksi tutarla kayıt yapılabilir mi? |
| `IsDiscountCorrectsTax` | char | 1 | İskonto ve masrafta vergi düzeltilsin mi? |
| `IsPostServices` | char | 1 | Hizmetler ayrı hesaba mı? |
| `IsTradeDiscountPosted` | char | 1 | İskonto ayrı hesaba mı? |
| `M_CostType_ID` | numeric | 10 | Maliyet türü |
| `Name` | varchar |  | Ad |
| `Period_OpenFuture` | numeric | 10 | Geleceğe açık gün |
| `Period_OpenHistory` | numeric | 10 | Geçmişe açık gün |
| `Separator` | varchar |  | Ayırıcı |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |
| `M_CostType_ID` | [`M_CostType`](10-maliyet.md#m_costtype) | M_CostType_ID ile eşleşir |

## C_AcctSchema_Element

Muhasebe şemasının boyutları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_AcctSchema_Element_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_Element_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `C_Element_ID` | numeric | 10 | Hesap planı |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `ElementType` | varchar |  | Tür |
| `IsBalanced` | char | 1 | Dengeli mi olmalı? |
| `IsMandatory` | char | 1 | Zorunlu mu? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `Org_ID` | numeric | 10 | Organizasyon |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | AD_Column_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_Element_ID` | [`C_Element`](#c_element) | C_Element_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |

## C_AcctSchema_GL

Muhasebe şemasının genel hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `CommitmentOffsetSales_Acct` | numeric | 10 | Satış taahhüdü karşı hesabı |
| `CommitmentOffset_Acct` | numeric | 10 | Taahhüt karşı hesabı |
| `CurrencyBalancing_Acct` | numeric | 10 | Kur dengeleme hesabı |
| `IntercompanyDueFrom_Acct` | numeric | 10 | Şirketler arası alacak hesabı |
| `IntercompanyDueTo_Acct` | numeric | 10 | Şirketler arası borç hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `CommitmentOffsetSales_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CommitmentOffset_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CurrencyBalancing_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `IntercompanyDueFrom_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `IntercompanyDueTo_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_AcctSchema_Default

Muhasebe şemasının varsayılan hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `B_Asset_Acct` | numeric | 10 | Banka hesabı (muhasebe) |
| `B_InTransit_Acct` | numeric | 10 | Yoldaki para hesabı |
| `B_InterestExp_Acct` | numeric | 10 | Banka faiz gideri hesabı |
| `B_InterestRev_Acct` | numeric | 10 | Banka faiz geliri hesabı |
| `B_PaymentSelect_Acct` | numeric | 10 | Ödeme seçimi |
| `B_UnallocatedCash_Acct` | numeric | 10 | Eşleşmemiş tahsilat hesabı |
| `CB_Asset_Acct` | numeric | 10 | Kasa hesabı |
| `CB_CashTransfer_Acct` | numeric | 10 | Kasa transfer hesabı |
| `CB_Differences_Acct` | numeric | 10 | Kasa farkı hesabı |
| `CB_Expense_Acct` | numeric | 10 | Kasa gideri hesabı |
| `CB_Receipt_Acct` | numeric | 10 | Kasa geliri hesabı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Prepayment_Acct` | numeric | 10 | Alınan avanslar hesabı |
| `C_Receivable_Acct` | numeric | 10 | Alıcılar hesabı |
| `C_Receivable_Services_Acct` | numeric | 10 | Hizmet alacakları hesabı |
| `Ch_Expense_Acct` | numeric | 10 | Masraf hesabı |
| `NotInvoicedReceipts_Acct` | numeric | 10 | Faturası gelmemiş mal kabul hesabı |
| `PJ_Asset_Acct` | numeric | 10 | Proje varlık hesabı |
| `PJ_WIP_Acct` | numeric | 10 | Devam eden iş hesabı |
| `P_Asset_Acct` | numeric | 10 | Stok hesabı |
| `P_AverageCostVariance_Acct` | numeric | 10 | Ortalama maliyet farkı hesabı |
| `P_COGS_Acct` | numeric | 10 | Satılan malın maliyeti hesabı |
| `P_CostAdjustment_Acct` | numeric | 10 | Maliyet düzeltme hesabı |
| `P_Expense_Acct` | numeric | 10 | Ürün gideri hesabı |
| `P_InventoryClearing_Acct` | numeric | 10 | Stok geçiş hesabı |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Fatura fiyat farkı hesabı |
| `P_LandedCostClearing_Acct` | numeric | 10 | Ek maliyet geçiş hesabı |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Alış fiyat farkı hesabı |
| `P_RateVariance_Acct` | numeric | 10 | Oran farkı hesabı |
| `P_Revenue_Acct` | numeric | 10 | Ürün geliri hesabı |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Verilen iskonto hesabı |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Alınan iskonto hesabı |
| `PayDiscount_Exp_Acct` | numeric | 10 | Ödeme iskontosu gideri hesabı |
| `PayDiscount_Rev_Acct` | numeric | 10 | Ödeme iskontosu geliri hesabı |
| `RealizedGain_Acct` | numeric | 10 | Gerçekleşen kur kârı hesabı |
| `RealizedLoss_Acct` | numeric | 10 | Gerçekleşen kur zararı hesabı |
| `T_Credit_Acct` | numeric | 10 | İndirilecek vergi hesabı |
| `T_Due_Acct` | numeric | 10 | Hesaplanan vergi hesabı |
| `T_Expense_Acct` | numeric | 10 | Vergi gideri hesabı |
| `UnEarnedRevenue_Acct` | numeric | 10 | Ertelenmiş gelir hesabı |
| `UnrealizedGain_Acct` | numeric | 10 | Gerçekleşmemiş kur kârı hesabı |
| `UnrealizedLoss_Acct` | numeric | 10 | Gerçekleşmemiş kur zararı hesabı |
| `V_Liability_Acct` | numeric | 10 | Satıcılar hesabı |
| `V_Liability_Services_Acct` | numeric | 10 | Hizmet borçları hesabı |
| `V_Prepayment_Acct` | numeric | 10 | Verilen avanslar hesabı |
| `W_Differences_Acct` | numeric | 10 | Depo farkı hesabı |
| `WriteOff_Acct` | numeric | 10 | Silinen alacak hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `B_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InTransit_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InterestExp_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InterestRev_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_PaymentSelect_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_UnallocatedCash_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_CashTransfer_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Differences_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Receipt_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Prepayment_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `Ch_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `NotInvoicedReceipts_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PJ_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PJ_WIP_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_COGS_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_RateVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_Revenue_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PayDiscount_Exp_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PayDiscount_Rev_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `RealizedGain_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `RealizedLoss_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `T_Credit_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `T_Due_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `T_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `UnrealizedGain_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `UnrealizedLoss_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Liability_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Prepayment_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `W_Differences_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `WriteOff_Acct` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_AcctProcessor

Muhasebeleştirme işleyicileri

**Birincil anahtar:** `C_AcctProcessor_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctProcessor_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Schedule_ID` | numeric | 10 | Zaman çizelgesi |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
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
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `Supervisor_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_AcctProcessorLog

Muhasebeleştirme günlüğü

**Birincil anahtar:** `C_AcctProcessorLog_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctProcessorLog_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BinaryData` | - |  | İkili veri |
| `C_AcctProcessor_ID` | numeric | 10 | Muhasebe işleyicisi |
| `Description` | varchar |  | Açıklama |
| `IsError` | char | 1 | Hata mı? |
| `Reference` | varchar |  | Referans |
| `Summary` | varchar |  | Özet |
| `TextMsg` | varchar |  | Mesaj metni |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctProcessor_ID` | [`C_AcctProcessor`](#c_acctprocessor) | C_AcctProcessor_ID ile eşleşir |

## GL_Journal

Yevmiye fişleri

**Birincil anahtar:** `GL_Journal_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_Journal_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Period_ID` | numeric | 10 | Dönem |
| `ControlAmt` | numeric |  | Kontrol tutarı |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `CurrencyRate` | numeric |  | Oran |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `GL_JournalBatch_ID` | numeric | 10 | Yevmiye fişi grubu |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `TotalCr` | numeric |  | Toplam alacak |
| `TotalDr` | numeric |  | Toplam borç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | GL_Budget_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](#gl_journalbatch) | GL_JournalBatch_ID ile eşleşir |

## GL_JournalLine

Yevmiye fişi satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_JournalLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JournalLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_Asset_Group_ID` | numeric | 10 | Varlık grubu |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_CreateAsset` | char | 1 | Varlık oluşturulsun mu? |
| `A_Processed` | char | 1 | İşlendi mi? |
| `Account_ID` | numeric | 10 | Hesap |
| `AmtAcctCr` | numeric |  | Alacak (muhasebe para birimi) |
| `AmtAcctDr` | numeric |  | Borç (muhasebe para birimi) |
| `AmtSourceCr` | numeric |  | Alacak (belge para birimi) |
| `AmtSourceDr` | numeric |  | Borç (belge para birimi) |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `C_SubAcct_ID` | numeric | 10 | Alt hesap |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `C_ValidCombination_ID` | numeric | 10 | Hesap birleşimi |
| `CurrencyRate` | numeric |  | Oran |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `GL_Journal_ID` | numeric | 10 | Yevmiye fişi |
| `IsGenerated` | char | 1 | Oluşturuldu mu? |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | A_Asset_Group_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | C_SubAcct_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | C_Tax_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `C_ValidCombination_ID` | [`C_ValidCombination`](#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `GL_Journal_ID` | [`GL_Journal`](#gl_journal) | GL_Journal_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## GL_JournalBatch

Yevmiye fişi grupları

**Birincil anahtar:** `GL_JournalBatch_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JournalBatch_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Period_ID` | numeric | 10 | Dönem |
| `ControlAmt` | numeric |  | Kontrol tutarı |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `Processed` | char | 1 | İşlendi mi? |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `TotalCr` | numeric |  | Toplam alacak |
| `TotalDr` | numeric |  | Toplam borç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |

## GL_JournalGenerator

Yevmiye fişi üreticiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_JournalGenerator_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JournalGenerator_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `Description` | varchar |  | Açıklama |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |

## GL_JournalGeneratorLine

Fiş üreticinin satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_JournalGeneratorLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JournalGeneratorLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AmtMultiplier` | numeric |  | Çarpan tutarı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Description` | varchar |  | Açıklama |
| `GL_JournalGenerator_ID` | numeric | 10 | Yevmiye fişi üretici |
| `Help` | varchar |  | Yardım metni |
| `RoundFactor` | numeric | 10 | Yuvarlama katsayısı |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `GL_JournalGenerator_ID` | [`GL_JournalGenerator`](#gl_journalgenerator) | GL_JournalGenerator_ID ile eşleşir |

## GL_JournalGeneratorSource

Fiş üreticinin kaynak hesapları

**Birincil anahtar:** `GL_JournalGeneratorSource_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_JournalGeneratorSource_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AmtMultiplier` | numeric |  | Çarpan tutarı |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `GL_JournalGeneratorLine_ID` | numeric | 10 | Üretici satırı |
| `Help` | varchar |  | Yardım metni |
| `RoundFactor` | numeric | 10 | Yuvarlama katsayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |
| `GL_JournalGeneratorLine_ID` | [`GL_JournalGeneratorLine`](#gl_journalgeneratorline) | GL_JournalGeneratorLine_ID ile eşleşir |

## GL_Category

Muhasebe kategorileri

**Birincil anahtar:** `GL_Category_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_Category_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CategoryType` | varchar |  | Kategori türü |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |
| `PrintName` | varchar |  | Baskıdaki metin |
| `Value` | varchar |  | Arama kodu |

## GL_Budget

Bütçeler

**Birincil anahtar:** `GL_Budget_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_Budget_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BudgetStatus` | varchar |  | Bütçe durumu (`A` onaylandı, `D` taslak) |
| `Description` | varchar |  | Açıklama |
| `IsPrimary` | char | 1 | Birincil mi? |
| `Name` | varchar |  | Ad |

## GL_BudgetControl

Bütçe kontrolleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_BudgetControl_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_BudgetControl_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `Description` | varchar |  | Açıklama |
| `GL_Budget_ID` | numeric | 10 | Bütçe |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | GL_Budget_ID ile eşleşir |

## GL_Fund

Fonlar

**Birincil anahtar:** `GL_Fund_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_Fund_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |

## GL_FundRestriction

Fon kısıtları

**Birincil anahtar:** `GL_FundRestriction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_FundRestriction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ElementValue_ID` | numeric | 10 | Hesap planı hesabı |
| `Description` | varchar |  | Açıklama |
| `GL_Fund_ID` | numeric | 10 | Fon |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `GL_Fund_ID` | [`GL_Fund`](#gl_fund) | GL_Fund_ID ile eşleşir |

## GL_Distribution

Hesap dağıtım kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_Distribution_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_Distribution_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Account_ID` | numeric | 10 | Hesap |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsValid` | char | 1 | Geçerli mi? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `Org_ID` | numeric | 10 | Organizasyon |
| `PercentTotal` | numeric |  | Toplam yüzde |
| `PostingType` | varchar |  | Kayıt türü (`A` gerçekleşen, `B` bütçe, `E` taahhüt, `R` rezervasyon, `S` istatistik) |
| `SeqNo` | numeric | 10 | Sıra |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## GL_DistributionLine

Hesap dağıtımının satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `GL_DistributionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `GL_DistributionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `Account_ID` | numeric | 10 | Hesap |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_LocFrom_ID` | numeric | 10 | Çıkış yeri |
| `C_LocTo_ID` | numeric | 10 | Varış yeri |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `Description` | varchar |  | Açıklama |
| `GL_Distribution_ID` | numeric | 10 | Hesap dağıtımı |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Org_ID` | numeric | 10 | Organizasyon |
| `Percent` | numeric |  | Yüzde |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](#c_department) | C_Department_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `GL_Distribution_ID` | [`GL_Distribution`](#gl_distribution) | GL_Distribution_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_Calendar

Mali takvimler

**Birincil anahtar:** `C_Calendar_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Calendar_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## C_Year

Mali yıllar

**Birincil anahtar:** `C_Year_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Year_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `Description` | varchar |  | Açıklama |
| `FiscalYear` | varchar |  | Yıl |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](#c_calendar) | C_Calendar_ID ile eşleşir |

## C_Period

Mali dönemler

**Birincil anahtar:** `C_Period_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Period_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Year_ID` | numeric | 10 | Yıl |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `Name` | varchar |  | Ad |
| `PeriodNo` | numeric | 10 | Dönem numarası |
| `PeriodType` | varchar |  | Dönem türü (`A` düzeltme dönemi, `S` normal dönem) |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Year_ID` | [`C_Year`](#c_year) | C_Year_ID ile eşleşir |

## C_PeriodControl

Belge türüne göre dönem açma ve kapama

**Birincil anahtar:** `C_PeriodControl_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PeriodControl_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DocBaseType` | varchar |  | Temel belge türü |
| `PeriodAction` | varchar |  | Dönem işlemi |
| `PeriodStatus` | varchar |  | Dönem durumu (`C` kapandı, `D` belgeler kapandı, `N` hiç açılmadı, `O` açık, `P` kalıcı kapalı) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Period_ID` | [`C_Period`](#c_period) | C_Period_ID ile eşleşir |

## C_NonBusinessDay

Tatil günleri

**Birincil anahtar:** `C_NonBusinessDay_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_NonBusinessDay_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `C_Country_ID` | numeric | 10 | Ülke |
| `Date1` | timestamp |  | Tarih |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](#c_calendar) | C_Calendar_ID ile eşleşir |
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | C_Country_ID ile eşleşir |

## C_Activity

Faaliyet (masraf) merkezleri

**Birincil anahtar:** `C_Activity_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Activity_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_CostCenter

Maliyet merkezleri

**Birincil anahtar:** `C_CostCenter_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CostCenter_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_Department

Departmanlar

**Birincil anahtar:** `C_Department_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Department_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_Currency

Para birimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Currency_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Currency_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CostingPrecision` | numeric | 10 | Maliyet ondalığı |
| `CurSymbol` | varchar |  | Simge |
| `Description` | varchar |  | Açıklama |
| `ISO_Code` | varchar |  | ISO para birimi kodu |
| `StdPrecision` | numeric | 10 | Standart ondalık |

## C_Currency_Acct

Kur farkı hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Currency_ID` | numeric | 10 | Para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |

## C_Conversion_Rate

Döviz kurları

**Birincil anahtar:** `C_Conversion_Rate_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Conversion_Rate_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Currency_ID_To` | numeric | 10 | Hedef para birimi |
| `DivideRate` | numeric |  | Bölen kur |
| `MultiplyRate` | numeric |  | Çarpan kur |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |
| `C_Currency_ID_To` | [`C_Currency`](#c_currency) | C_Currency_ID ile eşleşir |

## C_ConversionType

Kur türleri

**Birincil anahtar:** `C_ConversionType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ConversionType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_DocType

Belge tipleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DocType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DocType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintFormat_ID` | numeric | 10 | Baskı biçimi |
| `C_DocTypeDifference_ID` | numeric | 10 | Fark belgesi |
| `C_DocTypeInvoice_ID` | numeric | 10 | Oluşacak faturanın belge tipi |
| `C_DocTypeProforma_ID` | numeric | 10 | Proforma belge tipi |
| `C_DocTypeShipment_ID` | numeric | 10 | Oluşacak sevkiyatın belge tipi |
| `Description` | varchar |  | Açıklama |
| `DocBaseType` | varchar |  | Temel belge türü (`SOO` satış siparişi, `POO` satınalma siparişi, `ARI` satış faturası, `ARC` satış iadesi, `API` alış faturası, `APC` alış iadesi, `ARR` tahsilat, `APP` ödeme, `MMS` sevkiyat, `MMR` mal kabul, `MMI` sayım, `MMM` transfer, `GLJ` yevmiye fişi) |
| `DocNoSequence_ID` | numeric | 10 | Belge numara sayacı |
| `DocSubTypeInv` | varchar |  | Stok belgesi alt türü (`CA` maliyet düzeltmesi, `IU` iç kullanım, `PI` stok sayımı) |
| `DocSubTypeSO` | varchar |  | Satış belgesi alt türü (`OB` teklif (stok ayırır), `ON` teklif (stok ayırmaz), `PR` peşin ödemeli sipariş, `RM` iade, `SO` standart sipariş, `WI` vadeli sipariş, `WP` depo siparişi, `WR` POS siparişi) |
| `DocumentCopies` | numeric | 10 | Kopya sayısı |
| `DocumentNote` | varchar |  | Belge notu |
| `GL_Category_ID` | numeric | 10 | Muhasebe kategorisi |
| `HasCharges` | char | 1 | Masraf içerir mi? |
| `IsAutoGenerateInout` | char | 1 | Sevkiyat oluşturulsun mu? |
| `IsAutoGenerateInvoice` | char | 1 | Fatura oluşturulsun mu? |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsDefaultCounterDoc` | char | 1 | Varsayılan karşı belge mi? |
| `IsDocNoControlled` | char | 1 | Numara sayaçtan mı gelir? |
| `IsInTransit` | char | 1 | Yolda mı? |
| `IsIndexed` | char | 1 | İndeksli mi? |
| `IsPickQAConfirm` | char | 1 | Toplama veya kalite onayı gerekli mi? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsShipConfirm` | char | 1 | Sevkiyat veya kabul onayı |
| `Name` | varchar |  | Ad |
| `PrintName` | varchar |  | Baskıdaki metin |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `DocNoSequence_ID` | [`AD_Sequence`](17-sistem.md#ad_sequence) | AD_Sequence_ID ile eşleşir |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | GL_Category_ID ile eşleşir |

## C_DocTypeCounter

Karşı belge kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DocTypeCounter_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DocTypeCounter_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `Counter_C_DocType_ID` | numeric | 10 | Karşı belge tipi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `IsValid` | char | 1 | Geçerli mi? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |
| `Counter_C_DocType_ID` | [`C_DocType`](#c_doctype) | C_DocType_ID ile eşleşir |

## C_DocBaseGroup

Temel belge türü grupları

**Birincil anahtar:** `C_DocBaseGroup_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DocBaseGroup_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_DocBaseGroupLine

Grubun temel belge türleri

**Birincil anahtar:** `C_DocBaseGroupLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DocBaseGroupLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_DocBaseGroup_ID` | numeric | 10 | Temel belge türü grubu |
| `DocBaseType` | varchar |  | Temel belge türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_DocBaseGroup_ID` | [`C_DocBaseGroup`](#c_docbasegroup) | C_DocBaseGroup_ID ile eşleşir |
