# 2. Delta Lake Deep Dive

**Status:** Done (YouTrack 2026T-588)

## What I studied

1. Product page: [Delta Lake on Databricks](https://www.databricks.com/product/delta-lake-on-databricks)
2. Academy course **"Get started with data engineering on Databricks"**: demos and labs for
   - Find your data and create a table
   - Modify data with INSERT, UPDATE, and DELETE
   - Explore version history and time travel
3. Video: [Deep-Dive into Delta Lake](https://www.youtube.com/watch?v=de-6a6Bfw6E) (Databricks, 46 min, 2022). See [notes/my-learnings.md](notes/my-learnings.md).
4. Practice notebook covering what the course doesn't: MERGE, schema enforcement, OPTIMIZE, VACUUM. See [notebooks/delta_practice.sql](notebooks/delta_practice.sql).

## Self-check

1. What does the transaction log store, and how does it make time travel possible?
2. What does `MERGE` do that `INSERT` doesn't?
3. What happens when you insert data that doesn't match the table's schema?
4. What's the difference between `OPTIMIZE` and `VACUUM`, and how can `VACUUM` limit time travel?
