# Databricks Lakehouse Engineering

My hands-on work for the Stratpoint **2026 Data Training: Databricks** track (YouTrack `2026T-584`).
It has one folder per section, with notes, practice notebooks and labs, and ends with a capstone pipeline.

All notebooks run on **Databricks Free Edition** (serverless compute, Unity Catalog `workspace` catalog).

## Progress

| # | Section | Status | Folder |
|---|---------|--------|--------|
| 1 | Introduction to the Lakehouse & Databricks Workspace | Done | [01-lakehouse-intro](01-lakehouse-intro/) |
| 2 | Delta Lake Deep Dive | Done | [02-delta-lake](02-delta-lake/) |
| 3 | Data Ingestion — Bronze Layer | In progress | [03-bronze-ingestion](03-bronze-ingestion/) |
| 4 | Data Transformation — Silver Layer | To do | |
| 5 | Hands-on Lab: Building a Basic ETL Pipeline | To do | |
| 6 | Delta Live Tables (DLT) / Spark Declarative Pipelines | To do | |
| 7 | Orchestration with Databricks Jobs | To do | |
| 8 | Databricks SQL for Data Engineers | To do | |
| 9 | Performance Tuning & Best Practices | To do | |
| 10 | Change Data Capture (CDC) | To do | |
| ★ | Capstone — GlobalRetail-360 Pipeline | To do | |

Other training items: Databricks Fundamentals Accreditation, Databricks Fundamentals with AI.

## Repo layout

```
NN-section-name/
  README.md        what I studied, resources, plan
  notes/           my learnings (plain-English summaries)
  notebooks/       Databricks source notebooks (.sql / .py), importable into a workspace
capstone/          GlobalRetail-360 pipeline (later)
```

## Importing a notebook into Databricks

Workspace → **Import** → choose the `.sql` or `.py` file. The `-- Databricks notebook source` header makes Databricks split it into cells.
