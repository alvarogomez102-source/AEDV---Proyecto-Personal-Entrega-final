# 04_visualizacion-estatica - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L04-001] Instalación y carga de librerías
# Se instalan automáticamente si no están disponibles en el sistema
if (!require(Polychrome)) install.packages('Polychrome')
library(Polychrome)  # paletas cualitativas distinguibles
if (!require(wordcloud)) install.packages('wordcloud')
library(wordcloud)   # nubes de palabras
if (!require(RColorBrewer)) install.packages('RColorBrewer')
library(RColorBrewer)# paletas de colores predefinidas
if (!require(GGally)) install.packages('GGally')
library(GGally)      # matrices de gráficos (ggpairs)
if (!require(openxlsx)) install.packages('openxlsx')
library(openxlsx)    # lectura/escritura de Excel
if (!require(pxR)) install.packages('pxR')
library(pxR)         # lectura de ficheros PC-Axis
if (!require(patchwork)) install.packages('patchwork')
library(patchwork)   # combinar varios ggplot
if (!require(ggrepel)) install.packages('ggrepel')
library(ggrepel)     # etiquetas sin solapamientos
if (!require(gt)) install.packages('gt')
library(gt)          # tablas estáticas de publicación
if (!require(ggplot2)) install.packages('ggplot2')
library(ggplot2)     # gramática de gráficos
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse)   # manipulación y visualización de datos
source("../utilidades.R") # funciones auxiliares del curso

#### [L04-002] Instalación y carga de librerías
owid_country <- read.xlsx("https://ctim.es/AEDV/data/owid_country.xlsx",sheet=1) |> # países OWID
as_tibble() # convertimos a tibble

#### [L04-003] 4.2 Anatomía de un ggplot: construcción por capas
# capa 1: datos + aes
p1 <- owid_country |>
  ggplot(aes(x = gdp_per_capit, y = life_expectancy)) +
  labs(title = "1. Datos + aes")

# capa 2: + geom_point
p2 <- p1 +
  geom_point(color = "steelblue") +
  labs(title = "2. + geom_point")

# capa 3: + escala log
p3 <- p2 +
  scale_x_continuous(transform = 'log2') +
  labs(title = "3. + scale (log)")

# capa 4: + títulos y tema
p4 <- p3 +
  labs(title = "4. + títulos y tema",
       x = "PIB per cápita (log)", y = "Esperanza de vida") +
  theme_bw()

wrap_plots(p1, p2, p3, p4, ncol = 2, nrow = 2) # combinamos las 4 capas

#### [L04-004] La escala logarítmica
marcas <- c(1000, 4000, 16000, 64000) # cada marca multiplica por 4 la anterior

p_escala <- owid_country |>
  ggplot(aes(x = gdp_per_capit, y = life_expectancy)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = lm, se = FALSE, colour = "red") + # se ajusta DESPUÉS de transformar x
  scale_x_continuous(transform = 'log2', breaks = marcas,
                     labels = scales::label_number(big.mark = ".")) + # escala logarítmica
  labs(title = "Escala logarítmica", x = "PIB per cápita (escala log2)", y = "Esperanza de vida (años)")

p_coord <- owid_country |>
  ggplot(aes(x = gdp_per_capit, y = life_expectancy)) +
  geom_point(alpha = 0.4) +
  geom_smooth(method = lm, se = FALSE, colour = "red") + # se ajusta con x sin transformar
  scale_x_continuous(breaks = marcas, labels = scales::label_number(big.mark = ".")) +
  coord_transform(x = "log2") + # solo se transforma el dibujo
  labs(title = "Dibujo logarítmico", x = "PIB per cápita (escala log2)", y = "Esperanza de vida (años)")

wrap_plots(p_escala, p_coord, ncol = 2) # los dos lado a lado

#### [L04-005] 4.3 Diagramas de barras
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  ggplot(aes(x=continent,y=population,fill=continent)) + # color por continente
    geom_col() + # barras
    theme(legend.position = "none") # sin leyenda

#### [L04-006] 4.3 Diagramas de barras
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  arrange(population) |> # ordenamos de menor a mayor
  mutate(continent= factor(continent, levels = continent)) |> # fijamos ese orden como factor
  ggplot(aes(x=continent,y=population,fill=continent)) + # color por continente
    geom_col() + # barras
    theme(legend.position = "none") # sin leyenda

