-- Optional. Each test is rolled back.
IF DB_NAME() NOT IN (N'DBM_CodeFirst_MediaInventory',
    N'DBM_CodeFirst_MediaInventory_S10_Practice',
    N'DBM_CodeFirst_MediaInventory_S10_Instructor',
    N'DBM_CodeFirst_MediaInventory_S11_Practice',
    N'DBM_CodeFirst_MediaInventory_S11_Instructor',
    N'DBM_CodeFirst_MediaInventory_S12_Practice',
    N'DBM_CodeFirst_MediaInventory_S12_Instructor')
    THROW 51001, 'Select your Media Inventory lab database.', 1;

IF @@TRANCOUNT <> 0
    THROW 51002, 'Run the rollback probe outside an open transaction.', 1;

-- Run after adding details to S11-STAR-WARS in option 5.
DECLARE @ItemId int = (
    SELECT Id FROM dbo.Items WHERE CatalogCode = N'S11-STAR-WARS'
);
IF NOT EXISTS (SELECT 1 FROM dbo.ItemDetails WHERE ItemId = @ItemId)
    THROW 51021, 'Add a detail for S11-STAR-WARS before running the probe.', 1;

BEGIN TRY
    BEGIN TRANSACTION;
    INSERT dbo.ItemDetails (ItemId, ShelfLocation)
    VALUES (@ItemId, N'Constraint probe');
    ROLLBACK TRANSACTION;
    THROW 51022, 'Expected the detail primary key to reject the second row.', 1;
END TRY
BEGIN CATCH
    IF XACT_STATE() <> 0 ROLLBACK TRANSACTION;
    IF ERROR_NUMBER() <> 2627 THROW;
    SELECT ERROR_NUMBER() AS ExpectedDuplicateKeyError, ERROR_MESSAGE() AS Explanation;
END CATCH;

SELECT ItemId, ShelfLocation FROM dbo.ItemDetails WHERE ItemId = @ItemId;
