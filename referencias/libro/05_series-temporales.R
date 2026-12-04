# 05_series-temporales - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/series-temporales.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L05-001] Instalación y carga de librerías
if (!require(zoo)) install.packages('zoo')
library(zoo)       # series irregulares, ventana deslizante
if (!require(urca)) install.packages('urca')
library(urca)      # tests de raíces unitarias (KPSS, ADF)
if (!require(GGally)) install.packages('GGally')
library(GGally)    # matrices de correlación y pares
if (!require(pxR)) install.packages('pxR')
library(pxR)       # lectura de ficheros PC-Axis
if (!require(openxlsx)) install.packages('openxlsx')
library(openxlsx)  # lectura de Excel
if (!require(patchwork)) install.packages('patchwork')
library(patchwork) # combinar varios ggplot
if (!require(fpp3)) install.packages('fpp3')
library(fpp3)      # tsibble, fable (ARIMA, ETS), feasts
if (!require(lmtest)) install.packages('lmtest')
library(lmtest)    # test de Breusch-Pagan
if (!require(gt)) install.packages('gt')
library(gt)        # tablas con formato: diagnóstico de residuos coloreado
if (!require(tidyverse)) install.packages('tidyverse')
library(tidyverse) # manipulación y visualización de datos
theme_set(theme_bw()) # tema de los gráficos, igual en todo el libro
source("../utilidades.R") # funciones auxiliares del curso

#### [L05-002] 5.1 Los objetos tsibble
owid_population <- read_csv("https://ctim.es/AEDV/data/owid_population.csv") |> # población OWID
  as_tibble() |>
  filter( # mundo y tres continentes
    Entity == "World" |
    Entity == "Europe" |
    Entity == "Asia" |
    Entity == "Africa"
  )
owid_population

#### [L05-003] 5.1 Los objetos tsibble
tsibble( # year = índice temporal, location = key
  year = owid_population$Year,
  population = owid_population$`Population (historical estimates)`,
  location = owid_population$Entity,
  index = year,
  key = location
)

#### [L05-004] 5.1 Los objetos tsibble
owid_population <- owid_population |>
  select( # renombramos las columnas
    year=Year,
    population=`Population (historical estimates)`,
    location=Entity
  ) |>
  as_tsibble(index = year,key=location) # tsibble anual, una serie por región
owid_population

#### [L05-005] 5.2 Visualización
owid_population |>
autoplot(population) + # una línea por región
  labs(title = "Evolución de la población: mundo, África, Asia y Europa")

#### [L05-006] 5.2 Visualización
owid_population |>
gg_subseries(population) + # un panel por región
  labs(title = "Evolución de la población por región, un panel por región")

#### [L05-007] 5.2 Visualización
owid_population |>
ggplot(aes(x=year,y=population)) + # población en el tiempo
geom_line() + # línea
facet_wrap(~location,scales = "free_y") + # un panel por región, escala libre
  labs(title = "Evolución de la población, por región (cuadrícula)")

#### [L05-008] 5.2 Visualización
owid_population |>
pivot_wider(values_from=population, names_from=location) |> # una región por columna
GGally::ggpairs(columns = 2:5, # matriz de comparación
                 title = "Relación entre la evolución de la población de mundo, África, Asia y Europa")

#### [L05-009] 5.3 Estacionalidad
istac_aeropuertos <- read.px("https://ctim.es/AEDV/data/istac_aeropuertos.px") |> # datos del ISTAC
as_tibble()
glimpse(istac_aeropuertos)

#### [L05-010] 5.3 Estacionalidad
istac_aeropuertos <- istac_aeropuertos |>
filter(word(Periodos,2)!="TOTAL" & is.na(value)==FALSE & word(Periodos,1)!="2020") # sin totales, NA ni 2020
glimpse(istac_aeropuertos)

#### [L05-011] 5.3 Estacionalidad
meses_es <- c("Enero","Febrero","Marzo","Abril","Mayo","Junio","Julio", # nombres de los meses
              "Agosto","Septiembre","Octubre","Noviembre","Diciembre")  # tal como los escribe el ISTAC
istac_aeropuertos <- tsibble(
  date = make_yearmonth( # fecha mensual a partir del año y el número de mes
          year = as.integer(word(istac_aeropuertos$Periodos,1)), # primera palabra: el año
          month = match(word(istac_aeropuertos$Periodos,2), meses_es) # segunda palabra: el mes, pasado a número
         ),
  pasajeros = istac_aeropuertos$value,
  index = date
)
istac_aeropuertos

#### [L05-012] 5.3 Estacionalidad
istac_aeropuertos |>
autoplot(pasajeros) + # evolución mensual
  labs(title = "Llegada mensual de pasajeros a Canarias")

#### [L05-013] 5.3 Estacionalidad
istac_aeropuertos |>
gg_season(pasajeros, period = "year") + # una curva por año
  labs(title = "Estacionalidad anual de la llegada de pasajeros a Canarias")

#### [L05-014] 5.3 Estacionalidad
istac_aeropuertos |>
gg_subseries(pasajeros, period = "year") + # un panel por mes
  labs(title = "Llegada de pasajeros a Canarias, por mes del año")

#### [L05-015] 5.3 Estacionalidad
istac_aeropuertos |>
gg_lag(pasajeros, geom = "point",lags = 1:12) + # comparamos con 1 a 12 meses de retraso
  labs(title = "Diagrama de rezagos (lag) de la llegada de pasajeros a Canarias")

#### [L05-016] Definición
owid_country <- read.xlsx("https://ctim.es/AEDV/data/owid_country.xlsx",sheet=1) |> # países OWID
as_tibble()
cor(owid_country$gdp_per_capit, owid_country$life_expectancy, use = "complete.obs") # correlación de Pearson

