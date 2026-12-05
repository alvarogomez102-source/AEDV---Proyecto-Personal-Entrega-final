# 03_datos - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/datos.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L03-001] Instalación y carga de librerías
if (!require(openxlsx)) install.packages('openxlsx')
library(openxlsx)  # lectura/escritura de Excel
if (!require(pxR)) install.packages('pxR')
library(pxR)       # lectura de ficheros PC-Axis
if (!require(jsonlite)) install.packages('jsonlite')
library(jsonlite)  # lectura/escritura de JSON
if (!require(arrow)) install.packages('arrow')
library(arrow)     # formato columnar Parquet
if (!require(skimr)) install.packages('skimr')
library(skimr)     # resumen exploratorio (skim)
if (!require(janitor)) install.packages('janitor')
library(janitor)   # limpieza de nombres de columnas
if (!require(naniar)) install.packages('naniar')
library(naniar)    # análisis de valores faltantes
if (!require(gt)) install.packages('gt')
library(gt)        # tablas con formato: revisión de emparejamientos coloreada
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse) # dplyr, tidyr, readr, ggplot2...
source("../utilidades.R") # funciones auxiliares del curso

#### [L03-002] 3.1 Bases de datos
# La tabla mtcars es una de las bases de datos de ejemplo clásicas de R,
# con información técnica de 32 modelos de automóviles de los años 70.
head(mtcars)

#### [L03-003] Formato CSV
# Leemos el fichero CSV de la OWID con datos de población mundial.
# glimpse() imprime la estructura de la tabla: tipos de columnas y primeros valores.
owid_population <- read_csv("https://ctim.es/AEDV/data/owid_population.csv") # devuelve ya un tibble
glimpse(owid_population)

#### [L03-004] Formato CSV
owid_population

#### [L03-005] Formato TSV
ISTAC_RentaDisponible <- read_tsv("https://ctim.es/AEDV/data/ISTAC_RentaDisponibleMunicipios.tsv") # renta ISTAC
glimpse(ISTAC_RentaDisponible) # estructura de la tabla

#### [L03-006] Formato TSV
ISTAC_RentaDisponible

#### [L03-007] Formato EXCEL
# Leemos desde el repositorio de datos del curso una tabla simplificada de la OWID
# con indicadores básicos por países (población, esperanza de vida, PIB, etc.)
owid_country <- read.xlsx("https://ctim.es/AEDV/data/owid_country.xlsx",sheet=1) |>
  as_tibble()
glimpse(owid_country) # glimpse() imprime la estructura de la tabla

#### [L03-008] Formato PC-Axis
# Leemos un fichero PC-Axis del ISTAC con datos de población por municipios canarios.
# La función read.px() preserva la estructura multidimensional de la consulta.
istac_poblacion <- read.px("https://ctim.es/AEDV/data/PoblacionMunicipiosCanarios.px")|> 
  as_tibble() 
istac_poblacion  |>
  print(n=5)

#### [L03-009] Formato RDS
fichero_rds <- file.path(tempdir(), "owid_population.rds") # ruta en la carpeta temporal
saveRDS(owid_population, fichero_rds) # guardamos en disco

#### [L03-010] Formato RDS
readRDS(fichero_rds) |> # leemos de disco
  as_tibble() |>
  glimpse() # estructura de la tabla

#### [L03-011] Formato RDS
readRDS(url("https://ctim.es/AEDV/data/owid_population.rds")) |> # leemos desde una URL
  as_tibble() |>
  glimpse() # estructura de la tabla

#### [L03-012] Formato Parquet
# Guardar una tabla en formato Parquet
fichero_parquet <- file.path(tempdir(), "owid_population.parquet") # en la carpeta temporal
write_parquet(owid_population, fichero_parquet)

# Leerla de nuevo (conserva los tipos de las columnas)
read_parquet(fichero_parquet) |>
  as_tibble() |>
  glimpse()

#### [L03-013] Formato JSON
paises_json <- fromJSON("https://ctim.es/AEDV/data/ejemplo.json") |> # leemos el JSON
  as_tibble()
paises_json

#### [L03-014] Formato JSON
# JSON escrito a mano como string
json_texto <- '[
  {"nombre": "Madrid", "temperatura": 32.5, "humedad": 25},
  {"nombre": "Barcelona", "temperatura": 28.1, "humedad": 65},
  {"nombre": "Las Palmas", "temperatura": 24.3, "humedad": 70}
]'
fromJSON(json_texto) |> as_tibble() # lo convertimos a tibble

