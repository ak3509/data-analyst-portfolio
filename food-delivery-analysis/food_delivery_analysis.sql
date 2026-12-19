CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    city VARCHAR(50),
    restaurant_name VARCHAR(100),
    category VARCHAR(50),
    payment_mode VARCHAR(30),
    order_status VARCHAR(30),
    order_value INT,
    delivery_time_mins INT
);
select* from orders;
USE food_delivery_db;

INSERT INTO orders (order_id, order_date, city, restaurant_name, category, payment_mode, order_status, order_value, delivery_time_mins) VALUES
(101, '2026-10-01', 'Varanasi', 'Kashi Chaat Bhandar', 'Street Food', 'UPI', 'Delivered', 240, 22),
(102, '2026-10-01', 'Varanasi', 'Bati Chokha Hub', 'North Indian', 'COD', 'Delivered', 420, 35),
(103, '2026-10-02', 'Lucknow', 'Tunday Kababi', 'North Indian', 'UPI', 'Delivered', 580, 28),
(104, '2026-10-02', 'Lucknow', 'Dastarkhwan Express', 'Biryani', 'Card', 'Delivered', 690, 42),
(105, '2026-10-03', 'Kanpur', 'Thaggu Ke Laddu', 'Desserts', 'UPI', 'Delivered', 350, 25),
(106, '2026-10-03', 'Kanpur', 'Baba Biryani', 'Biryani', 'COD', 'Cancelled', 480, NULL),
(107, '2026-10-04', 'Varanasi', 'Roma''s Cafe', 'Fast Food', 'UPI', 'Delivered', 510, 30),
(108, '2026-10-04', 'Varanasi', 'Pizzeria Vaatika', 'Pizza', 'Card', 'Delivered', 820, 38),
(109, '2026-10-05', 'Lucknow', 'Royal Cafe', 'Street Food', 'UPI', 'Delivered', 310, 24),
(110, '2026-10-05', 'Lucknow', 'Idrish Biryani', 'Biryani', 'COD', 'Delivered', 450, 33),
(111, '2026-10-06', 'Kanpur', 'Little Chef', 'Chinese', 'Card', 'Delivered', 760, 45),
(112, '2026-10-06', 'Varanasi', 'Banaras Darbar', 'North Indian', 'UPI', 'Delivered', 620, 31),
(113, '2026-10-07', 'Lucknow', 'Spice Caves', 'Fast Food', 'UPI', 'Cancelled', 390, NULL),
(114, '2026-10-07', 'Kanpur', 'Mithas Sweets', 'Desserts', 'UPI', 'Delivered', 290, 20),
(115, '2026-10-08', 'Varanasi', 'Deena Chaat', 'Street Food', 'COD', 'Delivered', 190, 19),
(116, '2026-10-08', 'Lucknow', 'Tunday Kababi', 'North Indian', 'Card', 'Delivered', 910, 40),
(117, '2026-10-09', 'Kanpur', 'Baba Biryani', 'Biryani', 'UPI', 'Delivered', 540, 36),
(118, '2026-10-09', 'Varanasi', 'Pizzeria Vaatika', 'Pizza', 'UPI', 'Delivered', 670, 29),
(119, '2026-10-10', 'Lucknow', 'Dastarkhwan Express', 'Biryani', 'UPI', 'Delivered', 720, 48),
(120, '2026-10-10', 'Kanpur', 'Little Chef', 'Chinese', 'COD', 'Cancelled', 610, NULL),
(121, '2026-10-11', 'Varanasi', 'Bati Chokha Hub', 'North Indian', 'UPI', 'Delivered', 480, 27),
(122, '2026-10-11', 'Lucknow', 'Royal Cafe', 'Street Food', 'COD', 'Delivered', 260, 22),
(123, '2026-10-12', 'Kanpur', 'Thaggu Ke Laddu', 'Desserts', 'Card', 'Delivered', 410, 26),
(124, '2026-10-12', 'Varanasi', 'Roma''s Cafe', 'Fast Food', 'UPI', 'Delivered', 590, 34),
(125, '2026-10-13', 'Lucknow', 'Idrish Biryani', 'Biryani', 'UPI', 'Delivered', 530, 31),
(126, '2026-10-13', 'Kanpur', 'Baba Biryani', 'Biryani', 'COD', 'Delivered', 460, 44),
(127, '2026-10-14', 'Varanasi', 'Banaras Darbar', 'North Indian', 'Card', 'Delivered', 880, 39),
(128, '2026-10-14', 'Lucknow', 'Spice Caves', 'Fast Food', 'UPI', 'Delivered', 420, 28),
(129, '2026-10-15', 'Kanpur', 'Mithas Sweets', 'Desserts', 'UPI', 'Delivered', 330, 21),
(130, '2026-10-15', 'Varanasi', 'Deena Chaat', 'Street Food', 'UPI', 'Cancelled', 210, NULL);
select* from orders;
-- 1. City-wise delivered revenue & total orders
SELECT 
    city,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Delivered' THEN order_value ELSE 0 END) AS delivered_revenue
FROM orders
GROUP BY city
ORDER BY delivered_revenue DESC;

-- 2. Payment mode split
SELECT 
    payment_mode,
    COUNT(*) AS orders_count,
    SUM(order_value) AS total_value
FROM orders
GROUP BY payment_mode
ORDER BY orders_count DESC;

-- 3. Average delivery time by category (only delivered orders)
SELECT 
    category,
    ROUND(AVG(delivery_time_mins), 1) AS avg_delivery_mins
FROM orders
WHERE order_status = 'Delivered'
GROUP BY category
ORDER BY avg_delivery_mins DESC;
