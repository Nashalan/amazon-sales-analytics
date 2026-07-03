import pandas as pd

df = pd.read_csv("dataset/Amazon.csv")

print(df.head())
print(df.info())
print(df.describe())
print(df.shape)
print(df.columns)
print(df.isnull().sum())

df["OrderDate"] = pd.to_datetime(df["OrderDate"])

df["Year"] = df["OrderDate"].dt.year
df["Month"] = df["OrderDate"].dt.month
df["Day"] = df["OrderDate"].dt.day
df["DayOfWeek"] = df["OrderDate"].dt.day_name()

print(df.duplicated().sum())

df = df.drop_duplicates()

df["Category"] = df["Category"].str.strip().str.title()
df["Brand"] = df["Brand"].str.strip().str.title()
df["City"] = df["City"].str.strip().str.title()

df["Revenue"] = (
    df["Quantity"] * df["UnitPrice"]
    - df["Discount"]
    + df["Tax"]
    + df["ShippingCost"]
)

print(df.head())
print(df.info())

df.to_csv("outputs/cleaned_amazon.csv", index=False)