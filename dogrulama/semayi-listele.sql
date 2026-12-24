-- iDempiere tablolarının sütunlarını kendi sözlüğünden listeler (yalnızca okuma, PostgreSQL).
-- Yalnızca tablo adı, sütun adı ve uzunluk okur; belge, cari veya kullanıcı kaydı OKUMAZ.
-- Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT t.TableName AS tablo, c.ColumnName AS alan, r.Name AS tip, c.FieldLength AS uzunluk
FROM AD_Table t
JOIN AD_Column c ON c.AD_Table_ID = t.AD_Table_ID
JOIN AD_Reference r ON r.AD_Reference_ID = c.AD_Reference_ID
WHERE t.IsView = 'N' AND t.IsActive = 'Y' AND c.IsActive = 'Y'
ORDER BY t.TableName, c.ColumnName;
