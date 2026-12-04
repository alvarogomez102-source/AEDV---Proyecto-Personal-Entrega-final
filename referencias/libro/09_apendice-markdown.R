# 09_apendice-markdown - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/apendice-markdown.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L09-001] Formato tablas
tibble( # tabla de ejemplo
  año=c(1985,2000,2015),
  España=c(38.734,40.75,46.122),
  Francia=c(55.38,59.387,64.395),
  Alemania=c(77.57,81.896,80.689)) |>
  knitr::kable( caption = "Población anual en millones") # tabla formateada

