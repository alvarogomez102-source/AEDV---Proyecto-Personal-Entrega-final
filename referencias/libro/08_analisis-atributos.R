# 08_analisis-atributos - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L08-001] Instalación y carga de librerías
if (!require(highcharter)) install.packages('highcharter')
library(highcharter)  # gráficos interactivos (Highcharts)
if (!require(factoextra)) install.packages('factoextra')
library(factoextra)   # visualización de PCA y clustering
if (!require(openxlsx)) install.packages('openxlsx')
library(openxlsx)     # lectura/escritura de Excel
if (!require(plotly)) install.packages('plotly')
library(plotly)       # gráficos interactivos (ggplotly)
if (!require(ggplot2)) install.packages('ggplot2')
library(ggplot2)      # gramática de gráficos
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse)    # manipulación y visualización de datos
theme_set(theme_bw()) # tema de los gráficos, igual en todo el libro
source("../utilidades.R")# funciones auxiliares del curso

#### [L08-002] Instalación y carga de librerías
owid_country <- read.xlsx("https://ctim.es/AEDV/data/owid_country.xlsx",sheet=1) |> # países OWID
  as_tibble()

#### [L08-003] Correlación
INE.CONSUMO.PAN.DELITOS <- read_csv("https://ctim.es/AEDV/data/INE.CONSUMO.PAN.DELITOS.csv") |> # datos del INE
  as_tibble()
INE.CONSUMO.PAN.DELITOS

#### [L08-004] Correlación
paste("correlación =",
      cor( # correlación de Pearson
        INE.CONSUMO.PAN.DELITOS$total.consumo.pan.cereales,
        INE.CONSUMO.PAN.DELITOS$total.delitos)
      )

#### [L08-005] Correlación
p <- INE.CONSUMO.PAN.DELITOS |>
ggplot(aes(total.consumo.pan.cereales,total.delitos,label=`Comunidades y Ciudades Autónomas`)) + # pan vs. delitos
    geom_point() + # puntos
    geom_smooth(method = lm, se = FALSE) # recta de regresión

ggplotly(p) # versión interactiva

#### [L08-006] Correlación
vivienda <- read_csv("https://ctim.es/AEDV/data/INE.ECV.RENTA.PRECIO.VIVIENDA.csv") |> # renta (INE) y precio (Registradores)
  filter(ccaa != "Total Nacional") |>  # solo comunidades y ciudades autónomas
  mutate(anios_renta = 80 * precio_m2 / renta_hogar) # años de renta para 80 m2
vivienda

#### [L08-007] Correlación
paste("correlación renta - años de renta =",
      round(cor(vivienda$renta_hogar, vivienda$anios_renta), 2)) # correlación de Pearson

#### [L08-008] Correlación
vivienda <- vivienda |>
  mutate(destacada = case_when(ccaa %in% c("Canarias", "Extremadura") ~ ccaa, # dos comunidades a resaltar
                               .default = "Resto")) # el resto, en gris
colores <- c(Canarias = "red", Extremadura = "limegreen", Resto = "grey40") # color de cada grupo
p <- vivienda |>
  ggplot(aes(renta_hogar, anios_renta, label = ccaa, text = anio)) + # renta vs. esfuerzo
    geom_point(aes(color = destacada), alpha = 0.7) + # un punto por comunidad y año
    geom_smooth(method = lm, se = FALSE) + # recta de regresión (todos los puntos)
    scale_color_manual(values = colores) + # colores fijados a mano
    labs(title = "Años de renta para comprar 80 m² según la renta por hogar",
         x = "Renta neta media por hogar (euros)", y = "Años de renta", color = NULL)

ggplotly(p) # versión interactiva

#### [L08-009] Correlación
paste("correlación renta - precio por m2 =",
      round(cor(vivienda$renta_hogar, vivienda$precio_m2), 2)) # correlación de Pearson

