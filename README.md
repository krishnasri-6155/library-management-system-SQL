# Library Management System (SQL Project)

This project is a simple **Library Management System** built entirely using SQL.  
You can use this project for your **resume**, **GitHub**, or **SQL learning practice**.

## 📌 Features
- Manage books, members, and borrowing records
- Track available and borrowed books
- Identify overdue books
- Generate useful analytical reports using SQL queries

## 📁 Files Included
- `library_project.sql` → Complete SQL code (database, tables, data, queries)
- `ERD.txt` → Text-based ER diagram
- This README file

## ▶ How to Run
You can run this project on:
- MySQL Workbench  
- XAMPP phpMyAdmin  
- VS Code (SQLTools extension)  
- Online SQL editors like DBFiddle / OneCompiler  

## 📘 ER Diagram (Text)
```
   MEMBERS                      BOOKS
   ---------                    ---------
   member_id  PK                book_id PK
   name                          title
   email                         author
   phone                         genre
   membership_date              total_copies
                                available_copies

             BORROW_RECORDS
             ------------------
             borrow_id PK
             member_id FK → MEMBERS.member_id
             book_id   FK → BOOKS.book_id
             borrow_date
             return_date
             status
```

## ✔ Author
Lalitha  
Fully guided by SQL + GitHub assistant

Enjoy learning SQL! 🚀
