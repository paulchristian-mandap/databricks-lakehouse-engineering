-- Databricks notebook source
-- MAGIC %md
-- MAGIC # Delta Lake practice
-- MAGIC Covers the topics the Academy course skips: MERGE, schema enforcement, OPTIMIZE, VACUUM.
-- MAGIC Run each cell one by one. Cell 4 is **supposed to fail**.

-- COMMAND ----------

CREATE OR REPLACE TABLE workspace.default.customers_practice
  (id INT, name STRING, city STRING);

-- COMMAND ----------

INSERT INTO workspace.default.customers_practice
VALUES (1, 'Ana', 'Manila'), (2, 'Ben', 'Cebu');

-- COMMAND ----------

-- MERGE: updates Ben, inserts Cara
MERGE INTO workspace.default.customers_practice AS t
USING (
  SELECT * FROM VALUES (2, 'Ben', 'Davao'), (3, 'Cara', 'Baguio') AS v(id, name, city)
) AS s
ON t.id = s.id
WHEN MATCHED THEN UPDATE SET *
WHEN NOT MATCHED THEN INSERT *;

-- COMMAND ----------

-- Schema enforcement: this SHOULD fail (extra column)
INSERT INTO workspace.default.customers_practice
VALUES (4, 'Dan', 'Iloilo', 'dan@example.com');

-- COMMAND ----------

-- Change the schema, then rerun the failed INSERT above
ALTER TABLE workspace.default.customers_practice ADD COLUMN email STRING;

-- COMMAND ----------

OPTIMIZE workspace.default.customers_practice;

-- COMMAND ----------

-- Lists files that could be deleted, without deleting them
VACUUM workspace.default.customers_practice DRY RUN;

-- COMMAND ----------

DESCRIBE HISTORY workspace.default.customers_practice;
