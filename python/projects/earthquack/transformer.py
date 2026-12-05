
import json
import pandas as pd

# 1. Load actual earthquake records
with open("dataset/earthquakes_raw.json", "r", encoding="utf-8") as file:
    all_features = json.load(file)


# 2. Flatten each earthquake record
def flatten_earthquake(feature):
    properties = feature.get("properties") or {}
    geometry = feature.get("geometry") or {}
    coordinates = geometry.get("coordinates") or []

    return {
        "event_id": feature.get("id"),
        "magnitude": properties.get("mag"),
        "place": properties.get("place"),
        "time_epoch_ms": properties.get("time"),
        "updated_epoch_ms": properties.get("updated"),
        "felt": properties.get("felt"),
        "cdi": properties.get("cdi"),
        "mmi": properties.get("mmi"),
        "alert": properties.get("alert"),
        "status": properties.get("status"),
        "tsunami": properties.get("tsunami"),
        "significance": properties.get("sig"),
        "network": properties.get("net"),
        "num_stations": properties.get("nst"),
        "distance_deg": properties.get("dmin"),
        "rms": properties.get("rms"),
        "azimuthal_gap": properties.get("gap"),
        "magnitude_type": properties.get("magType"),
        "event_type": properties.get("type"),
        "longitude": coordinates[0] if len(coordinates) > 0 else None,
        "latitude": coordinates[1] if len(coordinates) > 1 else None,
        "depth_km": coordinates[2] if len(coordinates) > 2 else None
    }


records = [flatten_earthquake(feature) for feature in all_features]
df = pd.DataFrame(records)

print("Extracted records:", len(df))


# 3. Convert epoch milliseconds to UTC timestamps
df["time_utc"] = pd.to_datetime(
    df["time_epoch_ms"], unit="ms", utc=True, errors="coerce"
)

df["updated_utc"] = pd.to_datetime(
    df["updated_epoch_ms"], unit="ms", utc=True, errors="coerce"
)


# 4. Convert numeric columns safely
numeric_columns = [
    "magnitude", "felt", "cdi", "mmi", "tsunami",
    "significance", "num_stations", "distance_deg",
    "rms", "azimuthal_gap", "longitude", "latitude", "depth_km"
]

for column in numeric_columns:
    df[column] = pd.to_numeric(df[column], errors="coerce")


# 5. Fill missing values as specified in the assignment
zero_columns = [
    "magnitude", "felt", "cdi", "mmi", "num_stations",
    "distance_deg", "azimuthal_gap", "rms"
]

df[zero_columns] = df[zero_columns].fillna(0.0)
df["alert"] = df["alert"].fillna("none")


# 6. Correct data types
for column in ["magnitude", "longitude", "latitude", "depth_km"]:
    df[column] = df[column].astype(float)

df["tsunami"] = df["tsunami"].fillna(0).astype(int)
df["significance"] = df["significance"].astype("Int64")
df["num_stations"] = df["num_stations"].astype("Int64")


# 7. Create magnitude categories
bins = [-float("inf"), 2.0, 4.0, 5.0, 6.0, 7.0, float("inf")]
labels = ["Micro", "Minor", "Light", "Moderate", "Strong", "Major"]

df["magnitude_category"] = pd.cut(
    df["magnitude"],
    bins=bins,
    labels=labels,
    right=False
)


# 8. Remove duplicate or missing event IDs
before = len(df)

df = df.dropna(subset=["event_id"])
df = df.drop_duplicates(subset=["event_id"], keep="first").copy()

print("Duplicate or invalid-ID rows removed:", before - len(df))


# 9. Save the intermediate flattened data
df.to_csv("earthquakes_flat.csv", index=False)

# 10. Save the final cleaned CSV
df.to_csv("earthquakes_q1_2026_clean.csv", index=False)

# 11. Validate the results
print("\n--- Cleaning Summary ---")
print("Final records:", len(df))
print("Total columns:", len(df.columns))

print("\nMagnitude categories:")
print(df["magnitude_category"].value_counts().sort_index())

print("\nMissing values in required columns:")
print(df[
    ["event_id", "magnitude", "alert", "tsunami",
     "time_utc", "updated_utc", "magnitude_category"]
].isnull().sum())

print("\nDuplicate event IDs:", df["event_id"].duplicated().sum())

print("\nSaved earthquakes_flat.csv")
print("Saved earthquakes_q1_2026_clean.csv")
