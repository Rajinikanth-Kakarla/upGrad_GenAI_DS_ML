
import pandas as pd

# Temporary example to understand DataFrames.
# We will replace this sample with actual API data next.

sample_data = [
    {
        "event_id": "usgs001",
        "magnitude": 2.5,
        "place": "Example location A",
        "latitude": 17.5,
        "longitude": 78.4
    },
    {
        "event_id": "usgs002",
        "magnitude": 4.2,
        "place": "Example location B",
        "latitude": 35.6,
        "longitude": -117.8
    }
]

df = pd.DataFrame(sample_data)

print("Earthquake DataFrame:")
print(df)

print("\nDataFrame shape:")
print(df.shape)

print("\nColumn names:")
print(df.columns.tolist())
