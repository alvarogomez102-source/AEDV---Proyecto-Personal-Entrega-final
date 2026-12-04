# 06_visualizacion-dinamica - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L06-001] Instalación y carga de librerías
if (!require(DT)) install.packages('DT')
library(DT)          # tablas interactivas (DataTables)
if (!require(pxR)) install.packages('pxR')
library(pxR)         # lectura de ficheros PC-Axis
if (!require(gifski)) install.packages('gifski')
library(gifski)      # renderizado de GIF (con gganimate)
if (!require(gganimate)) install.packages('gganimate')
library(gganimate)   # animaciones sobre ggplot2
if (!require(highcharter)) install.packages('highcharter')
library(highcharter) # gráficos interactivos (Highcharts)
if (!require(fpp3)) install.packages('fpp3')
library(fpp3)        # series temporales: tsibble, fable, feasts
if (!require(RColorBrewer)) install.packages('RColorBrewer')
library(RColorBrewer)# paletas de colores
if (!require(openxlsx)) install.packages('openxlsx')
library(openxlsx)    # lectura de Excel
if (!require(leaflet)) install.packages('leaflet')
library(leaflet)     # mapas interactivos
if (!require(sf)) install.packages('sf')
library(sf)          # datos geoespaciales, lectura de GeoJSON
if (!require(plotly)) install.packages('plotly')
library(plotly)      # gráficos interactivos (ggplotly)
if (!require(ggplot2)) install.packages('ggplot2')
library(ggplot2)     # gramática de gráficos
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse)   # manipulación y visualización de datos
theme_set(theme_bw()) # tema de los gráficos, igual en todo el libro
source("../utilidades.R") # funciones auxiliares del curso

#### [L06-002] Instalación y carga de librerías
owid_country <- read.xlsx("https://ctim.es/AEDV/data/owid_country.xlsx",sheet=1) |> # países OWID
  as_tibble()

#### [L06-003] 6.1 Diagramas de barras interactivos
p <- owid_country |>  # países OWID
  filter(!is.na(aged_65_older)) |> # solo los países con dato de edad
  mutate(mayores_65 = population*aged_65_older/100, # personas de 65 años o más
         menores_65 = population - mayores_65) |> # el resto de la población
  group_by(continent)  |> # agrupamos por continente
  summarise( # población de cada grupo de edad en el continente
    mayores_65=sum(mayores_65),
    menores_65=sum(menores_65)) |>
  pivot_longer(mayores_65:menores_65, names_to = "edad", values_to = "poblacion") |> # formato largo
  ggplot(aes(x=continent,y=poblacion,fill=edad)) + # color por grupo de edad
    geom_bar(stat = "identity") + # barras apiladas
    labs(title = "Población por continente y grupo de edad")
ggplotly(p) # versión interactiva

#### [L06-004] 6.1 Diagramas de barras interactivos
p_titulos <- p + # el mismo diagrama de barras
  labs(x = "", y = "Habitantes", fill = "Grupo de edad") # el título y el subtítulo van en layout()

ggplotly(p_titulos) |>
  layout(title = list(text = paste0("Población por continente y grupo de edad", # título
                                    "<br><sup>Países con dato del porcentaje de mayores de 65 años</sup>")), # subtítulo
         margin = list(t = 80)) # hueco extra arriba: el título ocupa dos líneas y sin margen se sale del gráfico

#### [L06-005] 6.2 Gráficos circulares interactivos
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  dplyr::summarise(population=sum(population)) |> # sumamos población
  plotly::plot_ly(
   labels = ~continent, # sectores = continentes
   values = ~population, # tamaño = población
   textinfo='label+percent',
   insidetextorientation='radial'
  ) |>
  add_pie() |> # gráfico circular
  hide_legend() |> # sin leyenda
  layout(title = "Población mundial por continente")

#### [L06-006] 6.3 Gráficos de donuts interactivos
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  dplyr::summarise(population=sum(population)) |> # sumamos población
  plotly::plot_ly(
   labels = ~continent, # sectores = continentes
   values = ~population, # tamaño = población
   textinfo='label+percent',
   insidetextorientation='radial'
  ) |>
  add_pie(hole=0.4) |> # con agujero central
  hide_legend() |> # sin leyenda
  layout(title = "Población mundial por continente (donut)")

