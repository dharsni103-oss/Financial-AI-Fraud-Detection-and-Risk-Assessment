import pandas as pd

print("FRAUD TRANSACTION ANALYSIS")
print("==========================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\PS_20174392719_1491204439457_log.csv"
df = pd.read_csv(file_path, nrows=100000)

# Separate fraud transactions
fraud_df = df[df["isFraud"] == 1]

# 1. Total fraud transactions
print("\n1. TOTAL FRAUD TRANSACTIONS")
print(len(fraud_df))

# 2. Fraud by transaction type
print("\n2. FRAUD BY TRANSACTION TYPE")
print(fraud_df["type"].value_counts())

# 3. Total fraud amount
print("\n3. TOTAL FRAUD AMOUNT")
print(fraud_df["amount"].sum())

# 4. Average fraud amount
print("\n4. AVERAGE FRAUD AMOUNT")
print(fraud_df["amount"].mean())

# 5. Flagged fraud transactions
print("\n5. FLAGGED FRAUD TRANSACTIONS")
print(fraud_df["isFlaggedFraud"].value_counts())

print("\nFRAUD ANALYSIS COMPLETED!")