#### [L04-007] 4.4 Diagramas de barras agrupadas
owid_country |>  # países OWID
  filter(!is.na(aged_65_older)) |> # solo los países con dato de edad
  mutate(mayores_65 = population*aged_65_older/100, # personas de 65 años o más
         menores_65 = population - mayores_65) |> # el resto de la población
  group_by(continent)  |> # agrupamos por continente
  summarise( # población de cada grupo de edad en el continente
    mayores_65=sum(mayores_65),
    menores_65=sum(menores_65)) |>
  pivot_longer(mayores_65:menores_65, names_to = "edad", values_to = "poblacion") |> # pasamos a formato largo
  ggplot(aes(x=continent,y=poblacion,fill=edad)) + # color por grupo de edad
    geom_bar(stat = "identity") # barras apiladas

#### [L04-008] 4.4 Diagramas de barras agrupadas
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise( # % de fumadores por sexo, ponderado por la población de cada país
    male=weighted.mean(male_smokers, population, na.rm = TRUE),
    female=weighted.mean(female_smokers, population, na.rm = TRUE)) |>
  pivot_longer(male:female, names_to = "sex", values_to = "smokers") |> # pasamos a formato largo
  ggplot(aes(x=continent,y=smokers,fill=sex)) + # color por sexo
    geom_bar(position="dodge",stat = "identity") # barras lado a lado

#### [L04-009] 4.4 Diagramas de barras agrupadas
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise( # % de fumadores por sexo, ponderado por la población de cada país
    male=weighted.mean(male_smokers, population, na.rm = TRUE),
    female=-weighted.mean(female_smokers, population, na.rm = TRUE)) |> # signo negativo para el lado izquierdo
  pivot_longer(male:female, names_to = "sex", values_to = "smokers") |> # formato largo
  ggplot(aes(x=continent,y=smokers,fill=sex)) + # color por sexo
    geom_col() + # barras
    coord_flip() + # giramos 90 grados
    scale_y_continuous(labels= abs) # eje en valor absoluto

#### [L04-010] 4.5 Gráficos circulares
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  mutate(labels = scales::percent(population/sum(population))) |> # % de cada continente
  ggplot(aes(x="",y=population,fill=continent)) + # una sola barra, sin eje x
    geom_col() + # barra apilada
    geom_text(aes(x=1.6,label = labels),position = position_stack(vjust = 0.5)) + # etiquetas con %
    coord_polar(theta = "y") + # la enrollamos en círculo
    theme_void() # sin ejes ni fondo

#### [L04-011] 4.5 Gráficos circulares
owid_country |>  # países OWID
  filter(!is.na(aged_65_older)) |> # solo los países con dato de edad
  mutate(mayores_65 = population*aged_65_older/100, # personas de 65 años o más
         menores_65 = population - mayores_65) |> # el resto de la población
  group_by(continent)  |> # agrupamos por continente
  summarise( # población de cada grupo de edad en el continente
    mayores_65=sum(mayores_65),
    menores_65=sum(menores_65)) |>
  pivot_longer(mayores_65:menores_65, names_to = "edad", values_to = "poblacion") |> # formato largo
  ggplot(aes(x=continent,y=poblacion,fill=edad)) + # color por grupo de edad
    geom_bar(stat = "identity",width = 1) + # barras sin huecos
    coord_polar(theta = "x") # las convertimos en sectores

#### [L04-012] 4.5 Gráficos circulares
read.xlsx('https://ctim.es/AEDV/data/EDGAR_GHG_Total_Emisiones_Paises.xlsx') |> # emisiones GHG
  as_tibble() |> # convertimos a tibble
  select(Country, `2024`) |> # país y emisiones de 2024
  rename(GHG = `2024`) |> # renombramos la columna
  mutate(pais = if_else(GHG >= aedv_pareto_value(GHG, 0.60), Country, "Otros")) |> # 60% acumulado
  group_by(pais) |> # agrupamos (incluye "Otros")
  summarise(GHG = sum(GHG)) |> # sumamos emisiones
  mutate(porc = scales::percent(GHG / sum(GHG), accuracy = 0.1)) |> # % de cada país
  ggplot(aes(x = "", y = GHG, fill = reorder(pais, -GHG))) + # color ordenado por GHG
    geom_col() + # barra apilada
    geom_text(aes(x = 1.6, label = porc), position = position_stack(vjust = 0.5), check_overlap = TRUE) + # etiquetas
    coord_polar(theta = "y") + # la enrollamos en círculo
    labs(fill = "País") + # título leyenda
    theme_void() # sin ejes ni fondo

