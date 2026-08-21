-- ==========================================
-- Advanced SQL Queries
-- ==========================================

-- Display the top three highest-rated books
SELECT title, rating
FROM books
JOIN ratings
ON books.book_id = ratings.book_id
ORDER BY rating DESC
LIMIT 3;

-- Display books with ratings above the overall average rating
SELECT title, rating
FROM books
JOIN ratings
ON books.book_id = ratings.book_id
WHERE rating >
(
    SELECT AVG(rating)
    FROM ratings
);

-- Calculate the average rating for each genre and sort from highest to lowest
SELECT AVG(rating), genre
FROM ratings
JOIN books
ON ratings.book_id = books.book_id
GROUP BY genre
ORDER BY AVG(rating) DESC;

-- Count the number of books marked as finished
SELECT COUNT(status)
FROM reading_status
WHERE status = 'Finished';

-- Display the yearly book reading goal
SELECT target
FROM goals
WHERE goal_type = 'Books';

-- Compare completed books to the yearly reading goal
SELECT
    goals.target AS book_goal,
    COUNT(reading_status.book_id) AS books_finished
FROM goals
JOIN reading_status
WHERE goals.goal_type = 'Books'
AND reading_status.status = 'Finished';