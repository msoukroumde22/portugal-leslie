library(ggplot2)

pj <- read.csv("resultats/projection.csv")
pj$classe <- factor(pj$classe, pj$classe)
C <- list(bg = "white", gr = "#e6e6e6", ink = "#222222", mu = "#666666", a = "#1f7a5c", b = "#d9722e", c = "#1f5a94", z = "#b5b5b5", lo = "#f8e6d2", hi = "#a33d14")
th <- theme_minimal(base_size = 17) + theme(
  plot.background = element_rect(fill = C$bg, colour = NA), panel.grid.major = element_line(colour = C$gr, linewidth = .4), panel.grid.minor = element_blank(), text = element_text(colour = C$ink), axis.text = element_text(colour = C$mu),
  strip.text = element_text(colour = C$ink, hjust = 0), legend.position = "top", legend.justification = "left", legend.title = element_blank(), plot.margin = margin(16, 22, 12, 16)
)
enregistrer <- function(p, n, h = 5) ggsave(paste0("resultats/", n, ".png"), p, width = 9, height = h, dpi = 130, bg = "white")

q <- rbind(data.frame(c = pj$classe, v = pj$part_2020, s = "2020"), data.frame(c = pj$classe, v = pj$part_2025, s = "2025"))
enregistrer(ggplot(q, aes(c, v, colour = s, group = s)) +
  geom_line(linewidth = 1.5) +
  geom_point(size = 2.6) +
  scale_colour_manual(values = c("2020" = C$b, "2025" = C$a)) +
  scale_x_discrete(breaks = levels(pj$classe)[c(TRUE, FALSE, FALSE)]) +
  labs(x = NULL, y = NULL) +
  th, "repartition")
