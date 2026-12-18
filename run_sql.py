"""Запускает SQL-запросы из файла по учебной базе study.db и печатает результаты.

Использование (из папки de-study):
    python run_sql.py week1/day2_sql.sql

Пустые строки и строки-комментарии (--) пропускаются.
Ошибки печатаются, но не останавливают запуск остальных запросов.
"""
import sqlite3
import sys
from pathlib import Path

BASE = Path(__file__).parent


def main():
    if len(sys.argv) < 2:
        print("Использование: python run_sql.py <файл.sql>")
        sys.exit(1)

    path = Path(sys.argv[1])
    if not path.is_absolute():
        path = BASE / path
    sql_text = path.read_text(encoding="utf-8")

    conn = sqlite3.connect(BASE / "study.db")
    for chunk in sql_text.split(";"):
        lines = [l for l in chunk.splitlines() if not l.strip().startswith("--")]
        query = "\n".join(lines).strip()
        if not query:
            continue
        try:
            cur = conn.execute(query)
        except sqlite3.Error as e:
            print(f"--- ОШИБКА: {e}")
            print(f"    запрос: {query}\n")
            continue
        if cur.description:
            cols = [d[0] for d in cur.description]
            rows = cur.fetchall()
            print(" | ".join(cols))
            for r in rows:
                print(" | ".join(str(x) for x in r))
            print(f"-- {len(rows)} строк\n")
        else:
            conn.commit()
            print("-- OK (данные изменены)\n")
    conn.close()


if __name__ == "__main__":
    main()