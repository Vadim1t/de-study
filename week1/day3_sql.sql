-- ============================================================
-- ДЕНЬ 3. SQL углублённо: GROUP BY, HAVING + главная разница WHERE vs HAVING
-- База: study.db (таблицы те же: departments, employees, orders).
-- Запуск: python run_sql.py week1/day3_sql.sql (из папки de-study)
-- Пиши решение ПОСЛЕ комментария с условием. Готово — говори «проверь».
-- ============================================================
-- Задача 1 (новое: группировка по дате). В orders дата лежит текстом 'YYYY-MM-DD'.
--           В SQLite есть функция strftime: strftime('%Y-%m', order_date) вытаскивает
--           из даты год-месяк вида '2026-11'.
--           Сгруппируй заказы по месяцам: месяц, количество заказов, сумма.
--           Сортировка по месяцу по возрастанию.
SELECT
    strftime('%Y-%m', order_date) AS month,
    count(id) AS count,
    sum(amount) AS amount
FROM
    orders
GROUP BY
    strftime('%Y-%m', order_date)
ORDER BY
    month;

-- Задача 2 (несколько агрегатов сразу). Для каждого employee_id из orders посчитай:
--           количество заказов, сумму, максимальную и минимальную сумму заказа.
--           Оставь только тех, у кого сумма больше 10000. Сортировка по сумме по убыванию.
SELECT
    employee_id,
    count(employee_id) AS cnt_orders,
    sum(amount) as total,
    min(amount) as min_price,
    max(amount) AS max_price
FROM
    orders
GROUP BY
    employee_id
HAVING
    total > 10000
ORDER BY
    total DESC;

-- Задача 3 (суть дня: WHERE vs HAVING). Для каждого сотрудника посчитай количество
--           заказов, у которых сумма 5000 и больше.
--           Подумай: этот фильтр должен применяться ДО группировки или ПОСЛЕ?
--           Отсюда и выбор — WHERE или HAVING.
--           Внимательно посмотри на результат: что стало с сотрудниками, у которых
--           нет ни одного такого заказа?
SELECT
    employee_id,
    count(employee_id) AS cnt_orders
FROM
    orders
WHERE
    amount >= 5000 --сотрудники у которых нет ниодного такого заказа в выборку не попали
GROUP BY
    employee_id;

-- Задача 4 (группировка по ДВУМ колонкам). Для каждого сотрудника и каждого месяца
--           (strftime '%Y-%m') посчитай количество заказов и сумму.
SELECT
    employee_id,
    strftime('%Y-%m', order_date) AS order_date,
    count(employee_id) AS cnt_orders,
    sum(amount) AS total
FROM
    orders
GROUP BY
    employee_id,
    strftime('%Y-%m', order_date)
ORDER BY
    employee_id,
    order_date;

--           Сортировка: сначала по employee_id, потом по месяцу.
-- Задача 5* (звёздочка, с JOIN). Для каждого отдела: количество сотрудников,
--           минимальная и максимальная зарплата. Оставь только отделы, где
--           сотрудников ТРОЕ и больше. Сортировка по количеству по убыванию.
--           Подсказка: в HAVING можно использовать любой агрегат, в том числе COUNT(*).
SELECT
    d.dept_name,
    COUNT(e.id) AS cnt_empl,
    min(salary) AS min_salary,
    max(salary) AS max_salary
FROM
    departments AS d
    JOIN employees AS e ON e.dept_id = d.id
GROUP BY
    d.dept_name --почему без группировки считает просто колличетво сотрудников и показывает только отдел IT??
HAVING
    cnt_empl >= 3
ORDER BY
    cnt_empl DESC