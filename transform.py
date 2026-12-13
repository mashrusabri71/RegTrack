import pandas as pd
from pathlib import Path

DATA_DIR = Path(__file__).resolve().parent / "data"

df = pd.read_csv(DATA_DIR / "assessment_projects.csv")

# Remove unnecessary whitespace
for col in df.select_dtypes(include=["object", "string"]).columns:
    df[col] = df[col].str.strip()
    df[col] = df[col].replace("", pd.NA)

# Convert dates and detect invalid values
for col in ["start_date", "updated_at"]:
    df[col] = pd.to_datetime(
        df[col], format="%Y-%m-%d", errors="coerce"
    )
    print(f"Missing or invalid {col}: {df[col].isna().sum()}")

# Validate project IDs
assert df["project_id"].notna().all()
assert df["project_id"].is_unique

# Validate geographic coordinates
invalid_coordinates = df[
    ~df["latitude"].between(-90, 90)
    | ~df["longitude"].between(-180, 180)
]

print("Invalid coordinates:", len(invalid_coordinates))

# Inspect assessment statuses
print(pd.crosstab(
    df["source_layer"],
    df["project_state_en"]
))

# Inspect maximum text lengths
for col in df.select_dtypes(include=["object", "string"]).columns:
    print(f"{col}: {df[col].str.len().max()}")

# Save transformed dataset
df.to_csv(
    DATA_DIR / "assessment_projects_clean.csv",
    index=False,
    encoding="utf-8-sig"
)

print("Transformation complete!")
print("Total records:", len(df))