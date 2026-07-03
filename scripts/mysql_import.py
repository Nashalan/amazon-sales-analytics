import pandas as pd
from sqlalchemy import create_engine

# Load dataset (CORRECT PATH)
df = pd.read_csv("dataset/Amazon.csv")

# MySQL connection (password fixed for @ symbol)
engine = create_engine(
    "mysql+pymysql://root:NashRams%4021@localhost:3306/amazon_sales"
)

# Import into MySQL
df.to_sql(
    "cleaned_amazon",
    con=engine,
    if_exists="replace",
    index=False
)

print("Data imported successfully!")