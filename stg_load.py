
import pandas as pd
from sqlalchemy import create_engine, URL
from getpass import getpass

# Database connection
username = "jsubthvs_inceptezlearn"
password = getpass("Enter your MySQL password: ")
host = "103.191.209.16"
db = "jsubthvs_inceptezlearn"

# Create database engine
connection_url = URL.create(
    "mysql+pymysql",
    username=username,
    password=password,
    host=host,
    port=3306,
    database=db
)

engine = create_engine(connection_url)

# CSV folder path
folder = r"C:\Users\harin\Downloads\bfsi_dataset"

# Table to CSV mapping
table_file_dict = {
    "stg_transactions": folder + r"\transactions.csv",
    "stg_accounts": folder + r"\accounts.csv",
    "stg_payments": folder + r"\payments.csv",
    "stg_creditcard": folder + r"\creditcard.csv",
    "stg_loans": folder + r"\loans.csv",
    "stg_cust_profile": folder + r"\cust.csv",
    "stg_branches": folder + r"\branches.csv",
    "stg_employees": folder + r"\employee.csv"
}

# Load CSV files into staging tables
for table, file in table_file_dict.items():
    df = pd.read_csv(file)

    df.to_sql(
        table,
        con=engine,
        index=False,
        if_exists="replace"
    )

    print(f"Rows loaded into table: {table} - {len(df)}")

engine.dispose()

print("Staging Layer Load Completed!")
