# Task 01 - Clean Sales Tables (Power BI Internship)

Practical data cleaning and auditing project for sales tables in **Power Query (Power BI Desktop)**, completed as part of the simulated Swynex Technologies internship program (Curriculum V2 / Task 01).

## Context & Scope
- **Practice dataset:** `raw/practice-data.csv` (160 records, 7 fields: `sale_id`, `date`, `region`, `product`, `units`, `price`, `cost`).
- **Dictionary & template:** `raw/data-dictionary.csv` and `raw/validation-template.csv`.
- **Data nature:** fictional/synthetic case run in a local environment; no credentials, PII, or production system connections.

## Query Architecture (Power Query)
1. **`stg_sales`**: staging query referencing the original CSV. Applies explicit column typing (`sale_id` as text, `date` as date, `region`/`product` as text, `units`/`price`/`cost` per the data dictionary) **without** silently removing errors or replacing nulls with `0`. Load to the model is disabled to keep data lineage clean.
2. **`audit_duplicate_sale_id`**: references `stg_sales`, groups by `sale_id` (`dup_count`), and filters `dup_count > 1`. In `practice-data.csv`, the result was **0 rows** (no duplicates in the source file).
3. **`sales_clean`**: clean query derived from `stg_sales`, ready for analytical consumption and full traceability.

## Repository Structure
```text
task-01-clean-sales/
├── raw/
│   ├── practice-data.csv
│   ├── data-dictionary.csv
│   └── validation-template.csv
├── working/
│   ├── task01-clean-sales.pbix
│   ├── m-scripts/
│   │   ├── stg_sales.pq
│   │   ├── audit_duplicate_sale_id.pq
│   │   └── sales_clean.pq
│   └── test_cases/
│       ├── test_missing_value.csv
│       └── test_duplicate_sale_id.csv
├── evidence/
│   ├── 01_normal_case_profile.png
│   ├── 01_audit_duplicates_zero_rows.png
│   ├── 02_missing_value_case_evidence_mcode.png
│   ├── 02_missing_value_case_evidence_null_value.png
│   └── 03_duplicate_violation_case.png
├── validation-template.csv
└── README.md
```

## Validation & Evidence

Test results are recorded in `validation-template.csv` (`test_id`, `test_case`, `expected`, `observed`, `pass_fail`, `evidence`) with supporting screenshots saved under `evidence/`:

| Test ID | Test Case | Expected Result | Evidence File(s) |
| :--- | :--- | :--- | :--- |
| `T01` | Normal input | All 7 fields keep explicit types, 160 valid rows remain in `sales_clean`, and `audit_duplicate_sale_id` returns 0 rows | `evidence/01_normal_case_profile.png`, `evidence/01_audit_duplicates_zero_rows.png` |
| `T02` | Missing or empty input | Blank/null values remain visible without silent replacement by `0` or fabricated dates | `evidence/02_missing_value_case_evidence_mcode.png`, `02_missing_value_case_evidence_null_value.png` |
| `T03` | Constraint violation | Duplicate `sale_id` (or constraint breach) is surfaced by `audit_duplicate_sale_id` (`dup_count > 1`) | `evidence/03_duplicate_violation_case.png` |

- **Original vs. working files:** `raw/practice-data.csv`, `raw/data-dictionary.csv`, and `raw/validation-template.csv` remain untouched; working outputs live in `working/task01-clean-sales.pbix` and `working/m-scripts/`.
- **Audit confirmation:** On the baseline 160-row dataset, `audit_duplicate_sale_id` returned 0 duplicate IDs.

## Assumptions & Limitations

- **Input schema & units:** Field names (`sale_id`, `date`, `region`, `product`, `units`, `price`, `cost`) and units are governed by `raw/data-dictionary.csv`; re-verify before applying to another feed.
- **No silent imputation:** Missing values and errors are not silently replaced with `0` or dropped in `stg_sales` so source anomalies remain auditable.
- **Synthetic test inputs:** Files in `working/test_cases/` are clearly labeled synthetic fixtures used strictly to validate `T02` and `T03`.
- **Environment scope:** Fictional practice data only; local/sandbox execution with no credentials, PII, or production connections.
- **Duplicate resolution policy:** Exact duplicates vs. ID collisions with conflicting attributes were not encountered in the baseline file and must be reviewed case by case if they appear in future batches.

## How to Reproduce

1. Clone the repository and keep `raw/` unmodified.
2. Open `working/task01-clean-sales.pbix` in **Power BI Desktop** (or inspect the M scripts in `working/m-scripts/`: `stg_sales.pq`, `audit_duplicate_sale_id.pq`, and `sales_clean.pq`).
3. Confirm the source query points to `raw/practice-data.csv` (160 records, 7 fields).
4. Select **Transform data** to open **Power Query Editor**, then enable **Column quality**, **Column distribution**, and **Column profile** under **View**.
5. Verify that `stg_sales` has load disabled and explicit column types, `audit_duplicate_sale_id` filters `dup_count > 1`, and `sales_clean` reflects the clean output.
6. To re-run `T02` and `T03` without altering `raw/`, point temporary test queries at the synthetic CSVs in `working/test_cases/`, confirm expected vs. observed results, and compare against `validation-template.csv`.