#### [L06-007] 6.4 Diagramas de cajas interactivos
p <- owid_country |> # países OWID
  ggplot(aes(x=continent,y=gdp_per_capit,fill=continent,label=location)) + # PIB por continente
    geom_boxplot(outlier.shape = NA) + # cajas sin marcar outliers aparte
    geom_jitter(shape=16, position=position_jitter(0.2))+ # puntos con dispersión horizontal
    labs(title = "PIB por habitante, por continente") +
    theme(legend.position = "none") # sin leyenda
ggplotly(p,tooltip=c("location","gdp_per_capit")) |> # solo estos campos en el tooltip
  aedv_ocultar_atipicos_cajas() # cada atípico, una sola vez

#### [L06-008] 6.4 Diagramas de cajas interactivos
p <- owid_country |> # países OWID
  ggplot(aes(x=continent,y=gdp_per_capit,
             text = paste('País: ', location, # texto del tooltip a medida
                          '<br>PIB per cápita: ', gdp_per_capit))
                    ) +
    geom_boxplot(aes(fill = continent), outlier.shape = NA) + # cajas rellenas por continente, sin marcar outliers aparte
    geom_jitter(aes(color = location == "Spain"), shape=16, position=position_jitter(0.2))+ # puntos con dispersión horizontal; color según si es España
    scale_color_manual(values = c(`TRUE` = "red", `FALSE` = "black")) + # España en rojo, el resto en negro
    labs(title = "PIB por habitante, por continente (España en rojo)") +
    theme(legend.position = "none") # sin leyenda
ggplotly(p,tooltip=c("text")) |> # usamos el texto formateado
  aedv_ocultar_atipicos_cajas() # cada atípico, una sola vez

#### [L06-009] 6.5 Diagramas de dispersión interactivos
p <- owid_country |> # países OWID
  mutate(gdp_per_capit=round(gdp_per_capit)) |> # redondeamos para el tooltip
  ggplot(aes(x=gdp_per_capit,y=life_expectancy,color=continent,label=location)) + # color por continente
    geom_point() + # puntos
    scale_x_continuous(transform = 'log2')+ # eje x logarítmico
    labs(title = "Esperanza de vida frente al PIB por habitante") +
    theme(legend.position = "none") # sin leyenda
  ggplotly(p) # versión interactiva

#### [L06-010] 6.6 Combinando gráficos interactivos con subplot
p1 <- owid_country |>
  mutate(gdp_per_capit = round(gdp_per_capit)) |> # redondeamos para el tooltip
  ggplot(aes(x = gdp_per_capit, y = life_expectancy, color = continent, label = location)) + # PIB vs. esperanza de vida
    geom_point() +
    scale_x_continuous(transform = 'log2') +
    labs(title = "Esperanza de vida vs PIB") +
    theme(legend.position = "none")

p2 <- owid_country |>
  mutate(gdp_per_capit = round(gdp_per_capit)) |> # redondeamos para el tooltip
  ggplot(aes(x = gdp_per_capit, y = human_development_index, color = continent, label = location)) + # PIB vs. IDH
    geom_point() +
    scale_x_continuous(transform = 'log2') +
    labs(title = "IDH vs PIB") +
    theme(legend.position = "none")

subplot(ggplotly(p1), ggplotly(p2), nrows = 1, shareY = FALSE, titleX = TRUE) # los combinamos lado a lado

#### [L06-011] 6.7 Gráficos interactivos con highcharter
owid_country |>  # países OWID
  group_by(continent) |> # agrupamos por continente
  summarise(population = sum(population)) |> # sumamos población
  hchart("column", hcaes(x = continent, y = population), name = "Población") |> # barras verticales
  hc_title(text = "Población por continente") |> # título
  hc_xAxis(title = list(text = "")) |> # sin título en el eje x
  hc_yAxis(title = list(text = "Habitantes")) # título del eje y

#### [L06-012] 6.7 Gráficos interactivos con highcharter
owid_country |>  # países OWID
  filter(!is.na(gdp_per_capit), !is.na(life_expectancy)) |> # países con los dos datos
  mutate(gdp_per_capit = round(gdp_per_capit)) |> # redondeamos para el cuadro emergente
  hchart("scatter", hcaes(x = gdp_per_capit, y = life_expectancy, group = continent)) |> # una serie por continente
  hc_title(text = "Esperanza de vida frente al PIB por habitante") |> # título
  hc_xAxis(type = "logarithmic", title = list(text = "PIB por habitante (escala logarítmica)")) |> # eje x logarítmico
  hc_yAxis(title = list(text = "Esperanza de vida (años)")) |> # título del eje y
  hc_tooltip(pointFormat = "{point.location}: {point.x} $, {point.y} años") # contenido del cuadro emergente

