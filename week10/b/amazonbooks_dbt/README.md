# AmazonBooks – ELT pipeline (PostgreSQL + dbt)

Bronze (`\COPY`, `ingestion/1_ingestion.sql`) -> Silver (`models/staging`, schema `dbt_silver`) -> Gold (`models/marts`, schema `dbt_gold`) -> Reporting (`models/reporting`).

Spustenie: `run_dbt.bat` (zada sa heslo postgres; vytvori DB `amazonbooks_dbt`, nacita CSV, spusti `dbt build`).

## Model (star schema)
`fact_rating` (rating_id, user_key, isbn, date_id, time_id, rating) + `dim_user`, `dim_book`, `dim_date`, `dim_time`.

## SCD
- `dim_user` – **SCD typ 2** (snapshot `snap_users`, strategia `check` nad `age`, `occupation_id`, `education_id`): zmena povolania/vzdelania/veku je analyticky dolezita (hodnotenia sa maju priradit k profilu pouzivatela v case hodnotenia). Stlpce `valid_from`, `valid_to`, `is_current`.
- `dim_book` – **SCD typ 1**: nazov, autor, vydavatel sa pri oprave len prepisuju, historia nema analyticku hodnotu.

## Cistenie dat
- `books.csv`: 4 riadky mali poskodene kodovanie (cp1252) -> prekodovane na UTF-8 (`ingestion/data/books.csv`).
- Duplicitny ISBN `486404242` odstraneny; rok vydania 0 alebo > 2026 -> NULL; prazdny autor/vydavatel -> `unknown` v gold.
- `rating_id` je generovany (ratings.csv nema primarny kluc).
