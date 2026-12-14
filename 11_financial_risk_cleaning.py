import pandas as pd

print("FINANCIAL RISK DATA CLEANING")
print("============================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment.csv"

# Load original dataset
df = pd.read_csv(file_path)

print("\nBEFORE CLEANING")
print("Missing Values:")
print(df.isnull().sum().sum())

# Numerical columns with missing values
columns_to_clean = [
    "Income",
    "Credit Score",
    "Loan Amount",
    "Assets Value",
    "Number of Dependents",
    "Previous Defaults"
]

# Fill missing values using median
for column in columns_to_clean:
    df[column] = df[column].fillna(df[column].median())

print("\nAFTER CLEANING")
print("Missing Values:")
print(df.isnull().sum().sum())

# Check duplicates
print("\nDuplicate Records:", df.duplicated().sum())

# Save cleaned dataset
output_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment_cleaned.csv"

df.to_csv(output_path, index=False)

print("\nCleaned Dataset Saved Successfully!")
print("Final Dataset Shape:", df.shape)

print("\nFINANCIAL RISK CLEANING COMPLETED!")
