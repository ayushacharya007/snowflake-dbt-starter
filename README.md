# dbt Snowflake Analytics Pipeline

A modern data transformation pipeline built with **dbt** and **Snowflake**. This project transforms raw source data into a clean Star Schema (Dimensions & Facts) using dimensional modeling best practices.

## 🚀 Overview

This repository demonstrates:

- **Snowflake Key-Pair Authentication**: Secure connection setup without passwords.
- **Dimensional Modeling**: Transformation of raw data into `dim_` and `fct_` tables.
- **Environment Management**: Modern Python setup using `uv`.
- **dbt Best Practices**: Modular code, source documentation, and automated tests.

---

## 🛠️ Prerequisites

Before you begin, ensure you have the following installed:

1. **Python 3.12+**
2. **[uv](https://github.com/astral-sh/uv)** (Fast Python package manager)
3. **Snowflake Account**

---

## ⚙️ Setup Instructions

Follow these steps to get the project running locally:

### 1. Clone the Repository

```bash
git clone https://github.com/ayushacharya007/snowflake-dbt-starter
cd dbt_snowflake
```

### 2. Install Dependencies

This project uses `uv` for lightning-fast dependency management.

```bash
uv sync
```

### 3. Snowflake Key-Pair Setup

For security, this project uses RSA key-pair authentication.

1. Generate your private and public keys if you haven't already:
   ```bash
   openssl genrsa 2048 | openssl pkcs8 -topk8 -inform PEM -out rsa_key.p8 -nocrypt
   openssl rsa -in rsa_key.p8 -pubout -out rsa_key.pub
   ```
2. Assign the public key to your Snowflake user:
   ```sql
   ALTER USER <your_username> SET RSA_PUBLIC_KEY='<content_of_rsa_key.pub>';
   ```

### 4. Configure Environment Variables

Create a `.env` file in the root directory:

```bash
SNOWFLAKE_PASSPHRASE="your_key_passphrase_if_any"
SNOWFLAKE_PRIVATE_KEY_PATH="/absolute/path/to/your/rsa_key.p8"
```

_(Note: If you generated the key without `-nocrypt`, you will need the passphrase. Otherwise, leave it empty.)_

### 5. Setup dbt Profile

1. Navigate to the dbt project folder: `cd demo_dbt`
2. Create your `profiles.yml` by copying the example:
   ```bash
   cp profiles.yml.example profiles.yml
   ```
3. Edit `profiles.yml` with your Snowflake account details (account, user, warehouse, etc.).

---

## 🏃 Running dbt

Activate the environment and run your models:

```bash
# Verify connection
uv run dbt debug

# Run all models
uv run dbt run

# Run tests
uv run dbt test

# Generate documentation
uv run dbt docs generate
uv run dbt docs serve
```

---

## 📊 Project Structure

- `models/sources/`: Staging models for raw data.
- `models/dimensions/`: Reusable dimension tables (`dim_customer`, `dim_products`, etc.).
- `models/facts/`: Quantitative fact tables (`fct_orders`).
- `seeds/`: Small look-up tables or test data.
- `macros/`: Reusable SQL logic.

---

## 🔒 Security Note

The `.gitignore` is configured to prevent sensitive files like `.env`, `rsa_key.p8`, and `profiles.yml` from being committed to version control. **Never share your private keys or credentials.**
