# My Learnings: Deep-Dive into Delta Lake

Source: [Deep-Dive into Delta Lake](https://www.youtube.com/watch?v=de-6a6Bfw6E) (Databricks, 2022)

**1. Delta Lake keeps data safe with ACID transactions.**
Delta Lake is an open-source format for storing data in a data lake. Every change either finishes completely or does not happen at all, so the data is never left half-done. It also blocks data with the wrong schema, but it can grow the schema when you allow it.

**2. The transaction log (`_delta_log`) is the heart of Delta Lake.**
Every change to a table is saved as a JSON file in the `_delta_log` folder. After every 10 changes, Delta saves a checkpoint file so it can read the table's state faster. You can run `DESCRIBE HISTORY` to see every version, who made it and what changed.

**3. Every change creates new files, even a DELETE.**
Delta never edits old files. An UPDATE or DELETE writes new files and marks the old ones as "removed" in the log. The old files stay in storage, which is how time travel works, but they also take up space.

**4. OPTIMIZE and VACUUM keep storage healthy.**
`OPTIMIZE` combines many small files into fewer big files so queries run faster. `VACUUM` deletes old files from storage for good, after a retention period (7 days by default). After a VACUUM, you can no longer time travel back to versions that used those deleted files.

**5. RESTORE and CLONE help you recover and test safely.**
`RESTORE` brings a table back to an older version, for example after deleting data by mistake. A shallow clone copies only the log, so you can test a pipeline without touching the real table. A deep clone copies all the data too, which makes it useful for backups.

> Note: The video's partitioning advice is from 2022. For new tables, Databricks now recommends liquid clustering instead.
