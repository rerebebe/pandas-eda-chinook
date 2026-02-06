import os

# Base directories
PROJECT_ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
DATA_DIR = os.path.join(PROJECT_ROOT, "data") #/dara_project/data

# Subdirectories
DIRS = {
    "raw": "raw",
    "parquet": "parquet",
    "processed": "processed",
    "figures": "figures"
}

# Dynamically build full paths
PATHS = {k: os.path.join(DATA_DIR, v) for k, v in DIRS.items()}

# examples:
# PATHS = {
#     "raw": "/myproject/data/raw",
#     "parquet": "/myproject/data/parquet",
#     "processed": "/myproject/data/processed",
#     "figures": "/myproject/data/figures"
# }

# Cache and behavior flags
CACHE_DIR = PATHS["parquet"]
FORCE_REFRESH = True
LOG_QUERIES = True