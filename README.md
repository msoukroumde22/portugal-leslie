# Portugal 2025 : projection par la matrice de Leslie

Population féminine par classe quinquennale, 2020 vers 2025, sans migration (Human Mortality Database, Eurostat). Rapport de M1 au CERDI, avec Pacifique Irankunda.

**Résultat.** 5,40 millions de femmes en 2025, dont 27,6 % de 65 ans ou plus. Taux net de reproduction : 0,69.

**[Voir tous les résultats : tableaux, tests et interprétation](RESULTATS.md)**

![Projection et observé](resultats/projection_2025.png)

**Confrontation à 2025.** Eurostat compte 5,82 millions de femmes au 1er janvier 2025, soit 420 000 de plus. L'écart vient surtout des âges actifs, ce qui correspond à la migration absente du modèle.

**Corrections au rapport**
- Le texte annonce une part de filles de 0,4873, la projection utilise 0,4854 et le tableau du taux net 0,4886. L'effet est faible (environ 800 filles).
- L'effectif des 75-79 ans en 2020 est de 251 932 chez Eurostat, contre 251 392 dans le rapport (chiffres inversés).

## Lancer

```
Rscript installer.R
Rscript analyse.R
Rscript graphiques.R
```

`resultats/controles.csv` compare chaque valeur recalculée à celle du rapport.
