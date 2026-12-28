if (!l10n_info()[["UTF-8"]]) for (l in c("C.UTF-8", "en_US.UTF-8", "fr_FR.UTF-8")) if (suppressWarnings(Sys.setlocale("LC_CTYPE", l)) != "") break
suppressPackageStartupMessages(library(ggplot2))
dir.create("resultats", showWarnings = FALSE)
theme_set(theme_minimal(base_size = 12) + theme(plot.title.position = "plot", panel.grid.minor = element_blank()))
BLEU <- "#1f5a94"; ORANGE <- "#d9722e"; GRIS <- "#8a8f98"
.controles <- list()

# Compare une valeur recalculée à celle du rapport, à une tolérance près
controle <- function(indicateur, rapport, recalcule, tol) {
  recalcule <- as.numeric(recalcule)
  .controles[[length(.controles) + 1]] <<- data.frame(indicateur, rapport, recalcule = round(recalcule, 6),
    tolerance = tol, conforme = abs(rapport - recalcule) <= tol)
}
finir <- function() {
  t <- do.call(rbind, .controles)
  write.csv(t, "resultats/controles.csv", row.names = FALSE)
  cat(sprintf("%d/%d valeurs conformes au rapport\n", sum(t$conforme), nrow(t)))
  if (any(!t$conforme)) print(t[!t$conforme, ], row.names = FALSE)
}
figure <- function(p, nom, l = 8, h = 4.8) ggsave(file.path("resultats", nom), p, width = l, height = h, dpi = 150, bg = "white")
