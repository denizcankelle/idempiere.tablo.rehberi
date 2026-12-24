# Accounting

[← Home](../README.md) · [Türkçe](../../moduller/09-muhasebe.md) · 42 tables

| Table | Description |
|---|---|
| [`Fact_Acct`](#fact_acct) | Accounting facts (journal lines) |
| [`Fact_Acct_Summary`](#fact_acct_summary) | Summaries of accounting facts |
| [`Fact_Reconciliation`](#fact_reconciliation) | Account reconciliation matches |
| [`C_ElementValue`](#c_elementvalue) | Accounts of the chart of accounts |
| [`C_Element`](#c_element) | Charts of accounts |
| [`C_ValidCombination`](#c_validcombination) | Valid account combinations |
| [`C_SubAcct`](#c_subacct) | Sub accounts |
| [`C_AcctSchema`](#c_acctschema) | Accounting schemas |
| [`C_AcctSchema_Element`](#c_acctschema_element) | Dimensions of an accounting schema |
| [`C_AcctSchema_GL`](#c_acctschema_gl) | General accounts of an accounting schema |
| [`C_AcctSchema_Default`](#c_acctschema_default) | Default accounts of an accounting schema |
| [`C_AcctProcessor`](#c_acctprocessor) | Accounting processors |
| [`C_AcctProcessorLog`](#c_acctprocessorlog) | Accounting processor log |
| [`GL_Journal`](#gl_journal) | GL journals |
| [`GL_JournalLine`](#gl_journalline) | GL journal lines |
| [`GL_JournalBatch`](#gl_journalbatch) | GL journal batches |
| [`GL_JournalGenerator`](#gl_journalgenerator) | GL journal generators |
| [`GL_JournalGeneratorLine`](#gl_journalgeneratorline) | Lines of a journal generator |
| [`GL_JournalGeneratorSource`](#gl_journalgeneratorsource) | Source accounts of a journal generator |
| [`GL_Category`](#gl_category) | GL categories |
| [`GL_Budget`](#gl_budget) | Budgets |
| [`GL_BudgetControl`](#gl_budgetcontrol) | Budget controls |
| [`GL_Fund`](#gl_fund) | Funds |
| [`GL_FundRestriction`](#gl_fundrestriction) | Fund restrictions |
| [`GL_Distribution`](#gl_distribution) | GL distribution rules |
| [`GL_DistributionLine`](#gl_distributionline) | GL distribution lines |
| [`C_Calendar`](#c_calendar) | Fiscal calendars |
| [`C_Year`](#c_year) | Fiscal years |
| [`C_Period`](#c_period) | Fiscal periods |
| [`C_PeriodControl`](#c_periodcontrol) | Period opening and closing by document type |
| [`C_NonBusinessDay`](#c_nonbusinessday) | Non-business days |
| [`C_Activity`](#c_activity) | Activities |
| [`C_CostCenter`](#c_costcenter) | Cost centres |
| [`C_Department`](#c_department) | Departments |
| [`C_Currency`](#c_currency) | Currencies |
| [`C_Currency_Acct`](#c_currency_acct) | Exchange gain and loss accounts |
| [`C_Conversion_Rate`](#c_conversion_rate) | Exchange rates |
| [`C_ConversionType`](#c_conversiontype) | Rate types |
| [`C_DocType`](#c_doctype) | Document types |
| [`C_DocTypeCounter`](#c_doctypecounter) | Counter document rules |
| [`C_DocBaseGroup`](#c_docbasegroup) | Document base type groups |
| [`C_DocBaseGroupLine`](#c_docbasegroupline) | Document base types of a group |

## Fact_Acct

Accounting facts (journal lines)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `Fact_Acct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fact_Acct_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AD_Table_ID` | numeric | 10 | Table |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Account_ID` | numeric | 10 | Account |
| `AmtAcctCr` | numeric |  | Accounted Credit |
| `AmtAcctDr` | numeric |  | Accounted Debit |
| `AmtSourceCr` | numeric |  | Source Credit |
| `AmtSourceDr` | numeric |  | Source Debit |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Period_ID` | numeric | 10 | Period |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `C_SubAcct_ID` | numeric | 10 | Sub Account |
| `C_Tax_ID` | numeric | 10 | Tax |
| `C_UOM_ID` | numeric | 10 | UOM |
| `DateAcct` | timestamp |  | Account Date |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Locator_ID` | numeric | 10 | Locator |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Qty` | numeric |  | Quantity |
| `Record_ID` | numeric | 10 | Record ID |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `UserElement1_ID` | numeric | 10 | User Column 1 |
| `UserElement2_ID` | numeric | 10 | User Column 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | matches C_SubAcct_ID |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | matches GL_Budget_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | matches M_Locator_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## Fact_Acct_Summary

Summaries of accounting facts

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Account_ID` | numeric | 10 | Account |
| `AmtAcctCr` | numeric |  | Accounted Credit |
| `AmtAcctDr` | numeric |  | Accounted Debit |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Period_ID` | numeric | 10 | Period |
| `C_ProjectPhase_ID` | numeric | 10 | Project Phase |
| `C_ProjectTask_ID` | numeric | 10 | Project Task |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `C_SubAcct_ID` | numeric | 10 | Sub Account |
| `DateAcct` | timestamp |  | Account Date |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `PA_ReportCube_ID` | numeric | 10 | Report Cube |
| `PostingType` | char | 1 | Posting Type |
| `Qty` | numeric |  | Quantity |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `UserElement1_ID` | numeric | 10 | User Column 1 |
| `UserElement2_ID` | numeric | 10 | User Column 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | matches C_ProjectPhase_ID |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | matches C_ProjectTask_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | matches C_SubAcct_ID |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | matches GL_Budget_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `PA_ReportCube_ID` | [`PA_ReportCube`](16-rapor.md#pa_reportcube) | matches PA_ReportCube_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## Fact_Reconciliation

Account reconciliation matches

**Primary key:** `Fact_Reconciliation_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fact_Reconciliation_ID` | numeric | 10 | Record number (primary key) |
| `Account_ID` | numeric | 10 | Account |
| `AmtAcct` | numeric |  | Accounted Amount |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `DateAcct` | timestamp |  | Account Date |
| `Fact_Acct_ID` | numeric | 10 | Accounting Fact |
| `MatchCode` | varchar |  | Match Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `Fact_Acct_ID` | [`Fact_Acct`](#fact_acct) | matches Fact_Acct_ID |

## C_ElementValue

Accounts of the chart of accounts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_ElementValue_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ElementValue_ID` | numeric | 10 | Record number (primary key) |
| `AccountSign` | varchar |  | Account Sign (`C` credit, `D` debit, `N` natural) |
| `AccountType` | varchar |  | Account Type (`A` asset, `E` expense, `L` liability, `M` memo, `O` owner's equity, `R` revenue) |
| `C_BankAccount_ID` | numeric | 10 | Bank Account |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Element_ID` | numeric | 10 | Element |
| `Description` | varchar |  | Description |
| `IsBankAccount` | char | 1 | Bank Account |
| `IsDocControlled` | char | 1 | Document Controlled |
| `IsForeignCurrency` | char | 1 | Foreign Currency Account |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |
| `PostActual` | char | 1 | Post Actual |
| `PostBudget` | char | 1 | Post Budget |
| `PostEncumbrance` | char | 1 | Post Encumbrance |
| `PostStatistical` | char | 1 | Post Statistical |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](08-odeme.md#c_bankaccount) | matches C_BankAccount_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_Element_ID` | [`C_Element`](#c_element) | matches C_Element_ID |

## C_Element

Charts of accounts

**Primary key:** `C_Element_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Element_ID` | numeric | 10 | Record number (primary key) |
| `AD_Tree_ID` | numeric | 10 | Tree |
| `Description` | varchar |  | Description |
| `ElementType` | varchar |  | Type |
| `IsBalancing` | char | 1 | Balancing |
| `IsNaturalAccount` | char | 1 | Natural Account |
| `Name` | varchar |  | Name |
| `VFormat` | varchar |  | Value Format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |

## C_ValidCombination

Valid account combinations

**Primary key:** `C_ValidCombination_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ValidCombination_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `Account_ID` | numeric | 10 | Account |
| `Alias` | varchar |  | Alias |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `C_SubAcct_ID` | numeric | 10 | Sub Account |
| `Combination` | varchar |  | Combination |
| `Description` | varchar |  | Description |
| `IsFullyQualified` | char | 1 | Fully Qualified |
| `M_Product_ID` | numeric | 10 | Product |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `UserElement1_ID` | numeric | 10 | User Column 1 |
| `UserElement2_ID` | numeric | 10 | User Column 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | matches C_SubAcct_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## C_SubAcct

Sub accounts

**Primary key:** `C_SubAcct_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_SubAcct_ID` | numeric | 10 | Record number (primary key) |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## C_AcctSchema

Accounting schemas

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_AcctSchema_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Record number (primary key) |
| `AutoPeriodControl` | char | 1 | Automatic Period Control |
| `BackDateDay` | numeric | 10 | Back-Date Days |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Period_ID` | numeric | 10 | Period |
| `CostingLevel` | varchar |  | Costing Level |
| `CostingMethod` | varchar |  | Costing Method (`A` average PO, `F` fifo, `I` average invoice, `L` lifo, `S` standard costing, `U` user defined, `i` last invoice, `p` last PO price) |
| `Description` | varchar |  | Description |
| `EndDate` | timestamp |  | End Date |
| `GAAP` | varchar |  | GAAP |
| `IsAccrual` | char | 1 | Accrual |
| `IsAllowNegativePosting` | char | 1 | Allow Negative Posting |
| `IsDiscountCorrectsTax` | char | 1 | Correct tax for Discounts/Charges |
| `IsPostServices` | char | 1 | Post Services Separately |
| `IsTradeDiscountPosted` | char | 1 | Post Trade Discount |
| `M_CostType_ID` | numeric | 10 | Cost Type |
| `Name` | varchar |  | Name |
| `Period_OpenFuture` | numeric | 10 | Future Days |
| `Period_OpenHistory` | numeric | 10 | History Days |
| `Separator` | varchar |  | Element Separator |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |
| `M_CostType_ID` | [`M_CostType`](10-maliyet.md#m_costtype) | matches M_CostType_ID |

## C_AcctSchema_Element

Dimensions of an accounting schema

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_AcctSchema_Element_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_Element_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `A_Asset_ID` | numeric | 10 | Asset |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `C_Element_ID` | numeric | 10 | Element |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_Location_ID` | numeric | 10 | Address |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `ElementType` | varchar |  | Type |
| `IsBalanced` | char | 1 | Balanced |
| `IsMandatory` | char | 1 | Mandatory |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `Org_ID` | numeric | 10 | Organization |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | matches AD_Column_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_Element_ID` | [`C_Element`](#c_element) | matches C_Element_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |

## C_AcctSchema_GL

General accounts of an accounting schema

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `CommitmentOffsetSales_Acct` | numeric | 10 | Commitment Offset Sales |
| `CommitmentOffset_Acct` | numeric | 10 | Commitment Offset |
| `CurrencyBalancing_Acct` | numeric | 10 | Currency Balancing Acct |
| `IntercompanyDueFrom_Acct` | numeric | 10 | Intercompany Due From Acct |
| `IntercompanyDueTo_Acct` | numeric | 10 | Intercompany Due To Acct |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `CommitmentOffsetSales_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CommitmentOffset_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CurrencyBalancing_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `IntercompanyDueFrom_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `IntercompanyDueTo_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |

## C_AcctSchema_Default

Default accounts of an accounting schema

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `B_Asset_Acct` | numeric | 10 | Bank Asset |
| `B_InTransit_Acct` | numeric | 10 | Bank In Transit |
| `B_InterestExp_Acct` | numeric | 10 | Bank Interest Expense |
| `B_InterestRev_Acct` | numeric | 10 | Bank Interest Revenue |
| `B_PaymentSelect_Acct` | numeric | 10 | Payment Selection |
| `B_UnallocatedCash_Acct` | numeric | 10 | Unallocated Cash |
| `CB_Asset_Acct` | numeric | 10 | Cash Book Asset |
| `CB_CashTransfer_Acct` | numeric | 10 | Cash Transfer |
| `CB_Differences_Acct` | numeric | 10 | Cash Book Differences |
| `CB_Expense_Acct` | numeric | 10 | Cash Book Expense |
| `CB_Receipt_Acct` | numeric | 10 | Cash Book Receipt |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Prepayment_Acct` | numeric | 10 | Customer Prepayment |
| `C_Receivable_Acct` | numeric | 10 | Customer Receivables |
| `C_Receivable_Services_Acct` | numeric | 10 | Receivable Services |
| `Ch_Expense_Acct` | numeric | 10 | Charge Account |
| `NotInvoicedReceipts_Acct` | numeric | 10 | Not-invoiced Receipts |
| `PJ_Asset_Acct` | numeric | 10 | Project Asset |
| `PJ_WIP_Acct` | numeric | 10 | Work In Progress |
| `P_Asset_Acct` | numeric | 10 | Product Asset |
| `P_AverageCostVariance_Acct` | numeric | 10 | Average Cost Variance |
| `P_COGS_Acct` | numeric | 10 | Product COGS |
| `P_CostAdjustment_Acct` | numeric | 10 | Cost Adjustment |
| `P_Expense_Acct` | numeric | 10 | Product Expense |
| `P_InventoryClearing_Acct` | numeric | 10 | Inventory Clearing |
| `P_InvoicePriceVariance_Acct` | numeric | 10 | Invoice Price Variance |
| `P_LandedCostClearing_Acct` | numeric | 10 | Landed Cost Clearing |
| `P_PurchasePriceVariance_Acct` | numeric | 10 | Purchase Price Variance |
| `P_RateVariance_Acct` | numeric | 10 | Rate Variance |
| `P_Revenue_Acct` | numeric | 10 | Product Revenue |
| `P_TradeDiscountGrant_Acct` | numeric | 10 | Trade Discount Granted |
| `P_TradeDiscountRec_Acct` | numeric | 10 | Trade Discount Received |
| `PayDiscount_Exp_Acct` | numeric | 10 | Payment Discount Expense |
| `PayDiscount_Rev_Acct` | numeric | 10 | Payment Discount Revenue |
| `RealizedGain_Acct` | numeric | 10 | Realized Gain Acct |
| `RealizedLoss_Acct` | numeric | 10 | Realized Loss Acct |
| `T_Credit_Acct` | numeric | 10 | Tax Credit |
| `T_Due_Acct` | numeric | 10 | Tax Due |
| `T_Expense_Acct` | numeric | 10 | Tax Expense |
| `UnEarnedRevenue_Acct` | numeric | 10 | Unearned Revenue |
| `UnrealizedGain_Acct` | numeric | 10 | Unrealized Gain Acct |
| `UnrealizedLoss_Acct` | numeric | 10 | Unrealized Loss Acct |
| `V_Liability_Acct` | numeric | 10 | Vendor Liability |
| `V_Liability_Services_Acct` | numeric | 10 | Vendor Service Liability |
| `V_Prepayment_Acct` | numeric | 10 | Vendor Prepayment |
| `W_Differences_Acct` | numeric | 10 | Warehouse Differences |
| `WriteOff_Acct` | numeric | 10 | Write-off |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `B_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `B_InTransit_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `B_InterestExp_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `B_InterestRev_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `B_PaymentSelect_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `B_UnallocatedCash_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CB_CashTransfer_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Differences_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `CB_Receipt_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Prepayment_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `Ch_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `NotInvoicedReceipts_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `PJ_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `PJ_WIP_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_Asset_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_AverageCostVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_COGS_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_CostAdjustment_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_InventoryClearing_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_InvoicePriceVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_LandedCostClearing_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_PurchasePriceVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_RateVariance_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_Revenue_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountGrant_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `P_TradeDiscountRec_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `PayDiscount_Exp_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `PayDiscount_Rev_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `RealizedGain_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `RealizedLoss_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `T_Credit_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `T_Due_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `T_Expense_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `UnrealizedGain_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `UnrealizedLoss_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `V_Liability_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `V_Prepayment_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `W_Differences_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `WriteOff_Acct` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |

## C_AcctProcessor

Accounting processors

**Primary key:** `C_AcctProcessor_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctProcessor_ID` | numeric | 10 | Record number (primary key) |
| `AD_Schedule_ID` | numeric | 10 | Schedule |
| `AD_Table_ID` | numeric | 10 | Table |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `DateLastRun` | timestamp |  | Date Last Run |
| `DateNextRun` | timestamp |  | Date Next Run |
| `Description` | varchar |  | Description |
| `KeepLogDays` | numeric | 10 | Days to keep Log |
| `Name` | varchar |  | Name |
| `Supervisor_ID` | numeric | 10 | Supervisor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Schedule_ID` | [`AD_Schedule`](17-sistem.md#ad_schedule) | matches AD_Schedule_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `Supervisor_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## C_AcctProcessorLog

Accounting processor log

**Primary key:** `C_AcctProcessorLog_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctProcessorLog_ID` | numeric | 10 | Record number (primary key) |
| `BinaryData` | - |  | Binary Data |
| `C_AcctProcessor_ID` | numeric | 10 | Accounting Processor |
| `Description` | varchar |  | Description |
| `IsError` | char | 1 | Error |
| `Reference` | varchar |  | Reference |
| `Summary` | varchar |  | Summary |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctProcessor_ID` | [`C_AcctProcessor`](#c_acctprocessor) | matches C_AcctProcessor_ID |

## GL_Journal

GL journals

**Primary key:** `GL_Journal_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_Journal_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Period_ID` | numeric | 10 | Period |
| `ControlAmt` | numeric |  | Control Amount |
| `CopyFrom` | varchar |  | Copy From |
| `CurrencyRate` | numeric |  | Ratio |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `GL_JournalBatch_ID` | numeric | 10 | Journal Batch |
| `IsApproved` | char | 1 | Approved |
| `IsPrinted` | char | 1 | Printed |
| `Posted` | char | 1 | Posted |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `ProcessedOn` | numeric |  | Processed On |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `TotalCr` | numeric |  | Total Credit |
| `TotalDr` | numeric |  | Total Debit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | matches C_ConversionType_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | matches GL_Budget_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](#gl_journalbatch) | matches GL_JournalBatch_ID |

## GL_JournalLine

GL journal lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_JournalLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JournalLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_Asset_Group_ID` | numeric | 10 | Asset Group |
| `A_Asset_ID` | numeric | 10 | Asset |
| `A_CreateAsset` | char | 1 | Create Asset |
| `A_Processed` | char | 1 | Processed |
| `Account_ID` | numeric | 10 | Account |
| `AmtAcctCr` | numeric |  | Accounted Credit |
| `AmtAcctDr` | numeric |  | Accounted Debit |
| `AmtSourceCr` | numeric |  | Source Credit |
| `AmtSourceDr` | numeric |  | Source Debit |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `C_SubAcct_ID` | numeric | 10 | Sub Account |
| `C_Tax_ID` | numeric | 10 | Tax |
| `C_UOM_ID` | numeric | 10 | UOM |
| `C_ValidCombination_ID` | numeric | 10 | Combination |
| `CurrencyRate` | numeric |  | Ratio |
| `DateAcct` | timestamp |  | Account Date |
| `Description` | varchar |  | Description |
| `GL_Journal_ID` | numeric | 10 | Journal |
| `IsGenerated` | char | 1 | Generated |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Processed` | char | 1 | Processed |
| `Qty` | numeric |  | Quantity |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | matches A_Asset_Group_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | matches C_ConversionType_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `C_SubAcct_ID` | [`C_SubAcct`](#c_subacct) | matches C_SubAcct_ID |
| `C_Tax_ID` | [`C_Tax`](07-fatura.md#c_tax) | matches C_Tax_ID |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_ValidCombination_ID` | [`C_ValidCombination`](#c_validcombination) | matches C_ValidCombination_ID |
| `GL_Journal_ID` | [`GL_Journal`](#gl_journal) | matches GL_Journal_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## GL_JournalBatch

GL journal batches

**Primary key:** `GL_JournalBatch_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JournalBatch_ID` | numeric | 10 | Record number (primary key) |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Period_ID` | numeric | 10 | Period |
| `ControlAmt` | numeric |  | Control Amount |
| `CopyFrom` | varchar |  | Copy From |
| `DateAcct` | timestamp |  | Account Date |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `DocStatus` | varchar |  | Document Status (`??` unknown, `AP` approved, `CL` closed, `CO` completed, `DR` drafted, `IN` invalid, `IP` in progress, `NA` not approved, `RE` reversed, `VO` voided, `WC` waiting confirmation, `WP` waiting payment) |
| `DocumentNo` | varchar |  | Document No |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `IsApproved` | char | 1 | Approved |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `Processed` | char | 1 | Processed |
| `Reversal_ID` | numeric | 10 | Reversal ID |
| `TotalCr` | numeric |  | Total Credit |
| `TotalDr` | numeric |  | Total Debit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |

## GL_JournalGenerator

GL journal generators

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_JournalGenerator_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JournalGenerator_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `Description` | varchar |  | Description |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |

## GL_JournalGeneratorLine

Lines of a journal generator

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_JournalGeneratorLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JournalGeneratorLine_ID` | numeric | 10 | Record number (primary key) |
| `AmtMultiplier` | numeric |  | Multiplier Amount |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Description` | varchar |  | Description |
| `GL_JournalGenerator_ID` | numeric | 10 | GL Journal Generator |
| `Help` | varchar |  | Comment/Help |
| `RoundFactor` | numeric | 10 | Round Factor |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `GL_JournalGenerator_ID` | [`GL_JournalGenerator`](#gl_journalgenerator) | matches GL_JournalGenerator_ID |

## GL_JournalGeneratorSource

Source accounts of a journal generator

**Primary key:** `GL_JournalGeneratorSource_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_JournalGeneratorSource_ID` | numeric | 10 | Record number (primary key) |
| `AmtMultiplier` | numeric |  | Multiplier Amount |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `GL_JournalGeneratorLine_ID` | numeric | 10 | Generator Line |
| `Help` | varchar |  | Comment/Help |
| `RoundFactor` | numeric | 10 | Round Factor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |
| `GL_JournalGeneratorLine_ID` | [`GL_JournalGeneratorLine`](#gl_journalgeneratorline) | matches GL_JournalGeneratorLine_ID |

## GL_Category

GL categories

**Primary key:** `GL_Category_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_Category_ID` | numeric | 10 | Record number (primary key) |
| `CategoryType` | varchar |  | Category Type |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |
| `PrintName` | varchar |  | Print Text |
| `Value` | varchar |  | Search Key |

## GL_Budget

Budgets

**Primary key:** `GL_Budget_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_Budget_ID` | numeric | 10 | Record number (primary key) |
| `BudgetStatus` | varchar |  | Budget Status (`A` approved, `D` draft) |
| `Description` | varchar |  | Description |
| `IsPrimary` | char | 1 | Primary |
| `Name` | varchar |  | Name |

## GL_BudgetControl

Budget controls

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_BudgetControl_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_BudgetControl_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `Description` | varchar |  | Description |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `GL_Budget_ID` | [`GL_Budget`](#gl_budget) | matches GL_Budget_ID |

## GL_Fund

Funds

**Primary key:** `GL_Fund_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_Fund_ID` | numeric | 10 | Record number (primary key) |
| `Amt` | numeric |  | Amount |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `DateFrom` | timestamp |  | Date From |
| `DateTo` | timestamp |  | Date To |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |

## GL_FundRestriction

Fund restrictions

**Primary key:** `GL_FundRestriction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_FundRestriction_ID` | numeric | 10 | Record number (primary key) |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `Description` | varchar |  | Description |
| `GL_Fund_ID` | numeric | 10 | GL Fund |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ElementValue_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `GL_Fund_ID` | [`GL_Fund`](#gl_fund) | matches GL_Fund_ID |

## GL_Distribution

GL distribution rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_Distribution_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_Distribution_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Account_ID` | numeric | 10 | Account |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsValid` | char | 1 | Valid |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Name` | varchar |  | Name |
| `Org_ID` | numeric | 10 | Organization |
| `PercentTotal` | numeric |  | Total Percent |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `SeqNo` | numeric | 10 | Sequence |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `Account_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## GL_DistributionLine

GL distribution lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `GL_DistributionLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GL_DistributionLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Account_ID` | numeric | 10 | Account |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Charge_ID` | numeric | 10 | Charge |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Employee_ID` | numeric | 10 | Employee |
| `C_LocFrom_ID` | numeric | 10 | Location From |
| `C_LocTo_ID` | numeric | 10 | Location To |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `Description` | varchar |  | Description |
| `GL_Distribution_ID` | numeric | 10 | GL Distribution |
| `Line` | numeric | 10 | Line No |
| `M_AttributeSetInstance_ID` | numeric | 10 | Attribute Set Instance |
| `M_Product_ID` | numeric | 10 | Product |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Org_ID` | numeric | 10 | Organization |
| `Percent` | numeric |  | Percent |
| `User1_ID` | numeric | 10 | User Element List 1 |
| `User2_ID` | numeric | 10 | User Element List 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_Activity_ID` | [`C_Activity`](#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | matches C_Charge_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](#c_department) | matches C_Department_ID |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_LocFrom_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_LocTo_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `GL_Distribution_ID` | [`GL_Distribution`](#gl_distribution) | matches GL_Distribution_ID |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | matches M_AttributeSetInstance_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `User1_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |
| `User2_ID` | [`C_ElementValue`](#c_elementvalue) | matches C_ElementValue_ID |

## C_Calendar

Fiscal calendars

**Primary key:** `C_Calendar_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Calendar_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## C_Year

Fiscal years

**Primary key:** `C_Year_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Year_ID` | numeric | 10 | Record number (primary key) |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `Description` | varchar |  | Description |
| `FiscalYear` | varchar |  | Year |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](#c_calendar) | matches C_Calendar_ID |

## C_Period

Fiscal periods

**Primary key:** `C_Period_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Period_ID` | numeric | 10 | Record number (primary key) |
| `C_Year_ID` | numeric | 10 | Year |
| `EndDate` | timestamp |  | End Date |
| `Name` | varchar |  | Name |
| `PeriodNo` | numeric | 10 | Period No |
| `PeriodType` | varchar |  | Period Type (`A` adjustment period, `S` standard calendar period) |
| `StartDate` | timestamp |  | Start Date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Year_ID` | [`C_Year`](#c_year) | matches C_Year_ID |

## C_PeriodControl

Period opening and closing by document type

**Primary key:** `C_PeriodControl_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_PeriodControl_ID` | numeric | 10 | Record number (primary key) |
| `C_Period_ID` | numeric | 10 | Period |
| `DocBaseType` | varchar |  | Document Base Type |
| `PeriodAction` | varchar |  | Period Action |
| `PeriodStatus` | varchar |  | Period Status (`C` closed, `D` document closed, `N` never opened, `O` open, `P` permanently closed) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Period_ID` | [`C_Period`](#c_period) | matches C_Period_ID |

## C_NonBusinessDay

Non-business days

**Primary key:** `C_NonBusinessDay_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_NonBusinessDay_ID` | numeric | 10 | Record number (primary key) |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `C_Country_ID` | numeric | 10 | Country |
| `Date1` | timestamp |  | Date |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](#c_calendar) | matches C_Calendar_ID |
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | matches C_Country_ID |

## C_Activity

Activities

**Primary key:** `C_Activity_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Activity_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_CostCenter

Cost centres

**Primary key:** `C_CostCenter_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_CostCenter_ID` | numeric | 10 | Record number (primary key) |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_Department

Departments

**Primary key:** `C_Department_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Department_ID` | numeric | 10 | Record number (primary key) |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_Currency

Currencies

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_Currency_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Currency_ID` | numeric | 10 | Record number (primary key) |
| `CostingPrecision` | numeric | 10 | Costing Precision |
| `CurSymbol` | varchar |  | Symbol |
| `Description` | varchar |  | Description |
| `ISO_Code` | varchar |  | ISO Currency Code |
| `StdPrecision` | numeric | 10 | Standard Precision |

## C_Currency_Acct

Exchange gain and loss accounts

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Currency_ID` | numeric | 10 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](#c_acctschema) | matches C_AcctSchema_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |

## C_Conversion_Rate

Exchange rates

**Primary key:** `C_Conversion_Rate_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_Conversion_Rate_ID` | numeric | 10 | Record number (primary key) |
| `C_ConversionType_ID` | numeric | 10 | Currency Type |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_Currency_ID_To` | numeric | 10 | Currency To |
| `DivideRate` | numeric |  | Divide Rate |
| `MultiplyRate` | numeric |  | Multiply Rate |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](#c_conversiontype) | matches C_ConversionType_ID |
| `C_Currency_ID` | [`C_Currency`](#c_currency) | matches C_Currency_ID |
| `C_Currency_ID_To` | [`C_Currency`](#c_currency) | matches C_Currency_ID |

## C_ConversionType

Rate types

**Primary key:** `C_ConversionType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_ConversionType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_DocType

Document types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DocType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DocType_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `C_DocTypeDifference_ID` | numeric | 10 | Difference Document |
| `C_DocTypeInvoice_ID` | numeric | 10 | Document Type for Invoice |
| `C_DocTypeProforma_ID` | numeric | 10 | Document Type for ProForma |
| `C_DocTypeShipment_ID` | numeric | 10 | Document Type for Shipment |
| `Description` | varchar |  | Description |
| `DocBaseType` | varchar |  | Document base type (`SOO` sales order, `POO` purchase order, `ARI` customer invoice, `ARC` customer credit memo, `API` vendor invoice, `APC` vendor credit memo, `ARR` receipt, `APP` payment, `MMS` shipment, `MMR` material receipt, `MMI` inventory, `MMM` movement, `GLJ` GL journal) |
| `DocNoSequence_ID` | numeric | 10 | Document Sequence |
| `DocSubTypeInv` | varchar |  | Inv Sub Type (`CA` cost adjustment, `IU` internal use inventory, `PI` physical inventory) |
| `DocSubTypeSO` | varchar |  | SO Sub Type (`OB` quotation, `ON` proposal, `PR` prepay order, `RM` return material, `SO` standard order, `WI` on credit order, `WP` warehouse order, `WR` POS order) |
| `DocumentCopies` | numeric | 10 | Document Copies |
| `DocumentNote` | varchar |  | Document Note |
| `GL_Category_ID` | numeric | 10 | GL Category |
| `HasCharges` | char | 1 | Charges |
| `IsAutoGenerateInout` | char | 1 | Generate Shipment |
| `IsAutoGenerateInvoice` | char | 1 | Generate Invoice |
| `IsDefault` | char | 1 | Default |
| `IsDefaultCounterDoc` | char | 1 | Default Counter Document |
| `IsDocNoControlled` | char | 1 | Document is Number Controlled |
| `IsInTransit` | char | 1 | In Transit |
| `IsIndexed` | char | 1 | Indexed |
| `IsPickQAConfirm` | char | 1 | Pick/QA Confirmation |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsShipConfirm` | char | 1 | Ship/Receipt Confirmation |
| `Name` | varchar |  | Name |
| `PrintName` | varchar |  | Print Text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |
| `DocNoSequence_ID` | [`AD_Sequence`](17-sistem.md#ad_sequence) | matches AD_Sequence_ID |
| `GL_Category_ID` | [`GL_Category`](#gl_category) | matches GL_Category_ID |

## C_DocTypeCounter

Counter document rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `C_DocTypeCounter_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DocTypeCounter_ID` | numeric | 10 | Record number (primary key) |
| `C_DocType_ID` | numeric | 10 | Document Type |
| `Counter_C_DocType_ID` | numeric | 10 | Counter Document Type |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `IsValid` | char | 1 | Valid |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |
| `Counter_C_DocType_ID` | [`C_DocType`](#c_doctype) | matches C_DocType_ID |

## C_DocBaseGroup

Document base type groups

**Primary key:** `C_DocBaseGroup_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DocBaseGroup_ID` | numeric | 10 | Record number (primary key) |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## C_DocBaseGroupLine

Document base types of a group

**Primary key:** `C_DocBaseGroupLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `C_DocBaseGroupLine_ID` | numeric | 10 | Record number (primary key) |
| `C_DocBaseGroup_ID` | numeric | 10 | Document Base Type Group |
| `DocBaseType` | varchar |  | Document Base Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_DocBaseGroup_ID` | [`C_DocBaseGroup`](#c_docbasegroup) | matches C_DocBaseGroup_ID |
