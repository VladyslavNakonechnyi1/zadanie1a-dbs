# amazonbooks_dbt – ELT pipeline (PostgreSQL + dbt)

Dimenzionálny model typu **STAR** (viď `docs/erd_star_schema.png`).
Grain faktovej tabuľky `fact_ratings`: jedno hodnotenie knihy používateľom.

## Vrstvy
- **BRONZE** (`ingestion/`): surové CSV načítané cez `\COPY` (`1_bronze.sql`) alebo `load_bronze.py`; všetko ako TEXT.
- **SILVER** (`models/staging`): čistenie a pretypovanie. `books.csv` je v LATIN1; duplicitný ISBN sa odstraňuje;
  roky vydania 0 a > 2026 -> NULL; hodnoteniam sa generuje `rating_id`.
- **GOLD** (`models/marts`): `dim_user` (SCD Type 2 cez snapshot `snap_users`), `dim_book` (SCD Type 1),
  `dim_date`, `dim_time`, `fact_ratings`.
- **REPORTING** (`models/reporting`): `rpt_ratings_by_month`, `rpt_ratings_by_occupation`, `rpt_ratings_by_age_group`.

## SCD
- `dim_user`: vek, povolanie a vzdelanie sa môžu časom meniť -> **SCD2** (`effective_from`, `effective_to`, `is_current`),
  hodnotenie sa priraďuje k verzii používateľa platnej v čase hodnotenia.
- `dim_book`: zmeny (názov, vydavateľ) sú zriedkavé -> **SCD1** (prepis).

## Spustenie
1. V pgAdmin vytvoriť databázu `amazonbooks`.
2. `python ingestion/load_bronze.py` (alebo `psql ... -f ingestion/1_bronze.sql` z priečinka `ingestion/data`).
3. Profil `amazonbooks_dbt` v `~/.dbt/profiles.yml` (dbname `amazonbooks`).
4. `dbt build` (snapshot, modely a testy).
