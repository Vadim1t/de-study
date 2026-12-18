-- ============================================================
-- ДЕНЬ 2. Практика SQL: SELECT, WHERE, ORDER BY (+ повторение GROUP BY)
-- База: study.db (SQLite). Таблицы:
--   departments(id, dept_name)
--   employees(id, name, salary, dept_id)   -- dept_id может быть NULL
--   orders(id, employee_id, amount, order_date)  -- дата текстом 'YYYY-MM-DD'
--
-- Как запускать свои запросы (из папки de-study):
--   python run_sql.py week1/day2_sql.sql
-- Пиши решение ПОСЛЕ комментария с условием задачи.
-- Когда всё напишешь — скажи «проверь».
-- ============================================================
-- Задача 1. Вывести имя и зарплату всех сотрудников из отдела IT
--           (dept_id = 1), отсортировать по зарплате по убыванию.
-- Задача 2. Вывести всех сотрудников, у которых зарплата между 90000
--           и 130000 (включая границы), сортировка по зарплате по возрастанию.
--           Используй BETWEEN.
-- Задача 3а. Вывести сотрудников, у которых имя начинается на букву «П».
--            Подсказка: LIKE и шаблон с процентом.
-- Задача 3б. Вывести сотрудников, которые НЕ привязаны ни к одному отделу
--            (у кого dept_id пустой). Осторожно: обычное сравнение = NULL тут не работает.
-- Задача 4 (повторение). Для каждого отдела (dept_id) посчитать количество
--            сотрудников и среднюю зарплату. Оставить только отделы, где
--            средняя больше 100000. Сортировка по средней по убыванию.
-- Задача 5* (звёздочка, необязательная). В таблице orders посчитать для каждого
--            employee_id сумму всех заказов и число заказов. Оставить только тех,
--            у кого сумма больше 10000, сортировка по сумме по убыванию.
SELECT
    e.name,
    e.salary
FROM
    employees AS e
    JOIN departments AS d ON e.dept_id = d.id
WHERE
    d.id = 1
ORDER BY
    e.salary DESC;

SELECT
    id,
    name,
    salary,
    dept_id
FROM
    employees
WHERE
    salary BETWEEN 90000 AND 130000
ORDER BY
    salary;

SELECT
    name
FROM
    employees
WHERE
    name LIKE 'П%';

SELECT
    e.name,
    e.salary,
    d.dept_name
FROM
    employees AS e
    LEFT JOIN departments AS d ON e.dept_id = d.id
WHERE
    d.dept_name IS NULL;

SELECT
    d.dept_name,
    COUNT(e.name) AS cnt,
    ROUND(AVG(e.salary), 2) AS avg_salary
FROM
    employees AS e
    JOIN departments AS d ON e.dept_id = d.id
GROUP BY
    d.dept_name
HAVING
    avg_salary > 100000
ORDER BY
    avg_salary DESC;

SELECT
    employee_id,
    COUNT(employee_id) AS cnt,
    SUM(amount) AS sum_amount
FROM
    orders
GROUP BY
    employee_id
HAVING
    sum_amount > 10000
ORDER BY
    sum_amount DESC