#### [L08-010] Correlación
p <- vivienda |>
  ggplot(aes(renta_hogar, precio_m2, label = ccaa, text = anio)) + # renta vs. precio
    geom_point(aes(color = destacada), alpha = 0.7) + # un punto por comunidad y año
    geom_smooth(method = lm, se = FALSE) + # recta de regresión (todos los puntos)
    scale_color_manual(values = colores) + # mismos colores que antes
    labs(title = "Precio de la vivienda según la renta por hogar",
         x = "Renta neta media por hogar (euros)", y = "Precio por m² (euros)", color = NULL)

ggplotly(p) # versión interactiva

#### [L08-011] Recta de regresión
aedv_lm_analisis(INE.CONSUMO.PAN.DELITOS$total.consumo.pan.cereales, # ajusta la recta y evalúa el ajuste
                 INE.CONSUMO.PAN.DELITOS$total.delitos) |>
  mutate(across(everything(), \(x) signif(x, 4))) # redondeamos a 4 cifras significativas

#### [L08-012] Recta de regresión
aedv_lm_error_grafico(INE.CONSUMO.PAN.DELITOS$total.consumo.pan.cereales, # x
                      INE.CONSUMO.PAN.DELITOS$total.delitos,             # y
                      nombres = INE.CONSUMO.PAN.DELITOS$`Comunidades y Ciudades Autónomas`, # en el cuadro emergente
                      titulo = "Error de la recta: delitos frente a consumo de pan y cereales",
                      x_lab = "total.consumo.pan.cereales",
                      dinamico = TRUE) # versión interactiva

#### [L08-013] Recta de regresión
aedv_lm_analisis(INE.CONSUMO.PAN.DELITOS$total.consumo.pan.cereales, # ajuste de la recta
                 INE.CONSUMO.PAN.DELITOS$total.delitos) |>
  aedv_tabla_lm("Consumo de pan y cereales frente a número de delitos") # tabla coloreada

#### [L08-014] Recta de regresión
lm_pib <- aedv_lm_analisis(owid_country$gdp_per_capit, owid_country$life_expectancy) # PIB per cápita
lm_log_pib <- aedv_lm_analisis(log(owid_country$gdp_per_capit), owid_country$life_expectancy) # su logaritmo

#### [L08-015] Recta de regresión
aedv_lm_error_grafico(owid_country$gdp_per_capit, owid_country$life_expectancy,
                      nombres = owid_country$location, # en el cuadro emergente
                      titulo = "Error de la recta: esperanza de vida frente a PIB per cápita",
                      x_lab = "gdp_per_capit",
                      dinamico = TRUE) # versión interactiva

#### [L08-016] Recta de regresión
aedv_tabla_lm(lm_pib, "Esperanza de vida frente a PIB per cápita")

#### [L08-017] Recta de regresión
aedv_lm_error_grafico(log(owid_country$gdp_per_capit), owid_country$life_expectancy,
                      nombres = owid_country$location, # en el cuadro emergente
                      titulo = "Error de la recta: esperanza de vida frente al log del PIB per cápita",
                      x_lab = "log(gdp_per_capit)",
                      dinamico = TRUE) # versión interactiva

#### [L08-018] Recta de regresión
aedv_tabla_lm(lm_log_pib, "Esperanza de vida frente al logaritmo del PIB per cápita")

#### [L08-019] 8.4 La transformada Yeo-Johnson
indicadores <- c("population", "median_age", "life_expectancy", "aged_65_older", # indicadores a comparar
                 "aged_70_older", "gdp_per_capit", "hospital_beds_per_thousand",
                 "human_development_index")

europa <- owid_country |>
  filter(continent == "Europe", !is.na(aged_65_older)) |> # países de Europa
  column_to_rownames(var = "location") |> # país como nombre de fila
  select(all_of(indicadores)) # solo los indicadores de interés

tibble(
  indicador = indicadores,
  lambda = sapply(europa, aedv_yeojohnson_lambda) # lambda óptimo por indicador
) |>
  mutate(lambda = round(lambda, 2)) |> # redondeamos
  knitr::kable(caption = "Lambda de Yeo-Johnson estimado para cada indicador")

