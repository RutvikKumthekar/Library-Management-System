
INSERT INTO Authors (AuthorName, Country) 
VALUES
('J.K. Rowling', 'UK'),
('George Orwell', 'UK'),
('R.K. Narayan', 'India'),
('Agatha Christie', 'UK'),
('Chetan Bhagat', 'India'),
('Mark Twain', 'USA'),
('Ernest Hemingway', 'USA'),
('Jane Austen', 'UK'),
('Charles Dickens', 'UK'),
('Paulo Coelho', 'Brazil'),
('Stephen King', 'USA'),
('Leo Tolstoy', 'Russia'),
('Fyodor Dostoevsky', 'Russia'),
('Haruki Murakami', 'Japan'),
('Khaled Hosseini', 'Afghanistan'),
('J.R.R. Tolkien', 'UK'),
('Dan Brown', 'USA'),
('Arundhati Roy', 'India'),
('Ruskin Bond', 'India'),
('Ravinder Singh', 'India'),
('John Green', 'USA'),
('William Shakespeare', 'UK'),
('Arthur Conan Doyle', 'UK'),
('George R.R. Martin', 'USA'),
('Jeffrey Archer', 'UK'),
('Nicholas Sparks', 'USA'),
('Isaac Asimov', 'Russia'),
('Albert Camus', 'France'),
('Virginia Woolf', 'UK'),
('Oscar Wilde', 'Ireland'),
('Enid Blyton', 'UK'),
('Satyajit Ray', 'India'),
('Amish Tripathi', 'India'),
('Sudha Murthy', 'India'),
('Vikram Seth', 'India'),
('Neil Gaiman', 'UK'),
('J.D. Salinger', 'USA'),
('Douglas Adams', 'UK'),
('Rick Riordan', 'USA'),
('John Grisham', 'USA'),
('Toni Morrison', 'USA'),
('Gabriel García Márquez', 'Colombia'),
('Erich Segal', 'USA'),
('E.B. White', 'USA'),
('Arthur C. Clarke', 'UK'),
('Salman Rushdie', 'India'),
('Michael Crichton', 'USA'),
('Stephen Hawking', 'UK'),
('Michelle Obama', 'USA'),
('Malala Yousafzai', 'Pakistan');

SELECT * FROM Authors;

