# Requests and Communication

[← Home](../README.md) · [Türkçe](../../moduller/14-talep.md) · 15 tables

| Table | Description |
|---|---|
| [`R_Request`](#r_request) | Requests (support, tasks, complaints) |
| [`R_RequestUpdate`](#r_requestupdate) | Updates of a request |
| [`R_RequestUpdates`](#r_requestupdates) | People following a request |
| [`R_RequestAction`](#r_requestaction) | Change history of a request |
| [`R_RequestType`](#r_requesttype) | Request types |
| [`R_RequestTypeUpdates`](#r_requesttypeupdates) | People following a request type |
| [`R_Status`](#r_status) | Request statuses |
| [`R_StatusCategory`](#r_statuscategory) | Request status categories |
| [`R_Category`](#r_category) | Request categories |
| [`R_CategoryUpdates`](#r_categoryupdates) | People following a request category |
| [`R_Group`](#r_group) | Request groups |
| [`R_GroupUpdates`](#r_groupupdates) | People following a request group |
| [`R_Resolution`](#r_resolution) | Resolutions |
| [`R_StandardResponse`](#r_standardresponse) | Standard responses |
| [`R_MailText`](#r_mailtext) | Mail templates |

## R_Request

Requests (support, tasks, complaints)

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_Request_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_Request_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_Table_ID` | numeric | 10 | Table |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_Asset_ID` | numeric | 10 | Asset |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Campaign_ID` | numeric | 10 | Campaign |
| `C_CostCenter_ID` | numeric | 10 | Cost Center |
| `C_Department_ID` | numeric | 10 | Department |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `CloseDate` | timestamp |  | Close Date |
| `ConfidentialType` | varchar |  | Confidentiality (`A` public information, `C` partner confidential, `I` internal, `P` private information) |
| `DateCompletePlan` | timestamp |  | Date Finish Schedule |
| `DateLastAction` | timestamp |  | Date Last Action |
| `DateNextAction` | timestamp |  | Date Next Action |
| `DateStartPlan` | timestamp |  | Date Start Schedule |
| `DocumentNo` | varchar |  | Document No |
| `DueType` | varchar |  | Due type (`3` overdue, `5` due, `7` scheduled) |
| `EndTime` | timestamp |  | End Time |
| `IsEscalated` | char | 1 | Escalated |
| `IsInvoiced` | char | 1 | Invoiced |
| `IsSelfService` | char | 1 | Self-Service |
| `LastResult` | varchar |  | Last Result |
| `M_ChangeRequest_ID` | numeric | 10 | Change Request |
| `M_FixChangeNotice_ID` | numeric | 10 | Fixed in |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_ProductSpent_ID` | numeric | 10 | Product Used |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RMA_ID` | numeric | 10 | RMA |
| `NextAction` | varchar |  | Next action (`F` follow up, `N` none) |
| `Priority` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `PriorityUser` | varchar |  | User Importance (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `Processed` | char | 1 | Processed |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `QtyPlan` | numeric |  | Planned Quantity |
| `QtySpent` | numeric |  | Quantity Used |
| `R_Category_ID` | numeric | 10 | Category |
| `R_Group_ID` | numeric | 10 | Group |
| `R_MailText_ID` | numeric | 10 | Mail Template |
| `R_RequestRelated_ID` | numeric | 10 | Related Request |
| `R_RequestType_ID` | numeric | 10 | Request Type |
| `R_Resolution_ID` | numeric | 10 | Resolution |
| `R_StandardResponse_ID` | numeric | 10 | Standard Response |
| `R_Status_ID` | numeric | 10 | Status |
| `Record_ID` | numeric | 10 | Record ID |
| `RequestAmt` | numeric |  | Request Amount |
| `Result` | varchar |  | Result |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `StartDate` | timestamp |  | Start Date |
| `StartTime` | timestamp |  | Start Time |
| `Summary` | varchar |  | Summary |
| `TaskStatus` | varchar |  | Task Status (`0` 0% not started, `2` 20% started, `4` 40% busy, `6` 60% good progress, `8` 80% nearly done, `9` 90% finishing, `A` 95% almost done, `C` 99% cleaning up, `D` 100% complete) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | matches AD_Role_ID |
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | matches AD_Table_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | matches C_Campaign_ID |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | matches C_CostCenter_ID |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | matches C_Department_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_ChangeRequest_ID` | [`M_ChangeRequest`](11-uretim.md#m_changerequest) | matches M_ChangeRequest_ID |
| `M_FixChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | matches M_ChangeNotice_ID |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | matches M_InOut_ID |
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | matches M_RMA_ID |
| `R_Category_ID` | [`R_Category`](#r_category) | matches R_Category_ID |
| `R_Group_ID` | [`R_Group`](#r_group) | matches R_Group_ID |
| `R_MailText_ID` | [`R_MailText`](#r_mailtext) | matches R_MailText_ID |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | matches R_RequestType_ID |
| `R_Resolution_ID` | [`R_Resolution`](#r_resolution) | matches R_Resolution_ID |
| `R_StandardResponse_ID` | [`R_StandardResponse`](#r_standardresponse) | matches R_StandardResponse_ID |
| `R_Status_ID` | [`R_Status`](#r_status) | matches R_Status_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## R_RequestUpdate

Updates of a request

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_RequestUpdate_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_RequestUpdate_ID` | numeric | 10 | Record number (primary key) |
| `EndTime` | timestamp |  | End Time |
| `M_ProductSpent_ID` | numeric | 10 | Product Used |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `QtySpent` | numeric |  | Quantity Used |
| `R_Request_ID` | numeric | 10 | Request |
| `Result` | varchar |  | Result |
| `StartTime` | timestamp |  | Start Time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `R_Request_ID` | [`R_Request`](#r_request) | matches R_Request_ID |

## R_RequestUpdates

People following a request

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | User/Contact |
| `IsSelfService` | char | 1 | Self-Service |
| `R_Request_ID` | numeric | 10 | Request |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `R_Request_ID` | [`R_Request`](#r_request) | matches R_Request_ID |

## R_RequestAction

Change history of a request

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_RequestAction_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_RequestAction_ID` | numeric | 10 | Record number (primary key) |
| `AD_Role_ID` | numeric | 10 | Role |
| `AD_User_ID` | numeric | 10 | User/Contact |
| `A_Asset_ID` | numeric | 10 | Asset |
| `C_Activity_ID` | numeric | 10 | Activity |
| `C_BPartner_ID` | numeric | 10 | Business Partner |
| `C_Invoice_ID` | numeric | 10 | Invoice |
| `C_Order_ID` | numeric | 10 | Order |
| `C_Payment_ID` | numeric | 10 | Payment |
| `C_Project_ID` | numeric | 10 | Project |
| `ConfidentialType` | varchar |  | Confidentiality (`A` public information, `C` partner confidential, `I` internal, `P` private information) |
| `DateCompletePlan` | timestamp |  | Date Finish Schedule |
| `DateNextAction` | timestamp |  | Date Next Action |
| `DateStartPlan` | timestamp |  | Date Start Schedule |
| `EndDate` | timestamp |  | End Date |
| `IsEscalated` | varchar |  | Escalated (`N` no, `Y` yes) |
| `IsInvoiced` | char | 1 | Invoiced |
| `IsSelfService` | varchar |  | Self-Service (`N` no, `Y` yes) |
| `M_InOut_ID` | numeric | 10 | Shipment/Receipt |
| `M_ProductSpent_ID` | numeric | 10 | Product Used |
| `M_Product_ID` | numeric | 10 | Product |
| `M_RMA_ID` | numeric | 10 | RMA |
| `Priority` | varchar |  | Priority (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `PriorityUser` | varchar |  | User Importance (`1` urgent, `3` high, `5` medium, `7` low, `9` minor) |
| `QtyInvoiced` | numeric |  | Quantity Invoiced |
| `QtyPlan` | numeric |  | Planned Quantity |
| `QtySpent` | numeric |  | Quantity Used |
| `R_Category_ID` | numeric | 10 | Category |
| `R_Group_ID` | numeric | 10 | Group |
| `R_RequestType_ID` | numeric | 10 | Request Type |
| `R_Request_ID` | numeric | 10 | Request |
| `R_Resolution_ID` | numeric | 10 | Resolution |
| `R_Status_ID` | numeric | 10 | Status |
| `SalesRep_ID` | numeric | 10 | Sales Representative |
| `StartDate` | timestamp |  | Start Date |
| `Summary` | varchar |  | Summary |
| `TaskStatus` | varchar |  | Task Status (`0` 0% not started, `2` 20% started, `4` 40% busy, `6` 60% good progress, `8` 80% nearly done, `9` 90% finishing, `A` 95% almost done, `C` 99% cleaning up, `D` 100% complete) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_Role_ID` | [`AD_Role`](17-sistem.md#ad_role) | matches AD_Role_ID |
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | matches A_Asset_ID |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | matches C_Activity_ID |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | matches C_BPartner_ID |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | matches C_Invoice_ID |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | matches C_Order_ID |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | matches C_Payment_ID |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | matches C_Project_ID |
| `M_InOut_ID` | [`M_InOut`](05-siparis.md#m_inout) | matches M_InOut_ID |
| `M_ProductSpent_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | matches M_RMA_ID |
| `R_Category_ID` | [`R_Category`](#r_category) | matches R_Category_ID |
| `R_Group_ID` | [`R_Group`](#r_group) | matches R_Group_ID |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | matches R_RequestType_ID |
| `R_Request_ID` | [`R_Request`](#r_request) | matches R_Request_ID |
| `R_Resolution_ID` | [`R_Resolution`](#r_resolution) | matches R_Resolution_ID |
| `R_Status_ID` | [`R_Status`](#r_status) | matches R_Status_ID |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |

## R_RequestType

Request types

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_RequestType_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_RequestType_ID` | numeric | 10 | Record number (primary key) |
| `ConfidentialType` | varchar |  | Confidentiality (`A` public information, `C` partner confidential, `I` internal, `P` private information) |
| `Description` | varchar |  | Description |
| `IsDefault` | char | 1 | Default |
| `IsIndexed` | char | 1 | Indexed |
| `IsInvoiced` | char | 1 | Invoiced |
| `IsSelfService` | char | 1 | Self-Service |
| `Name` | varchar |  | Name |
| `R_StatusCategory_ID` | numeric | 10 | Status Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `R_StatusCategory_ID` | [`R_StatusCategory`](#r_statuscategory) | matches R_StatusCategory_ID |

## R_RequestTypeUpdates

People following a request type

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | User/Contact |
| `IsSelfService` | char | 1 | Self-Service |
| `R_RequestType_ID` | numeric | 10 | Request Type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `R_RequestType_ID` | [`R_RequestType`](#r_requesttype) | matches R_RequestType_ID |

## R_Status

Request statuses

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_Status_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_Status_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsClosed` | char | 1 | Closed Status |
| `IsDefault` | char | 1 | Default |
| `IsFinalClose` | char | 1 | Final Close |
| `IsOpen` | char | 1 | Open Status |
| `Name` | varchar |  | Name |
| `Next_Status_ID` | numeric | 10 | Next Status |
| `R_StatusCategory_ID` | numeric | 10 | Status Category |
| `SeqNo` | numeric | 10 | Sequence |
| `TimeoutDays` | numeric | 10 | Timeout in Days |
| `Value` | varchar |  | Search Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `R_StatusCategory_ID` | [`R_StatusCategory`](#r_statuscategory) | matches R_StatusCategory_ID |

## R_StatusCategory

Request status categories

**Primary key:** `R_StatusCategory_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_StatusCategory_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `IsDefault` | char | 1 | Default |
| `Name` | varchar |  | Name |

## R_Category

Request categories

**Primary key:** `R_Category_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_Category_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_Product_ID` | numeric | 10 | Product |
| `Name` | varchar |  | Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | matches M_Product_ID |

## R_CategoryUpdates

People following a request category

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | User/Contact |
| `IsSelfService` | char | 1 | Self-Service |
| `R_Category_ID` | numeric | 10 | Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `R_Category_ID` | [`R_Category`](#r_category) | matches R_Category_ID |

## R_Group

Request groups

**Primary key:** `R_Group_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_Group_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `M_ChangeNotice_ID` | numeric | 10 | Change Notice |
| `Name` | varchar |  | Name |
| `PP_Product_BOM_ID` | numeric | 10 | BOM & |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | matches M_ChangeNotice_ID |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](11-uretim.md#pp_product_bom) | matches PP_Product_BOM_ID |

## R_GroupUpdates

People following a request group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AD_User_ID` | numeric | 10 | User/Contact |
| `IsSelfService` | char | 1 | Self-Service |
| `R_Group_ID` | numeric | 10 | Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | matches AD_User_ID |
| `R_Group_ID` | [`R_Group`](#r_group) | matches R_Group_ID |

## R_Resolution

Resolutions

**Primary key:** `R_Resolution_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_Resolution_ID` | numeric | 10 | Record number (primary key) |
| `Description` | varchar |  | Description |
| `Help` | varchar |  | Comment/Help |
| `Name` | varchar |  | Name |

## R_StandardResponse

Standard responses

**Primary key:** `R_StandardResponse_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_StandardResponse_ID` | numeric | 10 | Record number (primary key) |
| `Name` | varchar |  | Name |
| `ResponseText` | varchar |  | Response Text |

## R_MailText

Mail templates

> The field list is not complete; only fields with a clear meaning are listed.

**Primary key:** `R_MailText_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `R_MailText_ID` | numeric | 10 | Record number (primary key) |
| `IsHtml` | char | 1 | HTML |
| `MailHeader` | varchar |  | Subject |
| `MailText` | varchar |  | Mail Text |
| `Name` | varchar |  | Name |
