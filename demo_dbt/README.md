# dbt Project: demo_dbt

This directory contains the dbt models, seeds, and tests for the Snowflake analytics pipeline.

## Model Hierarchy

1.  **Sources (`models/sources/`)**: Standardizing raw data from the `RAW` schema.
2.  **Dimensions (`models/dimensions/`)**: Core business entities (Customers, Products, Orders).
3.  **Facts (`models/facts/`)**: Business processes and metrics (Daily Orders).

## Getting Started

1.  Ensure you have configured your `profiles.yml` (see root `README.md` for instructions).
2.  Install dbt packages:
    ```bash
    uv run dbt deps
    ```
3.  Run the pipeline:
    ```bash
    uv run dbt build
    ```

## Resources:
- Learn more about dbt [in the docs](https://docs.getdbt.com/docs/introduction)
- Check out [the Snowflake adapter documentation](https://docs.getdbt.com/docs/core/connect-adapters/snowflake-setup)