#### [L06-013] 6.8 Gráficos de línea interactivos
ConsumoVehiculos <- read.xlsx("https://ctim.es/AEDV/data/ConsumoVehiculos.xlsx",startRow = 6) |> # datos ORNL
  as_tibble()
str(ConsumoVehiculos) # estructura de la tabla

#### [L06-014] 6.8 Gráficos de línea interactivos
# 1 milla = 1.60934 km; 1 galón (US) = 3.78541 litros
p <- ConsumoVehiculos |>
  pivot_longer(Gasoline.Midsize.Car:Hybrid.Midsize.Car, names_to = "Car.Type", values_to = "Millas.Por.Galon") |> # formato largo
  mutate(`speed (km/h)` = speed * 1.60934, # a km/h
         `km/L` = Millas.Por.Galon * 1.60934 / 3.78541) |> # a km/L
  ggplot(aes(x=`speed (km/h)`,y=`km/L`,colour=Car.Type))+ # color por tipo de coche
  geom_line()+ # líneas
  geom_point() +
  labs(title = "Eficiencia (km/L) según la velocidad, por tipo de vehículo")
ggplotly(p)

#### [L06-015] 6.9 Mapas de calor interactivo
consumo_resumen <- ConsumoVehiculos |>
  pivot_longer(Gasoline.Midsize.Car:Hybrid.Midsize.Car,
               names_to = "Car.Type", values_to = "Millas.Por.Galon") |>
  mutate(`speed (km/h)` = round(speed * 1.60934, 1),
         Km.Por.Litro = round(Millas.Por.Galon * 1.60934 / 3.78541, 1)) |>
  filter(`speed (km/h)` %in% c(120.7, 88.5, 72.4)) |>
  select(Car.Type, `speed (km/h)`, Km.Por.Litro) |>
  pivot_wider(names_from = `speed (km/h)`, values_from = Km.Por.Litro,
              names_prefix = "kml_") |>
  transmute(
    # conservamos el orden del fichero original (gasolina, diésel, híbrido)
    Car.Type = factor(str_replace_all(Car.Type, "\\.", " "), levels = rev(unique(str_replace_all(Car.Type, "\\.", " ")))),
    `120.7 km/h` = kml_120.7,
    `88.5 km/h`  = kml_88.5,
    `Var. 88.5 vs 120.7 (%)` = round(100 * (kml_88.5 - kml_120.7) / kml_120.7, 1),
    `72.4 km/h`  = kml_72.4,
    `Var. 72.4 vs 88.5 (%)`  = round(100 * (kml_72.4 - kml_88.5) / kml_88.5, 1)
  )

consumo_resumen

#### [L06-016] 6.9 Mapas de calor interactivo
p <- consumo_resumen |>
  pivot_longer(-Car.Type, names_to = "metrica", values_to = "valor") |>
  mutate(metrica = factor(metrica, levels = c(
    "120.7 km/h", "88.5 km/h", "Var. 88.5 vs 120.7 (%)",
    "72.4 km/h", "Var. 72.4 vs 88.5 (%)"))) |>
  group_by(metrica) |>
  mutate(valor_norm = (valor - min(valor)) / (max(valor) - min(valor))) |>
  ungroup() |>
  # las columnas "Var." son porcentajes; el resto, km/L
  mutate(unidad = if_else(str_starts(as.character(metrica), "Var"), "%", "km/L"),
         etiqueta = paste(valor, unidad)) |>
  ggplot(aes(metrica, Car.Type, fill = valor_norm)) +
    geom_tile(color = "grey80") +
    # texto blanco sobre las celdas oscuras, gris oscuro sobre las claras
    geom_text(aes(label = etiqueta, color = valor_norm > 0.5), size = 3, show.legend = FALSE) +
    scale_fill_gradient(low = "white", high = "steelblue") +
    scale_color_manual(values = c(`TRUE` = "white", `FALSE` = "grey20")) +
    labs(x = "", y = "", title = "Eficiencia y variación porcentual, por tipo de vehículo y velocidad") +
    theme(axis.text.x = element_text(angle = 30, hjust = 1), legend.position = "none")

ggplotly(p, tooltip = c("metrica", "Car.Type", "valor"))

