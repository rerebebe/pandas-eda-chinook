from dotenv import load_dotenv
import os
from sqlalchemy import create_engine
import pandas as pd
from pathlib import Path
# from sqlalchemy import text
# import mysql.connector


# Load environment variables from .env file
load_dotenv()

# Fetch from .env
host = os.getenv('DB_HOST')
user = os.getenv('DB_USER')
password = os.getenv('DB_PASSWORD')
database = os.getenv('DB_NAME')


# cursor = connection.cursor()
# cursor.execute("SHOW TABLES;")
# for table in cursor.fetchall():
#     print(f'Table: {table}')



#------------------------------------------------------------------------------------------------------------------------------------------------------




# Replace YOUR_PASSWORD with your MySQL password
engine = create_engine(f"mysql+pymysql://{user}:{password}@{host}:3306/{database}")


# Function to run a query from a .sql file
def run_query(sql_path):
    query = Path(sql_path).read_text()
    # Use a context manager for safe connection
    with engine.connect() as connection:
        df = pd.read_sql(query, connection)
    return df