#### [L03-015] Formato JSON
datos <- tibble(ciudad = c("Telde", "Arucas"), poblacion = c(102164, 38204))
toJSON(datos, pretty = TRUE) # tibble a JSON legible

#### [L03-016] Texto sin formato
UN_population2 <- read_lines("https://ctim.es/AEDV/data/UN_population.csv") # como vector de líneas

UN_population2[1] # primera línea

#### [L03-017] Texto sin formato
UN_population2[2] # segunda línea

#### [L03-018] Texto sin formato
UN_population2[3] # tercera línea

#### [L03-019] Texto sin formato
# eliminamos la primera línea
UN_population2 <- UN_population2[-1]
# sustituimos el string "Region/Country/Area" por "location"
UN_population2 <- gsub('Region/Country/Area','location',UN_population2)  
# eliminamos todas las líneas que contienen el string "Total"
UN_population2 <- UN_population2[str_detect(UN_population2,"Total")==FALSE]
# escribimos el archivo actualizado (en la carpeta temporal, como en los ejemplos anteriores)
write_lines(UN_population2, file.path(tempdir(), "UN_population2.csv"))

#### [L03-020] filter()
# Filtramos países de Europa (continent=="Europe") con población superior a 40 millones
owid_country |> 
  filter(continent=="Europe" & population>4e7) |>
  knitr::kable()

#### [L03-021] filter()
# Filtramos países cuyo nombre contiene "pa" (insensible a mayúsculas/minúsculas)
owid_country |> 
  filter(str_detect(location, regex("pa", ignore_case = TRUE))) |>
  knitr::kable()

#### [L03-022] select()
# Seleccionamos solo las columnas desde life_expectancy hasta gdp_per_capit,
owid_country |> 
  filter(continent=="Europe" & population>4e7) |> 
  select(location,life_expectancy:gdp_per_capit) |>
  knitr::kable()

#### [L03-023] select()
# Excluimos las columnas iso_code y continent del resultado
owid_country |> 
  filter(continent=="Europe" & population>4e7) |> 
  arrange(desc(population)) |> 
  select(-iso_code,-continent)  |>
  knitr::kable()

#### [L03-024] arrange()
owid_country |> # países OWID
  filter(continent=="Europe" & population>4e7) |> # Europa, > 40M habitantes
  arrange(desc(population)) |> # de mayor a menor población
  knitr::kable() # tabla

#### [L03-025] mutate()
owid_country |> # países OWID
  mutate( gdp = gdp_per_capit * population) |> # PIB total = PIB per cápita × población
  select(location,population,gdp)  |> # columnas de interés
  arrange(desc(gdp)) |> # de mayor a menor PIB
  head(10) |> # los 10 primeros
  knitr::kable() # tabla

#### [L03-026] across()
owid_country |> # países OWID
  mutate(across(life_expectancy:gdp_per_capit, ~round(., 1))) |> # redondeamos a 1 decimal
  select(location, life_expectancy:gdp_per_capit) |> # columnas de interés
  head(5) # 5 primeras filas

#### [L03-027] case_when()
owid_country |> # países OWID
  mutate(nivel_desarrollo = case_when( # clasificamos por PIB per cápita
    gdp_per_capit >= 30000 ~ "Alto",
    gdp_per_capit >= 10000 ~ "Medio",
    gdp_per_capit >= 3000  ~ "Bajo",
    is.na(gdp_per_capit)   ~ NA_character_, # sin dato
    TRUE                   ~ "Muy bajo" # el resto
  )) |>
  select(location, continent, gdp_per_capit, nivel_desarrollo) |> # columnas de interés
  head(10) # 10 primeras filas

#### [L03-028] case_when()
owid_country |> # países OWID
  mutate(nivel_desarrollo = case_when( # misma clasificación de antes
    gdp_per_capit >= 30000 ~ "Alto",
    gdp_per_capit >= 10000 ~ "Medio",
    gdp_per_capit >= 3000  ~ "Bajo",
    is.na(gdp_per_capit)   ~ NA_character_,
    TRUE                   ~ "Muy bajo"
  )) |>
  count(nivel_desarrollo, sort = TRUE) # países por nivel, de mayor a menor

#### [L03-029] relocate()
owid_country |> # países OWID
  relocate(location) |> # location al principio
  relocate(continent,.after=location) |> # continent justo después
  relocate(life_expectancy,.after=continent) |> # y luego life_expectancy
  slice(1:5) |> # 5 primeras filas
  knitr::kable() # tabla

