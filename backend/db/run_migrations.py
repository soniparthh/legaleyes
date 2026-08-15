"""Run schema.sql + rls.sql against Supabase Postgres."""
import os, sys
from pathlib import Path
import psycopg2
from dotenv import load_dotenv

load_dotenv("/app/backend/.env")

PWD = os.environ["SUPABASE_DB_PASSWORD"]
REF = os.environ["SUPABASE_PROJECT_REF"]

# Try direct then pooler
_REGIONS = [
    "us-east-1","us-east-2","us-west-1","us-west-2",
    "ap-south-1","ap-southeast-1","ap-southeast-2","ap-northeast-1","ap-northeast-2",
    "eu-west-1","eu-west-2","eu-west-3","eu-central-1","eu-central-2","eu-north-1",
    "sa-east-1","ca-central-1",
]
CONNS = [dict(host=f"db.{REF}.supabase.co", port=5432, user="postgres", password=PWD, dbname="postgres", sslmode="require")]
for r in _REGIONS:
    CONNS.append(dict(host=f"aws-0-{r}.pooler.supabase.com", port=5432, user=f"postgres.{REF}", password=PWD, dbname="postgres", sslmode="require"))
    CONNS.append(dict(host=f"aws-1-{r}.pooler.supabase.com", port=5432, user=f"postgres.{REF}", password=PWD, dbname="postgres", sslmode="require"))

def connect():
    last = None
    for c in CONNS:
        try:
            print(f"trying {c['host']} ...", flush=True)
            return psycopg2.connect(**c, connect_timeout=8)
        except Exception as e:
            print("  fail:", e, flush=True)
            last = e
    raise last

def run(cur, path):
    sql = Path(path).read_text()
    print(f"executing {path} ({len(sql)} chars)...", flush=True)
    cur.execute(sql)

def main():
    files = sys.argv[1:] or ["/app/backend/db/schema.sql", "/app/backend/db/rls.sql"]
    conn = connect()
    conn.autocommit = True
    cur = conn.cursor()
    for f in files:
        run(cur, f)
    print("DONE")

if __name__ == "__main__":
    main()
