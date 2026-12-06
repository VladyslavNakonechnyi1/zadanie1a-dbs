"""Vytvorí schému bronze a načíta CSV zo zložky data/ (to isté ako 1_bronze.sql, ale bez psql).
Spustenie (z priečinka amazonbooks_dbt, s aktívnym .venv):
    python ingestion/load_bronze.py
"""
import getpass
from pathlib import Path
import psycopg2

HOST, PORT, USER = "localhost", 5432, "postgres"
DBNAME = "amazonbooks"     # databáza vytvorená v pgAdmin

TABLES = {  # tabuľka: (súbor, kódovanie súboru)
    "occupations":      ("occupations.csv", "utf-8"),
    "education_levels": ("education_levels.csv", "utf-8"),
    "users":            ("users.csv", "utf-8"),
    "books":            ("books.csv", "latin-1"),   # books.csv nie je UTF-8
    "ratings":          ("ratings.csv", "utf-8"),
}

here = Path(__file__).parent
ddl = (here / "1_bronze.sql").read_text(encoding="utf-8")
ddl = "\n".join(l for l in ddl.splitlines() if not l.startswith("\\"))   # bez psql príkazov
ddl = ddl.split("TRUNCATE")[0] + "TRUNCATE" + ddl.split("TRUNCATE")[1].split(";")[0] + ";"

conn = psycopg2.connect(host=HOST, port=PORT, user=USER,
                        password=getpass.getpass("Heslo k PostgreSQL: "), dbname=DBNAME)
cur = conn.cursor()
cur.execute(ddl)
for table, (fname, enc) in TABLES.items():
    with open(here / "data" / fname, encoding=enc, newline="") as f:
        cur.copy_expert(f"COPY bronze.{table} FROM STDIN WITH (FORMAT CSV, HEADER TRUE)", f)
    cur.execute(f"SELECT COUNT(*) FROM bronze.{table}")
    print(f"{table:17} {cur.fetchone()[0]} riadkov")
conn.commit()
conn.close()
print("Hotovo.")
