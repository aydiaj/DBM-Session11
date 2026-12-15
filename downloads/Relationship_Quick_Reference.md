# DBM Session 11 · Relationship quick reference

| Rule | SQL representation | C# / EF representation |
|---|---|---|
| Category → many Items | Nullable Items.CategoryId FK. A CategoryId may repeat. | Item.Category reference and Category.Items collection. HasOne / WithMany. |
| Item → zero or one ItemDetail | ItemDetails.ItemId is both PK and FK. | Item.Detail and ItemDetail.Item. HasOne / WithOne with HasForeignKey<ItemDetail>. |
| Items ↔ Genres | Two FKs in ItemGenres and unique pair (ItemId, GenreId). | Two HasOne / WithMany mappings to the join entity. ItemGenre can hold AssignedAtUtc. |

The foreign key is the stored key. The navigation property represents a related object
or collection in C#.

| Task | What to verify |
|---|---|
| Filter by an existing category | The practice titles in the result share the chosen CategoryId. |
| Save or update a shelf detail | Both saves use the same ItemId, with one row in ItemDetails. |
| Save an Item–Genre association | Both endpoints exist. The stored pair is unique. |
| Apply a Migration in PMC | Review the generated SQL, apply the pending Migration, then check Get-Migration. |

Use Session 12 for the quick comparison of eager, explicit and lazy loading.
