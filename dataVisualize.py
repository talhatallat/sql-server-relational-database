import urllib.parse
import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

odbc_str = (
    "DRIVER={ODBC Driver 18 for SQL Server};"
    "SERVER=localhost;"
    "DATABASE=JuttCarsLtd;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)
engine = create_engine(
    "mssql+pyodbc:///?odbc_connect=" + urllib.parse.quote_plus(odbc_str)
)

df = pd.read_sql("SELECT * FROM dbo.Custumer", engine)

#print(df.shape)     # number of rows and columns
#print(df.dtypes)    # column names and types
#print(df.head())    # first few rows

df = df.sort_values("DateSold")

plt.plot(df["DateSold"], df["CustID"], marker="o")
plt.title("Customer sales over time")
plt.xlabel("Date sold")
plt.ylabel("Customer ID")
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()