#### [L08-020] 8.4 La transformada Yeo-Johnson
normalizar <- function(v) (v - min(v, na.rm = TRUE)) / (max(v, na.rm = TRUE) - min(v, na.rm = TRUE)) # a escala 0-1

# tabla larga con los dos coloreados, para dibujarlos en dos paneles
mapa_calor <- bind_rows(
  europa |> mutate(across(everything(), normalizar)) |> # normalización lineal
    rownames_to_column("pais") |> mutate(metodo = "Normalización lineal"),
  europa |> mutate(across(everything(), \(col) # normalización tras Yeo-Johnson
                          normalizar(aedv_yeo_johnson(col, aedv_yeojohnson_lambda(col))))) |>
    rownames_to_column("pais") |> mutate(metodo = "Yeo-Johnson")
) |>
  pivot_longer(all_of(indicadores), names_to = "indicador", values_to = "color") # formato largo

p <- mapa_calor |>
  ggplot(aes(indicador, pais, fill = color)) + # celdas indicador x país
    geom_tile(color = "grey80") + # celdas
    facet_wrap(~ metodo) + # un panel por método
    scale_fill_gradient(low = "white", high = "steelblue", na.value = "grey95") + # degradado de color
    labs(x = NULL, y = NULL, # sin títulos de eje
         title = "Mapa de calor de indicadores europeos: normalización lineal frente a Yeo-Johnson") +
    theme(axis.text.x = element_text(angle = 45, hjust = 1), legend.position = "none") # ticks inclinados, sin leyenda

ggplotly(p) # versión interactiva: país, indicador y color de cada celda al pasar el ratón

#### [L08-021] 8.4 La transformada Yeo-Johnson
sapply(europa[c("life_expectancy", "human_development_index")], # dos indicadores
       \(col) round(aedv_yeojohnson_lambda(col, intervalo = c(-1, 15)), 2)) # lambda sin acotar

#### [L08-022] 8.5 La matriz de correlación
colSums(is.na(owid_country)) |> sort(decreasing = TRUE) |> head(6) # columnas con más NA

#### [L08-023] 8.5 La matriz de correlación
indicadores_na <- c("handwashing_facilities", "extreme_poverty", # demasiados NA
                    "male_smokers", "female_smokers")

indicadores_num <- owid_country |>
  select(-location, -continent, -iso_code, -all_of(indicadores_na)) # solo numéricas y con pocos NA

sum(complete.cases(indicadores_num)) # países que entran en la matriz de correlación

#### [L08-024] 8.5 La matriz de correlación
indicadores_num |>
  cor(use='complete.obs') |>
  aedv_matriz_correlacion(show_values = TRUE, # versión interactiva con plotly
                   title = "Matriz de correlación de Pearson")

#### [L08-025] 8.5 La matriz de correlación
indicadores_num |> # mismas columnas que la matriz de Pearson
  cor(use = 'complete.obs', method = 'spearman') |> # matriz de correlación de Spearman (sobre rangos)
  aedv_matriz_correlacion(show_values = TRUE,
                   title = "matriz de correlación de Spearman")

#### [L08-026] Matriz de correlación tras normalizar con Yeo-Johnson
cor_yj <- indicadores_num |> # mismas columnas que la matriz de Pearson
  mutate(across(everything(), \(v) # normalizamos cada variable con SU lambda
                aedv_yeo_johnson(v, aedv_yeojohnson_lambda(v)))) |>
  cor(use = 'complete.obs') # Pearson, pero sobre las variables ya normalizadas

aedv_matriz_correlacion(cor_yj, show_values = TRUE,
                        title = "matriz de correlación tras Yeo-Johnson")

#### [L08-027] Ejemplo de PCA ⚠️
data <- owid_country |>
  filter( # filtramos los 5 países que se usarán 
    location == "China" |
    location == "Canada" |
    location == "Nigeria" |
    location == "Brazil" | 
    location == "Germany" 
  ) |>
  column_to_rownames(var="location") |> # país como nombre de fila
  select(human_development_index,aged_65_older,aged_70_older) # 3 variables de interés
data

#### [L08-028] Ejemplo de PCA ⚠️
data |>
  scale() # tipificamos: media 0, desviación 1

