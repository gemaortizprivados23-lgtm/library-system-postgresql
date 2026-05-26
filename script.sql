---TABLE AUTHORS----
CREATE TABLE authors (
    author_id SERIAL PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL,
    nationality VARCHAR(50)
);
---TABLE CATEGORIES--
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

--TABLE PUBLISHERS----
CREATE TABLE publishers (
    publisher_id SERIAL PRIMARY KEY,
    publisher_name VARCHAR(100) NOT NULL
);

---TABLE BOOKS--
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    publication_year INT,
    stock INT,
    author_id INT,
    category_id INT,
    publisher_id INT,

    FOREIGN KEY (author_id)
    REFERENCES authors(author_id),

    FOREIGN KEY (category_id)
    REFERENCES categories(category_id),

    FOREIGN KEY (publisher_id)
    REFERENCES publishers(publisher_id)
);

--TABLE USERS--
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100)
);

--TABLE LOANS---
CREATE TABLE loans (
    loan_id SERIAL PRIMARY KEY,
    loan_date DATE,
    return_date DATE,
    user_id INT,

    FOREIGN KEY (user_id)
    REFERENCES users(user_id)
);

--TABLE LOAN_DETAILS---
CREATE TABLE loan_details (
    detail_id SERIAL PRIMARY KEY,
    loan_id INT,
    book_id INT,
    quantity INT,

    FOREIGN KEY (loan_id)
    REFERENCES loans(loan_id),

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
);


----INSERT DATA------
-- =========================================
-- INSERT DATA INTO AUTHORS TABLE
-- =========================================

INSERT INTO authors(author_name,nationality) VALUES
('Gabriel Garcia Marquez','Colombia'),
('Mario Vargas Llosa','Peru'),
('Isabel Allende','Chile'),
('Paulo Coelho','Brazil'),
('Julio Verne','France'),
('J.K Rowling','United Kingdom'),
('Stephen King','United States'),
('Miguel de Cervantes','Spain'),
('Jorge Luis Borges','Argentina'),
('Pablo Neruda','Chile');



-- =========================================
-- INSERT DATA INTO CATEGORIES TABLE
-- =========================================

INSERT INTO categories(category_name) VALUES
('Novel'),
('Horror'),
('Fantasy'),
('Romance'),
('Science Fiction'),
('Drama'),
('History'),
('Poetry'),
('Adventure'),
('Education');



-- =========================================
-- INSERT DATA INTO PUBLISHERS TABLE
-- =========================================

INSERT INTO publishers(publisher_name) VALUES
('Planeta'),
('Santillana'),
('Oceano'),
('Norma'),
('McGraw Hill'),
('Pearson'),
('Alfaguara'),
('Anaya'),
('Random House'),
('Debolsillo');



-- =========================================
-- INSERT DATA INTO BOOKS TABLE
-- =========================================

INSERT INTO books(title,publication_year,stock,author_id,category_id,publisher_id) VALUES
('One Hundred Years of Solitude',1967,5,1,1,1),
('The Time of the Hero',1963,4,2,1,2),
('The House of the Spirits',1982,6,3,1,3),
('The Alchemist',1988,7,4,4,4),
('Journey to the Center of the Earth',1864,8,5,5,5),
('Harry Potter',1997,10,6,3,6),
('IT',1986,3,7,2,7),
('Don Quixote',1605,2,8,9,8),
('Fictions',1944,4,9,8,9),
('Twenty Love Poems',1924,5,10,8,10);



-- =========================================
-- INSERT DATA INTO USERS TABLE
-- =========================================

INSERT INTO users(first_name,last_name,phone,email) VALUES
('Carlos','Martinez','7777-1111','carlos@gmail.com'),
('Ana','Lopez','7777-2222','ana@gmail.com'),
('Maria','Gomez','7777-3333','maria@gmail.com'),
('Jose','Perez','7777-4444','jose@gmail.com'),
('Luis','Hernandez','7777-5555','luis@gmail.com'),
('Marta','Rivera','7777-6666','marta@gmail.com'),
('Sofia','Ramirez','7777-7777','sofia@gmail.com'),
('Pedro','Castro','7777-8888','pedro@gmail.com'),
('Lucia','Morales','7777-9999','lucia@gmail.com'),
('Miguel','Torres','7777-0000','miguel@gmail.com');



-- =========================================
-- INSERT DATA INTO LOANS TABLE
-- =========================================

INSERT INTO loans(loan_date,return_date,user_id) VALUES
('2026-01-01','2026-01-10',1),
('2026-01-02','2026-01-11',2),
('2026-01-03','2026-01-12',3),
('2026-01-04','2026-01-13',4),
('2026-01-05','2026-01-14',5),
('2026-01-06','2026-01-15',6),
('2026-01-07','2026-01-16',7),
('2026-01-08','2026-01-17',8),
('2026-01-09','2026-01-18',9),
('2026-01-10','2026-01-19',10);



-- =========================================
-- INSERT DATA INTO LOAN_DETAILS TABLE
-- =========================================

INSERT INTO loan_details(loan_id,book_id,quantity) VALUES
(1,1,1),
(2,2,1),
(3,3,1),
(4,4,1),
(5,5,1),
(6,6,1),
(7,7,1),
(8,8,1),
(9,9,1),
(10,10,1);




-- QUERIES--

-- SHOW ALL BOOKS--
SELECT * FROM books;
SELECT * FROM authors;
SELECT * FROM loans;
SELECT * FROM categories;
SELECT * FROM publishers;
SELECT * FROM users;
SELECT * FROM loan_details;

-- SHOW BOOKS WITH AUTHORS---
SELECT books.title,
       authors.author_name
FROM books
INNER JOIN authors
ON books.author_id = authors.author_id;


-- SHOW LOANS---
SELECT users.first_name,
       loans.loan_date
FROM loans
INNER JOIN users
ON loans.user_id = users.user_id;


-- SHOW AVAILABLE BOOKS---
SELECT title,
       stock
FROM books
WHERE stock > 0;


-- COUNT BOOKS BY CATEGORY---
SELECT categories.category_name,
       COUNT(books.book_id) AS total_books
FROM books
INNER JOIN categories
ON books.category_id = categories.category_id
GROUP BY categories.category_name;


-- USERS WITH MOST LOANS---
SELECT users.first_name,
       COUNT(loans.loan_id) AS total_loans
FROM loans
INNER JOIN users
ON loans.user_id = users.user_id
GROUP BY users.first_name;