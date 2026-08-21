library(ggplot2)
library(dplyr)
library(DBI)
library(RSQLite)

con = dbConnect(SQLite(), "/Users/amalujob/Desktop/Reading_Analytics/data/reading_analytics.db")

dbListTables(con)

books = dbReadTable(con, "books")
ratings = dbReadTable(con, "ratings")
reading_sessions = dbReadTable(con, "reading_sessions")
reading_status = dbReadTable(con, "reading_status")
goals = dbReadTable(con, "goals")

head(books)
dim(books)
str(books)