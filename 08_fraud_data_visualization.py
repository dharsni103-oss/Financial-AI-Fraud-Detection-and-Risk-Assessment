import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

print("FRAUD DATA VISUALIZATION")
print("========================")

file_path = r"C:\Users\user\OneDrive\Desktop\Financial_AI_Project\Dataset\PS_20174392719_1491204439457_log.csv"

df = pd.read_csv(file_path, nrows=100000)

# Chart 1: Fraud vs Non-Fraud
fraud_counts = df["isFraud"].value_counts()

plt.figure(figsize=(7, 5))
sns.barplot(x=fraud_counts.index, y=fraud_counts.values)

plt.title("Fraud vs Non-Fraud Transactions")
plt.xlabel("Transaction Status (0 = Non-Fraud, 1 = Fraud)")
plt.ylabel("Number of Transactions")

plt.show()

# Chart 2: Transaction Type
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="type")

plt.title("Transaction Type Distribution")
plt.xlabel("Transaction Type")
plt.ylabel("Count")

plt.show()

print("VISUALIZATION COMPLETED!")
