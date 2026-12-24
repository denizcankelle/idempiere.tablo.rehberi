# System, Users and Access

[← Home](../README.md) · [Türkçe](../../moduller/17-sistem.md) · 57 tables

| Table | Description |
|---|---|
| [`AD_Client`](#ad_client) | Tenants (companies) |
| [`AD_ClientInfo`](#ad_clientinfo) | Details of a tenant |
| [`AD_Org`](#ad_org) | Organizations (branches) |
| [`AD_OrgInfo`](#ad_orginfo) | Details of an organization |
| [`AD_OrgType`](#ad_orgtype) | Organization types |
| [`AD_User`](#ad_user) | Users and business partner contacts |
| [`AD_User_Roles`](#ad_user_roles) | Roles of a user |
| [`AD_User_OrgAccess`](#ad_user_orgaccess) | Organization access of a user |
| [`AD_User_Substitute`](#ad_user_substitute) | Substitutes of a user |
| [`AD_UserBPAccess`](#ad_userbpaccess) | Portal access of a contact |
| [`AD_UserMail`](#ad_usermail) | E-mails sent to a user |
| [`AD_UserPreference`](#ad_userpreference) | User preferences |
| [`AD_UserQuery`](#ad_userquery) | Saved queries |
| [`AD_Role`](#ad_role) | Roles |
| [`AD_Role_Included`](#ad_role_included) | Roles included in a role |
| [`AD_Role_OrgAccess`](#ad_role_orgaccess) | Organization access of a role |
| [`AD_Window_Access`](#ad_window_access) | Window access of a role |
| [`AD_Process_Access`](#ad_process_access) | Process and report access of a role |
| [`AD_Form_Access`](#ad_form_access) | Form access of a role |
| [`AD_Workflow_Access`](#ad_workflow_access) | Workflow access of a role |
| [`AD_Table_Access`](#ad_table_access) | Table access of a role |
| [`AD_Record_Access`](#ad_record_access) | Record access of a role |
| [`AD_Private_Access`](#ad_private_access) | Private (locked) records |
| [`AD_Document_Action_Access`](#ad_document_action_access) | Document action access of a role |
| [`AD_PasswordRule`](#ad_passwordrule) | Password rules |
| [`AD_Password_History`](#ad_password_history) | Password history |
| [`AD_Session`](#ad_session) | Sessions |
| [`AD_AccessLog`](#ad_accesslog) | Access log |
| [`AD_ChangeLog`](#ad_changelog) | Record change log |
| [`AD_Issue`](#ad_issue) | System issues |
| [`AD_Sequence`](#ad_sequence) | Document and record number sequences |
| [`AD_Sequence_No`](#ad_sequence_no) | Sequences by year and month |
| [`AD_Sequence_Audit`](#ad_sequence_audit) | Sequence audit records |
| [`AD_SysConfig`](#ad_sysconfig) | System settings |
| [`AD_System`](#ad_system) | System information |
| [`AD_Preference`](#ad_preference) | Default value preferences |
| [`AD_Archive`](#ad_archive) | Archived documents |
| [`AD_Attachment`](#ad_attachment) | Attachments of records |
| [`AD_AttachmentNote`](#ad_attachmentnote) | Attachment notes |
| [`AD_StorageProvider`](#ad_storageprovider) | Storage providers |
| [`AD_Image`](#ad_image) | Images |
| [`AD_Note`](#ad_note) | User notices |
| [`AD_BroadcastMessage`](#ad_broadcastmessage) | Broadcast messages |
| [`AD_RecentItem`](#ad_recentitem) | Recent items |
| [`AD_Label`](#ad_label) | Labels |
| [`AD_LabelAssignment`](#ad_labelassignment) | Labels assigned to records |
| [`AD_LabelCategory`](#ad_labelcategory) | Label categories |
| [`AD_Attribute`](#ad_attribute) | Extra attribute definitions |
| [`AD_Attribute_Value`](#ad_attribute_value) | Extra attribute values |
| [`AD_SMTP`](#ad_smtp) | Mail servers |
| [`AD_Alert`](#ad_alert) | Alerts |
| [`AD_AlertRule`](#ad_alertrule) | SQL rules of an alert |
| [`AD_AlertRecipient`](#ad_alertrecipient) | Recipients of an alert |
| [`AD_Scheduler`](#ad_scheduler) | Scheduled processes |
| [`AD_SchedulerLog`](#ad_schedulerlog) | Scheduler log |
| [`AD_Scheduler_Para`](#ad_scheduler_para) | Parameters of a scheduled process |
| [`AD_Schedule`](#ad_schedule) | Schedules |

## AD_Client

Tenants (companies)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Client_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Language` | varchar |  | Language |
| `AD_PasswordRule_ID` | numeric | 10 | Password Policies |
| `AuthenticationType` | varchar |  | Authentication Type |
| `Description` | varchar |  | Description |
| `MMPolicy` | varchar |  | Material Policy (`F` FiFo, `L` LiFo) |
| `Name` | varchar |  | Name |
| `RequestEMail` | varchar |  | Request EMail |
| `RequestUser` | varchar |  | Request User |
| `SMTPHost` | varchar |  | Mail Host |
| `SMTPPort` | numeric | 10 | SMTP Port |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PasswordRule_ID` | [`AD_PasswordRule`](#ad_passwordrule) | matches AD_PasswordRule_ID |

## AD_ClientInfo

Details of a tenant

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_StorageProvider_ID` | numeric | 10 | Storage Provider |
| `AD_Tree_Activity_ID` | numeric | 10 | Activity Tree |
| `AD_Tree_BPartner_ID` | numeric | 10 | BPartner Tree |
| `AD_Tree_Campaign_ID` | numeric | 10 | Campaign Tree |
| `AD_Tree_Menu_ID` | numeric | 10 | Menu Tree |
| `AD_Tree_Org_ID` | numeric | 10 | Organization Tree |
| `AD_Tree_Product_ID` | numeric | 10 | Product Tree |
| `AD_Tree_Project_ID` | numeric | 10 | Project Tree |
| `AD_Tree_SalesRegion_ID` | numeric | 10 | Sales Region Tree |
| `C_AcctSchema1_ID` | numeric | 10 | Primary Accounting Schema |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `C_UOM_Length_ID` | numeric | 10 | UOM for Length |
| `C_UOM_Weight_ID` | numeric | 10 | UOM for Weight |
| `KeepLogDays` | numeric | 10 | Days to keep Log |
| `Logo_ID` | numeric | 10 | Logo |
| `TimeZone` | varchar |  | Time Zone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | matches AD_StorageProvider_ID |
| `AD_Tree_Activity_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_BPartner_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Campaign_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Menu_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Product_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Project_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_SalesRegion_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `C_AcctSchema1_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | matches C_AcctSchema_ID |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |
| `C_UOM_Length_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |
| `C_UOM_Weight_ID` | [`C_UOM`](02-urun.md#c_uom) | matches C_UOM_ID |

## AD_Org

Organizations (branches)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Org_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Description` | varchar |  | Description |
| `IsSummary` | char | 1 | Summary Level |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## AD_OrgInfo

Details of an organization

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_OrgType_ID` | numeric | 10 | Organization Type |
| `C_Calendar_ID` | numeric | 10 | Calendar |
| `C_Location_ID` | numeric | 10 | Address |
| `DUNS` | varchar |  | D-U-N-S |
| `EMail` | varchar |  | EMail Address |
| `Fax` | varchar |  | Fax |
| `Logo_ID` | numeric | 10 | Logo |
| `M_Warehouse_ID` | numeric | 10 | Warehouse |
| `Parent_Org_ID` | numeric | 10 | Parent Organization |
| `Phone` | varchar |  | Phone |
| `Phone2` | varchar |  | 2nd Phone |
| `Supervisor_ID` | numeric | 10 | Supervisor |
| `TaxID` | varchar |  | Tax ID |
| `TimeZone` | varchar |  | Time Zone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_OrgType_ID` | [`AD_OrgType`](#ad_orgtype) | matches AD_OrgType_ID |
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | matches C_Calendar_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | matches M_Warehouse_ID |
| `Supervisor_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_OrgType

Organization types

**Primary key:** `AD_OrgType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_OrgType_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintColor_ID` | numeric | 10 | Print Color |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## AD_User

Users and business partner contacts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_User_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | Record number (primary key) |
| `AD_Image_ID` | numeric | 10 | Image |
| `AD_OrgTrx_ID` | numeric | 10 | Trx Organization |
| `AuthenticationType` | varchar |  | Authentication Type |
| `Birthday` | timestamp |  | Birthday |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_BPartner_Location_ID` | numeric | 10 | Partner Location |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_Greeting_ID` | numeric | 10 | Greeting |
| `C_Job_ID` | numeric | 10 | Position |
| `C_Location_ID` | numeric | 10 | Address |
| `Comments` | varchar |  | Comments |
| `DateAccountLocked` | timestamp |  | Date Account Locked |
| `DateLastLogin` | timestamp |  | Date Last Login |
| `DatePasswordChanged` | timestamp |  | Date Password Changed |
| `Description` | varchar |  | Description |
| `EMail` | varchar |  | EMail Address |
| `FailedLoginCount` | numeric | 10 | Failed Login Count |
| `Fax` | varchar |  | Fax |
| `IsBillTo` | char | 1 | Invoice Address |
| `IsExpired` | char | 1 | Expired |
| `IsInPayroll` | char | 1 | Is In Payroll |
| `IsLocked` | char | 1 | Locked |
| `IsSalesLead` | char | 1 | Sales Lead |
| `IsShipTo` | char | 1 | Ship Address |
| `LastResult` | varchar |  | Last Result |
| `LeadSource` | varchar |  | Lead Source |
| `LeadStatus` | varchar |  | Lead Status |
| `Name` | varchar |  | Name |
| `NotificationType` | varchar |  | Notification Type |
| `Password` | varchar |  | Password |
| `Phone` | varchar |  | Phone |
| `Phone2` | varchar |  | 2nd Phone |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `Supervisor_ID` | numeric | 10 | Supervisor |
| `Title` | varchar |  | Title |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](#ad_image) | matches AD_Image_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | matches C_BPartner_Location_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_Greeting_ID` | [`C_Greeting`](01-cari.md#c_greeting) | matches C_Greeting_ID |
| `C_Job_ID` | [`C_Job`](15-ik.md#c_job) | matches C_Job_ID |
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | matches C_Location_ID |

## AD_User_Roles

Roles of a user

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_User_OrgAccess

Organization access of a user

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | User/Contact |
| `IsReadOnly` | char | 1 | Read Only |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_User_Substitute

Substitutes of a user

**Primary key:** `AD_User_Substitute_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_Substitute_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |
| `Substitute_ID` | numeric | 10 | Substitute |
| `ValidFrom` | timestamp |  | Valid from |
| `ValidTo` | timestamp |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `Substitute_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_UserBPAccess

Portal access of a contact

**Primary key:** `AD_UserBPAccess_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_UserBPAccess_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `BPAccessType` | varchar |  | Access Type |
| `DocBaseType` | varchar |  | Document Base Type |
| `R_RequestType_ID` | numeric | 10 | Request Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `R_RequestType_ID` | [`R_RequestType`](14-talep.md#r_requesttype) | matches R_RequestType_ID |

## AD_UserMail

E-mails sent to a user

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_UserMail_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_UserMail_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `DeliveryConfirmation` | varchar |  | Delivery Confirmation |
| `IsDelivered` | varchar |  | Delivered (`N` no, `Y` yes) |
| `MailText` | varchar |  | Mail Text |
| `R_MailText_ID` | numeric | 10 | Mail Template |
| `RecipientTo` | varchar |  | To |
| `Subject` | varchar |  | Subject |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | matches R_MailText_ID |

## AD_UserPreference

User preferences

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_UserPreference_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_UserPreference_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_UserQuery

Saved queries

**Primary key:** `AD_UserQuery_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_UserQuery_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Tab_ID` | numeric | 10 | Tab |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_Window_ID` | numeric | 10 | Window |
| `Code` | varchar |  | Validation code |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Tab_ID` | [`AD_Tab`](18-sozluk.md#ad_tab) | matches AD_Tab_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |

## AD_Role

Roles

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Role_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Record number (primary key) |
| `AD_Tree_Menu_ID` | numeric | 10 | Menu Tree |
| `AD_Tree_Org_ID` | numeric | 10 | Organization Tree |
| `AmtApproval` | numeric |  | Approval Amount |
| `C_Currency_ID` | numeric | 10 | Currency |
| `Description` | varchar |  | Description |
| `IsAccessAllOrgs` | char | 1 | Access all Orgs |
| `IsCanApproveOwnDoc` | char | 1 | Approve own Documents |
| `IsCanExport` | char | 1 | Can Export |
| `IsCanReport` | char | 1 | Can Report |
| `IsChangeLog` | char | 1 | Maintain Change Log |
| `IsClientAdministrator` | char | 1 | Tenant Administrator |
| `IsManual` | char | 1 | Manual |
| `IsShowAcct` | char | 1 | Show Accounting |
| `MaxQueryRecords` | numeric | 10 | Max Query Records |
| `Name` | varchar |  | Name |
| `Supervisor_ID` | numeric | 10 | Supervisor |
| `UserLevel` | varchar |  | User Level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Tree_Menu_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `AD_Tree_Org_ID` | [`AD_Tree`](18-sozluk.md#ad_tree) | matches AD_Tree_ID |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | matches C_Currency_ID |
| `Supervisor_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_Role_Included

Roles included in a role

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `SeqNo` | numeric | 10 | Sequence |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |

## AD_Role_OrgAccess

Organization access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `IsReadOnly` | char | 1 | Read Only |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |

## AD_Window_Access

Window access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Window_ID` | numeric | 10 | Window |
| `IsReadWrite` | char | 1 | Read Write |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |

## AD_Process_Access

Process and report access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Role_ID` | numeric | 10 | Role |
| `IsReadWrite` | char | 1 | Read Write |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |

## AD_Form_Access

Form access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_Role_ID` | numeric | 10 | Role |
| `IsReadWrite` | char | 1 | Read Write |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | matches AD_Form_ID |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |

## AD_Workflow_Access

Workflow access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Workflow_ID` | numeric | 10 | Workflow |
| `IsReadWrite` | char | 1 | Read Write |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | matches AD_Workflow_ID |

## AD_Table_Access

Table access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Table_ID` | numeric | 10 | Table |
| `AccessTypeRule` | varchar |  | Access Type |
| `IsExclude` | char | 1 | Exclude |
| `IsReadOnly` | char | 1 | Read Only |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_Record_Access

Record access of a role

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Table_ID` | numeric | 10 | Table |
| `IsExclude` | char | 1 | Exclude |
| `IsReadOnly` | char | 1 | Read Only |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_Private_Access

Private (locked) records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_Document_Action_Access

Document action access of a role

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Ref_List_ID` | numeric | 10 | Reference List |
| `AD_Role_ID` | numeric | 10 | Role |
| `C_DocType_ID` | numeric | 10 | Document Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Ref_List_ID` | [`AD_Ref_List`](18-sozluk.md#ad_ref_list) | matches AD_Ref_List_ID |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | matches C_DocType_ID |

## AD_PasswordRule

Password rules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_PasswordRule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_PasswordRule_ID` | numeric | 10 | Record number (primary key) |
| `MaxLength` | numeric | 10 | Maximum Length |
| `Name` | varchar |  | Name |

## AD_Password_History

Password history

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Password_History_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Password_History_ID` | numeric | 10 | Record number (primary key) |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `DatePasswordChanged` | timestamp |  | Date Password Changed |
| `Password` | varchar |  | Password |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_Session

Sessions

**Primary key:** `AD_Session_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Session_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `Description` | varchar |  | Description |
| `LoginDate` | timestamp |  | Login date |
| `Processed` | char | 1 | Processed |
| `Remote_Addr` | varchar |  | Remote Addr |
| `Remote_Host` | varchar |  | Remote Host |
| `ServerName` | varchar |  | Server Name |
| `WebSession` | varchar |  | Web Session |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |

## AD_AccessLog

Access log

**Primary key:** `AD_AccessLog_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_AccessLog_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `Record_ID` | numeric | 10 | Record ID |
| `Remote_Addr` | varchar |  | Remote Addr |
| `Remote_Host` | varchar |  | Remote Host |
| `Reply` | varchar |  | Reply |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | matches AD_Column_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_ChangeLog

Record change log

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_ChangeLog_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_ChangeLog_ID` | numeric | 10 | Record number (primary key) |
| `AD_Column_ID` | numeric | 10 | Column |
| `AD_Session_ID` | numeric | 10 | Session |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `EventChangeLog` | varchar |  | Event Change Log (`D` delete, `I` insert, `U` update) |
| `NewValue` | varchar |  | New Value |
| `OldValue` | varchar |  | Old Value |
| `Record_ID` | numeric | 10 | Record ID |
| `TrxName` | varchar |  | Action |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | matches AD_Column_ID |
| `AD_Session_ID` | [`AD_Session`](#ad_session) | matches AD_Session_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_Issue

System issues

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Issue_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Issue_ID` | numeric | 10 | Record number (primary key) |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Window_ID` | numeric | 10 | Window |
| `A_Asset_ID` | numeric | 10 | Asset |
| `Comments` | varchar |  | Comments |
| `DBAddress` | varchar |  | DB Address |
| `ErrorTrace` | varchar |  | Error Trace |
| `IssueSummary` | varchar |  | Issue Summary |
| `LineNo` | numeric | 10 | Line |
| `Name` | varchar |  | Name |
| `OperatingSystemInfo` | varchar |  | Operating System |
| `Processed` | char | 1 | Processed |
| `R_Request_ID` | numeric | 10 | Request |
| `Record_ID` | numeric | 10 | Record ID |
| `ReleaseNo` | varchar |  | Version No |
| `Remote_Addr` | varchar |  | Remote Addr |
| `Remote_Host` | varchar |  | Remote Host |
| `ResponseText` | varchar |  | Response Text |
| `SourceClassName` | varchar |  | Source Class |
| `StackTrace` | varchar |  | Stack Trace |
| `SystemStatus` | varchar |  | System Status |
| `UserName` | varchar |  | User Name |
| `Version` | varchar |  | Version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | matches AD_Form_ID |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `R_Request_ID` | [`R_Request`](14-talep.md#r_request) | matches R_Request_ID |

## AD_Sequence

Document and record number sequences

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Sequence_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Record number (primary key) |
| `CurrentNext` | numeric | 10 | Current Next |
| `DateColumn` | varchar |  | Date Column |
| `Description` | varchar |  | Description |
| `IncrementNo` | numeric | 10 | Increment |
| `IsAutoSequence` | char | 1 | Auto numbering |
| `IsTableID` | char | 1 | Used for Record ID |
| `Name` | varchar |  | Name |
| `OrgColumn` | varchar |  | Org Column |
| `Prefix` | varchar |  | Prefix |
| `StartNewMonth` | char | 1 | Restart sequence every month |
| `StartNewYear` | char | 1 | Restart sequence every Year |
| `StartNo` | numeric | 10 | Start No |
| `Suffix` | varchar |  | Suffix |
| `VFormat` | varchar |  | Value Format |

## AD_Sequence_No

Sequences by year and month

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Sequence |
| `CurrentNext` | numeric | 10 | Current Next |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](#ad_sequence) | matches AD_Sequence_ID |

## AD_Sequence_Audit

Sequence audit records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Sequence_ID` | numeric | 10 | Sequence |
| `AD_Table_ID` | numeric | 10 | Table |
| `DocumentNo` | varchar |  | Document No |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](#ad_sequence) | matches AD_Sequence_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_SysConfig

System settings

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_SysConfig_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_SysConfig_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `Name` | varchar |  | Name |
| `Value` | varchar |  | Search Key |

## AD_System

System information

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_System_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_System_ID` | numeric | 10 | Record number (primary key) |
| `DBAddress` | varchar |  | DB Address |
| `Description` | varchar |  | Description |
| `Info` | varchar |  | Info |
| `Name` | varchar |  | Name |
| `Password` | varchar |  | Password |
| `Record_ID` | numeric | 10 | Record ID |
| `ReleaseNo` | varchar |  | Version No |
| `Summary` | varchar |  | Summary |
| `SystemStatus` | varchar |  | System Status |
| `UserName` | varchar |  | User Name |
| `Version` | varchar |  | Version |

## AD_Preference

Default value preferences

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Preference_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Preference_ID` | numeric | 10 | Record number (primary key) |
| `AD_Form_ID` | numeric | 10 | Special Form |
| `AD_InfoWindow_ID` | numeric | 10 | Info Window |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_Window_ID` | numeric | 10 | Window |
| `Attribute` | varchar |  | Attribute |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | matches AD_Form_ID |
| `AD_InfoWindow_ID` | [`AD_InfoWindow`](18-sozluk.md#ad_infowindow) | matches AD_InfoWindow_ID |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |

## AD_Archive

Archived documents

**Primary key:** `AD_Archive_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Archive_ID` | numeric | 10 | Record number (primary key) |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_StorageProvider_ID` | numeric | 10 | Storage Provider |
| `AD_Table_ID` | numeric | 10 | Table |
| `BinaryData` | - |  | Binary Data |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsReport` | char | 1 | Report |
| `Name` | varchar |  | Name |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | matches AD_StorageProvider_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |

## AD_Attachment

Attachments of records

**Primary key:** `AD_Attachment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Attachment_ID` | numeric | 10 | Record number (primary key) |
| `AD_StorageProvider_ID` | numeric | 10 | Storage Provider |
| `AD_Table_ID` | numeric | 10 | Table |
| `BinaryData` | - |  | Binary Data |
| `Record_ID` | numeric | 10 | Record ID |
| `TextMsg` | varchar |  | Text Message |
| `Title` | varchar |  | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | matches AD_StorageProvider_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_AttachmentNote

Attachment notes

**Primary key:** `AD_AttachmentNote_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_AttachmentNote_ID` | numeric | 10 | Record number (primary key) |
| `AD_Attachment_ID` | numeric | 10 | Attachment |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `TextMsg` | varchar |  | Text Message |
| `Title` | varchar |  | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Attachment_ID` | [`AD_Attachment`](#ad_attachment) | matches AD_Attachment_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_StorageProvider

Storage providers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_StorageProvider_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_StorageProvider_ID` | numeric | 10 | Record number (primary key) |
| `IsDefault` | char | 1 | Default |
| `Method` | varchar |  | Method |
| `Name` | varchar |  | Name |
| `Password` | varchar |  | Password |
| `URL` | varchar |  | URL |
| `UserName` | varchar |  | User Name |

## AD_Image

Images

**Primary key:** `AD_Image_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Image_ID` | numeric | 10 | Record number (primary key) |
| `AD_StorageProvider_ID` | numeric | 10 | Storage Provider |
| `BinaryData` | - |  | Binary Data |
| `Description` | varchar |  | Description |
| `EntityType` | varchar |  | Entity Type |
| `ImageURL` | varchar |  | Image URL |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_StorageProvider_ID` | [`AD_StorageProvider`](#ad_storageprovider) | matches AD_StorageProvider_ID |

## AD_Note

User notices

**Primary key:** `AD_Note_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Note_ID` | numeric | 10 | Record number (primary key) |
| `AD_BroadcastMessage_ID` | numeric | 10 | Broadcast Message |
| `AD_Message_ID` | numeric | 10 | Message |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_WF_Activity_ID` | numeric | 10 | Workflow Activity |
| `Description` | varchar |  | Description |
| `Processed` | char | 1 | Processed |
| `Record_ID` | numeric | 10 | Record ID |
| `Reference` | varchar |  | Reference |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_BroadcastMessage_ID` | [`AD_BroadcastMessage`](#ad_broadcastmessage) | matches AD_BroadcastMessage_ID |
| `AD_Message_ID` | [`AD_Message`](18-sozluk.md#ad_message) | matches AD_Message_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `AD_WF_Activity_ID` | [`AD_WF_Activity`](18-sozluk.md#ad_wf_activity) | matches AD_WF_Activity_ID |

## AD_BroadcastMessage

Broadcast messages

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_BroadcastMessage_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_BroadcastMessage_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `BroadcastMessage` | varchar |  | Broadcast Message |
| `BroadcastType` | varchar |  | Broadcast Type |
| `Expiration` | timestamp |  | End Time |
| `Expired` | char | 1 | Expired |
| `IsPublished` | char | 1 | Published |
| `Processed` | char | 1 | Processed |
| `Target` | varchar |  | Target |
| `Title` | varchar |  | Title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_RecentItem

Recent items

**Primary key:** `AD_RecentItem_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_RecentItem_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Tab_ID` | numeric | 10 | Tab |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `AD_Window_ID` | numeric | 10 | Window |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_Tab_ID` | [`AD_Tab`](18-sozluk.md#ad_tab) | matches AD_Tab_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | matches AD_Window_ID |

## AD_Label

Labels

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Label_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Label_ID` | numeric | 10 | Record number (primary key) |
| `AD_LabelCategory_ID` | numeric | 10 | Label Category |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_LabelCategory_ID` | [`AD_LabelCategory`](#ad_labelcategory) | matches AD_LabelCategory_ID |

## AD_LabelAssignment

Labels assigned to records

**Primary key:** `AD_LabelAssignment_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_LabelAssignment_ID` | numeric | 10 | Record number (primary key) |
| `AD_Label_ID` | numeric | 10 | Label |
| `AD_Table_ID` | numeric | 10 | Table |
| `Description` | varchar |  | Description |
| `Record_ID` | numeric | 10 | Record ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Label_ID` | [`AD_Label`](#ad_label) | matches AD_Label_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_LabelCategory

Label categories

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_LabelCategory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_LabelCategory_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Name` | varchar |  | Name |

## AD_Attribute

Extra attribute definitions

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Attribute_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Attribute_ID` | numeric | 10 | Record number (primary key) |
| `AD_Reference_ID` | numeric | 10 | Reference |
| `AD_Reference_Value_ID` | numeric | 10 | Reference Key |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_Val_Rule_ID` | numeric | 10 | Dynamic Validation |
| `Callout` | varchar |  | Callout |
| `DefaultValue` | varchar |  | Default Logic |
| `Description` | varchar |  | Description |
| `DisplayLength` | numeric | 10 | Display Length |
| `DisplayLogic` | varchar |  | Display Logic |
| `FieldLength` | numeric | 10 | Length |
| `Help` | varchar |  | Comment/Help |
| `IsEncrypted` | char | 1 | Encrypted |
| `IsMandatory` | char | 1 | Mandatory |
| `IsReadOnly` | char | 1 | Read Only |
| `IsSameLine` | char | 1 | Same Line |
| `IsUpdateable` | char | 1 | Updatable |
| `Name` | varchar |  | Name |
| `SeqNo` | numeric | 10 | Sequence |
| `VFormat` | varchar |  | Value Format |
| `ValueMax` | varchar |  | Max Value |
| `ValueMin` | varchar |  | Min Value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Reference_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | matches AD_Reference_ID |
| `AD_Reference_Value_ID` | [`AD_Reference`](18-sozluk.md#ad_reference) | matches AD_Reference_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_Val_Rule_ID` | [`AD_Val_Rule`](18-sozluk.md#ad_val_rule) | matches AD_Val_Rule_ID |

## AD_Attribute_Value

Extra attribute values

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Attribute_ID` | numeric | 10 | System Attribute |
| `Record_ID` | numeric | 10 | Record ID |
| `V_Date` | timestamp |  | Date |
| `V_Number` | varchar |  | Number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Attribute_ID` | [`AD_Attribute`](#ad_attribute) | matches AD_Attribute_ID |

## AD_SMTP

Mail servers

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_SMTP_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_SMTP_ID` | numeric | 10 | Record number (primary key) |
| `Name` | varchar |  | Name |
| `RequestUser` | varchar |  | Request User |
| `SMTPHost` | varchar |  | Mail Host |
| `SMTPPort` | numeric | 10 | SMTP Port |

## AD_Alert

Alerts

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Alert_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Alert_ID` | numeric | 10 | Record number (primary key) |
| `AlertMessage` | varchar |  | Alert Message |
| `AlertSubject` | varchar |  | Alert Subject |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsValid` | char | 1 | Valid |
| `Name` | varchar |  | Name |

## AD_AlertRule

SQL rules of an alert

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_AlertRule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_AlertRule_ID` | numeric | 10 | Record number (primary key) |
| `AD_Alert_ID` | numeric | 10 | Alert |
| `AD_Table_ID` | numeric | 10 | Table |
| `ErrorMsg` | varchar |  | Error Msg |
| `FromClause` | varchar |  | Sql FROM |
| `IsValid` | char | 1 | Valid |
| `Name` | varchar |  | Name |
| `SelectClause` | varchar |  | Sql SELECT |
| `WhereClause` | varchar |  | Sql WHERE |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Alert_ID` | [`AD_Alert`](#ad_alert) | matches AD_Alert_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |

## AD_AlertRecipient

Recipients of an alert

**Primary key:** `AD_AlertRecipient_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_AlertRecipient_ID` | numeric | 10 | Record number (primary key) |
| `AD_Alert_ID` | numeric | 10 | Alert |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Alert_ID` | [`AD_Alert`](#ad_alert) | matches AD_Alert_ID |
| `AD_Role_ID` | [`AD_Role`](#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_Scheduler

Scheduled processes

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Scheduler_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Scheduler_ID` | numeric | 10 | Record number (primary key) |
| `AD_PrintFormat_ID` | numeric | 10 | Print Format |
| `AD_Process_ID` | numeric | 10 | Process |
| `AD_Schedule_ID` | numeric | 10 | Schedule |
| `AD_Table_ID` | numeric | 10 | Table |
| `DateLastRun` | timestamp |  | Date Last Run |
| `DateNextRun` | timestamp |  | Date Next Run |
| `Description` | varchar |  | Description |
| `KeepLogDays` | numeric | 10 | Days to keep Log |
| `Name` | varchar |  | Name |
| `R_MailText_ID` | numeric | 10 | Mail Template |
| `Record_ID` | numeric | 10 | Record ID |
| `Supervisor_ID` | numeric | 10 | Supervisor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | matches AD_PrintFormat_ID |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | matches AD_Process_ID |
| `AD_Schedule_ID` | [`AD_Schedule`](#ad_schedule) | matches AD_Schedule_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `R_MailText_ID` | [`R_MailText`](14-talep.md#r_mailtext) | matches R_MailText_ID |
| `Supervisor_ID` | [`AD_User`](#ad_user) | matches AD_User_ID |

## AD_SchedulerLog

Scheduler log

**Primary key:** `AD_SchedulerLog_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_SchedulerLog_ID` | numeric | 10 | Record number (primary key) |
| `AD_Scheduler_ID` | numeric | 10 | Scheduler |
| `BinaryData` | - |  | Binary Data |
| `Description` | varchar |  | Description |
| `IsError` | char | 1 | Error |
| `Reference` | varchar |  | Reference |
| `Summary` | varchar |  | Summary |
| `TextMsg` | varchar |  | Text Message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Scheduler_ID` | [`AD_Scheduler`](#ad_scheduler) | matches AD_Scheduler_ID |

## AD_Scheduler_Para

Parameters of a scheduled process

> The field list is not complete; only fields with a clear meaning are listed.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Process_Para_ID` | numeric | 10 | Process Parameter |
| `AD_Scheduler_ID` | numeric | 10 | Scheduler |
| `Description` | varchar |  | Description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Process_Para_ID` | [`AD_Process_Para`](18-sozluk.md#ad_process_para) | matches AD_Process_Para_ID |
| `AD_Scheduler_ID` | [`AD_Scheduler`](#ad_scheduler) | matches AD_Scheduler_ID |

## AD_Schedule

Schedules

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `AD_Schedule_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_Schedule_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Frequency` | numeric | 10 | Frequency |
| `FrequencyType` | varchar |  | Frequency Type (`D` day, `H` hour, `M` minute) |
| `Name` | varchar |  | Name |
| `ScheduleType` | varchar |  | Schedule Type |
