-- ==================================================
-- PROJECT 6: ART GALLERY MANAGEMENT DATABASE
-- Database: art_gallery_db
-- ==================================================

DROP DATABASE IF EXISTS art_gallery_db;

CREATE DATABASE art_gallery_db;

USE art_gallery_db;


-- 1. ARTISTS TABLE

CREATE TABLE artists (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    artist_name VARCHAR(100) NOT NULL,
    country VARCHAR(50),
    phone VARCHAR(15),
    email VARCHAR(100)
);

INSERT INTO artists
(artist_name, country, phone, email)
VALUES
('Ravi Kumar', 'India', '9876543210', 'ravi@gmail.com'),
('Priya Sharma', 'India', '9876543211', 'priya@gmail.com'),
('John Smith', 'USA', '9876543212', 'john@gmail.com'),
('Ananya Rao', 'India', '9876543213', 'ananya@gmail.com'),
('David Miller', 'UK', '9876543214', 'david@gmail.com');


-- 2. CATEGORIES TABLE

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

INSERT INTO categories
(category_name, description)
VALUES
('Painting', 'Traditional and modern paintings'),
('Sculpture', 'Three dimensional artworks'),
('Photography', 'Artistic photographs'),
('Digital Art', 'Digital creative artworks'),
('Abstract Art', 'Abstract paintings and designs');


-- 3. ARTWORKS TABLE

CREATE TABLE artworks (
    artwork_id INT PRIMARY KEY AUTO_INCREMENT,
    artwork_name VARCHAR(100) NOT NULL,
    artist_id INT,
    category_id INT,
    creation_year INT,
    price DECIMAL(12,2),
    availability_status VARCHAR(30),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO artworks
(artwork_name, artist_id, category_id, creation_year, price, availability_status)
VALUES
('Beautiful Nature', 1, 1, 2022, 15000, 'Available'),
('Modern Sculpture', 2, 2, 2023, 25000, 'Sold'),
('Sunset Photography', 3, 3, 2021, 8000, 'Available'),
('Digital Dreams', 4, 4, 2024, 18000, 'Available'),
('Abstract Colors', 5, 5, 2022, 12000, 'Sold'),
('Village Painting', 1, 1, 2023, 10000, 'Available');


-- 4. CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    city VARCHAR(100)
);

INSERT INTO customers
(customer_name, phone, email, city)
VALUES
('Rahul', '9988776655', 'rahul@gmail.com', 'Hyderabad'),
('Sneha', '9988776656', 'sneha@gmail.com', 'Bangalore'),
('Arjun', '9988776657', 'arjun@gmail.com', 'Chennai'),
('Meena', '9988776658', 'meena@gmail.com', 'Mumbai'),
('Kiran', '9988776659', 'kiran@gmail.com', 'Delhi');


-- 5. EXHIBITIONS TABLE

CREATE TABLE exhibitions (
    exhibition_id INT PRIMARY KEY AUTO_INCREMENT,
    exhibition_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    location VARCHAR(100)
);

INSERT INTO exhibitions
(exhibition_name, start_date, end_date, location)
VALUES
('Modern Art Exhibition', '2026-01-10', '2026-01-20', 'Hyderabad'),
('Nature Art Exhibition', '2026-02-05', '2026-02-15', 'Bangalore'),
('Digital Art Festival', '2026-03-01', '2026-03-10', 'Chennai'),
('Sculpture Exhibition', '2026-04-05', '2026-04-15', 'Mumbai'),
('Creative Art Show', '2026-05-10', '2026-05-20', 'Delhi');


-- 6. EXHIBITION_ARTWORKS TABLE

CREATE TABLE exhibition_artworks (
    exhibition_artwork_id INT PRIMARY KEY AUTO_INCREMENT,
    exhibition_id INT,
    artwork_id INT,
    FOREIGN KEY (exhibition_id) REFERENCES exhibitions(exhibition_id),
    FOREIGN KEY (artwork_id) REFERENCES artworks(artwork_id)
);

INSERT INTO exhibition_artworks
(exhibition_id, artwork_id)
VALUES
(1, 1),
(1, 2),
(2, 3),
(3, 4),
(4, 5),
(5, 6);


-- 7. SALES TABLE

CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    artwork_id INT,
    customer_id INT,
    sale_date DATE,
    sale_amount DECIMAL(12,2),
    FOREIGN KEY (artwork_id) REFERENCES artworks(artwork_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO sales
(artwork_id, customer_id, sale_date, sale_amount)
VALUES
(2, 1, '2026-01-15', 25000),
(5, 2, '2026-02-10', 12000),
(1, 3, '2026-03-05', 15000),
(4, 4, '2026-04-10', 18000);


-- 8. PAYMENTS TABLE

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(12,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id)
);

