# DBM Session 11 · Start here

## Continue your project

Use the solution and database that already contain the Session 10 V4 relationship. Keep your own appsettings.json,
design-time factory and every migration. Check the intended database and the latest applied migration.
From the solution folder, restore the local EF tool if needed.

    dotnet tool restore

In the terminal, enter the Console project folder that contains Program.cs.

    cd EF10_InventoryManager
    dotnet ef migrations list --project ../EF10_InventoryDBLibrary --startup-project .

The earlier migration is usually AddCategoryRelationship. Complete the earlier checkpoint if it is missing.
Follow the site for your new model, migration and Console exercises.

## Isolated starter

Use .NET 10 SDK and a SQL Server instance where your account can create the lab database. Open the
starter solution, set YOUR_SERVER in EF10_InventoryManager/appsettings.json and keep the database
name DBM_CodeFirst_MediaInventory_S11_Practice. This starter ships the complete baseline model for a separate database.

For a fresh copy, run these commands once. The first starts in the folder containing the .sln file.

    dotnet tool restore
    cd EF10_InventoryManager
    dotnet build
    dotnet ef migrations add InitializeMediaInventoryV4 --project ../EF10_InventoryDBLibrary --startup-project .
    dotnet ef migrations script 0 InitializeMediaInventoryV4 --project ../EF10_InventoryDBLibrary --startup-project . --output Baseline.sql
    dotnet ef database update InitializeMediaInventoryV4 --project ../EF10_InventoryDBLibrary --startup-project .

Review Baseline.sql before running the last command. If the baseline migration already exists in
your copy, reuse it. If the practice database already holds a different migration history, continue
from the matching project files or use the lesson's original continuation route.
Once the baseline is applied, run dotnet run and confirm with y to insert example rows in the
isolated checkpoint. Record their IDs. Then return to the codelab to create AddItemDetails.

## Console files

After applying the lesson migration, copy the three .cs files in Session11_Console_Files.zip into
EF10_InventoryManager under their matching names. Keep your connection settings and design-time
factory. Then run:

    dotnet build
    dotnet run

Choose option 1. It adds only missing practice rows. Run dotnet run -- --sql if you need to observe
the actual SELECT/INSERT/UPDATE commands. The SQL downloads are optional verification aids.