#### [L06-017] 6.10 Series temporales interactivas y gráficos de área
# Evolución de la población por continente
owid_population <- read_csv("https://ctim.es/AEDV/data/owid_population.csv") |>
  as_tibble() |>
  filter(Entity %in% c("North America","South America","Europe","Asia",
                      "Africa","Oceania")
)

#### [L06-018] 6.10 Series temporales interactivas y gráficos de área
p <- owid_population |>
  rename(Population=`Population (historical estimates)`) |> # nombre más corto
  ggplot(aes(Year,Population,colour=Entity)) + # color por continente
  geom_line() + # líneas
  labs(title = "Evolución de la población por continente")

ggplotly(p) |>
  layout(hovermode = "x unified") # un solo tooltip con todas las series del año

#### [L06-019] 6.10 Series temporales interactivas y gráficos de área
p <- owid_population |>
  group_by(Year) |> # % relativo a cada año
  mutate(`Population Percentage` = 100*`Population (historical estimates)`/
           sum(`Population (historical estimates)`)) |>
  ggplot(aes(Year,`Population Percentage`,fill=Entity)) + # color por continente
  geom_col(width = 1) + # barras apiladas y pegadas: aspecto de área
  labs(title = "Porcentaje de población por continente, sobre el total mundial")

ggplotly(p) # versión interactiva

#### [L06-020] Representación interactiva de una predicción
meses_es <- c("Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio", # nombres de los meses del ISTAC,
              "Agosto","Septiembre","Octubre","Noviembre","Diciembre")  # para no depender del idioma del sistema
istac_aeropuertos <- read.px("https://ctim.es/AEDV/data/istac_aeropuertos.px") |> # datos del ISTAC
as_tibble() |>
filter(word(Periodos,2)!="TOTAL" & is.na(value)==FALSE & word(Periodos,1)!="2020") |> # sin totales, NA ni 2020
  mutate(date = make_yearmonth(year = as.integer(word(Periodos,1)), # fecha mensual: año...
                               month = match(word(Periodos,2), meses_es))) |> # ...y nº de mes
  select(date,pasajeros=value) |>
  as_tsibble(index=date) # tsibble mensual

#### [L06-021] Representación interactiva de una predicción
prediccion <- aedv_prediccion_arima(istac_aeropuertos, h = "2 years")

# En el tramo observado, "prediccion" es el ajuste del modelo y la banda tiene
# anchura nula; a partir del primer mes predicho, la banda se abre
prediccion |> tail(3)

#### [L06-022] Representación interactiva de una predicción
aedv_dibujar_arima_dinamico(prediccion, titulo = "Predicción ARIMA de la llegada de pasajeros a Canarias", y_lab = "pasajeros")

#### [L06-023] Representación interactiva de una predicción
prediccion_stl <- aedv_prediccion_stl_arima(istac_aeropuertos, h = 24) # 24 meses

aedv_dibujar_stl_arima_dinamico(prediccion_stl, titulo = "Predicción STL + ARIMA de la llegada de pasajeros a Canarias", y_lab = "pasajeros")

#### [L06-024] Predicción interactiva con intervalos no paramétricos
# validación cruzada temporal: pliegues de 120 meses y horizonte de 12 meses
cv_stl <- aedv_cv_stl_arima(istac_aeropuertos, h = 12, tamano_pliegue = 120)

# la predicción se entrena solo con el último pliegue, para ser coherente con la
# validación cruzada: periodos_atras = tamaño del pliegue
stl_12 <- aedv_prediccion_stl_arima(istac_aeropuertos, h = 12, periodos_atras = 120)

# se sustituye la banda del modelo por los cuantiles empíricos del error
stl_cv <- aedv_aplicar_bandas_cv(stl_12, cv_stl$bandas)

#### [L06-025] Predicción interactiva con intervalos no paramétricos
aedv_dibujar_stl_arima_dinamico(stl_cv, titulo = "Predicción STL + ARIMA de la llegada de pasajeros (banda no paramétrica)", y_lab  = "pasajeros")

#### [L06-026] Países del mundo
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/geo_countries.geojson") # geometría de los países
geoj |> as_tibble()

#### [L06-027] Países del mundo
etiquetas <- paste0("<b>", geoj$ADMIN, "</b><br>Código ISO: ", geoj$ISO_A3) |> # nombre y código ISO
  lapply(htmltools::HTML) # cada etiqueta se interpreta como HTML
geoj |>
  leaflet() |> # mapa base
  addPolygons(label = etiquetas,weight = 0.5) # un polígono por país