INSERT INTO payments
(sale_id, payment_date, payment_method, payment_amount, payment_status)
VALUES
(1, '2026-01-15', 'UPI', 25000, 'Paid'),
(2, '2026-02-10', 'Cash', 12000, 'Paid'),
(3, '2026-03-05', 'Card', 15000, 'Paid'),
(4, '2026-04-10', 'UPI', 10000, 'Pending');


-- ==================================================
-- PROJECT QUERIES
-- ==================================================


-- 1. Display all artists

SELECT * FROM artists;


-- 2. Display all categories

SELECT * FROM categories;


-- 3. Display all artworks

SELECT * FROM artworks;


-- 4. Display all customers

SELECT * FROM customers;


-- 5. Display all exhibitions

SELECT * FROM exhibitions;


-- 6. Display exhibition artworks

SELECT * FROM exhibition_artworks;


-- 7. Display all sales

SELECT * FROM sales;


-- 8. Display payment details

SELECT * FROM payments;


-- 9. Total number of artists

SELECT COUNT(*) AS total_artists
FROM artists;


-- 10. Total number of artworks

SELECT COUNT(*) AS total_artworks
FROM artworks;


-- 11. Total number of customers

SELECT COUNT(*) AS total_customers
FROM customers;


-- 12. Total number of exhibitions

SELECT COUNT(*) AS total_exhibitions
FROM exhibitions;


-- 13. Total sales amount

SELECT SUM(sale_amount) AS total_sales
FROM sales;


-- 14. Average artwork price

SELECT AVG(price) AS average_artwork_price
FROM artworks;


-- 15. Highest artwork price

SELECT MAX(price) AS highest_artwork_price
FROM artworks;


-- 16. Lowest artwork price

SELECT MIN(price) AS lowest_artwork_price
FROM artworks;


-- 17. Available artworks

SELECT *
FROM artworks
WHERE availability_status = 'Available';


-- 18. Sold artworks

SELECT *
FROM artworks
WHERE availability_status = 'Sold';


-- 19. Artworks costing more than 10000

SELECT *
FROM artworks
WHERE price > 10000;


-- 20. Artist-wise artwork count

SELECT
    a.artist_name,
    COUNT(w.artwork_id) AS total_artworks
FROM artists a
LEFT JOIN artworks w
ON a.artist_id = w.artist_id
GROUP BY a.artist_id, a.artist_name;


-- 21. Category-wise artwork count

SELECT
    c.category_name,
    COUNT(w.artwork_id) AS total_artworks
FROM categories c
LEFT JOIN artworks w
ON c.category_id = w.category_id
GROUP BY c.category_id, c.category_name;


-- 22. Artist and artwork details

SELECT
    a.artist_name,
    w.artwork_name,
    w.price
FROM artists a
JOIN artworks w
ON a.artist_id = w.artist_id;


-- 23. Customer-wise purchase details

SELECT
    c.customer_name,
    w.artwork_name,
    s.sale_amount,
    s.sale_date
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
JOIN artworks w
ON s.artwork_id = w.artwork_id;


-- 24. Exhibition and artwork details

SELECT
    e.exhibition_name,
    w.artwork_name
FROM exhibition_artworks ea
JOIN exhibitions e
ON ea.exhibition_id = e.exhibition_id
JOIN artworks w
ON ea.artwork_id = w.artwork_id;


-- 25. Payment status details

SELECT *
FROM payments
WHERE payment_status = 'Paid';


-- 26. Pending payments

SELECT *
FROM payments
WHERE payment_status = 'Pending';


-- 27. Payment method-wise amount

SELECT
    payment_method,
    SUM(payment_amount) AS total_amount
FROM payments
GROUP BY payment_method;


-- 28. Customer-wise total spending

SELECT
    c.customer_name,
    SUM(s.sale_amount) AS total_spending
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name;


-- 29. Display artworks in descending price order

SELECT *
FROM artworks
ORDER BY price DESC;


-- 30. Update artwork availability

UPDATE artworks
SET availability_status = 'Sold'
WHERE artwork_id = 1;


-- 31. Display final artwork status

SELECT
    artwork_name,
    availability_status
FROM artworks;


-- 32. Total paid amount

SELECT SUM(payment_amount) AS total_paid_amount
FROM payments
WHERE payment_status = 'Paid';


-- 33. Total pending amount

SELECT SUM(payment_amount) AS total_pending_amount
FROM payments
WHERE payment_status = 'Pending';


-- 34. Sales report with customer and artwork

SELECT
    s.sale_id,
    c.customer_name,
    w.artwork_name,
    s.sale_date,
    s.sale_amount
FROM sales s
JOIN customers c
ON s.customer_id = c.customer_id
JOIN artworks w
ON s.artwork_id = w.artwork_id;


-- 35. Final database summary

SELECT
    (SELECT COUNT(*) FROM artists) AS total_artists,
    (SELECT COUNT(*) FROM artworks) AS total_artworks,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM exhibitions) AS total_exhibitions,
    (SELECT COUNT(*) FROM sales) AS total_sales_records,
    (SELECT SUM(sale_amount) FROM sales) AS total_sales_amount;