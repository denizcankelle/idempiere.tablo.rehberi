# Stok ve Depo Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_Warehouse`](#m_warehouse) | Depolar | 9 |
| [`M_Warehouse_Acct`](#m_warehouse_acct) | Deponun muhasebe hesapları | 3 |
| [`M_Locator`](#m_locator) | Depo gözleri | 9 |
| [`M_LocatorType`](#m_locatortype) | Depo gözü türleri | 4 |
| [`M_StorageOnHand`](#m_storageonhand) | Eldeki stok | 6 |
| [`M_StorageReservation`](#m_storagereservation) | Ayrılan ve siparişteki stok | 6 |
| [`M_StorageReservationLog`](#m_storagereservationlog) | Ayrılan stok değişiklikleri | 13 |
| [`M_Transaction`](#m_transaction) | Stok hareketleri | 13 |
| [`M_TransactionAllocation`](#m_transactionallocation) | Giriş ve çıkış hareketi eşleşmeleri | 9 |
| [`M_Inventory`](#m_inventory) | Stok sayımları ve iç kullanım | 26 |
| [`M_InventoryLine`](#m_inventoryline) | Sayım satırları | 22 |
| [`M_InventoryLineMA`](#m_inventorylinema) | Sayım satırının lot dağılımı | 5 |
| [`M_Movement`](#m_movement) | Depo transferleri | 40 |
| [`M_MovementLine`](#m_movementline) | Depo transferi satırları | 21 |
| [`M_MovementLineMA`](#m_movementlinema) | Transfer satırının lot dağılımı | 5 |
| [`M_MovementConfirm`](#m_movementconfirm) | Transfer onayları | 10 |
| [`M_MovementLineConfirm`](#m_movementlineconfirm) | Transfer onayı satırları | 10 |
| [`M_Replenish`](#m_replenish) | İkmal kuralları (en az, en çok stok) | 8 |
| [`M_PerpetualInv`](#m_perpetualinv) | Sürekli sayım planları | 7 |
| [`DD_Order`](#dd_order) | Dağıtım emirleri | 55 |
| [`DD_OrderLine`](#dd_orderline) | Dağıtım emri satırları | 34 |
| [`DD_NetworkDistribution`](#dd_networkdistribution) | Dağıtım ağları | 11 |
| [`DD_NetworkDistributionLine`](#dd_networkdistributionline) | Dağıtım ağının satırları | 10 |
| [`M_DistributionList`](#m_distributionlist) | Dağıtım listeleri | 5 |
| [`M_DistributionListLine`](#m_distributionlistline) | Dağıtım listesinin satırları | 7 |
| [`M_DistributionRun`](#m_distributionrun) | Dağıtım çalıştırmaları | 5 |
| [`M_DistributionRunLine`](#m_distributionrunline) | Dağıtım çalıştırmasının satırları | 8 |

## M_Warehouse

Depolar

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Warehouse_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Warehouse_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Location_ID` | numeric | 10 | Adres |
| `Description` | varchar |  | Açıklama |
| `IsDisallowNegativeInv` | char | 1 | Eksi stok yasak mı? |
| `IsInTransit` | char | 1 | Yolda mı? |
| `M_WarehouseSource_ID` | numeric | 10 | Kaynak depo |
| `Name` | varchar |  | Ad |
| `Separator` | varchar |  | Ayırıcı |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Location_ID` | [`C_Location`](01-cari.md#c_location) | C_Location_ID ile eşleşir |

## M_Warehouse_Acct

Deponun muhasebe hesapları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `W_Differences_Acct` | numeric | 10 | Depo farkı hesabı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `W_Differences_Acct` | [`C_ValidCombination`](09-muhasebe.md#c_validcombination) | C_ValidCombination_ID ile eşleşir |

## M_Locator

Depo gözleri

**Birincil anahtar:** `M_Locator_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Locator_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `M_LocatorType_ID` | numeric | 10 | Depo gözü türü |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `PriorityNo` | numeric | 10 | Göreli öncelik |
| `Value` | varchar |  | Arama kodu |
| `X` | varchar |  | Koridor |
| `Y` | varchar |  | Göz |
| `Z` | varchar |  | Kat |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_LocatorType_ID` | [`M_LocatorType`](#m_locatortype) | M_LocatorType_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_LocatorType

Depo gözü türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_LocatorType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_LocatorType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |

## M_StorageOnHand

Eldeki stok

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateLastInventory` | timestamp |  | Son sayım tarihi |
| `DateMaterialPolicy` | timestamp |  | Stok yöntemi (FIFO, LIFO) tarihi |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `QtyOnHand` | numeric |  | Eldeki miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_StorageReservation

Ayrılan ve siparişteki stok

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateLastInventory` | timestamp |  | Son sayım tarihi |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_StorageReservationLog

Ayrılan stok değişiklikleri

**Birincil anahtar:** `M_StorageReservationLog_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_StorageReservationLog_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `DeltaQty` | numeric |  | Miktar farkı |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `LineNo` | numeric | 10 | Satır |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `NewQty` | numeric |  | Yeni güncel miktar |
| `OldQty` | numeric |  | Eski güncel miktar |
| `Record_ID` | numeric | 10 | Bağlı kaydın numarası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_Transaction

Stok hareketleri

**Birincil anahtar:** `M_Transaction_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Transaction_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_ProjectIssue_ID` | numeric | 10 | Proje çıkışı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_MovementLine_ID` | numeric | 10 | Transfer satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_ProductionLine_ID` | numeric | 10 | Üretim satırı |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `MovementQty` | numeric |  | Hareket miktarı |
| `MovementType` | varchar |  | Hareket türü (`C+` müşteri iadesi, `C-` müşteriye sevkiyat, `I+` sayım girişi, `I-` sayım çıkışı, `M+` transfer girişi, `M-` transfer çıkışı, `P+` üretim girişi, `P-` üretim çıkışı, `V+` satıcıdan mal kabul, `V-` satıcıya iade, `W+` iş emri girişi, `W-` iş emri çıkışı) |
| `PP_Cost_Collector_ID` | numeric | 10 | Üretim maliyet kaydı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](13-proje.md#c_projectissue) | C_ProjectIssue_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | M_InventoryLine_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | M_MovementLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | M_ProductionLine_ID ile eşleşir |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | PP_Cost_Collector_ID ile eşleşir |

## M_TransactionAllocation

Giriş ve çıkış hareketi eşleşmeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IsAllocated` | char | 1 | Eşleştirildi mi? |
| `IsManual` | char | 1 | Elle mi girildi? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_ProductionLine_ID` | numeric | 10 | Üretim satırı |
| `M_Transaction_ID` | numeric | 10 | Stok hareketi |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | M_InventoryLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | M_ProductionLine_ID ile eşleşir |
| `M_Transaction_ID` | [`M_Transaction`](#m_transaction) | M_Transaction_ID ile eşleşir |

## M_Inventory

Stok sayımları ve iç kullanım

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Inventory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Inventory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_ConversionType_ID` | numeric | 10 | Kur türü |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Currency_ID` | numeric | 10 | Para birimi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Project_ID` | numeric | 10 | Proje |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_PerpetualInv_ID` | numeric | 10 | Sürekli sayım planı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_ConversionType_ID` | [`C_ConversionType`](09-muhasebe.md#c_conversiontype) | C_ConversionType_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Currency_ID` | [`C_Currency`](09-muhasebe.md#c_currency) | C_Currency_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_PerpetualInv_ID` | [`M_PerpetualInv`](#m_perpetualinv) | M_PerpetualInv_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## M_InventoryLine

Sayım satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_InventoryLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_InventoryLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CurrentCostPrice` | numeric |  | Güncel maliyet |
| `Description` | varchar |  | Açıklama |
| `InventoryType` | varchar |  | Sayım türü (`C` masraf hesabı, `D` sayım farkı) |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Inventory_ID` | numeric | 10 | Stok sayımı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `NewCostPrice` | numeric |  | Yeni maliyet |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyBook` | numeric |  | Kayıttaki miktar |
| `QtyCount` | numeric |  | Sayılan miktar |
| `QtyEntered` | numeric |  | Miktar |
| `QtyInternalUse` | numeric |  | İç kullanım miktarı |
| `ReversalLine_ID` | numeric | 10 | Ters satır |
| `UPC` | varchar |  | Barkod (UPC, EAN) |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Inventory_ID` | [`M_Inventory`](#m_inventory) | M_Inventory_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_InventoryLineMA

Sayım satırının lot dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Stok yöntemi (FIFO, LIFO) tarihi |
| `IsAutoGenerated` | char | 1 | Kendiliğinden mi oluştu? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `MovementQty` | numeric |  | Hareket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | M_InventoryLine_ID ile eşleşir |

## M_Movement

Depo transferleri

**Birincil anahtar:** `M_Movement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Movement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `DD_Order_ID` | numeric | 10 | Dağıtım emri |
| `DateReceived` | timestamp |  | Teslim alma tarihi |
| `DeliveryRule` | varchar |  | Teslim kuralı (`A` stok oldukça, `F` stoka bakmadan, `L` satır tamamlanınca, `M` elle, `O` sipariş tamamlanınca, `R` ödemeden sonra) |
| `DeliveryViaRule` | varchar |  | Teslim yolu (`D` teslimat, `P` müşteri alır, `S` taşıyıcı) |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `FreightCostRule` | varchar |  | Navlun kuralı (`C` hesaplanan, `F` sabit fiyat, `I` navlun dahil, `L` satır, `U` müşterinin taşıyıcı hesabı) |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsInTransit` | char | 1 | Yolda mı? |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_WarehouseTo_ID` | numeric | 10 | Hedef depo |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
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
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `DD_Order_ID` | [`DD_Order`](#dd_order) | DD_Order_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_WarehouseTo_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## M_MovementLine

Depo transferi satırları

**Birincil anahtar:** `M_MovementLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_MovementLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ConfirmedQty` | numeric |  | Onaylanan miktar |
| `DD_OrderLine_ID` | numeric | 10 | Dağıtım emri satırı |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstanceTo_ID` | numeric | 10 | Hedef lot, seri ve özellik kaydı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_LocatorTo_ID` | numeric | 10 | Hedef depo gözü |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Movement_ID` | numeric | 10 | Depo transferi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `MovementQty` | numeric |  | Hareket miktarı |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyEntered` | numeric |  | Miktar |
| `ReversalLine_ID` | numeric | 10 | Ters satır |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `TargetQty` | numeric |  | Hedef miktar |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `DD_OrderLine_ID` | [`DD_OrderLine`](#dd_orderline) | DD_OrderLine_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Movement_ID` | [`M_Movement`](#m_movement) | M_Movement_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_MovementLineMA

Transfer satırının lot dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Stok yöntemi (FIFO, LIFO) tarihi |
| `IsAutoGenerated` | char | 1 | Kendiliğinden mi oluştu? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_MovementLine_ID` | numeric | 10 | Transfer satırı |
| `MovementQty` | numeric |  | Hareket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | M_MovementLine_ID ile eşleşir |

## M_MovementConfirm

Transfer onayları

**Birincil anahtar:** `M_MovementConfirm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_MovementConfirm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ApprovalAmt` | numeric |  | Onay tutarı |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_Inventory_ID` | numeric | 10 | Stok sayımı |
| `M_Movement_ID` | numeric | 10 | Depo transferi |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Inventory_ID` | [`M_Inventory`](#m_inventory) | M_Inventory_ID ile eşleşir |
| `M_Movement_ID` | [`M_Movement`](#m_movement) | M_Movement_ID ile eşleşir |

## M_MovementLineConfirm

Transfer onayı satırları

**Birincil anahtar:** `M_MovementLineConfirm_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_MovementLineConfirm_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `ConfirmedQty` | numeric |  | Onaylanan miktar |
| `Description` | varchar |  | Açıklama |
| `DifferenceQty` | numeric |  | Fark |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `M_MovementConfirm_ID` | numeric | 10 | Transfer onayı |
| `M_MovementLine_ID` | numeric | 10 | Transfer satırı |
| `Processed` | char | 1 | İşlendi mi? |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `TargetQty` | numeric |  | Hedef miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_InventoryLine_ID` | [`M_InventoryLine`](#m_inventoryline) | M_InventoryLine_ID ile eşleşir |
| `M_MovementConfirm_ID` | [`M_MovementConfirm`](#m_movementconfirm) | M_MovementConfirm_ID ile eşleşir |
| `M_MovementLine_ID` | [`M_MovementLine`](#m_movementline) | M_MovementLine_ID ile eşleşir |

## M_Replenish

İkmal kuralları (en az, en çok stok)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Level_Max` | numeric |  | En yüksek stok |
| `Level_Min` | numeric |  | En düşük stok |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_WarehouseSource_ID` | numeric | 10 | Kaynak depo |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `QtyBatchSize` | numeric |  | Parti büyüklüğü |
| `ReplenishType` | varchar |  | İkmal türü (`0` elle, `1` en az stokun altına inince sipariş, `2` en çok stoka tamamla, `9` özel) |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_WarehouseSource_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_PerpetualInv

Sürekli sayım planları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_PerpetualInv_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_PerpetualInv_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateLastRun` | timestamp |  | Son çalışma tarihi |
| `DateNextRun` | timestamp |  | Sonraki çalışma tarihi |
| `Description` | varchar |  | Açıklama |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## DD_Order

Dağıtım emirleri

**Birincil anahtar:** `DD_Order_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DD_Order_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Invoice_ID` | numeric | 10 | Fatura |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `C_Project_ID` | numeric | 10 | Proje |
| `ChargeAmt` | numeric |  | Masraf tutarı |
| `CreateConfirm` | varchar |  | Onay belgesi oluşturma düğmesi |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `CreatePackage` | varchar |  | Paket oluşturma düğmesi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePrinted` | timestamp |  | Yazdırılma tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `DateReceived` | timestamp |  | Teslim alma tarihi |
| `DeliveryRule` | varchar |  | Teslim kuralı (`A` stok oldukça, `F` stoka bakmadan, `L` satır tamamlanınca, `M` elle, `O` sipariş tamamlanınca, `R` ödemeden sonra) |
| `DeliveryViaRule` | varchar |  | Teslim yolu (`D` teslimat, `P` müşteri alır, `S` taşıyıcı) |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `FreightCostRule` | varchar |  | Navlun kuralı (`C` hesaplanan, `F` sabit fiyat, `I` navlun dahil, `L` satır, `U` müşterinin taşıyıcı hesabı) |
| `GenerateTo` | varchar |  | Belge oluşturma düğmesi |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsDelivered` | char | 1 | Teslim edildi mi? |
| `IsDropShip` | char | 1 | Doğrudan sevkiyat mı? |
| `IsInDispute` | char | 1 | İtirazlı mı? |
| `IsInTransit` | char | 1 | Yolda mı? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsSelected` | char | 1 | Seçildi mi? |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `NoPackages` | numeric | 10 | Paket sayısı |
| `POReference` | varchar |  | Karşı tarafın sipariş numarası |
| `PickDate` | timestamp |  | Toplama tarihi |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `Ref_Order_ID` | numeric | 10 | Bağlantılı sipariş |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |
| `SendEMail` | char | 1 | E-posta gönderilsin mi? |
| `ShipDate` | timestamp |  | Sevk tarihi |
| `TrackingNo` | varchar |  | Kargo takip numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `Volume` | numeric |  | Hacim |
| `Weight` | numeric |  | Ağırlık |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Invoice_ID` | [`C_Invoice`](07-fatura.md#c_invoice) | C_Invoice_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `Ref_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## DD_OrderLine

Dağıtım emri satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `DD_OrderLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DD_OrderLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_Charge_ID` | numeric | 10 | Masraf kalemi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ConfirmedQty` | numeric |  | Onaylanan miktar |
| `DD_Order_ID` | numeric | 10 | Dağıtım emri |
| `DateDelivered` | timestamp |  | Teslim tarihi |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `Description` | varchar |  | Açıklama |
| `FreightAmt` | numeric |  | Navlun tutarı |
| `IsDescription` | char | 1 | Yalnızca açıklama satırı mı? |
| `IsInvoiced` | char | 1 | Faturalandı mı? |
| `Line` | numeric | 10 | Satır numarası |
| `LineNetAmt` | numeric |  | Satır tutarı |
| `M_AttributeSetInstanceTo_ID` | numeric | 10 | Hedef lot, seri ve özellik kaydı |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_LocatorTo_ID` | numeric | 10 | Hedef depo gözü |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `PickedQty` | numeric |  | Toplanan miktar |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyEntered` | numeric |  | Miktar |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `QtyReserved` | numeric |  | Ayrılan miktar |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `TargetQty` | numeric |  | Hedef miktar |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_Charge_ID` | [`C_Charge`](07-fatura.md#c_charge) | C_Charge_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `DD_Order_ID` | [`DD_Order`](#dd_order) | DD_Order_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_LocatorTo_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | M_Shipper_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## DD_NetworkDistribution

Dağıtım ağları

**Birincil anahtar:** `DD_NetworkDistribution_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DD_NetworkDistribution_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `Help` | varchar |  | Yardım metni |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `Name` | varchar |  | Ad |
| `Revision` | varchar |  | Revizyon |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](11-uretim.md#m_changenotice) | M_ChangeNotice_ID ile eşleşir |

## DD_NetworkDistributionLine

Dağıtım ağının satırları

**Birincil anahtar:** `DD_NetworkDistributionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DD_NetworkDistributionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DD_NetworkDistribution_ID` | numeric | 10 | Dağıtım ağı |
| `M_Shipper_ID` | numeric | 10 | Taşıyıcı |
| `M_WarehouseSource_ID` | numeric | 10 | Kaynak depo |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Percent` | numeric |  | Yüzde |
| `PriorityNo` | numeric | 10 | Göreli öncelik |
| `TransfertTime` | numeric |  | Transfer süresi |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `DD_NetworkDistribution_ID` | [`DD_NetworkDistribution`](#dd_networkdistribution) | DD_NetworkDistribution_ID ile eşleşir |
| `M_Shipper_ID` | [`M_Shipper`](05-siparis.md#m_shipper) | M_Shipper_ID ile eşleşir |
| `M_WarehouseSource_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](#m_warehouse) | M_Warehouse_ID ile eşleşir |

## M_DistributionList

Dağıtım listeleri

**Birincil anahtar:** `M_DistributionList_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DistributionList_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
| `RatioTotal` | numeric |  | Toplam oran |

## M_DistributionListLine

Dağıtım listesinin satırları

**Birincil anahtar:** `M_DistributionListLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DistributionListLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `Description` | varchar |  | Açıklama |
| `M_DistributionList_ID` | numeric | 10 | Dağıtım listesi |
| `MinQty` | numeric |  | En az miktar |
| `Ratio` | numeric |  | Oran |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |
| `M_DistributionList_ID` | [`M_DistributionList`](#m_distributionlist) | M_DistributionList_ID ile eşleşir |

## M_DistributionRun

Dağıtım çalıştırmaları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_DistributionRun_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DistributionRun_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_BPartner_Location_ID` | numeric | 10 | Cari adresi |
| `Description` | varchar |  | Açıklama |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_BPartner_Location_ID` | [`C_BPartner_Location`](01-cari.md#c_bpartner_location) | C_BPartner_Location_ID ile eşleşir |

## M_DistributionRunLine

Dağıtım çalıştırmasının satırları

**Birincil anahtar:** `M_DistributionRunLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DistributionRunLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `M_DistributionList_ID` | numeric | 10 | Dağıtım listesi |
| `M_DistributionRun_ID` | numeric | 10 | Dağıtım çalıştırması |
| `M_Product_ID` | numeric | 10 | Ürün |
| `MinQty` | numeric |  | En az miktar |
| `TotalQty` | numeric |  | Toplam miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_DistributionList_ID` | [`M_DistributionList`](#m_distributionlist) | M_DistributionList_ID ile eşleşir |
| `M_DistributionRun_ID` | [`M_DistributionRun`](#m_distributionrun) | M_DistributionRun_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