#### [L08-029] Ejemplo de PCA ⚠️
data |>
  scale()  |>
  cor(use='complete.obs') |> # matriz de correlación
  hchart() # versión interactiva

#### [L08-030] Cálculo PCA con prcomp
pca1 <- prcomp(data,scale = TRUE) # tipifica y calcula el PCA

#### [L08-031] Cálculo PCA con prcomp
fijar_signo <- function(pca) {
  signo <- apply(pca$rotation, 2, \(u) sign(u[which.max(abs(u))])) # signo del loading de mayor valor absoluto de cada componente
  pca$rotation <- sweep(pca$rotation, 2, signo, `*`) # ese loading pasa a ser positivo...
  pca$x <- sweep(pca$x, 2, signo, `*`) # ...y cambiamos igual el signo de las componentes de cada área geográfica
  pca # devolvemos el PCA con el signo fijado
}

pca1 <- fijar_signo(pca1) # aplicamos el convenio de signo

#### [L08-032] Cálculo PCA con prcomp
pca1$sdev # desviaciones típicas de las componentes principales

#### [L08-033] Cálculo PCA con prcomp
pca1$rotation # matriz U de autovectores de X^TX

#### [L08-034] Cálculo PCA con prcomp
pca1$x # matriz Y=XU que determina las nuevas variables (componentes principales)

#### [L08-035] Visualización PCA
aedv_pca_varianza_grafico(pca1, titulo = "Porcentaje de varianza explicada por cada componente principal") |> # % de varianza explicada por cada componente
  ggplotly() # versión interactiva

#### [L08-036] Visualización PCA
hchart(pca1, choices = c(1,2), # biplot de PC1 y PC2
       name = "Países", # nombre de la serie de puntos en la leyenda
       tooltip = list(pointFormat = "<b>{point.name}</b><br>PC1: {point.x:.2f}<br>PC2: {point.y:.2f}")) |> # país en el cuadro emergente
  hc_title(text = "Primeras dos componentes principales")

#### [L08-037] Visualización PCA
data <- owid_country |>
  select(-all_of(indicadores_na)) |> # quitamos los indicadores con muchos NA
  na.omit() |> # quitamos los registros con algún NA
  column_to_rownames(var="location") |> # asignamos el campo location como nombre de las filas
  select(-continent,-iso_code,-population) # quitamos las no numéricas y la variable absoluta population
pca2 <- fijar_signo(prcomp(data,scale = TRUE)) # calculamos el PCA y fijamos el signo de las componentes
nrow(data) # países que entran en el PCA

#### [L08-038] Visualización PCA
aedv_pca_varianza_grafico(pca2, titulo = "Porcentaje de varianza explicada por cada componente principal") |> # % de varianza explicada por cada componente
  ggplotly() # versión interactiva

#### [L08-039] Visualización PCA
data_yj <- data |>
  mutate(across(everything(), \(v) # normalizamos cada indicador con SU lambda
                aedv_yeo_johnson(v, aedv_yeojohnson_lambda(v))))
pca2_yj <- fijar_signo(prcomp(data_yj, scale = TRUE)) # PCA sobre los indicadores ya normalizados, con el signo fijado

var2    <- pca2$sdev^2    / sum(pca2$sdev^2)    * 100 # % varianza sin normalizar
var2_yj <- pca2_yj$sdev^2 / sum(pca2_yj$sdev^2) * 100 # % varianza normalizando antes

#### [L08-040] Visualización PCA
aedv_pca_varianza_grafico(pca2_yj, titulo = "Porcentaje de varianza explicada por cada componente (tras Yeo-Johnson)") |> # % de varianza explicada tras Yeo-Johnson
  ggplotly() # versión interactiva

#### [L08-041] Interpretación de los loadings
pca2$rotation[, 1:3] |> # loadings de las 3 primeras componentes
  as.data.frame() |>
  tibble::rownames_to_column("variable") |> # nombre de variable como columna
  arrange(desc(abs(PC1))) |> # mayor peso en PC1 primero
  head(10) |> # 10 primeras
  knitr::kable(caption = "Variables con mayor peso en las 3 primeras componentes principales", digits = 3)