#### [L06-028] Datos de Canarias
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/geo_canarias_municipios.geojson") # geometría de municipios
geoj |> as_tibble()|>
  head() |>
  knitr::kable()

#### [L06-029] Datos de Canarias
etiquetas <-paste("<strong> Municipio: ",geoj$etiqueta ,"</strong><br>GEOCODE: ",geoj$geocode, # etiqueta HTML
                  "<br>longitud: ",geoj$longitud,
                  "<br>latitud: ",geoj$latitud) |>
  lapply(htmltools::HTML)
geoj |>
  leaflet() |> # mapa base
  addPolygons(label = etiquetas,weight = 0.5) # un polígono por municipio

#### [L06-030] Datos de España
# Dibuja los polígonos de un objeto sf con sus etiquetas
mapa_poligonos <- function(geoj, etiquetas, weight = 0.5) {
  geoj |>
    leaflet() |>
    addPolygons(label = lapply(etiquetas, htmltools::HTML), weight = weight)
}

#### [L06-031] Autonomías
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/ccaa.geojson") # geometría de las autonomías
geoj |> as_tibble()|>
  knitr::kable()

#### [L06-032] Autonomías
mapa_poligonos(geoj, geoj$ccaa.shortname.es) # nombre de la autonomía como etiqueta

#### [L06-033] Provincias
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/esp_prov.geojson") |> # geometría de las provincias
  filter(nuts2.name=="Galicia") # solo Galicia

geoj |> as_tibble()|>
  knitr::kable()

#### [L06-034] Provincias
mapa_poligonos(geoj, geoj$prov.shortname.es) # nombre de la provincia como etiqueta

#### [L06-035] Municipios
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/esp_mun.geojson") |> # geometría de todos los municipios
  filter(ine.ccaa.name=="Galicia") # solo Galicia

geoj |> as_tibble()|>
  head() |> 
  knitr::kable()

#### [L06-036] Municipios
mapa_poligonos(geoj, geoj$name) # nombre del municipio como etiqueta

#### [L06-037] 6.12 Mapas con OpenStreetMap
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/geo_canarias_municipios.geojson") # geometría de municipios
geoj_ti <- geoj |>
  as_tibble() |> # quitamos la geometría, solo nos interesan las coordenadas
  rename(nombre=etiqueta) |>
  select(nombre,geocode,latitud,longitud)
geoj_ti |>
  print(n=3)

#### [L06-038] 6.12 Mapas con OpenStreetMap
etiquetas <- paste("<strong>",geoj_ti$nombre,"</strong>") |>
  lapply(htmltools::HTML)
geoj |>
  leaflet() |>
  addTiles() |> # mapa base OpenStreetMap
  addMarkers(
    geoj_ti$longitud,
    geoj_ti$latitud,
    label = etiquetas,
    clusterOptions = markerClusterOptions() # agrupa marcadores cercanos al alejar el zoom
  )

#### [L06-039] 6.12 Mapas con OpenStreetMap
# Leemos un fichero que contiene la superficie y el código INE de los municipios
istac_municipios <- read.xlsx("https://ctim.es/AEDV/data/istac_municipios_ine_codes.xlsx") |>
  as_tibble()
istac_municipios |>
  print(n=3)

#### [L06-040] 6.12 Mapas con OpenStreetMap
# Unimos la superficie a la GEOMETRÍA usando el código del INE, presente en las dos
# tablas. Un objeto sf es una tabla, así que left_join funciona sobre él directamente
geoj <- geoj |>
  left_join(istac_municipios |> select(ine_code, nombre3, superficie),
            by = c("geocode" = "ine_code"))

# Comprobamos que ningún municipio se ha quedado sin superficie
sum(is.na(geoj$superficie))

#### [L06-041] 6.12 Mapas con OpenStreetMap
etiquetas <- paste("<strong>",geoj$nombre3,"</strong><br/>",geoj$superficie," km²") |>
  lapply(htmltools::HTML)
geoj |>
  leaflet() |>
  addTiles() |> # mapa base
  addCircles(
    lng = ~longitud,
    lat = ~latitud,
    weight = 1,
    radius = ~sqrt(superficie) * 300, # área proporcional a la superficie
    label= etiquetas
  )

#### [L06-042] 6.12 Mapas con OpenStreetMap
etiquetas <- paste("<strong>",geoj$nombre3,"</strong><br/>",geoj$superficie," km²") |>
  lapply(htmltools::HTML)
