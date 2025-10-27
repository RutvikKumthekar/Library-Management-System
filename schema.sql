-- Create database Library_DB
CREATE DATABASE Library_DB;

USE Library_DB;

-- Create table "Authors"
CREATE TABLE Authors (
  AuthorID INT PRIMARY KEY IDENTITY(1,1),
  AuthorName VARCHAR(100),
  Country VARCHAR(50)
  );

-- Create table "Books"
CREATE TABLE Books (
  BookID INT PRIMARY KEY IDENTITY(1,1),
  Title VARCHAR(150),
  AuthorID INT,
  Genre VARCHAR(50),
  Publisher VARCHAR(100),
  YearPublished INT,
  ISBN VARCHAR(20) UNIQUE,
  CopiesAvailable INT,
  FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- Create table "Members"
CREATE TABLE Members (
  MemberID INT PRIMARY KEY IDENTITY(1,1),
  Name VARCHAR(100),
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(15),
  MembershipDate DATE
);

-- Create table "Loans"
CREATE TABLE Loans (
  LoanID INT PRIMARY KEY IDENTITY(1,1),
  BookID INT,
  MemberID INT,
  LoanDate DATE,
  DueDate DATE,
  ReturnDate DATE,
  FOREIGN KEY (BookID) REFERENCES Books(BookID),
  FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);
