from _01_connector_mysql import run_query, engine
import os
import glob
from sqlalchemy import create_engine
import pandas as pd
from config import CACHE_DIR, FORCE_REFRESH, LOG_QUERIES

# -----------------------------
# 1️⃣  SQL Query Mapping
# -----------------------------

SQL_DIR = "../sql/queries"

queries = {}

# The os.path.join helps build correct paths across different operating systems
for sql_file in glob.glob(os.path.join(SQL_DIR, "*.sql")):
    # Extract the file name (e.g., "01_revenue_by_country.sql")
    basename = os.path.basename(sql_file)
    # Extract the name without the extension (e.g., "01_revenue_by_country")
    name = os.path.splitext(basename)[0]
    final_name = "_".join(name.split('_')[1:])
    # Map the extracted name to the full file path
    queries[final_name] = sql_file

# queries = {
#     "revenue_by_country": "../sql/01_revenue_by_country.sql",
#     "top_customer": "../sql/02_top_customer.sql",
#     "top_selling_artist": "../sql/03_top_selling_artist.sql",
#     "top_earning_employee": "../sql/04_top_earning_employee.sql",
#     "purchase_over_time_by_customer": "../sql/05_purchase_over_time_by_customer.sql",
#     "top_selling_track": "../sql/06_top_selling_track.sql",
#     "widest_genre_purchase": "../sql/07_widest_genre_purchase.sql",
#     "fastest_growing_country": "../sql/08_fastest_growing_country.sql",
#     "customer_revenue_with_employee": "../sql/09_customer_revenue_with_employee.sql",
#     "revenue_every_year": "../sql/10_revenue_every_year.sql",
#     "purchase_frequency": "../sql/11_purchase_frequency.sql"
# }

os.makedirs(CACHE_DIR, exist_ok=True) # Creates a directory and all its parent directories if they don’t already exist.
dataframes = {}


# -----------------------------
# 2️⃣  Query Execution Loop
# -----------------------------

for name, path in queries.items():
    # df = run_query(path)
    # dataframes[name] = df
    # print(f"{name} loaded, {len(df)} rows")

    cache_file = os.path.join(CACHE_DIR, f"{name}.parquet")

    if os.path.exists(cache_file) and not FORCE_REFRESH:
        df = run_query(path)
        df.to_parquet(cache_file, index=False)
        print(f"rewrite {name} queried and cached ({len(df)} rows)")
    else:
        try:
            df = run_query(path)
            df.to_parquet(cache_file, index=False)
            print(f"{name} queried and cached ({len(df)} rows)")
        except Exception as e:
            print(f"⚠️ Error in {name}: {e}")
            continue

    dataframes[name] = df

print("\n✅ All dataframes ready for analysis.")



#--------------------------------------------------------------------------------------




# --- Step 3. Load SQL text from files into a dictionary ---
# def load_queries(queries_dict):
#     query_texts = {}
#     for name, path in queries_dict.items():
#         with open(path, "r", encoding="utf-8") as f:
#             query_texts[name] = f.read()
#     return query_texts

# query_texts = load_queries(queries)

# # --- Step 4. Function to execute query and return dataframe ---
# def run_query(query_name, **params):
#     sql = query_texts.get(query_name)
#     if sql is None:
#         raise ValueError(f"No query named '{query_name}' found.")
#     # pandas will handle parameter substitution if needed
#     df = pd.read_sql(sql, engine, params=params)
#     return df

# # --- Step 5. Example usage ---
# df_revenue = run_query("revenue_by_country")
# print(df_revenue.head())

# df_top_customer = run_query("top_customer")
# print(df_top_customer.head())



