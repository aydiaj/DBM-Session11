# DBM Session 11 · Start here

## Visual Studio setup

Open the .sln. Open Tools > NuGet Package Manager > Package Manager Console.
Select EF10_InventoryDBLibrary as the PMC Default project. Right-click EF10_InventoryManager
in Solution Explorer and select Set as Startup Project.

At PM>, run Get-Migration. If the command is unavailable, install the tools once:

    Install-Package Microsoft.EntityFrameworkCore.Tools -Version 10.0.14 -ProjectName EF10_InventoryManager

10.0.14 is the V4 Starter version. In a continued project, use your EF Core version.
Use Build > Build Solution to build and Ctrl+F5 to run the Console program.

## Continue your Session 10 project

Use the solution and database that contain the V4 Category relationship. Keep your connection
settings, design-time factory and existing Migrations. Verify the intended database. The latest
V4 Migration is usually AddCategoryRelationship. Check its actual name in Get-Migration.

## Isolated V4 Starter

Use .NET 10 and SQL Server. In EF10_InventoryManager/appsettings.json, set YOUR_SERVER and keep
DBM_CodeFirst_MediaInventory_S11_Practice as the database name. Initialize the baseline in PMC.

    Get-Migration
    Add-Migration InitializeMediaInventoryV4
    Script-Migration -From 0 -To InitializeMediaInventoryV4 -Output Baseline.sql

Generate InitializeMediaInventoryV4 only if it is missing. Review Baseline.sql, then apply the
baseline if pending:

    Update-Database -Migration InitializeMediaInventoryV4
    Get-Migration

Run the baseline app with Ctrl+F5 and answer y to prepare the sample rows. Record their IDs.

## Complete the lesson

1. Follow Step 04 to review and apply AddItemDetails in PMC.
2. Copy all three .cs files from Session11_Console_Files.zip into EF10_InventoryManager.
   Build the solution, run with Ctrl+F5, and choose option 1 to prepare the practice data.
3. Use options 2–5 to verify category FKs, update an assignment and save shelf details.
   Complete the independent report with option 6.
4. In Step 08, apply AddGenresAndItemGenres in PMC, then add and run guided option 7.
   Verify the three associations and continue with this solution and database in Session 12.