#### [L04-013] 4.6 Gráficos de donuts
hsize <- 2 # radio del anillo (tamaño del agujero)
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  mutate(labels = scales::percent(population/sum(population))) |> # % de cada continente
  ggplot(aes(x=hsize,y=population,fill=continent)) + # barra a distancia hsize del centro
    geom_col() + # barra apilada
    geom_text(aes(x=hsize + 0.1,label = labels),position = position_stack(vjust = 0.5)) + # etiquetas
    coord_polar(theta = "y") + # la enrollamos en círculo
    xlim(c(0.2, hsize + 0.5)) + # deja el hueco central
    theme_void() # sin ejes ni fondo

#### [L04-014] 4.7 Histogramas
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit)) + # PIB per cápita en el eje x
    geom_histogram(bins = 30) # histograma con 30 intervalos

#### [L04-015] 4.7 Histogramas
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit)) + # PIB per cápita en el eje x
    geom_histogram(aes(y=after_stat(density))) + # histograma normalizado a densidad
    geom_density(alpha=0.6) # curva de densidad

#### [L04-016] 4.7 Histogramas
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit)) + # PIB per cápita en el eje x
    geom_histogram() + # histograma
    facet_wrap(~continent,scales = "free_y") # un panel por continente

#### [L04-017] 4.7 Histogramas
estadisticos_poblacion <- owid_country |> # países OWID
  summarise( # media y percentiles de la población
    media=mean(population),
    percentil_25=quantile(population,0.25),
    mediana=median(population),
    percentil_75=quantile(population,0.75)) |>
  pivot_longer(everything(), names_to = "estadistico", values_to = "valor") # una fila por estadístico

owid_country |> # países OWID
  ggplot(aes(x=population)) + # población en el eje x
    geom_histogram(bins = 30) + # histograma
    scale_x_continuous(transform = 'log10') + # eje x logarítmico
    geom_vline(data = estadisticos_poblacion, # una línea por estadístico
               aes(xintercept = valor, colour = estadistico), linewidth = 0.8)

#### [L04-018] 4.8 Diagramas de cajas (box-plots)
owid_country |> # países OWID
  ggplot(aes(x=continent,y=gdp_per_capit,fill=continent)) + # PIB por continente
    geom_boxplot() + # cajas
    theme(legend.position = "none") # sin leyenda

#### [L04-019] 4.8 Diagramas de cajas (box-plots)
owid_country |> # países OWID
  ggplot(aes(x=continent,y=gdp_per_capit,fill=continent)) + # PIB por continente
    geom_boxplot(outlier.shape = NA) + # cajas sin marcar outliers aparte
    geom_jitter(shape=16, position=position_jitter(0.2)) + # puntos con dispersión horizontal
    theme(legend.position = "none") # sin leyenda

#### [L04-020] 4.8 Diagramas de cajas (box-plots)
owid_country |> # países OWID
  ggplot(aes(x=continent,y=gdp_per_capit,fill=continent)) + # PIB por continente
    geom_violin() + # forma de violín (densidad)
    theme(legend.position = "none") # sin leyenda

#### [L04-021] 4.9 Diagramas de dispersión (scatterplot)
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit,y=life_expectancy)) + # PIB vs. esperanza de vida
    geom_point() +  # puntos
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    geom_smooth(method = lm, se = FALSE) # recta de regresión

#### [L04-022] 4.9 Diagramas de dispersión (scatterplot)
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit,y=life_expectancy,color=continent)) + # color por continente
    geom_point() + # puntos
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    geom_smooth(method = lm, se = FALSE) # una recta de regresión por continente

#### [L04-023] 4.10 ggpairs para comparar variables
owid_country |> # países OWID
  select(continent, # 3 indicadores a comparar
         cardiovasc_death_rat,
         life_expectancy,
         human_development_index) |>
  ggpairs(columns = 2:4, # columnas a comparar
          aes(color = continent,alpha=0.5)) # color por continente

#### [L04-024] 4.11 Gráficos de líneas
owid_covid <- read.xlsx("https://ctim.es/AEDV/data/owid_covid.xlsx",sheet=1) |> # datos COVID
  as_tibble() # convertimos a tibble

