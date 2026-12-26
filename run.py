import sqlite3,re,argparse
from pathlib import Path
ROOT=Path(__file__).resolve().parent
def database():
    con=sqlite3.connect(":memory:")
    con.executescript((ROOT/"schema.sql").read_text())
    con.executescript((ROOT/"seed.sql").read_text())
    return con
def exercises():
    text=(ROOT/"solutions.sql").read_text()
    parts=re.split(r"(?m)^-- (\d+): (.+)\n",text)
    return {int(parts[i]):(parts[i+1],parts[i+2].strip()) for i in range(1,len(parts),3)}
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument("exercise",type=int,nargs="?")
    args=parser.parse_args()
    items=exercises()
    if args.exercise is not None and args.exercise not in items: parser.error("Choose 1–20")
    con=database()
    try:
        for number,(title,sql) in items.items():
            if args.exercise is not None and number!=args.exercise:continue
            print(f"\n{number:02}: {title}")
            for row in con.execute(sql):print(row)
    finally:con.close()
if __name__=="__main__": main()
