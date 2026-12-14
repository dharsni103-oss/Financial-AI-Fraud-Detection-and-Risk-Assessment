import pandas as pd
import numpy as np

# Load dataset
df = pd.read_csv(
    r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_assessment.csv"
)

# Create a copy
cleaned_df = df.copy()

print("Original Dataset Loaded Successfully")
print("Original Shape:", cleaned_df.shape)

# Check duplicate records
print("\nBefore Removing Duplicates:")
print(cleaned_df.duplicated().sum())

# Remove duplicate records
cleaned_df = cleaned_df.drop_duplicates()

print("\nAfter Removing Duplicates:")
print(cleaned_df.duplicated().sum())

# Handle missing values

for column in cleaned_df.columns:

    if cleaned_df[column].dtype in ["int64", "float64"]:

        median_value = cleaned_df[column].median()

        cleaned_df[column] = cleaned_df[column].fillna(median_value)

    else:

        mode_value = cleaned_df[column].mode()

        if not mode_value.empty:
            cleaned_df[column] = cleaned_df[column].fillna(mode_value[0])

print("\nMissing Values After Cleaning:")
print(cleaned_df.isnull().sum())

# Save cleaned dataset

cleaned_df.to_csv(
    r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\financial_risk_cleaned.csv",
    index=False
)

print("\nCleaned Dataset Saved Successfully!")
print("Final Dataset Shape:", cleaned_df.shape)
