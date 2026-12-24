# Ödeme, Banka ve Kasa Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`C_Payment`](#c_payment) | Tahsilat ve ödemeler | 77 |
| [`C_PaymentAllocate`](#c_paymentallocate) | Ödemenin faturalara dağılımı | 9 |
| [`C_AllocationHdr`](#c_allocationhdr) | Fatura ve ödeme eşleştirmeleri | 16 |
| [`C_AllocationLine`](#c_allocationline) | Eşleştirme satırları | 15 |
| [`C_PaymentTransaction`](#c_paymenttransaction) | Çevrim içi ödeme işlemleri | 56 |
| [`C_PaymentBatch`](#c_paymentbatch) | Ödeme grupları | 5 |
| [`C_PaymentProcessor`](#c_paymentprocessor) | Ödeme sağlayıcıları | 10 |
| [`C_PaySelection`](#c_payselection) | Ödeme seçimleri | 9 |
| [`C_PaySelectionLine`](#c_payselectionline) | Ödenecek faturalar | 15 |
| [`C_PaySelectionCheck`](#c_payselectioncheck) | Hazırlanan çek ve ödemeler | 14 |
| [`C_DepositBatch`](#c_depositbatch) | Bankaya yatırılan tahsilat grupları | 11 |
| [`C_DepositBatchLine`](#c_depositbatchline) | Yatırılan grubun tahsilatları | 6 |
| [`C_Bank`](#c_bank) | Bankalar | 7 |
| [`C_BankAccount`](#c_bankaccount) | Banka ve kasa hesapları | 13 |
| [`C_BankAccountDoc`](#c_bankaccountdoc) | Banka hesabının çek numaraları | 7 |
| [`C_BankAccount_Acct`](#c_bankaccount_acct) | Banka hesabının muhasebe hesapları | 8 |
| [`C_BankAccount_Processor`](#c_bankaccount_processor) | Banka hesabının ödeme sağlayıcısı ayarları | 5 |
| [`C_BankStatement`](#c_bankstatement) | Banka ekstreleri | 20 |
| [`C_BankStatementLine`](#c_bankstatementline) | Banka ekstresi satırları | 29 |
| [`C_BankTransfer`](#c_banktransfer) | Banka hesapları arası transferler | 21 |
| [`C_CashBook`](#c_cashbook) | Kasa defterleri | 5 |
| [`C_CashBook_Acct`](#c_cashbook_acct) | Kasa defterinin muhasebe hesapları | 7 |
| [`C_Cash`](#c_cash) | Kasa fişleri | 21 |
| [`C_CashLine`](#c_cashline) | Kasa hareketleri | 15 |
| [`C_CashPlan`](#c_cashplan) | Nakit planları | 17 |
| [`C_CashPlanLine`](#c_cashplanline) | Nakit planı satırları | 21 |
| [`C_POS`](#c_pos) | POS terminalleri | 11 |
| [`C_POSPayment`](#c_pospayment) | POS ödemeleri | 18 |
| [`C_POSTenderType`](#c_postendertype) | POS ödeme araçları | 6 |
| [`C_POSKey`](#c_poskey) | POS ekranı tuşları | 10 |

## C_Payment

Tahsilat ve ödemeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Payment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Payment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_City` | varchar |  | Hesap sahibinin şehri |
| `A_Country` | varchar |  | Hesap sahibinin ülkesi |
| `A_EMail` | varchar |  | Hesap sahibinin e-postası |
| `A_Name` | varchar |  | Hesap sahibinin adı |
| `A_State` | varchar |  | Hesap sahibinin bölgesi |
| `A_Street` | varchar |  | Hesap sahibinin adresi |
| `A_Zip` | varchar |  | Hesap sahibinin posta kodu |
| `AccountNo` | varchar |  | Hesap numarası |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BP_BankAccount_ID` | numeric | 10 | Carinin banka hesabı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_BankTransfer_ID` | numeric | 10 | Banka havalesi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashBook_ID` | numeric | 10 | Kasa defteri |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DepositBatch_ID` | numeric | 10 | Bankaya yatırılan grup |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Employee_ID` | numeric | 10 | Çalışan mı? |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_POSTenderType_ID` | numeric | 10 | POS ödeme aracı |
| `C_PaymentBatch_ID` | numeric | 10 | Ödeme grubu |
| `C_PaymentProcessor_ID` | numeric | 10 | Ödeme sağlayıcısı |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CheckNo` | varchar |  | Çek numarası |
| `ConvertedAmt` | numeric |  | Çevrilen tutar |
| `CreditCardExpMM` | numeric | 10 | Kartın son kullanma ayı |
| `CreditCardExpYY` | numeric | 10 | Kartın son kullanma yılı |
| `CreditCardNumber` | varchar |  | Numara |
| `CreditCardType` | varchar |  | Kredi kartı türü |
| `CurrencyRate` | numeric |  | Oran |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IBAN` | varchar |  | IBAN |
| `IsAllocated` | char | 1 | Eşleştirildi mi? |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsOverUnderPayment` | char | 1 | Fazla veya eksik ödeme |
| `IsOverrideCurrencyRate` | char | 1 | Kur elle mi verildi? |
| `IsPrepayment` | char | 1 | Avans mı? |
| `IsReceipt` | char | 1 | Tahsilat mı? (`Y` tahsilat, `N` ödeme) |
| `IsReconciled` | char | 1 | Mutabakatı yapıldı mı? |
| `IsSelfService` | char | 1 | Self servis mi? |
| `IsVoided` | char | 1 | İptal edildi mi? |
| `OverUnderAmt` | numeric |  | Fazla veya eksik ödeme |
| `PONum` | varchar |  | Karşı tarafın sipariş numarası |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `R_AuthCode` | varchar |  | Onay kodu |
| `R_Info` | varchar |  | Bilgi |
| `R_PnRef` | varchar |  | Referans |
| `R_RespMsg` | varchar |  | Cevap mesajı |
| `R_Result` | varchar |  | Sonuç |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `RoutingNo` | varchar |  | Banka yönlendirme numarası |
| `SwiftCode` | varchar |  | SWIFT kodu |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TenderType` | varchar |  | Ödeme aracı (`A` havale, `C` kredi kartı, `D` otomatik tahsilat, `K` çek, `T` hesap, `X` nakit) |
| `TrxType` | varchar |  | İşlem türü |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `VoiceAuthCode` | varchar |  | Sesli onay kodu |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | C_BP_BankAccount_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_BankTransfer_ID` | [`C_BankTransfer`](#c_banktransfer) | C_BankTransfer_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | C_CashBook_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | C_DepositBatch_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Employee_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | C_POSTenderType_ID ile eşleşir |
| `C_PaymentBatch_ID` | [`C_PaymentBatch`](#c_paymentbatch) | C_PaymentBatch_ID ile eşleşir |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | C_PaymentProcessor_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_PaymentAllocate

Ödemenin faturalara dağılımı

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaymentAllocate_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaymentAllocate_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amount` | numeric |  | Tutar |
| `C_AllocationLine_ID` | numeric | 10 | Eşleştirme satırı |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `OverUnderAmt` | numeric |  | Fazla veya eksik ödeme |
| `RemainingAmt` | numeric |  | Kalan tutar |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AllocationLine_ID` | [`C_AllocationLine`](#c_allocationline) | C_AllocationLine_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_AllocationHdr

Fatura ve ödeme eşleştirmeleri

**Birincil anahtar:** `C_AllocationHdr_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AllocationHdr_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsManual` | char | 1 | Elle mi girildi? |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |

## C_AllocationLine

Eşleştirme satırları

**Birincil anahtar:** `C_AllocationLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AllocationLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amount` | numeric |  | Tutar |
| `C_AllocationHdr_ID` | numeric | 10 | Eşleştirme |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BankTransfer_ID` | numeric | 10 | Banka havalesi |
| `C_CashLine_ID` | numeric | 10 | Kasa hareketi |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `IsManual` | char | 1 | Elle mi girildi? |
| `OverUnderAmt` | numeric |  | Fazla veya eksik ödeme |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AllocationHdr_ID` | [`C_AllocationHdr`](#c_allocationhdr) | C_AllocationHdr_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BankTransfer_ID` | [`C_BankTransfer`](#c_banktransfer) | C_BankTransfer_ID ile eşleşir |
| `C_CashLine_ID` | [`C_CashLine`](#c_cashline) | C_CashLine_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_PaymentTransaction

Çevrim içi ödeme işlemleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaymentTransaction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaymentTransaction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `A_City` | varchar |  | Hesap sahibinin şehri |
| `A_Country` | varchar |  | Hesap sahibinin ülkesi |
| `A_EMail` | varchar |  | Hesap sahibinin e-postası |
| `A_Name` | varchar |  | Hesap sahibinin adı |
| `A_State` | varchar |  | Hesap sahibinin bölgesi |
| `A_Street` | varchar |  | Hesap sahibinin adresi |
| `A_Zip` | varchar |  | Hesap sahibinin posta kodu |
| `AccountNo` | varchar |  | Hesap numarası |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BP_BankAccount_ID` | numeric | 10 | Carinin banka hesabı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashBook_ID` | numeric | 10 | Kasa defteri |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_POSTenderType_ID` | numeric | 10 | POS ödeme aracı |
| `C_PaymentBatch_ID` | numeric | 10 | Ödeme grubu |
| `C_PaymentProcessor_ID` | numeric | 10 | Ödeme sağlayıcısı |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `C_Project_ID` | numeric | 10 | Proje |
| `CheckNo` | varchar |  | Çek numarası |
| `CreditCardExpMM` | numeric | 10 | Kartın son kullanma ayı |
| `CreditCardExpYY` | numeric | 10 | Kartın son kullanma yılı |
| `CreditCardNumber` | varchar |  | Numara |
| `CreditCardType` | varchar |  | Kredi kartı türü |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `IBAN` | varchar |  | IBAN |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsReceipt` | char | 1 | Tahsilat mı? (`Y` tahsilat, `N` ödeme) |
| `IsSelfService` | char | 1 | Self servis mi? |
| `IsVoided` | char | 1 | İptal edildi mi? |
| `PONum` | varchar |  | Karşı tarafın sipariş numarası |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `Processed` | char | 1 | İşlendi mi? |
| `R_AuthCode` | varchar |  | Onay kodu |
| `R_Info` | varchar |  | Bilgi |
| `R_PnRef` | varchar |  | Referans |
| `R_RespMsg` | varchar |  | Cevap mesajı |
| `R_Result` | varchar |  | Sonuç |
| `RoutingNo` | varchar |  | Banka yönlendirme numarası |
| `SwiftCode` | varchar |  | SWIFT kodu |
| `TaxAmt` | numeric |  | Vergi tutarı |
| `TenderType` | varchar |  | Ödeme aracı (`A` havale, `C` kredi kartı, `D` otomatik tahsilat, `K` çek, `T` hesap, `X` nakit) |
| `TrxType` | varchar |  | İşlem türü |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `VoiceAuthCode` | varchar |  | Sesli onay kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | C_BP_BankAccount_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | C_CashBook_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | C_POSTenderType_ID ile eşleşir |
| `C_PaymentBatch_ID` | [`C_PaymentBatch`](#c_paymentbatch) | C_PaymentBatch_ID ile eşleşir |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | C_PaymentProcessor_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_PaymentBatch

Ödeme grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaymentBatch_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaymentBatch_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_PaymentProcessor_ID` | numeric | 10 | Ödeme sağlayıcısı |
| `DocumentNo` | varchar |  | Belge numarası |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | C_PaymentProcessor_ID ile eşleşir |

## C_PaymentProcessor

Ödeme sağlayıcıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaymentProcessor_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaymentProcessor_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Sequence_ID` | numeric | 10 | Sıra |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Commission` | numeric |  | Komisyon yüzdesi |
| `CostPerTrx` | numeric |  | İşlem başına maliyet |
| `Description` | varchar |  | Açıklama |
| `MinimumAmt` | numeric |  | En az tutar |
| `Name` | varchar |  | Ad |
| `TrxType` | varchar |  | İşlem türü |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Sequence_ID` | [`AD_Sequence`](17-sistem.md#ad_sequence) | AD_Sequence_ID ile eşleşir |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_PaySelection

Ödeme seçimleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaySelection_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaySelection_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `Description` | varchar |  | Açıklama |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Name` | varchar |  | Ad |
| `PayDate` | timestamp |  | Ödeme tarihi |
| `Processed` | char | 1 | İşlendi mi? |
| `TotalAmt` | numeric |  | Toplam tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |

## C_PaySelectionLine

Ödenecek faturalar

**Birincil anahtar:** `C_PaySelectionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaySelectionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_PaySelectionCheck_ID` | numeric | 10 | Hazırlanan ödeme |
| `C_PaySelection_ID` | numeric | 10 | Ödeme seçimi |
| `Description` | varchar |  | Açıklama |
| `DifferenceAmt` | numeric |  | Fark |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `IsManual` | char | 1 | Elle mi girildi? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `Line` | numeric | 10 | Satır numarası |
| `OpenAmt` | numeric |  | Açık tutar |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Processed` | char | 1 | İşlendi mi? |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_PaySelectionCheck_ID` | [`C_PaySelectionCheck`](#c_payselectioncheck) | C_PaySelectionCheck_ID ile eşleşir |
| `C_PaySelection_ID` | [`C_PaySelection`](#c_payselection) | C_PaySelection_ID ile eşleşir |

## C_PaySelectionCheck

Hazırlanan çek ve ödemeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_PaySelectionCheck_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_PaySelectionCheck_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BP_BankAccount_ID` | numeric | 10 | Carinin banka hesabı |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_PaySelection_ID` | numeric | 10 | Ödeme seçimi |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsReceipt` | char | 1 | Tahsilat mı? (`Y` tahsilat, `N` ödeme) |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric | 10 | Miktar |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BP_BankAccount_ID` | [`C_BP_BankAccount`](01-cari.md#c_bp_bankaccount) | C_BP_BankAccount_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_PaySelection_ID` | [`C_PaySelection`](#c_payselection) | C_PaySelection_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_DepositBatch

Bankaya yatırılan tahsilat grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_DepositBatch_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DepositBatch_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |

## C_DepositBatchLine

Yatırılan grubun tahsilatları

**Birincil anahtar:** `C_DepositBatchLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_DepositBatchLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_DepositBatch_ID` | numeric | 10 | Bankaya yatırılan grup |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `Line` | numeric | 10 | Satır numarası |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | C_DepositBatch_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_Bank

Bankalar

**Birincil anahtar:** `C_Bank_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Bank_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Location_ID` | numeric | 10 | Adres |
| `Description` | varchar |  | Açıklama |
| `IsOwnBank` | char | 1 | Kendi bankamız mı? |
| `Name` | varchar |  | Ad |
| `RoutingNo` | varchar |  | Banka yönlendirme numarası |
| `SwiftCode` | varchar |  | SWIFT kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |

## C_BankAccount

Banka ve kasa hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BankAccount_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankAccount_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AccountNo` | varchar |  | Hesap numarası |
| `BBAN` | varchar |  | Ulusal hesap numarası (BBAN) |
| `BankAccountType` | varchar |  | Banka hesabı türü (`B` nakit, `C` vadesiz, `D` kart, `S` vadeli) |
| `C_Bank_ID` | numeric | 10 | Banka |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `CreditLimit` | numeric |  | Kredi limiti |
| `CurrentBalance` | numeric |  | Güncel bakiye |
| `Description` | varchar |  | Açıklama |
| `IBAN` | varchar |  | IBAN |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Bank_ID` | [`C_Bank`](#c_bank) | C_Bank_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_BankAccountDoc

Banka hesabının çek numaraları

**Birincil anahtar:** `C_BankAccountDoc_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankAccountDoc_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `Check_PrintFormat_ID` | numeric | 10 | Çek baskı biçimi |
| `CurrentNext` | numeric | 10 | Sonraki numara |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `Check_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |

## C_BankAccount_Acct

Banka hesabının muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `B_Asset_Acct` | numeric | 10 | Banka hesabı (muhasebe) |
| `B_InTransit_Acct` | numeric | 10 | Yoldaki para hesabı |
| `B_InterestExp_Acct` | numeric | 10 | Banka faiz gideri hesabı |
| `B_InterestRev_Acct` | numeric | 10 | Banka faiz geliri hesabı |
| `B_PaymentSelect_Acct` | numeric | 10 | Ödeme seçimi |
| `B_UnallocatedCash_Acct` | numeric | 10 | Eşleşmemiş tahsilat hesabı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `B_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InTransit_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InterestExp_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_InterestRev_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_PaymentSelect_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `B_UnallocatedCash_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |

## C_BankAccount_Processor

Banka hesabının ödeme sağlayıcısı ayarları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_PaymentProcessor_ID` | numeric | 10 | Ödeme sağlayıcısı |
| `MinimumAmt` | numeric |  | En az tutar |
| `Password` | varchar |  | Şifre |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](#c_paymentprocessor) | C_PaymentProcessor_ID ile eşleşir |

## C_BankStatement

Banka ekstreleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BankStatement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankStatement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BeginningBalance` | numeric |  | Açılış bakiyesi |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `EndingBalance` | numeric |  | Kapanış bakiyesi |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsManual` | char | 1 | Elle mi girildi? |
| `Name` | varchar |  | Ad |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `StatementDate` | timestamp |  | Ekstre tarihi |
| `StatementDifference` | numeric |  | Ekstre farkı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |

## C_BankStatementLine

Banka ekstresi satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BankStatementLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankStatementLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BankStatement_ID` | numeric | 10 | Banka ekstresi |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_DepositBatch_ID` | numeric | 10 | Bankaya yatırılan grup |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CreatePayment` | varchar |  | Ödeme oluşturulsun mu? |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `EftAmt` | numeric |  | Elektronik ekstredeki tutar |
| `EftCheckNo` | varchar |  | Elektronik ekstredeki çek numarası |
| `EftMemo` | varchar |  | Elektronik ekstredeki açıklama |
| `EftPayee` | varchar |  | Elektronik ekstredeki alıcı |
| `EftReference` | varchar |  | Elektronik ekstredeki referans |
| `EftTrxID` | varchar |  | Elektronik ekstredeki işlem numarası |
| `InterestAmt` | numeric |  | Faiz tutarı |
| `IsManual` | char | 1 | Elle mi girildi? |
| `IsReversal` | char | 1 | Ters kayıt mı? |
| `Line` | numeric | 10 | Satır numarası |
| `Memo` | varchar |  | Kısa not |
| `Processed` | char | 1 | İşlendi mi? |
| `ReferenceNo` | varchar |  | Referans numarası |
| `StatementLineDate` | timestamp |  | Ekstre satırı tarihi |
| `StmtAmt` | numeric |  | Ekstre tutarı |
| `TrxAmt` | numeric |  | İşlem tutarı |
| `ValutaDate` | timestamp |  | Geçerlilik tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BankStatement_ID` | [`C_BankStatement`](#c_bankstatement) | C_BankStatement_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_DepositBatch_ID` | [`C_DepositBatch`](#c_depositbatch) | C_DepositBatch_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_BankTransfer

Banka hesapları arası transferler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BankTransfer_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BankTransfer_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `From_AD_Org_ID` | numeric | 10 | Çıkış organizasyonu |
| `From_Amt` | numeric |  | Çıkış tutarı |
| `From_C_BPartner_ID` | numeric | 10 | Kaynak cari |
| `From_C_BankAccount_ID` | numeric | 10 | Çıkış banka hesabı |
| `From_C_Currency_ID` | numeric | 10 | Çıkış para birimi |
| `IsOverrideCurrencyRate` | char | 1 | Kur elle mi verildi? |
| `PayDate` | timestamp |  | Ödeme tarihi |
| `Processed` | char | 1 | İşlendi mi? |
| `Rate` | numeric |  | Oran |
| `To_AD_Org_ID` | numeric | 10 | Giriş organizasyonu |
| `To_Amt` | numeric |  | Giriş tutarı |
| `To_C_BPartner_ID` | numeric | 10 | Hedef cari |
| `To_C_BankAccount_ID` | numeric | 10 | Giriş banka hesabı |
| `To_C_Currency_ID` | numeric | 10 | Giriş para birimi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `From_C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `From_C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `From_C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `To_C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `To_C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `To_C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_CashBook

Kasa defterleri

**Birincil anahtar:** `C_CashBook_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CashBook_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_CashBook_Acct

Kasa defterinin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CB_Asset_Acct` | numeric | 10 | Kasa hesabı |
| `CB_CashTransfer_Acct` | numeric | 10 | Kasa transfer hesabı |
| `CB_Differences_Acct` | numeric | 10 | Kasa farkı hesabı |
| `CB_Expense_Acct` | numeric | 10 | Kasa gideri hesabı |
| `CB_Receipt_Acct` | numeric | 10 | Kasa geliri hesabı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_CashBook_ID` | numeric | 10 | Kasa defteri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `CB_Asset_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_CashTransfer_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Differences_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Expense_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `CB_Receipt_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | C_CashBook_ID ile eşleşir |

## C_Cash

Kasa fişleri

**Birincil anahtar:** `C_Cash_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Cash_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `BeginningBalance` | numeric |  | Açılış bakiyesi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashBook_ID` | numeric | 10 | Kasa defteri |
| `C_Project_ID` | numeric | 10 | Proje |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `EndingBalance` | numeric |  | Kapanış bakiyesi |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Name` | varchar |  | Ad |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `StatementDate` | timestamp |  | Ekstre tarihi |
| `StatementDifference` | numeric |  | Ekstre farkı |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | C_CashBook_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_CashLine

Kasa hareketleri

**Birincil anahtar:** `C_CashLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CashLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amount` | numeric |  | Tutar |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_Cash_ID` | numeric | 10 | Kasa fişi |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `CashType` | varchar |  | Kasa hareketi türü (`C` masraf, `D` fark, `E` genel gider, `I` fatura, `R` genel tahsilat, `T` banka transferi) |
| `Description` | varchar |  | Açıklama |
| `DiscountAmt` | numeric |  | İskonto tutarı |
| `IsGenerated` | char | 1 | Oluşturuldu mu? |
| `Line` | numeric | 10 | Satır numarası |
| `Processed` | char | 1 | İşlendi mi? |
| `WriteOffAmt` | numeric |  | Silinen (küçük fark) tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_Cash_ID` | [`C_Cash`](#c_cash) | C_Cash_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_CashPlan

Nakit planları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_CashPlan_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CashPlan_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Project_ID` | numeric | 10 | Proje |
| `CashFlowType` | varchar |  | Nakit akışı türü (`F` finansman, `I` yatırım, `O` faaliyet) |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `DateDoc` | timestamp |  | Belge tarihi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `GrandTotal` | numeric |  | Genel toplam |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `Processed` | char | 1 | İşlendi mi? |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_CashPlanLine

Nakit planı satırları

**Birincil anahtar:** `C_CashPlanLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CashPlanLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CashPlan_ID` | numeric | 10 | Nakit planı |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `DateTrx` | timestamp |  | İşlem tarihi |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `LineTotalAmt` | numeric |  | Vergi dahil satır toplamı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `Probability` | numeric |  | Olasılık |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyEntered` | numeric |  | Miktar |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CashPlan_ID` | [`C_CashPlan`](#c_cashplan) | C_CashPlan_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## C_POS

POS terminalleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_POS_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_POS_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BankAccount_ID` | numeric | 10 | Banka hesabı |
| `C_CashBook_ID` | numeric | 10 | Kasa defteri |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `PrinterName` | varchar |  | Yazıcı adı |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BankAccount_ID` | [`C_BankAccount`](#c_bankaccount) | C_BankAccount_ID ile eşleşir |
| `C_CashBook_ID` | [`C_CashBook`](#c_cashbook) | C_CashBook_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_POSPayment

POS ödemeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_POSPayment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_POSPayment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Name` | varchar |  | Hesap sahibinin adı |
| `AccountNo` | varchar |  | Hesap numarası |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_POSTenderType_ID` | numeric | 10 | POS ödeme aracı |
| `C_Payment_ID` | numeric | 10 | Ödeme veya tahsilat |
| `CheckNo` | varchar |  | Çek numarası |
| `CreditCardNumber` | varchar |  | Numara |
| `CreditCardType` | varchar |  | Kredi kartı türü |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `Help` | varchar |  | Yardım metni |
| `IBAN` | varchar |  | IBAN |
| `PayAmt` | numeric |  | Ödeme tutarı |
| `Processed` | char | 1 | İşlendi mi? |
| `RoutingNo` | varchar |  | Banka yönlendirme numarası |
| `SwiftCode` | varchar |  | SWIFT kodu |
| `TenderType` | varchar |  | Ödeme aracı (`A` havale, `C` kredi kartı, `D` otomatik tahsilat, `K` çek, `T` hesap, `X` nakit) |
| `VoiceAuthCode` | varchar |  | Sesli onay kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_POSTenderType_ID` | [`C_POSTenderType`](#c_postendertype) | C_POSTenderType_ID ile eşleşir |
| `C_Payment_ID` | [`C_Payment`](#c_payment) | C_Payment_ID ile eşleşir |

## C_POSTenderType

POS ödeme araçları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_POSTenderType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_POSTenderType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `TenderType` | varchar |  | Ödeme aracı (`A` havale, `C` kredi kartı, `D` otomatik tahsilat, `K` çek, `T` hesap, `X` nakit) |
| `Value` | varchar |  | Arama kodu |

## C_POSKey

POS ekranı tuşları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_POSKey_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_POSKey_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Image_ID` | numeric | 10 | Resim |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `AD_PrintFont_ID` | numeric | 10 | Yazı tipi |
| `Description` | varchar |  | Açıklama |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `Qty` | numeric |  | Miktar |
| `SeqNo` | numeric | 10 | Sıra |
| `Text` | varchar |  | Açıklama |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | AD_Image_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
