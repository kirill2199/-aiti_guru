-- Проверка категорий
SELECT * FROM Categories;

-- Проверка товаров
SELECT p.name, p.quantity, p.price, c.name as category 
FROM Products p 
LEFT JOIN Categories c ON p.category_id = c.id;

-- Проверка заказов
SELECT o.id, c.name as customer, o.order_date, 
       COUNT(oi.id) as items_count,
       SUM(oi.quantity * oi.price) as total_amount
FROM Orders o
LEFT JOIN Customers c ON o.customer_id = c.id
LEFT JOIN OrderItems oi ON oi.order_id = o.id
GROUP BY o.id, c.name, o.order_date;

-- Проверка запроса 2.1 (сумма по клиентам)
SELECT
    c.name AS "Наименование клиента",
    COALESCE(SUM(oi.quantity * oi.price), 0) AS "Сумма"
FROM Customers c
LEFT JOIN Orders o ON o.customer_id = c.id
LEFT JOIN OrderItems oi ON oi.order_id = o.id
GROUP BY c.id, c.name
ORDER BY "Сумма" DESC;

-- Проверка запроса 2.2 (дочерние категории)
SELECT
    c.name AS "Категория",
    COUNT(child.id) AS "Количество детей 1-го уровня"
FROM Categories c
LEFT JOIN Categories child ON child.parent_id = c.id
GROUP BY c.id, c.name
ORDER BY c.id;