geoj |>
  leaflet() |>
  setView(lng = -15.6, lat = 27.95, zoom = 10) |> # centrado en Gran Canaria
  addTiles() |> # mapa base
  addPolygons(
    color = "blue", weight = 2, dashArray = "3", fillOpacity = 0., # solo el borde, sin relleno
    highlightOptions = highlightOptions(
      color = "black", weight = 4, dashArray = "", fillOpacity = 0., bringToFront = TRUE # resalte al pasar el ratón
    ),
    label = etiquetas
  ) |>
  addMiniMap(position = "bottomright", width = 120, height = 120) # mapa de referencia

#### [L06-043] Control de capas en mapas
etiquetas_poligonos <- paste("<strong>",geoj$nombre3,"</strong>") |>
  lapply(htmltools::HTML)
etiquetas_marcadores <- paste("<strong>",geoj_ti$nombre,"</strong>") |>
  lapply(htmltools::HTML)

geoj |>
  leaflet() |>
  addTiles() |>
  addPolygons( # capa de límites municipales
    group = "Límites municipales",
    color = "blue", weight = 1, fillOpacity = 0.1,
    label = etiquetas_poligonos
  ) |>
  addMarkers( # capa de marcadores
    geoj_ti$longitud, geoj_ti$latitud,
    group = "Marcadores",
    label = etiquetas_marcadores,
    clusterOptions = markerClusterOptions()
  ) |>
  addLayersControl( # control para activar/desactivar cada capa
    overlayGroups = c("Límites municipales", "Marcadores"),
    options = layersControlOptions(collapsed = FALSE)
  )

#### [L06-044] 6.13 Mapas coropléticos
geoj <- aedv_leer_geojson("https://ctim.es/AEDV/data/geo_countries.geojson") # geometría de los países
geoj |> as_tibble()

#### [L06-045] 6.13 Mapas coropléticos
geoj <- geoj |>
  left_join(owid_country |> select(iso_code, gdp_per_capit), # unimos el PIB per cápita
            by = c("ISO_A3" = "iso_code"))

sum(is.na(geoj$gdp_per_capit)) # países sin dato de PIB

#### [L06-046] 6.13 Mapas coropléticos
etiquetas <-paste("<strong> ",geoj$ADMIN ,"</strong><br>PIB/CAPITA: ",round(geoj$gdp_per_capit)) |>
  lapply(htmltools::HTML)
pal <- colorQuantile("YlOrRd", geoj$gdp_per_capit, n = 9) # paleta por percentiles
geoj |>
  leaflet() |>
  setView(lng = 5, lat = 22, zoom = 2) |> # vista inicial del mapa
  addPolygons(
    fillColor = ~pal(gdp_per_capit), # color según el PIB
    weight = 2, opacity = 1, color = "white", dashArray = "3", fillOpacity = 0.7,
    highlightOptions = highlightOptions(
      weight = 2, color = rgb(0.2,0.2,0.2), dashArray = "", fillOpacity = 0.7, bringToFront = TRUE # resalte
    ),
    label = etiquetas
  ) |>
  addLegend("bottomleft", pal = pal, values = ~gdp_per_capit, # leyenda de colores
    title = "PIB/habit.",
    labFormat = function(type, cuts, p) { # rango de valores de cada tramo
          n = length(cuts)
          x = format(round(cuts), big.mark = ".", trim = TRUE) # miles separados con punto
          paste(x[-n], "–", x[-1])
        },
    opacity = 1
  )

#### [L06-047] 6.13 Mapas coropléticos
aedv_mapa_coropletico(geoj, geoj$gdp_per_capit, etiquetas, "PIB/habit.", # mismo mapa en una instrucción
                      lng = 5, lat = 22, zoom = 2)

#### [L06-048] Mapa coroplético de España por comunidades autónomas
# Leemos datos del INE de salario medio por CCAA. El nombre viene precedido de su
# código oficial ("01 Andalucía"): separamos el código y el nombre en dos columnas
salarios_ccaa <- read.px('https://ctim.es/AEDV/data/INE.SUELDOS.COMUNIDADES.px') |>
  as_tibble() |>
  filter(Tipo.de.jornada == "Total", Decil == "Total decil", Periodo == 2022) |>
  mutate(codigo = substr(Comunidades.y.Ciudades.Autonómas, 1, 2),
         ccaa   = substr(Comunidades.y.Ciudades.Autonómas, 4, 100)) |>
  select(codigo, ccaa, salario = value)

salarios_ccaa |>
  print(n = 3)