#### [L03-030] rename()
owid_country |> # países OWID
  filter(continent=="Europe" & population>4e7) |> # Europa, > 40M habitantes
  arrange(desc(population)) |> # de mayor a menor población
  select(location,population,median_age) |> # columnas de interés
  rename(country = location)|> # renombramos location
  knitr::kable( caption = "Países europeos ordenados por su población")

#### [L03-031] str_replace
owid_country|> # países OWID
  mutate(location = str_replace(location,"United States","USA")) |> # sustituimos el nombre
  filter(location=="USA") |> # comprobamos el cambio
  knitr::kable() # tabla

#### [L03-032] str_replace
owid_temp <- owid_country # copia para no tocar la tabla original
owid_temp[owid_temp=="United States"] <- "USA" # sustituimos en todo el tibble
owid_temp |>
  select(iso_code,location)|> # columnas de interés
  filter(location=="USA") # comprobamos el cambio

#### [L03-033] recode()
owid_country|> # países OWID
  mutate(location = recode(location, # tabla de correspondencias
    "United States"  = "USA",
    "United Kingdom" = "UK",
    "Russia"         = "RUS"
  )) |>
  filter(location %in% c("USA","UK","RUS"))|> # comprobamos el cambio
  knitr::kable() # tabla

#### [L03-034] group_by() y summarise()
owid_country |>  # países OWID
  group_by(continent) # agrupamos por continente (sin resumir aún)

#### [L03-035] group_by() y summarise()
owid_country |>  
  group_by(continent) |>
  summarise(Ncountries=dplyr::n())

#### [L03-036] group_by() y summarise()
owid_country |> # países OWID
  group_by(continent) |> # agrupamos por continente
  filter(dplyr::n()>=50) |> # solo continentes con 50 o más países
  ungroup() |> # deshacemos el agrupamiento
  slice(1:10) |> # 158 registros: imprimimos los 10 primeros
  knitr::kable() # tabla

#### [L03-037] group_by() y summarise()
owid_country |> # países OWID
  group_by(continent) |> # agrupamos por continente
  mutate(population=100*population/sum(population)) |> # % sobre el total del continente
  ungroup() |> # deshacemos el agrupamiento
  slice(1:10) |> # 237 registros: imprimimos los 10 primeros
  knitr::kable() # tabla

#### [L03-038] group_by() y summarise()
owid_country |>  # países OWID
  group_by(continent)  |> # agrupamos por continente
  summarise( # PIB per cápita del continente
    Ncountries=dplyr::n(),
    population.C=sum(population[!is.na(gdp_per_capit)]), # población de los países con dato de PIB
    PIB.C=sum(gdp_per_capit*population, na.rm = TRUE), # PIB total de esos países
    PIB_per_capita.C=PIB.C/population.C
  ) |>
  ungroup()  |> # deshacemos el agrupamiento
  arrange(desc(PIB_per_capita.C)) # de mayor a menor

#### [L03-039] group_by() y summarise()
medidas2 <- tibble(
  pais = c("España", "España", "España", "Francia", "Francia"),
  año  = c(2023, 2021, 2022, 2022, 2021),
  pib  = c(105, 100, 102, 210, 205)
)

medidas2 |> # tabla sin ordenar por año
  group_by(pais) |> # un grupo por país
  summarise(ultimo_pib = last(pib)) # OJO: no es el pib de 2023, es la última fila tal cual llegó

#### [L03-040] group_by() y summarise()
medidas2 |> # misma tabla
  group_by(pais) |> # un grupo por país
  arrange(año, .by_group = TRUE) |> # dentro de cada país, de menor a mayor año
  summarise(ultimo_pib = last(pib)) # ahora sí: el pib del año más reciente de cada país

#### [L03-041] group_by() y summarise()
medidas2 |> # misma tabla
  group_by(pais) |> # un grupo por país: el "año anterior" será del mismo país
  arrange(año, .by_group = TRUE) |> # dentro de cada país, de menor a mayor año
  mutate(pib_anterior = lag(pib), # pib de la fila anterior del mismo país
         variacion = 100*(pib-lag(pib))/lag(pib)) |> # % de variación respecto al año anterior
  ungroup() # deshacemos el agrupamiento

#### [L03-042] distinct()
owid_country |>
  distinct(continent) # valores distintos de continent

#### [L03-043] distinct()
medidas <- tibble(
  pais   = c("España", "España", "Francia", "Francia", "Italia"),
  año    = c(2022, 2023, 2022, 2023, 2022),
  region = c("Sur", "Sur", "Norte", "Norte", "Sur")
)

