import pandas as pd
import matplotlib.pyplot as plt

# Load the SCAL 256 CSV file
file_path = "path_to/scal_256.csv"  # Replace with the actual file path
df = pd.read_csv(file_path)

# Function to clean column names
def clean_column_names(df):
    df.columns = [col.split('"')[0].strip() for col in df.columns]
    return df

df = clean_column_names(df)

# Identify correct columns for Duration and ID
duration_col = [col for col in df.columns if "Duration" in col][0]
id_col = "ID"  # Assuming ID is correctly labeled

# Map ID to Input Size (2^5 to 2^14)
df["Input Size"] = 2 ** (5 + df[id_col])

# Sort for proper plotting
df = df.sort_values(by="Input Size")

# Plot Input Size vs. Duration
plt.figure(figsize=(10, 5))
plt.plot(df["Input Size"], df[duration_col], marker='o', linestyle='-')
plt.xscale("log", base=2)  # Logarithmic scale (base 2) for Input Size
plt.xlabel("Input Size (log2 scale)")
plt.ylabel("Duration (ms)")
plt.title("SCAL 256: Input Size vs. Duration")
plt.grid(True)
plt.show()
