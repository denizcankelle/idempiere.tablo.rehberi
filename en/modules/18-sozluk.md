# Application Dictionary and Workflow

[← Home](../README.md) · [Türkçe](../../moduller/18-sozluk.md) · 46 tables

| Table | Description |
|---|---|
| [`AD_Table`](#ad_table) | Table definitions |
| [`AD_Column`](#ad_column) | Column definitions |
| [`AD_Element`](#ad_element) | Field name and description elements |
| [`AD_Reference`](#ad_reference) | Field type and list definitions |
| [`AD_Ref_List`](#ad_ref_list) | List values (code and name) |
| [`AD_Ref_Table`](#ad_ref_table) | Table references |
| [`AD_Val_Rule`](#ad_val_rule) | Dynamic validation rules |
| [`AD_Window`](#ad_window) | Windows |
| [`AD_Tab`](#ad_tab) | Window tabs |
| [`AD_Field`](#ad_field) | Fields of a tab |
| [`AD_FieldGroup`](#ad_fieldgroup) | Field groups |
| [`AD_Form`](#ad_form) | Special forms |
| [`AD_InfoWindow`](#ad_infowindow) | Info windows |
| [`AD_InfoColumn`](#ad_infocolumn) | Columns of an info window |
| [`AD_StatusLine`](#ad_statusline) | Status lines |
| [`AD_Menu`](#ad_menu) | Menu |
| [`AD_Tree`](#ad_tree) | Trees |
| [`AD_TreeNode`](#ad_treenode) | Tree nodes |
| [`AD_TreeNodeBP`](#ad_treenodebp) | Nodes of the business partner tree |
| [`AD_TreeNodePR`](#ad_treenodepr) | Nodes of the product tree |
| [`AD_Message`](#ad_message) | Program messages |
| [`AD_Language`](#ad_language) | Languages |
| [`AD_EntityType`](#ad_entitytype) | Entity types (owner modules) |
| [`AD_Process`](#ad_process) | Processes and reports |
| [`AD_Process_Para`](#ad_process_para) | Process parameters |
| [`AD_PInstance`](#ad_pinstance) | Process run records |
| [`AD_PInstance_Para`](#ad_pinstance_para) | Parameters of a process run |
| [`AD_PInstance_Log`](#ad_pinstance_log) | Result lines of a process run |
| [`AD_Rule`](#ad_rule) | Script rules |
| [`AD_Task`](#ad_task) | Operating system tasks |
| [`AD_PrintFormat`](#ad_printformat) | Print formats |
| [`AD_PrintFormatItem`](#ad_printformatitem) | Items of a print format |
| [`AD_PrintForm`](#ad_printform) | Print format choices of documents |
| [`AD_ReportView`](#ad_reportview) | Report views |
| [`AD_ImpFormat`](#ad_impformat) | Import formats |
| [`AD_ImpFormat_Row`](#ad_impformat_row) | Fields of an import format |
| [`AD_Workflow`](#ad_workflow) | Workflow and routing definitions |
| [`AD_WF_Node`](#ad_wf_node) | Workflow nodes and routing operations |
| [`AD_WF_NodeNext`](#ad_wf_nodenext) | Transitions between nodes |
| [`AD_WF_NextCondition`](#ad_wf_nextcondition) | Transition conditions |
| [`AD_WF_Process`](#ad_wf_process) | Running workflows |
| [`AD_WF_Activity`](#ad_wf_activity) | Workflow activities (approvals) |
| [`AD_WF_ActivityResult`](#ad_wf_activityresult) | Results of a workflow activity |
| [`AD_WF_EventAudit`](#ad_wf_eventaudit) | Workflow event history |
| [`AD_WF_Responsible`](#ad_wf_responsible) | Workflow responsibles |
| [`AD_WorkflowProcessor`](#ad_workflowprocessor) | Workflow processors |

## AD_Table

Table definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Table_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Table_ID` | numeric | 10 | Record number (primary key) |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `AD_Window_ID` | numeric | 10 | Window |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsChangeLog` | char | 1 | Maintain Change Log |
| `IsDeleteable` | char | 1 | Records deletable |
| `IsHighVolume` | char | 1 | High Volume |
| `IsView` | char | 1 | View |
| `LoadSeq` | numeric | 10 | Sequence |
| `Name` | varchar |  | Name |
| `PO_Window_ID` | numeric | 10 | PO Window |
| `TableName` | varchar |  | DB Table Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | matches AD_Val_Rule_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |
| `PO_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |

## AD_Column

Column definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Column_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Column_ID` | numeric | 10 | Record number (primary key) |
| `AD_Element_ID` | numeric | 10 | System Element |
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `Callout` | varchar |  | Callout |
| `ColumnName` | varchar |  | DB Column Name |
| `ColumnSQL` | varchar |  | Column SQL |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `FieldLength` | numeric | 10 | Length |
| `FormatPattern` | varchar |  | Format Pattern |
| `Help` | varchar |  | Comment/Help |
| `IsAllowCopy` | char | 1 | Allow Copy |
| `IsAlwaysUpdateable` | char | 1 | Always Updatable |
| `IsEncrypted` | varchar |  | Encrypted |
| `IsHtml` | char | 1 | HTML |
| `IsIdentifier` | char | 1 | Identifier |
| `IsKey` | char | 1 | Key column |
| `IsMandatory` | char | 1 | Mandatory |
| `IsParent` | char | 1 | Parent link column |
| `IsSelectionColumn` | char | 1 | Selection Column |
| `IsUpdateable` | char | 1 | Updatable |
| `MandatoryLogic` | varchar |  | Mandatory Logic |
| `Name` | varchar |  | Name |
| `Placeholder` | varchar |  | Placeholder |
| `ReadOnlyLogic` | varchar |  | Read Only Logic |
| `SeqNo` | numeric | 10 | Sequence |
| `VFormat` | varchar |  | Value Format |
| `ValueMax` | varchar |  | Max Value |
| `ValueMin` | varchar |  | Min Value |
| `Version` | numeric |  | Version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | matches AD_Element_ID |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | matches AD_Val_Rule_ID |

## AD_Element

Field name and description elements

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Element_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Element_ID` | numeric | 10 | Record number (primary key) |
| `ColumnName` | varchar |  | DB Column Name |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Placeholder` | varchar |  | Placeholder |
| `PrintName` | varchar |  | Print Text |

## AD_Reference

Field type and list definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Reference_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Reference_ID` | numeric | 10 | Record number (primary key) |
| `AD_Element_ID` | numeric | 10 | System Element |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `VFormat` | varchar |  | Value Format |
| `ValidationType` | varchar |  | Validation type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | matches AD_Element_ID |

## AD_Ref_List

List values (code and name)

**Primary key:** `AD_Ref_List_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Ref_List_ID` | numeric | 10 | Record number (primary key) |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |

## AD_Ref_Table

Table references

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Key` | numeric | 10 | Key column |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Window_ID` | numeric | 10 | Window |
| `EntityType` | varchar |  | Entity Type |
| `OrderByClause` | varchar |  | Sql ORDER BY |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Key` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |

## AD_Val_Rule

Dynamic validation rules

**Primary key:** `AD_Val_Rule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Val_Rule_ID` | numeric | 10 | Record number (primary key) |
| `Code` | varchar |  | Validation code |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |
| `Type` | varchar |  | Type |

## AD_Window

Windows

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Window_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Window_ID` | numeric | 10 | Record number (primary key) |
| `AD_Image_ID` | numeric | 10 | Image |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsBetaFunctionality` | char | 1 | Beta Functionality |
| `IsDefault` | char | 1 | Default |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | matches AD_Image_ID |

## AD_Tab

Window tabs

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Tab_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Tab_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AD_Image_ID` | numeric | 10 | Image |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Window_ID` | numeric | 10 | Window |
| `Description` | varchar |  | Description |
| `DisplayLogic` | varchar |  | Display Logic |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsHighVolume` | varchar |  | High Volume (`N` no, `Y` yes) |
| `IsReadOnly` | char | 1 | Read Only |
| `MaxQueryRecords` | numeric | 10 | Max Query Records |
| `Name` | varchar |  | Name |
| `OrderByClause` | varchar |  | Sql ORDER BY |
| `ReadOnlyLogic` | varchar |  | Read Only Logic |
| `SeqNo` | numeric | 10 | Sequence |
| `TabLevel` | numeric | 10 | Tab Level |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | matches AD_Image_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |

## AD_Field

Fields of a tab

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Field_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Field_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_FieldGroup_ID` | numeric | 10 | Field Group |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Tab_ID` | numeric | 10 | Tab |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `ColumnSQL` | varchar |  | Column SQL |
| `ColumnSpan` | numeric | 10 | Column Span |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `DisplayLength` | numeric | 10 | Display Length |
| `DisplayLogic` | varchar |  | Display Logic |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsAllowCopy` | varchar |  | Allow Copy (`N` no, `Y` yes) |
| `IsAlwaysUpdateable` | varchar |  | Always Updatable (`N` no, `Y` yes) |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsDisplayed` | char | 1 | Displayed |
| `IsEncrypted` | char | 1 | Encrypted |
| `IsHtml` | varchar |  | HTML (`N` no, `Y` yes) |
| `IsMandatory` | varchar |  | Mandatory (`N` no, `Y` yes) |
| `IsReadOnly` | char | 1 | Read Only |
| `IsSameLine` | char | 1 | Same Line |
| `IsSelectionColumn` | varchar |  | Selection Column (`N` no, `Y` yes) |
| `IsUpdateable` | varchar |  | Updatable (`N` no, `Y` yes) |
| `MandatoryLogic` | varchar |  | Mandatory Logic |
| `Name` | varchar |  | Name |
| `NumLines` | numeric | 10 | Number of Lines |
| `Placeholder` | varchar |  | Placeholder |
| `ReadOnlyLogic` | varchar |  | Read Only Logic |
| `SeqNo` | numeric | 10 | Sequence |
| `SortNo` | numeric |  | Record Sort No |
| `VFormat` | varchar |  | Value Format |
| `XPosition` | numeric | 10 | X Position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_FieldGroup_ID` | [`AD_FieldGroup`](#ad_fieldgroup) | matches AD_FieldGroup_ID |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Tab_ID` | [`AD_Tab`](#ad_tab) | matches AD_Tab_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | matches AD_Val_Rule_ID |

## AD_FieldGroup

Field groups

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_FieldGroup_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_FieldGroup_ID` | numeric | 10 | Record number (primary key) |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |

## AD_Form

Special forms

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Form_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Form_ID` | numeric | 10 | Record number (primary key) |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Classname` | varchar |  | Classname |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `ImageURL` | varchar |  | Image URL |
| `IsBetaFunctionality` | char | 1 | Beta Functionality |
| `Name` | varchar |  | Name |

## AD_InfoWindow

Info windows

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_InfoWindow_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_InfoWindow_ID` | numeric | 10 | Record number (primary key) |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Window_ID` | numeric | 10 | Window |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `FromClause` | varchar |  | Sql FROM |
| `Help` | varchar |  | Comment/Help |
| `ImageURL` | varchar |  | Image URL |
| `IsDefault` | char | 1 | Default |
| `IsValid` | char | 1 | Valid |
| `MaxQueryRecords` | numeric | 10 | Max Query Records |
| `Name` | varchar |  | Name |
| `OrderByClause` | varchar |  | Sql ORDER BY |
| `PO_Window_ID` | numeric | 10 | PO Window |
| `SeqNo` | numeric | 10 | Sequence |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |
| `PO_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |

## AD_InfoColumn

Columns of an info window

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_InfoColumn_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_InfoColumn_ID` | numeric | 10 | Record number (primary key) |
| `AD_Element_ID` | numeric | 10 | System Element |
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `ColumnName` | varchar |  | DB Column Name |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `DisplayLogic` | varchar |  | Display Logic |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsDisplayed` | char | 1 | Displayed |
| `IsIdentifier` | char | 1 | Identifier |
| `IsKey` | char | 1 | Key column |
| `IsMandatory` | char | 1 | Mandatory |
| `IsRange` | char | 1 | Range |
| `IsReadOnly` | char | 1 | Read Only |
| `Name` | varchar |  | Name |
| `Placeholder` | varchar |  | Placeholder |
| `SelectClause` | varchar |  | Sql SELECT |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | matches AD_Element_ID |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | matches AD_Val_Rule_ID |

## AD_StatusLine

Status lines

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_StatusLine_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_StatusLine_ID` | numeric | 10 | Record number (primary key) |
| `AD_Message_ID` | numeric | 10 | Message |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | matches AD_Message_ID |

## AD_Menu

Menu

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Menu_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Menu_ID` | numeric | 10 | Record number (primary key) |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Task_ID` | numeric | 10 | OS Task |
| `AD_Window_ID` | numeric | 10 | Window |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Action` | varchar |  | Action |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsReadOnly` | char | 1 | Read Only |
| `IsSOTrx` | char | 1 | Sales Transaction |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](#ad_form) | matches AD_Form_ID |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Task_ID` | [`AD_Task`](#ad_task) | matches AD_Task_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |

## AD_Tree

Trees

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Tree_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |

## AD_TreeNode

Tree nodes

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Tree |
| `Node_ID` | numeric | 10 | Node |
| `Parent_ID` | numeric | 10 | Parent |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | matches AD_Tree_ID |

## AD_TreeNodeBP

Nodes of the business partner tree

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Tree |
| `Node_ID` | numeric | 10 | Node |
| `Parent_ID` | numeric | 10 | Parent |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | matches AD_Tree_ID |

## AD_TreeNodePR

Nodes of the product tree

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Tree_ID` | numeric | 10 | Tree |
| `Node_ID` | numeric | 10 | Node |
| `Parent_ID` | numeric | 10 | Parent |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_ID` | [`AD_Tree`](#ad_tree) | matches AD_Tree_ID |

## AD_Message

Program messages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Message_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Message_ID` | numeric | 10 | Record number (primary key) |
| `EntityType` | varchar |  | Entity Type |
| `MsgTip` | varchar |  | Message Tip |
| `MsgType` | varchar |  | Message Type |
| `Value` | varchar |  | Search Key |

## AD_Language

Languages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Language_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Language_ID` | numeric | 10 | Record number (primary key) |
| `AD_Language` | varchar |  | Language |
| `AD_PrintPaper_ID` | numeric | 10 | Print Paper |
| `CountryCode` | varchar |  | ISO Country Code |
| `IsBaseLanguage` | char | 1 | Base Language |
| `IsDecimalPoint` | char | 1 | Decimal Point |
| `IsSystemLanguage` | char | 1 | System Language |
| `LanguageISO` | varchar |  | ISO Language Code |
| `Name` | varchar |  | Name |
| `PrintName` | varchar |  | Print Text |

## AD_EntityType

Entity types (owner modules)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_EntityType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_EntityType_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Version` | varchar |  | Version |

## AD_Process

Processes and reports

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Process_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Process_ID` | numeric | 10 | Record number (primary key) |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `AD_ReportView_ID` | numeric | 10 | Report View |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Classname` | varchar |  | Classname |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `FileNamePattern` | varchar |  | File Name Pattern |
| `Help` | varchar |  | Comment/Help |
| `IsBetaFunctionality` | char | 1 | Beta Functionality |
| `IsReport` | char | 1 | Report |
| `Name` | varchar |  | Name |
| `ProcedureName` | varchar |  | Procedure |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](#ad_form) | matches AD_Form_ID |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | matches AD_PrintFormat_ID |
| `AD_ReportView_ID` | [`AD_ReportView`](#ad_reportview) | matches AD_ReportView_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |

## AD_Process_Para

Process parameters

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Process_Para_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Process_Para_ID` | numeric | 10 | Record number (primary key) |
| `AD_Element_ID` | numeric | 10 | System Element |
| `AD_FieldGroup_ID` | numeric | 10 | Field Group |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `ColumnName` | varchar |  | DB Column Name |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `DisplayLogic` | varchar |  | Display Logic |
| `EntityType` | varchar |  | Entity Type |
| `FieldLength` | numeric | 10 | Length |
| `Help` | varchar |  | Comment/Help |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsEncrypted` | char | 1 | Encrypted |
| `IsMandatory` | char | 1 | Mandatory |
| `IsRange` | char | 1 | Range |
| `MandatoryLogic` | varchar |  | Mandatory Logic |
| `Name` | varchar |  | Name |
| `Placeholder` | varchar |  | Placeholder |
| `ReadOnlyLogic` | varchar |  | Read Only Logic |
| `SeqNo` | numeric | 10 | Sequence |
| `VFormat` | varchar |  | Value Format |
| `ValueMax` | varchar |  | Max Value |
| `ValueMin` | varchar |  | Min Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Element_ID` | [`AD_Element`](#ad_element) | matches AD_Element_ID |
| `AD_FieldGroup_ID` | [`AD_FieldGroup`](#ad_fieldgroup) | matches AD_FieldGroup_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Reference_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](#ad_reference) | matches AD_Reference_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](#ad_val_rule) | matches AD_Val_Rule_ID |

## AD_PInstance

Process run records

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_PInstance_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | Record number (primary key) |
| `AD_Language_ID` | numeric | 10 | Language ID |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Session_ID` | numeric | 10 | Session |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `ErrorMsg` | varchar |  | Error Msg |
| `IsSummary` | char | 1 | Summary Level |
| `JsonData` | varchar |  | JSON Data |
| `Name` | varchar |  | Name |
| `NotificationType` | varchar |  | Notification Type |
| `Record_ID` | numeric | 10 | Record ID |
| `ReportType` | varchar |  | Report Type |
| `Result` | numeric | 10 | Result |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Language_ID` | [`AD_Language`](#ad_language) | matches AD_Language_ID |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | matches AD_PrintFormat_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Session_ID` | [`AD_Session`](17-sistem.md#ad_session) | matches AD_Session_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## AD_PInstance_Para

Parameters of a process run

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | Process Instance |
| `Info` | varchar |  | Info |
| `P_Date` | timestamp |  | Process Date |
| `P_Number` | numeric |  | Process Number |
| `ParameterName` | varchar |  | Parameter Name |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PInstance_ID` | [`AD_PInstance`](#ad_pinstance) | matches AD_PInstance_ID |

## AD_PInstance_Log

Result lines of a process run

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PInstance_ID` | numeric | 10 | Process Instance |
| `AD_Table_ID` | numeric | 10 | Table |
| `JsonData` | varchar |  | JSON Data |
| `Log_ID` | numeric | 10 | Log |
| `PInstanceLogType` | varchar |  | Log Type |
| `P_Date` | timestamp |  | Process Date |
| `P_Msg` | varchar |  | Process Message |
| `P_Number` | numeric |  | Process Number |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PInstance_ID` | [`AD_PInstance`](#ad_pinstance) | matches AD_PInstance_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |

## AD_Rule

Script rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Rule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Rule_ID` | numeric | 10 | Record number (primary key) |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `EventType` | varchar |  | Event Type |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |
| `Script` | varchar |  | Script |
| `Value` | varchar |  | Search Key |

## AD_Task

Operating system tasks

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Task_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Task_ID` | numeric | 10 | Record number (primary key) |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## AD_PrintFormat

Print formats

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_PrintFormat_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PrintFormat_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `AD_PrintFont_ID` | numeric | 10 | Print Font |
| `AD_PrintPaper_ID` | numeric | 10 | Print Paper |
| `AD_ReportView_ID` | numeric | 10 | Report View |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Window_ID` | numeric | 10 | Window |
| `Description` | varchar |  | Description |
| `FileNamePattern` | varchar |  | File Name Pattern |
| `FooterMargin` | numeric | 10 | Footer Margin |
| `HeaderMargin` | numeric | 10 | Header Margin |
| `IsDefault` | char | 1 | Default |
| `IsForm` | char | 1 | Form |
| `Name` | varchar |  | Name |
| `PrinterName` | varchar |  | Printer Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_ReportView_ID` | [`AD_ReportView`](#ad_reportview) | matches AD_ReportView_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |

## AD_PrintFormatItem

Items of a print format

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_PrintFormatItem_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PrintFormatItem_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `AD_PrintFont_ID` | numeric | 10 | Print Font |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `DisplayLogic` | varchar |  | Display Logic |
| `FormatPattern` | varchar |  | Format Pattern |
| `ImageURL` | varchar |  | Image URL |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsPrinted` | char | 1 | Printed |
| `Name` | varchar |  | Name |
| `PrintName` | varchar |  | Print Text |
| `Script` | varchar |  | Script |
| `SeqNo` | numeric | 10 | Sequence |
| `SortNo` | numeric | 10 | Record Sort No |
| `XPosition` | numeric | 10 | X Position |
| `YPosition` | numeric | 10 | Y Position |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | matches AD_PrintFormat_ID |

## AD_PrintForm

Print format choices of documents

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_PrintForm_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PrintForm_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Invoice_PrintFormat_ID` | numeric | 10 | Invoice Print Format |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Invoice_PrintFormat_ID` | [`AD_PrintFormat`](#ad_printformat) | matches AD_PrintFormat_ID |

## AD_ReportView

Report views

**Primary key:** `AD_ReportView_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_ReportView_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |
| `OrderByClause` | varchar |  | Sql ORDER BY |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |

## AD_ImpFormat

Import formats

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_ImpFormat_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_ImpFormat_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |

## AD_ImpFormat_Row

Fields of an import format

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_ImpFormat_Row_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_ImpFormat_Row_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_ImpFormat_ID` | numeric | 10 | Import Format |
| `Callout` | varchar |  | Callout |
| `ConstantValue` | varchar |  | Constant Value |
| `DataType` | varchar |  | Data Type |
| `DecimalPoint` | varchar |  | Decimal Point |
| `Name` | varchar |  | Name |
| `Script` | varchar |  | Script |
| `SeqNo` | numeric | 10 | Sequence |
| `StartNo` | numeric | 10 | Start No |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_ImpFormat_ID` | [`AD_ImpFormat`](#ad_impformat) | matches AD_ImpFormat_ID |

## AD_Workflow

Workflow and routing definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Workflow_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Workflow_ID` | numeric | 10 | Record number (primary key) |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_WorkflowProcessor_ID` | numeric | 10 | Workflow Processor |
| `AccessLevel` | varchar |  | Data Access Level (`1` organization, `2` client only, `3` Client+Organization, `4` system only, `6` System+Client, `7` all) |
| `Author` | varchar |  | Author |
| `Cost` | numeric |  | Cost |
| `Description` | varchar |  | Description |
| `DocumentNo` | varchar |  | Document No |
| `Duration` | numeric | 10 | Duration |
| `DurationUnit` | varchar |  | Duration Unit |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsBetaFunctionality` | char | 1 | Beta Functionality |
| `IsDefault` | char | 1 | Default |
| `IsValid` | char | 1 | Valid |
| `Limit` | numeric | 10 | Duration Limit |
| `MovingTime` | numeric | 10 | Moving Time |
| `Name` | varchar |  | Name |
| `OverlapUnits` | numeric |  | Overlap Units |
| `Priority` | numeric | 10 | Priority |
| `ProcessType` | varchar |  | Process Type |
| `PublishStatus` | varchar |  | Publication Status (`R` released, `T` test, `U` under revision, `V` void) |
| `QtyBatchSize` | numeric |  | Qty Batch Size |
| `QueuingTime` | numeric | 10 | Queuing Time |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SetupTime` | numeric | 10 | Setup Time |
| `UnitsCycles` | numeric |  | Units by Cycles |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |
| `Version` | numeric | 10 | Version |
| `WaitingTime` | numeric | 10 | Waiting Time |
| `WorkflowType` | varchar |  | Workflow Type |
| `WorkingTime` | numeric | 10 | Working Time |
| `Yield` | numeric | 10 | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_WorkflowProcessor_ID` | [`AD_WorkflowProcessor`](#ad_workflowprocessor) | matches AD_WorkflowProcessor_ID |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | matches S_Resource_ID |

## AD_WF_Node

Workflow nodes and routing operations

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WF_Node_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_Node_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_CtxHelp_ID` | numeric | 10 | Context Help |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_Image_ID` | numeric | 10 | Image |
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Task_ID` | numeric | 10 | OS Task |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_Window_ID` | numeric | 10 | Window |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Action` | varchar |  | Action |
| `AttributeName` | varchar |  | Attribute Name |
| `AttributeValue` | varchar |  | Attribute Value |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Cost` | numeric |  | Cost |
| `Description` | varchar |  | Description |
| `DocAction` | varchar |  | Document Action (`AP` approve, `CL` close, `CO` complete, `IN` invalidate, `PO` post, `PR` prepare, `RA` reverse - accrual, `RC` reverse - correct, `RE` re-activate, `RJ` reject, `VO` void, `WC` wait complete, `XL` unlock) |
| `Duration` | numeric | 10 | Duration |
| `EMail` | varchar |  | EMail Address |
| `EntityType` | varchar |  | Entity Type |
| `Help` | varchar |  | Comment/Help |
| `IsCentrallyMaintained` | char | 1 | Centrally maintained |
| `IsMilestone` | char | 1 | Is Milestone |
| `IsSubcontracting` | char | 1 | Is Subcontracting |
| `Limit` | numeric | 10 | Duration Limit |
| `MovingTime` | numeric | 10 | Moving Time |
| `Name` | varchar |  | Name |
| `OverlapUnits` | numeric | 10 | Overlap Units |
| `Priority` | numeric | 10 | Priority |
| `QueuingTime` | numeric | 10 | Queuing Time |
| `R_MailText_ID` | numeric | 10 | Mail Template |
| `S_Resource_ID` | numeric | 10 | Resource |
| `SetupTime` | numeric | 10 | Setup Time |
| `UnitsCycles` | numeric |  | Units by Cycles |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |
| `Value` | varchar |  | Search Key |
| `WaitingTime` | numeric | 10 | Waiting Time |
| `Workflow_ID` | numeric | 10 | Workflow |
| `WorkingTime` | numeric | 10 | Working Time |
| `XPosition` | numeric | 10 | X Position |
| `YPosition` | numeric | 10 | Y Position |
| `Yield` | numeric | 10 | Yield % |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_Form_ID` | [`AD_Form`](#ad_form) | matches AD_Form_ID |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | matches AD_Image_ID |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Process_ID` | [`AD_Process`](#ad_process) | matches AD_Process_ID |
| `AD_Task_ID` | [`AD_Task`](#ad_task) | matches AD_Task_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_Window_ID` | [`AD_Window`](#ad_window) | matches AD_Window_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | matches R_MailText_ID |
| `S_Resource_ID` | [`S_Resource`](11-uretim.md#s_resource) | matches S_Resource_ID |
| `Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |

## AD_WF_NodeNext

Transitions between nodes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WF_NodeNext_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_NodeNext_ID` | numeric | 10 | Record number (primary key) |
| `AD_WF_Next_ID` | numeric | 10 | Next Node |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_WF_Next_ID` | [`AD_WF_Node`](#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | matches AD_WF_Node_ID |

## AD_WF_NextCondition

Transition conditions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WF_NextCondition_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_NextCondition_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_WF_NodeNext_ID` | numeric | 10 | Node Transition |
| `AndOr` | varchar |  | And/Or |
| `EntityType` | varchar |  | Entity Type |
| `Operation` | varchar |  | Operation |
| `SeqNo` | numeric | 10 | Sequence |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](#ad_column) | matches AD_Column_ID |
| `AD_WF_NodeNext_ID` | [`AD_WF_NodeNext`](#ad_wf_nodenext) | matches AD_WF_NodeNext_ID |

## AD_WF_Process

Running workflows

**Primary key:** `AD_WF_Process_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_Process_ID` | numeric | 10 | Record number (primary key) |
| `AD_Message_ID` | numeric | 10 | Message |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Priority` | numeric | 10 | Priority |
| `Processed` | char | 1 | Processed |
| `Record_ID` | numeric | 10 | Record ID |
| `TextMsg` | varchar |  | Text Message |
| `WFState` | varchar |  | Workflow State (`CA` aborted, `CC` completed, `CT` terminated, `ON` not started, `OR` running, `OS` suspended) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | matches AD_Message_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |

## AD_WF_Activity

Workflow activities (approvals)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WF_Activity_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_Activity_ID` | numeric | 10 | Record number (primary key) |
| `AD_Message_ID` | numeric | 10 | Message |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `AD_WF_Process_ID` | numeric | 10 | Workflow Process |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `Priority` | numeric | 10 | Priority |
| `Processed` | char | 1 | Processed |
| `Record_ID` | numeric | 10 | Record ID |
| `TextMsg` | varchar |  | Text Message |
| `WFState` | varchar |  | Workflow State (`CA` aborted, `CC` completed, `CT` terminated, `ON` not started, `OR` running, `OS` suspended) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Message_ID` | [`AD_Message`](#ad_message) | matches AD_Message_ID |
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Process_ID` | [`AD_WF_Process`](#ad_wf_process) | matches AD_WF_Process_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | matches AD_WF_Responsible_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](#ad_workflow) | matches AD_Workflow_ID |

## AD_WF_ActivityResult

Results of a workflow activity

**Primary key:** `AD_WF_ActivityResult_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_ActivityResult_ID` | numeric | 10 | Record number (primary key) |
| `AD_WF_Activity_ID` | numeric | 10 | Workflow Activity |
| `AttributeName` | varchar |  | Attribute Name |
| `AttributeValue` | varchar |  | Attribute Value |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_WF_Activity_ID` | [`AD_WF_Activity`](#ad_wf_activity) | matches AD_WF_Activity_ID |

## AD_WF_EventAudit

Workflow event history

**Primary key:** `AD_WF_EventAudit_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_EventAudit_ID` | numeric | 10 | Record number (primary key) |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_WF_Node_ID` | numeric | 10 | Node |
| `AD_WF_Process_ID` | numeric | 10 | Workflow Process |
| `AD_WF_Responsible_ID` | numeric | 10 | Workflow Responsible |
| `AttributeName` | varchar |  | Attribute Name |
| `Description` | varchar |  | Description |
| `ElapsedTimeMS` | numeric |  | Elapsed Time ms |
| `EventType` | varchar |  | Event Type |
| `NewValue` | varchar |  | New Value |
| `OldValue` | varchar |  | Old Value |
| `Record_ID` | numeric | 10 | Record ID |
| `TextMsg` | varchar |  | Text Message |
| `WFState` | varchar |  | Workflow State (`CA` aborted, `CC` completed, `CT` terminated, `ON` not started, `OR` running, `OS` suspended) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `AD_WF_Node_ID` | [`AD_WF_Node`](#ad_wf_node) | matches AD_WF_Node_ID |
| `AD_WF_Process_ID` | [`AD_WF_Process`](#ad_wf_process) | matches AD_WF_Process_ID |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](#ad_wf_responsible) | matches AD_WF_Responsible_ID |

## AD_WF_Responsible

Workflow responsibles

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WF_Responsible_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WF_Responsible_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## AD_WorkflowProcessor

Workflow processors

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_WorkflowProcessor_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_WorkflowProcessor_ID` | numeric | 10 | Record number (primary key) |
| `AD_Schedule_ID` | numeric | 10 | Schedule |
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
| `Supervisor_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
