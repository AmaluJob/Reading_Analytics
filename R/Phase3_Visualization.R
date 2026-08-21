source("R/Phase1_Database_Import.R")

library(ggplot2)
library(dplyr)

#Books by Genre
books_by_genre = books %>%
  group_by(genre) %>%
  summarise(book_count = n())

p1 = ggplot(books_by_genre, aes(x = genre, y = book_count)) +
  geom_col() +
  labs(
    title = "Books by Genre",
    x = "Genre",
    y = "Number of Books"
  ) +
  theme_minimal()

ggsave(
  "figures/Books_ByGenre.png",
  p1,
  width = 8,
  height = 6,
  dpi = 300
)

#Average Rating by Genre
average_rating_by_genre = ratings %>%
  left_join(books, by = "book_id") %>%
  group_by(genre) %>%
  summarise(average_rating = mean(rating))

p2 = ggplot(average_rating_by_genre, aes(x = genre, y = average_rating)) +
  geom_col() +
  labs(
    title = "Average Rating by Genre",
    x = "Genre",
    y = "Average Rating"
  ) +
  theme_minimal()

ggsave(
  "figures/Average_Rating_ByGenre.png",
  p2,
  width = 8,
  height = 6,
  dpi = 300
)

#Pages per Book
pages_per_book = books %>%
  arrange(desc(pages))

p3 = ggplot(pages_per_book, aes(x = reorder(title, pages), y = pages)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Pages per Book",
    x = "Book",
    y = "Pages"
  ) +
  theme_minimal()

ggsave(
  "figures/Pages_Per_Book.png",
  p3,
  width = 8,
  height = 6,
  dpi = 300
)

#Reading Format
format_counts = reading_sessions %>%
  group_by(format) %>%
  summarise(session_count = n())

p4 = ggplot(format_counts, aes(x = format, y = session_count)) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Reading Format",
    x = "Format",
    y = "Session Count"
  ) +
  theme_minimal()

ggsave(
  "figures/Reading_Format.png",
  p4,
  width = 8,
  height = 6,
  dpi = 300
)

#Reading Goal Progress
books_finished = reading_status %>%
  filter(status == "Finished") %>%
  summarise(books_finished = n())

book_goal = goals %>%
  filter(goal_type == "Books") %>%
  pull(target)

goal_progress = data.frame(
  metric = "Books",
  completed = books_finished$books_finished,
  goal = book_goal
)

goal_progress$percent_complete =
  goal_progress$completed / goal_progress$goal * 100

p5 = ggplot(goal_progress, aes(x = metric, y = percent_complete)) +
  geom_col() +
  geom_hline(
    aes(yintercept = 100),
    linetype = "dashed"
  ) +
  labs(
    title = "2026 Reading Goal Progress",
    x = NULL,
    y = "Percent Complete"
  ) +
  theme_minimal()

ggsave(
  "figures/Reading_Goal_Progress.png",
  p5,
  width = 8,
  height = 6,
  dpi = 300
)
