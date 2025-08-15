-- Create Authors table
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Country VARCHAR(50)
);

-- Create Books table
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    AuthorID INT,
    PublishedYear INT,
    Genre VARCHAR(50),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- Insert sample authors
INSERT INTO Authors VALUES (1, 'J.K. Rowling', 'United Kingdom');
INSERT INTO Authors VALUES (2, 'George Orwell', 'United Kingdom');
INSERT INTO Authors VALUES (3, 'Haruki Murakami', 'Japan');

-- Insert sample books
INSERT INTO Books VALUES (101, 'Harry Potter and the Sorcerer''s Stone', 1, 1997, 'Fantasy');
INSERT INTO Books VALUES (102, '1984', 2, 1949, 'Dystopian');
INSERT INTO Books VALUES (103, 'Kafka on the Shore', 3, 2002, 'Magical Realism');

-- Query to get books with their authors
SELECT Books.Title, Authors.Name AS Author, Books.PublishedYear, Books.Genre
FROM Books
JOIN Authors ON Books.AuthorID = Authors.AuthorID;
