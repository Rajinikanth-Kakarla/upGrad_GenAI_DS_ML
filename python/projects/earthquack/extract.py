
import requests

# USGS Earthquake API endpoint
url = "https://earthquake.usgs.gov/fdsnws/event/1/query"

# Define the three monthly date ranges
month_ranges = [
    ("January", "2026-01-01", "2026-02-01"),
    ("February", "2026-02-01", "2026-03-01"),
    ("March", "2026-03-01", "2026-04-01")
]

# Store all earthquake records here
all_features = []

# Fetch data month by month
for month, start_date, end_date in month_ranges:

    print(f"\nFetching {month} 2026 data...")

    params = {
        "format": "geojson",
        "starttime": start_date,
        "endtime": end_date
    }

    response = requests.get(
        url,
        params=params,
        timeout=60
    )

    # Stop if the API request fails
    response.raise_for_status()

    # Convert the response into a Python dictionary
    data = response.json()

    # Extract earthquake records
    features = data["features"]

    # Add this month's records to the combined list
    all_features.extend(features)

    print(f"{month} records: {len(features)}")

# Final extraction summary
print("\nExtraction completed.")
print("Total earthquake records:", len(all_features))

# Display one record to inspect the structure
if all_features:
    print("\nSample earthquake record:")
    print(all_features[0])


import json

# Save the extracted earthquake records
with open("earthquakes_raw.json", "w", encoding="utf-8") as file:
    json.dump(all_features, file, indent=2)

print("Raw data saved to earthquakes_raw.json")