#### [L05-017] Definición
cor(owid_country$gdp_per_capit, owid_country$life_expectancy, # sobre los rangos
    use = "complete.obs", method = "spearman")

#### [L05-018] 5.5 Función de autocorrelación (ACF)
istac_aeropuertos |>
  ACF(pasajeros, lag_max = 36) |> # autocorrelación hasta 36 meses
  autoplot() + labs(title = "ACF de la llegada de pasajeros a Canarias")

#### [L05-019] El método STL: cómo se calcula la descomposición
istac_aeropuertos |>
  model( # ajustamos el modelo STL
    STL(pasajeros ~ season(period = 12),
    robust = TRUE)
  ) |>
  components() |> # extraemos tendencia, estacionalidad y error
  autoplot() + labs(title = "Descomposición STL de la llegada de pasajeros a Canarias")

#### [L05-020] El método STL: cómo se calcula la descomposición
# Altura del pico estacional de cada año bajo tres configuraciones
pico_anual <- function(ventana, etiqueta) {
  istac_aeropuertos |>
    model(STL(pasajeros ~ season(window = ventana), robust = TRUE)) |>
    components() |>
    as_tibble() |>
    mutate(anyo = year(date)) |>
    group_by(anyo) |>
    summarise(pico = max(season_year), .groups = "drop") |>
    mutate(configuracion = etiqueta)
}

picos <- bind_rows(
  pico_anual(7, "window = 7 (flexible)"),
  pico_anual(21, "window = 21 (rígida)"),
  pico_anual("periodic", "\"periodic\" (fija)")
)

p_estacionalidad <- picos |>
  ggplot(aes(x = anyo, y = pico/1000, color = configuracion)) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 1) +
  labs(x = "", y = "pico estacional (miles)", color = "",
       title = "Pico estacional de verano según la ventana de estacionalidad STL") +
  theme_bw()

# Tendencia con dos ventanas distintas, sobre la serie original
tendencias <- bind_rows(
  istac_aeropuertos |> model(STL(pasajeros ~ trend(window = 13), robust = TRUE)) |>
    components() |> as_tibble() |>
    transmute(date, valor = trend, configuracion = "trend = 13 (sigue de cerca)"),
  istac_aeropuertos |> model(STL(pasajeros ~ trend(window = 101), robust = TRUE)) |>
    components() |> as_tibble() |>
    transmute(date, valor = trend, configuracion = "trend = 101 (muy suave)")
)

p_tendencia <- ggplot() +
  geom_line(data = as_tibble(istac_aeropuertos),
            aes(x = date, y = pasajeros/1000), color = "grey80", linewidth = 0.8) +
  geom_line(data = tendencias,
            aes(x = date, y = valor/1000, color = configuracion), linewidth = 0.8) +
  labs(x = "", y = "tendencia (miles)", color = "",
       title = "Tendencia según la ventana de suavizado STL (trend window)") +
  theme_bw()

p_estacionalidad / p_tendencia

#### [L05-021] El método STL: cómo se calcula la descomposición
sd_error <- function(modelo_stl, etiqueta) { # desviación típica del remainder
  tibble(configuracion = etiqueta,
         sd_remainder = sd(components(istac_aeropuertos |> model(modelo_stl))$remainder,
                           na.rm = TRUE))
}

bind_rows(
  sd_error(STL(pasajeros ~ season(window = 7), robust = TRUE),          "season(window = 7)   flexible"),
  sd_error(STL(pasajeros ~ season(window = 21), robust = TRUE),         "season(window = 21)  rígida"),
  sd_error(STL(pasajeros ~ season(window = "periodic"), robust = TRUE), "season = \"periodic\"  fija"),
  sd_error(STL(pasajeros ~ trend(window = 13), robust = TRUE),          "trend(window = 13)   flexible"),
  sd_error(STL(pasajeros ~ trend(window = 101), robust = TRUE),         "trend(window = 101)  suave")
) |>
  mutate(sd_remainder = round(sd_remainder))

#### [L05-022] Diagnóstico de residuos de la descomposición STL
stl_remainder <- istac_aeropuertos |>
  model(STL(pasajeros ~ season(period = 12), robust = TRUE)) |>
  components() # incluye la columna remainder

stl_remainder |>
  ggplot(aes(x = date, y = remainder)) +
  geom_line() + # el remainder en el tiempo
  labs(y = "Remainder", x = "", title = "Remainder de la descomposición STL")

#### [L05-023] Diagnóstico de residuos de la descomposición STL
stl_remainder |>
  ACF(remainder) |> # autocorrelación del remainder
  autoplot() + labs(title = "ACF del remainder")

#### [L05-024] Diagnóstico de residuos de la descomposición STL
stl_remainder |>
  ggplot(aes(x = remainder)) +
  geom_histogram(bins = 15) + # distribución del remainder
  labs(x = "Remainder", title = "Histograma del remainder")

#### [L05-025] Diagnóstico de residuos de la descomposición STL
  aedv_tests_residuos(stl_remainder$remainder,stl_remainder$date) |> # los 4 tests de una vez
  aedv_tabla_tests("Diagnóstico del remainder de la descomposición STL")

#### [L05-026] Diagnóstico de residuos de la descomposición STL
stl_remainder |>
  ggplot(aes(sample = remainder)) +
  geom_qq() + # cuantiles observados frente a los teóricos
  geom_qq_line(color = "steelblue") + # diagonal de referencia: normal perfecta
  labs(x = "Cuantiles teóricos (normal)", y = "Cuantiles del remainder",
       title = "QQ-plot del remainder")

