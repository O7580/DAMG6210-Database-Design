CREATE TABLE AUTHORS (
    AuthorID INTEGER PRIMARY KEY,
    AuthorName VARCHAR2(50),
    Nationality VARCHAR2(50)
);

CREATE TABLE BOOKS (
    BookID INTEGER PRIMARY KEY,
    Title VARCHAR2(100),
    ISBN VARCHAR2(20),
    PublicationYear INTEGER,
    AuthorID INTEGER,
    FOREIGN KEY (AuthorID) REFERENCES AUTHORS(AuthorID)
);

INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (1, 'J.K. Rowling', 'British');
INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (2, 'George Orwell', 'British');
INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (3, 'Agatha Christie', 'British');
INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (4, 'J.R.R. Tolkien', 'British');
INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (5, 'Harper Lee', 'American');
INSERT INTO AUTHORS (AuthorID, AuthorName, Nationality) VALUES (6, 'F. Scott Fitzgerald', 'American');

INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (1, 'Harry Potter and the Sorcerer''s Stone', '978-0439554930', 1997, 1);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (2, '1984', '978-0451524935', 1949, 2);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (3, 'Murder on the Orient Express', '978-0062073495', 1934, 3);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (4, 'The Hobbit', '978-0345534835', 1937, 4);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (5, 'To Kill a Mockingbird', '978-0061120084', 1960, 5);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (6, 'The Great Gatsby', '978-0743273565', 1925, 6);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (7, 'Harry Potter and the Chamber of Secrets', '978-0439554930', 1998, 1);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (8, 'Animal Farm', '978-0451524935', 1945, 2);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (9, 'Death on the Nile', '978-0062073495', 1937, 3);
INSERT INTO BOOKS (BookID, Title, ISBN, PublicationYear, AuthorID) VALUES (10, 'The Lord of the Rings', '978-0345534835', 1954, 4);

SELECT a.AuthorName, b.Title AS "Book Title", b.ISBN, b.PublicationYear
FROM AUTHORS a
JOIN BOOKS b ON a.AuthorID = b.AuthorID
WHERE b.PublicationYear <= 1960
ORDER BY a.AuthorName ASC;

CREATE TABLE CUSTOMERS (
    customer_id NUMBER(10) PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    phone_number VARCHAR2(20) NOT NULL
);

CREATE TABLE ORDERS (
    order_id NUMBER(10) PRIMARY KEY,
    customer_id NUMBER(10) NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMBER(10,2) NOT NULL,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES CUSTOMERS(customer_id)
);

INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (1, 'John', 'Doe', 'johndoe@email.com', '555-555-5555');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (2, 'Jane', 'Smith', 'janesmith@email.com', '666-666-6666');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (3, 'Peter', 'Jones', 'peterjones@email.com', '777-777-7777');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (4, 'Mary', 'Brown', 'marybrown@email.com', '888-888-8888');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (5, 'David', 'Williams', 'davidwilliams@email.com', '999-999-9999');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (6, 'Susan', 'Miller', 'susanmiller@email.com', '111-111-1111');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (7, 'Michael', 'Taylor', 'michaeltaylor@email.com', '222-222-2222');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (8, 'Karen', 'Anderson', 'karenanderson@email.com', '333-333-3333');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (9, 'Mark', 'Thomas', 'markthomas@email.com', '444-444-4444');
INSERT INTO CUSTOMERS (customer_id, first_name, last_name, email, phone_number) VALUES (10, 'Elizabeth', 'Wilson', 'elizabethwilson@email.com', '555-555-5555');


INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (1, 1, TO_DATE('2023-10-04', 'YYYY-MM-DD'), 100.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (2, 2, TO_DATE('2023-10-05', 'YYYY-MM-DD'), 50.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (3, 3, TO_DATE('2023-10-06', 'YYYY-MM-DD'), 120.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (4, 4, TO_DATE('2023-10-07', 'YYYY-MM-DD'), 75.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (5, 5, TO_DATE('2023-10-08', 'YYYY-MM-DD'), 80.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (6, 6, TO_DATE('2023-10-09', 'YYYY-MM-DD'), 150.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (7, 7, TO_DATE('2023-10-10', 'YYYY-MM-DD'), 200.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (8, 8, TO_DATE('2023-10-11', 'YYYY-MM-DD'), 110.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (9, 9, TO_DATE('2023-10-12', 'YYYY-MM-DD'), 60.00);
INSERT INTO ORDERS (order_id, customer_id, order_date, total_amount) VALUES (10, 10, TO_DATE('2023-10-13', 'YYYY-MM-DD'), 90.00);

WITH RecentOrders AS (
    SELECT 
        o.customer_id,
        o.order_id,
        o.order_date,
        o.total_amount,
        RANK() OVER (PARTITION BY o.customer_id ORDER BY o.order_date DESC) AS rank
    FROM ORDERS o
    WHERE o.order_date >= TO_DATE('2023-10-14', 'YYYY-MM-DD') - 30
),
AvgOrderAmount AS (
    SELECT 
        customer_id,
        AVG(total_amount) AS average_order_amount
    FROM ORDERS
    WHERE order_date >= TO_DATE('2023-10-14', 'YYYY-MM-DD') - 30
    GROUP BY customer_id
)
SELECT 
    r.customer_id,
    r.order_id,
    TO_CHAR(r.order_date, 'YYYY-MM-DD') AS order_date,
    TO_CHAR(a.average_order_amount, '999.99') AS average_order_amount
FROM RecentOrders r
JOIN AvgOrderAmount a ON r.customer_id = a.customer_id
WHERE r.rank = 1
ORDER BY r.customer_id;

