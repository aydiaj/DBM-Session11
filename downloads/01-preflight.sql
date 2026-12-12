-- Read-only baseline.
SELECT DB_NAME() AS CurrentDatabase;
SELECT MigrationId FROM dbo.__EFMigrationsHistory ORDER BY MigrationId;
SELECT Id, Name, CatalogCode, CategoryId
FROM dbo.Items ORDER BY Id;
SELECT Id, Name FROM dbo.Categories ORDER BY Id;
