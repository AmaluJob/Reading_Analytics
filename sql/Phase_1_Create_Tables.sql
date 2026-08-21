-- ==========================================
-- Reading Analytics Database
-- Phase 1 - Create Database Schema
--
-- Description:
-- Creates all tables used in the Reading
-- Analytics SQLite database.
-- ==========================================

-- Create books table
CREATE TABLE IF NOT EXISTS books (
book_id INTEGER PRIMARY KEY,
title TEXT NOT NULL,
author TEXT NOT NULL,
genre TEXT,
pages INTEGER
);

-- Create reading sessions table
CREATE TABLE IF NOT EXISTS reading_sessions (
session_id INTEGER PRIMARY KEY,
book_id INTEGER NOT NULL,
reading_date DATE,
pages_read INTEGER NOT NULL,
format TEXT NOT NULL,
minutes_read INTEGER NOT NULL
);

-- Create ratings table
CREATE TABLE IF NOT EXISTS ratings (
book_id INTEGER NOT NULL,
rating_id INTEGER PRIMARY KEY NOT NULL,
rating REAL NOT NULL,
recommendation BOOLEAN,
finish_date DATE,
review TEXT
);

-- Create reading goals table
CREATE TABLE IF NOT EXISTS goals (
goal_id INTEGER PRIMARY KEY,
goal_type TEXT NOT NULL,
target INTEGER NOT NULL,
start_date DATE NOT NULL,
end_date DATE NOT NULL
);

-- Create reading status table
CREATE TABLE IF NOT EXISTS reading_status (
book_id INTEGER NOT NULL,
reading_status_id INTEGER PRIMARY KEY,
status TEXT NOT NULL
);