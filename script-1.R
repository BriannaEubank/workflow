numbers <- 1:10
total <- sum(numbers)
print(total)

library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = carat, y = price, color = cut)) +
	geom_point(alpha = 0.2, size = 0.8) +
	scale_x_log10() +
	scale_y_log10() +
	scale_color_brewer(palette = "Dark2") +
	labs(
		title = "The Value of a Diamond",
		subtitle = "Price rises sharply with carat, with cut adding another layer of variation",
		x = "Carat (log scale)",
		y = "Price in USD (log scale)",
		color = "Cut quality"
	) +
	theme_minimal(base_size = 13) +
	theme(
		plot.title = element_text(face = "bold", size = 20),
		plot.subtitle = element_text(color = "grey35"),
		legend.position = "bottom",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-1.png", plot = diamonds_plot, width = 10, height = 7, dpi = 300)
