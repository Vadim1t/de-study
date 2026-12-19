-- ============================================================
-- ДЕМО к карточкам (День 3). Запуск: python run_sql.py week1/demo_partition_count.sql
-- Здесь нет задач — это разбор двух карточек на живых данных study.db.
-- ============================================================

-- Демо 1: PARTITION BY. Нумеруем сотрудников по зарплате ВНУТРИ каждого отдела.
-- Смотри: нумерация в каждом отделе начинается с 1 заново — это и есть PARTITION BY:
-- делит строки на группы и считает функцию отдельно в каждой группе.
SELECT dept_id, name, salary,
       ROW_NUMBER() OVER (PARTITION BY dept_id ORDER BY salary DESC) AS num_in_dept
FROM employees
ORDER BY dept_id, salary DESC;

-- Демо 2: COUNT(*) vs COUNT(dept_id).
-- У Волкова dept_id = NULL. Смотри разницу чисел:
-- COUNT(*) берёт ВСЕ строки, а COUNT(dept_id) — только где dept_id не NULL.
SELECT COUNT(*) AS rows_all, COUNT(dept_id) AS rows_with_dept
FROM employees;