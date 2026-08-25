library(tidyverse)

diamonds_plot <- diamonds |>
  slice_sample(n = 5000) |>
  ggplot(aes(x = carat, y = price, color = cut)) +
  geom_point(alpha = 0.35, size = 1.2) +
  scale_y_continuous(labels = scales::label_dollar()) +
  labs(
    title = "Price Rises Rapidly with Diamond Weight",
    subtitle = "A random sample of 5,000 diamonds, colored by cut",
    x = "Weight (carats)",
    y = "Price",
    color = "Cut"
  ) +
  theme_minimal(base_size = 14) +
  theme(legend.position = "bottom")

ggsave("diamonds-2.png", diamonds_plot, width = 8, height = 5)