#### [L05-027] Doble estacionalidad
# lectura de la tabla del INE y gestión de las fechas
ine_comercio_diario_acumulado <- read.xlsx("https://ctim.es/AEDV/data/ine_comercio_diario_acumulado.xlsx") |>
  as_tibble()  |>
  mutate(date= as.Date(date,format = "%d/%m/%Y")) 

 # creación de un tsibble con los datos acumulados cada mes
 ine_comercio_diario_acumulado <- tsibble(
  date = ine_comercio_diario_acumulado$date,
  value = ine_comercio_diario_acumulado$value,
  index = date
)
   
# creación de un tsibble con la diferencia de los datos acumulados cada mes
ine_comercio_diario <- ine_comercio_diario_acumulado
for(i in 2:(length(ine_comercio_diario$date)) ){
  if(format(ine_comercio_diario$date[i],"%m") == format(ine_comercio_diario$date[i-1],"%m")){
    ine_comercio_diario$value[i]=ine_comercio_diario_acumulado$value[i]-ine_comercio_diario_acumulado$value[i-1]
  }
}

#### [L05-028] Doble estacionalidad
 ine_comercio_diario |>
   filter(date>= as.Date("2022-12-15") & date<= as.Date("2023-03-15")) |> # solo 3 meses
   autoplot(value) +
   labs(title = "Ventas diarias de comercio en España", subtitle = "Diciembre 2022 a marzo 2023")

#### [L05-029] Doble estacionalidad
componentes_comercio <- ine_comercio_diario |> model(
  STL(value ~ season(period = 7) + # estacionalidad semanal
                    season(period = 365.25), # y anual
      robust = TRUE)
) |>
  components() # guardamos las componentes para diagnosticar el remainder

componentes_comercio |>
  autoplot() + labs(title = "Descomposición STL con doble estacionalidad de las ventas de comercio")

#### [L05-030] Doble estacionalidad
  aedv_tests_residuos(componentes_comercio$remainder,componentes_comercio$date) |> # los 4 tests de una vez
  aedv_tabla_tests("Diagnóstico del remainder de la descomposición con doble estacionalidad")

#### [L05-031] Estimación óptima
fit <- owid_population |>
  filter(location=="World") |> # solo la serie mundial
  model(ETS(population)) # mejor modelo ETS automático
report(fit)

#### [L05-032] Estimación óptima
prediccion <- fit |>
  forecast(h = "20 years") # predicción a 20 años
knitr::kable(prediccion)

#### [L05-033] Estimación óptima
# El 3er argumento (fit) superpone en rojo discontinuo el ajuste del modelo
aedv_dibujar_prediccion(prediccion,
                   owid_population |> filter(location=="World" & year >= 2000),
                   fit) +
  labs(title = "Predicción a 20 años de la población mundial (ETS)")

#### [L05-034] Diagnóstico de residuos del modelo ETS
residuos_ets <- aedv_residuos(fit) # residuos del modelo, en la columna residuo

residuos_ets |>
  ggplot(aes(x = year, y = residuo)) +
  geom_line() + # residuos en el tiempo
  labs(y = "Residuos", x = "", title = "Residuos del modelo ETS")

#### [L05-035] Diagnóstico de residuos del modelo ETS
residuos_ets |>
  ACF(residuo, lag_max = 20) |> # autocorrelación de los residuos
  autoplot() + labs(title = "ACF de los residuos")

#### [L05-036] Diagnóstico de residuos del modelo ETS
residuos_ets |>
  ggplot(aes(x = residuo)) +
  geom_histogram(bins = 15) + # distribución de los residuos
  labs(x = "Residuos", title = "Histograma de los residuos")

#### [L05-037] Diagnóstico de residuos del modelo ETS
  aedv_tests_residuos(residuos_ets$residuo,residuos_ets$year) |> # los 4 tests de una vez
  aedv_tabla_tests("Diagnóstico de residuos del modelo ETS")

#### [L05-038] Diagnóstico de residuos del modelo ETS
fit <- istac_aeropuertos |>
  model(ETS(pasajeros)) # mejor modelo ETS automático
report(fit)

#### [L05-039] Diagnóstico de residuos del modelo ETS
prediccion <- fit |>
  forecast(h = "2 years") # predicción a 2 años
knitr::kable(prediccion)

#### [L05-040] Diagnóstico de residuos del modelo ETS
pasajeros_2020 <- read.px("https://ctim.es/AEDV/data/istac_aeropuertos.px") |> # volvemos a leer los datos
  as_tibble() |>
  filter(word(Periodos,1)=="2020" & word(Periodos,2)!="TOTAL" & !is.na(value)) |> # solo los meses de 2020
  mutate(date = make_yearmonth(year = 2020, month = match(word(Periodos,2), meses_es))) # a fecha mensual

#### [L05-041] Diagnóstico de residuos del modelo ETS
aedv_dibujar_prediccion(prediccion,
                   istac_aeropuertos |> filter(date>= yearmonth(as.Date("2017-01-01"))),
                   fit) +
  geom_point(data = pasajeros_2020, aes(x = date, y = value), color = "red") + # datos reales de 2020
  labs(title = "Predicción a 2 años de la llegada de pasajeros a Canarias (ETS)")

#### [L05-042] Diagnóstico de residuos del modelo ETS
fit |>
  components() |> # nivel, tendencia, estacionalidad y error
  autoplot() + labs(title = "Descomposición del modelo de suavizado exponencial (ETS) de la llegada de pasajeros")

#### [L05-043] Derivadas y estacionariedad ⚠️
p1 <- owid_population |>
  filter(location=="World") |>
  autoplot(population) + labs(title = "Población mundial") # serie original

