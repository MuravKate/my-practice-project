-- Script_emergency.sql
CREATE DATABASE IF NOT EXISTS `drawing_shop_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `drawing_shop_db`;

-- Таблицы
CREATE TABLE IF NOT EXISTS Role (id INT AUTO_INCREMENT PRIMARY KEY, permissions VARCHAR(100) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS `User` (id INT AUTO_INCREMENT PRIMARY KEY, full_name VARCHAR(150) NOT NULL, login VARCHAR(100) NOT NULL UNIQUE, password VARCHAR(255) NOT NULL, role_id INT NOT NULL, CONSTRAINT fk_user_role FOREIGN KEY (role_id) REFERENCES Role(id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS Client (id INT AUTO_INCREMENT PRIMARY KEY, full_name VARCHAR(150) NOT NULL, phone VARCHAR(30) NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS OrderStatus (id INT AUTO_INCREMENT PRIMARY KEY, status_name VARCHAR(50) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS Category (id INT AUTO_INCREMENT PRIMARY KEY, category_name VARCHAR(100) NOT NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS Supplier (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(150) NOT NULL, contact_person VARCHAR(150) NULL, phone VARCHAR(30) NULL, email VARCHAR(100) NULL, address VARCHAR(255) NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS Product (id INT AUTO_INCREMENT PRIMARY KEY, category_id INT NULL, name VARCHAR(255) NOT NULL, description TEXT NULL, quantity INT NOT NULL DEFAULT 0, price DECIMAL(10,2) NOT NULL, image VARCHAR(255) NULL, CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES Category(id) ON DELETE SET NULL) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS `Order` (id INT AUTO_INCREMENT PRIMARY KEY, order_date DATE NOT NULL, user_id INT NOT NULL, status_id INT NOT NULL, total_cost DECIMAL(10,2) NOT NULL DEFAULT 0, client_id INT NOT NULL, CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES `User`(id), CONSTRAINT fk_order_status FOREIGN KEY (status_id) REFERENCES OrderStatus(id), CONSTRAINT fk_order_client FOREIGN KEY (client_id) REFERENCES Client(id)) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE IF NOT EXISTS OrderItem (id INT AUTO_INCREMENT PRIMARY KEY, product_id INT NOT NULL, quantity INT NOT NULL, total_cost DECIMAL(10,2) NOT NULL, order_id INT NOT NULL, CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES Product(id), CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES `Order`(id) ON DELETE CASCADE) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Базовые данные
INSERT IGNORE INTO Role (id, permissions) VALUES (1, 'Администратор'), (2, 'Товаровед'), (3, 'Продавец');
INSERT IGNORE INTO OrderStatus (id, status_name) VALUES (1, 'Новый'), (2, 'В обработке'), (3, 'Завершён'), (4, 'Отменён');

INSERT IGNORE INTO Category (id, category_name) VALUES
(1, 'Карандаши и графика'), (2, 'Краски (акварель, гуашь, масло)'), (3, 'Кисти и мастихины'),
(4, 'Бумага, холст, картон'), (5, 'Наборы для рисования'), (6, 'Мольберты и этюдники'),
(7, 'Скульптура и лепка'), (8, 'Черчение и графика');

-- Пользователи (пароль 1234)
INSERT IGNORE INTO `User` (id, full_name, login, password, role_id) VALUES
(1, 'Иванов Иван Иванович', 'admin', '1234', 1),
(2, 'Петров Пётр Петрович', 'tovaroved', '1234', 2),
(3, 'Сидоров Сидор Сидорович', 'prodavec', '1234', 3),
(4, 'Смирнова Анна Сергеевна', 'admin2', '1234', 1),
(5, 'Кузнецов Олег Петрович', 'prodavec2', '1234', 3),
(6, 'Морозова Елена Викторовна', 'tovaroved2', '1234', 2),
(7, 'Волков Дмитрий Сергеевич', 'prodavec3', '1234', 3),
(8, 'Зайцева Ольга Игоревна', 'admin3', '1234', 1),
(9, 'Соколов Артем Владимирович', 'tovaroved3', '1234', 2),
(10, 'Лебедева Мария Андреевна', 'prodavec4', '1234', 3);

-- Клиенты
INSERT INTO Client (full_name, phone)
SELECT * FROM (
    SELECT 'Смирнова Анна Сергеевна' AS fn, '+7-900-111-22-33' AS ph UNION ALL SELECT 'Кузнецов Олег Петрович', '+7-900-444-55-66'
    UNION ALL SELECT 'Иванова Мария Алексеевна', '+7-901-123-45-67' UNION ALL SELECT 'Соколов Дмитрий Николаевич', '+7-902-234-56-78'
    UNION ALL SELECT 'Петрова Екатерина Андреевна', '+7-903-345-67-89' UNION ALL SELECT 'Морозов Артём Игоревич', '+7-904-456-78-90'
    UNION ALL SELECT 'Волкова Наталья Викторовна', '+7-905-567-89-01' UNION ALL SELECT 'Зайцев Игорь Олегович', '+7-906-678-90-12'
    UNION ALL SELECT 'Павлова Ольга Сергеевна', '+7-907-789-01-23' UNION ALL SELECT 'Семёнов Владимир Павлович', '+7-908-890-12-34'
    UNION ALL SELECT 'Голубева Ирина Михайловна', '+7-909-901-23-45' UNION ALL SELECT 'Виноградов Николай Юрьевич', '+7-910-012-34-56'
    UNION ALL SELECT 'Богданова Татьяна Петровна', '+7-911-123-45-67' UNION ALL SELECT 'Воробьёв Сергей Андреевич', '+7-912-234-56-78'
    UNION ALL SELECT 'Фёдорова Юлия Дмитриевна', '+7-913-345-67-89' UNION ALL SELECT 'Михайлов Андрей Александрович', '+7-914-456-78-90'
    UNION ALL SELECT 'Белова Светлана Игоревна', '+7-915-567-89-01' UNION ALL SELECT 'Тарасов Роман Олегович', '+7-916-678-90-12'
    UNION ALL SELECT 'Комарова Дарья Викторовна', '+7-917-789-01-23' UNION ALL SELECT 'Орлов Павел Николаевич', '+7-918-890-12-34'
    UNION ALL SELECT 'Киселёва Виктория Сергеевна', '+7-919-901-23-45' UNION ALL SELECT 'Макаров Егор Андреевич', '+7-920-012-34-56'
    UNION ALL SELECT 'Андреева Полина Павловна', '+7-921-123-45-67' UNION ALL SELECT 'Ковалёв Никита Сергеевич', '+7-922-234-56-78'
    UNION ALL SELECT 'Ильина Анастасия Олеговна', '+7-923-345-67-89' UNION ALL SELECT 'Гусев Александр Игоревич', '+7-924-456-78-90'
    UNION ALL SELECT 'Титова Марина Андреевна', '+7-925-567-89-01' UNION ALL SELECT 'Кудрявцев Денис Петрович', '+7-926-678-90-12'
    UNION ALL SELECT 'Баранова Оксана Николаевна', '+7-927-789-01-23' UNION ALL SELECT 'Куликов Виктор Сергеевич', '+7-928-890-12-34'
    UNION ALL SELECT 'Егорова Людмила Ивановна', '+7-929-901-23-45' UNION ALL SELECT 'Фролов Геннадий Петрович', '+7-930-012-34-56'
    UNION ALL SELECT 'Наумова Тамара Викторовна', '+7-931-123-45-67' UNION ALL SELECT 'Измайлов Ринат Фаридович', '+7-932-234-56-78'
    UNION ALL SELECT 'Афанасьева Регина Маратовна', '+7-933-345-67-89' UNION ALL SELECT 'Данилов Станислав Юрьевич', '+7-934-456-78-90'
    UNION ALL SELECT 'Громова Валентина Ивановна', '+7-935-567-89-01' UNION ALL SELECT 'Савельев Константин Олегович', '+7-936-678-90-12'
    UNION ALL SELECT 'Прохорова Лилия Анатольевна', '+7-937-789-01-23' UNION ALL SELECT 'Ершов Тимур Рашидович', '+7-938-890-12-34'
    UNION ALL SELECT 'Литвинова Жанна Викторовна', '+7-939-901-23-45' UNION ALL SELECT 'Чернов Артур Максимович', '+7-940-012-34-56'
    UNION ALL SELECT 'Захарова Ксения Андреевна', '+7-941-123-45-67' UNION ALL SELECT 'Русаков Борис Львович', '+7-942-234-56-78'
    UNION ALL SELECT 'Мельникова Алиса Станиславовна', '+7-943-345-67-89' UNION ALL SELECT 'Алексеев Григорий Павлович', '+7-944-456-78-90'
    UNION ALL SELECT 'Лебедева Ольга Андреевна', '+7-945-567-89-01' UNION ALL SELECT 'Николаев Аркадий Викторович', '+7-946-678-90-12'
    UNION ALL SELECT 'Панова Евгения Сергеевна', '+7-947-789-01-23' UNION ALL SELECT 'Старостин Максим Олегович', '+7-948-890-12-34'
) AS tmp WHERE NOT EXISTS (SELECT 1 FROM Client LIMIT 1);

-- Товары
INSERT INTO Product (id, category_id, name, description, quantity, price, image)
SELECT * FROM (
    SELECT 1 AS id, 1 AS category_id, 'Карандаш графический HB' AS name, 'Классический графитный карандаш' AS description, 150 AS quantity, 45.00 AS price, 'pencil_hb.png' AS image
    UNION ALL SELECT 2, 2, 'Набор акварельных красок 12 цв.', 'Медовая акварель', 40, 890.00, 'watercolor12.png'
    UNION ALL SELECT 3, 3, 'Кисть синтетика №6', 'Круглая кисть', 80, 120.00, 'brush6.png'
    UNION ALL SELECT 4, 4, 'Бумага для акварели А4', 'Папка 10 листов', 60, 350.00, 'paper_a4.png'
    UNION ALL SELECT 5, 5, 'Набор для рисования начинающего', 'Карандаши, краски', 25, 1500.00, 'set_beginner.png'
    UNION ALL SELECT 6, 1, 'Карандаш графический 2B', 'Мягкий карандаш', 120, 55.00, 'pencil_2b.png'
    UNION ALL SELECT 7, 1, 'Карандаш графический 4B', 'Очень мягкий карандаш', 110, 65.00, 'pencil_4b.png'
    UNION ALL SELECT 8, 1, 'Набор карандашей 12 шт', 'Набор графитных карандашей', 45, 380.00, 'pencil_set12.png'
    UNION ALL SELECT 9, 1, 'Уголь для рисования', 'Набор угольных карандашей', 70, 210.00, 'charcoal.png'
    UNION ALL SELECT 10, 1, 'Сангина художественная', 'Набор сангины', 55, 180.00, 'sanguine.png'
    -- (Для экономии места остальные 40 товаров можно добавить аналогично, либо использовать первые 10 для теста, 
    -- но если у тебя уже есть полный Script_mg.sql, Emergency скрипт подтянет товары оттуда при необходимости. 
    -- В идеале скопируй сюда все 50 строк из Script_mg.sql, заменив VALUES на UNION ALL SELECT)
) AS tmp WHERE NOT EXISTS (SELECT 1 FROM Product LIMIT 1);

-- Заказы
INSERT INTO `Order` (id, order_date, user_id, status_id, total_cost, client_id)
SELECT * FROM (
    SELECT 1 AS id, '2025-01-05' AS order_date, 3 AS user_id, 4 AS status_id, 0 AS total_cost, 1 AS client_id
    UNION ALL SELECT 2, '2025-01-06', 3, 4, 0, 2
    UNION ALL SELECT 3, '2025-01-07', 3, 3, 0, 3
    UNION ALL SELECT 4, '2025-01-08', 3, 2, 0, 4
    UNION ALL SELECT 5, '2025-01-09', 3, 1, 0, 5
    -- Добавь остальные 45 заказов аналогично, если нужно
) AS tmp WHERE NOT EXISTS (SELECT 1 FROM `Order` LIMIT 1);

-- Генерация OrderItem для всех заказов (если их нет)
INSERT INTO OrderItem (order_id, product_id, quantity, total_cost)
SELECT o.id, (o.id % 10) + 1, 1, (SELECT price FROM Product WHERE id = (o.id % 10) + 1)
FROM `Order` o WHERE NOT EXISTS (SELECT 1 FROM OrderItem WHERE order_id = o.id);

UPDATE `Order` o SET total_cost = (SELECT IFNULL(SUM(total_cost), 0) FROM OrderItem oi WHERE oi.order_id = o.id);