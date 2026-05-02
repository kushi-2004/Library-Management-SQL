CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    AuthorName VARCHAR(100)
);


CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255),
    AuthorID INT,
    Price DECIMAL(10, 2),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);


CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    MemberName VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);


CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    LoanDate DATE,
    Status VARCHAR(20) DEFAULT 'Borrowed',
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);


CREATE TABLE Fines (
    FineID INT AUTO_INCREMENT PRIMARY KEY,
    LoanID INT,
    FineAmount DECIMAL(10, 2),
    PaymentStatus VARCHAR(20) DEFAULT 'Unpaid',
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);


INSERT INTO Authors (AuthorName) VALUES ('Martin Wickramasinghe'), ('Kumaratunga Munidasa');
INSERT INTO Books (Title, AuthorID, Price) VALUES ('Madol Duwa', 1, 500.00), ('Hath Pana', 2, 350.00);
INSERT INTO Members (MemberName, Email, JoinDate) VALUES ('Nimal Perera', 'nimal@gmail.com', '2024-01-15');
INSERT INTO Loans (BookID, MemberID, LoanDate) VALUES (1, 1, '2024-05-10');
INSERT INTO Fines (LoanID, FineAmount) VALUES (1, 150.00);

SELECT 
    m.MemberName, 
    b.Title AS BookName, 
    l.LoanDate,
    l.Status, 
    f.FineAmount 
FROM Fines f
JOIN Loans l ON f.LoanID = l.LoanID
JOIN Members m ON l.MemberID = m.MemberID
JOIN Books b ON l.BookID = b.BookID;

SELECT * FROM Books WHERE Title LIKE '%Madol%';

UPDATE FInes SET PaymentStatus = 'Paid' WHERE FIneID = 1;

SELECT MemberName, COUNT(LoanID) AS BooksCount
FROM Members
JOIN Loans ON Members.MemberID = Loans.MemberID
GROUP BY MemberName
ORDER BY BooksCount DESC;