data <- owid_population |>
filter(location=="World")
data$derivada_1 <- aedv_derivada(data$population) # primera derivada
p2 <- data |> autoplot(derivada_1) + labs(title = "Primera derivada")
data$derivada_2 <- aedv_derivada(data$derivada_1) # segunda derivada
p3 <- data |> autoplot(derivada_2) + labs(title = "Segunda derivada")
data$derivada_3 <- aedv_derivada(data$derivada_2) # tercera derivada
p4 <- data |> autoplot(derivada_3) + labs(title = "Tercera derivada")
wrap_plots(p1, p2, p3, p4, ncol = 2, nrow = 2) # las 4 series juntas

#### [L05-044] Derivadas y estacionariedad ⚠️
# Test KPSS sobre la serie de población mundial
owid_population |>
  filter(location == "World") |>
  features(population, unitroot_kpss)

#### [L05-045] Derivadas y estacionariedad ⚠️
# Número de derivadas necesarias para estacionariedad
owid_population |>
  filter(location == "World") |>
  features(population, unitroot_ndiffs)

#### [L05-046] ARIMA(p,d,q)(P,D,Q)\(_m\) ⚠️
istac_aeropuertos |>
  features(pasajeros, unitroot_nsdiffs) # nº de diferencias estacionales necesarias

#### [L05-047] Estimación óptima
fit <- owid_population |>
  filter(location=="World") |> # solo la serie mundial
  model(ARIMA(population,stepwise = FALSE, approx = FALSE)) # búsqueda exhaustiva
report(fit)

#### [L05-048] Diagnóstico de residuos del modelo ARIMA
residuos_arima <- aedv_residuos(fit) # residuos del modelo, sin las primeras d observaciones

residuos_arima |>
  ggplot(aes(x = year, y = residuo)) +
  geom_line() + # residuos en el tiempo
  labs(y = "Residuos", x = "", title = "Residuos del modelo ARIMA")

#### [L05-049] Diagnóstico de residuos del modelo ARIMA
residuos_arima |>
  ACF(residuo, lag_max = 20) |> # autocorrelación de los residuos
  autoplot() + labs(title = "ACF de los residuos")

#### [L05-050] Diagnóstico de residuos del modelo ARIMA
residuos_arima |>
  ggplot(aes(x = residuo)) +
  geom_histogram(bins = 15) + # distribución de los residuos
  labs(x = "Residuos", title = "Histograma de los residuos")

#### [L05-051] Diagnóstico de residuos del modelo ARIMA
  aedv_tests_residuos(residuos_arima$residuo,residuos_arima$year) |> # los 4 tests de una vez
  aedv_tabla_tests("Diagnóstico de residuos del modelo ARIMA")

#### [L05-052] Diagnóstico de residuos del modelo ARIMA
prediccion <- fit |>
  forecast(h = "20 years") # predicción a 20 años, ahora con el modelo ARIMA
knitr::kable(prediccion)

#### [L05-053] Diagnóstico de residuos del modelo ARIMA
aedv_dibujar_prediccion(prediccion,
                   owid_population |> filter(location=="World" & year >= 2000),
                   fit) +
  labs(title = "Predicción a 20 años de la población mundial (ARIMA)")

#### [L05-054] Diagnóstico de residuos del modelo ARIMA
fit <- istac_aeropuertos |>
  model(ARIMA(pasajeros)) # búsqueda por defecto (stepwise)
report(fit)

#### [L05-055] Diagnóstico de residuos del modelo ARIMA
prediccion <- fit |>
  forecast(h = "2 years")

#### [L05-056] Diagnóstico de residuos del modelo ARIMA
aedv_dibujar_prediccion(prediccion,
                   istac_aeropuertos |> filter(date>= yearmonth(as.Date("2017-01-01"))),
                   fit) +
  labs(title = "Predicción a 2 años de la llegada de pasajeros a Canarias (ARIMA)")

#### [L05-057] Transformación de la serie: el uso de log()
# Nacimientos anuales en España de madres españolas (INE, tabla 31978)
nacimientos <- read_csv("https://ctim.es/AEDV/data/nacimientos_madre_espanola.csv") |>
  as_tsibble(index = anyo) # 'anyo' es el índice temporal (frecuencia anual)
nacimientos

#### [L05-058] Transformación de la serie: el uso de log()
nacimientos |>
  autoplot(nacimientos) +
  labs(title = "Nacimientos anuales en España de madres españolas")

#### [L05-059] Transformación de la serie: el uso de log()
fit_log <- nacimientos |>
  model(ARIMA(log(nacimientos))) # sobre log(nacimientos)
report(fit_log)

#### [L05-060] Transformación de la serie: el uso de log()
fit_lin <- nacimientos |>
  model(ARIMA(nacimientos)) # sin transformar
report(fit_lin)

#### [L05-061] Transformación de la serie: el uso de log()
prediccion_log <- fit_log |>
  forecast(h = "26 years") # horizonte hasta 2050

#### [L05-062] Transformación de la serie: el uso de log()
aedv_dibujar_prediccion(prediccion_log, nacimientos, fit_log) +
  labs(title = "Predicción de nacimientos hasta 2050 (ARIMA sobre la serie logarítmica)")

#### [L05-063] Transformación de la serie: el uso de log()
prediccion_lin <- fit_lin |>
  forecast(h = "26 years") # horizonte hasta 2050

#### [L05-064] Transformación de la serie: el uso de log()
aedv_dibujar_prediccion(prediccion_lin, nacimientos, fit_lin) +
  # Línea horizontal en 0 para resaltar el cruce por cero
  geom_hline(yintercept = 0, color = "red", linetype = "dashed") +
  labs(title = "Predicción de nacimientos hasta 2050 (ARIMA sin transformar)")

#### [L05-065] Predicciones acotadas a un intervalo \([a,b]\)
# Transformación logit escalada: acota la serie (y su predicción) al intervalo [lower, upper]
logit_escalado     <- function(x, lower, upper) log((x - lower) / (upper - x))
inv_logit_escalado <- function(x, lower, upper) (upper - lower) / (1 + exp(-x)) + lower
mi_logit <- new_transformation(logit_escalado, inv_logit_escalado)

