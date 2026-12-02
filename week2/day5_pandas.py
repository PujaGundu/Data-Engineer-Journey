import pandas as pd

df = pd.read_csv("week2/messy_students.csv")
df["score"] = pd.to_numeric(df["score"], errors="coerce")
print(df)
print(df.dtypes)
clean_df = df[df["score"].between(0, 100)].copy()
clean_df["passed"] = clean_df["score"] >= 60
print(clean_df)
print(clean_df.groupby("passed")["score"].mean())
clean_df.to_csv("week2/pandas_cleaned_students.csv", index=False)