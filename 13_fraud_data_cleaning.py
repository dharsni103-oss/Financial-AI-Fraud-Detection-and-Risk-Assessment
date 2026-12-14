import pandas as pd

print("FRAUD DATA CLEANING")
print("===================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\PS_20174392719_1491204439457_log.csv"

# Load first 100000 records
df = pd.read_csv(file_path, nrows=100000)

print("\nBEFORE CLEANING")
print("Shape:", df.shape)
print("Missing Values:", df.isnull().sum().sum())
print("Duplicates:", df.duplicated().sum())

# Remove duplicate records if any
df = df.drop_duplicates()

# Save cleaned dataset
output_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\fraud_detection_cleaned_100k.csv"

df.to_csv(output_path, index=False)

print("\nAFTER CLEANING")
print("Shape:", df.shape)
print("Missing Values:", df.isnull().sum().sum())
print("Duplicates:", df.duplicated().sum())

print("\nCLEANED FRAUD DATASET SAVED!")
