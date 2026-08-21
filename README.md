# Reading Analytics

## Project Overview

This project analyzes a personal reading dataset using SQL and R. A SQLite database was designed and populated to store information about books, reading sessions, ratings, reading status, and annual reading goals.

The project demonstrates a complete data analytics workflow, from database creation and querying to exploratory analysis and visualization in R.

## Objectives

- Design and populate a relational SQLite database
- Use SQL to query and analyze reading data
- Use R and dplyr for exploratory data analysis
- Create visualizations using ggplot2
- Track reading progress toward annual goals

## Tools & Technologies

- SQL
- SQLite
- R
- RStudio
- RSQLite
- DBI
- dplyr
- ggplot2
- GitHub

## Database Structure

The SQLite database contains five tables:

- `books` — book title, author, genre, and page count
- `reading_sessions` — reading date, pages read, format, and reading time
- `ratings` — book ratings, recommendations, reviews, and completion dates
- `reading_status` — current reading status for each book
- `goals` — annual reading goals and targets

## SQL Analysis

SQL was used to:

- Sort and filter books
- Analyze books by genre
- Calculate average and maximum ratings
- Calculate total pages
- Count books by genre
- Analyze reading formats
- Join book, rating, reading session, and status information
- Identify highly rated books
- Compare ratings against the overall average
- Track progress toward reading goals

## R Analysis

R was used for exploratory data analysis and visualization.

The analysis included:

- Books by genre
- Average rating by genre
- Pages per book
- Reading format usage
- Reading goal progress

## Key Findings

Analysis of the reading dataset showed:

- **12 books** were included in the database, with **10 marked as finished**.
- **4,190 pages** were recorded as read across the reading sessions.
- The overall average book rating was **4.124/5**.
- **Fantasy** was the most represented genre, with **5 books**.
- **Physical books** were the most frequently recorded reading format, accounting for **7 of 11 reading sessions**.
- The highest-rated books in the dataset were *Blood Over Bright Haven* (4.31/5), *Pride and Prejudice* (4.30/5), and *Daisy Jones & The Six* (4.19/5).

## Visualizations

### Books by Genre

![Books by Genre](figures/Books_ByGenre.png)

### Average Rating by Genre

![Average Rating by Genre](figures/Average_Rating_ByGenre.png)

### Pages per Book

![Pages per Book](figures/Pages_Per_Book.png)

### Reading Format

![Reading Format](figures/Reading_Format.png)

### Reading Goal Progress

![Reading Goal Progress](figures/Reading_Goal_Progress.png)

## Project Structure

```text
Reading_Analytics/
│
├── data/
│   └── reading_analytics.db
│
├── figures/
│   ├── Books_ByGenre.png
│   ├── Average_Rating_ByGenre.png
│   ├── Pages_Per_Book.png
│   ├── Reading_Format.png
│   └── Reading_Goal_Progress.png
│
├── sql/
│   ├── Phase_1_Create_Tables.sql
│   ├── Phase_2_Add_Data.sql
│   ├── Phase_3_Basic_Queries.sql
│   └── Phase_4_Advanced_Queries.sql
│
├── R/
│   ├── Phase1_Database_Import.R
│   ├── Phase2_Exploration.R
│   └── Phase3_Visualization.R
│
├── docs/
│
└── README.md
...

## Reproducibility

The project can be reproduced by opening `Reading_Analytics.Rproj` in RStudio and running the R scripts in order:

1. `Phase1_Database_Import.R` — connects to the SQLite database and imports the tables.
2. `Phase2_Exploration.R` — performs exploratory analysis using dplyr.
3. `Phase3_Visualization.R` — generates the project visualizations.

Required R packages include:

```r

install.packages(c(
  "DBI",
  "RSQLite",
  "dplyr",
  "ggplot2",
  "here"
))
...

The SQLite database is included in the `data/` directory, SQL scripts are stored in `sql/`, and generated visualizations are stored in `figures/`.