# Ajustamos el ARIMA acotando la predicción, por ejemplo, al intervalo [100000, 400000]
fit_acotado <- nacimientos |>
  model(ARIMA(mi_logit(nacimientos, lower = 100000, upper = 400000)))

prediccion_acotada <- fit_acotado |>
  forecast(h = "26 years") # horizonte hasta 2050

#### [L05-066] Predicciones acotadas a un intervalo \([a,b]\)
aedv_dibujar_prediccion(prediccion_acotada, nacimientos, fit_acotado) +
  # Dibujamos las cotas inferior (a) y superior (b) del intervalo
  geom_hline(yintercept = c(100000, 400000), color = "red", linetype = "dashed") +
  labs(title = "Predicción de nacimientos hasta 2050 acotada a [100000, 400000]",
       subtitle = "Transformación logit escalada")

#### [L05-067] Estrategia 1: descomposición STL
# Aplicación descomposición STL combinada con ETS sin estacionalidad
fit <- decomposition_model(
  STL(value ~ season(period = 7) +  # añadimos estacionalidad semanal
              season(period = 365.25), # añadimos estacionalidad anual
      robust = TRUE),
  ETS(season_adjust ~ season("N")) # Cálculo modelo ETS sin estacionalidad
)
# Cálculo predicción a un año vista
prediccion_comercio <- ine_comercio_diario |>
  model(fit) |>
  forecast(h = 365)
# Dibujo
aedv_dibujar_prediccion(prediccion_comercio,
                   ine_comercio_diario |> filter(date>= as.Date("2022-01-01"))) +
  labs(title = "Predicción de ventas de comercio: descomposición STL + suavizado exponencial")

#### [L05-068] Estrategia 2: regresión armónica dinámica (series de Fourier)
# Regresor indicador del último día del mes (pico contable)
ine_comercio_diario <- ine_comercio_diario |>
  mutate(fin_mes = as.integer(date == ceiling_date(date, "month") - days(1)))

fit <- ine_comercio_diario |>
  model(
    dhr = ARIMA(value ~ PDQ(0, 0, 0) + pdq(d = 0) +  # ARIMA sin parte estacional y sin derivar
                  fin_mes +                          # efecto de calendario: último día del mes
                  fourier(period = 7, K = 3) +       # estacionalidad semanal completa (K máximo)
                  fourier(period = 365.25, K = 6))   # estacionalidad anual suave con pocos armónicos
  )
report(fit)

#### [L05-069] Estrategia 2: regresión armónica dinámica (series de Fourier)
# Horizonte de predicción de un año con los valores futuros del regresor
futuro <- new_data(ine_comercio_diario, 365) |>
  mutate(fin_mes = as.integer(date == ceiling_date(date, "month") - days(1)))

prediccion_fourier <- fit |> forecast(new_data = futuro)
aedv_dibujar_prediccion(prediccion_fourier,
                   ine_comercio_diario |> filter(date >= as.Date("2022-01-01"))) +
  labs(title = "Predicción de ventas de comercio: regresión armónica dinámica (Fourier) con ARIMA")

#### [L05-070] Estrategia 2: regresión armónica dinámica (series de Fourier)
residuos_dhr <- aedv_residuos(fit) # residuos del modelo, en la columna residuo
aedv_tests_residuos(residuos_dhr$residuo, residuos_dhr$date) |> # los 4 tests de una vez
  aedv_tabla_tests("Diagnóstico de residuos de la regresión armónica dinámica")

#### [L05-071] Una serie sin estacionalidad: el PIB de China
pib_china <- readRDS(url("https://ctim.es/AEDV/data/PIB_Paises.rds")) |> # 20 países
  filter(country == "China") |> # nos quedamos con uno
  select(year, gdp) |> # el país ya no hace falta como columna
  as_tsibble(index = year)

pib_china |>
  autoplot(gdp) + # serie anual
  labs(x = "", y = "PIB (miles de millones de US$ corrientes)",
       title = "PIB anual de China")

#### [L05-072] Una serie sin estacionalidad: el PIB de China
resultado_pib <- aedv_prediccion_stl_arima(pib_china, h = 10)
# Últimas filas: transición entre las observaciones y la predicción
resultado_pib |> tail(12)

#### [L05-073] Una serie sin estacionalidad: el PIB de China
aedv_dibujar_stl_arima( # predicción + intervalo de confianza
  resultado_pib,
  titulo = "Predicción STL + ARIMA del PIB de China",
  y_lab  = "PIB (miles de millones de US$ corrientes)")

#### [L05-074] Una serie sin estacionalidad: el PIB de China
resultado_pib_arima <- aedv_prediccion_arima(pib_china, h = 10) # ARIMA directo, sin STL

aedv_dibujar_arima(
  resultado_pib_arima,
  titulo = "Predicción ARIMA del PIB de China",
  y_lab  = "PIB (miles de millones de US$ corrientes)")

#### [L05-075] Una serie sin estacionalidad: el PIB de China
resultado_pib_arima_30 <- aedv_prediccion_arima(pib_china, h = 10, periodos_atras = 30)
 
aedv_dibujar_arima(
  resultado_pib_arima_30,
  titulo = "Predicción ARIMA del PIB de China (últimos 30 años)",
  y_lab  = "PIB (miles de millones de US$ corrientes)")

#### [L05-076] Una serie sin estacionalidad: el PIB de China
aedv_modelo(resultado_pib_arima)    # ARIMA ajustado con toda la serie

#### [L05-077] Una serie sin estacionalidad: el PIB de China
aedv_modelo(resultado_pib_arima_30) # ARIMA ajustado con los últimos 30 años

