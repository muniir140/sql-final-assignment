-- 📝 library_management.sql
-- Database: Library Management System

-- 1. Create the database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- 2. Create tables

-- Table: Members
CREATE TABLE Members (
    memberID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phoneNumber VARCHAR(15)
);

-- Table: Books
CREATE TABLE Books (
    bookID INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    publishedYear YEAR,
    copiesAvailable INT NOT NULL
);

-- Table: Loans
CREATE TABLE Loans (
    loanID INT AUTO_INCREMENT PRIMARY KEY,
    memberID INT NOT NULL,
    bookID INT NOT NULL,
    loanDate DATE NOT NULL,
    returnDate DATE,
    FOREIGN KEY (memberID) REFERENCES Members(memberID),
    FOREIGN KEY (bookID) REFERENCES Books(bookID)
);

-- Table: Librarians (One-to-One relationship with Members if a member can be a librarian)
CREATE TABLE Librarians (
    librarianID INT AUTO_INCREMENT PRIMARY KEY,
    memberID INT UNIQUE NOT NULL,
    hireDate DATE NOT NULL,
    FOREIGN KEY (memberID) REFERENCES Members(memberID)
);

-- Table: Categories (for Many-to-Many relationship with Books)
CREATE TABLE Categories (
    categoryID INT AUTO_INCREMENT PRIMARY KEY,
    categoryName VARCHAR(50) UNIQUE NOT NULL
);

-- Junction Table: BookCategories (Many-to-Many relationship)
CREATE TABLE BookCategories (
    bookID INT NOT NULL,
    categoryID INT NOT NULL,
    PRIMARY KEY (bookID, categoryID),
    FOREIGN KEY (bookID) REFERENCES Books(bookID),
    FOREIGN KEY (categoryID) REFERENCES Categories(categoryID)
);

-- Table: Reservations (Optional feature for members reserving books)
CREATE TABLE Reservations (
    reservationID INT AUTO_INCREMENT PRIMARY KEY,
    memberID INT NOT NULL,
    bookID INT NOT NULL,
    reservationDate DATE NOT NULL,
    FOREIGN KEY (memberID) REFERENCES Members(memberID),
    FOREIGN KEY (bookID) REFERENCES Books(bookID)
);
