"""Load seed CSVs into DuckDB so sqlmesh has source tables to work with."""
import duckdb

db = duckdb.connect("demo/db.duckdb")

db.execute("CREATE SCHEMA IF NOT EXISTS demo")

for table in ["raw_events", "raw_documents", "raw_entities"]:
    db.execute(f"""
        CREATE OR REPLACE TABLE demo.{table} AS
        SELECT * FROM read_csv_auto('demo/seeds/{table}.csv')
    """)
    count = db.execute(f"SELECT COUNT(*) FROM demo.{table}").fetchone()[0]
    print(f"Loaded {table}: {count} rows")

db.close()