#### [L05-078] Una serie sin estacionalidad: el PIB de China
names(attributes(resultado_pib_arima)) # nombres de todos los atributos del resultado

#### [L05-079] Una serie sin estacionalidad: el PIB de China
aedv_modelo(resultado_pib_arima |> tail(5)) # NULL: tail() ha descartado el atributo

#### [L05-080] Una serie estacional: la llegada de pasajeros
resultado_aeropuertos <- aedv_prediccion_stl_arima(istac_aeropuertos, h = 24) # 24 meses

aedv_dibujar_stl_arima(
  resultado_aeropuertos,
  titulo = "Predicción STL + ARIMA de la llegada de pasajeros a Canarias",
  y_lab  = "pasajeros")

#### [L05-081] Una serie estacional: la llegada de pasajeros
resultado_arima <- aedv_prediccion_arima(istac_aeropuertos, h = 24) # ARIMA directo, sin STL

aedv_dibujar_arima(
  resultado_arima,
  titulo = "Predicción ARIMA de la llegada de pasajeros a Canarias",
  y_lab  = "pasajeros")

#### [L05-082] Comparar entre métodos: la desviación típica de los residuos
# Ajustamos ETS y ARIMA juntos, para poder comparar su AICc con glance()
# (STL + ARIMA no tiene AICc, así que no entra en este ajuste)
ajustes_pib <- pib_china |> model(ETS = ETS(gdp), ARIMA = ARIMA(gdp))
aicc_pib <- glance(ajustes_pib)$AICc # en el mismo orden: ETS, ARIMA

# La sigma de ETS no tiene atajo: se calcula a mano con sus residuos (.resid).
# La de ARIMA y STL + ARIMA ya la calculan por dentro aedv_prediccion_arima()
# y aedv_prediccion_stl_arima(): basta con leerla con aedv_sigma() sobre
# resultado_pib_arima y resultado_pib, que ya se habían calculado antes en el
# capítulo — no hace falta volver a ajustar nada.
sigma_ets_pib <- ajustes_pib |> augment() |> as_tibble() |>
  filter(.model == "ETS") |> pull(.resid) |> sd(na.rm = TRUE)

tibble(
  Método = c("ETS", "ARIMA", "STL + ARIMA"),
  AICc   = c(aicc_pib, NA),
  sigma  = c(sigma_ets_pib, aedv_sigma(resultado_pib_arima), aedv_sigma(resultado_pib))
) |>
  knitr::kable(digits = 1, caption = "Ajuste a los datos históricos del PIB de China")

#### [L05-083] Comparar entre métodos: la desviación típica de los residuos
ajustes_aeropuertos <- istac_aeropuertos |> model(ETS = ETS(pasajeros), ARIMA = ARIMA(pasajeros))
aicc_aeropuertos <- glance(ajustes_aeropuertos)$AICc

sigma_ets_aeropuertos <- ajustes_aeropuertos |> augment() |> as_tibble() |>
  filter(.model == "ETS") |> pull(.resid) |> sd(na.rm = TRUE)

# resultado_arima y resultado_aeropuertos ya se calcularon antes en el capítulo
tibble(
  Método = c("ETS", "ARIMA", "STL + ARIMA"),
  AICc   = c(aicc_aeropuertos, NA),
  sigma  = c(sigma_ets_aeropuertos, aedv_sigma(resultado_arima), aedv_sigma(resultado_aeropuertos))
) |>
  knitr::kable(digits = 1, caption = "Ajuste a los datos históricos de la llegada de pasajeros")

#### [L05-084] Comparar entre métodos: la desviación típica de los residuos
# Mismo método y misma serie, pero con el ciclo estacional FIJO. Su sigma,
# igual que antes, se lee directamente con aedv_sigma(): no hace falta
# recalcularla a mano.
resultado_aeropuertos_periodic <- aedv_prediccion_stl_arima(
  istac_aeropuertos, h = 24, ventana_estacionalidad = "periodic")

tibble(
  Estacionalidad = c("Evolutiva (por defecto)", "Fija (\"periodic\")"),
  sigma = c(aedv_sigma(resultado_aeropuertos), aedv_sigma(resultado_aeropuertos_periodic))
) |>
  knitr::kable(digits = 1,
    caption = "STL + ARIMA sobre la llegada de pasajeros, con estacionalidad evolutiva y fija")

#### [L05-085] Los residuos del ajuste: aedv_residuos()
residuos_aeropuertos <- aedv_residuos(resultado_arima) # residuos del ARIMA, sin las primeras d + D·m observaciones

residuos_aeropuertos |>
  ggplot(aes(x = date, y = residuo)) +
  geom_line() + # el residuo en el tiempo
  geom_hline(yintercept = 0, linetype = "dashed", colour = "red") + # referencia en el cero
  labs(x = "", y = "Residuo (pasajeros)", title = "Residuos del ARIMA de la llegada de pasajeros")

#### [L05-086] Los residuos del ajuste: aedv_residuos()
tests_aeropuertos <- aedv_tests_residuos(residuos_aeropuertos$residuo, residuos_aeropuertos$date) # los 4 tests
aedv_tabla_tests(tests_aeropuertos, "Diagnóstico de los residuos del ARIMA de la llegada de pasajeros")

#### [L05-087] Los residuos del ajuste: aedv_residuos()
residuos_aeropuertos_stl <- aedv_residuos(resultado_aeropuertos) # remainder de la descomposición
aedv_tests_residuos(residuos_aeropuertos_stl$residuo, residuos_aeropuertos_stl$date) |> # los 4 tests
  aedv_tabla_tests("Diagnóstico de los residuos de STL + ARIMA de la llegada de pasajeros")

