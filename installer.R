paquets <- c("ggplot2")
manquants <- setdiff(paquets, rownames(installed.packages()))
if (length(manquants)) install.packages(manquants, repos = "https://cloud.r-project.org")
