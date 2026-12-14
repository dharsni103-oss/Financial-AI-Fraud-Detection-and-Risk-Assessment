import pandas as pd

print("FRAUD DETECTION DATASET")
print("=======================")

# Dataset file path
file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\PS_20174392719_1491204439457_log.csv"

# Load first 100000 records only
fraud_df = pd.read_csv(file_path, nrows=100000)

print("\nDataset Loaded Successfully!")

# First 5 records
print("\nFIRST 5 RECORDS")
print(fraud_df.head())

# Dataset shape
print("\nDATASET SHAPE")
print(fraud_df.shape)

# Column names
print("\nCOLUMN NAMES")
print(fraud_df.columns.tolist())

# Fraud and Non-Fraud count
print("\nFRAUD STATUS COUNT")
print(fraud_df["isFraud"].value_counts())

print("\nFRAUD DATASET LOADING COMPLETED!")
