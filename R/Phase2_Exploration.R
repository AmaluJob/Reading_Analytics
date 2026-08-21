source("R/Phase1_Database_Import.R")

books %>%
  group_by(genre) %>%
  summarise(book_count = n())

ratings %>%
  left_join(books, by = "book_id") %>%
  group_by(genre) %>%
  summarise(avg_rating = mean(rating))

reading_sessions %>%
  group_by(format) %>%
  summarise(avg_pages = mean(pages_read))

books %>%
  group_by(genre) %>%
  summarise(avg_pages = mean(pages)) %>%
  arrange(desc(avg_pages))