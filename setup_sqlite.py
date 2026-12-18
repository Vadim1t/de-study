"""Создаёт учебную базу study.db (SQLite) для практики SQL.
Запуск: python setup_sqlite.py  — ВНИМАНИЕ: пересоздаёт базу с нуля.
"""
import os
import sqlite3

DB = os.path.join(os.path.dirname(os.path.abspath(__file__)), "study.db")
if os.path.exists(DB):
    os.remove(DB)

conn = sqlite3.connect(DB)
cur = conn.cursor()
cur.executescript("""
CREATE TABLE departments (
    id INTEGER PRIMARY KEY,
    dept_name TEXT NOT NULL
);

CREATE TABLE employees (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    salary INTEGER NOT NULL,
    dept_id INTEGER REFERENCES departments(id)
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    amount INTEGER NOT NULL,
    order_date TEXT NOT NULL  -- формат 'YYYY-MM-DD'
);

INSERT INTO departments (id, dept_name) VALUES
    (1, 'IT'), (2, 'Продажи'), (3, 'HR'), (4, 'Финансы');

INSERT INTO employees (id, name, salary, dept_id) VALUES
    (1, 'Иванов',   120000, 1),
    (2, 'Петров',    95000, 1),
    (3, 'Сидорова', 150000, 1),
    (4, 'Смирнов',   80000, 2),
    (5, 'Кузнецова',110000, 2),
    (6, 'Фёдоров',   70000, 3),
    (7, 'Морозова', 130000, 2),
    (8, 'Волков',    60000, NULL),
    (9, 'Павлова',  105000, 4),
    (10,'Соколов',   98000, 1),
    (11,'Егорова',   88000, 3),
    (12,'Белов',     145000, 4);

INSERT INTO orders (id, employee_id, amount, order_date) VALUES
    (1,  1,  5000, '2026-11-03'),
    (2,  1,  7500, '2026-11-17'),
    (3,  2,  3000, '2026-11-05'),
    (4,  3, 12000, '2026-11-12'),
    (5,  4,  4500, '2026-11-20'),
    (6,  5,  9000, '2026-11-08'),
    (7,  5,  2500, '2026-12-01'),
    (8,  1,  6000, '2026-12-05'),
    (9,  7, 11000, '2026-11-25'),
    (10, 9,  8000, '2026-11-14'),
    (11, 10, 5500, '2026-12-02'),
    (12, 3,  9500, '2026-12-08'),
    (13, 12,15000, '2026-11-30'),
    (14, 12, 7000, '2026-12-10'),
    (15, 4,  3500, '2026-12-12');
""")
conn.commit()

for table in ("departments", "employees", "orders"):
    n = cur.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(f"{table}: {n} строк")
conn.close()
print("База готова:", DB)