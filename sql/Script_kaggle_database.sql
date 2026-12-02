PRAGMA foreign_keys;        
PRAGMA foreign_keys = ON;   
PRAGMA foreign_keys;        

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id              TEXT PRIMARY KEY,
    name                 TEXT,
    email                TEXT,
    gender               TEXT,
    city                 TEXT,
    signup_date    TEXT  -- 'YYYY-MM-DD'
);


CREATE TABLE orders (
    order_id          TEXT PRIMARY KEY,
    user_id           TEXT NOT NULL,  
    order_date        TEXT NOT NULL, -- 'YYYY-MM-DD'
    order_status      TEXT,
    total_amount   REAL NOT NULL CHECK (total_amount >= 0),

    FOREIGN KEY (user_id) REFERENCES users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE INDEX idx_orders_user_id     ON orders(user_id);
CREATE INDEX idx_orders_order_date  ON orders(order_date);

--1)Роблю нормальні дати в ордерс
SELECT 
order_date,
STRFTIME('%Y',order_date) AS year,
STRFTIME('%m',order_date) AS month,
STRFTIME('%d',order_date) AS  day,
STRFTIME('%Y-%m-%d',order_date) AS formatted_date
FROM orders;




--2)Замінюю дати реєстрацію клієнтів на дату першої їх покупки,бо деякі дати реестрації 
юзерів пізніше ніж перша їхня покупка
UPDATE users
SET signup_date = (
    SELECT MIN(strftime('%Y-%m-%d', o.order_date))
    FROM orders o
    WHERE o.user_id = users.user_id
    AND o.order_status = 'completed'
)
WHERE EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.user_id = users.user_id
    AND o.order_status = 'completed'
);


--3)Виводжу дати,щоб подивитись,ставлю лимит 10
SELECT user_id, name, city, signup_date 
FROM users 
LIMIT 10;

--4)Унікальна кількість покупців
SELECT 
COUNT(DISTINCT user_id) AS total_active_users,
COUNT(order_id) AS total_orders,
ROUND(SUM(total_amount),2) AS total_revenue,
ROUND(AVG(total_amount),2) AS avg_check
FROM orders;
Отже тут я бачу,активних клієнтів 8635 людини,загальна кількість замовлень-20000,загальна виручка становить-11,918,668
і середній чек-596

--5)Середній чек на одного покупця
SELECT 
ROUND(SUM(total_amount)/COUNT(DISTINCT user_id),2) AS_revenue_per_user
FROM orders;
Отже середній чек становить 1380 на одну людину

--6)Середній чек на одне замовлення
SELECT 
ROUND(SUM(total_amount)/COUNT(DISTINCT order_id),2) AS avg_order
From orders o
WHERE order_status = 'completed';


--6)Виручка від завершених покупок або успішних замовлень
SELECT 
ROUND(SUM(total_amount),2) AS total_revenue
From orders o
Where order_status = 'completed';
       

--7)В яких містах найбільше було замовлень
SELECT 
u.city,
COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o ON u.user_id = o.user_id
GROUP BY u.city
ORDER BY total_orders DESC;
Тут найбільше замовлень було у двох містах North Michael і Johnsonmouth по 26 замовлень у всіх інщих містах було менше
 
--7)Динаміка замовлень по місяцях
SELECT 
STRFTIME('%Y-%m',order_date) AS sales_month,
COUNT(order_id) AS total_order
FROM orders
GROUP BY sales_month
ORDER BY sales_month DESC;
Найменше замовлень було у листопаді 2025 року-389,а найбільше у березні 2024 року -950

--9)Динаміка продажів за часом,тобто в які години більше всього купують
SELECT 
STRFTIME('%H;:00',order_date) AS order_hour,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_hour
ORDER BY total_orders DESC;
Активніше купляють об одинадцятій ранку і о шостій вечора

--10)Аналіз статусів замовлення
SELECT 
order_status,
COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;
Дуже високий рівень повернень замовлень,кількість повернень майже дорівнює кількості успішно завершених замовлень


--11)Розрахунок дати першої успішної покупки,тобто першого замовлення зі статусом 'completed'
SELECT 
user_id,
MIN(STRFTIME('%Y-%m-%d',order_date)) AS first_completed_order_date
From orders o
WHERE order_status = 'completed'
GROUP BY o.user_id 
ORDER BY first_completed_order_date;

--ПЕРЕВІРКА ДЛЯ TABLEAU
--1)Переписала дати в нормальний формат
UPDATE orders 
SET order_date = STRFTIME('%Y-%m-%d',order_date);
2)Дивлюсь дату реестрації і першу дату покупки або замовлення тільки успішного замовлення
SELECT DISTINCT 
o.user_id,
u.signup_date AS registration_date,
o.order_date
FROM orders o
JOIN users u ON o.user_id = u.user_id 
WHERE o.order_status = 'completed'
ORDER BY o.user_id, o.order_date;

3)Дивлюсь останній день успішного замовлення

SELECT 
o.user_id,
u.signup_date AS first_order_date,
MAX(o.order_date) AS last_order_date
FROM orders o
JOIN users u ON o.user_id = u.user_id 
WHERE o.order_status = 'completed'
GROUP BY o.user_id,u.signup_date
ORDER BY o.user_id ;

4)Перевірка cohort month
SELECT cohort_month,COUNT (DISTINCT user_id)
From( 
SELECT o.user_id,u.signup_date,min (o.order_date) min_order_date, max(o.order_date) max_order_date, SUBSTR  (min(o.order_date),1,7) cohort_month
From orders o
JOIN users u ON o.user_id = u.user_id
WHERE o.order_status = 'completed'
Group By o. user_id,u.signup_date
)t
GROUP BY cohort_month;