owid_covid |>
  filter(iso_code=="GBR") |> # solo Reino Unido
  mutate(date=as.Date(date))  |> # date a formato fecha
  select(fecha=date,fallecidos=new_deaths_restored_EpiInvert) |> # fecha y fallecidos
  ggplot(aes(x=fecha,y=fallecidos))+ # fallecidos en el tiempo
  geom_line()+ # línea
  theme_bw() # fondo blanco

#### [L04-025] 4.11 Gráficos de líneas
data_breaks <- tibble( # fechas de cada ola epidémica
    start = as.Date(c("2020-03-23","2020-09-07","2021-05-28","2021-12-15","2022-06-24")),
    end =  as.Date(c("2020-05-30","2021-04-21","2021-12-14","2022-04-29","2022-08-03")),
    variants =c("1. wild-type","2. Alpha","3. Delta","4. Omicron","5. Omicron")
)

owid_covid |>
  filter(iso_code=="GBR") |> # solo Reino Unido
  mutate(date=as.Date(date))  |> # date a formato fecha
  select(fecha=date,fallecidos=new_deaths_restored_EpiInvert) |> # fecha y fallecidos
  ggplot(aes(x=fecha,y=fallecidos))+ # fallecidos en el tiempo
  geom_rect(data = data_breaks,aes(xmin = start,xmax = end,ymin = - Inf,ymax = Inf,fill = variants),inherit.aes = FALSE,alpha = 0.2) + # zonas de cada ola
  geom_line()+ # línea
  theme_bw() # fondo blanco

#### [L04-026] facet_wrap vs. facet_grid
readRDS(url("https://ctim.es/AEDV/data/ISTAC_TURISTAS.rds")) |> # leemos los datos
  filter(nchar(TIME) == 4) |> # solo datos anuales
  mutate(anyo = as.integer(TIME)) |> # año numérico
  ggplot(aes(x = anyo, y = VALUE, color = INDICATOR)) + # color = indicador
    geom_line() + # líneas
    facet_wrap(~ NAME, scales = "free_y") + # un panel por isla, escala libre
    scale_y_continuous(labels = scales::label_number(big.mark = ".")) + # miles separados con punto
    labs(x = "Año", y = "Turistas", color = "Indicador") + # etiquetas
    theme(legend.position = "bottom") # leyenda abajo

#### [L04-027] facet_wrap vs. facet_grid
readRDS(url("https://ctim.es/AEDV/data/ISTAC_TURISTAS.rds")) |> # leemos los datos
  filter(nchar(TIME) == 4) |> # solo datos anuales
  mutate(anyo = as.integer(TIME)) |> # año numérico
  ggplot(aes(x = anyo, y = VALUE)) + # sin color: ya separa por panel
    geom_line() + # líneas
    facet_grid(INDICATOR ~ NAME, scales = "free_y") + # filas = indicador, columnas = isla
    scale_y_continuous(labels = scales::label_number(big.mark = ".")) + # miles separados con punto
    labs(x = "Año", y = "Turistas") + # etiquetas
    theme(axis.text.x = element_text(angle = 45, hjust = 1)) # ticks inclinados

#### [L04-028] facet_wrap vs. facet_grid
readRDS(url("https://ctim.es/AEDV/data/ISTAC_TURISTAS.rds")) |> # leemos los datos
  filter(nchar(TIME) == 4) |> # solo datos anuales
  mutate(
    anyo = as.integer(TIME), # año numérico
    indicador_corto = if_else(INDICATOR == "TURISTAS_NACIONALES", "Nac.", "Ext."), # versión corta
    grupo = paste(NAME, indicador_corto) # isla + indicador en un solo atributo
  ) |>
  ggplot(aes(x = anyo, y = VALUE)) +
    geom_line() + # líneas
    facet_wrap(~ grupo, scales = "free_y") + # un panel por combinación
    scale_y_continuous(labels = scales::label_number(big.mark = ".")) + # miles separados con punto
    labs(x = "Año", y = "Turistas") + # etiquetas
    theme(axis.text.x = element_text(angle = 45, hjust = 1), # ticks inclinados
          strip.text = element_text(size = 8)) # letra más pequeña en el título

#### [L04-029] 4.12 Gráficos de área
covid_fra <- owid_covid |>
  filter(iso_code == "FRA") |> # solo Francia
  mutate(date = as.Date(date)) |> # date a formato fecha
  select(fecha = date, fallecidos = new_deaths_restored_EpiInvert) # fecha y fallecidos

