import pandas as pd

print("FRAUD DATA QUALITY ANALYSIS")
print("============================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\PS_20174392719_1491204439457_log.csv"

# Load first 100000 records
df = pd.read_csv(file_path, nrows=100000)

# 1. Missing Values
print("\n1. MISSING VALUES")
print("-----------------")
print(df.isnull().sum())

# 2. Duplicate Records
print("\n2. DUPLICATE RECORDS")
print("--------------------")
print("Total Duplicates:", df.duplicated().sum())

# 3. Data Types
print("\n3. DATA TYPES")
print("-------------")
print(df.dtypes)

# 4. Transaction Types
print("\n4. TRANSACTION TYPES")
print("--------------------")
print(df["type"].value_counts())

# 5. Fraud Percentage
print("\n5. FRAUD PERCENTAGE")
print("-------------------")
print(df["isFraud"].value_counts(normalize=True) * 100)

print("\nDATA QUALITY ANALYSIS COMPLETED!")
