import requests
import json
import csv
from pathlib import Path

BASE_URL = (
    "https://maps-cartes.services.geo.ca/"
    "server_serveur/rest/services/IAAC/"
    "assessment_inventory_en/MapServer"
)

LAYERS = {
    0: "completed",
    1: "in_progress",
    2: "terminated"
}

DATA_DIR = Path(__file__).resolve().parent / "data"
RAW_DIR = DATA_DIR / "raw"

RAW_DIR.mkdir(parents=True, exist_ok=True)

PAGE_SIZE = 500


def query_api(layer_id, params):
    response = requests.get(
        f"{BASE_URL}/{layer_id}/query",
        params=params,
        timeout=120
    )

    response.raise_for_status()
    data = response.json()

    if "error" in data:
        raise RuntimeError(data["error"])

    return data


def extract_layer(layer_id, layer_name):
    records = []
    raw_pages = []
    seen_ids = set()
    offset = 0

    print(f"\nExtracting {layer_name}...")

    expected_count = query_api(layer_id, {
        "where": "1=1",
        "returnCountOnly": "true",
        "f": "json"
    })["count"]

    while True:
        params = {
            "where": "1=1",
            "outFields": "*",
            "returnGeometry": "false",
            "resultOffset": offset,
            "resultRecordCount": PAGE_SIZE,
            "orderByFields": "OBJECTID ASC",
            "f": "json"
        }

        data = query_api(layer_id, params)
        features = data["features"]
        raw_pages.append(data)

        if not features:
            break

        for feature in features:
            record = feature["attributes"].copy()
            object_id = record["OBJECTID"]

            if object_id in seen_ids:
                raise RuntimeError(
                    f"Duplicate OBJECTID: {object_id}"
                )

            seen_ids.add(object_id)
            record["source_layer"] = layer_name
            records.append(record)

        offset += len(features)

        print(f"Retrieved {len(records)} records")

        if not data.get("exceededTransferLimit", False):
            break

    if len(records) != expected_count:
        raise RuntimeError(
            f"Expected {expected_count} records, "
            f"received {len(records)}"
        )

    output_file = RAW_DIR / f"{layer_name}.json"

    with output_file.open("w", encoding="utf-8") as file:
        json.dump(raw_pages, file, indent=2, ensure_ascii=False)

    print(f"Finished {layer_name}: {len(records)} records")

    return records


def main():
    all_records = []

    for layer_id, layer_name in LAYERS.items():
        records = extract_layer(layer_id, layer_name)
        all_records.extend(records)

    if all_records:
        fieldnames = list(dict.fromkeys(
            key for record in all_records for key in record
        ))

        csv_path = DATA_DIR / "assessment_projects.csv"

        with csv_path.open(
            "w", newline="", encoding="utf-8-sig"
        ) as file:
            writer = csv.DictWriter(file, fieldnames=fieldnames)
            writer.writeheader()
            writer.writerows(all_records)

    print("\nExtraction complete!")
    print(f"Total records: {len(all_records)}")


if __name__ == "__main__":
    main()