covid_fra |>
  ggplot(aes(x = fecha, y = fallecidos)) + # fallecidos en el tiempo
  geom_area(fill = "steelblue", alpha = 0.3) + # área rellena
  geom_line(color = "steelblue") + # línea encima
  geom_ribbon(aes(ymin = fallecidos * 0.8, ymax = fallecidos * 1.2), # banda ±20% simulada
              fill = "steelblue", alpha = 0.15) +
  theme_bw() + # fondo blanco
  labs(x = "Fecha", y = "Fallecidos diarios", # títulos
       title = "Fallecidos diarios por COVID-19 en Francia",
       subtitle = "Banda: ±20% como ejemplo de intervalo de incertidumbre")

#### [L04-030] 4.13 Doble eje vertical
data <- owid_covid |>
  filter(iso_code=="FRA") |> # solo Francia
  mutate(date=as.Date(date))  |> # date a formato fecha
  select(fecha=date,fallecidos=new_deaths_restored_EpiInvert,incidencia=new_cases_restored_EpiInvert) # 3 columnas

aedv_doble_eje(data,"fecha","incidencia","red","fallecidos","blue") # eje izq. incidencia, eje der. fallecidos

#### [L04-031] annotate para añadir texto y flechas
tb <- owid_covid |>
  filter(iso_code=="FRA" & date<"2021-12-30") |> # solo Francia, hasta dic. 2021
  mutate(date=as.Date(date))  |> # date a formato fecha
  select(fecha=date,fallecidos=new_deaths_restored_EpiInvert) # fecha y fallecidos

yl <- max(tb$fallecidos) # máximo de fallecidos diarios
xl <- tb$fecha[which(tb$fallecidos==yl)] # fecha en que se alcanza

tb |>
  ggplot(aes(x=fecha,y=fallecidos))+ # fallecidos en el tiempo
  geom_line()+ # línea
  theme_bw()+ # fondo blanco
  annotate(geom="label",x=xl+40,y=yl-20,hjust="left", # etiqueta desplazada del máximo
           label=paste(yl," fue el máximo de fallecidos diarios\n",
                       "y se alcanzó el ",xl))+
  annotate( # flecha desde la etiqueta hasta el máximo
    geom="segment",x=xl+40,y=yl-20,xend=xl,yend=yl,linewidth=0.5,
    arrow=arrow(length=unit(2,"mm"),angle=25,type="closed")
  )

#### [L04-032] geom_text y geom_label para etiquetar puntos
owid_country |>
  filter(continent == "Europe" & population > 2e7) |> # países grandes de Europa
  ggplot(aes(x = gdp_per_capit, y = life_expectancy, label = location)) + # etiqueta = país
    geom_point(color = "steelblue", size = 2) + # puntos
    geom_text(nudge_y = 0.4, size = 3) + # etiquetas de texto
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    labs(x = "PIB per cápita (escala log)", y = "Esperanza de vida") # títulos

#### [L04-033] geom_text y geom_label para etiquetar puntos
owid_country |>
  filter(continent == "Europe" & population > 1e7) |> # países grandes de Europa
  ggplot(aes(x = gdp_per_capit, y = life_expectancy, label = location)) + # etiqueta = país
    geom_point(color = "steelblue", size = 2) + # puntos
    geom_text_repel(size = 2.8, max.overlaps = 20) + # etiquetas sin solaparse
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    labs(x = "PIB per cápita (escala log)", y = "Esperanza de vida") # títulos

#### [L04-034] 4.15 Combinando gráficos
p1 <- owid_country |> # PIB vs. esperanza de vida
  ggplot(aes(x=gdp_per_capit,y=life_expectancy)) +
    geom_point() +
    scale_x_continuous(transform = 'log2')

p2 <- owid_country |> # PIB vs. lavado de manos
  ggplot(aes(x=gdp_per_capit,y=handwashing_facilities)) +
    geom_point() +
    scale_x_continuous(transform = 'log2')

p3 <- owid_country |> # PIB vs. camas hospitalarias
  ggplot(aes(x=gdp_per_capit,y=hospital_beds_per_thousand)) +
    geom_point() +
    scale_x_continuous(transform = 'log2')

p4 <- owid_country |> # PIB vs. índice de desarrollo humano
  ggplot(aes(x=gdp_per_capit,y=human_development_index)) +
    geom_point() +
    scale_x_continuous(transform = 'log2')

