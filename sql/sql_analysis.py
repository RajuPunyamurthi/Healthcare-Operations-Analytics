
from pathlib import Path
import re

# ============================================================
# HEALTHCARE OPERATIONS ANALYTICS
# SQL FILE INSPECTION AND VALIDATION
# ============================================================

# 1. PROJECT PATHS
PROJECT_DIR = Path(__file__).resolve().parent.parent

SQL_FILE = (
    PROJECT_DIR
    / "sql"
    / "02_healthcare_sql_insights.sql"
)

# 2. CHECK SQL FILE
if not SQL_FILE.exists():
    raise FileNotFoundError(
        f"SQL file not found: {SQL_FILE}"
    )

# 3. READ SQL FILE
sql_code = SQL_FILE.read_text(encoding="utf-8")
lines = sql_code.splitlines()

print("=" * 65)
print("HEALTHCARE SQL PROJECT - FILE INSPECTION")
print("=" * 65)

print(f"\nSQL File: {SQL_FILE}")
print(f"Total Lines: {len(lines)}")

# ============================================================
# 4. LINE STATISTICS
# ============================================================

blank_lines = sum(
    1 for line in lines if not line.strip()
)

comment_lines = sum(
    1 for line in lines
    if line.strip().startswith("--")
)

code_lines = len(lines) - blank_lines - comment_lines

print("\nLINE STATISTICS")
print("-" * 40)

print(f"Total lines: {len(lines)}")
print(f"Blank lines: {blank_lines}")
print(f"Comment lines: {comment_lines}")
print(f"SQL code lines: {code_lines}")

# ============================================================
# 5. DISPLAY MAIN SQL SECTIONS
# ============================================================

print("\nMAIN SQL SECTIONS")
print("-" * 40)

section_pattern = re.compile(
    r"^\s*--\s*(?:SECTION\s+\d+|\d+\.\s+[A-Z])",
    re.IGNORECASE
)

for line in lines:
    if section_pattern.match(line):
        print(line.strip())

# ============================================================
# 6. AGE-GROUP VALIDATION
# ============================================================

print("\nAGE-GROUP VALIDATION")
print("-" * 40)

old_age_condition = "WHEN age >= 65 THEN '65+'"
new_age_condition = "WHEN age BETWEEN 65 AND 120 THEN '65+'"

print(
    "Updated age conditions:",
    sql_code.count(new_age_condition)
)

print(
    "Old age conditions:",
    sql_code.count(old_age_condition)
)

print("\nAge-group condition locations:")

for i, line in enumerate(lines):
    if "WHEN age" in line and (
        "65" in line or "120" in line
    ):
        print(f"Line {i + 1}: {line.strip()}")

# ============================================================
# 7. DEMOGRAPHIC GROUPING CHECKS
# ============================================================

print("\nDEMOGRAPHIC GROUPING")
print("-" * 40)

checks = {
    "Gender grouping": "GROUP BY gender",
    "Blood type grouping": "GROUP BY blood_type",
    "Age grouping": "AS age_group",
}

for name, pattern in checks.items():
    print(f"{name}: {sql_code.count(pattern)} occurrence(s)")

# ============================================================
# 8. INDEX VALIDATION
# ============================================================

print("\nINDEX CREATION")
print("-" * 40)

index_pattern = re.compile(
    r"CREATE\s+INDEX\s+(\w+)",
    re.IGNORECASE
)

indexes = index_pattern.findall(sql_code)

print(f"Total CREATE INDEX statements: {len(indexes)}")

for index_name in indexes:
    print(f"- {index_name}")

# ============================================================
# 9. POWER BI VIEW VALIDATION
# ============================================================

print("\nPOWER BI VIEWS")
print("-" * 40)

views = [
    "vw_condition_summary",
    "vw_monthly_trends",
    "vw_provider_revenue"
]

for view in views:
    create_pattern = re.compile(
        rf"CREATE\s+OR\s+REPLACE\s+VIEW\s+{re.escape(view)}\b",
        re.IGNORECASE
    )

    print(
        f"{view}: "
        f"{len(create_pattern.findall(sql_code))} creation statement(s)"
    )

# ============================================================
# 10. SECTION ORDER VALIDATION
# ============================================================

print("\nSECTION ORDER")
print("-" * 40)

summary_marker = (
    "-- 12. EXECUTIVE SUMMARY: TOP 5 BUSINESS QUESTIONS"
)

final_marker = (
    "-- SECTION 13: FINAL VERIFICATION"
)

if summary_marker in sql_code and final_marker in sql_code:

    summary_position = sql_code.index(summary_marker)
    final_position = sql_code.index(final_marker)

    if summary_position < final_position:
        print("Executive Summary before Final Verification: PASS")
    else:
        print("Executive Summary before Final Verification: FAIL")

else:
    print("Required section heading missing.")

# ============================================================
# 11. VERIFICATION QUERY LOCATIONS
# ============================================================

print("\nVIEW VERIFICATION LOCATIONS")
print("-" * 40)

for i, line in enumerate(lines):
    if re.search(
        r"\bFROM\s+(vw_condition_summary|vw_monthly_trends|vw_provider_revenue)\b",
        line,
        re.IGNORECASE
    ):
        print(f"Line {i + 1}: {line.strip()}")

# ============================================================
# 12. EXECUTIVE SUMMARY CHECK
# ============================================================

print("\nEXECUTIVE SUMMARY")
print("-" * 40)

if "EXECUTIVE SUMMARY" in sql_code.upper():
    print("Executive Summary: Present")
else:
    print("Executive Summary: Missing")

business_questions = [
    "Admission demand:",
    "Financial performance:",
    "Patient flow:",
    "Operational efficiency:",
    "Clinical and cost monitoring:"
]

for question in business_questions:
    status = "Present" if question in sql_code else "Missing"
    print(f"{question} {status}")

# ============================================================
# 13. FINAL REVIEW SUMMARY
# ============================================================

print("\nFINAL REVIEW SUMMARY")
print("=" * 65)

review_checks = {
    "SQL file exists": SQL_FILE.exists(),
    "Three age conditions updated": (
        sql_code.count(new_age_condition) == 3
    ),
    "No old age conditions": (
        sql_code.count(old_age_condition) == 0
    ),
    "Four index statements present": (
        len(indexes) == 4
    ),
    "Three Power BI views present": all(
        len(re.findall(
            rf"CREATE\s+OR\s+REPLACE\s+VIEW\s+{re.escape(view)}\b",
            sql_code,
            re.IGNORECASE
        )) == 1
        for view in views
    ),
    "Executive Summary before Final Verification": (
        summary_marker in sql_code
        and final_marker in sql_code
        and sql_code.index(summary_marker)
        < sql_code.index(final_marker)
    )
}

for name, passed in review_checks.items():
    result = "PASS" if passed else "CHECK"
    print(f"{name}: {result}")

print("=" * 65)
print("SQL INSPECTION COMPLETED")
print("=" * 65)
