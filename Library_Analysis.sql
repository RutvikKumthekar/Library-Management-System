--1. Number of registered members
SELECT COUNT(*) AS total_members
FROM members;

--2. Number of books 
SELECT COUNT(*) AS total_books
FROM books;

-- 3.Total Books Available 
SELECT SUM(CopiesAvailable) AS TotalBooksAvailable
FROM Books;

SELECT Title, CopiesAvailable
FROM Books
ORDER BY CopiesAvailable DESC;

-- 4. Books Currently Borrowed
SELECT b.Title AS BookTitle, m.Name AS Borrower, l.LoanDate, l.DueDate
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
JOIN Members m ON l.MemberID = m.MemberID
WHERE l.ReturnDate IS NULL;

-- 5.Overdue Books
SELECT b.Title AS BookTitle, m.Name AS Borrower, l.DueDate,
       DATEDIFF(DAY, l.DueDate, GETDATE()) AS DaysOverdue
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
JOIN Members m ON l.MemberID = m.MemberID
WHERE l.ReturnDate IS NULL
  AND l.DueDate < GETDATE();

-- 6. Most Borrowed Books
SELECT b.Title AS BookTitle, COUNT(*) AS TimesBorrowed
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
GROUP BY b.Title
ORDER BY TimesBorrowed DESC;

-- 7.Most Active Members
SELECT m.Name AS MemberName, COUNT(*) AS TotalLoans
FROM Loans l
JOIN Members m ON l.MemberID = m.MemberID
GROUP BY m.Name
ORDER BY TotalLoans DESC;

-- 8. Books Borrowed by Each Member
SELECT m.Name AS MemberName, b.Title AS BookTitle, l.LoanDate, l.DueDate, l.ReturnDate
FROM Loans l
JOIN Members m ON l.MemberID = m.MemberID
JOIN Books b ON l.BookID = b.BookID
ORDER BY m.Name, l.LoanDate;

-- 9.Number of Books Borrowed Per Month
SELECT FORMAT(LoanDate,'yyyy-MM') AS Month, COUNT(*) AS BooksBorrowed
FROM Loans
GROUP BY FORMAT(LoanDate,'yyyy-MM')
ORDER BY Month;

-- 10. Count of Books Per Author
SELECT a.AuthorName, COUNT(b.BookID) AS TotalBooks
FROM Books b
JOIN Authors a ON b.AuthorID = a.AuthorID
GROUP BY a.AuthorName
ORDER BY TotalBooks DESC;

-- 11.Books Never Borrowed
SELECT b.Title AS BookTitle
FROM Books b
LEFT JOIN Loans l ON b.BookID = l.BookID
WHERE l.LoanID IS NULL;

-- 12.Members with Overdue Books
SELECT DISTINCT m.Name AS MemberName
FROM Loans l
JOIN Members m ON l.MemberID = m.MemberID
WHERE l.ReturnDate IS NULL
  AND l.DueDate < GETDATE();

-- 13.Average Loan Duration Per Book
SELECT b.Title AS BookTitle, 
       AVG(DATEDIFF(DAY, l.LoanDate, ISNULL(l.ReturnDate, GETDATE()))) AS AvgLoanDays
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
GROUP BY b.Title
ORDER BY AvgLoanDays DESC;

-- 14.Count active loans per member:
SELECT MemberID, COUNT(*) AS ActiveLoans
FROM Loans
WHERE ReturnDate IS NULL
GROUP BY MemberID;

-- 15. Create View - Borrowed Books
CREATE VIEW BorrowedBooks AS
SELECT 
  l.LoanID, b.Title AS BookTitle, m.Name AS Borrower, 
  l.LoanDate, l.DueDate, l.ReturnDate
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
JOIN Members m ON l.MemberID = m.MemberID;

-- 16. Create View - Overdue Books
CREATE VIEW OverdueBooks AS
SELECT b.Title AS BookTitle, 
       m.Name AS Borrower,
       l.DueDate,
       DATEDIFF(DAY, l.DueDate, GETDATE()) AS DaysOverdue
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
JOIN Members m ON l.MemberID = m.MemberID
WHERE l.ReturnDate IS NULL
  AND l.DueDate < GETDATE();

-- 17. Auto-update available copies when a loan is made
CREATE TRIGGER trg_AfterLoanInsert
ON Loans
AFTER INSERT
AS
BEGIN
    UPDATE b
    SET b.CopiesAvailable = b.CopiesAvailable - 1
    FROM Books b
    INNER JOIN inserted i ON b.BookID = i.BookID;
END;

-- 18. Update copies when a book is returned
CREATE TRIGGER trg_AfterLoanUpdate
ON Loans
AFTER UPDATE
AS
BEGIN
    -- Only update books where ReturnDate was NULL before and is now NOT NULL
    UPDATE b
    SET b.CopiesAvailable = b.CopiesAvailable + 1
    FROM Books b
    INNER JOIN inserted i ON b.BookID = i.BookID
    INNER JOIN deleted d ON d.LoanID = i.LoanID
    WHERE d.ReturnDate IS NULL AND i.ReturnDate IS NOT NULL;
END;