INSERT INTO Books (Title, AuthorID, Genre, Publisher, YearPublished, ISBN, CopiesAvailable) 
VALUES
('Harry Potter and the Sorcerers Stone', 1, 'Fantasy', 'Bloomsbury', 1997, '9780747532743', 5),
('1984', 2, 'Dystopian', 'Secker & Warburg', 1949, '9780451524935', 4),
('Malgudi Days', 3, 'Fiction', 'Indian Thought', 1943, '9788175300044', 3),
('Murder on the Orient Express', 4, 'Mystery', 'Collins Crime Club', 1934, '9780062693662', 4),
('Five Point Someone', 5, 'Drama', 'Rupa Publications', 2004, '9788129104595', 5),
('Adventures of Huckleberry Finn', 6, 'Adventure', 'Chatto & Windus', 1884, '9780486280615', 3),
('The Old Man and the Sea', 7, 'Classic', 'Charles Scribner', 1952, '9780684801223', 6),
('Pride and Prejudice', 8, 'Romance', 'T. Egerton', 1813, '9780141199078', 7),
('Oliver Twist', 9, 'Classic', 'Bentley', 1838, '9780141439747', 2),
('The Alchemist', 10, 'Philosophy', 'HarperOne', 1988, '9780062315007', 6),
('The Shining', 11, 'Horror', 'Doubleday', 1977, '9780307743657', 3),
('War and Peace', 12, 'Historical', 'The Russian Messenger', 1869, '9780199232765', 2),
('Crime and Punishment', 13, 'Psychological', 'The Russian Messenger', 1866, '9780140449136', 4),
('Kafka on the Shore', 14, 'Fiction', 'Shinchosha', 2002, '9781400079278', 3),
('The Kite Runner', 15, 'Drama', 'Riverhead Books', 2003, '9781594631931', 4),
('The Hobbit', 16, 'Fantasy', 'Allen & Unwin', 1937, '9780547928227', 6),
('The Da Vinci Code', 17, 'Thriller', 'Doubleday', 2003, '9780307474278', 5),
('The God of Small Things', 18, 'Fiction', 'IndiaInk', 1997, '9780679457312', 2),
('The Blue Umbrella', 19, 'Children', 'Penguin India', 1974, '9780143333494', 3),
('I Too Had a Love Story', 20, 'Romance', 'Penguin India', 2008, '9780143418764', 2),
('The Fault in Our Stars', 21, 'Romance', 'Dutton Books', 2012, '9780525478812', 5),
('Hamlet', 22, 'Tragedy', 'N/A', 1603, '9780199535819', 6),
('Sherlock Holmes: A Study in Scarlet', 23, 'Detective', 'Ward Lock', 1887, '9780451528018', 5),
('A Game of Thrones', 24, 'Fantasy', 'Bantam Books', 1996, '9780553593716', 7),
('Kane and Abel', 25, 'Drama', 'Hodder & Stoughton', 1979, '9781447229550', 4),
('The Notebook', 26, 'Romance', 'Warner Books', 1996, '9780446605236', 3),
('Foundation', 27, 'Science Fiction', 'Gnome Press', 1951, '9780553293357', 2),
('The Stranger', 28, 'Philosophy', 'Gallimard', 1942, '9780679720201', 3),
('Mrs Dalloway', 29, 'Modernist', 'Hogarth Press', 1925, '9780156628709', 5),
('The Picture of Dorian Gray', 30, 'Classic', 'Ward Lock', 1890, '9780141439570', 3),
('Famous Five: Treasure Island', 31, 'Adventure', 'Hodder', 1942, '9780340681060', 6),
('Feluda Stories', 32, 'Detective', 'Ananda Publishers', 1965, '9788174370819', 5),
('The Immortals of Meluha', 33, 'Mythology', 'Westland', 2010, '9789380658742', 3),
('Wise and Otherwise', 34, 'Inspirational', 'Penguin India', 2002, '9780143332480', 4),
('A Suitable Boy', 35, 'Drama', 'HarperCollins', 1993, '9781857990881', 3),
('American Gods', 36, 'Fantasy', 'HarperCollins', 2001, '9780380789030', 2),
('Catcher in the Rye', 37, 'Fiction', 'Little, Brown', 1951, '9780316769488', 5),
('The Hitchhikers Guide to the Galaxy', 38, 'Comedy', 'Pan Books', 1979, '9780330508537', 6),
('Percy Jackson: Lightning Thief', 39, 'Fantasy', 'Disney Hyperion', 2005, '9780786838653', 8),
('The Firm', 40, 'Thriller', 'Doubleday', 1991, '9780385416344', 5),
('Beloved', 41, 'Historical', 'Knopf', 1987, '9781400033416', 3),
('One Hundred Years of Solitude', 42, 'Magical Realism', 'Harper & Row', 1967, '9780060883287', 4),
('Love Story', 43, 'Romance', 'Harper & Row', 1970, '9780679723059', 5),
('Charlottes Web', 44, 'Children', 'Harper & Brothers', 1952, '9780064400558', 6),
('2001: A Space Odyssey', 45, 'Science Fiction', 'New American Library', 1968, '9780451457997', 5),
('Midnight’s Children', 46, 'Fiction', 'Jonathan Cape', 1981, '9780099578512', 4),
('Jurassic Park', 47, 'Science Fiction', 'Knopf', 1990, '9780345538987', 5),
('A Brief History of Time', 48, 'Science', 'Bantam', 1988, '9780553380163', 4),
('Becoming', 49, 'Biography', 'Crown Publishing', 2018, '9781524763138', 6),
('I Am Malala', 50, 'Autobiography', 'Little, Brown', 2013, '9780316322409', 5);

SELECT * FROM Books;

