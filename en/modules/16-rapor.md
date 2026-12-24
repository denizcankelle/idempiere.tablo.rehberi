# Financial Reports and Goals

[← Home](../README.md) · [Türkçe](../../moduller/16-rapor.md) · 20 tables

| Table | Description |
|---|---|
| [`PA_Report`](#pa_report) | Financial reports |
| [`PA_ReportLineSet`](#pa_reportlineset) | Report line sets |
| [`PA_ReportLine`](#pa_reportline) | Report lines |
| [`PA_ReportColumnSet`](#pa_reportcolumnset) | Report column sets |
| [`PA_ReportColumn`](#pa_reportcolumn) | Report columns |
| [`PA_ReportSource`](#pa_reportsource) | Accounts of a report line |
| [`PA_ReportCube`](#pa_reportcube) | Report cubes |
| [`PA_Hierarchy`](#pa_hierarchy) | Reporting hierarchies |
| [`PA_Goal`](#pa_goal) | Performance goals |
| [`PA_GoalRestriction`](#pa_goalrestriction) | Restrictions of a goal |
| [`PA_Measure`](#pa_measure) | Performance measures |
| [`PA_MeasureCalc`](#pa_measurecalc) | Measure calculations |
| [`PA_Achievement`](#pa_achievement) | Achievements |
| [`PA_Benchmark`](#pa_benchmark) | Benchmarks |
| [`PA_BenchmarkData`](#pa_benchmarkdata) | Benchmark data |
| [`PA_Ratio`](#pa_ratio) | Financial ratios |
| [`PA_RatioElement`](#pa_ratioelement) | Elements of a ratio |
| [`PA_SLA_Criteria`](#pa_sla_criteria) | Service level criteria |
| [`PA_SLA_Goal`](#pa_sla_goal) | Service level goals |
| [`PA_SLA_Measure`](#pa_sla_measure) | Service level measures |

## PA_Report

Financial reports

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_Report_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Report_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `PA_ReportColumnSet_ID` | numeric | 10 | Report Column Set |
| `PA_ReportCube_ID` | numeric | 10 | Report Cube |
| `PA_ReportLineSet_ID` | numeric | 10 | Report Line Set |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |
| `PA_ReportColumnSet_ID` | [`PA_ReportColumnSet`](#pa_reportcolumnset) | matches PA_ReportColumnSet_ID |
| `PA_ReportCube_ID` | [`PA_ReportCube`](#pa_reportcube) | matches PA_ReportCube_ID |
| `PA_ReportLineSet_ID` | [`PA_ReportLineSet`](#pa_reportlineset) | matches PA_ReportLineSet_ID |

## PA_ReportLineSet

Report line sets

**Primary key:** `PA_ReportLineSet_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportLineSet_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## PA_ReportLine

Report lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_ReportLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportLine_ID` | numeric | 10 | Record number (primary key) |
| `CalculationType` | varchar |  | Calculation |
| `Description` | varchar |  | Description |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `IsPrinted` | char | 1 | Printed |
| `Multiplier` | numeric |  | Multiplier |
| `Name` | varchar |  | Name |
| `Oper_1_ID` | numeric | 10 | Operand 1 |
| `Oper_2_ID` | numeric | 10 | Operand 2 |
| `PAAmountType` | varchar |  | Amount Type (`B` balance (expected sign), `C` credit only, `D` debit only, `Q` quantity (expected sign), `R` quantity (accounted sign), `S` balance (accounted sign)) |
| `PAPeriodType` | varchar |  | Period Type (`N` natural, `P` period, `T` total, `Y` year) |
| `PA_ReportLineSet_ID` | numeric | 10 | Report Line Set |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `RoundFactor` | numeric | 10 | Round Factor |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GL_Budget_ID` | [`GL_Budget`](09-muhasebe.md#gl_budget) | matches GL_Budget_ID |
| `PA_ReportLineSet_ID` | [`PA_ReportLineSet`](#pa_reportlineset) | matches PA_ReportLineSet_ID |

## PA_ReportColumnSet

Report column sets

**Primary key:** `PA_ReportColumnSet_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportColumnSet_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## PA_ReportColumn

Report columns

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_ReportColumn_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportColumn_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Currency_ID` | numeric | 10 | Currency |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `C_Location_ID` | numeric | 10 | Address |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `CalculationType` | varchar |  | Calculation |
| `ColumnType` | varchar |  | Column Type |
| `CurrencyType` | varchar |  | Currency Type |
| `Description` | varchar |  | Description |
| `ElementType` | varchar |  | Type |
| `Factor` | varchar |  | Multiplier |
| `FormatPattern` | varchar |  | Format Pattern |
| `GL_Budget_ID` | numeric | 10 | Budget |
| `IsPrinted` | char | 1 | Printed |
| `M_Product_ID` | numeric | 10 | Product |
| `Multiplier` | numeric |  | Multiplier |
| `Name` | varchar |  | Name |
| `Oper_1_ID` | numeric | 10 | Operand 1 |
| `Oper_2_ID` | numeric | 10 | Operand 2 |
| `Org_ID` | numeric | 10 | Organization |
| `PAAmountType` | varchar |  | Amount Type (`B` balance (expected sign), `C` credit only, `D` debit only, `Q` quantity (expected sign), `R` quantity (accounted sign), `S` balance (accounted sign)) |
| `PAPeriodType` | varchar |  | Period Type (`N` natural, `P` period, `T` total, `Y` year) |
| `PA_ReportColumnSet_ID` | numeric | 10 | Report Column Set |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `RoundFactor` | numeric | 10 | Round Factor |
| `SeqNo` | numeric | 10 | Sequence |
| `UserElement1_ID` | numeric | 10 | User Column 1 |
| `UserElement2_ID` | numeric | 10 | User Column 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `C_ElementValue_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `GL_Budget_ID` | [`GL_Budget`](09-muhasebe.md#gl_budget) | matches GL_Budget_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PA_ReportColumnSet_ID` | [`PA_ReportColumnSet`](#pa_reportcolumnset) | matches PA_ReportColumnSet_ID |

## PA_ReportSource

Accounts of a report line

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_ReportSource_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportSource_ID` | numeric | 10 | Record number (primary key) |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_ElementValue_ID` | numeric | 10 | Account Element |
| `C_Location_ID` | numeric | 10 | Address |
| `C_Project_ID` | numeric | 10 | Project |
| `C_SalesRegion_ID` | numeric | 10 | Sales Region |
| `Description` | varchar |  | Description |
| `ElementType` | varchar |  | Type |
| `M_Product_ID` | numeric | 10 | Product |
| `Org_ID` | numeric | 10 | Organization |
| `PA_ReportLine_ID` | numeric | 10 | Report Line |
| `UserElement1_ID` | numeric | 10 | User Column 1 |
| `UserElement2_ID` | numeric | 10 | User Column 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_ElementValue_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | matches C_SalesRegion_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PA_ReportLine_ID` | [`PA_ReportLine`](#pa_reportline) | matches PA_ReportLine_ID |

## PA_ReportCube

Report cubes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_ReportCube_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_ReportCube_ID` | numeric | 10 | Record number (primary key) |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `Description` | varchar |  | Description |
| `LastRecalculated` | timestamp |  | Last Recalculated |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |

## PA_Hierarchy

Reporting hierarchies

**Primary key:** `PA_Hierarchy_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Hierarchy_ID` | numeric | 10 | Record number (primary key) |
| `AD_Tree_Account_ID` | numeric | 10 | Account Tree |
| `AD_Tree_Activity_ID` | numeric | 10 | Activity Tree |
| `AD_Tree_BPartner_ID` | numeric | 10 | BPartner Tree |
| `AD_Tree_Campaign_ID` | numeric | 10 | Campaign Tree |
| `AD_Tree_Org_ID` | numeric | 10 | Organization Tree |
| `AD_Tree_Product_ID` | numeric | 10 | Product Tree |
| `AD_Tree_Project_ID` | numeric | 10 | Project Tree |
| `AD_Tree_SalesRegion_ID` | numeric | 10 | Sales Region Tree |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_Account_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Activity_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_BPartner_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Campaign_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Product_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Project_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_SalesRegion_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |

## PA_Goal

Performance goals

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_Goal_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Goal_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `DateFrom` | timestamp |  | Date From |
| `DateLastRun` | timestamp |  | Date Last Run |
| `DateTo` | timestamp |  | Date To |
| `Description` | varchar |  | Description |
| `IsSummary` | char | 1 | Summary Level |
| `MeasureActual` | numeric |  | Measure Actual |
| `MeasureTarget` | numeric |  | Measure Target |
| `Name` | varchar |  | Name |
| `Note` | varchar |  | Note |
| `PA_Measure_ID` | numeric | 10 | Measure |
| `RelativeWeight` | numeric |  | Relative Weight |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `PA_Measure_ID` | [`PA_Measure`](#pa_measure) | matches PA_Measure_ID |

## PA_GoalRestriction

Restrictions of a goal

**Primary key:** `PA_GoalRestriction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_GoalRestriction_ID` | numeric | 10 | Record number (primary key) |
| `C_BP_Group_ID` | numeric | 10 | Business Partner Group |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `GoalRestrictionType` | varchar |  | Restriction Type |
| `M_Product_Category_ID` | numeric | 10 | Product Category |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |
| `Org_ID` | numeric | 10 | Organization |
| `PA_Goal_ID` | numeric | 10 | Measure Target |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | matches C_BP_Group_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | matches M_Product_Category_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `PA_Goal_ID` | [`PA_Goal`](#pa_goal) | matches PA_Goal_ID |

## PA_Measure

Performance measures

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_Measure_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Measure_ID` | numeric | 10 | Record number (primary key) |
| `C_ProjectType_ID` | numeric | 10 | Project Type |
| `Description` | varchar |  | Description |
| `ManualNote` | varchar |  | Note |
| `MeasureDataType` | varchar |  | Measure Data Type |
| `MeasureType` | varchar |  | Measure Type |
| `Name` | varchar |  | Name |
| `PA_Benchmark_ID` | numeric | 10 | Benchmark |
| `PA_Hierarchy_ID` | numeric | 10 | Reporting Hierarchy |
| `PA_MeasureCalc_ID` | numeric | 10 | Measure Calculation |
| `PA_Ratio_ID` | numeric | 10 | Ratio |
| `R_RequestType_ID` | numeric | 10 | Request Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_ProjectType_ID` | [`C_ProjectType`](13-proje.md#c_projecttype) | matches C_ProjectType_ID |
| `PA_Benchmark_ID` | [`PA_Benchmark`](#pa_benchmark) | matches PA_Benchmark_ID |
| `PA_Hierarchy_ID` | [`PA_Hierarchy`](#pa_hierarchy) | matches PA_Hierarchy_ID |
| `PA_MeasureCalc_ID` | [`PA_MeasureCalc`](#pa_measurecalc) | matches PA_MeasureCalc_ID |
| `PA_Ratio_ID` | [`PA_Ratio`](#pa_ratio) | matches PA_Ratio_ID |
| `R_RequestType_ID` | [`R_RequestType`](14-talep.md#r_requesttype) | matches R_RequestType_ID |

## PA_MeasureCalc

Measure calculations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_MeasureCalc_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_MeasureCalc_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `DateColumn` | varchar |  | Date Column |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |
| `OrgColumn` | varchar |  | Org Column |
| `SelectClause` | varchar |  | Sql SELECT |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## PA_Achievement

Achievements

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_Achievement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Achievement_ID` | numeric | 10 | Record number (primary key) |
| `DateDoc` | timestamp |  | Document Date |
| `Description` | varchar |  | Description |
| `IsAchieved` | char | 1 | Achieved |
| `Name` | varchar |  | Name |
| `Note` | varchar |  | Note |
| `PA_Measure_ID` | numeric | 10 | Measure |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PA_Measure_ID` | [`PA_Measure`](#pa_measure) | matches PA_Measure_ID |

## PA_Benchmark

Benchmarks

**Primary key:** `PA_Benchmark_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Benchmark_ID` | numeric | 10 | Record number (primary key) |
| `AccumulationType` | varchar |  | Accumulation Type (`A` average, `S` sum) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## PA_BenchmarkData

Benchmark data

**Primary key:** `PA_BenchmarkData_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_BenchmarkData_ID` | numeric | 10 | Record number (primary key) |
| `BenchmarkDate` | timestamp |  | Date |
| `BenchmarkValue` | numeric |  | Value |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `PA_Benchmark_ID` | numeric | 10 | Benchmark |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PA_Benchmark_ID` | [`PA_Benchmark`](#pa_benchmark) | matches PA_Benchmark_ID |

## PA_Ratio

Financial ratios

**Primary key:** `PA_Ratio_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_Ratio_ID` | numeric | 10 | Record number (primary key) |
| `C_AcctSchema_ID` | numeric | 10 | Accounting Schema |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |

## PA_RatioElement

Elements of a ratio

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `PA_RatioElement_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_RatioElement_ID` | numeric | 10 | Record number (primary key) |
| `Account_ID` | numeric | 10 | Account |
| `ConstantValue` | numeric |  | Constant Value |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `PA_MeasureCalc_ID` | numeric | 10 | Measure Calculation |
| `PA_Ratio_ID` | numeric | 10 | Ratio |
| `PostingType` | varchar |  | Posting Type (`A` actual, `B` budget, `E` commitment, `R` reservation, `S` statistical) |
| `RatioElementType` | varchar |  | Element Type |
| `RatioOperand` | varchar |  | Operand (`D` divide, `M` multiply, `N` minus, `P` plus) |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | matches C_ElementValue_ID |
| `PA_MeasureCalc_ID` | [`PA_MeasureCalc`](#pa_measurecalc) | matches PA_MeasureCalc_ID |
| `PA_Ratio_ID` | [`PA_Ratio`](#pa_ratio) | matches PA_Ratio_ID |

## PA_SLA_Criteria

Service level criteria

**Primary key:** `PA_SLA_Criteria_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_SLA_Criteria_ID` | numeric | 10 | Record number (primary key) |
| `Classname` | varchar |  | Classname |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsManual` | char | 1 | Manual |
| `Name` | varchar |  | Name |

## PA_SLA_Goal

Service level goals

**Primary key:** `PA_SLA_Goal_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_SLA_Goal_ID` | numeric | 10 | Record number (primary key) |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `DateLastRun` | timestamp |  | Date Last Run |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `MeasureActual` | numeric |  | Measure Actual |
| `MeasureTarget` | numeric |  | Measure Target |
| `Name` | varchar |  | Name |
| `PA_SLA_Criteria_ID` | numeric | 10 | SLA Criteria |
| `Processed` | char | 1 | Processed |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `PA_SLA_Criteria_ID` | [`PA_SLA_Criteria`](#pa_sla_criteria) | matches PA_SLA_Criteria_ID |

## PA_SLA_Measure

Service level measures

**Primary key:** `PA_SLA_Measure_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PA_SLA_Measure_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `DateTrx` | timestamp |  | Transaction Date |
| `Description` | varchar |  | Description |
| `MeasureActual` | numeric |  | Measure Actual |
| `PA_SLA_Goal_ID` | numeric | 10 | SLA Goal |
| `Processed` | char | 1 | Processed |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `PA_SLA_Goal_ID` | [`PA_SLA_Goal`](#pa_sla_goal) | matches PA_SLA_Goal_ID |
