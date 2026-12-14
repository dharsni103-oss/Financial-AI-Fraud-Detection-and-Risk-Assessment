import pandas as pd

print("FINANCIAL RISK DATA QUALITY ANALYSIS")
print("====================================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment.csv"

df = pd.read_csv(file_path)

# 1. Dataset Shape
print("\n1. DATASET SHAPE")
print(df.shape)

# 2. Missing Values
print("\n2. MISSING VALUES")
print(df.isnull().sum())

# 3. Duplicate Records
print("\n3. DUPLICATE RECORDS")
print("Total Duplicates:", df.duplicated().sum())

# 4. Data Types
print("\n4. DATA TYPES")
print(df.dtypes)

# 5. Risk Rating Distribution
print("\n5. RISK RATING DISTRIBUTION")
print(df["Risk Rating"].value_counts())

# 6. Statistical Summary
print("\n6. STATISTICAL SUMMARY")
print(df.describe(include="all"))

print("\nFINANCIAL RISK ANALYSIS COMPLETED!")
