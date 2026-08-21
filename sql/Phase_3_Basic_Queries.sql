-- ==========================================
-- Basic Retrieval Queries
-- ==========================================

-- Show all books in alphabetical order
SELECT *
FROM books
ORDER BY title ASC;

-- Show all Fantasy books
SELECT title, genre
FROM books
WHERE genre = 'Fantasy';

-- Show books with a rating greater than 4.0
SELECT title, rating
FROM books
JOIN ratings
ON books.book_id = ratings.book_id
WHERE rating > 4.0;

-- Show books with more than 400 pages
SELECT title, pages
FROM books
WHERE pages > 400;

-- Show books that were recommended
SELECT title, recommendation
FROM books
JOIN ratings
ON books.book_id = ratings.book_id
WHERE recommendation = 1;


-- ==========================================
-- Aggregate Queries
-- ==========================================

-- Count the total number of books
SELECT COUNT(title)
FROM books;

-- Calculate the average book rating
SELECT AVG(rating)
FROM ratings;

-- Find the highest book rating
SELECT MAX(rating)
FROM ratings;

-- Find the longest book
SELECT MAX(pages)
FROM books;

-- Calculate the total number of pages in the library
SELECT SUM(pages)
FROM books;


-- ==========================================
-- Group By Queries
-- ==========================================

-- Count the number of books in each genre
SELECT COUNT(title), genre
FROM books
GROUP BY genre;

-- Calculate the average rating for each genre
SELECT AVG(rating), genre
FROM ratings
JOIN books
ON books.book_id = ratings.book_id
GROUP BY genre;

-- Count reading sessions by reading format
SELECT COUNT(title), format
FROM books
JOIN reading_sessions
ON books.book_id = reading_sessions.book_id
GROUP BY format;

-- Calculate total reading time for each format
SELECT SUM(minutes_read), format
FROM reading_sessions
GROUP BY format;


-- ==========================================
-- Join Queries
-- ==========================================

-- Show each book with its rating
SELECT title, rating
FROM books
JOIN ratings
ON books.book_id = ratings.book_id;

-- Show each book with its reading status
SELECT title, status
FROM books
JOIN reading_status
ON books.book_id = reading_status.book_id;

-- Show each book with its rating and review
SELECT title, rating, review
FROM books
JOIN ratings
ON books.book_id = ratings.book_id;

-- Show each book with its rating, status, and reading format
SELECT title, rating, status, format
FROM books
JOIN ratings
ON books.book_id = ratings.book_id
JOIN reading_sessions
ON ratings.book_id = reading_sessions.book_id
JOIN reading_status
ON reading_sessions.book_id = reading_status.book_id;