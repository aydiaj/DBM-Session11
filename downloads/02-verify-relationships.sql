-- Read-only verification.
SELECT DB_NAME() AS CurrentDatabase;
SELECT MigrationId FROM dbo.__EFMigrationsHistory ORDER BY MigrationId;

SELECT t.name AS TableName, c.name AS ColumnName, c.is_nullable, c.is_identity
FROM sys.tables AS t
JOIN sys.columns AS c ON c.object_id = t.object_id
WHERE SCHEMA_NAME(t.schema_id) = N'dbo' AND t.name IN (N'Items', N'Categories', N'ItemDetails')
ORDER BY t.name, c.column_id;

SELECT t.name AS TableName, idx.name AS KeyOrIndex, idx.is_primary_key,
       idx.is_unique, ic.key_ordinal, c.name AS KeyColumn
FROM sys.tables AS t
JOIN sys.indexes AS idx ON idx.object_id = t.object_id
JOIN sys.index_columns AS ic ON ic.object_id = t.object_id AND ic.index_id = idx.index_id
JOIN sys.columns AS c ON c.object_id = t.object_id AND c.column_id = ic.column_id
WHERE SCHEMA_NAME(t.schema_id) = N'dbo' AND t.name IN (N'Items', N'Categories', N'ItemDetails') AND ic.key_ordinal > 0
ORDER BY t.name, idx.name, ic.key_ordinal;

SELECT fk.name, OBJECT_NAME(fk.parent_object_id) AS Dependent,
       OBJECT_NAME(fk.referenced_object_id) AS Principal, fk.delete_referential_action_desc
FROM sys.foreign_keys AS fk
WHERE OBJECT_SCHEMA_NAME(fk.parent_object_id) = N'dbo'
  AND OBJECT_NAME(fk.parent_object_id) IN (N'Items', N'Categories', N'ItemDetails');

SELECT Id, Name, CatalogCode, Quantity, CategoryId
FROM dbo.Items ORDER BY Id;

SELECT i.Id, i.CatalogCode, i.CategoryId, c.Name AS CategoryName, d.ShelfLocation
FROM dbo.Items AS i
LEFT JOIN dbo.Categories AS c ON c.Id = i.CategoryId
LEFT JOIN dbo.ItemDetails AS d ON d.ItemId = i.Id
ORDER BY i.Id;

SELECT d.ItemId, d.ShelfLocation, d.Note
FROM dbo.ItemDetails AS d ORDER BY d.ItemId;

SELECT c.Name, COUNT(i.Id) AS TitleCount,
       SUM(CASE WHEN i.IsOnSale = 1 THEN 1 ELSE 0 END) AS OnSaleCount
FROM dbo.Categories AS c
LEFT JOIN dbo.Items AS i ON i.CategoryId = c.Id
GROUP BY c.Id, c.Name ORDER BY TitleCount DESC, c.Name;

SELECT COUNT(*) AS UnassignedItems FROM dbo.Items WHERE CategoryId IS NULL;