medidas |> distinct(region)               # solo la columna usada para comparar

#### [L03-044] distinct()
medidas |> distinct(region, .keep_all = TRUE)  # + el resto, de la PRIMERA fila de cada region

#### [L03-045] Combinando datos de varias tablas
owid_co2 <- read_csv("https://ctim.es/AEDV/data/owid-co2-data.csv") # datos de CO2 OWID

#### [L03-046] Combinando datos de varias tablas
left_join(owid_country,owid_co2,by = "iso_code") |> # combinamos por iso_code
  slice(1:10) |> # 41.294 registros: imprimimos los 10 primeros
  knitr::kable() # tabla

#### [L03-047] Tipos de join
# Ejemplo: encontrar países de owid_country que no están en owid_co2
anti_join(owid_country, owid_co2, by = "iso_code")|>
  knitr::kable()

#### [L03-048] left_join manual usando nombres como campo común
uclm_mun <- read.xlsx("https://ctim.es/AEDV/data/uclm-list-mun-2012.xlsx",sheet=1) |> # municipios con código INE
  as_tibble() |> filter(CA=="05") # solo Canarias
uclm_mun  |>
  glimpse() # estructura de la tabla

#### [L03-049] left_join manual usando nombres como campo común
unicos <- istac_poblacion |> # población ISTAC
  mutate(Municipios.por.islas=as.character(Municipios.por.islas)) |> # a character
  select(Municipios.por.islas) |>
  distinct() # municipios sin repetir
  unicos

#### [L03-050] left_join manual usando nombres como campo común
res <- aedv_left_join_nearest_string(unicos, uclm_mun |> select(Municipio)) # emparejamos por string más cercano

dudosos <- res |> # nos quedamos con los que hay que revisar
  filter(dis > 0) |> # solo los que no coinciden literalmente
  arrange(desc(dis)) # de mayor a menor distancia

nrow(dudosos) # cuántos hay que mirar a mano

#### [L03-051] left_join manual usando nombres como campo común
restante <- setdiff(uclm_mun$Municipio, res$value2[res$dis == 0]) # fuera los 64 ya usados

length(restante) # de los 88 municipios originales

#### [L03-052] left_join manual usando nombres como campo común
aedv_candidatos("San Miguel", restante, n = 4) # 4 candidatos más parecidos, ya sin los usados

#### [L03-053] left_join manual usando nombres como campo común
aedv_candidatos("CANARIAS", restante, n = 4) # ningún candidato destaca

#### [L03-054] left_join manual usando nombres como campo común
# nombres que no tienen correspondencia en la otra tabla 
agregados <- c("CANARIAS", "LANZAROTE", "FUERTEVENTURA", "GRAN CANARIA",
               "TENERIFE", "LA GOMERA", "LA PALMA", "EL HIERRO")

# actualizamos el campo value2 de res con las correspondencias correctas 
res <- res |>
  mutate(value2 = case_when(
    value1 == "Laguna (La)" ~ "San Cristóbal de La Laguna",  # corregir
    value1 == "San Miguel"  ~ "San Miguel de Abona",         # corregir
    value1 == "Santa Lucía" ~ "Santa Lucía de Tirajana",     # corregir
    value1 %in% agregados   ~ NA_character_,                 # anular
    .default = value2))

paste("emparejamientos anulados:", sum(is.na(res$value2)))

#### [L03-055] left_join manual usando nombres como campo común
poblacion_ine <- aedv_left_join_completo( # aplicamos las correspondencias verificadas
  istac_poblacion, uclm_mun, res,
  izq_on = "Municipios.por.islas", der_on = "Municipio")

paste0("filas antes: ", nrow(istac_poblacion), " | después: ", nrow(poblacion_ine), # comprobamos el nº de filas
       " | sin código (agregados): ", sum(is.na(poblacion_ine$codine)))

#### [L03-056] left_join manual usando nombres como campo común
poblacion_ine    |>
  head() |>
  knitr::kable() # tabla

#### [L03-057] left_join manual usando nombres como campo común
uclm_todos <- read.xlsx("https://ctim.es/AEDV/data/uclm-list-mun-2012.xlsx", sheet = 1) |> # todos los municipios de España
  as_tibble()

uclm_todos |>
  filter(Municipio %in% Municipio[duplicated(Municipio)]) |> # solo nombres repetidos
  arrange(Municipio) |> # agrupados visualmente
  select(codine, Municipio, Autonomía) |> # columnas de interés
  print(n = 6) # 6 primeras filas

