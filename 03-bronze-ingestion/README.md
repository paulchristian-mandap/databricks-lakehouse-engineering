# 3. Data Ingestion — Bronze Layer

**Status:** In progress (YouTrack 2026T-597)

The classroom link for this section is the [Auto Loader docs](https://docs.databricks.com/aws/en/ingestion/cloud-object-storage/auto-loader), so the main topic is **Auto Loader**. It watches a folder and loads only new files into a Delta table, which is a typical bronze-layer job. The Academy course covers the batch options (CTAS, COPY INTO).

## Plan (about 2.5 h)

| # | Do this | Time |
|---|---------|------|
| 1 | Read the Auto Loader docs: overview and "how it works" | 20 min |
| 2 | Watch [Databricks Auto Loader Tutorial for Beginners](https://www.youtube.com/watch?v=JC9zzcVGbVo) (11 min, Aug 2026). It's from a small channel, so check its code against the docs. | 15 min |
| 3 | Academy course: demo, then lab for "Ingest data with CTAS" and "Load data incrementally with COPY INTO" | 60 min |
| 4 | Practice Auto Loader in Free Edition (notebook goes in `notebooks/`) | 45 min |

Optional, better for Section 6: [Medallion Bronze Layer with Spark Declarative Pipelines](https://www.youtube.com/watch?v=XUnsAc4nQHs) (38 min, May 2026).

## Free Edition gotchas

- Source and checkpoint paths must be Unity Catalog **volumes** (`/Volumes/workspace/default/<volume>/...`).
- Serverless compute: use `.trigger(availableNow=True)`. Time-based triggers may fail.

## Self-check

1. When would you use CTAS, COPY INTO or Auto Loader?
2. How does Auto Loader know which files it has already loaded?
3. What is the checkpoint location for, and what happens if you delete it?
4. What goes into a bronze table, and why do we keep it close to the raw data?