wrap_plots(p1, p2, p3, p4, ncol = 2, nrow = 2) # cuadrícula 2x2

#### [L04-035] 4.16 Mapas de calor
# Normalizamos cada columna numérica dividiéndola por su máximo.
# mutate(across(...)) en vez de un bucle
sel_owid_country <- owid_country |>
  filter(continent=="Europe" & is.na(aged_65_older)==FALSE )  |> # países de Europa
  select(location,population:gdp_per_capit,hospital_beds_per_thousand, human_development_index) |> # indicadores
  mutate(across(-location, ~ round(. / max(., na.rm = TRUE), 2))) # normalizamos por el máximo cada columna

#### [L04-036] 4.16 Mapas de calor
sel_owid_country |>
  pivot_longer(population:human_development_index, names_to = "indicator", values_to = "value") |> # formato largo
  ggplot(aes(indicator,location,fill=value)) + # celdas indicador x país
    geom_tile(color = "lightblue", # rejilla
            lwd = 0.5,
            linetype = 1) +
    scale_fill_gradientn(colors = brewer.pal(9, 'YlOrRd'))+ # paleta de color
    theme(axis.text.x = element_text(angle = 45,hjust=1)) # ticks inclinados

#### [L04-037] 4.16 Mapas de calor
owid_country |>
  filter(continent=="Europe" & is.na(aged_65_older)==FALSE )  |> # países de Europa
  select(location,population:gdp_per_capit,hospital_beds_per_thousand, human_development_index) |> # indicadores
  mutate(population=population/1000000) |> # población en millones
  rename(`population (÷ 1000000)`=population)  |> # renombramos con la unidad
  mutate(gdp_per_capit=gdp_per_capit/1000) |> # PIB en miles
  rename(`gdp_per_capit (÷ 1000)`=gdp_per_capit) |> # renombramos con la unidad
  mutate(human_development_index=human_development_index*100) |> # IDH en escala 0-100
  rename(`human_development_index (x 100)`=human_development_index) |> # renombramos con la unidad
  pivot_longer(`population (÷ 1000000)`:`human_development_index (x 100)`, names_to = "indicator", values_to = "value") |> # formato largo
  group_by(indicator) |> # normalizamos cada indicador por separado
  mutate(norm_value = (value - min(na.omit(value))) / (max(na.omit(value)) - min(na.omit(value)))) |> # a escala 0-1
  ungroup() |>
  mutate(value=round(value,digits = 2)) |> # redondeamos la etiqueta
  ggplot(aes(indicator,location,fill=norm_value)) + # color = valor normalizado
     geom_tile(color = "grey80") + # celdas
    scale_fill_gradient(low = "white", high = "steelblue") + # degradado de color
    geom_text(aes(label = value), color = "black") + # valor real como etiqueta
    theme(axis.text.x = element_text(angle = 45,hjust=1),legend.position = "none") # ticks inclinados, sin leyenda

#### [L04-038] 4.17 Wordcloud
  wordcloud(words = sel_owid_country$location, freq = sel_owid_country$gdp_per_capit, min.freq = 0, # tamaño = PIB
          max.words=200, random.order=FALSE, colors=brewer.pal(8, "Dark2")) # paleta de color

#### [L04-039] 4.18 Colores
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  ggplot(aes(x=continent,y=population)) + # sin fill: un solo color
    geom_col(fill="lightblue",color="black") # relleno azul, borde negro

#### [L04-040] 4.18 Colores
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  ggplot(aes(x=continent,y=population,fill=continent)) + # color automático por continente
  geom_col() + # barras
  theme(legend.position = "none") # sin leyenda

#### [L04-041] 4.18 Colores
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  ggplot(aes(x=continent,y=population,fill=continent)) + # color por continente
    geom_col() + # barras
    scale_fill_manual(values = c("white","black","blue","red","green","yellow")) + # colores a mano
  theme(legend.position = "none") # sin leyenda

#### [L04-042] 4.18 Colores
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise(population=sum(population)) |> # sumamos población
  ggplot(aes(x=continent,y=population,fill=continent)) + # color por continente
    geom_col() + # barras
    scale_fill_brewer(palette = "Paired") + # paleta RColorBrewer
  theme(legend.position = "none") # sin leyenda