INSERT INTO Members (Name, Email, Phone, MembershipDate) 
VALUES
('Aarav Patel', 'aarav@mail.com', '9876543201', '2023-01-05'),
('Priya Sharma', 'priya@mail.com', '9876543202', '2023-02-10'),
('Rohan Mehta', 'rohan@mail.com', '9876543203', '2023-03-15'),
('Sneha Nair', 'sneha@mail.com', '9876543204', '2023-04-20'),
('Vikram Rao', 'vikram@mail.com', '9876543205', '2023-05-25'),
('Aditi Singh', 'aditi@mail.com', '9876543206', '2023-06-30'),
('Kunal Desai', 'kunal@mail.com', '9876543207', '2023-07-10'),
('Nisha Reddy', 'nisha@mail.com', '9876543208', '2023-08-18'),
('Ravi Menon', 'ravi@mail.com', '9876543209', '2023-09-12'),
('Tanya Jain', 'tanya@mail.com', '9876543210', '2023-10-02'),
('Suresh Iyer', 'suresh@mail.com', '9876543211', '2023-10-08'),
('Manisha Kapoor', 'manisha@mail.com', '9876543212', '2023-10-10'),
('Aarohi Bhat', 'aarohi@mail.com', '9876543213', '2023-10-12'),
('Nikhil Verma', 'nikhil@mail.com', '9876543214', '2023-10-13'),
('Meera Joshi', 'meera@mail.com', '9876543215', '2023-10-14'),
('Ritesh Chauhan', 'ritesh@mail.com', '9876543216', '2023-10-15'),
('Ananya Gupta', 'ananya@mail.com', '9876543217', '2023-10-16'),
('Kabir Khan', 'kabir@mail.com', '9876543218', '2023-10-17'),
('Pooja Das', 'pooja@mail.com', '9876543219', '2023-10-18'),
('Rohan Patil', 'rohanp@mail.com', '9876543220', '2023-10-19'),
('Deepa Sinha', 'deepa@mail.com', '9876543221', '2023-10-20'),
('Harish Pandey', 'harish@mail.com', '9876543222', '2023-10-21'),
('Lakshmi Rao', 'lakshmi@mail.com', '9876543223', '2023-10-22'),
('Rajesh Yadav', 'rajesh@mail.com', '9876543224', '2023-10-23'),
('Nidhi Bansal', 'nidhi@mail.com', '9876543225', '2023-10-24'),
('Pranav Jain', 'pranav@mail.com', '9876543226', '2023-10-25'),
('Swati Agarwal', 'swati@mail.com', '9876543227', '2023-10-26'),
('Tanmay Shah', 'tanmay@mail.com', '9876543228', '2023-10-27'),
('Diya Bhattacharya', 'diya@mail.com', '9876543229', '2023-10-28'),
('Kiran Nair', 'kiran@mail.com', '9876543230', '2023-10-29'),
('Neel Deshmukh', 'neel@mail.com', '9876543231', '2023-10-30'),
('Sanjana Raut', 'sanjana@mail.com', '9876543232', '2023-10-31'),
('Rohit Bhatia', 'rohit@mail.com', '9876543233', '2023-11-01'),
('Isha Kaur', 'isha@mail.com', '9876543234', '2023-11-02'),
('Aditya Singh', 'aditya@mail.com', '9876543235', '2023-11-03'),
('Aman Yadav', 'aman@mail.com', '9876543236', '2023-11-04'),
('Tina Patel', 'tina@mail.com', '9876543237', '2023-11-05'),
('Raj Malhotra', 'raj@mail.com', '9876543238', '2023-11-06'),
('Sahil Kapoor', 'sahil@mail.com', '9876543239', '2023-11-07'),
('Vani Reddy', 'vani@mail.com', '9876543240', '2023-11-08'),
('Rekha Pillai', 'rekha@mail.com', '9876543241', '2023-11-09'),
('Manav Jain', 'manav@mail.com', '9876543242', '2023-11-10'),
('Nina DSouza', 'nina@mail.com', '9876543243', '2023-11-11'),
('Anil Sethi', 'anil@mail.com', '9876543244', '2023-11-12'),
('Bhavana Singh', 'bhavana@mail.com', '9876543245', '2023-11-13'),
('Yashwant Rao', 'yash@mail.com', '9876543246', '2023-11-14'),
('Divya Patel', 'divya@mail.com', '9876543247', '2023-11-15'),
('Farhan Ali', 'farhan@mail.com', '9876543248', '2023-11-16'),
('Gauri Mehta', 'gauri@mail.com', '9876543249', '2023-11-17'),
('Imran Khan', 'imran@mail.com', '9876543250', '2023-11-18');

SELECT * FROM Members;

INSERT INTO Loans (BookID, MemberID, LoanDate, DueDate, ReturnDate) 
VALUES
(1, 1, '2025-09-25', '2025-10-10', NULL),          -- Overdue
(2, 2, '2025-09-20', '2025-10-05', '2025-10-03'),  -- Returned early
(3, 3, '2025-10-01', '2025-10-15', NULL),          -- Current
(4, 4, '2025-09-28', '2025-10-12', '2025-10-11'),  -- Returned
(5, 5, '2025-10-05', '2025-10-20', NULL),          -- Current
(6, 6, '2025-10-07', '2025-10-21', NULL),          -- Current
(7, 7, '2025-09-10', '2025-09-25', '2025-09-26'),  -- Slightly late
(8, 8, '2025-09-15', '2025-09-30', '2025-09-28'),  -- Returned
(9, 9, '2025-10-02', '2025-10-17', NULL),          -- Current
(10, 10, '2025-09-18', '2025-10-03', NULL),        -- Overdue
(11, 11, '2025-10-01', '2025-10-15', '2025-10-13'),-- Returned
(12, 12, '2025-09-12', '2025-09-27', '2025-09-25'),-- Returned
(13, 13, '2025-10-05', '2025-10-20', NULL),        -- Current
(14, 14, '2025-09-28', '2025-10-12', NULL),        -- Overdue
(15, 15, '2025-09-30', '2025-10-14', '2025-10-10'),-- Returned
(16, 16, '2025-10-03', '2025-10-18', NULL),        -- Current
(17, 17, '2025-09-25', '2025-10-10', NULL),        -- Overdue
(18, 18, '2025-09-20', '2025-10-05', '2025-10-04'),-- Returned
(19, 19, '2025-10-04', '2025-10-19', NULL),        -- Current
(20, 20, '2025-10-05', '2025-10-20', NULL),        -- Current
(21, 21, '2025-09-26', '2025-10-11', '2025-10-09'),-- Returned
(22, 22, '2025-09-15', '2025-09-30', NULL),        -- Overdue
(23, 23, '2025-10-01', '2025-10-16', NULL),        -- Current
(24, 24, '2025-09-27', '2025-10-12', '2025-10-10'),-- Returned
(25, 25, '2025-09-28', '2025-10-13', NULL);        -- Overdue

SELECT * FROM Loans;