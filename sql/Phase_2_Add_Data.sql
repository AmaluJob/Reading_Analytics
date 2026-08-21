-- ==========================================
-- Reading Analytics Database
-- Phase 2 - Populate Database
--
-- Description:
-- Inserts sample data into all tables and
-- verifies each table after loading.
-- ==========================================

-- Insert books
INSERT INTO books
(book_id, title, author, genre, pages)
VALUES
(1, 'The Dead Husband Cookbook', 'Danielle Valentine', 'Thriller', 352),
(2, 'Blood Over Bright Haven', 'M. L. Wang', 'Fantasy', 482),
(3, 'Daisy Jones & The Six', 'Taylor Jenkins Reid', 'Historical Fiction', 368),
(4, 'The Cruel Prince', 'Holly Black', 'Fantasy', 370),
(5, 'Pride and Prejudice', 'Jane Austen', 'Classic', 400),
(6, 'The Awakening', 'Caroline Peckham & Susanne Valenti', 'Fantasy', 436),
(7, 'One Golden Summer', 'Carley Fortune', 'Romance', 385),
(8, 'The Housemaid', 'Freida McFadden', 'Thriller', 338),
(9, 'Legendary', 'Stephanie Garber', 'Fantasy', 451),
(10, 'Killers of the Flower Moon: The Osage Murders and the Birth of the FBI', 'David Grann', 'True Crime', 338);

-- Insert additional books
INSERT INTO books
(book_id, title, author, genre, pages)
VALUES
(11, 'Alchemised', 'SenLinYu', 'Fantasy', 1030),
(12, 'Yesteryear', 'Caro Claire Burke', 'Fiction', 400);

-- Verify books table
SELECT *
FROM books;

-- Insert reading status
INSERT INTO reading_status
(book_id, reading_status_id, status)
VALUES
(1, 1, 'Finished'),
(2, 2, 'Finished'),
(3, 3, 'Finished'),
(4, 4, 'Finished'),
(5, 5, 'Finished'),
(6, 6, 'Finished'),
(7, 7, 'Finished'),
(8, 8, 'Finished'),
(9, 9, 'Finished'),
(10, 10, 'Finished'),
(11, 11, 'Currently Reading'),
(12, 12, 'Want to Read');

-- Verify reading status table
SELECT *
FROM reading_status;

-- Display book IDs before inserting reading sessions
SELECT book_id, title
FROM books;

-- Insert reading sessions
INSERT INTO reading_sessions
(session_id, book_id, reading_date, pages_read, format, minutes_read)
VALUES
(1, 1, '2026-03-23', 352, 'Audiobook', 420),
(2, 2, '2026-03-17', 482, 'Audiobook', 480),
(3, 3, '2026-02-03', 368, 'Physical', 400),
(4, 4, '2025-10-01', 370, 'Physical', 410),
(5, 5, '2025-08-28', 400, 'Audiobook', 500),
(6, 6, '2025-07-11', 436, 'Physical', 490),
(7, 7, '2025-07-07', 385, 'Physical', 350),
(8, 8, '2025-02-21', 338, 'Physical', 340),
(9, 9, '2025-02-14', 451, 'Physical', 400),
(10, 10, '2025-01-22', 338, 'Physical', 390),
(11, 11, '2026-07-14', 270, 'Ebook', 360);

-- Verify reading sessions table
SELECT *
FROM reading_sessions;

-- Insert book ratings and reviews
INSERT INTO ratings
(book_id, rating_id, rating, recommendation, finish_date, review)
VALUES
(1, 1, 3.82, 1, '2026-03-31', 'I was left a little disappointed. the premise was really intriguing, and I went in with pretty high hopes. unfortunately, it was a bit slow and uneventful for me. not much really happens for quite a while, and I found myself loosing interest and skimming through it. I was expecting more horror and gore.'),
(2, 2, 4.31, 1, '2026-03-22', 'This is well written, the magic was really in depth and interesting. Definitely some heavy topics and thought provoking'),
(3, 3, 4.19, 1, '2026-03-16', 'As someone who is a big fan of oral histories of pop culture things, and as someone who gives a rousing “sign me the hell up” to Taylor Jenkins Reid writing about historical Hollywood in any way: This book is a dream.'),
(4, 4, 4.00, 0, '2025-10-15', 'Ahhh I loved this book! I literally ordered the second book immediately after finishing this one. I love how strong and bold of a character Jude is but that she still has flaws. I truly never knew where the plot was going.'),
(5, 5, 4.30, 1, '2025-09-05', '"Pride and Prejudice" by Jane Austen started off annoying me and ended up enchanting me. Up until about page one hundred I found this book vexing, frivolous and down right tedious. I now count myself as a convert to the Austen cult.');

-- Verify ratings table
SELECT *
FROM ratings;

-- Insert yearly reading goals
INSERT INTO goals
(goal_id, goal_type, target, start_date, end_date)
VALUES
(1, 'Books', 50, '2026-01-01', '2026-12-31'),
(2, 'Pages', 15000, '2026-01-01', '2026-12-31'),
(3, 'Genres Read', 5, '2026-01-01', '2026-12-31');

-- Verify goals table
SELECT *
FROM goals;