#### [L06-049] Mapa coroplético de España por comunidades autónomas
# Leemos el geojson de las CCAA y le unimos el salario por el código oficial
geoj_ccaa <- aedv_leer_geojson("https://ctim.es/AEDV/data/ccaa.geojson") |>
  left_join(salarios_ccaa |> select(codigo, salario),
            by = c("codauto" = "codigo"))

# Comunidades sin salario asignado
sum(is.na(geoj_ccaa$salario))

#### [L06-050] Mapa coroplético de España por comunidades autónomas
etiquetas <- paste("<strong>", geoj_ccaa$ccaa.shortname.es,
                   "</strong><br>Salario medio: ", round(geoj_ccaa$salario), "€") |>
  lapply(htmltools::HTML)

pal_ccaa <- colorNumeric("YlOrRd", geoj_ccaa$salario) # escala lineal, no por cuantiles

geoj_ccaa |>
  leaflet() |>
  setView(lng = -3.7, lat = 40.0, zoom = 5) |> # vista inicial centrada en España
  addPolygons(
    fillColor = ~pal_ccaa(salario), # color según el salario
    weight = 1, color = "grey50", fillOpacity = 0.7,
    highlightOptions = highlightOptions(
      weight = 3, color = "black", fillOpacity = 0.85, bringToFront = TRUE # resalte
    ),
    label = etiquetas
  ) |>
  addLegend("bottomright", pal = pal_ccaa, values = ~salario, # leyenda de colores
            title = "Salario medio (€)", opacity = 0.8)

#### [L06-051] 6.14 Gráficos animados
INE.poblacion <- readRDS(url("https://ctim.es/AEDV/data/INE.poblacion.rds")) |> # datos del INE
  as_tibble()

#### [L06-052] 6.14 Gráficos animados
INE.poblacion |>
  filter(Sexo!="Total",Nacionalidad!="Total",Comunidad!="Total Nacional") |> # sin totales
  mutate(`Nacionalidad/Sexo`=paste0(Nacionalidad,"/",Sexo))  |> # atributo combinado
  mutate(Comunidad=factor(Comunidad,levels=unique(Comunidad))) |> # orden fijo
  plot_ly(
    x = ~value,
    y = ~Comunidad,
    color = ~`Nacionalidad/Sexo`,
    frame = ~Periodo, # variable de animación
    type = "bar",
    # con 19 comunidades x 4 barras agrupadas por cada una, la altura por
    # omisión (480 px) deja cada barra en unos pocos píxeles: se amplía aquí,
    # en plot_ly() y no en layout(), porque solo así crece también el
    # contenedor HTML del widget -si no, con layout(height=...) el eje x y
    # los controles de la animación quedaban recortados por debajo de los
    # 480 px del contenedor, que no había cambiado de tamaño-
    height = 900
  ) |>
  layout(barmode = "group", bargap = 0.15, # barras agrupadas, no apiladas
         title = "Población por comunidad autónoma, nacionalidad y sexo")

#### [L06-053] 6.14 Gráficos animados
p <-INE.poblacion |>
  filter(Comunidad=="Total Nacional",Nacionalidad!="Total") |> # total nacional, sin fila "Total"
  group_by(Periodo,Sexo) |> # % relativo a cada año y sexo
  mutate(Porcentaje.Población.Extranjera =100*value/sum(value)) |>
  ungroup() |>
  filter(Nacionalidad=="Extranjera") |> # nos quedamos con el % de extranjeros
  ggplot(aes(x=Periodo,y=Porcentaje.Población.Extranjera,colour=Sexo)) + # color por sexo
  geom_line() + # línea
  scale_colour_brewer(palette = "Set1") + # paleta cualitativa
  labs(x="", title = "Porcentaje de población extranjera en España, por sexo") +
  transition_reveal(Periodo) # anima revelando año a año
animate(p,fps = 10,end_pause = 40)

#### [L06-054] Otras transiciones de gganimate
p <- owid_country |>
  filter(!is.na(gdp_per_capit)) |> # sin NA
  ggplot(aes(x = gdp_per_capit, fill = continent)) + # color por continente
  geom_histogram(bins = 20, alpha = 0.7, show.legend = FALSE) + # histograma
  scale_x_continuous(transform = 'log2') + # eje x logarítmico
  labs(title = "Continente: {closest_state}", x = "PIB per cápita (log)", y = "Nº países") + # título dinámico
  transition_states(continent, transition_length = 2, state_length = 3) + # un estado por continente
  shadow_mark(alpha = 0.15) # rastro de los estados anteriores