#### [L05-088] Métricas del ajuste del ARIMA: RMSE, MAE y MASE
accuracy_pib <- aedv_arima_accuracy(resultado_pib_arima) # métricas del ajuste del ARIMA del PIB
accuracy_aeropuertos <- aedv_arima_accuracy(resultado_arima) # y del de la llegada de pasajeros

bind_rows(
  accuracy_pib |> mutate(Serie = "PIB de China", .before = 1),
  accuracy_aeropuertos |> mutate(Serie = "Llegada de pasajeros", .before = 1)
) |>
  knitr::kable(digits = 2, caption = "Métricas del ajuste del modelo ARIMA")

#### [L05-089] PIB de China: validación cruzada con ARIMA y STL + ARIMA
cv_pib_arima <- aedv_cv_arima(pib_china, h = 5, tamano_pliegue = 20)
cv_pib_stl_arima   <- aedv_cv_stl_arima(pib_china, h = 5, tamano_pliegue = 20)

bind_rows(
  cv_pib_arima$metricas |> mutate(Método = "ARIMA", .before = 1),
  cv_pib_stl_arima$metricas   |> mutate(Método = "STL + ARIMA", .before = 1)
) |>
  knitr::kable(digits = 2,
    caption = "Validación cruzada del PIB de China (pliegues de 20 años, horizonte 5 años)")

#### [L05-090] Llegada de pasajeros: validación cruzada con ARIMA y STL + ARIMA
cv_aeropuertos_arima     <- aedv_cv_arima(istac_aeropuertos, h = 12, tamano_pliegue = 120)
cv_aeropuertos_stl_arima <- aedv_cv_stl_arima(istac_aeropuertos, h = 12, tamano_pliegue = 120)

bind_rows(
  cv_aeropuertos_arima$metricas     |> mutate(Método = "ARIMA", .before = 1),
  cv_aeropuertos_stl_arima$metricas |> mutate(Método = "STL + ARIMA", .before = 1)
) |>
  knitr::kable(digits = 2,
    caption = "Validación cruzada de la llegada de pasajeros (pliegues de 120 meses, horizonte 12 meses)")

#### [L05-091] Métricas por horizonte de predicción
bind_rows(
  cv_pib_arima$bandas |> mutate(Método = "ARIMA"),
  cv_pib_stl_arima$bandas   |> mutate(Método = "STL + ARIMA")
) |>
  ggplot(aes(x = hh, y = mase, color = Método)) +
    # línea de referencia en MASE = 1: umbral frente a la predicción trivial
    geom_hline(yintercept = 1, linetype = "dashed", color = "grey50") +
    geom_line() +
    geom_point() +
    scale_x_continuous(breaks = 1:5) +
    labs(x = "Horizonte de predicción (años)", y = "MASE", color = "Método",
         title = "MASE por horizonte de predicción: PIB de China")

#### [L05-092] Métricas por horizonte de predicción
bind_rows(
  cv_aeropuertos_arima$bandas     |> mutate(Método = "ARIMA"),
  cv_aeropuertos_stl_arima$bandas |> mutate(Método = "STL + ARIMA")
) |>
  ggplot(aes(x = hh, y = mase, color = Método)) +
    geom_hline(yintercept = 1, linetype = "dashed", color = "grey50") +
    geom_line() +
    geom_point() +
    scale_x_continuous(breaks = 1:12) +
    scale_y_continuous(breaks = scales::breaks_width(0.1)) + # ticks del eje Y cada 0.1
    labs(x = "Horizonte de predicción (meses)", y = "MASE", color = "Método",
         title = "MASE por horizonte de predicción: llegada de pasajeros a Canarias")

#### [L05-093] Predicción a partir de la validación cruzada temporal con intervalos de confianza no paramétricos por horizonte
arima_pib_5 <- aedv_prediccion_arima(pib_china, h = 5, periodos_atras = 20)
pib_no_parametrico <- aedv_aplicar_bandas_cv(arima_pib_5, cv_pib_arima$bandas)

aedv_dibujar_arima(
  pib_no_parametrico,
  titulo = "Predicción ARIMA del PIB de China (banda no paramétrica)",
  y_lab  = "PIB (miles de millones de US$ corrientes)")

#### [L05-094] Predicción a partir de la validación cruzada temporal con intervalos de confianza no paramétricos por horizonte
stl_pib_5 <- aedv_prediccion_stl_arima(pib_china, h = 5, periodos_atras = 20)
stl_pib_no_parametrico <- aedv_aplicar_bandas_cv(stl_pib_5, cv_pib_stl_arima$bandas)

aedv_dibujar_stl_arima(
  stl_pib_no_parametrico,
  titulo = "Predicción STL + ARIMA del PIB de China (banda no paramétrica)",
  y_lab  = "PIB (miles de millones de US$ corrientes)")

#### [L05-095] Predicción a partir de la validación cruzada temporal con intervalos de confianza no paramétricos por horizonte
arima_h12 <- aedv_prediccion_arima(istac_aeropuertos, h = 12, periodos_atras = 120)
arima_no_parametrico <- aedv_aplicar_bandas_cv(arima_h12, cv_aeropuertos_arima$bandas)

aedv_dibujar_arima(
  arima_no_parametrico,
  titulo = "Predicción ARIMA de la llegada de pasajeros (banda no paramétrica)",
  y_lab  = "pasajeros")

#### [L05-096] Predicción a partir de la validación cruzada temporal con intervalos de confianza no paramétricos por horizonte
stl_h12 <- aedv_prediccion_stl_arima(istac_aeropuertos, h = 12, periodos_atras = 120)
stl_no_parametrico <- aedv_aplicar_bandas_cv(stl_h12, cv_aeropuertos_stl_arima$bandas)

