use products;

-- 1. Напишіть SQL запит, який буде відображати таблицю order_details та поле customer_id з таблиці orders відповідно для кожного поля запису з таблиці order_details.
-- Це має бути зроблено за допомогою вкладеного запиту в операторі SELECT.
SELECT *, (SELECT customer_id FROM orders WHERE order_details.order_id = orders.id ) AS customer_id
FROM order_details;

-- 2. Напишіть SQL запит, який буде відображати таблицю order_details. Відфільтруйте результати так, щоб відповідний запис із таблиці orders виконував умову shipper_id=3.
-- Це має бути зроблено за допомогою вкладеного запиту в операторі WHERE.
SELECT * 
FROM order_details
WHERE order_details.order_id IN (SELECT id FROM orders WHERE orders.shipper_id = 3);

-- 3. Напишіть SQL запит, вкладений в операторі FROM, який буде обирати рядки з умовою quantity>10 з таблиці order_details. 
-- Для отриманих даних знайдіть середнє значення поля quantity — групувати слід за order_id.
SELECT order_id, AVG(quantity) AS average_quantity
FROM (SELECT * FROM order_details WHERE quantity > 10) AS prod_quantity
GROUP BY order_id;

-- 4. Розв’яжіть завдання 3, використовуючи оператор WITH для створення тимчасової таблиці temp. 
-- Якщо ваша версія MySQL більш рання, ніж 8.0, створіть цей запит за аналогією до того, як це зроблено в конспекті.
WITH prod_quantity AS (
	SELECT * 
    FROM order_details 
    WHERE quantity > 10
)
SELECT order_id, AVG(quantity) AS average_quantity
FROM prod_quantity
GROUP BY order_id;

-- 5. Створіть функцію з двома параметрами, яка буде ділити перший параметр на другий. 
-- Обидва параметри та значення, що повертається, повинні мати тип FLOAT.
-- Використайте конструкцію DROP FUNCTION IF EXISTS. Застосуйте функцію до атрибута quantity таблиці order_details . 
-- Другим параметром може бути довільне число на ваш розсуд.

DROP FUNCTION IF EXISTS divider;

DELIMITER //

CREATE FUNCTION divider(number FLOAT, divider FLOAT)
RETURNS FLOAT
DETERMINISTIC
NO SQL
BEGIN
    DECLARE result FLOAT;
    SET result = number / divider;
    RETURN result;
END //

DELIMITER ;

-- SET @half_quantity = Divider(order_details.quantity, 2.0);
SELECT quantity, divider(order_details.quantity, 2.0) FROM order_details;