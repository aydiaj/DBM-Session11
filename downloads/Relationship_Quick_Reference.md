# DBM Session 11 · Relationship quick reference

| Rule | SQL representation | C# / EF representation |
|---|---|---|
| Category → many Items | Nullable Items.CategoryId FK. A CategoryId may repeat. | Item.Category reference and Category.Items collection. HasOne / WithMany. |
| Item → zero or one ItemDetail | ItemDetails.ItemId is both PK and FK. | Item.Detail and ItemDetail.Item. HasOne / WithOne with HasForeignKey<ItemDetail>. |
| Items ↔ Genres | Two FKs in ItemGenres and unique pair (ItemId, GenreId). | Two HasOne / WithMany mappings to the join entity. ItemGenre can hold AssignedAtUtc. |

The foreign key is a stored value. A navigation represents a related object or collection in C#.
To diagnose a null reference, check the stored FK and whether the related object was loaded.

| Need | Query shape | Verify |
|---|---|---|
| A graph of related objects | Include for the first hop, ThenInclude for the next | Compare the generated SQL with the returned objects. |
| A navigation only after making a decision | Reference or Collection entry loading from a tracked entity | Use --sql to see the actual commands. |
| Rows with selected fields or counts | Select with navigation projections | Inspect the SELECT and show results for zero related rows. |
| Change an existing assigned category | Load the Item with tracking, validate the parent, set CategoryId and save | Read the same item in a fresh context. |
| One-to-one save | A tracked ItemDetail is edited on the second save | One row remains for that ItemId |

Book sources: Gorman, Practical Entity Framework Core 10, Activity 5-1 (relationships) and
Activity 6-1 (related queries and writes). See Sources at the end of your codelab for Listings.
