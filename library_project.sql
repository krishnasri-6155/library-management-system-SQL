-- LIBRARY MANAGEMENT SYSTEM PROJECT

CREATE DATABASE library_db;
USE library_db;

-- BOOKS TABLE
CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL
);

-- MEMBERS TABLE
CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    membership_date DATE
);

-- BORROW RECORDS TABLE
CREATE TABLE borrow_records (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    borrow_date DATE,
    return_date DATE,
    status VARCHAR(20),

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);

-- SAMPLE DATA INSERTS
INSERT INTO books (title, author, genre, total_copies, available_copies)
VALUES
('Harry Potter', 'J.K. Rowling', 'Fantasy', 10, 10),
('The Alchemist', 'Paulo Coelho', 'Fiction', 5, 5),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 7, 7),
('Atomic Habits', 'James Clear', 'Self-Help', 8, 8);

INSERT INTO members (name, email, phone, membership_date)
VALUES
('Lalitha', 'lalitha@gmail.com', '9876543210', '2024-01-10'),
('Kameswari', 'kameswari@gmail.com', '9876541230', '2023-12-05'),
('Krishna', 'krishna@gmail.com', '9123456789', '2024-02-14');

INSERT INTO borrow_records (member_id, book_id, borrow_date, return_date, status)
VALUES
(1, 1, '2024-02-01', NULL, 'Borrowed'),
(2, 2, '2024-02-05', '2024-02-15', 'Returned'),
(3, 3, '2024-02-10', NULL, 'Borrowed');