#### [L03-058] Formato largo, formato ancho y tidy data
data <- tibble( # un país por columna: formato ancho
  año=c(1985,2000,2015),
  España=c(38.734,40.75,46.122),
  Francia=c(55.38,59.387,64.395),
  Alemania=c(77.57,81.896,80.689))
data|>
  knitr::kable( caption = "Tabla de datos en formato convencional o ancho")

#### [L03-059] Formato largo, formato ancho y tidy data
data |>
  pivot_longer(c(`España`, `Francia`, `Alemania`), names_to = "country", values_to = "population")|> # a formato largo
  knitr::kable( caption = "Tabla de datos en formato largo (en este caso, además, tidy)")

#### [L03-060] Esquema visual de pivot_longer y pivot_wider
data |>
  pivot_longer(c(`España`, `Francia`, `Alemania`), names_to = "country", values_to = "population") |> # a largo
  pivot_wider(names_from = country, values_from = population) # y de vuelta a ancho

#### [L03-061] Hacer un join usando una tabla auxiliar pivote
UN_code <- read.xlsx("https://ctim.es/AEDV/data/UN_code.xlsx",sheet=1) |> # tabla de códigos de país
  as_tibble()
UN_code |>
  glimpse() # estructura de la tabla

#### [L03-062] Hacer un join usando una tabla auxiliar pivote
UN_population <- read_csv("https://ctim.es/AEDV/data/UN_population.csv",skip=1) |> # datos de la UN
  rename(un_code=`Region/Country/Area`,country=...2) |> # nombres más claros
  select(un_code,country,Year,Series,Value) |> # columnas de interés
  pivot_wider(names_from = Series, values_from = Value) # una columna por serie
UN_population |>
  glimpse() # estructura de la tabla

#### [L03-063] Hacer un join usando una tabla auxiliar pivote
owid_country |> # países OWID
  select(iso_code:population) |> # columnas de interés
  left_join(UN_code,join_by(iso_code==ISO_A3))  |> # primero: OWID con la tabla pivote
  left_join(UN_population,join_by (ctyCode==un_code))  |> # después: pivote con datos de la UN
  relocate(Year, .after=iso_code) |> # reordenamos columnas
  glimpse() # estructura de la tabla

#### [L03-064] Valores faltantes (NA)
# contamos NA por columna
owid_country |>
  summarise(across(everything(), ~sum(is.na(.)))) |> # nº de NA de cada columna
  pivot_longer(everything(), names_to = "variable", values_to = "n_NA") |> # una fila por columna
  filter(n_NA > 0) |> # solo las que tienen algún NA
  arrange(desc(n_NA)) # de más a menos NA

#### [L03-065] Valores faltantes (NA)
# Estrategia 1: Eliminar filas con algún NA (pérdida de datos)
owid_country |> drop_na() |> nrow()

#### [L03-066] Valores faltantes (NA)
# Estrategia 2: Eliminar filas con NA solo en columnas concretas
owid_country |> drop_na(life_expectancy, gdp_per_capit) |> nrow()

#### [L03-067] Valores faltantes (NA)
# Estrategia 3: Reemplazar NA por un valor fijo, solo si el NA significa de verdad ese valor
devoluciones <- tibble(tienda = c("A", "B", "C"),
                       devoluciones = c(3, NA, 1)) # la tienda B no registró ninguna devolución
devoluciones |>
  mutate(devoluciones = replace_na(devoluciones, 0)) # aquí NA significa 0

#### [L03-068] Valores faltantes (NA)
# Estrategia 4: Imputar NA con la mediana del grupo (por continente)
owid_country |>
  group_by(continent) |> # mediana propia por continente
  mutate(life_expectancy = ifelse(
    is.na(life_expectancy),
    median(life_expectancy, na.rm = TRUE), # valor de reemplazo
    life_expectancy
  )) |>
  ungroup() |>
  select(location, continent, life_expectancy) |> head(5)

#### [L03-069] Valores duplicados
ejemplo_dup <- tibble( # con dos filas repetidas
  pais = c("Spain", "France", "Spain", "Germany", "France"),
  valor = c(10, 20, 10, 30, 20)
)
ejemplo_dup |> filter(duplicated(ejemplo_dup)) # solo las filas repetidas

#### [L03-070] Valores duplicados
ejemplo_dup |> distinct() # sin duplicados