#### [L04-043] Ampliar el número de colores de una paleta cualitativa
# distancia perceptual mínima entre colores (espacio CIE Lab)
distancia_minima <- function(colores){
  lab <- t(apply(t(col2rgb(colores)/255), 1, function(x) # a espacio Lab
    convertColor(matrix(x, nrow = 1), from = "sRGB", to = "Lab")))
  d <- as.matrix(dist(lab)) # distancias entre todos los pares
  diag(d) <- Inf # ignoramos color consigo mismo
  min(d) # el par más parecido
}

set.seed(42) # reproducibilidad
paleta_polychrome <- as.character( # paleta cualitativa de 20 colores
  Polychrome::createPalette(20, seedcolors = c("#8DD3C7", "#FB8072", "#80B1D3")))

tibble( # comparamos 4 paletas
  paleta = c("Set3 original (12 colores)",
             "Set3 interpolada a 20 con colorRampPalette",
             "20 colores con scales::hue_pal()",
             "20 colores con Polychrome::createPalette()"),
  distancia_minima = c(distancia_minima(brewer.pal(12, "Set3")),
                       distancia_minima(colorRampPalette(brewer.pal(12, "Set3"))(20)),
                       distancia_minima(scales::hue_pal()(20)),
                       distancia_minima(paleta_polychrome))
)

#### [L04-044] Ampliar el número de colores de una paleta cualitativa
NúmeroDeColores <- 20

owid_country |>
  slice_max(population, n = NúmeroDeColores) |> # 20 países más poblados
  arrange(desc(location)) |> # orden alfabético, no por población
  mutate(location = factor(location, levels = location)) |> # fijamos ese orden
  ggplot(aes(x = location, y = population, fill = location)) + # color por país
  geom_col() + # barras
  scale_fill_manual(values = paleta_polychrome) + # paleta de 20 colores
  coord_flip() + # barras horizontales
  theme(legend.position = "none") # sin leyenda

#### [L04-045] Escalas de color accesibles (viridis)
owid_country |> # países OWID
  ggplot(aes(x = gdp_per_capit, y = life_expectancy, color = continent)) + # color por continente
    geom_point(size = 2) + # puntos
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    scale_color_viridis_d() +  # _d discreta, _c continua
    labs(x = "PIB per cápita (escala log)", y = "Esperanza de vida") # títulos

#### [L04-046] 4.19 Themes
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit,y=life_expectancy,color=continent)) + # color por continente
    geom_point() + # puntos
    theme_bw() + # tema blanco y negro
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    labs(title="Esperanza de vida frente al PIB por habitante, por continentes", # título
         x="PIB por habitante (escala logarítmica)", y = "Esperanza de vida (años)") # títulos de los ejes

#### [L04-047] 4.19 Themes
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit,y=life_expectancy,color=continent)) + # color por continente
    geom_point() + # puntos
    scale_x_continuous(transform = 'log2') + # eje x logarítmico
    theme(
      panel.background = element_rect( fill = "ivory", # color de fondo
                                      color = "black", # color del borde
                                      linewidth = 2), # grosor borde
      panel.grid = element_line( color = "blue", # color cuadrícula
                                 linewidth = 0.5, # grosor cuadrícula
                                 linetype = 2), # tipo línea
      axis.title.y = element_blank(), # sin título eje y
      axis.text.x = element_text(angle = 45,hjust=1), # ticks inclinados
      legend.position="none", # sin leyenda
      text = element_text(size = 20) # tamaño de letra
    )

#### [L04-048] 4.19 Themes
# el tema por defecto se fija a "theme_bw"
theme_set(theme_bw())

#### [L04-049] 4.19.1 Diseño títulos y ejes
owid_country |> # países OWID
  ggplot(aes(x=gdp_per_capit,y=life_expectancy,color=continent)) + # color por continente
    geom_point() + # puntos
    labs( title = "Mi Título", # título y subtítulo
          subtitle = "Mi Subtítulo",
          x= "Título eje x", # títulos de los ejes
          y= "Título eje y"
    ) +
    scale_x_continuous(transform = 'log2', # eje x logarítmico
                       n.breaks = 10) + # número de cortes
    scale_y_continuous(n.breaks = 10) # número de cortes eje y

