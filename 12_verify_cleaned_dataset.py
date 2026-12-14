import pandas as pd

print("CLEANED DATASET VERIFICATION")
print("============================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment_cleaned.csv"

df = pd.read_csv(file_path)

print("\n1. DATASET SHAPE")
print(df.shape)

print("\n2. MISSING VALUES")
print(df.isnull().sum().sum())

print("\n3. DUPLICATE RECORDS")
print(df.duplicated().sum())

print("\n4. FIRST 5 RECORDS")
print(df.head())

print("\n5. RISK RATING COUNT")
print(df["Risk Rating"].value_counts())

print("\nCLEANED DATASET VERIFIED!")
