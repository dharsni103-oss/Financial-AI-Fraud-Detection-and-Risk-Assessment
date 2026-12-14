import pandas as pd
print("FINANCIAL AI PROJECT")
print("====================")

# Load the financial dataset
df = pd.read_csv(
    r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment.csv"
)

print("\nDataset Loaded Successfully!")

# Display first 5 records
print("\nFirst 5 Rows:")
print(df.head())

# Display number of rows and columns
print("\nDataset Shape:")
print(df.shape)

# Display column names
print("\nColumn Names:")
print(df.columns)

# Dataset Information
print("\nDATASET INFORMATION")
print("-------------------")
df.info()
# Statistical Summary
print("\nSTATISTICAL SUMMARY")
print("-------------------")
print(df.describe(include="all"))
print("\nDATASET LOADING COMPLETED!")
print(df.describe())
# Missing Values
print("\nMISSING VALUES")
print("--------------")
print(df.isnull().sum())
# Duplicate Records
print("\nDUPLICATE RECORDS")
print("-----------------")
print("Total Duplicates:", df.duplicated().sum())



