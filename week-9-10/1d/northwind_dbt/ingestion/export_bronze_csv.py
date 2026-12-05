"""Vyexportuje bronze tabuľky z databázy Northwind do CSV (oddeľovač ;) do zložky data/.
Spustenie (z priečinka northwind_dbt, s aktívnym .venv):
    python ingestion/export_bronze_csv.py
"""
import getpass
from pathlib import Path
import psycopg2

HOST, PORT, USER = "127.0.0.1", 5432, "postgres"
SOURCE_DB = "Northwind"   # databáza, v ktorej už sú bronze tabuľky

TABLES = {
    "categories":   "categoryid, categoryname, description",
    "customers":    "customerid, customername, contactname, address, city, postalcode, country",
    "employees":    "employeeid, lastname, firstname, birthdate, photo, notes",
    "shippers":     "shipperid, shippername, phone",
    "suppliers":    "supplierid, suppliername, contactname, address, city, postalcode, country, phone",
    "products":     "productid, productname, supplierid, categoryid, unit, price",
    "orders":       "orderid, customerid, employeeid, orderdate, shipperid",
    "orderdetails": "orderdetailid, orderid, productid, quantity",
}

out = Path(__file__).parent / "data"
out.mkdir(exist_ok=True)
conn = psycopg2.connect(host=HOST, port=PORT, user=USER,
                        password=getpass.getpass("Heslo k PostgreSQL: "))
cur = conn.cursor()
for table, cols in TABLES.items():
    with open(out / f"{table}.csv", "w", encoding="utf-8", newline="") as f:
        cur.copy_expert(
            f"COPY (SELECT {cols} FROM bronze.{table} ORDER BY 1) TO STDOUT "
            f"WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';')", f)
    print("exportované:", table)
conn.close()
print("Hotovo.")