#### [L03-071] Valores duplicados
ejemplo_dup |> filter(duplicated(pick(everything()))) # mismas filas repetidas, sin repetir el nombre

#### [L03-072] Valores atípicos (outliers)
Q1 <- quantile(owid_country$gdp_per_capit, 0.25, na.rm = TRUE) # percentil 25
Q3 <- quantile(owid_country$gdp_per_capit, 0.75, na.rm = TRUE) # percentil 75
IQR_val <- Q3 - Q1 # rango intercuartílico

owid_country |>
  filter(!is.na(gdp_per_capit)) |> # sin NA
  filter(gdp_per_capit < Q1 - 1.5 * IQR_val | gdp_per_capit > Q3 + 1.5 * IQR_val) |> # criterio de Tukey
  select(location, gdp_per_capit) |> # columnas de interés
  arrange(desc(gdp_per_capit)) # de mayor a menor

#### [L03-073] Consistencia de tipos
# Ejemplo: un vector con un dato problemático
valores <- c("10.5", "22.3", "N/A", "15.8")
as.numeric(valores) # el "N/A" se convierte en NA con un warning

#### [L03-074] Consistencia de tipos
tibble(dato = c("10.5", "22.3", "N/A", "15.8")) |>
  mutate(dato_numerico = as.numeric(dato)) # "N/A" pasa a NA

#### [L03-075] Diagnóstico rápido: skimr, janitor y naniar
owid_country |>
  select(continent, life_expectancy, gdp_per_capit, population) |> # columnas de interés
  skim() # resumen exploratorio completo

#### [L03-076] Diagnóstico rápido: skimr, janitor y naniar
tibble(`Comunidades y Ciudades Autónomas` = c("Canarias"), # nombres de columna "sucios"
       `PIB per cápita (€)` = c(23500),
       `...2` = c(NA)) |>
  clean_names() # nombres normalizados

#### [L03-077] Diagnóstico rápido: skimr, janitor y naniar
owid_country |>
  gg_miss_var() + # nº de NA por variable
  labs(title = "Valores faltantes por variable en owid_country")

#### [L03-078] Diagnóstico en formato largo
co2_ancho <- owid_co2 |>
  filter(country %in% c("Spain", "France", "Germany", "Italy", "Portugal")) |> # 5 países
  select(year, country, co2) |> # columnas de interés
  pivot_wider(names_from = country, values_from = co2) |> # un país por columna
  arrange(year) # orden temporal

skim(co2_ancho) # ahora cada fila del resumen es un país

#### [L03-079] Diagnóstico en formato largo
co2_ancho |>
  select(-year) |>          # el año no tiene ausentes: solo añadiría ruido al gráfico
  vis_miss() +
  labs(title = "Disponibilidad de datos de emisiones de CO2 por año y país") +
  # las etiquetas de las columnas se dibujan giradas sobre el gráfico:
  # ampliamos el margen superior para que no queden cortadas
  theme(plot.margin = margin(t = 34, r = 12, b = 4, l = 4))

#### [L03-080] Diagnóstico en formato largo
co2_ancho |>
  summarise(across(-year, ~ min(year[!is.na(.x)]))) # primer año con dato, por país

#### [L03-081] Diagnóstico en formato largo
resumen_co2 <- owid_co2 |>
  group_by(country) |> # una fila por país
  summarise(n_obs = sum(!is.na(co2)), inicio = min(year), fin = max(year)) # tamaño y rango de cada serie

resumen_co2 |>
  arrange(n_obs) |> # las series más cortas primero
  print(n = 6)

#### [L03-082] Diagnóstico en formato largo
resumen_co2 <- resumen_co2 |>
  mutate(huecos = (fin - inicio + 1) - n_obs) # tamaño del rango menos años con dato

resumen_co2 |>
  filter(country == "Belgium")

#### [L03-083] Exportación de datos
# Exportar a CSV (formato universal)
write_csv(owid_country, "owid_country_procesado.csv")

# Exportar a CSV con separador punto y coma (formato español)
write_csv2(owid_country, "owid_country_procesado_es.csv")

# Exportar a Excel
write.xlsx(owid_country, "owid_country_procesado.xlsx")

# Exportar a RDS (formato nativo R, conserva tipos)
saveRDS(owid_country, "owid_country_procesado.rds")

# Exportar a JSON
write_json(owid_country, "owid_country_procesado.json", pretty = TRUE)

#### [L03-084] Exportación de datos
saveRDS(owid_country, "datos/owid_country.rds")   # subcarpeta "datos" (debe existir)

