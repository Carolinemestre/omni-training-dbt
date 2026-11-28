# omni-training-dbt

Minimal dbt project used for the Omni training demos (dbt integration, "This description was pulled from dbt", virtual schemas).

## What it does

- Source: the raw `semanticlayer.ecommerce` dataset in BigQuery (7 tables).
- Models: one view per source table, `select *` with no transformation.
- Documentation: every table and column has a description in YAML (same descriptions as in BigQuery).
- Tests: `unique` / `not_null` on primary keys, `relationships` on foreign keys.

## Datasets

| Target | BigQuery dataset |
|---|---|
| `prod` (default) | `semanticlayer.ecommerce_dbt_prod` |
| `dev` | `semanticlayer.ecommerce_dbt_dev_caroline` |

## Run it

```bash
pip install dbt-bigquery
gcloud auth application-default login
cp profiles.yml.example profiles.yml
dbt build            # runs models + tests on prod
dbt build -t dev     # same on the dev dataset
```

## Structure

```
models/
  sources/_ecommerce__sources.yml   # raw source + descriptions
  marts/*.sql                       # select * from source
  marts/_ecommerce__models.yml      # model descriptions + tests
```
