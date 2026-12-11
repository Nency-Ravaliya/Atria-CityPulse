"""
Tiny SQL runner for when the sqlite3 command is not installed.
Uses Python's built-in sqlite3 module (nothing to pip install).

Usage (from inside the SQL folder):
    python run_sql.py            # opens citypulse.db (creates it from citypulse.sql if missing)
    python run_sql.py --reset    # rebuilds citypulse.db from citypulse.sql

Type a query ending with ;  and press Enter. Type .quit to exit.
"""
import os
import sqlite3
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DB = os.path.join(HERE, "citypulse.db")
SEED = os.path.join(HERE, "citypulse.sql")


def build():
    if os.path.exists(DB):
        os.remove(DB)
    con = sqlite3.connect(DB)
    with open(SEED, encoding="utf-8") as f:
        con.executescript(f.read())
    con.commit()
    con.close()
    print("Created citypulse.db from citypulse.sql")


def show(cur):
    if cur.description is None:  # INSERT / UPDATE / CREATE ...
        print(f"OK ({cur.rowcount if cur.rowcount >= 0 else 0} rows affected)")
        return
    headers = [d[0] for d in cur.description]
    rows = [["NULL" if v is None else str(v) for v in r] for r in cur.fetchall()]
    widths = [max([len(h)] + [len(r[i]) for r in rows]) for i, h in enumerate(headers)]
    line = lambda vals: " | ".join(v.ljust(w) for v, w in zip(vals, widths))
    print(line(headers))
    print("-+-".join("-" * w for w in widths))
    for r in rows:
        print(line(r))
    print(f"({len(rows)} rows)")


def dot_command(con, cmd):
    """Support the sqlite3 dot-commands used in the lessons."""
    parts = cmd.split()
    if parts[0] == ".tables":
        names = [r[0] for r in con.execute(
            "SELECT name FROM sqlite_master WHERE type = 'table' "
            "AND name NOT LIKE 'sqlite_%' ORDER BY name")]
        print("  ".join(names))
    elif parts[0] == ".schema":
        sql = "SELECT sql FROM sqlite_master WHERE sql IS NOT NULL"
        args = ()
        if len(parts) > 1:
            sql += " AND tbl_name = ?"
            args = (parts[1],)
        for (ddl,) in con.execute(sql, args):
            print(ddl + ";")
    elif parts[0] in (".headers", ".mode"):
        print("(not needed here: results always show headers in columns)")
    else:
        print("Supported here: .tables  .schema [table]  .quit")


def main():
    if "--reset" in sys.argv or not os.path.exists(DB):
        build()
    con = sqlite3.connect(DB)
    con.execute("PRAGMA foreign_keys = ON")
    print(f"SQLite {sqlite3.sqlite_version} | end queries with ;  | .quit to exit")
    buf = ""
    while True:
        try:
            line = input("sql> " if not buf else "...> ")
        except EOFError:
            break
        cmd = line.strip()
        if not buf and cmd.startswith("."):
            if cmd in (".quit", ".exit"):
                break
            dot_command(con, cmd)
            continue
        buf += line + "\n"
        if sqlite3.complete_statement(buf):
            try:
                cur = con.execute(buf)
                show(cur)
                con.commit()
            except sqlite3.Error as e:
                print("Error:", e)
            buf = ""
    con.close()


if __name__ == "__main__":
    main()