animate(p, fps = 10, end_pause = 30) # generamos el GIF

#### [L06-055] Otras transiciones de gganimate
# Orden FIJO de los países (el mismo del filtro de abajo, por población): si
# "country" se deja como texto, plot_ly asigna el color por orden alfabético, que
# no es más arbitrario pero tampoco aporta nada. Fijarlo como factor deja claro
# de dónde sale el orden y asegura que cada país conserva su color aunque cambie
# el filtro.
paises_poblados <- c("China", "India", "United States", "Indonesia", "Pakistan",
                     "Nigeria", "Brazil", "Bangladesh", "Russia")

# Paleta de 9 colores muy separados entre sí en tono, luminosidad y saturación,
# elegida a propósito frente a la paleta cualitativa por defecto de plotly (o
# ColorBrewer "Set1"), que con 9 niveles deja colores casi idénticos. Con 9
# países en un diagrama de DISPERSIÓN -sin el orden fijo de una barra o una
# línea, cualquier punto puede acabar junto a cualquier otro en la pantalla- no
# existe ninguna combinación de 9 colores que sea distinguible para una persona
# con daltonismo en los 36 pares posibles: es un límite geométrico del círculo
# de tonos, no un fallo de esta paleta en concreto. Por eso el país de cada
# punto se apoya también en la leyenda y en el cuadro emergente (`text`), que lo
# identifican por su nombre y no solo por el color.
colores_paises <- c("#ff0081", "#bb0000", "#e57600", "#316000", "#00c560",
                    "#006d97", "#0097ff", "#5200e4", "#e42ef6")

read.xlsx("https://ctim.es/AEDV/data/owid-co2-data-resumen.xlsx") |> # emisiones de CO2
  as_tibble() |>
  filter(iso_code %in% c("CHN","IND","USA","IDN","PAK","NGA","BRA","BGD","RUS"), # países más poblados
         year >= 1950) |>
  # las emisiones vienen en millones de toneladas: las pasamos a toneladas por habitante
  mutate(coal_co2_per_capita = coal_co2 * 1e6 / population,
         oil_co2_per_capita  = oil_co2  * 1e6 / population,
         country = factor(country, levels = paises_poblados)) |> # color fijo por país
  select(country,year,population,coal_co2_per_capita,oil_co2_per_capita) |>
  arrange(year, country) |> # orden temporal para la animación
  plot_ly(
    x = ~coal_co2_per_capita,
    y = ~oil_co2_per_capita,
    color = ~country,
    colors = colores_paises,
    size = ~population, # tamaño = población
    sizes = c(20, 800),
    frame = ~year, # variable de animación
    text = ~country,
    hoverinfo = "text",
    type = "scatter",
    mode = "markers"
  ) |>
  layout(title = "Emisiones de CO2 por habitante: carbón frente a petróleo",
         xaxis = list(title = "CO2 por habitante debido al carbón (t)"), # títulos de los ejes
         yaxis = list(title = "CO2 por habitante debido al petróleo (t)")) |>
  animation_opts(frame = 200) # velocidad de la animación

#### [L06-056] 6.15 Visualización dinámica de tablas
owid_country |>
  relocate(location) |> # location en primer lugar
  datatable(
    extensions = 'FixedColumns', # columnas fijas al hacer scroll
    options = list(
      scrollX = TRUE,
      scrollY = "400px",
      paging = FALSE,
      fixedColumns = list(leftColumns = 2) # fijamos las 2 primeras columnas
  )
)

#### [L06-057] Formato condicional en tablas
owid_country |>
  select(location, continent, life_expectancy, gdp_per_capit, human_development_index) |> # columnas de interés
  filter(!is.na(human_development_index)) |> # sin NA
  datatable(options = list(pageLength = 10, scrollX = TRUE)) |>
  formatStyle( # color de fondo por rango
    'life_expectancy',
    backgroundColor = styleInterval(c(65, 75), c('#FF6B6B', '#FFE66D', '#4ECDC4'))
  ) |>
  formatStyle( # barra de progreso proporcional al valor
    'human_development_index',
    background = styleColorBar(range(owid_country$human_development_index, na.rm = TRUE), '#6C5CE7'),
    backgroundSize = '95% 80%',
    backgroundRepeat = 'no-repeat',
    backgroundPosition = 'center'
  ) |>
  formatRound(columns = c('life_expectancy', 'gdp_per_capit', 'human_development_index'), digits = 2) # redondeo

