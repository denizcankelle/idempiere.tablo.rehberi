# Cari ve Adres Modülü

[← Ana sayfa](../README.md) · 26 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`C_BPartner`](#c_bpartner) | Cariler (müşteri, satıcı, çalışan) | 62 |
| [`C_BPartner_Location`](#c_bpartner_location) | Cari adresleri | 13 |
| [`C_BP_Group`](#c_bp_group) | Cari grupları | 13 |
| [`C_BP_Group_Acct`](#c_bp_group_acct) | Cari grubunun muhasebe hesapları | 13 |
| [`C_BP_Customer_Acct`](#c_bp_customer_acct) | Müşterinin muhasebe hesapları | 5 |
| [`C_BP_Vendor_Acct`](#c_bp_vendor_acct) | Satıcının muhasebe hesapları | 5 |
| [`C_BP_Employee_Acct`](#c_bp_employee_acct) | Çalışanın muhasebe hesapları | 2 |
| [`C_BP_BankAccount`](#c_bp_bankaccount) | Cari banka hesapları | 22 |
| [`C_BP_Relation`](#c_bp_relation) | Cariler arası ilişkiler | 11 |
| [`C_BP_ShippingAcct`](#c_bp_shippingacct) | Carinin taşıyıcı hesapları | 5 |
| [`C_BP_Withholding`](#c_bp_withholding) | Carinin stopaj ayarları | 5 |
| [`C_BPartner_Product`](#c_bpartner_product) | Carinin ürün kodları | 10 |
| [`C_Location`](#c_location) | Adresler | 15 |
| [`C_City`](#c_city) | Şehirler | 8 |
| [`C_Region`](#c_region) | Bölgeler ve iller | 5 |
| [`C_Country`](#c_country) | Ülkeler | 11 |
| [`C_CountryGroup`](#c_countrygroup) | Ülke grupları | 7 |
| [`C_CountryGroupCountry`](#c_countrygroupcountry) | Gruptaki ülkeler | 5 |
| [`C_Greeting`](#c_greeting) | Hitaplar | 4 |
| [`C_SalesRegion`](#c_salesregion) | Satış bölgeleri | 7 |
| [`C_ContactActivity`](#c_contactactivity) | Görüşme ve ziyaret kayıtları | 10 |
| [`C_Opportunity`](#c_opportunity) | Satış fırsatları | 17 |
| [`C_SalesStage`](#c_salesstage) | Satış aşamaları | 6 |
| [`C_Campaign`](#c_campaign) | Pazarlama kampanyaları | 9 |
| [`C_Channel`](#c_channel) | Satış kanalları | 4 |
| [`C_InterOrg_Acct`](#c_interorg_acct) | Organizasyonlar arası hesaplar | 3 |

## C_BPartner

Cariler (müşteri, satıcı, çalışan)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BPartner_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Language` | varchar |  | Dil |
| `AD_OrgBP_ID` | numeric | 10 | Bağlı organizasyon |
| `AcqusitionCost` | numeric |  | Kazanma maliyeti |
| `ActualLifeTimeValue` | numeric |  | Toplam ciro |
| `BPartner_Parent_ID` | numeric | 10 | Bağlı olduğu ana cari |
| `C_BP_Group_ID` | numeric | 10 | Cari grubu |
| `C_Dunning_ID` | numeric | 10 | İhtar tanımı |
| `C_Greeting_ID` | numeric | 10 | Hitap |
| `C_InvoiceSchedule_ID` | numeric | 10 | Fatura takvimi |
| `C_PaymentTerm_ID` | numeric | 10 | Ödeme koşulu |
| `C_TaxGroup_ID` | numeric | 10 | Vergi grubu |
| `DUNS` | varchar |  | D-U-N-S numarası |
| `DeliveryRule` | varchar |  | Teslim kuralı (`A` stok oldukça, `F` stoka bakmadan, `L` satır tamamlanınca, `M` elle, `O` sipariş tamamlanınca, `R` ödemeden sonra) |
| `DeliveryViaRule` | varchar |  | Teslim yolu (`D` teslimat, `P` müşteri alır, `S` taşıyıcı) |
| `Description` | varchar |  | Açıklama |
| `DocumentCopies` | numeric | 10 | Kopya sayısı |
| `FirstSale` | timestamp |  | İlk satış tarihi |
| `FlatDiscount` | numeric |  | Sabit iskonto yüzdesi |
| `FreightCostRule` | varchar |  | Navlun kuralı (`C` hesaplanan, `F` sabit fiyat, `I` navlun dahil, `L` satır, `U` müşterinin taşıyıcı hesabı) |
| `InvoiceRule` | varchar |  | Faturalama kuralı (`D` teslimden sonra, `I` hemen, `O` siparişin tamamı teslim edilince, `S` müşterinin fatura takvimine göre) |
| `Invoice_PrintFormat_ID` | numeric | 10 | Fatura baskı biçimi |
| `IsCustomer` | char | 1 | Müşteri mi? |
| `IsDiscountPrinted` | char | 1 | İskonto yazdırılsın mı? |
| `IsEmployee` | char | 1 | Çalışan mı? |
| `IsManufacturer` | char | 1 | Üretici mi? |
| `IsOneTime` | char | 1 | Tek seferlik cari mi? |
| `IsPOTaxExempt` | char | 1 | Alışta vergiden muaf mı? |
| `IsProspect` | char | 1 | Aday müşteri mi? |
| `IsSalesRep` | char | 1 | Satış temsilcisi |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `IsTaxExempt` | char | 1 | Satışta vergiden muaf mı? |
| `IsVendor` | char | 1 | Satıcı mı? |
| `Logo_ID` | numeric | 10 | Logo |
| `M_DiscountSchema_ID` | numeric | 10 | İskonto şeması |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `NAICS` | varchar |  | Sektör kodu |
| `Name` | varchar |  | Ad |
| `Name2` | varchar |  | İkinci ad |
| `NumberEmployees` | numeric | 10 | Çalışan sayısı |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PO_DiscountSchema_ID` | numeric | 10 | Alış iskonto şeması |
| `PO_PaymentTerm_ID` | numeric | 10 | Alış ödeme koşulu |
| `PO_PriceList_ID` | numeric | 10 | Alış fiyat listesi |
| `PaymentRule` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `PaymentRulePO` | varchar |  | Ödeme şekli (`B` nakit, `D` otomatik tahsilat, `K` kredi kartı, `M` karma POS ödemesi, `P` veresiye (vadeli), `S` çek, `T` havale) |
| `PotentialLifeTimeValue` | numeric |  | Beklenen toplam ciro |
| `Rating` | varchar |  | Değerlendirme |
| `ReferenceNo` | varchar |  | Referans numarası |
| `SOCreditStatus` | varchar |  | Kredi durumu (`H` yeni sipariş kapalı, `O` uygun, `S` durduruldu, `W` izlemede, `X` kontrol yok) |
| `SO_CreditLimit` | numeric |  | Kredi limiti |
| `SO_CreditUsed` | numeric |  | Kullanılan kredi |
| `SO_Description` | varchar |  | Sipariş açıklaması |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `SalesVolume` | numeric | 10 | Satış hacmi (bin) |
| `SendEMail` | char | 1 | E-posta gönderilsin mi? |
| `ShareOfCustomer` | numeric | 10 | Pazar payı |
| `ShelfLifeMinPct` | numeric | 10 | En az raf ömrü yüzdesi |
| `TaxID` | varchar |  | Vergi numarası |
| `TotalOpenBalance` | numeric |  | Açık bakiye (alacak eksi borç, muhasebe para birimi) |
| `URL` | varchar |  | Web adresi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BP_Group_ID` | [`C_BP_Group`](#c_bp_group) | C_BP_Group_ID ile eşleşir |
| `C_Dunning_ID` | [`C_Dunning`](07-fatura.md#c_dunning) | C_Dunning_ID ile eşleşir |
| `C_Greeting_ID` | [`C_Greeting`](#c_greeting) | C_Greeting_ID ile eşleşir |
| `C_InvoiceSchedule_ID` | [`C_InvoiceSchedule`](07-fatura.md#c_invoiceschedule) | C_InvoiceSchedule_ID ile eşleşir |
| `C_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |
| `C_TaxGroup_ID` | [`C_TaxGroup`](07-fatura.md#c_taxgroup) | C_TaxGroup_ID ile eşleşir |
| `Invoice_PrintFormat_ID` | [`AD_PrintFormat`](18-sozluk.md#ad_printformat) | AD_PrintFormat_ID ile eşleşir |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `PO_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `PO_PaymentTerm_ID` | [`C_PaymentTerm`](07-fatura.md#c_paymentterm) | C_PaymentTerm_ID ile eşleşir |
| `PO_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_BPartner_Location

Cari adresleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BPartner_Location_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BPartner_Location_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Location_ID` | numeric | 10 | Adres |
| `C_SalesRegion_ID` | numeric | 10 | Satış bölgesi |
| `Fax` | varchar |  | Faks |
| `ISDN` | varchar |  | ISDN numarası |
| `IsBillTo` | char | 1 | Fatura adresi mi? |
| `IsPayFrom` | char | 1 | Ödeme adresi mi? |
| `IsRemitTo` | char | 1 | Havale adresi mi? |
| `IsShipTo` | char | 1 | Sevk adresi mi? |
| `Name` | varchar |  | Ad |
| `Phone` | varchar |  | Telefon |
| `Phone2` | varchar |  | İkinci telefon |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Location_ID` | [`C_Location`](#c_location) | C_Location_ID ile eşleşir |
| `C_SalesRegion_ID` | [`C_SalesRegion`](#c_salesregion) | C_SalesRegion_ID ile eşleşir |

## C_BP_Group

Cari grupları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BP_Group_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BP_Group_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `C_Dunning_ID` | numeric | 10 | İhtar tanımı |
| `CreditWatchPercent` | numeric |  | Kredi uyarı yüzdesi |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `M_DiscountSchema_ID` | numeric | 10 | İskonto şeması |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `Name` | varchar |  | Ad |
| `PO_DiscountSchema_ID` | numeric | 10 | Alış iskonto şeması |
| `PO_PriceList_ID` | numeric | 10 | Alış fiyat listesi |
| `PriceMatchTolerance` | numeric |  | Fiyat eşleştirme toleransı |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Dunning_ID` | [`C_Dunning`](07-fatura.md#c_dunning) | C_Dunning_ID ile eşleşir |
| `M_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |
| `PO_DiscountSchema_ID` | [`M_DiscountSchema`](03-fiyat.md#m_discountschema) | M_DiscountSchema_ID ile eşleşir |
| `PO_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |

## C_BP_Group_Acct

Cari grubunun muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BP_Group_ID` | numeric | 10 | Cari grubu |
| `C_Prepayment_Acct` | numeric | 10 | Alınan avanslar hesabı |
| `C_Receivable_Acct` | numeric | 10 | Alıcılar hesabı |
| `C_Receivable_Services_Acct` | numeric | 10 | Hizmet alacakları hesabı |
| `NotInvoicedReceipts_Acct` | numeric | 10 | Faturası gelmemiş mal kabul hesabı |
| `PayDiscount_Exp_Acct` | numeric | 10 | Ödeme iskontosu gideri hesabı |
| `PayDiscount_Rev_Acct` | numeric | 10 | Ödeme iskontosu geliri hesabı |
| `UnEarnedRevenue_Acct` | numeric | 10 | Ertelenmiş gelir hesabı |
| `V_Liability_Acct` | numeric | 10 | Satıcılar hesabı |
| `V_Liability_Services_Acct` | numeric | 10 | Hizmet borçları hesabı |
| `V_Prepayment_Acct` | numeric | 10 | Verilen avanslar hesabı |
| `WriteOff_Acct` | numeric | 10 | Silinen alacak hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BP_Group_ID` | [`C_BP_Group`](#c_bp_group) | C_BP_Group_ID ile eşleşir |
| `C_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `NotInvoicedReceipts_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PayDiscount_Exp_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `PayDiscount_Rev_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `UnEarnedRevenue_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Liability_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `WriteOff_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_BP_Customer_Acct

Müşterinin muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Prepayment_Acct` | numeric | 10 | Alınan avanslar hesabı |
| `C_Receivable_Acct` | numeric | 10 | Alıcılar hesabı |
| `C_Receivable_Services_Acct` | numeric | 10 | Hizmet alacakları hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `C_Receivable_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_BP_Vendor_Acct

Satıcının muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `V_Liability_Acct` | numeric | 10 | Satıcılar hesabı |
| `V_Liability_Services_Acct` | numeric | 10 | Hizmet borçları hesabı |
| `V_Prepayment_Acct` | numeric | 10 | Verilen avanslar hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `V_Liability_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Liability_Services_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `V_Prepayment_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## C_BP_Employee_Acct

Çalışanın muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_BPartner_ID` | numeric | 10 | Cari |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |

## C_BP_BankAccount

Cari banka hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BP_BankAccount_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BP_BankAccount_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `A_City` | varchar |  | Hesap sahibinin şehri |
| `A_Country` | varchar |  | Hesap sahibinin ülkesi |
| `A_EMail` | varchar |  | Hesap sahibinin e-postası |
| `A_Name` | varchar |  | Hesap sahibinin adı |
| `A_State` | varchar |  | Hesap sahibinin bölgesi |
| `A_Street` | varchar |  | Hesap sahibinin adresi |
| `A_Zip` | varchar |  | Hesap sahibinin posta kodu |
| `AccountNo` | varchar |  | Hesap numarası |
| `BPBankAcctUse` | varchar |  | Hesap kullanımı (`B` ikisi, `D` otomatik tahsilat, `N` yok, `T` havale) |
| `BankAccountType` | varchar |  | Banka hesabı türü (`B` nakit, `C` vadesiz, `D` kart, `S` vadeli) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Bank_ID` | numeric | 10 | Banka |
| `C_PaymentProcessor_ID` | numeric | 10 | Ödeme sağlayıcısı |
| `CreditCardExpMM` | numeric | 10 | Kartın son kullanma ayı |
| `CreditCardExpYY` | numeric | 10 | Kartın son kullanma yılı |
| `CreditCardNumber` | varchar |  | Numara |
| `CreditCardType` | varchar |  | Kredi kartı türü |
| `IBAN` | varchar |  | IBAN |
| `IsACH` | char | 1 | ACH hesabı mı? |
| `RoutingNo` | varchar |  | Banka yönlendirme numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Bank_ID` | [`C_Bank`](08-odeme.md#c_bank) | C_Bank_ID ile eşleşir |
| `C_PaymentProcessor_ID` | [`C_PaymentProcessor`](08-odeme.md#c_paymentprocessor) | C_PaymentProcessor_ID ile eşleşir |

## C_BP_Relation

Cariler arası ilişkiler

**Birincil anahtar:** `C_BP_Relation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BP_Relation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartnerRelation_ID` | numeric | 10 | İlişkili cari |
| `C_BPartnerRelation_Location_ID` | numeric | 10 | İlişkili carinin adresi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `Description` | varchar |  | Açıklama |
| `IsBillTo` | char | 1 | Fatura adresi mi? |
| `IsPayFrom` | char | 1 | Ödeme adresi mi? |
| `IsRemitTo` | char | 1 | Havale adresi mi? |
| `IsShipTo` | char | 1 | Sevk adresi mi? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartnerRelation_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartnerRelation_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |

## C_BP_ShippingAcct

Carinin taşıyıcı hesapları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_BP_ShippingAcct_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BP_ShippingAcct_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `M_ShippingProcessor_ID` | numeric | 10 | Sevkiyat sağlayıcısı |
| `ShipperAccount` | varchar |  | Taşıyıcı hesap numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |

## C_BP_Withholding

Carinin stopaj ayarları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Withholding_ID` | numeric | 10 | Stopaj |
| `ExemptReason` | varchar |  | Muafiyet nedeni |
| `IsMandatoryWithholding` | char | 1 | Stopaj zorunlu mu? |
| `IsTemporaryExempt` | char | 1 | Geçici olarak muaf mı? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Withholding_ID` | [`C_Withholding`](07-fatura.md#c_withholding) | C_Withholding_ID ile eşleşir |

## C_BPartner_Product

Carinin ürün kodları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Description` | varchar |  | Açıklama |
| `IsManufacturer` | char | 1 | Üretici mi? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Manufacturer` | varchar |  | Üretici |
| `QualityRating` | numeric |  | Kalite puanı |
| `ShelfLifeMinDays` | numeric | 10 | En az raf ömrü (gün) |
| `ShelfLifeMinPct` | numeric | 10 | En az raf ömrü yüzdesi |
| `VendorCategory` | varchar |  | Carideki kategori |
| `VendorProductNo` | varchar |  | Carinin ürün kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## C_Location

Adresler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Location_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Location_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Address1` | varchar |  | Adres satırı 1 |
| `Address2` | varchar |  | Adres satırı 2 |
| `Address3` | varchar |  | Adres satırı 3 |
| `Address4` | varchar |  | Adres satırı 4 |
| `Address5` | varchar |  | Adres satırı 5 |
| `C_City_ID` | numeric | 10 | Şehir |
| `C_Country_ID` | numeric | 10 | Ülke |
| `C_Region_ID` | numeric | 10 | Bölge veya il |
| `City` | varchar |  | Şehir |
| `Comments` | varchar |  | Yorumlar |
| `IsValid` | char | 1 | Geçerli mi? |
| `Postal` | varchar |  | Posta kodu |
| `RegionName` | varchar |  | Bölge veya il |
| `Result` | varchar |  | Sonuç |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_City_ID` | [`C_City`](#c_city) | C_City_ID ile eşleşir |
| `C_Country_ID` | [`C_Country`](#c_country) | C_Country_ID ile eşleşir |
| `C_Region_ID` | [`C_Region`](#c_region) | C_Region_ID ile eşleşir |

## C_City

Şehirler

**Birincil anahtar:** `C_City_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_City_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AreaCode` | varchar |  | Alan kodu |
| `C_Country_ID` | numeric | 10 | Ülke |
| `C_Region_ID` | numeric | 10 | Bölge veya il |
| `Coordinates` | varchar |  | Koordinat |
| `Locode` | varchar |  | Konum kodu (UN/LOCODE) |
| `Name` | varchar |  | Ad |
| `Postal` | varchar |  | Posta kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Country_ID` | [`C_Country`](#c_country) | C_Country_ID ile eşleşir |
| `C_Region_ID` | [`C_Region`](#c_region) | C_Region_ID ile eşleşir |

## C_Region

Bölgeler ve iller

**Birincil anahtar:** `C_Region_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Region_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Country_ID` | numeric | 10 | Ülke |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Country_ID` | [`C_Country`](#c_country) | C_Country_ID ile eşleşir |

## C_Country

Ülkeler

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Country_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Country_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Language` | varchar |  | Dil |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `CountryCode` | varchar |  | ISO ülke kodu |
| `Description` | varchar |  | Açıklama |
| `DisplaySequence` | varchar |  | Adres baskı biçimi |
| `ExpressionPostal` | varchar |  | Posta kodu biçimi |
| `HasPostal_Add` | char | 1 | Ek posta kodu |
| `HasRegion` | char | 1 | Bölgesi var mı? |
| `Name` | varchar |  | Ad |
| `RegionName` | varchar |  | Bölge veya il |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |

## C_CountryGroup

Ülke grupları

**Birincil anahtar:** `C_CountryGroup_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CountryGroup_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `Value` | varchar |  | Arama kodu |

## C_CountryGroupCountry

Gruptaki ülkeler

**Birincil anahtar:** `C_CountryGroupCountry_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_CountryGroupCountry_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_CountryGroup_ID` | numeric | 10 | Ülke grubu |
| `C_Country_ID` | numeric | 10 | Ülke |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CountryGroup_ID` | [`C_CountryGroup`](#c_countrygroup) | C_CountryGroup_ID ile eşleşir |
| `C_Country_ID` | [`C_Country`](#c_country) | C_Country_ID ile eşleşir |

## C_Greeting

Hitaplar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_Greeting_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Greeting_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Greeting` | varchar |  | Hitap |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

## C_SalesRegion

Satış bölgeleri

**Birincil anahtar:** `C_SalesRegion_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_SalesRegion_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_ContactActivity

Görüşme ve ziyaret kayıtları

**Birincil anahtar:** `C_ContactActivity_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_ContactActivity_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Opportunity_ID` | numeric | 10 | Satış fırsatı |
| `Comments` | varchar |  | Yorumlar |
| `ContactActivityType` | varchar |  | Görüşme türü (`EM` e-posta, `ME` toplantı, `PC` telefon görüşmesi, `TA` görev) |
| `Description` | varchar |  | Açıklama |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `IsComplete` | char | 1 | Tamamlandı mı? |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `StartDate` | timestamp |  | Başlangıç tarihi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Opportunity_ID` | [`C_Opportunity`](#c_opportunity) | C_Opportunity_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_Opportunity

Satış fırsatları

**Birincil anahtar:** `C_Opportunity_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Opportunity_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_SalesStage_ID` | numeric | 10 | Satış aşaması |
| `CloseDate` | timestamp |  | Kapanış tarihi |
| `Comments` | varchar |  | Yorumlar |
| `Cost` | numeric |  | Maliyet |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `ExpectedCloseDate` | timestamp |  | Beklenen kapanış tarihi |
| `OpportunityAmt` | numeric |  | Fırsat tutarı |
| `Probability` | numeric |  | Olasılık |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `WeightedAmt` | numeric |  | Olasılıkla ağırlıklı tutar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_SalesStage_ID` | [`C_SalesStage`](#c_salesstage) | C_SalesStage_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## C_SalesStage

Satış aşamaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `C_SalesStage_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_SalesStage_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `IsClosed` | char | 1 | Kapalı durum mu? |
| `Name` | varchar |  | Ad |
| `Probability` | numeric |  | Olasılık |
| `Value` | varchar |  | Arama kodu |

## C_Campaign

Pazarlama kampanyaları

**Birincil anahtar:** `C_Campaign_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Campaign_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Channel_ID` | numeric | 10 | Kanal |
| `Costs` | numeric |  | Maliyetler |
| `Description` | varchar |  | Açıklama |
| `EndDate` | timestamp |  | Bitiş tarihi |
| `IsSummary` | char | 1 | Üst (özet) kayıt mı? |
| `Name` | varchar |  | Ad |
| `StartDate` | timestamp |  | Başlangıç tarihi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Channel_ID` | [`C_Channel`](#c_channel) | C_Channel_ID ile eşleşir |

## C_Channel

Satış kanalları

**Birincil anahtar:** `C_Channel_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_Channel_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_PrintColor_ID` | numeric | 10 | Baskı rengi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

## C_InterOrg_Acct

Organizasyonlar arası hesaplar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `IntercompanyDueFrom_Acct` | numeric | 10 | Şirketler arası alacak hesabı |
| `IntercompanyDueTo_Acct` | numeric | 10 | Şirketler arası borç hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `IntercompanyDueFrom_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
| `IntercompanyDueTo_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |
