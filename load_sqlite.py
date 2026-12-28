import pandas as pd
from sqlalchemy import create_engine

engine = create_engine("sqlite:///kzn.db")

files = ["data/Audited_Actual.csv", "data/Original.csv"]
df = pd.concat([pd.read_csv(f, encoding="utf-8-sig") for f in files])

df.columns = df.columns.str.replace(".", "_", regex=False)
df = df.rename(columns={"amount_sum": "amount"})

# remove subtotal rows so nothing is counted twice
df = df[df["item_return_form_structure"] == "line_item"]

print(df.shape)
df.to_sql("stg_incexp", engine, if_exists="replace", index=False)
print("Loaded stg_incexp")