aedv_dibujar_stl_arima(
  stl_no_parametrico,
  titulo = "Predicción STL + ARIMA de la llegada de pasajeros (banda no paramétrica)",
  y_lab  = "pasajeros")

#### [L05-097] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
istac_aeropuertos2 <- read_csv("https://ctim.es/AEDV/data/istac_aeropuertos2.csv") |> # datos del ISTAC
  as_tibble() |>
  mutate(mes = yearmonth(as.Date(paste0("01/",mes),format="%d/%m/%Y"))) |> # a fecha mensual
  as_tsibble(index = mes,key=aeropuerto) # una serie por aeropuerto
istac_aeropuertos2 |>
  autoplot()

#### [L05-098] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
istac_aeropuertos2 <- istac_aeropuertos2 |>
  filter(mes>=as.Date("2022-06-01") | mes<as.Date("2020-02-01") ) |> # quitamos el periodo COVID
  fill_gaps() # el hueco creado queda como NA

istac_aeropuertos2 |>
  autoplot()

#### [L05-099] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
istac_aeropuertos2 |>
  model(ARIMA(llegadas)) |> # ajustamos un ARIMA
  interpolate(istac_aeropuertos2) |> # rellenamos los NA con el modelo
  autoplot()  +
  labs(title="Rellenado de huecos usando un modelo ARIMA")

#### [L05-100] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
istac_aeropuertos2 |>
  group_by(aeropuerto) |> # interpolamos cada serie por separado
  mutate(llegadas=na.approx(llegadas,na.rm=FALSE)) |> # interpolación lineal
  ungroup() |>
  autoplot() +
  labs(title="Rellenado de huecos con interpolación lineal")

#### [L05-101] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
ts <- istac_aeropuertos2 |>
  as_tibble() |>
  group_by(mes) |> # sumamos todos los aeropuertos
  summarise(llegadas=sum(llegadas)) |>
  ungroup() |>
  as_tsibble(index=mes)

ts |> model(ARIMA(llegadas)) |> # ajustamos un ARIMA
  interpolate(ts) |> # rellenamos los NA con el modelo
  model(STL(llegadas,robust = TRUE)) |> # descomponemos la serie ya completa
  components() |>
  autoplot() +
  labs(title="STL con ARIMA para rellenar huecos")

#### [L05-102] 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos
  ts |>
  mutate(llegadas=na.approx(llegadas,na.rm=FALSE)) |> # interpolación lineal
  model(STL(llegadas,robust = TRUE)) |> # descomponemos la serie ya completa
  components() |>
  autoplot() +
  labs(title="STL con interpolación lineal para rellenar huecos")

#### [L05-103] Cambiar la frecuencia de una serie
aeropuertos_anual <- istac_aeropuertos |>
  index_by(anyo = ~ year(.)) |>              # nueva unidad temporal: el año
  summarise(pasajeros = sum(pasajeros),      # los pasajeros del año son la suma de sus meses
            meses = n())                     # cuántos meses se han agregado

aeropuertos_anual |> head(4)

#### [L05-104] Cambiar la frecuencia de una serie
aeropuertos_anual |>
  filter(meses != 12)     # años a los que les falta algún mes

#### [L05-105] Interpolación de un hueco con estacionalidad semanal y calendario ⚠️
# Regresor de calendario: 1 el último día de cada mes, 0 el resto
comercio <- ine_comercio_diario |>
  mutate(fin_mes = as.integer(date == ceiling_date(date, "month") - days(1)))

# Borramos todos los valores de un mes intermedio (junio de 2022): hueco de NA
comercio_hueco <- comercio |>
  mutate(value = if_else(year(date) == 2022 & month(date) == 6, NA_real_, value))

# Estimamos el efecto de fin de mes con un ARIMA semanal + regresor de calendario
fit_cal <- comercio_hueco |>
  model(ARIMA(value ~ fin_mes + PDQ(period = 7)))

beta_fin_mes <- tidy(fit_cal) |>       # tabla con TODOS los coeficientes (fin_mes + los del ARIMA)
  filter(term == "fin_mes") |>         # nos quedamos solo con la fila del regresor de calendario
  pull(estimate)                       # y extraemos su valor estimado como número suelto

# Restamos el efecto de fin de mes de TODA la serie (también de los picos ya
# observados, para que la estacionalidad semanal no los propague)
comercio_adj <- comercio_hueco |>
  mutate(value_adj = value - beta_fin_mes * fin_mes)

# Interpolamos la serie ya sin picos con un ARIMA semanal (sin regresores) y,
# como interpolate() descarta las demás columnas, reincorporamos fin_mes con un
# join; por último devolvemos el efecto de calendario en su día exacto
comercio_relleno <- comercio_adj |>
  model(ARIMA(value_adj ~ PDQ(period = 7))) |>
  interpolate(comercio_adj) |>
  as_tibble() |>
  left_join(as_tibble(comercio) |> select(date, fin_mes), by = "date") |>
  mutate(value = value_adj + beta_fin_mes * fin_mes)

# Ventana alrededor del hueco para apreciar el detalle
en_ventana <- function(x) x |>
  as_tibble() |>
  filter(date >= as.Date("2022-05-01") & date <= as.Date("2022-07-31"))

ggplot() +
  geom_line(data = en_ventana(comercio),
            aes(date, value, color = "Real (borrado)")) +
  geom_line(data = en_ventana(comercio_relleno),
            aes(date, value, color = "Interpolado ARIMA")) +
  scale_color_manual(name = NULL,
                     values = c("Real (borrado)"    = "grey50",
                                "Interpolado ARIMA" = "firebrick")) +
  labs(x = "", y = "Ventas diarias (% del mes anterior)",
       title = "Interpolación ARIMA de un hueco en las ventas de comercio",
       subtitle = "Mes de junio de 2022, borrado a propósito y reconstruido")

