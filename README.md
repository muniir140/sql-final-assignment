# 📚 Library Management System Database

## 📝 Overview
This project implements a **Library Management System** database using MySQL.  
The database is designed to manage **members, books, loans, librarians, categories, and reservations**, supporting typical library operations efficiently and maintaining data integrity through relational design principles.

---

## 🎯 Learning Objectives
- Design and implement relational databases with proper **table structures and relationships**.
- Apply **primary keys, foreign keys, and constraints** to enforce data integrity.
- Handle **one-to-one, one-to-many, and many-to-many relationships**.
- Practice creating **junction tables** to manage many-to-many associations.
- Gain experience in designing a real-world database system for a library.

---

## 📋 Database Components

### 1. Database
- **Database Name:** `LibraryDB`

### 2. Tables and Relationships

#### **Members**
- Stores library members.
- Columns: `memberID`, `firstName`, `lastName`, `email`, `phoneNumber`
- `memberID` is the primary key; `email` is unique.

#### **Books**
- Stores book information.
- Columns: `bookID`, `title`, `author`, `isbn`, `publishedYear`, `copiesAvailable`
- `bookID` is the primary key; `isbn` is unique.

#### **Loans**
- Tracks book loans by members.
- Columns: `loanID`, `memberID`, `bookID`, `loanDate`, `returnDate`
- Foreign keys: `memberID` → `Members.memberID`, `bookID` → `Books.bookID`

#### **Librarians**
- Stores librarian information; assumes a member can be a librarian.
- Columns: `librarianID`, `memberID`, `hireDate`
- `memberID` is unique and references `Members.memberID`

#### **Categories**
- Stores book categories for classification.
- Columns: `categoryID`, `categoryName` (unique)

#### **BookCategories** (Junction Table)
- Manages **many-to-many relationship** between Books and Categories.
- Columns: `bookID`, `categoryID`
- Composite primary key: (`bookID`, `categoryID`)
- Foreign keys: `bookID` → `Books.bookID`, `categoryID` → `Categories.categoryID`

#### **Reservations**
- Optional table for members reserving books.
- Columns: `reservationID`, `memberID`, `bookID`, `reservationDate`
- Foreign keys: `memberID` → `Members.memberID`, `bookID` → `Books.bookID`

---

## ⚙️ Features
- Supports **adding, updating, and tracking members and books**.
- Tracks **loan and return dates** for books.
- Supports **reserving books** before they are loaned.
- Maintains **librarian records** linked to members.
- Categorizes books using a **many-to-many relationship**.

---

## 💻 Requirements
- MySQL or compatible relational database management system.
- Basic knowledge of SQL (CREATE, INSERT, PRIMARY KEY, FOREIGN KEY, JOINs).

---

## 🛠️ How to Use
1. Create the database using:
```sql
CREATE DATABASE LibraryDB;
USE LibraryDB;
