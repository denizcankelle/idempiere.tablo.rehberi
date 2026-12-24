# Üretim ve Planlama Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_Production`](#m_production) | Basit üretim fişleri | 32 |
| [`M_ProductionPlan`](#m_productionplan) | Üretim planı satırları | 8 |
| [`M_ProductionLine`](#m_productionline) | Üretimin malzeme ve ürün satırları | 15 |
| [`M_ProductionLineMA`](#m_productionlinema) | Üretim satırının lot dağılımı | 4 |
| [`PP_Product_BOM`](#pp_product_bom) | Ürün ağaçları | 15 |
| [`PP_Product_BOMLine`](#pp_product_bomline) | Ürün ağacı satırları | 21 |
| [`PP_Product_Planning`](#pp_product_planning) | Ürün planlama bilgileri | 17 |
| [`PP_Order`](#pp_order) | Üretim emirleri | 55 |
| [`PP_Order_BOM`](#pp_order_bom) | Üretim emrinin ürün ağacı | 17 |
| [`PP_Order_BOMLine`](#pp_order_bomline) | Üretim emrinin malzemeleri | 32 |
| [`PP_Order_Cost`](#pp_order_cost) | Üretim emrinin maliyetleri | 14 |
| [`PP_Order_Workflow`](#pp_order_workflow) | Üretim emrinin rotası | 38 |
| [`PP_Order_Node`](#pp_order_node) | Üretim emrinin operasyonları | 54 |
| [`PP_Order_NodeNext`](#pp_order_nodenext) | Operasyon sırası | 9 |
| [`PP_Order_Node_Product`](#pp_order_node_product) | Operasyonda kullanılan ürünler | 8 |
| [`PP_Order_Node_Asset`](#pp_order_node_asset) | Operasyonda kullanılan varlıklar | 5 |
| [`PP_Cost_Collector`](#pp_cost_collector) | Üretim malzeme ve süre kayıtları | 37 |
| [`PP_Cost_CollectorMA`](#pp_cost_collectorma) | Üretim kaydının lot dağılımı | 4 |
| [`PP_MRP`](#pp_mrp) | Malzeme ihtiyaç planlama kayıtları | 33 |
| [`PP_WF_Node_Product`](#pp_wf_node_product) | Rota adımının ürünleri | 7 |
| [`PP_WF_Node_Asset`](#pp_wf_node_asset) | Rota adımının varlıkları | 4 |
| [`M_ProductOperation`](#m_productoperation) | Ürün operasyonları | 8 |
| [`M_OperationResource`](#m_operationresource) | Operasyonun kaynakları | 10 |
| [`M_Forecast`](#m_forecast) | Satış tahminleri | 8 |
| [`M_ForecastLine`](#m_forecastline) | Satış tahmini satırları | 9 |
| [`M_Demand`](#m_demand) | İhtiyaçlar | 7 |
| [`M_DemandLine`](#m_demandline) | İhtiyaç satırları | 6 |
| [`M_DemandDetail`](#m_demanddetail) | İhtiyaç satırının kaynakları | 5 |
| [`M_ChangeNotice`](#m_changenotice) | Ürün ağacı değişiklik bildirimleri | 7 |
| [`M_ChangeRequest`](#m_changerequest) | Ürün ağacı değişiklik istekleri | 11 |
| [`S_Resource`](#s_resource) | Kaynaklar (kişi, makine) | 12 |
| [`S_ResourceType`](#s_resourcetype) | Kaynak türleri | 17 |
| [`S_ResourceAssignment`](#s_resourceassignment) | Kaynak atamaları | 8 |
| [`S_ResourceUnAvailable`](#s_resourceunavailable) | Kaynağın kullanılamadığı zamanlar | 5 |

## M_Production

Basit üretim fişleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_Production_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Production_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_ProjectPhase_ID` | numeric | 10 | Proje aşaması |
| `C_ProjectTask_ID` | numeric | 10 | Proje görevi |
| `C_Project_ID` | numeric | 10 | Proje |
| `CreateFrom` | varchar |  | Satırları başka kayıttan oluşturma düğmesi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsComplete` | char | 1 | Tamamlandı mı? |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `Name` | varchar |  | Ad |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `ProductionQty` | numeric |  | Üretim miktarı |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_ProjectPhase_ID` | [`C_ProjectPhase`](13-proje.md#c_projectphase) | C_ProjectPhase_ID ile eşleşir |
| `C_ProjectTask_ID` | [`C_ProjectTask`](13-proje.md#c_projecttask) | C_ProjectTask_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## M_ProductionPlan

Üretim planı satırları

**Birincil anahtar:** `M_ProductionPlan_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ProductionPlan_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Line` | numeric | 10 | Satır numarası |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Production_ID` | numeric | 10 | Üretim |
| `Processed` | char | 1 | İşlendi mi? |
| `ProductionQty` | numeric |  | Üretim miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Production_ID` | [`M_Production`](#m_production) | M_Production_ID ile eşleşir |

## M_ProductionLine

Üretimin malzeme ve ürün satırları

**Birincil anahtar:** `M_ProductionLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ProductionLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `Description` | varchar |  | Açıklama |
| `IsEndProduct` | char | 1 | Mamul mü? |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_ProductionPlan_ID` | numeric | 10 | Üretim planı |
| `M_Production_ID` | numeric | 10 | Üretim |
| `MovementQty` | numeric |  | Hareket miktarı |
| `PlannedQty` | numeric |  | Planlanan miktar |
| `Processed` | char | 1 | İşlendi mi? |
| `QtyUsed` | numeric |  | Kullanılan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_ProductionPlan_ID` | [`M_ProductionPlan`](#m_productionplan) | M_ProductionPlan_ID ile eşleşir |
| `M_Production_ID` | [`M_Production`](#m_production) | M_Production_ID ile eşleşir |

## M_ProductionLineMA

Üretim satırının lot dağılımı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DateMaterialPolicy` | timestamp |  | Stok yöntemi (FIFO, LIFO) tarihi |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_ProductionLine_ID` | numeric | 10 | Üretim satırı |
| `MovementQty` | numeric |  | Hareket miktarı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_ProductionLine_ID` | [`M_ProductionLine`](#m_productionline) | M_ProductionLine_ID ile eşleşir |

## PP_Product_BOM

Ürün ağaçları

**Birincil anahtar:** `PP_Product_BOM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Product_BOM_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BOMType` | varchar |  | Ürün ağacı türü (`A` güncel, `C` yapılandırılan ürün, `F` gelecek, `K` takım (kit), `M` bakım, `O` siparişe üretim, `P` önceki, `R` onarım, `S` önceki, yedek) |
| `BOMUse` | varchar |  | Ürün ağacı kullanımı (`A` ana, `E` mühendislik, `M` üretim, `P` planlama, `Q` kalite) |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `Revision` | varchar |  | Revizyon |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## PP_Product_BOMLine

Ürün ağacı satırları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Product_BOMLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Product_BOMLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ComponentType` | varchar |  | Bileşen türü (`BY` yan ürün, `CO` bileşen, `CP` ortak ürün, `OP` seçenek, `PH` hayalet, `PK` ambalaj, `PL` planlama, `TL` takım, `VA` varyant) |
| `CostAllocationPerc` | numeric |  | Maliyet payı yüzdesi |
| `Description` | varchar |  | Açıklama |
| `Forecast` | numeric |  | Tahmin |
| `Help` | varchar |  | Yardım metni |
| `IsCritical` | char | 1 | Kritik bileşen mi? |
| `IsQtyPercentage` | char | 1 | Miktar yüzde mi? |
| `IssueMethod` | varchar |  | Malzeme çıkış yöntemi (`0` elle çıkış, `1` kendiliğinden düşüm, `2` saha stoku) |
| `LeadTimeOffset` | numeric | 10 | Tedarik süresi farkı |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `QtyBOM` | numeric |  | Miktar |
| `QtyBatch` | numeric |  | Miktar, yüzde |
| `Scrap` | numeric |  | Hurda yüzdesi |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |

## PP_Product_Planning

Ürün planlama bilgileri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Product_Planning_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Product_Planning_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `DD_NetworkDistribution_ID` | numeric | 10 | Dağıtım ağı |
| `DeliveryTime_Promised` | numeric |  | Söz verilen teslim süresi |
| `IsPhantom` | char | 1 | Hayalet (ara) ürün mü? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Order_Max` | numeric |  | En çok sipariş miktarı |
| `Order_Min` | numeric |  | En az sipariş miktarı |
| `Order_Pack` | numeric |  | Sipariş paket miktarı |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `Planner_ID` | numeric | 10 | Planlayıcı |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SafetyStock` | numeric |  | Emniyet stoku |
| `TransfertTime` | numeric |  | Transfer süresi |
| `WorkingTime` | numeric |  | Çalışma süresi |
| `Yield` | numeric | 10 | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `DD_NetworkDistribution_ID` | [`DD_NetworkDistribution`](04-stok.md#dd_networkdistribution) | DD_NetworkDistribution_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |

## PP_Order

Üretim emirleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_CostCenter_ID` | numeric | 10 | Maliyet merkezi |
| `C_Department_ID` | numeric | 10 | Departman |
| `C_DocTypeTarget_ID` | numeric | 10 | Hedef belge tipi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `DateConfirm` | timestamp |  | Onay tarihi |
| `DateDelivered` | timestamp |  | Teslim tarihi |
| `DateFinish` | timestamp |  | Bitiş tarihi |
| `DateFinishSchedule` | timestamp |  | Planlanan bitiş |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `DateStart` | timestamp |  | Başlangıç tarihi |
| `DateStartSchedule` | timestamp |  | Planlanan başlangıç |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `IsPrinted` | char | 1 | Yazdırıldı mı? |
| `IsQtyPercentage` | char | 1 | Miktar yüzde mi? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `IsSelected` | char | 1 | Seçildi mi? |
| `Line` | numeric | 10 | Satır numarası |
| `Lot` | varchar |  | Lot numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `OrderType` | varchar |  | Emir türü |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `Planner_ID` | numeric | 10 | Planlayıcı |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `PriorityRule` | varchar |  | Öncelik (`1` acil, `3` yüksek, `5` orta, `7` düşük, `9` önemsiz) |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `QtyBatchSize` | numeric |  | Parti büyüklüğü |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyEntered` | numeric |  | Miktar |
| `QtyOrdered` | numeric |  | Sipariş miktarı |
| `QtyReject` | numeric |  | Reddedilen miktar |
| `QtyReserved` | numeric |  | Ayrılan miktar |
| `QtyScrap` | numeric |  | Hurda yüzdesi |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `ScheduleType` | varchar |  | Plan türü |
| `SerNo` | varchar |  | Seri numarası |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |
| `Yield` | numeric |  | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_CostCenter_ID` | [`C_CostCenter`](09-muhasebe.md#c_costcenter) | C_CostCenter_ID ile eşleşir |
| `C_Department_ID` | [`C_Department`](09-muhasebe.md#c_department) | C_Department_ID ile eşleşir |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |
| `User1_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |
| `User2_ID` | [`C_ElementValue`](09-muhasebe.md#c_elementvalue) | C_ElementValue_ID ile eşleşir |

## PP_Order_BOM

Üretim emrinin ürün ağacı

**Birincil anahtar:** `PP_Order_BOM_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_BOM_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BOMType` | varchar |  | Ürün ağacı türü (`A` güncel, `C` yapılandırılan ürün, `F` gelecek, `K` takım (kit), `M` bakım, `O` siparişe üretim, `P` önceki, `R` onarım, `S` önceki, yedek) |
| `BOMUse` | varchar |  | Ürün ağacı kullanımı (`A` ana, `E` mühendislik, `M` üretim, `P` planlama, `Q` kalite) |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CopyFrom` | varchar |  | Başka kayıttan kopyalama düğmesi |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `Help` | varchar |  | Yardım metni |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `Revision` | varchar |  | Revizyon |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |

## PP_Order_BOMLine

Üretim emrinin malzemeleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_BOMLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_BOMLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ComponentType` | varchar |  | Bileşen türü (`BY` yan ürün, `CO` bileşen, `CP` ortak ürün, `OP` seçenek, `PH` hayalet, `PK` ambalaj, `PL` planlama, `TL` takım, `VA` varyant) |
| `CostAllocationPerc` | numeric |  | Maliyet payı yüzdesi |
| `DateDelivered` | timestamp |  | Teslim tarihi |
| `Description` | varchar |  | Açıklama |
| `Forecast` | numeric |  | Tahmin |
| `Help` | varchar |  | Yardım metni |
| `IsCritical` | char | 1 | Kritik bileşen mi? |
| `IsQtyPercentage` | char | 1 | Miktar yüzde mi? |
| `IssueMethod` | varchar |  | Malzeme çıkış yöntemi (`0` elle çıkış, `1` kendiliğinden düşüm, `2` saha stoku) |
| `LeadTimeOffset` | numeric | 10 | Tedarik süresi farkı |
| `Line` | numeric | 10 | Satır numarası |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `PP_Order_BOM_ID` | numeric | 10 | Üretim emri ürün ağacı |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `QtyBOM` | numeric |  | Miktar |
| `QtyBatch` | numeric |  | Miktar, yüzde |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyEntered` | numeric |  | Miktar |
| `QtyReject` | numeric |  | Reddedilen miktar |
| `QtyRequiered` | numeric |  | Gereken miktar |
| `QtyReserved` | numeric |  | Ayrılan miktar |
| `QtyScrap` | numeric |  | Hurda yüzdesi |
| `Scrap` | numeric |  | Hurda yüzdesi |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Order_BOM_ID` | [`PP_Order_BOM`](#pp_order_bom) | PP_Order_BOM_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |

## PP_Order_Cost

Üretim emrinin maliyetleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_Cost_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_Cost_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `CumulatedAmt` | numeric |  | Birikmiş tutar |
| `CumulatedQty` | numeric |  | Birikmiş miktar |
| `CurrentCostPrice` | numeric |  | Güncel maliyet |
| `CurrentCostPriceLL` | numeric |  | Alt düzey güncel maliyet |
| `CurrentQty` | numeric |  | Güncel miktar |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_CostType_ID` | numeric | 10 | Maliyet türü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PP_Order_ID` | numeric | 10 | Üretim emri |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](10-maliyet.md#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_CostType_ID` | [`M_CostType`](10-maliyet.md#m_costtype) | M_CostType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |

## PP_Order_Workflow

Üretim emrinin rotası

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_Workflow_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_Workflow_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Table_ID` | numeric | 10 | Tablo |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_WorkflowProcessor_ID` | numeric | 10 | İş akışı işleyicisi |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `AccessLevel` | varchar |  | Veri erişim düzeyi (`1` organizasyon, `2` yalnızca şirket, `3` şirket ve organizasyon, `4` yalnızca sistem, `6` sistem ve şirket, `7` hepsi) |
| `Author` | varchar |  | Yazan |
| `Cost` | numeric |  | Maliyet |
| `Description` | varchar |  | Açıklama |
| `DocumentNo` | varchar |  | Belge numarası |
| `Duration` | numeric | 10 | Süre |
| `DurationUnit` | varchar |  | Süre birimi |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Limit` | numeric | 10 | Süre sınırı |
| `MovingTime` | numeric | 10 | Taşıma süresi |
| `Name` | varchar |  | Ad |
| `OverlapUnits` | numeric |  | Örtüşen birim |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Node_ID` | numeric | 10 | Üretim emri operasyonu |
| `Priority` | numeric | 10 | Öncelik |
| `ProcessType` | varchar |  | Üretim türü |
| `PublishStatus` | varchar |  | Yayın durumu (`R` yayımlandı, `T` deneme, `U` düzenleniyor, `V` iptal et) |
| `QtyBatchSize` | numeric |  | Parti büyüklüğü |
| `QueuingTime` | numeric | 10 | Kuyruk süresi |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SetupTime` | numeric | 10 | Hazırlık süresi |
| `UnitsCycles` | numeric |  | Çevrim başına birim |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |
| `Version` | numeric | 10 | Sürüm |
| `WaitingTime` | numeric | 10 | Bekleme süresi |
| `WorkflowType` | varchar |  | İş akışı türü |
| `WorkingTime` | numeric | 10 | Çalışma süresi |
| `Yield` | numeric | 10 | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Table_ID` | [`AD_Table`](18-sozluk.md#ad_table) | AD_Table_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](18-sozluk.md#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_WorkflowProcessor_ID` | [`AD_WorkflowProcessor`](18-sozluk.md#ad_workflowprocessor) | AD_WorkflowProcessor_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |

## PP_Order_Node

Üretim emrinin operasyonları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_Node_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_Node_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_Column_ID` | numeric | 10 | Sütun |
| `AD_Form_ID` | numeric | 10 | Özel form |
| `AD_Image_ID` | numeric | 10 | Resim |
| `AD_Process_ID` | numeric | 10 | İşlem veya rapor |
| `AD_Task_ID` | numeric | 10 | İşletim sistemi görevi |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `AD_WF_Responsible_ID` | numeric | 10 | İş akışı sorumlusu |
| `AD_Window_ID` | numeric | 10 | Pencere |
| `AD_Workflow_ID` | numeric | 10 | İş akışı |
| `Action` | varchar |  | İşlem |
| `AttributeName` | varchar |  | Özellik adı |
| `AttributeValue` | varchar |  | Özellik değeri |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `Cost` | numeric |  | Maliyet |
| `DateFinish` | timestamp |  | Bitiş tarihi |
| `DateFinishSchedule` | timestamp |  | Planlanan bitiş |
| `DateStart` | timestamp |  | Başlangıç tarihi |
| `DateStartSchedule` | timestamp |  | Planlanan başlangıç |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `Duration` | numeric | 10 | Süre |
| `DurationReal` | numeric | 10 | Gerçekleşen süre |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `Help` | varchar |  | Yardım metni |
| `IsCentrallyMaintained` | char | 1 | Merkezden mi yönetiliyor? |
| `IsMilestone` | char | 1 | Kilometre taşı mı? |
| `IsSubcontracting` | char | 1 | Fason mu? |
| `Limit` | numeric | 10 | Süre sınırı |
| `MovingTime` | numeric | 10 | Taşıma süresi |
| `Name` | varchar |  | Ad |
| `OverlapUnits` | numeric | 10 | Örtüşen birim |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Workflow_ID` | numeric | 10 | Üretim emri rotası |
| `Priority` | numeric | 10 | Öncelik |
| `QtyDelivered` | numeric |  | Teslim edilen miktar |
| `QtyReject` | numeric |  | Reddedilen miktar |
| `QtyRequiered` | numeric |  | Gereken miktar |
| `QtyScrap` | numeric |  | Hurda yüzdesi |
| `QueuingTime` | numeric | 10 | Kuyruk süresi |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `SetupTime` | numeric | 10 | Hazırlık süresi |
| `SetupTimeReal` | numeric | 10 | Gerçekleşen hazırlık süresi |
| `UnitsCycles` | numeric | 10 | Çevrim başına birim |
| `ValidFrom` | timestamp |  | Geçerlilik başlangıcı |
| `ValidTo` | timestamp |  | Geçerlilik bitişi |
| `Value` | varchar |  | Arama kodu |
| `WaitingTime` | numeric | 10 | Bekleme süresi |
| `Workflow_ID` | numeric | 10 | İş akışı |
| `WorkingTime` | numeric | 10 | Çalışma süresi |
| `XPosition` | numeric | 10 | Yatay konum |
| `YPosition` | numeric | 10 | Dikey konum |
| `Yield` | numeric | 10 | Verim yüzdesi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_Column_ID` | [`AD_Column`](18-sozluk.md#ad_column) | AD_Column_ID ile eşleşir |
| `AD_Form_ID` | [`AD_Form`](18-sozluk.md#ad_form) | AD_Form_ID ile eşleşir |
| `AD_Image_ID` | [`AD_Image`](17-sistem.md#ad_image) | AD_Image_ID ile eşleşir |
| `AD_Process_ID` | [`AD_Process`](18-sozluk.md#ad_process) | AD_Process_ID ile eşleşir |
| `AD_Task_ID` | [`AD_Task`](18-sozluk.md#ad_task) | AD_Task_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Responsible_ID` | [`AD_WF_Responsible`](18-sozluk.md#ad_wf_responsible) | AD_WF_Responsible_ID ile eşleşir |
| `AD_Window_ID` | [`AD_Window`](18-sozluk.md#ad_window) | AD_Window_ID ile eşleşir |
| `AD_Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | PP_Order_Workflow_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |
| `Workflow_ID` | [`AD_Workflow`](18-sozluk.md#ad_workflow) | AD_Workflow_ID ile eşleşir |

## PP_Order_NodeNext

Operasyon sırası

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Order_NodeNext_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_NodeNext_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_WF_Next_ID` | numeric | 10 | Sonraki adım |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `Description` | varchar |  | Açıklama |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Next_ID` | numeric | 10 | Sonraki operasyon |
| `PP_Order_Node_ID` | numeric | 10 | Üretim emri operasyonu |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_WF_Next_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Next_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |

## PP_Order_Node_Product

Operasyonda kullanılan ürünler

**Birincil anahtar:** `PP_Order_Node_Product_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_Node_Product_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `IsSubcontracting` | char | 1 | Fason mu? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Node_ID` | numeric | 10 | Üretim emri operasyonu |
| `PP_Order_Workflow_ID` | numeric | 10 | Üretim emri rotası |
| `Qty` | numeric |  | Miktar |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | PP_Order_Workflow_ID ile eşleşir |

## PP_Order_Node_Asset

Operasyonda kullanılan varlıklar

**Birincil anahtar:** `PP_Order_Node_Asset_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Order_Node_Asset_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Node_ID` | numeric | 10 | Üretim emri operasyonu |
| `PP_Order_Workflow_ID` | numeric | 10 | Üretim emri rotası |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | PP_Order_Workflow_ID ile eşleşir |

## PP_Cost_Collector

Üretim malzeme ve süre kayıtları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_Cost_Collector_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Cost_Collector_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_OrgTrx_ID` | numeric | 10 | İşlemi yapan organizasyon |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `C_Activity_ID` | numeric | 10 | Faaliyet (masraf) merkezi |
| `C_Campaign_ID` | numeric | 10 | Kampanya |
| `C_DocTypeTarget_ID` | numeric | 10 | Hedef belge tipi |
| `C_DocType_ID` | numeric | 10 | Belge tipi |
| `C_Project_ID` | numeric | 10 | Proje |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `CostCollectorType` | varchar |  | Üretim maliyet kaydı türü (`100` üretimden giriş, `110` malzeme çıkışı, `120` kullanım farkı, `130` yöntem farkı, `140` oran farkı, `150` karışım farkı, `160` operasyon kaydı) |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `Description` | varchar |  | Açıklama |
| `DocAction` | varchar |  | Yapılacak belge işlemi (`AP` onayla, `CL` kapat, `CO` tamamla, `IN` geçersiz kıl, `PO` muhasebeleştir, `PR` hazırla, `RA` yeni tarihle ters çevir, `RC` aynı tarihle ters çevir, `RE` yeniden aç, `RJ` reddet, `VO` iptal et, `WC` tamamlanmayı bekle, `XL` kilidi aç) |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `DocumentNo` | varchar |  | Belge numarası |
| `DurationReal` | numeric |  | Gerçekleşen süre |
| `IsSubcontracting` | char | 1 | Fason mu? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_Locator_ID` | numeric | 10 | Depo gözü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `MovementDate` | timestamp |  | Hareket tarihi |
| `MovementQty` | numeric |  | Hareket miktarı |
| `PP_Order_BOMLine_ID` | numeric | 10 | Üretim emri malzeme satırı |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `PP_Order_Node_ID` | numeric | 10 | Üretim emri operasyonu |
| `PP_Order_Workflow_ID` | numeric | 10 | Üretim emri rotası |
| `Posted` | char | 1 | Muhasebeleşti mi? |
| `Processed` | char | 1 | İşlendi mi? |
| `ProcessedOn` | numeric |  | İşlenme zamanı |
| `QtyReject` | numeric |  | Reddedilen miktar |
| `Reversal_ID` | numeric | 10 | Ters kaydın numarası |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `ScrappedQty` | numeric |  | Hurda miktarı |
| `SetupTimeReal` | numeric |  | Gerçekleşen hazırlık süresi |
| `User1_ID` | numeric | 10 | Kullanıcı hesap boyutu 1 |
| `User2_ID` | numeric | 10 | Kullanıcı hesap boyutu 2 |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `C_Activity_ID` | [`C_Activity`](09-muhasebe.md#c_activity) | C_Activity_ID ile eşleşir |
| `C_Campaign_ID` | [`C_Campaign`](01-cari.md#c_campaign) | C_Campaign_ID ile eşleşir |
| `C_DocTypeTarget_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_DocType_ID` | [`C_DocType`](09-muhasebe.md#c_doctype) | C_DocType_ID ile eşleşir |
| `C_Project_ID` | [`C_Project`](13-proje.md#c_project) | C_Project_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_Locator_ID` | [`M_Locator`](04-stok.md#m_locator) | M_Locator_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Order_BOMLine_ID` | [`PP_Order_BOMLine`](#pp_order_bomline) | PP_Order_BOMLine_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `PP_Order_Node_ID` | [`PP_Order_Node`](#pp_order_node) | PP_Order_Node_ID ile eşleşir |
| `PP_Order_Workflow_ID` | [`PP_Order_Workflow`](#pp_order_workflow) | PP_Order_Workflow_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |
| `User1_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `User2_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## PP_Cost_CollectorMA

Üretim kaydının lot dağılımı

**Birincil anahtar:** `PP_Cost_CollectorMA_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_Cost_CollectorMA_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `MovementQty` | numeric |  | Hareket miktarı |
| `PP_Cost_Collector_ID` | numeric | 10 | Üretim maliyet kaydı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](#pp_cost_collector) | PP_Cost_Collector_ID ile eşleşir |

## PP_MRP

Malzeme ihtiyaç planlama kayıtları

**Birincil anahtar:** `PP_MRP_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_MRP_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_BPartner_ID` | numeric | 10 | Cari |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_Order_ID` | numeric | 10 | Sipariş |
| `DD_OrderLine_ID` | numeric | 10 | Dağıtım emri satırı |
| `DD_Order_ID` | numeric | 10 | Dağıtım emri |
| `DateConfirm` | timestamp |  | Onay tarihi |
| `DateFinishSchedule` | timestamp |  | Planlanan bitiş |
| `DateOrdered` | timestamp |  | Sipariş tarihi |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `DateSimulation` | timestamp |  | Simülasyon tarihi |
| `DateStart` | timestamp |  | Başlangıç tarihi |
| `DateStartSchedule` | timestamp |  | Planlanan başlangıç |
| `Description` | varchar |  | Açıklama |
| `DocStatus` | varchar |  | Belge durumu (`??` bilinmiyor, `AP` onaylandı, `CL` kapandı, `CO` tamamlandı, `DR` taslak, `IN` geçersiz, `IP` işlemde, `NA` onaylanmadı, `RE` ters çevrildi, `VO` iptal edildi, `WC` onay bekliyor, `WP` ödeme bekliyor) |
| `IsAvailable` | char | 1 | Kullanılabilir mi? |
| `M_ForecastLine_ID` | numeric | 10 | Tahmin satırı |
| `M_Forecast_ID` | numeric | 10 | Tahmin |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_RequisitionLine_ID` | numeric | 10 | Satınalma talebi satırı |
| `M_Requisition_ID` | numeric | 10 | Satınalma talebi |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `OrderType` | varchar |  | Emir türü (`DOO` dağıtım emri, `FCT` tahmin, `MOP` üretim emri, `POO` satınalma siparişi, `POR` satınalma talebi, `SOO` satış siparişi, `STK` emniyet stoku) |
| `PP_Order_BOMLine_ID` | numeric | 10 | Üretim emri malzeme satırı |
| `PP_Order_ID` | numeric | 10 | Üretim emri |
| `Planner_ID` | numeric | 10 | Planlayıcı |
| `Priority` | varchar |  | Öncelik |
| `Qty` | numeric |  | Miktar |
| `S_Resource_ID` | numeric | 10 | Kaynak |
| `TypeMRP` | varchar |  | MRP kaydı türü (`D` ihtiyaç, `S` arz) |
| `Value` | varchar |  | Arama kodu |
| `Version` | numeric |  | Sürüm |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_BPartner_ID` | [`C_BPartner`](01-cari.md#c_bpartner) | C_BPartner_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_Order_ID` | [`C_Order`](05-siparis.md#c_order) | C_Order_ID ile eşleşir |
| `DD_OrderLine_ID` | [`DD_OrderLine`](04-stok.md#dd_orderline) | DD_OrderLine_ID ile eşleşir |
| `DD_Order_ID` | [`DD_Order`](04-stok.md#dd_order) | DD_Order_ID ile eşleşir |
| `M_ForecastLine_ID` | [`M_ForecastLine`](#m_forecastline) | M_ForecastLine_ID ile eşleşir |
| `M_Forecast_ID` | [`M_Forecast`](#m_forecast) | M_Forecast_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_RequisitionLine_ID` | [`M_RequisitionLine`](06-satinalma.md#m_requisitionline) | M_RequisitionLine_ID ile eşleşir |
| `M_Requisition_ID` | [`M_Requisition`](06-satinalma.md#m_requisition) | M_Requisition_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `PP_Order_BOMLine_ID` | [`PP_Order_BOMLine`](#pp_order_bomline) | PP_Order_BOMLine_ID ile eşleşir |
| `PP_Order_ID` | [`PP_Order`](#pp_order) | PP_Order_ID ile eşleşir |
| `Planner_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |

## PP_WF_Node_Product

Rota adımının ürünleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `PP_WF_Node_Product_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_WF_Node_Product_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `EntityType` | varchar |  | Kaydın sahibi olan modül |
| `IsSubcontracting` | char | 1 | Fason mu? |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Qty` | numeric |  | Miktar |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## PP_WF_Node_Asset

Rota adımının varlıkları

**Birincil anahtar:** `PP_WF_Node_Asset_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PP_WF_Node_Asset_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_WF_Node_ID` | numeric | 10 | Adım |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `SeqNo` | numeric | 10 | Sıra |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_WF_Node_ID` | [`AD_WF_Node`](18-sozluk.md#ad_wf_node) | AD_WF_Node_ID ile eşleşir |
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |

## M_ProductOperation

Ürün operasyonları

**Birincil anahtar:** `M_ProductOperation_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ProductOperation_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Name` | varchar |  | Ad |
| `SetupTime` | numeric |  | Hazırlık süresi |
| `TeardownTime` | numeric |  | Söküm süresi |
| `UnitRuntime` | numeric |  | Birim çalışma süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_OperationResource

Operasyonun kaynakları

**Birincil anahtar:** `M_OperationResource_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_OperationResource_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `A_Asset_ID` | numeric | 10 | Duran varlık |
| `C_Job_ID` | numeric | 10 | Pozisyon |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `M_ProductOperation_ID` | numeric | 10 | Ürün operasyonu |
| `Name` | varchar |  | Ad |
| `SetupTime` | numeric |  | Hazırlık süresi |
| `TeardownTime` | numeric |  | Söküm süresi |
| `UnitRuntime` | numeric |  | Birim çalışma süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `A_Asset_ID` | [`A_Asset`](12-varlik.md#a_asset) | A_Asset_ID ile eşleşir |
| `C_Job_ID` | [`C_Job`](15-ik.md#c_job) | C_Job_ID ile eşleşir |
| `M_ProductOperation_ID` | [`M_ProductOperation`](#m_productoperation) | M_ProductOperation_ID ile eşleşir |

## M_Forecast

Satış tahminleri

**Birincil anahtar:** `M_Forecast_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Forecast_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `C_Year_ID` | numeric | 10 | Yıl |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `M_PriceList_ID` | numeric | 10 | Fiyat listesi |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |
| `C_Year_ID` | [`C_Year`](09-muhasebe.md#c_year) | C_Year_ID ile eşleşir |
| `M_PriceList_ID` | [`M_PriceList`](03-fiyat.md#m_pricelist) | M_PriceList_ID ile eşleşir |

## M_ForecastLine

Satış tahmini satırları

**Birincil anahtar:** `M_ForecastLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ForecastLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Period_ID` | numeric | 10 | Dönem |
| `DatePromised` | timestamp |  | Söz verilen tarih |
| `M_Forecast_ID` | numeric | 10 | Tahmin |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Qty` | numeric |  | Miktar |
| `QtyCalculated` | numeric |  | Hesaplanan miktar |
| `SalesRep_ID` | numeric | 10 | Satış temsilcisi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |
| `M_Forecast_ID` | [`M_Forecast`](#m_forecast) | M_Forecast_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `SalesRep_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |

## M_Demand

İhtiyaçlar

**Birincil anahtar:** `M_Demand_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_Demand_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Calendar_ID` | numeric | 10 | Takvim |
| `C_Year_ID` | numeric | 10 | Yıl |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `IsDefault` | char | 1 | Varsayılan mı? |
| `Name` | varchar |  | Ad |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Calendar_ID` | [`C_Calendar`](09-muhasebe.md#c_calendar) | C_Calendar_ID ile eşleşir |
| `C_Year_ID` | [`C_Year`](09-muhasebe.md#c_year) | C_Year_ID ile eşleşir |

## M_DemandLine

İhtiyaç satırları

**Birincil anahtar:** `M_DemandLine_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DemandLine_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_Period_ID` | numeric | 10 | Dönem |
| `M_Demand_ID` | numeric | 10 | İhtiyaç |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Qty` | numeric |  | Miktar |
| `QtyCalculated` | numeric |  | Hesaplanan miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_Period_ID` | [`C_Period`](09-muhasebe.md#c_period) | C_Period_ID ile eşleşir |
| `M_Demand_ID` | [`M_Demand`](#m_demand) | M_Demand_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_DemandDetail

İhtiyaç satırının kaynakları

**Birincil anahtar:** `M_DemandDetail_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_DemandDetail_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `M_DemandLine_ID` | numeric | 10 | İhtiyaç satırı |
| `M_ForecastLine_ID` | numeric | 10 | Tahmin satırı |
| `M_RequisitionLine_ID` | numeric | 10 | Satınalma talebi satırı |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `M_DemandLine_ID` | [`M_DemandLine`](#m_demandline) | M_DemandLine_ID ile eşleşir |
| `M_ForecastLine_ID` | [`M_ForecastLine`](#m_forecastline) | M_ForecastLine_ID ile eşleşir |
| `M_RequisitionLine_ID` | [`M_RequisitionLine`](06-satinalma.md#m_requisitionline) | M_RequisitionLine_ID ile eşleşir |

## M_ChangeNotice

Ürün ağacı değişiklik bildirimleri

**Birincil anahtar:** `M_ChangeNotice_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ChangeNotice_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `DetailInfo` | varchar |  | Ayrıntılı bilgi |
| `Help` | varchar |  | Yardım metni |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `Name` | varchar |  | Ad |
| `Processed` | char | 1 | İşlendi mi? |

## M_ChangeRequest

Ürün ağacı değişiklik istekleri

**Birincil anahtar:** `M_ChangeRequest_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_ChangeRequest_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `DetailInfo` | varchar |  | Ayrıntılı bilgi |
| `DocumentNo` | varchar |  | Belge numarası |
| `Help` | varchar |  | Yardım metni |
| `IsApproved` | char | 1 | Onaylandı mı? |
| `M_ChangeNotice_ID` | numeric | 10 | Değişiklik bildirimi |
| `M_FixChangeNotice_ID` | numeric | 10 | Düzeltildiği değişiklik |
| `Name` | varchar |  | Ad |
| `PP_Product_BOM_ID` | numeric | 10 | Ürün ağacı |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_ChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `M_FixChangeNotice_ID` | [`M_ChangeNotice`](#m_changenotice) | M_ChangeNotice_ID ile eşleşir |
| `PP_Product_BOM_ID` | [`PP_Product_BOM`](#pp_product_bom) | PP_Product_BOM_ID ile eşleşir |

## S_Resource

Kaynaklar (kişi, makine)

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `S_Resource_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_Resource_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AD_User_ID` | numeric | 10 | Kullanıcı veya ilgili kişi |
| `ChargeableQty` | numeric |  | Faturalanabilir miktar |
| `Description` | varchar |  | Açıklama |
| `IsAvailable` | char | 1 | Kullanılabilir mi? |
| `M_Warehouse_ID` | numeric | 10 | Depo |
| `Name` | varchar |  | Ad |
| `PlanningHorizon` | numeric | 10 | Planlama ufku (gün) |
| `QueuingTime` | numeric |  | Kuyruk süresi |
| `S_ResourceType_ID` | numeric | 10 | Kaynak türü |
| `Value` | varchar |  | Arama kodu |
| `WaitingTime` | numeric |  | Bekleme süresi |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `AD_User_ID` | [`AD_User`](17-sistem.md#ad_user) | AD_User_ID ile eşleşir |
| `M_Warehouse_ID` | [`M_Warehouse`](04-stok.md#m_warehouse) | M_Warehouse_ID ile eşleşir |
| `S_ResourceType_ID` | [`S_ResourceType`](#s_resourcetype) | S_ResourceType_ID ile eşleşir |

## S_ResourceType

Kaynak türleri

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `S_ResourceType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_ResourceType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_TaxCategory_ID` | numeric | 10 | Vergi kategorisi |
| `C_UOM_ID` | numeric | 10 | Ölçü birimi |
| `ChargeableQty` | numeric | 10 | Faturalanabilir miktar |
| `Description` | varchar |  | Açıklama |
| `M_Product_Category_ID` | numeric | 10 | Ürün kategorisi |
| `Name` | varchar |  | Ad |
| `OnFriday` | char | 1 | Cuma |
| `OnMonday` | char | 1 | Pazartesi |
| `OnSaturday` | char | 1 | Cumartesi |
| `OnSunday` | char | 1 | Pazar |
| `OnThursday` | char | 1 | Perşembe |
| `OnTuesday` | char | 1 | Salı |
| `OnWednesday` | char | 1 | Çarşamba |
| `TimeSlotEnd` | timestamp |  | Aralık bitişi |
| `TimeSlotStart` | timestamp |  | Aralık başlangıcı |
| `Value` | varchar |  | Arama kodu |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_TaxCategory_ID` | [`C_TaxCategory`](07-fatura.md#c_taxcategory) | C_TaxCategory_ID ile eşleşir |
| `C_UOM_ID` | [`C_UOM`](02-urun.md#c_uom) | C_UOM_ID ile eşleşir |
| `M_Product_Category_ID` | [`M_Product_Category`](02-urun.md#m_product_category) | M_Product_Category_ID ile eşleşir |

## S_ResourceAssignment

Kaynak atamaları

**Birincil anahtar:** `S_ResourceAssignment_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_ResourceAssignment_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `AssignDateFrom` | timestamp |  | Atama başlangıcı |
| `AssignDateTo` | timestamp |  | Atama bitişi |
| `Description` | varchar |  | Açıklama |
| `IsConfirmed` | char | 1 | Onaylandı mı? |
| `Name` | varchar |  | Ad |
| `Qty` | numeric |  | Miktar |
| `S_Resource_ID` | numeric | 10 | Kaynak |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |

## S_ResourceUnAvailable

Kaynağın kullanılamadığı zamanlar

**Birincil anahtar:** `S_ResourceUnAvailable_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `S_ResourceUnAvailable_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `DateFrom` | timestamp |  | Tarihten |
| `DateTo` | timestamp |  | Tarihe |
| `Description` | varchar |  | Açıklama |
| `S_Resource_ID` | numeric | 10 | Kaynak |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `S_Resource_ID` | [`S_Resource`](#s_resource) | S_Resource_ID ile eşleşir |
