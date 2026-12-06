#!/usr/bin/env python3
"""Read SQL and predict its output, before you start writing it.

  python3 read.py        list the reading examples
  python3 read.py 5      show example 05, wait while you predict, then reveal
                         the real output table
  python3 read.py 5 -y   skip the pause
"""
import sys
from pathlib import Path

from check import ROOT, new_db, table

READING = ROOT / "reading"


def main(argv):
    files = sorted(READING.glob("*.sql"))
    nums = [a.zfill(2) for a in argv if a.isdigit()]
    if not nums:
        print("Reading examples (open them in reading/, or run python3 read.py <number>):\n")
        for f in files:
            first = f.read_text().splitlines()[0].lstrip("- ")
            print("  " + first)
        return 0

    db = new_db()
    for num in nums:
        match = [f for f in files if f.name.startswith(num)]
        if not match:
            print(f"No reading example {num}.")
            continue
        path = match[0]
        text = path.read_text()
        print(text.split("-- My predicted output:")[0].rstrip())
        if "-y" not in argv and sys.stdin.isatty():
            input("\nPredict the output table, then press Enter to reveal it... ")
        answers = READING / "answers" / (path.stem + ".md")
        if answers.exists():
            print("\n" + answers.read_text().split("## Output", 1)[1].strip() + "\n")
        else:
            sql = "\n".join(l for l in text.splitlines() if not l.strip().startswith("--")).strip()
            cur = db.execute(sql)
            print("\n" + table([d[0] for d in cur.description], cur.fetchall()))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