#### [L04-050] coord_cartesian vs. ylim para hacer zoom
p1 <- owid_country |>
  ggplot(aes(x = gdp_per_capit, y = life_expectancy)) + # PIB vs. esperanza de vida
  geom_point(alpha = 0.5) + # puntos semitransparentes
  geom_smooth(method = lm, se = FALSE, color = "red") + # recta de regresión
  scale_x_continuous(transform = 'log2') + # eje x logarítmico
  scale_y_continuous(limits = c(65, 85)) + # recorta y elimina datos fuera del rango
  labs(title = "scale_y_continuous (elimina datos)")

p2 <- owid_country |>
  ggplot(aes(x = gdp_per_capit, y = life_expectancy)) + # PIB vs. esperanza de vida
  geom_point(alpha = 0.5) + # puntos semitransparentes
  geom_smooth(method = lm, se = FALSE, color = "red") + # recta de regresión
  scale_x_continuous(transform = 'log2') + # eje x logarítmico
  coord_cartesian(ylim = c(65, 85)) + # solo zoom, sin eliminar datos
  labs(title = "coord_cartesian (solo zoom)")

wrap_plots(p1, p2, ncol = 2) # los combinamos lado a lado

#### [L04-051] 4.20 Un gráfico pulido de referencia
owid_country |>
  filter(!is.na(gdp_per_capit) & !is.na(life_expectancy)) |> # sin NA
  ggplot(aes(x = gdp_per_capit, y = life_expectancy, color = continent)) + # color por continente
    geom_point(aes(size = population), alpha = 0.7) + # tamaño = población
    geom_text_repel( # etiquetamos solo los países más poblados
      data = ~ dplyr::filter(.x, population > 1.5e8),
      aes(label = location), size = 3, color = "grey30", max.overlaps = 20
    ) +
    scale_x_continuous(transform = 'log2', # eje x logarítmico
                       labels = scales::label_number(scale_cut = scales::cut_short_scale())) + # etiquetas abreviadas
    scale_color_viridis_d() + # paleta accesible
    scale_size_continuous(range = c(1, 10), guide = "none") + # rango de tamaños, sin leyenda
    labs( # títulos y fuente
      title = "Esperanza de vida frente a PIB per cápita",
      subtitle = "Cada punto es un país; el tamaño representa su población",
      x = "PIB per cápita (escala logarítmica)",
      y = "Esperanza de vida (años)",
      color = "Continente",
      caption = "Fuente: Our World in Data (OWID)"
    ) +
    theme_minimal(base_size = 12) + # tema limpio
    theme(plot.title = element_text(face = "bold")) # título en negrita

#### [L04-052] 4.21 Una tabla pulida de referencia: gt
tabla <- owid_country |>
  filter(!is.na(life_expectancy)) |> # sin NA
  slice_max(life_expectancy, n = 10) |> # los 10 países con más esperanza de vida
  select(location, continent, life_expectancy, gdp_per_capit) |> # columnas a mostrar
  gt() |> # tabla gt
  tab_header( # título y subtítulo
    title = "Los 10 países con mayor esperanza de vida",
    subtitle = "Indicadores básicos por país"
  ) |>
  cols_label( # renombramos las columnas
    location = "País",
    continent = "Continente",
    life_expectancy = "Esperanza de vida (años)",
    gdp_per_capit = "PIB per cápita ($)"
  ) |>
  fmt_number(columns = life_expectancy, decimals = 1) |> # 1 decimal
  fmt_number(columns = gdp_per_capit, decimals = 0) |> # sin decimales
  tab_source_note("Fuente: Our World in Data (OWID)") # nota de fuente
tabla

#### [L04-053] Color condicional en gt: la filosofía de capas
tabla |>
  data_color(
    columns = life_expectancy,
    palette = "Blues" # degradado de un solo color: cuanto más oscuro, mayor esperanza de vida
  ) |>
  data_color(
    columns = gdp_per_capit,
    palette = "Oranges" # degradado INDEPENDIENTE para la otra columna numérica
  )

#### [L04-054] 4.22 Exportar gráficos con ggsave
# Guardar el último gráfico generado
ggsave("mi_grafico.png", width = 8, height = 5, dpi = 300)

# Guardar en PDF (ideal para publicaciones, escalable sin pérdida)
ggsave("mi_grafico.pdf", width = 8, height = 5)

# Guardar un gráfico almacenado en una variable
p <- ggplot(owid_country, aes(x = gdp_per_capit, y = life_expectancy)) + geom_point()
ggsave("dispersion.png", plot = p, width = 8, height = 5, dpi = 300)

