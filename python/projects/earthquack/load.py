
import getpass
import pandas as pd
import mysql.connector

# 1. Load the cleaned CSV
csv_file = "dataset/earthquakes_q1_2026_clean.csv"
df = pd.read_csv(csv_file)

# 2. Select columns that exist in the MySQL table
columns = [
    "event_id",
    "magnitude",
    "place",
    "time_utc",
    "updated_utc",
    "felt",
    "cdi",
    "mmi",
    "alert",
    "status",
    "tsunami",
    "significance",
    "network",
    "num_stations",
    "distance_deg",
    "rms",
    "azimuthal_gap",
    "magnitude_type",
    "event_type",
    "longitude",
    "latitude",
    "depth_km",
    "magnitude_category"
]

# Ensure all required CSV columns exist
missing_columns = set(columns) - set(df.columns)
if missing_columns:
    raise ValueError(f"Missing CSV columns: {sorted(missing_columns)}")

df = df[columns].copy()

# 3. Convert timestamps to UTC, then remove timezone information.
# MySQL DATETIME stores timezone-naive values.
for column in ["time_utc", "updated_utc"]:
    df[column] = (
        pd.to_datetime(df[column], utc=True, errors="coerce")
        .dt.tz_localize(None)
    )

# 4. Convert pandas missing values to Python None.
# This allows MySQL to store SQL NULL where appropriate.
df = df.astype(object).where(pd.notna(df), None)

# Convert NumPy scalar values to native Python values
rows = [
    tuple(value.item() if hasattr(value, "item") else value
          for value in row)
    for row in df.itertuples(index=False, name=None)
]

# 5. Connect to MySQL
username = input("MySQL username: ")
password = getpass.getpass("MySQL password: ")

connection = None
cursor = None

try:
    connection = mysql.connector.connect(
        host="localhost",
        user=username,
        password=password,
        database="earthquake_db"
    )

    cursor = connection.cursor()

    # INSERT IGNORE makes reruns skip rows whose primary key already exists.
    placeholders = ", ".join(["%s"] * len(columns))
    column_names = ", ".join(f"`{column}`" for column in columns)

    sql = f"""
        INSERT IGNORE INTO earthquakes ({column_names})
        VALUES ({placeholders})
    """

    # 6. Insert records in batches
    batch_size = 1000

    for start in range(0, len(rows), batch_size):
        batch = rows[start:start + batch_size]
        cursor.executemany(sql, batch)

    connection.commit()

    print("\nCSV rows:", len(df))
    print("Rows inserted or already present:", len(rows))
    print("Rows affected by this execution:", cursor.rowcount)
    print("Data loading completed.")

except Exception:
    if connection and connection.is_connected():
        connection.rollback()
    raise

finally:
    if cursor is not None:
        cursor.close()

    if connection is not None and connection.is_connected():
        connection.close()
