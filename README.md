# 🎵 Chinook Music Store — Local SQL + Pandas EDA Pipeline

A local data analysis pipeline built on the [Chinook sample database](https://github.com/lerocha/chinook-database) — a relational SQL database modelling a digital music store. The project extracts data from a local MySQL instance using Python, caches results as Parquet, and performs exploratory data analysis in Jupyter notebooks.

---

## 📁 Project Structure

```
01_monolith_local_sql_pandas_EDA/
├── _01_connector_mysql.py       # MySQL connection + query runner (SQLAlchemy)
├── _02_run_queries.py           # Executes all SQL queries → caches to Parquet
├── config.py                    # Path management & pipeline flags
│
├── sql/
│   ├── queries/                 # 11 numbered analytical SQL queries
│   │   ├── 01_revenue_by_country.sql
│   │   ├── 02_top_customer.sql
│   │   ├── 03_top_selling_artist.sql
│   │   ├── 04_top_earning_employee.sql
│   │   ├── 05_purchase_over_time_by_customer.sql
│   │   ├── 06_top_selling_track.sql
│   │   ├── 07_widest_genre_purchase.sql
│   │   ├── 08_fastest_growing_country.sql
│   │   ├── 09_customer_revenue_with_employee.sql
│   │   ├── 10_revenue_every_year.sql
│   │   └── 11_purchase_frequency.sql
│   ├── explore_whole_database.sql
│   ├── finding_field_column_name.sql
│   └── mysql_overview.sql
│
├── notebooks/
│   ├── EDA_Notebook_Template.ipynb      # Reusable EDA template
│   └── 03_internal_eda_analysis.ipynb   # Main analysis notebook
│
└── data/
    ├── parquet/     # Cached query outputs (auto-generated)
    ├── raw/
    ├── processed/
    └── figures/
```

---

## ⚙️ Setup

### Prerequisites

- Python 3.9+
- MySQL running locally with the Chinook database imported
- A `.env` file in the project root

### 1. Import the Chinook Database

Download the `.sql` file from the [Chinook releases page](https://github.com/lerocha/chinook-database/releases) and import it into MySQL:

```bash
mysql -u root -p < ChinookDatabase_DataSqlMysql.sql
```

### 2. Configure Environment Variables

Create a `.env` file in the project root:

```env
DB_HOST=localhost
DB_USER=your_mysql_user
DB_PASSWORD=your_mysql_password
DB_NAME=Chinook
```

### 3. Install Dependencies

```bash
pip install sqlalchemy pymysql pandas python-dotenv pyarrow
```

### 4. Run the Pipeline

```bash
# Step 1 — Execute all SQL queries and cache results as Parquet
python _02_run_queries.py

# Step 2 — Open the EDA notebook
jupyter notebook notebooks/03_internal_eda_analysis.ipynb
```

---

## 🔄 Pipeline Overview

```
MySQL (Chinook DB)
       │
       ▼
_01_connector_mysql.py   ← SQLAlchemy engine + .env credentials
       │
       ▼
_02_run_queries.py       ← Loops over sql/queries/*.sql, runs each query
       │
       ▼
data/parquet/            ← Results cached as .parquet files (one per query)
       │
       ▼
03_internal_eda_analysis.ipynb  ← Loads all parquets → EDA → charts
```

**Cache behaviour** is controlled by `config.py`:

- `FORCE_REFRESH = True` — always re-query MySQL and overwrite cache
- `FORCE_REFRESH = False` — load from Parquet if it already exists

---

## 📊 Analytical Queries

| #   | Query                            | What it answers                                         |
| --- | -------------------------------- | ------------------------------------------------------- |
| 01  | `revenue_by_country`             | Total revenue per billing country                       |
| 02  | `top_customer`                   | Customers ranked by lifetime spend                      |
| 03  | `top_selling_artist`             | Artists ranked by track revenue                         |
| 04  | `top_earning_employee`           | Sales reps ranked by customer revenue generated         |
| 05  | `purchase_over_time_by_customer` | Yearly spend per customer (cohort-ready)                |
| 06  | `top_selling_track`              | Individual tracks ranked by units × price               |
| 07  | `widest_genre_purchase`          | Customers ranked by number of distinct genres purchased |
| 08  | `fastest_growing_country`        | Monthly revenue by country (growth trend)               |
| 09  | `customer_revenue_with_employee` | Customer spend mapped to their support rep              |
| 10  | `revenue_every_year`             | Annual revenue totals (2021–2025)                       |
| 11  | `purchase_frequency`             | Monthly orders per customer + purchase frequency ratio  |

---

## 🔍 Key EDA Findings

The analysis covers **8 core business questions** across customer value, revenue trends, geography, and product performance.

**Customer Value & Distribution**

- Customer spending is tightly clustered between **$36–$40**, with no meaningful high-value segment. The Pareto analysis confirms revenue is nearly uniformly distributed — there is no "whale" group to retain or upsell.
- Implication: growth cannot come from VIP retention programs; it must come from **customer acquisition** or **catalog expansion**.

**Revenue Trends (2021–2025)**

- Revenue is volatile with no sustained upward trend. A spike in 2022 was followed by contraction in 2023 and a sharp decline in 2025.
- The customer count is stable year-over-year, meaning neither acquisition nor churn drives the variance — the issue is structural (static catalog, low repeat purchase rate).

**Geography**

- Spending behaviour is uniform across all regions — geography does not explain revenue differences, ruling it out as a primary growth lever.

**Product & Frequency**

- Purchase frequency does not predict revenue within this customer base.
- Further analysis opportunity: genre/artist mix and cohort-level retention behaviour.

---

## 📓 Notebooks

### `EDA_Notebook_Template.ipynb`

A reusable template with sections for: TL;DR key insights, guiding hypotheses, data cleaning rationale, analysis sections with implication prompts, recommendations, and limitations. Use this as a starting point for new analyses.

### `03_internal_eda_analysis.ipynb`

The main analysis notebook. Covers:

- Data loading from Parquet + schema inspection
- Duplicate and null checks
- Univariate analysis (revenue distribution, purchase frequency)
- Pareto / concentration analysis
- Customer segmentation by revenue tier
- Year-over-year revenue and ARPC trends
- Bivariate analysis (spending by location, employee performance)
- Analytics engineering notes (grain, fact vs dimension, cohort table design)

---

## 🛠 Tech Stack

| Tool                           | Role                                        |
| ------------------------------ | ------------------------------------------- |
| MySQL                          | Source database (Chinook)                   |
| SQLAlchemy + PyMySQL           | Python-to-MySQL connection                  |
| python-dotenv                  | Credential management via `.env`            |
| pandas                         | Data manipulation and EDA                   |
| Parquet (pyarrow)              | Lightweight local data cache                |
| Jupyter + Matplotlib + Seaborn | Analysis and visualisation                  |
| VSCode + SQLTools              | Interactive SQL querying during development |

---

## 🗺 Connecting to MySQL from VSCode

This project was developed using the [SQLTools extension](https://marketplace.visualstudio.com/items?itemName=mtxr.sqltools) with the MySQL driver. To replicate:

1. Install SQLTools and the SQLTools MySQL/MariaDB driver in VSCode
2. Create a new connection using the same credentials as your `.env`
3. Open any `.sql` file and run queries interactively

---

## 📌 Notes

- The `data/parquet/` directory is auto-generated by `_02_run_queries.py` and does not need to be committed.
- Add `data/parquet/`, `data/raw/`, `.env` to your `.gitignore`.
- The `sql/queries/` files are numbered to reflect a logical analysis order but are executed in whatever order `glob.glob` returns them — order independence is intentional.
