"""Create a privacy-conscious, validated working dataset.

Run from the repository root:
    python src/prepare_data.py

The original source CSV is expected at data/raw/healthcare_dataset.csv.
This script never overwrites the source file.
"""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "data" / "raw" / "healthcare_dataset.csv"
OUTPUT = ROOT / "data" / "processed" / "healthcare_cleaning_review.csv"

DATE_COLUMNS = ["Date of Admission", "Discharge Date"]

def main():
    if not SOURCE.exists():
        raise FileNotFoundError(
            f"Place your original source file at: {SOURCE}"
        )

    df = pd.read_csv(SOURCE)
    print("Original shape:", df.shape)

    # Detect and remove exact duplicate source records BEFORE adding generated IDs.
    duplicate_count = int(df.duplicated().sum())
    print("Exact duplicate source rows:", duplicate_count)
    df = df.drop_duplicates().copy()

    # Remove direct patient name identifier.
    if "Name" in df.columns:
        df = df.drop(columns=["Name"])

    # Add row-level IDs after duplicate removal.
    df.insert(0, "Patient_ID", [f"PAT{i:05d}" for i in range(1, len(df) + 1)])

    # Parse dates and derive length of stay.
    for col in DATE_COLUMNS:
        df[col] = pd.to_datetime(df[col], errors="coerce")

    df["Length_of_Stay_Days"] = (
        df["Discharge Date"] - df["Date of Admission"]
    ).dt.days

    # Keep questionable values visible for review; do not silently delete them.
    df["Billing_Quality_Flag"] = "Review"
    df.loc[df["Billing Amount"] >= 0, "Billing_Quality_Flag"] = "Non-negative"
    df.loc[df["Billing Amount"] < 0, "Billing_Quality_Flag"] = "Negative billing"

    print("Missing values by column:\\n", df.isna().sum())
    print("Negative billing rows:", (df["Billing Amount"] < 0).sum())
    print("Invalid/negative stay rows:", (df["Length_of_Stay_Days"] < 0).sum())

    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    df.to_csv(OUTPUT, index=False)
    print("Saved review dataset to:", OUTPUT)

if __name__ == "__main__":
    main()
