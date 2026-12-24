# Maliyet Modülü

[← Ana sayfa](../README.md) · 6 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`M_Cost`](#m_cost) | Ürünün güncel maliyeti | 15 |
| [`M_CostDetail`](#m_costdetail) | Maliyet ayrıntıları | 29 |
| [`M_CostHistory`](#m_costhistory) | Maliyet değişikliği geçmişi | 17 |
| [`M_CostQueue`](#m_costqueue) | FIFO ve LIFO maliyet kuyruğu | 8 |
| [`M_CostElement`](#m_costelement) | Maliyet unsurları | 6 |
| [`M_CostType`](#m_costtype) | Maliyet türleri | 4 |

## M_Cost

Ürünün güncel maliyeti

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `CumulatedAmt` | numeric |  | Birikmiş tutar |
| `CumulatedQty` | numeric |  | Birikmiş miktar |
| `CurrentCostPrice` | numeric |  | Güncel maliyet |
| `CurrentCostPriceLL` | numeric |  | Alt düzey güncel maliyet |
| `CurrentQty` | numeric |  | Güncel miktar |
| `Description` | varchar |  | Açıklama |
| `IsCostFrozen` | char | 1 | Maliyet sabitlendi mi? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_CostType_ID` | numeric | 10 | Maliyet türü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `Percent` | numeric | 10 | Yüzde |
| `Processed` | char | 1 | İşlendi mi? |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | M_CostType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_CostDetail

Maliyet ayrıntıları

> Alan listesi eksiksiz değildir, anlamı açık olan alanlar yazıldı.

**Birincil anahtar:** `M_CostDetail_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CostDetail_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Amt` | numeric |  | Tutar |
| `BackDateProcessedOn` | timestamp |  | Geriye tarihli işlenme zamanı |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `C_InvoiceLine_ID` | numeric | 10 | Fatura satırı |
| `C_OrderLine_ID` | numeric | 10 | Sipariş satırı |
| `C_ProjectIssue_ID` | numeric | 10 | Proje çıkışı |
| `CumulatedAmt` | numeric |  | Birikmiş tutar |
| `CumulatedQty` | numeric |  | Birikmiş miktar |
| `CurrentCostPrice` | numeric |  | Güncel maliyet |
| `CurrentQty` | numeric |  | Güncel miktar |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `DeltaAmt` | numeric |  | Fark tutarı |
| `DeltaQty` | numeric |  | Miktar farkı |
| `Description` | varchar |  | Açıklama |
| `IsBackDate` | char | 1 | Geriye tarihli mi? |
| `IsSOTrx` | char | 1 | Satış işlemi mi? (`Y` satış, `N` alış) |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_InOutLine_ID` | numeric | 10 | Sevkiyat veya mal kabul satırı |
| `M_InventoryLine_ID` | numeric | 10 | Sayım satırı |
| `M_MatchInv_ID` | numeric | 10 | Fatura eşleştirmesi |
| `M_MovementLine_ID` | numeric | 10 | Transfer satırı |
| `M_Product_ID` | numeric | 10 | Ürün |
| `M_ProductionLine_ID` | numeric | 10 | Üretim satırı |
| `PP_Cost_Collector_ID` | numeric | 10 | Üretim maliyet kaydı |
| `Price` | numeric |  | Fiyat |
| `Processed` | char | 1 | İşlendi mi? |
| `Qty` | numeric |  | Miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `C_InvoiceLine_ID` | [`C_InvoiceLine`](07-fatura.md#c_invoiceline) | C_InvoiceLine_ID ile eşleşir |
| `C_OrderLine_ID` | [`C_OrderLine`](05-siparis.md#c_orderline) | C_OrderLine_ID ile eşleşir |
| `C_ProjectIssue_ID` | [`C_ProjectIssue`](13-proje.md#c_projectissue) | C_ProjectIssue_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_InOutLine_ID` | [`M_InOutLine`](05-siparis.md#m_inoutline) | M_InOutLine_ID ile eşleşir |
| `M_InventoryLine_ID` | [`M_InventoryLine`](04-stok.md#m_inventoryline) | M_InventoryLine_ID ile eşleşir |
| `M_MatchInv_ID` | [`M_MatchInv`](06-satinalma.md#m_matchinv) | M_MatchInv_ID ile eşleşir |
| `M_MovementLine_ID` | [`M_MovementLine`](04-stok.md#m_movementline) | M_MovementLine_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |
| `M_ProductionLine_ID` | [`M_ProductionLine`](11-uretim.md#m_productionline) | M_ProductionLine_ID ile eşleşir |
| `PP_Cost_Collector_ID` | [`PP_Cost_Collector`](11-uretim.md#pp_cost_collector) | PP_Cost_Collector_ID ile eşleşir |

## M_CostHistory

Maliyet değişikliği geçmişi

**Birincil anahtar:** `M_CostHistory_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CostHistory_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `BackDateProcessedOn` | timestamp |  | Geriye tarihli işlenme zamanı |
| `DateAcct` | timestamp |  | Muhasebe tarihi |
| `IsBackDate` | char | 1 | Geriye tarihli mi? |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostDetail_ID` | numeric | 10 | Maliyet ayrıntısı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_CostType_ID` | numeric | 10 | Maliyet türü |
| `M_Product_ID` | numeric | 10 | Ürün |
| `NewCAmt` | numeric |  | Yeni birikmiş tutar |
| `NewCQty` | numeric |  | Yeni birikmiş miktar |
| `NewCostPrice` | numeric |  | Yeni maliyet |
| `NewQty` | numeric |  | Yeni güncel miktar |
| `OldCAmt` | numeric |  | Eski birikmiş tutar |
| `OldCQty` | numeric |  | Eski birikmiş miktar |
| `OldCostPrice` | numeric |  | Eski güncel maliyet |
| `OldQty` | numeric |  | Eski güncel miktar |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostDetail_ID` | [`M_CostDetail`](#m_costdetail) | M_CostDetail_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | M_CostType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_CostQueue

FIFO ve LIFO maliyet kuyruğu

**Birincil anahtar:** `M_CostQueue_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CostQueue_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `C_AcctSchema_ID` | numeric | 10 | Muhasebe şeması |
| `CurrentCostPrice` | numeric |  | Güncel maliyet |
| `CurrentQty` | numeric |  | Güncel miktar |
| `M_AttributeSetInstance_ID` | numeric | 10 | Lot, seri ve özellik kaydı |
| `M_CostElement_ID` | numeric | 10 | Maliyet unsuru |
| `M_CostType_ID` | numeric | 10 | Maliyet türü |
| `M_Product_ID` | numeric | 10 | Ürün |

**İlişkiler**

| Alan | İlişkili tablo | Koşul |
|---|---|---|
| `C_AcctSchema_ID` | [`C_AcctSchema`](09-muhasebe.md#c_acctschema) | C_AcctSchema_ID ile eşleşir |
| `M_AttributeSetInstance_ID` | [`M_AttributeSetInstance`](02-urun.md#m_attributesetinstance) | M_AttributeSetInstance_ID ile eşleşir |
| `M_CostElement_ID` | [`M_CostElement`](#m_costelement) | M_CostElement_ID ile eşleşir |
| `M_CostType_ID` | [`M_CostType`](#m_costtype) | M_CostType_ID ile eşleşir |
| `M_Product_ID` | [`M_Product`](02-urun.md#m_product) | M_Product_ID ile eşleşir |

## M_CostElement

Maliyet unsurları

**Birincil anahtar:** `M_CostElement_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CostElement_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `CostElementType` | varchar |  | Maliyet unsuru türü (`B` genel üretim gideri, `M` malzeme, `O` genel gider, `R` kaynak, `X` fason işlem) |
| `CostingMethod` | varchar |  | Maliyet yöntemi (`A` siparişe göre ortalama, `F` FIFO, `I` faturaya göre ortalama, `L` LIFO, `S` standart maliyet, `U` kullanıcı tanımlı, `i` son fatura fiyatı, `p` son sipariş fiyatı) |
| `Description` | varchar |  | Açıklama |
| `IsCalculated` | char | 1 | Hesaplandı mı? |
| `Name` | varchar |  | Ad |

## M_CostType

Maliyet türleri

**Birincil anahtar:** `M_CostType_ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `M_CostType_ID` | numeric | 10 | Kaydın numarası (birincil anahtar) |
| `Description` | varchar |  | Açıklama |
| `Help` | varchar |  | Yardım metni |
| `Name` | varchar |  | Ad |