#### [L08-042] Interpretación de los loadings
pc1 <- pca2$rotation[, 1] # loadings de PC1, para el texto
signo_idh <- if (pc1["human_development_index"] > 0) "positivo" else "negativo"

#### [L08-043] Interpretación de los loadings
aedv_pca_loadings_grafico(pca2, 1) |> # contribución a PC1
  ggplotly() # versión interactiva

#### [L08-044] Interpretación de los loadings
aedv_pca_loadings_grafico(pca2, 2) |> # contribución a PC2
  ggplotly() # versión interactiva

#### [L08-045] Interpretación de los loadings
pc2 <- pca2$rotation[, 2] # loadings de PC2, para el texto
pc2_orden <- names(sort(pc2^2, decreasing = TRUE)) # variables de mayor a menor contribución

#### [L08-046] Biplot del PCA (todos los indicadores)
continente_pca <- owid_country$continent[match(rownames(data), owid_country$location)] # continente de cada fila de data

aedv_pca_biplot(pca2,
                grupos = continente_pca,       # color de los puntos según el continente
                titulo_grupos = "Continente",  # título de la leyenda
                resaltar = "Spain",            # se rodea con un círculo y se rotula
                porcentaje_rotulos = 50,       # se rotula la mitad de los países, los menos amontonados
                titulo = "Biplot PCA - Indicadores por países",
                dinamico = TRUE)               # versión interactiva (plotly)

#### [L08-047] 8.7 Aplicación del PCA: agrupación con k-means
aedv_pca_n_componentes(pca2) # componentes que acumulan al menos el 85 % de la varianza (mínimo 2)

#### [L08-048] 8.7 Aplicación del PCA: agrupación con k-means
clusters <- aedv_kmeans(pca2, k = 3) # k-means sobre las componentes que acumulan el 85 % de la varianza

aedv_kmeans_grafico(clusters, titulo = paste0("Países agrupados con k-means (k = 3) sobre ",
                                              aedv_pca_n_componentes(pca2), " componentes principales"),
                    resaltar = "Spain", # se rodea con un círculo
                    porcentaje_rotulos = 50, # se rotula la mitad de los países, los menos amontonados
                    dinamico = TRUE)    # versión interactiva (plotly)

#### [L08-049] 8.7 Aplicación del PCA: agrupación con k-means
grupos <- aedv_kmeans_grupos(clusters) # país y grupo
head(grupos) # primeras filas

#### [L08-050] 8.7 Aplicación del PCA: agrupación con k-means
resumen_grupos <- data |>
  rownames_to_column("elemento") |> # el país, como columna para poder unir
  left_join(grupos, by = "elemento") |> # grupo de cada país
  group_by(grupo) |>
  summarise(paises = n(), # nº de países del grupo
            idh = mean(human_development_index), # IDH medio
            esperanza_vida = mean(life_expectancy), # esperanza de vida media
            pib_per_capita = mean(gdp_per_capit)) |> # PIB por habitante medio
  arrange(desc(idh)) # de mayor a menor desarrollo
knitr::kable(resumen_grupos, digits = c(0, 0, 2, 1, 0), caption = "Media de algunos indicadores en cada grupo")

#### [L08-051] 8.7 Aplicación del PCA: agrupación con k-means
# misma semilla por omisión que antes, así que la única diferencia es la normalización previa
clusters_yj <- aedv_kmeans(pca2_yj, k = 3) # k-means sobre las componentes que acumulan el 85 % de la varianza

aedv_kmeans_grafico(clusters_yj,
                    titulo = paste0("Países agrupados con k-means (k = 3) sobre ",
                                    aedv_pca_n_componentes(pca2_yj), " componentes principales, tras Yeo-Johnson"),
                    resaltar = "Spain", # se rodea con un círculo
                    porcentaje_rotulos = 50, # se rotula la mitad de los países, los menos amontonados
                    dinamico = TRUE)    # versión interactiva (plotly)

