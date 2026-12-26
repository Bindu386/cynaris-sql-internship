import pandas as pd

# Week 1 Day 5: Python Pandas

# 1. Create sample dataset
data = {
    "Name": ["Bindu", "Rahul", "Priya", "Anil", "Sneha", "Kiran"],
    "Region": ["South", "North", "South", "East", "West", "North"],
    "Category": ["Laptop", "Mobile", "Laptop", "Tablet", "Mobile", "Tablet"],
    "Sales": [50000, 25000, 45000, 35000, 30000, 20000],
    "Quantity": [2, 3, 1, 4, 2, 5]
}

# 2. Create DataFrame
df = pd.DataFrame(data)

# 3. Export sample data to CSV
df.to_csv("sales.csv", index=False)

# 4. Load CSV into Pandas DataFrame
df = pd.read_csv("sales.csv")

print("\n--- DATASET LOADED SUCCESSFULLY ---")
print(df)

# 5. Display first five rows
print("\n--- FIRST FIVE ROWS ---")
print(df.head())

# 6. Display dataset information
print("\n--- DATASET INFORMATION ---")
df.info()

# 7. Display statistical summary
print("\n--- STATISTICAL SUMMARY ---")
print(df.describe())

# 8. Display value counts
print("\n--- REGION VALUE COUNTS ---")
print(df["Region"].value_counts())

# 9. Select specific columns
print("\n--- SELECTED COLUMNS ---")
print(df[["Name", "Region", "Sales"]])

# 10. Filter rows
print("\n--- SALES GREATER THAN 30000 ---")
filtered_data = df[df["Sales"] > 30000]
print(filtered_data)

# 11. Handle missing values
print("\n--- MISSING VALUES BEFORE CLEANING ---")
print(df.isnull().sum())

# Fill missing numerical values with median
for column in df.select_dtypes(include="number").columns:
    df[column] = df[column].fillna(df[column].median())

# Fill missing categorical values with mode
for column in df.select_dtypes(include="object").columns:
    if df[column].isnull().any():
        df[column] = df[column].fillna(df[column].mode()[0])

print("\n--- MISSING VALUES AFTER CLEANING ---")
print(df.isnull().sum())

# 12. Group by Region and calculate total sales
print("\n--- TOTAL SALES BY REGION ---")
region_sales = df.groupby("Region")["Sales"].sum()
print(region_sales)

# 13. Perform aggregation
print("\n--- CATEGORY-WISE SALES AGGREGATION ---")
category_sales = df.groupby("Category")["Sales"].agg(
    ["sum", "mean", "max", "min", "count"]
)
print(category_sales)

# 14. Export cleaned dataset
df.to_csv("cleaned_sales.csv", index=False)

print("\n--- CLEANED DATA EXPORTED SUCCESSFULLY ---")

print("\nWEEK 1 DAY 5 COMPLETED SUCCESSFULLY!")