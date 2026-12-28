source("outils.R")
d <- read.csv("data/portugal_femmes.csv")
n <- nrow(d)
beta <- 1 / (1 + 1.052)
# Le texte annonce 0,4873 (sex-ratio 1,052) mais la projection du rapport utilise 0,4854 (sex-ratio 1,06)
beta_rapport <- 0.4854

L <- matrix(0, n, n, dimnames = list(d$classe, d$classe))
L[1, ] <- 5 * d$tsf_annuel * beta_rapport
L[cbind(2:n, 1:(n - 1))] <- d$survie[-n]
L[n, n] <- d$survie[n]
proj <- drop(L %*% d$pop_2020)
for (i in seq_len(n)) controle(paste("Projection 2025,", d$classe[i]), d$projection_rapport[i], proj[i], max(1, 2e-6 * proj[i]))

ind <- function(p) c(jeunesse = 100 * sum(p[1:3]), vieillissement = 100 * sum(p[14:n]),
                     dependance = 100 * sum(p) * sum(p[c(1:3, 14:n)]) / sum(p[4:13])) / sum(p)
i25 <- ind(proj)
controle("Total 2025", 5402004.6, sum(proj), 60)
controle("Taux de jeunesse", 11.84, i25[1], .01)
controle("Taux de vieillissement", 27.60, i25[2], .01)
controle("Taux de dépendance", 65.14, i25[3], .01)
controle("NRR (formule et proportion 0,4886 du tableau 4)", 0.689, sum(5 * d$tsf_annuel * d$survie) * .4886, .001)

# NRR usuel : survie cumulée depuis la naissance, au milieu de chaque classe
lx <- c(1, cumprod(d$survie))[1:n]
nrr <- sum(5 * d$tsf_annuel * lx * sqrt(d$survie)) * beta
# Naissances exposées à la population moyenne de la période et à la mortalité avant 5 ans
naiss <- 5 * sum(d$tsf_annuel * (d$pop_2020 + proj) / 2) * beta * sqrt(d$survie[1])
lambda <- max(Re(eigen(L)$values[abs(Im(eigen(L)$values)) < 1e-9]))
cat(sprintf("NRR usuel %.3f ; 0-4 ans avec naissances corrigées %.0f (rapport %.0f) ; croissance intrinsèque %.2f %% par an\n",
            nrr, naiss, proj[1], 100 * log(lambda) / 5))

obs <- read.csv("data/eurostat_femmes.csv")
p18 <- c(proj[1:17], sum(proj[18:n]))
v <- data.frame(classe = obs$classe, projete = round(p18), observe = obs$pop_2025, ecart = round(obs$pop_2025 - p18))
write.csv(v, "resultats/projection_vs_observe_2025.csv", row.names = FALSE)
cat(sprintf("Observé 2025 (Eurostat) %d, soit %+d femmes par rapport à la projection fermée\n", sum(obs$pop_2025), sum(v$ecart)))

v$classe <- factor(v$classe, v$classe)
g <- rbind(data.frame(classe = v$classe, n = v$projete, s = "Projection de Leslie"), data.frame(classe = v$classe, n = v$observe, s = "Observé (Eurostat)"))
figure(ggplot(g, aes(classe, n / 1000, fill = s)) + geom_col(position = "dodge", width = .75) + scale_fill_manual(values = c(ORANGE, BLEU), name = NULL) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1), legend.position = "bottom") +
  labs(title = "Portugal, femmes en 2025 : projection sans migration et population observée", x = NULL, y = "Milliers"), "projection_2025.png", 9)
i20 <- ind(d$pop_2020)
write.csv(data.frame(indicateur = names(i25), valeur_2020 = i20, projection_2025 = i25), "resultats/indicateurs.csv", row.names = FALSE)
write.csv(data.frame(classe = d$classe, pop_2020 = d$pop_2020, projection_2025 = proj, variation = proj - d$pop_2020, part_2020 = 100 * d$pop_2020 / sum(d$pop_2020), part_2025 = 100 * proj / sum(proj)), "resultats/projection.csv", row.names = FALSE)
k <- d$tsf_annuel > 0
write.csv(data.frame(classe = d$classe, fecondite = 5 * d$tsf_annuel, survie = d$survie, contribution = 5 * d$tsf_annuel * d$survie * .4886)[k, ], "resultats/nrr.csv", row.names = FALSE)
w <- data.frame(classe = factor(d$classe, d$classe), v = proj - d$pop_2020)
figure(ggplot(w, aes(classe, v / 1000, fill = v > 0)) + geom_col(show.legend = FALSE) + scale_fill_manual(values = c(ORANGE, BLEU)) + theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(title = "Variation des effectifs féminins par âge, 2020-2025 (projection)", x = NULL, y = "Milliers"), "variation.png", 9)
finir()
