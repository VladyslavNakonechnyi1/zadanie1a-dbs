"""Načíta CSV zo zložky data/ do schémy bronze v PostgreSQL.
Spustenie (z priečinka movielens_dbt, s aktívnym .venv):
    python ingestion/load_bronze.py
"""
import getpass
from pathlib import Path
import psycopg2

HOST, PORT, USER = "localhost", 5432, "postgres"
DBNAME = "movielens"          # databáza, ktorú si vytvoril v pgAdmin

here = Path(__file__).parent
password = getpass.getpass("Heslo k PostgreSQL: ")
conn = psycopg2.connect(host=HOST, port=PORT, user=USER, password=password, dbname=DBNAME)
cur = conn.cursor()
cur.execute((here / "1ml_ingestion.sql").read_text(encoding="utf-8"))

for table in ["ratings", "users", "movies", "occupations", "age_group", "genres", "genres_movies"]:
    path = here / "data" / f"{table}.csv"
    if not path.exists():
        raise SystemExit(f"Chýba súbor: {path}")
    with open(path, encoding="utf-8") as f:
        cur.copy_expert(f"COPY bronze.{table} FROM STDIN WITH (FORMAT CSV, HEADER TRUE)", f)
    cur.execute(f"SELECT COUNT(*) FROM bronze.{table}")
    print(f"{table:15} {cur.fetchone()[0]} riadkov")

conn.commit()
conn.close()
print("Hotovo.")
