# Fatura ve Vergi Modülü

[← Ana sayfa](../README.md) · 46 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`C_Invoice`](#c_invoice) | Satış ve alış faturaları | 64 |
| [`C_InvoiceLine`](#c_invoiceline) | Fatura satırları | 42 |
| [`C_InvoiceTax`](#c_invoicetax) | Faturanın vergi toplamları | 7 |
| [`C_InvoicePaySchedule`](#c_invoicepayschedule) | Faturanın ödeme planı | 9 |
| [`C_InvoiceBatch`](#c_invoicebatch) | Toplu fatura girişleri | 10 |
| [`C_InvoiceBatchLine`](#c_invoicebatchline) | Toplu fatura girişinin satırları | 29 |
| [`C_InvoiceSchedule`](#c_invoiceschedule) | Faturalama takvimleri | 9 |
| [`C_PaymentTerm`](#c_paymentterm) | Ödeme koşulları | 20 |
| [`C_PaySchedule`](#c_payschedule) | Ödeme koşulunun taksitleri | 8 |
| [`C_Tax`](#c_tax) | Vergi oranları | 21 |
| [`C_Tax_Acct`](#c_tax_acct) | Verginin muhasebe hesapları | 5 |
| [`C_TaxCategory`](#c_taxcategory) | Vergi kategorileri | 4 |
| [`C_TaxBase`](#c_taxbase) | Vergi matrahı türleri | 7 |
| [`C_TaxDefinition`](#c_taxdefinition) | Vergi belirleme kuralları | 19 |
| [`C_TaxGroup`](#c_taxgroup) | Vergi grupları | 5 |
| [`C_TaxType`](#c_taxtype) | Vergi türleri | 5 |
| [`C_TaxPostal`](#c_taxpostal) | Posta koduna göre vergiler | 3 |
| [`C_TaxDeclaration`](#c_taxdeclaration) | Vergi beyanları | 7 |
| [`C_TaxDeclarationLine`](#c_taxdeclarationline) | Vergi beyanı satırları | 14 |
| [`C_TaxDeclarationAcct`](#c_taxdeclarationacct) | Vergi beyanının muhasebe kayıtları | 15 |
| [`C_Withholding`](#c_withholding) | Stopaj tanımları | 11 |
| [`C_Withholding_Acct`](#c_withholding_acct) | Stopajın muhasebe hesapları | 3 |
| [`C_Charge`](#c_charge) | Masraf kalemleri | 11 |
| [`C_Charge_Acct`](#c_charge_acct) | Masraf kaleminin muhasebe hesapları | 3 |
| [`C_ChargeType`](#c_chargetype) | Masraf türleri | 5 |
| [`C_ChargeType_DocType`](#c_chargetype_doctype) | Masraf türünün geçerli olduğu belgeler | 2 |
| [`C_Dunning`](#c_dunning) | İhtar tanımları | 4 |
| [`C_DunningLevel`](#c_dunninglevel) | İhtar düzeyleri | 16 |
| [`C_DunningRun`](#c_dunningrun) | İhtar çalıştırmaları | 6 |
| [`C_DunningRunEntry`](#c_dunningrunentry) | Cariye çıkan ihtarlar | 12 |
| [`C_DunningRunLine`](#c_dunningrunline) | İhtardaki faturalar | 14 |
| [`C_RevenueRecognition`](#c_revenuerecognition) | Gelir tahakkuk yöntemleri | 4 |
| [`C_RevenueRecognition_Plan`](#c_revenuerecognition_plan) | Gelir tahakkuk planları | 8 |
| [`C_RevenueRecognition_Run`](#c_revenuerecognition_run) | Gelir tahakkuk çalıştırmaları | 4 |
| [`C_RevenueRecog_Service`](#c_revenuerecog_service) | Hizmete göre gelir tahakkukları | 5 |
| [`C_Commission`](#c_commission) | Satış primi tanımları | 11 |
| [`C_CommissionLine`](#c_commissionline) | Prim tanımının satırları | 14 |
| [`C_CommissionRun`](#c_commissionrun) | Prim hesaplamaları | 8 |
| [`C_CommissionAmt`](#c_commissionamt) | Hesaplanan prim tutarları | 6 |
| [`C_CommissionDetail`](#c_commissiondetail) | Prim hesaplamasının ayrıntıları | 10 |
| [`C_Recurring`](#c_recurring) | Yinelenen belgeler | 17 |
| [`C_Recurring_Run`](#c_recurring_run) | Yinelenen belge çalıştırmaları | 8 |
| [`C_RecurringGroup`](#c_recurringgroup) | Yinelenen belge grupları | 5 |
| [`C_Subscription`](#c_subscription) | Abonelikler | 8 |
| [`C_SubscriptionType`](#c_subscriptiontype) | Abonelik türleri | 5 |
| [`C_Subscription_Delivery`](#c_subscription_delivery) | Abonelik teslimleri | 2 |

## C_Invoice

Satış ve alış faturaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Invoice_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Invoice_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashLine_ID` | numeric | 10 | Kasa hareketi |
| `C_CashPlanLine_ID` | numeric | 10 | Nakit planı satırı |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocTypeTarget_ID` | numeric | 10 | Hedef belge tipi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_DunningLevel_ID` | numeric | 10 | İhtar düzeyi |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CreateLinesFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CurrencyRate` | numeric |  | Oran |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateInvoiced` | timestamp |  | Fatura tarihi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePrinted` | timestamp |  | Yazdırılma tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocBaseType` | varchar |  | Temel belge türü |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `GenerateTo` | varchar |  | Belge oluşturma düğmesi |
| `GrandTotal` | numeric |  | Genel toplam |
| `InvoiceCollectionType` | varchar |  | Tahsilat durumu (`C` tahsilat bürosu, `D` ihtar, `L` yasal takip, `U` tahsil edilemez) |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsDiscountPrinted` | char | 1 | İskonto yazdırılsın mı? |
| `IsFixedAssetInvoice` | char | 1 | Duran varlık faturası mı? |
| `IsInDispute` | char | 1 | İtirazlı mı? |
| `IsOverrideCurrencyRate` | char | 1 | Kur elle mi verildi? |
| `IsPaid` | char | 1 | Ödendi mi? (`Y` tamamen kapandı) |
| `IsPayScheduleValid` | char | 1 | Ödeme planı geçerli mi? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsSelfService` | char | 1 | Self servis mi? |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `IsTransferred` | char | 1 | Aktarıldı mı? |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_RMA_ID` | numeric | 10 | İade yetkisi |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `SendEMail` | char | 1 | E-posta gönderilsin mi? |
| `TotalLines` | numeric |  | Satır toplamı |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashLine_ID` | [`C_CashLine`](08-odeme.md#c_cashline) | C_CashLine_ID ile eşleşir |
| `C_CashPlanLine_ID` | [`C_CashPlanLine`](08-odeme.md#c_cashplanline) | C_CashPlanLine_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | C_DunningLevel_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `M_RMA_ID` | [`M_RMA`](05-siparis.md#m_rma) | M_RMA_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_InvoiceLine

Fatura satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_InvoiceLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_InvoiceLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_Asset_Group_ID` | numeric | 10 | Varlık grubu |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `A_CapvsExp` | varchar |  | Aktife mi gidere mi alınacak? |
| `A_CreateAsset` | char | 1 | Varlık oluşturulsun mu? |
| `A_Processed` | char | 1 | İşlendi mi? |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `Description` | varchar |  | Açıklama |
| `IsDescription` | char | 1 | Yalnızca açıklama satırı mı? |
| `IsFixedAssetInvoice` | char | 1 | Duran varlık faturası mı? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `LineTotalAmt` | numeric |  | Vergi dahil satır toplamı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RMALine_ID` | numeric | 10 | İade yetkisi satırı |
| `PriceActual` | numeric |  | Birim fiyat |
| `PriceEntered` | numeric |  | Fiyat |
| `PriceLimit` | numeric |  | En düşük fiyat |
| `PriceList` | numeric |  | Liste fiyatı |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyEntered` | numeric |  | Miktar |
| `QtyInvoiced` | numeric |  | Faturalanan miktar |
| `S_ResourceAssignment_ID` | numeric | 10 | Kaynak ataması |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_Group_ID` | [`A_Asset_Group`](12-varlik.md#a_asset_group) | A_Asset_Group_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RMALine_ID` | [`M_RMALine`](05-siparis.md#m_rmaline) | M_RMALine_ID ile eşleşir |
| `S_ResourceAssignment_ID` | [`S_ResourceAssignment`](11-uretim.md#s_resourceassignment) | S_ResourceAssignment_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_InvoiceTax

Faturanın vergi toplamları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_TaxProvider_ID` | numeric | 10 | Vergi hesaplama sağlayıcısı |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TaxBaseAmt` | numeric |  | Vergi matrahı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |

## C_InvoicePaySchedule

Faturanın ödeme planı

**Birincil anahtar:** `C_InvoicePaySchedule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_InvoicePaySchedule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_PaySchedule_ID` | numeric | 10 | Ödeme planı |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `DiscountDate` | timestamp |  | İskonto için son tarih |
| `DueAmt` | numeric |  | Ödenecek tutar |
| `DueDate` | timestamp |  | Vade tarihi |
| `IsValid` | char | 1 | Geçerli mi? |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_PaySchedule_ID` | [`C_PaySchedule`](#c_payschedule) | C_PaySchedule_ID ile eşleşir |

## C_InvoiceBatch

Toplu fatura girişleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_InvoiceBatch_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_InvoiceBatch_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `ControlAmt` | numeric |  | Kontrol tutarı |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `Processed` | char | 1 | İşlendi mi? |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_InvoiceBatchLine

Toplu fatura girişinin satırları

**Birincil anahtar:** `C_InvoiceBatchLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_InvoiceBatchLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_InvoiceBatch_ID` | numeric | 10 | Fatura grubu |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateInvoiced` | timestamp |  | Fatura tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `LineTotalAmt` | numeric |  | Vergi dahil satır toplamı |
| `PriceEntered` | numeric |  | Fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyEntered` | numeric |  | Miktar |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_InvoiceBatch_ID` | [`C_InvoiceBatch`](#c_invoicebatch) | C_InvoiceBatch_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_InvoiceSchedule

Faturalama takvimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_InvoiceSchedule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_InvoiceSchedule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `Description` | varchar |  | Açıklama |
| `InvoiceDay` | numeric | 10 | Fatura günü |
| `InvoiceFrequency` | varchar |  | Fatura sıklığı (`D` günlük, `M` aylık, `T` ayda iki kez, `W` haftalık) |
| `InvoiceWeekDay` | varchar |  | Faturanın haftadaki günü (`1` pazartesi, `2` salı, `3` çarşamba, `4` perşembe, `5` cuma, `6` cumartesi, `7` pazar) |
| `IsAmount` | char | 1 | Tutar sınırı |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

## C_PaymentTerm

Ödeme koşulları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaymentTerm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaymentTerm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AfterDelivery` | char | 1 | Teslimden sonra mı? |
| `Description` | varchar |  | Açıklama |
| `Discount` | numeric |  | İskonto yüzdesi |
| `Discount2` | numeric |  | İkinci iskonto yüzdesi |
| `DiscountDays` | numeric | 10 | İskonto günü |
| `DiscountDays2` | numeric | 10 | İkinci iskonto günü |
| `DocumentNote` | varchar |  | Belge notu |
| `FixMonthCutoff` | numeric | 10 | Ay kesim günü |
| `FixMonthDay` | numeric | 10 | Ayın günü |
| `FixMonthOffset` | numeric | 10 | Ay farkı |
| `GraceDays` | numeric | 10 | Ek süre (gün) |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsDueFixed` | char | 1 | Sabit vade tarihi mi? |
| `IsNextBusinessDay` | char | 1 | Sonraki iş gününe kaysın mı? |
| `IsValid` | char | 1 | Geçerli mi? |
| `Name` | varchar |  | Ad |
| `NetDays` | numeric | 10 | Vade günü |
| `PaymentTermUsage` | varchar |  | Kullanım yeri (`B` ikisi, `P` alış, `S` satış) |
| `Value` | varchar |  | Arama kodu |

## C_PaySchedule

Ödeme koşulunun taksitleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaySchedule_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaySchedule_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `Discount` | numeric |  | İskonto yüzdesi |
| `DiscountDays` | numeric | 10 | İskonto günü |
| `GraceDays` | numeric | 10 | Ek süre (gün) |
| `IsValid` | char | 1 | Geçerli mi? |
| `NetDays` | numeric | 10 | Vade günü |
| `Percentage` | numeric |  | Yüzde oranı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |

## C_Tax

Vergi oranları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Tax_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Tax_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Rule_ID` | numeric | 10 | Kural |
| `C_Country_ID` | numeric | 10 | Ülke |
| `C_Region_ID` | numeric | 10 | Bölge veya il |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_TaxProvider_ID` | numeric | 10 | Vergi hesaplama sağlayıcısı |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsDocumentLevel` | char | 1 | Belge düzeyinde mi hesaplanır? |
| `IsSalesTax` | char | 1 | Satış vergisi mi? |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `IsTaxExempt` | char | 1 | Satışta vergiden muaf mı? |
| `Name` | varchar |  | Ad |
| `Parent_Tax_ID` | numeric | 10 | Üst vergi |
| `Rate` | numeric |  | Oran |
| `SOPOType` | varchar |  | Alış veya satış türü (`B` ikisi, `P` alış vergisi, `S` satış vergisi) |
| `TaxIndicator` | varchar |  | Belgede görünen vergi kodu |
| `TaxPostingIndicator` | varchar |  | Kayıt göstergesi |
| `To_Country_ID` | numeric | 10 | Bitiş |
| `To_Region_ID` | numeric | 10 | Bitiş |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Rule_ID` | [`AD_Rule`](18-sozluk.md#ad_rule) | AD_Rule_ID ile eşleşir |
| `C_Country_ID` | [`C_Country`](01-cari.md#c_country) | C_Country_ID ile eşleşir |
| `C_Region_ID` | [`C_Region`](01-cari.md#c_region) | C_Region_ID ile eşleşir |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `To_Region_ID` | [`C_Region`](01-cari.md#c_region) | C_Region_ID ile eşleşir |

## C_Tax_Acct

Verginin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `T_Credit_Acct` | numeric | 10 | İndirilecek vergi hesabı |
| `T_Due_Acct` | numeric | 10 | Hesaplanan vergi hesabı |
| `T_Expense_Acct` | numeric | 10 | Vergi gideri hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |
| `T_Credit_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `T_Due_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `T_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_TaxCategory

Vergi kategorileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_TaxCategory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxCategory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

## C_TaxBase

Vergi matrahı türleri

**Birincil anahtar:** `C_TaxBase_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxBase_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Base` | varchar |  | Temel (`C` maliyet, `P` fiyat, `Q` miktar, `W` ağırlık) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Percentage` | numeric | 10 | Yüzde oranı |
| `Value` | varchar |  | Arama kodu |

## C_TaxDefinition

Vergi belirleme kuralları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_TaxDefinition_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxDefinition_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgType_ID` | numeric | 10 | Organizasyon türü |
| `C_BP_Group_ID` | numeric | 10 | Cari grubu |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_TaxBase_ID` | numeric | 10 | Vergi matrahı türü |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_TaxGroup_ID` | numeric | 10 | Vergi grubu |
| `C_TaxType_ID` | numeric | 10 | Vergi türü |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `SeqNo` | numeric | 10 | Sıra |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_OrgType_ID` | [`AD_OrgType`](17-sistem.md#ad_orgtype) | AD_OrgType_ID ile eşleşir |
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | C_BP_Group_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_TaxBase_ID` | [`C_TaxBase`](#c_taxbase) | C_TaxBase_ID ile eşleşir |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `C_TaxGroup_ID` | [`C_TaxGroup`](#c_taxgroup) | C_TaxGroup_ID ile eşleşir |
| `C_TaxType_ID` | [`C_TaxType`](#c_taxtype) | C_TaxType_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_TaxGroup

Vergi grupları

**Birincil anahtar:** `C_TaxGroup_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxGroup_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_TaxType

Vergi türleri

**Birincil anahtar:** `C_TaxType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_TaxPostal

Posta koduna göre vergiler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_TaxPostal_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxPostal_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `Postal` | varchar |  | Posta kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |

## C_TaxDeclaration

Vergi beyanları

**Birincil anahtar:** `C_TaxDeclaration_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxDeclaration_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |

## C_TaxDeclarationLine

Vergi beyanı satırları

**Birincil anahtar:** `C_TaxDeclarationLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxDeclarationLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AllocationLine_ID` | numeric | 10 | Eşleştirme satırı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_TaxDeclaration_ID` | numeric | 10 | Vergi beyanı |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `IsManual` | char | 1 | Elle mi girildi? |
| `Line` | numeric | 10 | Satır numarası |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TaxBaseAmt` | numeric |  | Vergi matrahı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AllocationLine_ID` | [`C_AllocationLine`](08-odeme.md#c_allocationline) | C_AllocationLine_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_TaxDeclaration_ID` | [`C_TaxDeclaration`](#c_taxdeclaration) | C_TaxDeclaration_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |

## C_TaxDeclarationAcct

Vergi beyanının muhasebe kayıtları

**Birincil anahtar:** `C_TaxDeclarationAcct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_TaxDeclarationAcct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Account_ID` | numeric | 10 | Hesap |
| `AmtAcctCr` | numeric |  | Alacak (muhasebe para birimi) |
| `AmtAcctDr` | numeric |  | Borç (muhasebe para birimi) |
| `AmtSourceCr` | numeric |  | Alacak (belge para birimi) |
| `AmtSourceDr` | numeric |  | Borç (belge para birimi) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_TaxDeclaration_ID` | numeric | 10 | Vergi beyanı |
| `C_Tax_ID` | numeric | 10 | Vergi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `Fact_Acct_ID` | numeric | 10 | Muhasebe kaydı |
| `Line` | numeric | 10 | Satır numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Account_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_TaxDeclaration_ID` | [`C_TaxDeclaration`](#c_taxdeclaration) | C_TaxDeclaration_ID ile eşleşir |
| `C_Tax_ID` | [`C_Tax`](#c_tax) | C_Tax_ID ile eşleşir |
| `Fact_Acct_ID` | [`Fact_Acct`](09-muhasebe.md#fact_acct) | Fact_Acct_ID ile eşleşir |

## C_Withholding

Stopaj tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Withholding_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Withholding_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Beneficiary` | numeric | 10 | Ödenecek cari |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `Description` | varchar |  | Açıklama |
| `FixAmt` | numeric |  | Sabit tutar |
| `IsPercentWithholding` | char | 1 | Stopaj yüzdesi |
| `IsTaxWithholding` | char | 1 | Vergi stopajı mı? |
| `MaxAmt` | numeric |  | En çok tutar |
| `MinAmt` | numeric |  | En az tutar |
| `Name` | varchar |  | Ad |
| `Percent` | numeric |  | Yüzde |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `Beneficiary` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |

## C_Withholding_Acct

Stopajın muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Withholding_ID` | numeric | 10 | Stopaj |
| `Withholding_Acct` | numeric | 10 | Stopaj |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Withholding_ID` | [`C_Withholding`](#c_withholding) | C_Withholding_ID ile eşleşir |
| `Withholding_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_Charge

Masraf kalemleri

**Birincil anahtar:** `C_Charge_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Charge_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_ChargeType_ID` | numeric | 10 | Masraf türü |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `Description` | varchar |  | Açıklama |
| `IsExcludedFromDiscount` | char | 1 | Ödeme iskontosu dışında mı? |
| `IsSameCurrency` | char | 1 | Aynı para birimi mi? |
| `IsSameTax` | char | 1 | Aynı vergi mi? |
| `IsTaxIncluded` | char | 1 | Fiyata vergi dahil mi? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_ChargeType_ID` | [`C_ChargeType`](#c_chargetype) | C_ChargeType_ID ile eşleşir |
| `C_TaxCategory_ID` | [`C_TaxCategory`](#c_taxcategory) | C_TaxCategory_ID ile eşleşir |

## C_Charge_Acct

Masraf kaleminin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `Ch_Expense_Acct` | numeric | 10 | Masraf hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | C_Charge_ID ile eşleşir |
| `Ch_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_ChargeType

Masraf türleri

**Birincil anahtar:** `C_ChargeType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ChargeType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_ChargeType_DocType

Masraf türünün geçerli olduğu belgeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ChargeType_ID` | numeric | 10 | Masraf türü |
| `C_DocType_ID` | numeric | 10 | Belge tipi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ChargeType_ID` | [`C_ChargeType`](#c_chargetype) | C_ChargeType_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |

## C_Dunning

İhtar tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Dunning_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Dunning_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

## C_DunningLevel

İhtar düzeyleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DunningLevel_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DunningLevel_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Dunning_ID` | numeric | 10 | İhtar tanımı |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `ChargeFee` | char | 1 | İhtar ücreti alınsın mı? |
| `ChargeInterest` | char | 1 | Faiz işletilsin mi? |
| `DaysAfterDue` | numeric |  | Vadeden sonraki gün |
| `DaysBetweenDunning` | numeric | 10 | İhtarlar arası gün |
| `Description` | varchar |  | Açıklama |
| `InterestPercent` | numeric |  | Faiz yüzdesi |
| `InvoiceCollectionType` | varchar |  | Tahsilat durumu (`C` tahsilat bürosu, `D` ihtar, `L` yasal takip, `U` tahsil edilemez) |
| `IsSetCreditStop` | char | 1 | Kredi durdurulsun mu? |
| `IsShowAllDue` | char | 1 | Vadesi gelenlerin hepsi gösterilsin mi? |
| `IsShowNotDue` | char | 1 | Vadesi gelmeyenler gösterilsin mi? |
| `Name` | varchar |  | Ad |
| `Note` | varchar |  | Not |
| `PrintName` | varchar |  | Baskıdaki metin |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Dunning_ID` | [`C_Dunning`](#c_dunning) | C_Dunning_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |

## C_DunningRun

İhtar çalıştırmaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DunningRun_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DunningRun_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_DunningLevel_ID` | numeric | 10 | İhtar düzeyi |
| `C_Dunning_ID` | numeric | 10 | İhtar tanımı |
| `Description` | varchar |  | Açıklama |
| `DunningDate` | timestamp |  | İhtar tarihi |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | C_DunningLevel_ID ile eşleşir |
| `C_Dunning_ID` | [`C_Dunning`](#c_dunning) | C_Dunning_ID ile eşleşir |

## C_DunningRunEntry

Cariye çıkan ihtarlar

**Birincil anahtar:** `C_DunningRunEntry_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DunningRunEntry_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `Amt` | numeric |  | Tutar |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DunningLevel_ID` | numeric | 10 | İhtar düzeyi |
| `C_DunningRun_ID` | numeric | 10 | İhtar çalıştırması |
| `Note` | varchar |  | Not |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DunningLevel_ID` | [`C_DunningLevel`](#c_dunninglevel) | C_DunningLevel_ID ile eşleşir |
| `C_DunningRun_ID` | [`C_DunningRun`](#c_dunningrun) | C_DunningRun_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_DunningRunLine

İhtardaki faturalar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DunningRunLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DunningRunLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `C_DunningRunEntry_ID` | numeric | 10 | İhtar kaydı |
| `C_InvoicePaySchedule_ID` | numeric | 10 | Fatura ödeme planı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `ConvertedAmt` | numeric |  | Çevrilen tutar |
| `DaysDue` | numeric | 10 | Vadesi geçen gün |
| `InterestAmt` | numeric |  | Faiz tutarı |
| `IsInDispute` | char | 1 | İtirazlı mı? |
| `OpenAmt` | numeric |  | Açık tutar |
| `Processed` | char | 1 | İşlendi mi? |
| `TimesDunned` | numeric | 10 | İhtar sayısı |
| `TotalAmt` | numeric |  | Toplam tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_DunningRunEntry_ID` | [`C_DunningRunEntry`](#c_dunningrunentry) | C_DunningRunEntry_ID ile eşleşir |
| `C_InvoicePaySchedule_ID` | [`C_InvoicePaySchedule`](#c_invoicepayschedule) | C_InvoicePaySchedule_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |

## C_RevenueRecognition

Gelir tahakkuk yöntemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RevenueRecognition_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RevenueRecognition_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsTimeBased` | char | 1 | Zamana göre mi? |
| `Name` | varchar |  | Ad |

## C_RevenueRecognition_Plan

Gelir tahakkuk planları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RevenueRecognition_Plan_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_RevenueRecognition_ID` | numeric | 10 | Gelir tahakkuk yöntemi |
| `P_Revenue_Acct` | numeric | 10 | Ürün geliri hesabı |
| `TotalAmt` | numeric |  | Toplam tutar |
| `UnEarnedRevenue_Acct` | numeric | 10 | Ertelenmiş gelir hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](#c_revenuerecognition) | C_RevenueRecognition_ID ile eşleşir |
| `P_Revenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_RevenueRecognition_Run

Gelir tahakkuk çalıştırmaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_RevenueRecognition_Run_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RevenueRecognition_Run_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RevenueRecog_Service_ID` | numeric | 10 | Hizmete göre gelir tahakkukları kaydı |
| `C_RevenueRecognition_Plan_ID` | numeric | 10 | Gelir tahakkuk planı |
| `GL_Journal_ID` | numeric | 10 | Yevmiye fişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RevenueRecog_Service_ID` | [`C_RevenueRecog_Service`](#c_revenuerecog_service) | C_RevenueRecog_Service_ID ile eşleşir |
| `C_RevenueRecognition_Plan_ID` | [`C_RevenueRecognition_Plan`](#c_revenuerecognition_plan) | C_RevenueRecognition_Plan_ID ile eşleşir |
| `GL_Journal_ID` | [`GL_Journal`](09-muhasebe.md#gl_journal) | GL_Journal_ID ile eşleşir |

## C_RevenueRecog_Service

Hizmete göre gelir tahakkukları

**Birincil anahtar:** `C_RevenueRecog_Service_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RevenueRecog_Service_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_RevenueRecognition_ID` | numeric | 10 | Gelir tahakkuk yöntemi |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `Percent` | numeric |  | Yüzde |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_RevenueRecognition_ID` | [`C_RevenueRecognition`](#c_revenuerecognition) | C_RevenueRecognition_ID ile eşleşir |

## C_Commission

Satış primi tanımları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Commission_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Commission_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `DocBasisType` | varchar |  | Hesaplama esası (`I` fatura, `O` sipariş, `R` tahsilat) |
| `FrequencyType` | varchar |  | Sıklık türü (`M` aylık, `Q` üç aylık, `W` haftalık, `Y` yıllık) |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](#c_charge) | C_Charge_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_CommissionLine

Prim tanımının satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_CommissionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CommissionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AmtMultiplier` | numeric |  | Çarpan tutarı |
| `AmtSubtract` | numeric |  | Düşülecek tutar |
| `C_BP_Group_ID` | numeric | 10 | Cari grubu |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Commission_ID` | numeric | 10 | Prim tanımı |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `Description` | varchar |  | Açıklama |
| `IsPositiveOnly` | char | 1 | Yalnızca artı değer mi? |
| `Line` | numeric | 10 | Satır numarası |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Org_ID` | numeric | 10 | Organizasyon |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](01-cari.md#c_bp_group) | C_BP_Group_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Commission_ID` | [`C_Commission`](#c_commission) | C_Commission_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](01-cari.md#c_salesregion) | C_SalesRegion_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_CommissionRun

Prim hesaplamaları

**Birincil anahtar:** `C_CommissionRun_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CommissionRun_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Commission_ID` | numeric | 10 | Prim tanımı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `GrandTotal` | numeric |  | Genel toplam |
| `Processed` | char | 1 | İşlendi mi? |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Commission_ID` | [`C_Commission`](#c_commission) | C_Commission_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |

## C_CommissionAmt

Hesaplanan prim tutarları

**Birincil anahtar:** `C_CommissionAmt_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CommissionAmt_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ActualQty` | numeric |  | Gerçekleşen miktar |
| `C_CommissionLine_ID` | numeric | 10 | Prim satırı |
| `C_CommissionRun_ID` | numeric | 10 | Prim hesaplaması |
| `CommissionAmt` | numeric |  | Prim tutarı |
| `ConvertedAmt` | numeric |  | Çevrilen tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CommissionLine_ID` | [`C_CommissionLine`](#c_commissionline) | C_CommissionLine_ID ile eşleşir |
| `C_CommissionRun_ID` | [`C_CommissionRun`](#c_commissionrun) | C_CommissionRun_ID ile eşleşir |

## C_CommissionDetail

Prim hesaplamasının ayrıntıları

**Birincil anahtar:** `C_CommissionDetail_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CommissionDetail_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ActualAmt` | numeric |  | Gerçekleşen tutar |
| `ActualQty` | numeric |  | Gerçekleşen miktar |
| `C_CommissionAmt_ID` | numeric | 10 | Prim tutarı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `ConvertedAmt` | numeric |  | Çevrilen tutar |
| `Info` | varchar |  | Bilgi |
| `Reference` | varchar |  | Referans |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CommissionAmt_ID` | [`C_CommissionAmt`](#c_commissionamt) | C_CommissionAmt_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |

## C_Recurring

Yinelenen belgeler

**Birincil anahtar:** `C_Recurring_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Recurring_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_RecurringGroup_ID` | numeric | 10 | Yinelenen belge grubu |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `DateNextRun` | timestamp |  | Sonraki çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `Frequency` | numeric | 10 | Sıklık |
| `FrequencyType` | varchar |  | Sıklık türü (`D` günlük, `M` aylık, `Q` üç aylık, `W` haftalık) |
| `GL_JournalBatch_ID` | numeric | 10 | Yevmiye fişi grubu |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `RecurringType` | varchar |  | Yinelenen belge türü (`G` yevmiye fişi, `I` fatura, `J` proje, `O` sipariş, `P` ödeme) |
| `RunsMax` | numeric | 10 | En çok çalışma sayısı |
| `RunsRemaining` | numeric | 10 | Kalan çalışma sayısı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_RecurringGroup_ID` | [`C_RecurringGroup`](#c_recurringgroup) | C_RecurringGroup_ID ile eşleşir |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | GL_JournalBatch_ID ile eşleşir |

## C_Recurring_Run

Yinelenen belge çalıştırmaları

**Birincil anahtar:** `C_Recurring_Run_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Recurring_Run_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_Recurring_ID` | numeric | 10 | Yinelenen kayıt |
| `DateDoc` | timestamp |  | Belge tarihi |
| `GL_JournalBatch_ID` | numeric | 10 | Yevmiye fişi grubu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](08-odeme.md#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_Recurring_ID` | [`C_Recurring`](#c_recurring) | C_Recurring_ID ile eşleşir |
| `GL_JournalBatch_ID` | [`GL_JournalBatch`](09-muhasebe.md#gl_journalbatch) | GL_JournalBatch_ID ile eşleşir |

## C_RecurringGroup

Yinelenen belge grupları

**Birincil anahtar:** `C_RecurringGroup_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_RecurringGroup_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_Subscription

Abonelikler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Subscription_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Subscription_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_SubscriptionType_ID` | numeric | 10 | Abonelik türü |
| `IsDue` | char | 1 | Vadesi geldi mi? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `PaidUntilDate` | timestamp |  | Ödenen son tarih |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_SubscriptionType_ID` | [`C_SubscriptionType`](#c_subscriptiontype) | C_SubscriptionType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_SubscriptionType

Abonelik türleri

**Birincil anahtar:** `C_SubscriptionType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_SubscriptionType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Frequency` | numeric | 10 | Sıklık |
| `FrequencyType` | varchar |  | Sıklık türü (`D` gün, `H` saat, `M` dakika) |
| `Name` | varchar |  | Ad |

## C_Subscription_Delivery

Abonelik teslimleri

**Birincil anahtar:** `C_Subscription_Delivery_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Subscription_Delivery_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Subscription_ID` | numeric | 10 | Abonelik |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Subscription_ID` | [`C_Subscription`](#c_subscription) | C_Subscription_ID ile eşleşir |
