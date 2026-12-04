# 
Análisis Exploratorio de Datos y Visualización 
# 3 Procesado de datos 
Fecha de compilación: 2026-11-12
## Instalación y carga de librerías 
if ( ! require (openxlsx)) install.packages ( 'openxlsx' ) 
library (openxlsx) # lectura/escritura de Excel 
if ( ! require (pxR)) install.packages ( 'pxR' ) 
library (pxR) # lectura de ficheros PC-Axis 
if ( ! require (jsonlite)) install.packages ( 'jsonlite' ) 
library (jsonlite) # lectura/escritura de JSON 
if ( ! require (arrow)) install.packages ( 'arrow' ) 
library (arrow) # formato columnar Parquet 
if ( ! require (skimr)) install.packages ( 'skimr' ) 
library (skimr) # resumen exploratorio (skim) 
if ( ! require (janitor)) install.packages ( 'janitor' ) 
library (janitor) # limpieza de nombres de columnas 
if ( ! require (naniar)) install.packages ( 'naniar' ) 
library (naniar) # análisis de valores faltantes 
if ( ! require (gt)) install.packages ( 'gt' ) 
library (gt) # tablas con formato: revisión de emparejamientos coloreada 
if ( ! require (tidyverse)) install.packages ( 'tidyverse' ) 
library (tidyverse) # dplyr, tidyr, readr, ggplot2... 
source ( "../utilidades.R" ) # funciones auxiliares del curso 
Librerías utilizadas en este capítulo 
1. tidyverse : la herramienta central del capítulo. No es una librería sino un conjunto de ellas, que se cargan de una vez: readr (lectura de CSV y TSV), dplyr (transformación de tablas), tidyr (cambios de formato) y ggplot2 (gráficos), entre otras.
1. openxlsx : lectura y escritura de hojas de cálculo de Excel ( .xlsx ). A diferencia de otras alternativas, no necesita tener Java instalado.
1. pxR : lectura del formato PC-Axis ( .px ), en el que el INE y el ISTAC publican sus tablas.
1. jsonlite : lectura y escritura del formato JSON, el habitual de las APIs web.
1. arrow : lectura y escritura del formato Parquet. Es la que permite que una tabla guardada desde R se lea después desde Python o Spark.
1. skimr : el resumen exploratorio de una tabla completa, con skim() .
1. janitor : limpieza de los nombres de las columnas, con clean_names() .
1. naniar : visualización del patrón de los valores ausentes, con gg_miss_var() y vis_miss() .
1. gt : tablas estáticas con formato. Aquí se usa para colorear el resultado de la revisión de emparejamientos; se presenta con detalle en el capítulo 4 .
Rara vez los datos se encuentran organizados exactamente en la forma que requiere nuestro análisis. De hecho, con frecuencia la tarea más compleja de una exploración de datos es precisamente localizar, extraer y comprender cómo están estructurados. Por esta razón, la primera etapa de cualquier análisis de datos consiste en procesarlos hasta obtener la forma y estructura deseadas, y es a este proceso al que dedicaremos buena parte de la atención en este capítulo. Como referencia rápida puede consultarse la ficha resumen de transformación de datos . En primer lugar, presentaremos las principales fuentes de datos que utilizaremos a lo largo del curso. Como se verá, se han escogido bases de datos actuales sobre temas de interés general, lo que resulta más motivador que los conjuntos de datos de ejemplo incluidos por defecto en R que se suelen emplear en los cursos habituales de análisis de datos.
## 3.1 Bases de datos 
Las fuentes principales de información que vamos a usar para ilustrar los contenidos del curso son las siguientes bases de datos de interés general:
1. OWID : datos a nivel mundial sobre temas de actualidad
1. UNdata : datos de la organización de las Naciones Unidas.
1. Eurostat : Oficina de estadística de la Unión Europea (ver Eurostat.html )
1. INE : Instituto Nacional de Estadística.
1. ISTAC : Instituto Canario de Estadística
1. World Bank : Organización que promueve el crecimiento sostenible en el mundo.
1. UNICEF : datos de UNICEF
1. OMS : Organización mundial de la salud
1. Kaggle : Kaggle es una plataforma muy popular para compartir datos. Tiene la ventaja de que posee una gran variedad de todo tipo de datos pero hay que tener precaución porque cualquier persona puede subir datos y ello puede comprometer su fiabilidad. Kaggle asigna a cada conjunto de datos el valor “Usability” que se puede interpretar como un factor de calidad de los datos que incluye la fiabilidad de las fuentes de los datos. Es importante usar datos con un valor alto de “Usability” y en particular, dentro de “Usability”, que tengan un valor alto del factor “Credibility”.
En este libro también utilizaremos algunas bases de datos almacenadas en el repositorio de datos del curso, en la dirección https://ctim.es/AEDV/data/ . Estas bases de datos, en general, se han extraído de las bases de datos anteriores y por comodidad se han reunido en ese servidor web. Además de estas bases de datos, R tiene una amplia colección de bases de datos de ejemplo directamente accesibles. Por ejemplo la base de datos con información de coches mtcars se utiliza mucho para ilustrar las funcionalidades de R 
# La tabla mtcars es una de las bases de datos de ejemplo clásicas de R, 
# con información técnica de 32 modelos de automóviles de los años 70. 
head (mtcars) 
## mpg cyl disp hp drat wt qsec vs am gear carb
## Mazda RX4 21.0 6 160 110 3.90 2.620 16.46 0 1 4 4
## Mazda RX4 Wag 21.0 6 160 110 3.90 2.875 17.02 0 1 4 4
## Datsun 710 22.8 4 108 93 3.85 2.320 18.61 1 1 4 1
## Hornet 4 Drive 21.4 6 258 110 3.08 3.215 19.44 1 0 3 1
## Hornet Sportabout 18.7 8 360 175 3.15 3.440 17.02 0 0 3 2
## Valiant 18.1 6 225 105 2.76 3.460 20.22 1 0 3 1 
Estas bases de datos incorporadas en R no las utilizaremos en este curso.
## 3.2 Formatos de ficheros de datos 
Para acceder a los datos, habitualmente se leen desde un fichero donde están almacenados en forma de tabla. A continuación se presentan los formatos de fichero más habituales y cómo leerlos con las librerías correspondientes. Una ventaja importante de las librerías que utilizamos es que permiten leer los datos directamente desde un servidor web. Como referencia rápida para la lectura de datos puede consultarse la ficha resumen de importación de datos .
### Formato CSV 
El formato CSV consiste en un texto plano, es decir, contiene los valores de la tabla sin ninguna otra información sobre si se trata de fechas, números, caracteres, etc. Se puede editar con cualquier editor de texto (como NOTEPAD) y los campos están separados entre sí por una coma y los decimales se expresan con puntos. Para leer ficheros CSV utilizaremos la función read_csv de la librería readr incluida en la librería tidyverse . Si la tabla se ha creado a partir del idioma español, es posible que los campos en la tabla estén separados por el símbolo ; y además los decimales de los números se expresan con comas. En ese caso utilizaremos la función de lectura read_csv2 . Si el delimitador entre campos no es ni una coma ni un punto y coma, podemos usar la función read_delim que permite declarar cualquier delimitador entre campos.
read_csv (readr) vs. read.csv (R base) En este curso utilizamos read_csv de la librería readr (incluida en tidyverse ) en lugar de la función read.csv de R base. Las principales ventajas de read_csv son: es significativamente más rápida en ficheros grandes, devuelve un tibble directamente (en lugar de un data.frame ) y muestra al leer un resumen con el tipo detectado de cada columna, lo que facilita identificar problemas de tipo. En general, recomendamos usar read_csv salvo que haya una razón específica para usar read.csv .
Un problema que surge con cierta frecuencia al leer ficheros de texto es que estos ficheros admiten diferentes tipos de codificación para los caracteres especiales como acentos, etc.. La codificación estándar que espera encontrar por defecto R es la denominada UTF-8. Si un fichero de texto nos da problemas de lectura y no vemos ninguna razón, lo primero que debemos intentar es abrir el fichero con NOTEPAD, convertir la codificación a UTF-8, salvar el fichero y volvemos a intentar leerlo desde R . A continuación leeremos un fichero CSV con la información de la población mundial.
# Leemos el fichero CSV de la OWID con datos de población mundial. 
# glimpse() imprime la estructura de la tabla: tipos de columnas y primeros valores. 
owid_population read_csv ( "https://ctim.es/AEDV/data/owid_population.csv" ) # devuelve ya un tibble 
glimpse (owid_population) 
## Rows: 50,159
## Columns: 4
## $ Entity "Afghanistan", "Afghanistan", "Afg…
## $ Code "AFG", "AFG", "AFG", "AFG", "AFG",…
## $ Year 1800, 1801, 1802, 1803, 1804, 1805…
## $ `Population (historical estimates)` 3280000, 3280000, 3280000, 3280000… 
owid_population 
## # A tibble: 50,159 × 4
## Entity Code Year `Population (historical estimates)`
## 
## 1 Afghanistan AFG 1800 3280000
## 2 Afghanistan AFG 1801 3280000
## 3 Afghanistan AFG 1802 3280000
## 4 Afghanistan AFG 1803 3280000
## 5 Afghanistan AFG 1804 3280000
## 6 Afghanistan AFG 1805 3280000
## 7 Afghanistan AFG 1806 3280000
## 8 Afghanistan AFG 1807 3280000
## 9 Afghanistan AFG 1808 3280000
## 10 Afghanistan AFG 1809 3280000
## # ℹ 50,149 more rows 
### Formato TSV 
El formato TSV (Tab-separated values) es un formato similar al CSV donde se usan tabuladores para separar los datos. Para leer ficheros TSV utilizaremos la función read_tsv . Veamos un ejemplo con datos de una consulta al ISTAC sobre la renta media disponible de los habitantes de los municipios canarios.
ISTAC_RentaDisponible read_tsv ( "https://ctim.es/AEDV/data/ISTAC_RentaDisponibleMunicipios.tsv" ) # renta ISTAC 
glimpse (ISTAC_RentaDisponible) # estructura de la tabla 
## Rows: 4,320
## Columns: 7
## $ GEOGRAPHICAL "Canarias", "Canarias", "Canarias", "Canarias", "Can…
## $ GEOGRAPHICAL_CODE "CCAA_CANARIAS", "CCAA_CANARIAS", "CCAA_CANARIAS", "…
## $ TIME 2021, 2021, 2021, 2021, 2021, 2021, 2021, 2021, 2021…
## $ TIME_CODE 2021, 2021, 2021, 2021, 2021, 2021, 2021, 2021, 2021…
## $ MEASURE "Tasa variación interperiódica", "Variación interper…
## $ MEASURE_CODE "INTERPERIOD_PERCENTAGE_RATE", "INTERPERIOD_PUNTUAL_…
## $ OBS_VALUE "4.06", "810.84", "810.84", "4.06", "20793.34", "6.7… 
ISTAC_RentaDisponible 
## # A tibble: 4,320 × 7
## GEOGRAPHICAL GEOGRAPHICAL_CODE TIME TIME_CODE MEASURE MEASURE_CODE OBS_VALUE
## 
## 1 Canarias CCAA_CANARIAS 2021 2021 Tasa v… INTERPERIOD… 4.06 
## 2 Canarias CCAA_CANARIAS 2021 2021 Variac… INTERPERIOD… 810.84 
## 3 Canarias CCAA_CANARIAS 2021 2021 Variac… ANNUAL_PUNT… 810.84 
## 4 Canarias CCAA_CANARIAS 2021 2021 Tasa v… ANNUAL_PERC… 4.06 
## 5 Canarias CCAA_CANARIAS 2021 2021 Dato ABSOLUTE 20793.34 
## 6 Fuerteventu… ISLA_FUERTEVENTU… 2021 2021 Tasa v… INTERPERIOD… 6.72 
## 7 Fuerteventu… ISLA_FUERTEVENTU… 2021 2021 Variac… INTERPERIOD… 1213.11 
## 8 Fuerteventu… ISLA_FUERTEVENTU… 2021 2021 Variac… ANNUAL_PUNT… 1213.11 
## 9 Fuerteventu… ISLA_FUERTEVENTU… 2021 2021 Tasa v… ANNUAL_PERC… 6.72 
## 10 Fuerteventu… ISLA_FUERTEVENTU… 2021 2021 Dato ABSOLUTE 19276.63 
## # ℹ 4,310 more rows 
### Formato EXCEL 
Para leer hojas de cálculo Excel se utiliza la librería openxlsx , que permite leer archivos tanto locales como alojados en un servidor web. Como ejemplo, leeremos datos publicados por la OWID . Aunque es posible leer directamente desde su servidor, la base de datos completa es muy extensa, por lo que trabajaremos con una versión simplificada almacenada en el repositorio de datos del curso:
# Leemos desde el repositorio de datos del curso una tabla simplificada de la OWID 
# con indicadores básicos por países (población, esperanza de vida, PIB, etc.) 
owid_country read.xlsx ( "https://ctim.es/AEDV/data/owid_country.xlsx" , sheet= 1 ) |> 
as_tibble () 
glimpse (owid_country) # glimpse() imprime la estructura de la tabla 
## Rows: 237
## Columns: 17
## $ iso_code "ABW", "AFG", "AGO", "AIA", "ALB", "AND", "…
## $ location "Aruba", "Afghanistan", "Angola", "Anguilla…
## $ continent "North America", "Asia", "Africa", "North A…
## $ population 106459, 41128772, 35588996, 15877, 2842318,…
## $ median_age 41.2, 18.6, 16.8, NA, 38.0, NA, 34.0, 31.9,…
## $ life_expectancy 76.29, 64.83, 61.15, 81.88, 78.57, 83.73, 7…
## $ aged_65_older 13.085, 2.581, 2.405, NA, 13.188, NA, 1.144…
## $ aged_70_older 7.452, 1.337, 1.362, NA, 8.643, NA, 0.526, …
## $ gdp_per_capit 35973.781, 1803.987, 5819.495, NA, 11803.43…
## $ extreme_poverty NA, NA, NA, NA, 1.1, NA, NA, 0.6, 1.8, NA, …
## $ cardiovasc_death_rat NA, 597.029, 276.045, NA, 304.195, 109.135,…
## $ diabetes_prevalence 11.62, 9.59, 3.94, NA, 10.08, 7.97, 17.26, …
## $ female_smokers NA, NA, NA, NA, 7.1, 29.0, 1.2, 16.2, 1.5, …
## $ male_smokers NA, NA, NA, NA, 51.2, 37.8, 37.4, 27.7, 52.…
## $ handwashing_facilities NA, 37.746, 26.664, NA, NA, NA, NA, NA, 94.…
## $ hospital_beds_per_thousand NA, 0.500, NA, NA, 2.890, NA, 1.200, 5.000,…
## $ human_development_index NA, 0.511, 0.581, NA, 0.795, 0.868, 0.890, … 
Como la tabla tiene muchas columnas la imprimimos usando tabla-scroll vista en el capítulo anterior.
```{r} 
knitr::kable(owid_country |> slice(1:5)) # imprimimos las 5 primeras filas 
``` 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.781 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
AFG 
Afghanistan 
Asia 
41128772 
18.6 
64.83 
2.581 
1.337 
1803.987 
NA 
597.029 
9.59 
NA 
NA 
37.746 
0.50 
0.511 
AGO 
Angola 
Africa 
35588996 
16.8 
61.15 
2.405 
1.362 
5819.495 
NA 
276.045 
3.94 
NA 
NA 
26.664 
NA 
0.581 
AIA 
Anguilla 
North America 
15877 
NA 
81.88 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
ALB 
Albania 
Europe 
2842318 
38.0 
78.57 
13.188 
8.643 
11803.431 
1.1 
304.195 
10.08 
7.1 
51.2 
NA 
2.89 
0.795 
Nota: readxl vs openxlsx . La librería readxl , que forma parte del ecosistema tidyverse (y es la que aparece en R for Data Science y en la mayoría del material actual), es otra opción muy extendida para leer Excel con read_excel() . En este curso usamos openxlsx porque lee directamente ficheros alojados en URLs (algo que readxl no hace sin descargar antes el fichero) y porque además permite escribir ficheros .xlsx . Ambas son válidas; conviene conocer las dos.
### Formato PC-Axis 
El formato PC-Axis, especializado en el almacenamiento de datos estadísticos, es el utilizado por el INE y el ISTAC para exportar datos. Puede editarse con cualquier editor de texto plano. Para leer este formato se utiliza la función read.px de la librería pxR . A continuación se leen datos de la población por municipios de las Islas Canarias, obtenidos mediante una consulta al ISTAC y almacenados en el repositorio de datos del curso:
# Leemos un fichero PC-Axis del ISTAC con datos de población por municipios canarios. 
# La función read.px() preserva la estructura multidimensional de la consulta. 
istac_poblacion read.px ( "https://ctim.es/AEDV/data/PoblacionMunicipiosCanarios.px" ) |> 
as_tibble () 
istac_poblacion |> 
print ( n= 5 ) 
## # A tibble: 2,112 × 5
## Sexos Años Edades.año.a.año Municipios.por.islas value
## 
## 1 AMBOS SEXOS 2021 TOTAL CANARIAS 2172944
## 2 AMBOS SEXOS 2020 TOTAL CANARIAS 2175952
## 3 AMBOS SEXOS 2019 TOTAL CANARIAS 2153389
## 4 AMBOS SEXOS 2018 TOTAL CANARIAS 2127685
## 5 AMBOS SEXOS 2017 TOTAL CANARIAS 2108121
## # ℹ 2,107 more rows 
Los metadatos se pierden al cargar el fichero como tibble Las bases de datos del INE y el ISTAC se obtienen a partir de una consulta que se hace en su servidor web, y es la consulta la que genera el fichero con los datos. El fichero .px incluye, en modo texto, metadatos sobre la tabla (unidades, fuente, notas) que se pierden al cargar los datos en un tibble . Conviene abrir el fichero con un editor de texto para consultarlos: sin ellos es fácil interpretar mal una columna, porque nada en la tabla dice en qué unidades está medida. Si la lectura de un fichero PC-Axis falla o genera problemas, siempre podemos descargar la misma consulta en otro formato, por ejemplo CSV, e intentar cargar los datos desde ahí.
### Formato RDS 
RDS es un formato nativo de R que guarda los datos en formato binario comprimido. Tiene algunas ventajas importantes como que necesita mucho menos espacio en disco que un formato de texto como el CSV, las operaciones de lectura/escritura son más rápidas y conserva los tipos de datos (numérico, fecha, etc..) de las variables (columnas de la tabla). Además puede usarse también para guardar cualquier tipo de objeto generado por R (no solo tablas). Para guardar una tabla en un archivo en formato RDS usamos la función saveRDS . En un proyecto basta con indicar el nombre del fichero, por ejemplo saveRDS(owid_population, "owid_population.rds") , y el fichero se crea en la carpeta del documento (ver la nota ¿Dónde se guarda el fichero? al final del capítulo). En los ejemplos de esta sección, para no dejar ficheros sueltos en la carpeta del libro cada vez que se compila, los guardamos en la carpeta temporal de la sesión de R , cuya ruta devuelve tempdir() y que R borra al cerrarse; file.path() une la carpeta y el nombre del fichero en una ruta:
fichero_rds file.path ( tempdir (), "owid_population.rds" ) # ruta en la carpeta temporal 
saveRDS (owid_population, fichero_rds) # guardamos en disco 
Para leer un archivo RDS usamos la función readRDS 
readRDS (fichero_rds) |> # leemos de disco 
as_tibble () |> 
glimpse () # estructura de la tabla 
## Rows: 50,159
## Columns: 4
## $ Entity "Afghanistan", "Afghanistan", "Afg…
## $ Code "AFG", "AFG", "AFG", "AFG", "AFG",…
## $ Year 1800, 1801, 1802, 1803, 1804, 1805…
## $ `Population (historical estimates)` 3280000, 3280000, 3280000, 3280000… 
Si leemos el archivo a través de una URL debemos usar la función url para “envolver” la dirección web. Al hacer esto se abre una conexión con la URL que permite gestionar la descompresión que se requiere para leer el fichero RDS:
readRDS ( url ( "https://ctim.es/AEDV/data/owid_population.rds" )) |> # leemos desde una URL 
as_tibble () |> 
glimpse () # estructura de la tabla 
## Rows: 50,159
## Columns: 4
## $ Entity "Afghanistan", "Afghanistan", "Afg…
## $ Code "AFG", "AFG", "AFG", "AFG", "AFG",…
## $ Year 1800, 1801, 1802, 1803, 1804, 1805…
## $ `Population (historical estimates)` 3280000, 3280000, 3280000, 3280000… 
### Formato Parquet 
Parquet es un formato binario columnar creado en el ecosistema de big data y convertido hoy en el estándar de facto de la industria para almacenar tablas de datos: es el formato habitual en las empresas, en las plataformas en la nube y en muchos datasets grandes de portales como Kaggle. Comparte las ventajas del RDS frente al CSV (ocupa mucho menos espacio, se lee mucho más rápido y conserva los tipos de las columnas) con una ventaja adicional importante: es interoperable , es decir, el mismo fichero se puede leer desde R , Python (pandas), Spark o cualquier otra herramienta moderna de datos, mientras que el RDS solo se puede leer desde R . En R se gestiona con la librería arrow :
# Guardar una tabla en formato Parquet 
fichero_parquet file.path ( tempdir (), "owid_population.parquet" ) # en la carpeta temporal 
write_parquet (owid_population, fichero_parquet) 
# Leerla de nuevo (conserva los tipos de las columnas) 
read_parquet (fichero_parquet) |> 
as_tibble () |> 
glimpse () 
## Rows: 50,159
## Columns: 4
## $ Entity "Afghanistan", "Afghanistan", "Afg…
## $ Code "AFG", "AFG", "AFG", "AFG", "AFG",…
## $ Year 1800, 1801, 1802, 1803, 1804, 1805…
## $ `Population (historical estimates)` 3280000, 3280000, 3280000, 3280000… 
Gestionar datasets gigantescos Cuando el fichero Parquet es demasiado grande para cargarlo entero en memoria, la librería duckdb permite consultarlo con sentencias SQL (o con la propia sintaxis de dplyr ) leyendo del disco solo las columnas y filas necesarias. Es la opción estándar actual para explorar en un portátil datasets de decenas de gigabytes. En este curso no usaremos el formato Parquet , porque el formato RDS, nativo de R , ya cubre nuestras necesidades; pero conviene saber que para abordar datasets gigantescos el formato Parquet es más adecuado.
### Formato JSON 
El formato JSON ( JavaScript Object Notation ) es un formato de intercambio de datos ligero y muy utilizado, especialmente por APIs web y servicios de datos en línea. Su estructura se basa en pares clave-valor y admite datos anidados, lo cual lo hace muy flexible pero requiere, a veces, más procesado que un CSV para obtener una tabla plana. Para leer ficheros JSON utilizaremos la función fromJSON de la librería jsonlite . Esta función es capaz de leer tanto ficheros locales como URLs. Veamos un ejemplo con un fichero JSON que contiene datos básicos de países europeos:
paises_json fromJSON ( "https://ctim.es/AEDV/data/ejemplo.json" ) |> # leemos el JSON 
as_tibble () 
paises_json 
## # A tibble: 5 × 6
## iso_code country continent population gdp_per_capita life_expectancy
## 
## 1 ESP Spain Europe 47420000 27063 83.6
## 2 FRA France Europe 67750000 38625 82.3
## 3 DEU Germany Europe 83240000 44550 80.9
## 4 ITA Italy Europe 59110000 31676 83.5
## 5 PRT Portugal Europe 10330000 22195 81.9 
También podemos construir un JSON directamente desde un string en R, lo cual es útil para entender su estructura:
# JSON escrito a mano como string 
json_texto '[ 
{"nombre": "Madrid", "temperatura": 32.5, "humedad": 25}, 
{"nombre": "Barcelona", "temperatura": 28.1, "humedad": 65}, 
{"nombre": "Las Palmas", "temperatura": 24.3, "humedad": 70} 
]' 
fromJSON (json_texto) |> as_tibble () # lo convertimos a tibble 
## # A tibble: 3 × 3
## nombre temperatura humedad
## 
## 1 Madrid 32.5 25
## 2 Barcelona 28.1 65
## 3 Las Palmas 24.3 70 
Para escribir datos en formato JSON usamos la función toJSON :
datos tibble ( ciudad = c ( "Telde" , "Arucas" ), poblacion = c ( 102164 , 38204 )) 
toJSON (datos, pretty = TRUE ) # tibble a JSON legible 
## [
## {
## "ciudad": "Telde",
## "poblacion": 102164
## },
## {
## "ciudad": "Arucas",
## "poblacion": 38204
## }
## ] 
El formato JSON es especialmente relevante cuando se trabaja con datos procedentes de APIs REST, que es una forma cada vez más habitual de acceder a datos actualizados de organismos públicos y privados.
### Texto sin formato 
En ocasiones, cuando los datos vienen dados por un fichero de texto, no están organizados como una tabla y la lectura del fichero usando las funciones anteriormente vistas puede dar lugar a errores. En ese caso tenemos que corregir y actualizar el fichero antes de cargarlo como tabla. Esto se puede hacer abriendo el fichero con un editor de texto y manipularlo manualmente. Una forma alternativa, y automática, de hacerlo desde R es usar la función read_lines que carga el fichero de texto como un vector que contiene las líneas del fichero y que no asume que tenga un formato de tabla con campos y registros identificables. Podemos editar este vector y volver a escribirlo actualizado usando la función write_lines .
UN_population2 read_lines ( "https://ctim.es/AEDV/data/UN_population.csv" ) # como vector de líneas 
UN_population2[ 1 ] # primera línea 
## [1] "T02,\"Population, density and surface area\",,,,," 
UN_population2[ 2 ] # segunda línea 
## [1] "Region/Country/Area,,Year,Series,Value,Footnotes,Source" 
UN_population2[ 3 ] # tercera línea 
## [1] "1,\"Total, all countries or areas\",2010,Population mid-year estimates (millions),\"6,985.60\",,\"United Nations Population Division, New York, World Population Prospects: The 2022 Revision, last accessed July 2022.\"" 
# eliminamos la primera línea 
UN_population2 UN_population2[ - 1 ] 
# sustituimos el string "Region/Country/Area" por "location" 
UN_population2 gsub ( 'Region/Country/Area' , 'location' ,UN_population2) 
# eliminamos todas las líneas que contienen el string "Total" 
UN_population2 UN_population2[ str_detect (UN_population2, "Total" ) == FALSE ] 
# escribimos el archivo actualizado (en la carpeta temporal, como en los ejemplos anteriores) 
write_lines (UN_population2, file.path ( tempdir (), "UN_population2.csv" )) 
## 3.3 Transformación de datos 
### El paquete dplyr 
Funciones principales de dplyr El paquete dplyr , incluido en tidyverse , es la herramienta principal para transformar y manipular tablas de datos en R . Proporciona un conjunto de funciones con una sintaxis consistente y legible, especialmente cuando se combina con el operador pipe |> . Las funciones principales son: filter() (seleccionar filas), select() (seleccionar columnas), arrange() (ordenar filas), mutate() (crear o modificar columnas), rename() (renombrar columnas), group_by() + summarise() (agregar por grupos) y left_join() (combinar tablas).
filter() 
Selecciona las filas de la tabla que cumplen una determinada condición. Por ejemplo, la siguiente instrucción filtra los países del continente europeo con más de 40 millones de habitantes:
# Filtramos países de Europa (continent=="Europe") con población superior a 40 millones 
owid_country |> 
filter (continent == "Europe" & population > 4e7 ) |> 
knitr :: kable () 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
DEU 
Germany 
Europe 
83369840 
46.6 
81.33 
21.453 
15.957 
45229.25 
NA 
156.139 
8.31 
28.2 
33.1 
NA 
8.00 
0.947 
ESP 
Spain 
Europe 
47558632 
45.5 
83.56 
19.436 
13.799 
34272.36 
1.0 
99.403 
7.17 
27.4 
31.4 
NA 
2.97 
0.904 
FRA 
France 
Europe 
67813000 
42.0 
82.66 
19.718 
13.079 
38605.67 
NA 
86.060 
4.77 
30.1 
35.6 
NA 
5.98 
0.901 
GBR 
United Kingdom 
Europe 
67508936 
40.8 
81.32 
18.517 
12.527 
39753.24 
0.2 
122.137 
4.28 
20.0 
24.7 
NA 
2.54 
0.932 
ITA 
Italy 
Europe 
59037472 
47.9 
83.51 
23.021 
16.240 
35220.08 
2.0 
113.151 
4.78 
19.8 
27.8 
NA 
3.18 
0.892 
RUS 
Russia 
Europe 
144713312 
39.6 
72.58 
14.178 
9.393 
24765.95 
0.1 
431.297 
6.18 
23.4 
58.3 
NA 
8.05 
0.824 
Con str_detect podemos filtrar a partir del contenido de un campo de texto. El argumento regex(..., ignore_case=TRUE) hace la búsqueda insensible a mayúsculas:
# Filtramos países cuyo nombre contiene "pa" (insensible a mayúsculas/minúsculas) 
owid_country |> 
filter ( str_detect (location, regex ( "pa" , ignore_case = TRUE ))) |> 
knitr :: kable () 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
ESP 
Spain 
Europe 
47558632 
45.5 
83.56 
19.436 
13.799 
34272.360 
1.0 
99.403 
7.17 
27.4 
31.4 
NA 
2.97 
0.904 
JPN 
Japan 
Asia 
123951696 
48.2 
84.63 
27.049 
18.493 
39002.223 
NA 
79.370 
5.72 
11.2 
33.7 
NA 
13.05 
0.919 
MAF 
Saint Martin (French part) 
North America 
31816 
NA 
82.08 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NPL 
Nepal 
Asia 
30547586 
25.0 
70.78 
5.809 
3.212 
2442.804 
15.0 
260.797 
7.26 
9.5 
37.8 
47.782 
0.30 
0.602 
PAK 
Pakistan 
Asia 
235824864 
23.5 
67.27 
4.495 
2.780 
5034.708 
4.0 
423.031 
8.35 
2.8 
36.7 
59.607 
0.60 
0.557 
PAN 
Panama 
North America 
4408582 
29.7 
78.51 
7.918 
5.030 
22267.037 
2.2 
128.346 
8.33 
2.4 
9.9 
NA 
2.30 
0.815 
PLW 
Palau 
Oceania 
18084 
NA 
73.70 
NA 
NA 
13240.405 
NA 
NA 
15.89 
7.7 
22.7 
NA 
4.80 
0.826 
PNG 
Papua New Guinea 
Oceania 
10142625 
22.6 
64.50 
3.808 
2.142 
3823.194 
NA 
561.494 
17.65 
23.5 
48.8 
NA 
NA 
0.555 
PRY 
Paraguay 
South America 
6780745 
26.5 
74.25 
6.378 
3.833 
8827.010 
1.7 
199.128 
8.27 
5.0 
21.6 
79.602 
1.30 
0.728 
PSE 
Palestine 
Asia 
5250076 
20.4 
74.05 
3.043 
1.726 
4449.898 
1.0 
265.910 
10.59 
NA 
NA 
NA 
NA 
0.708 
SXM 
Sint Maarten (Dutch part) 
North America 
44192 
NA 
78.95 
NA 
NA 
36327.232 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
select() 
Selecciona un subconjunto de columnas. Se pueden indicar individualmente o en rangos usando : :
# Seleccionamos solo las columnas desde life_expectancy hasta gdp_per_capit, 
owid_country |> 
filter (continent == "Europe" & population > 4e7 ) |> 
select (location,life_expectancy : gdp_per_capit) |> 
knitr :: kable () 
location 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
Germany 
81.33 
21.453 
15.957 
45229.25 
Spain 
83.56 
19.436 
13.799 
34272.36 
France 
82.66 
19.718 
13.079 
38605.67 
United Kingdom 
81.32 
18.517 
12.527 
39753.24 
Italy 
83.51 
23.021 
16.240 
35220.08 
Russia 
72.58 
14.178 
9.393 
24765.95 
Para excluir columnas basta anteponer el signo - :
# Excluimos las columnas iso_code y continent del resultado 
owid_country |> 
filter (continent == "Europe" & population > 4e7 ) |> 
arrange ( desc (population)) |> 
select ( - iso_code, - continent) |> 
knitr :: kable () 
location 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
Russia 
144713312 
39.6 
72.58 
14.178 
9.393 
24765.95 
0.1 
431.297 
6.18 
23.4 
58.3 
NA 
8.05 
0.824 
Germany 
83369840 
46.6 
81.33 
21.453 
15.957 
45229.25 
NA 
156.139 
8.31 
28.2 
33.1 
NA 
8.00 
0.947 
France 
67813000 
42.0 
82.66 
19.718 
13.079 
38605.67 
NA 
86.060 
4.77 
30.1 
35.6 
NA 
5.98 
0.901 
United Kingdom 
67508936 
40.8 
81.32 
18.517 
12.527 
39753.24 
0.2 
122.137 
4.28 
20.0 
24.7 
NA 
2.54 
0.932 
Italy 
59037472 
47.9 
83.51 
23.021 
16.240 
35220.08 
2.0 
113.151 
4.78 
19.8 
27.8 
NA 
3.18 
0.892 
Spain 
47558632 
45.5 
83.56 
19.436 
13.799 
34272.36 
1.0 
99.403 
7.17 
27.4 
31.4 
NA 
2.97 
0.904 
arrange() 
Ordena las filas de la tabla según uno o varios campos. desc() invierte el orden:
owid_country |> # países OWID 
filter (continent == "Europe" & population > 4e7 ) |> # Europa, > 40M habitantes 
arrange ( desc (population)) |> # de mayor a menor población 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
RUS 
Russia 
Europe 
144713312 
39.6 
72.58 
14.178 
9.393 
24765.95 
0.1 
431.297 
6.18 
23.4 
58.3 
NA 
8.05 
0.824 
DEU 
Germany 
Europe 
83369840 
46.6 
81.33 
21.453 
15.957 
45229.25 
NA 
156.139 
8.31 
28.2 
33.1 
NA 
8.00 
0.947 
FRA 
France 
Europe 
67813000 
42.0 
82.66 
19.718 
13.079 
38605.67 
NA 
86.060 
4.77 
30.1 
35.6 
NA 
5.98 
0.901 
GBR 
United Kingdom 
Europe 
67508936 
40.8 
81.32 
18.517 
12.527 
39753.24 
0.2 
122.137 
4.28 
20.0 
24.7 
NA 
2.54 
0.932 
ITA 
Italy 
Europe 
59037472 
47.9 
83.51 
23.021 
16.240 
35220.08 
2.0 
113.151 
4.78 
19.8 
27.8 
NA 
3.18 
0.892 
ESP 
Spain 
Europe 
47558632 
45.5 
83.56 
19.436 
13.799 
34272.36 
1.0 
99.403 
7.17 
27.4 
31.4 
NA 
2.97 
0.904 
mutate() 
Crea nuevas columnas o modifica columnas existentes a partir de operaciones sobre otras columnas:
owid_country |> # países OWID 
mutate ( gdp = gdp_per_capit * population) |> # PIB total = PIB per cápita × población 
select (location,population,gdp) |> # columnas de interés 
arrange ( desc (gdp)) |> # de mayor a menor PIB 
head ( 10 ) |> # los 10 primeros 
knitr :: kable () # tabla 
location 
population 
gdp 
China 
1425887360 
2.182850e+13 
United States 
338289856 
1.834392e+13 
India 
1417173120 
9.107710e+12 
Japan 
123951696 
4.834392e+12 
Germany 
83369840 
3.770755e+12 
Russia 
144713312 
3.583963e+12 
Indonesia 
275501344 
3.082514e+12 
Brazil 
215313504 
3.036664e+12 
United Kingdom 
67508936 
2.683699e+12 
France 
67813000 
2.617966e+12 
across() 
La función across permite aplicar una misma operación a múltiples columnas simultáneamente dentro de mutate o summarise . Esto evita repetir código cuando queremos hacer lo mismo en varias columnas. El primer argumento selecciona las columnas y el segundo define la función a aplicar:
owid_country |> # países OWID 
mutate ( across (life_expectancy : gdp_per_capit, ~ round (., 1 ))) |> # redondeamos a 1 decimal 
select (location, life_expectancy : gdp_per_capit) |> # columnas de interés 
head ( 5 ) # 5 primeras filas 
## # A tibble: 5 × 5
## location life_expectancy aged_65_older aged_70_older gdp_per_capit
## 
## 1 Aruba 76.3 13.1 7.5 35974.
## 2 Afghanistan 64.8 2.6 1.3 1804 
## 3 Angola 61.1 2.4 1.4 5820.
## 4 Anguilla 81.9 NA NA NA 
## 5 Albania 78.6 13.2 8.6 11803. 
La sintaxis ~round(., 1) es una fórmula anónima donde el punto . representa la columna entera (un vector), no cada valor por separado: across llama a la función una vez por columna, y es round la que, al ser vectorizada, redondea todos sus valores de una vez. Hoy se recomienda escribir la función anónima con la sintaxis nativa de R , \(x) round(x, 1) , que hace exactamente lo mismo y deja claro que x es el argumento que recibe la función: mutate(across(life_expectancy:gdp_per_capit, \(x) round(x, 1))) .
case_when() 
La función case_when es la versión vectorizada del if-else y resulta muy útil dentro de mutate para crear nuevas variables categóricas a partir de condiciones sobre los datos. Cada condición se escribe como condición ~ valor_asignado , y se evalúan en orden (la primera condición que se cumple determina el resultado):
owid_country |> # países OWID 
mutate ( nivel_desarrollo = case_when ( # clasificamos por PIB per cápita 
gdp_per_capit >= 30000 ~ "Alto" , 
gdp_per_capit >= 10000 ~ "Medio" , 
gdp_per_capit >= 3000 ~ "Bajo" , 
is.na (gdp_per_capit) ~ NA_character_ , # sin dato 
TRUE ~ "Muy bajo" # el resto 
)) |> 
select (location, continent, gdp_per_capit, nivel_desarrollo) |> # columnas de interés 
head ( 10 ) # 10 primeras filas 
## # A tibble: 10 × 4
## location continent gdp_per_capit nivel_desarrollo
## 
## 1 Aruba North America 35974. Alto 
## 2 Afghanistan Asia 1804. Muy bajo 
## 3 Angola Africa 5819. Bajo 
## 4 Anguilla North America NA 
## 5 Albania Europe 11803. Medio 
## 6 Andorra Europe NA 
## 7 United Arab Emirates Asia 67293. Alto 
## 8 Argentina South America 18934. Medio 
## 9 Armenia Asia 8788. Bajo 
## 10 American Samoa Oceania NA 
La última línea TRUE ~ "Muy bajo" funciona como un “else” que recoge todos los casos no cubiertos por las condiciones anteriores. Usamos NA_character_ en lugar de NA porque case_when requiere que todos los valores devueltos sean del mismo tipo.
owid_country |> # países OWID 
mutate ( nivel_desarrollo = case_when ( # misma clasificación de antes 
gdp_per_capit >= 30000 ~ "Alto" , 
gdp_per_capit >= 10000 ~ "Medio" , 
gdp_per_capit >= 3000 ~ "Bajo" , 
is.na (gdp_per_capit) ~ NA_character_ , 
TRUE ~ "Muy bajo" 
)) |> 
count (nivel_desarrollo, sort = TRUE ) # países por nivel, de mayor a menor 
## # A tibble: 5 × 2
## nivel_desarrollo n
## 
## 1 Medio 64
## 2 Bajo 49
## 3 Alto 44
## 4 43
## 5 Muy bajo 37 
En este último ejemplo usamos count() , que es un atajo muy práctico equivalente a group_by(variable) |> summarise(n = n()) .
relocate() 
Cambia el orden de las columnas
owid_country |> # países OWID 
relocate (location) |> # location al principio 
relocate (continent, .after= location) |> # continent justo después 
relocate (life_expectancy, .after= continent) |> # y luego life_expectancy 
slice ( 1 : 5 ) |> # 5 primeras filas 
knitr :: kable () # tabla 
location 
continent 
life_expectancy 
iso_code 
population 
median_age 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
Aruba 
North America 
76.29 
ABW 
106459 
41.2 
13.085 
7.452 
35973.781 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Afghanistan 
Asia 
64.83 
AFG 
41128772 
18.6 
2.581 
1.337 
1803.987 
NA 
597.029 
9.59 
NA 
NA 
37.746 
0.50 
0.511 
Angola 
Africa 
61.15 
AGO 
35588996 
16.8 
2.405 
1.362 
5819.495 
NA 
276.045 
3.94 
NA 
NA 
26.664 
NA 
0.581 
Anguilla 
North America 
81.88 
AIA 
15877 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
Albania 
Europe 
78.57 
ALB 
2842318 
38.0 
13.188 
8.643 
11803.431 
1.1 
304.195 
10.08 
7.1 
51.2 
NA 
2.89 
0.795 
rename() 
Cambia el nombre de los campos/columnas
owid_country |> # países OWID 
filter (continent == "Europe" & population > 4e7 ) |> # Europa, > 40M habitantes 
arrange ( desc (population)) |> # de mayor a menor población 
select (location,population,median_age) |> # columnas de interés 
rename ( country = location) |> # renombramos location 
knitr :: kable ( caption = "Países europeos ordenados por su población" ) 
Table 3.1: Países europeos ordenados por su población 
country 
population 
median_age 
Russia 
144713312 
39.6 
Germany 
83369840 
46.6 
France 
67813000 
42.0 
United Kingdom 
67508936 
40.8 
Italy 
59037472 
47.9 
Spain 
47558632 
45.5 
str_replace 
Esta función reemplaza un string por otro dentro de un vector de strings
owid_country |> # países OWID 
mutate ( location = str_replace (location, "United States" , "USA" )) |> # sustituimos el nombre 
filter (location == "USA" ) |> # comprobamos el cambio 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
USA 
USA 
North America 
338289856 
38.3 
78.86 
15.413 
9.732 
54225.45 
1.2 
151.089 
10.79 
19.1 
24.6 
NA 
2.77 
0.926 
Para cambiar un valor en todo el tibble podemos hacer:
owid_temp owid_country # copia para no tocar la tabla original 
owid_temp[owid_temp == "United States" ] "USA" # sustituimos en todo el tibble 
owid_temp |> 
select (iso_code,location) |> # columnas de interés 
filter (location == "USA" ) # comprobamos el cambio 
## # A tibble: 1 × 2
## iso_code location
## 
## 1 USA USA 
Precaución: La asignación directa tabla[tabla=="valor"] modifica el tibble de forma permanente. Si se usa sin cuidado puede alterar los datos para el resto del análisis. Es recomendable trabajar sobre una copia o usar mutate con str_replace que no modifica la tabla original a menos que se reasigne.
recode() 
Cuando hay que sustituir varios valores concretos a la vez, recode() resulta más cómodo que encadenar varias llamadas a str_replace() : se indica, en una sola instrucción, la lista completa de correspondencias valor_antiguo = "valor_nuevo" .
owid_country |> # países OWID 
mutate ( location = recode (location, # tabla de correspondencias 
"United States" = "USA" , 
"United Kingdom" = "UK" , 
"Russia" = "RUS" 
)) |> 
filter (location %in% c ( "USA" , "UK" , "RUS" )) |> # comprobamos el cambio 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
GBR 
UK 
Europe 
67508936 
40.8 
81.32 
18.517 
12.527 
39753.24 
0.2 
122.137 
4.28 
20.0 
24.7 
NA 
2.54 
0.932 
RUS 
RUS 
Europe 
144713312 
39.6 
72.58 
14.178 
9.393 
24765.95 
0.1 
431.297 
6.18 
23.4 
58.3 
NA 
8.05 
0.824 
USA 
USA 
North America 
338289856 
38.3 
78.86 
15.413 
9.732 
54225.45 
1.2 
151.089 
10.79 
19.1 
24.6 
NA 
2.77 
0.926 
A diferencia de str_replace , que busca un patrón de texto dentro del string, recode compara el valor completo de cada elemento con la lista de correspondencias: si el valor no aparece en la lista, se deja tal cual.
group_by() y summarise() 
group_by agrupa los registros por uno o varios campos, de modo que cada grupo está formado por todos los registros que comparten los valores de dichos campos. Por ejemplo, la siguiente instrucción agrupa los países por continente. Es importante señalar que group_by no modifica los valores de la tabla: únicamente declara el agrupamiento para que las operaciones posteriores actúen sobre cada grupo de forma independiente. Detectamos que existe un agrupamiento definido en la tabla si, por ejemplo, al imprimirla aparece, al principio # Groups: …… .
owid_country |> # países OWID 
group_by (continent) # agrupamos por continente (sin resumir aún) 
## # A tibble: 237 × 17
## # Groups: continent [6]
## iso_code location continent population median_age life_expectancy
## 
## 1 ABW Aruba North Am… 106459 41.2 76.3
## 2 AFG Afghanistan Asia 41128772 18.6 64.8
## 3 AGO Angola Africa 35588996 16.8 61.2
## 4 AIA Anguilla North Am… 15877 NA 81.9
## 5 ALB Albania Europe 2842318 38 78.6
## 6 AND Andorra Europe 79843 NA 83.7
## 7 ARE United Arab Emirates Asia 9441138 34 78.0
## 8 ARG Argentina South Am… 45510324 31.9 76.7
## 9 ARM Armenia Asia 2780472 35.7 75.1
## 10 ASM American Samoa Oceania 44295 NA 73.7
## # ℹ 227 more rows
## # ℹ 11 more variables: aged_65_older , aged_70_older ,
## # gdp_per_capit , extreme_poverty , cardiovasc_death_rat ,
## # diabetes_prevalence , female_smokers , male_smokers ,
## # handwashing_facilities , hospital_beds_per_thousand ,
## # human_development_index 
Con summarise y la función dplyr::n() contamos cuántos países aparecen en cada continente (se especifica dplyr:: para evitar posibles conflictos con funciones homónimas de otras librerías):
owid_country |> 
group_by (continent) |> 
summarise ( Ncountries= dplyr :: n ()) 
## # A tibble: 6 × 2
## continent Ncountries
## 
## 1 Africa 58
## 2 Asia 50
## 3 Europe 50
## 4 North America 41
## 5 Oceania 24
## 6 South America 14 
A continuación eliminamos de la tabla todos los países pertenecientes a continentes con menos de 50 países. Es buena práctica deshacer el agrupamiento con ungroup() una vez que ya no es necesario, para evitar que afecte a operaciones posteriores:
owid_country |> # países OWID 
group_by (continent) |> # agrupamos por continente 
filter (dplyr :: n () >= 50 ) |> # solo continentes con 50 o más países 
ungroup () |> # deshacemos el agrupamiento 
slice ( 1 : 10 ) |> # 158 registros: imprimimos los 10 primeros 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
AFG 
Afghanistan 
Asia 
41128772 
18.6 
64.83 
2.581 
1.337 
1803.987 
NA 
597.029 
9.59 
NA 
NA 
37.746 
0.50 
0.511 
AGO 
Angola 
Africa 
35588996 
16.8 
61.15 
2.405 
1.362 
5819.495 
NA 
276.045 
3.94 
NA 
NA 
26.664 
NA 
0.581 
ALB 
Albania 
Europe 
2842318 
38.0 
78.57 
13.188 
8.643 
11803.431 
1.1 
304.195 
10.08 
7.1 
51.2 
NA 
2.89 
0.795 
AND 
Andorra 
Europe 
79843 
NA 
83.73 
NA 
NA 
NA 
NA 
109.135 
7.97 
29.0 
37.8 
NA 
NA 
0.868 
ARE 
United Arab Emirates 
Asia 
9441138 
34.0 
77.97 
1.144 
0.526 
67293.483 
NA 
317.840 
17.26 
1.2 
37.4 
NA 
1.20 
0.890 
ARM 
Armenia 
Asia 
2780472 
35.7 
75.09 
11.232 
7.571 
8787.580 
1.8 
341.010 
7.11 
1.5 
52.1 
94.043 
4.20 
0.776 
AUT 
Austria 
Europe 
8939617 
44.4 
81.54 
19.202 
13.748 
45436.686 
0.7 
145.183 
6.35 
28.4 
30.9 
NA 
7.37 
0.922 
AZE 
Azerbaijan 
Asia 
10358078 
32.4 
73.00 
6.018 
3.871 
15847.419 
NA 
559.812 
7.11 
0.3 
42.5 
83.241 
4.70 
0.756 
BDI 
Burundi 
Africa 
12889583 
17.5 
61.58 
2.562 
1.504 
702.225 
71.7 
293.068 
6.05 
NA 
NA 
6.144 
0.80 
0.433 
BEL 
Belgium 
Europe 
11655923 
41.8 
81.63 
18.571 
12.849 
42658.576 
0.2 
114.898 
4.29 
25.1 
31.4 
NA 
5.64 
0.931 
En el siguiente ejemplo, sustituimos el valor de population por el porcentaje de población de cada país respecto al total de su continente. Dentro del mutate , sum(population) se calcula para cada grupo, no para toda la tabla:
owid_country |> # países OWID 
group_by (continent) |> # agrupamos por continente 
mutate ( population= 100 * population / sum (population)) |> # % sobre el total del continente 
ungroup () |> # deshacemos el agrupamiento 
slice ( 1 : 10 ) |> # 237 registros: imprimimos los 10 primeros 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
ABW 
Aruba 
North America 
0.0177336 
41.2 
76.29 
13.085 
7.452 
35973.781 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
AFG 
Afghanistan 
Asia 
0.8711037 
18.6 
64.83 
2.581 
1.337 
1803.987 
NA 
597.029 
9.59 
NA 
NA 
37.746 
0.50 
0.511 
AGO 
Angola 
Africa 
2.4944335 
16.8 
61.15 
2.405 
1.362 
5819.495 
NA 
276.045 
3.94 
NA 
NA 
26.664 
NA 
0.581 
AIA 
Anguilla 
North America 
0.0026447 
NA 
81.88 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
ALB 
Albania 
Europe 
0.3811973 
38.0 
78.57 
13.188 
8.643 
11803.431 
1.1 
304.195 
10.08 
7.1 
51.2 
NA 
2.89 
0.795 
AND 
Andorra 
Europe 
0.0107081 
NA 
83.73 
NA 
NA 
NA 
NA 
109.135 
7.97 
29.0 
37.8 
NA 
NA 
0.868 
ARE 
United Arab Emirates 
Asia 
0.1999625 
34.0 
77.97 
1.144 
0.526 
67293.483 
NA 
317.840 
17.26 
1.2 
37.4 
NA 
1.20 
0.890 
ARG 
Argentina 
South America 
10.4186324 
31.9 
76.67 
11.198 
7.441 
18933.907 
0.6 
191.032 
5.50 
16.2 
27.7 
NA 
5.00 
0.845 
ARM 
Armenia 
Asia 
0.0588901 
35.7 
75.09 
11.232 
7.571 
8787.580 
1.8 
341.010 
7.11 
1.5 
52.1 
94.043 
4.20 
0.776 
ASM 
American Samoa 
Oceania 
0.0983483 
NA 
73.74 
NA 
NA 
NA 
NA 
283.750 
NA 
NA 
NA 
NA 
NA 
NA 
summarise permite calcular estadísticas de síntesis por grupo. El siguiente ejemplo calcula el PIB per cápita por continente, sumando el PIB total de los países de cada continente y dividiéndolo entre su población. Hay que tener cuidado con los países que no tienen dato de PIB: si dejamos su población en el denominador, el PIB per cápita sale más bajo de lo que es, porque repartimos el PIB de unos países entre la población de todos. Por eso el denominador es la población solo de los países con dato de PIB :
owid_country |> # países OWID 
group_by (continent) |> # agrupamos por continente 
summarise ( # PIB per cápita del continente 
Ncountries= dplyr :: n (), 
population.C= sum (population[ ! is.na (gdp_per_capit)]), # población de los países con dato de PIB 
PIB.C= sum (gdp_per_capit * population, na.rm = TRUE ), # PIB total de esos países 
PIB_per_capita.C= PIB.C / population.C 
) |> 
ungroup () |> # deshacemos el agrupamiento 
arrange ( desc (PIB_per_capita.C)) # de mayor a menor 
## # A tibble: 6 × 5
## continent Ncountries population.C PIB.C PIB_per_capita.C
## 
## 1 North America 41 587827944 2.31e13 39286.
## 2 Europe 50 745128205 2.45e13 32814.
## 3 Oceania 24 44144484 1.41e12 31906.
## 4 South America 14 436508310 6.34e12 14529.
## 5 Asia 50 4649367336 5.74e13 12337.
## 6 Africa 58 1407257525 6.48e12 4608. 
Dentro de summarise pueden usarse funciones como min , max , mean , median , sd , first , last , prod o n . Lo fundamental es que cada función produzca un único valor por grupo . first() y last() merecen una precaución aparte: devuelven la primera y la última fila tal como están en la tabla , no la de mayor o menor valor de ninguna columna. Si no se ha ordenado antes por la variable que interesa (por ejemplo el año), last() no da el dato más reciente, da el que ocupe la última posición dentro del grupo, sea el que sea:
medidas2 tibble ( 
pais = c ( "España" , "España" , "España" , "Francia" , "Francia" ), 
año = c ( 2023 , 2021 , 2022 , 2022 , 2021 ), 
pib = c ( 105 , 100 , 102 , 210 , 205 ) 
) 
medidas2 |> # tabla sin ordenar por año 
group_by (pais) |> # un grupo por país 
summarise ( ultimo_pib = last (pib)) # OJO: no es el pib de 2023, es la última fila tal cual llegó 
## # A tibble: 2 × 2
## pais ultimo_pib
## 
## 1 España 102
## 2 Francia 205 
Para que last() dé de verdad el valor del año más reciente hay que ordenar antes por año. Pero arrange() sobre una tabla agrupada, por defecto, ordena toda la tabla ignorando los grupos; con .by_group = TRUE ordena primero por las columnas de agrupamiento y, dentro de cada grupo, por el campo indicado:
medidas2 |> # misma tabla 
group_by (pais) |> # un grupo por país 
arrange (año, .by_group = TRUE ) |> # dentro de cada país, de menor a mayor año 
summarise ( ultimo_pib = last (pib)) # ahora sí: el pib del año más reciente de cada país 
## # A tibble: 2 × 2
## pais ultimo_pib
## 
## 1 España 105
## 2 Francia 210 
lag() sirve para comparar cada fila con la anterior: devuelve, para cada posición, el valor que hay una fila por encima (si la tabla está agrupada, la fila anterior dentro del mismo grupo). Es la forma habitual de calcular variaciones respecto al periodo previo. Con la tabla medidas2 , ya ordenada por año dentro de cada país:
medidas2 |> # misma tabla 
group_by (pais) |> # un grupo por país: el "año anterior" será del mismo país 
arrange (año, .by_group = TRUE ) |> # dentro de cada país, de menor a mayor año 
mutate ( pib_anterior = lag (pib), # pib de la fila anterior del mismo país 
variacion = 100 * (pib - lag (pib)) / lag (pib)) |> # % de variación respecto al año anterior 
ungroup () # deshacemos el agrupamiento 
## # A tibble: 5 × 5
## pais año pib pib_anterior variacion
## 
## 1 España 2021 100 NA NA 
## 2 España 2022 102 100 2 
## 3 España 2023 105 102 2.94
## 4 Francia 2021 205 NA NA 
## 5 Francia 2022 210 205 2.44 
La primera fila de cada país da NA , porque no hay ninguna fila anterior con la que compararla. lag(x, n) admite además un segundo argumento para comparar con n posiciones atrás en vez de con la inmediatamente anterior (por ejemplo lag(pib, 10) para comparar con el valor de 10 años antes).
lag() no mira las fechas, mira la posición en la tabla lag() no sabe qué es una fecha: simplemente devuelve el valor de la fila de encima (dentro del mismo grupo, si hay agrupamiento). Para que ese valor “de la fila de encima” sea realmente el del periodo anterior tienen que cumplirse dos condiciones:
1. Dentro de cada grupo, las filas deben estar ordenadas de menor a mayor fecha en la tabla. Basta con arrange(fecha) : al ordenar toda la tabla por fecha, cualquier subconjunto de filas —en particular las de un mismo grupo— queda también ordenado por fecha, así que .by_group = TRUE no es necesario para que lag() calcule bien (solo cambia el orden físico de las filas de salida, agrupándolas en bloques contiguos, útil para leer la tabla pero irrelevante para el cálculo). Lo que sí rompe el cálculo es no ordenar en absoluto: entonces lag() compara con la fila que ocupe esa posición, no con el periodo anterior en el tiempo.
1. No debe haber periodos intermedios ausentes . Si a un dato de 2023 le falta el de 2022 y la serie salta directamente a 2021, lag() seguirá devolviendo el valor de la fila de encima —el de 2021— como si fuera el del año inmediatamente anterior, sin ningún aviso de que en realidad falta un año por medio.
distinct() 
distinct() elimina filas duplicadas de una tabla. Sin argumentos compara la fila completa; volveremos a este uso en la sección de calidad de los datos para eliminar registros repetidos por error. Pero su uso más habitual es otro: pasarle una o varias columnas para quedarse con las combinaciones únicas de esos valores, descartando el resto:
owid_country |> 
distinct (continent) # valores distintos de continent 
## # A tibble: 6 × 1
## continent 
## 
## 1 North America
## 2 Asia 
## 3 Africa 
## 4 Europe 
## 5 South America
## 6 Oceania 
distinct(continent) no compara la fila completa: se queda solo con la columna continent y devuelve una fila por cada valor distinto que aparece en ella. Es la forma más directa de responder “¿qué valores toma esta columna?”, una alternativa a unique(owid_country$continent) que además admite varias columnas a la vez — distinct(col1, col2) devuelve una fila por cada combinación distinta de las dos, no una por cada valor de cada una por separado—. Si además de las columnas usadas para comparar se quiere conservar el resto de la tabla, se añade .keep_all = TRUE : se queda con la primera fila de cada combinación, pero con todas sus columnas. Lo vemos con una tabla pequeña, para que se aprecie bien qué fila sobrevive:
medidas tibble ( 
pais = c ( "España" , "España" , "Francia" , "Francia" , "Italia" ), 
año = c ( 2022 , 2023 , 2022 , 2023 , 2022 ), 
region = c ( "Sur" , "Sur" , "Norte" , "Norte" , "Sur" ) 
) 
medidas |> distinct (region) # solo la columna usada para comparar 
## # A tibble: 2 × 1
## region
## 
## 1 Sur 
## 2 Norte 
medidas |> distinct (region, .keep_all = TRUE ) # + el resto, de la PRIMERA fila de cada region 
## # A tibble: 2 × 3
## pais año region
## 
## 1 España 2022 Sur 
## 2 Francia 2022 Norte 
Con .keep_all = TRUE , la fila de “Sur” es la de España en 2022 —la primera que aparece en la tabla—, aunque también existiese una fila de Italia con la misma región: distinct() no decide cuál es “mejor”, simplemente conserva la que encuentra primero. Si el orden importa, conviene ordenar la tabla con arrange() antes de aplicar distinct() . Nótese la diferencia con group_by() |> summarise() : distinct() no calcula nada sobre el grupo, solo elige una fila representativa; summarise() sí agrega los valores de todas las filas del grupo. Y si solo interesa cuántos valores distintos hay, sin listarlos, n_distinct() da directamente ese número: n_distinct(owid_country$continent) equivale a nrow(distinct(owid_country, continent)) pero sin construir la tabla intermedia.
### Combinando datos de varias tablas 
Con frecuencia hay que combinar la información de varias tablas. El tipo de combinación que usaremos en este curso es, principalmente, el “left_join” que mantiene todos los registros de la primera tabla combinándolos con los de la segunda tabla. Como primer ejemplo vamos a combinar dos tablas de la OWID utilizando como campo común iso_code , que es un código de 3 letras que identifica a cada país. Para ello utilizaremos la función left_join de la librería dplyr .
owid_co2 read_csv ( "https://ctim.es/AEDV/data/owid-co2-data.csv" ) # datos de CO2 OWID 
left_join (owid_country,owid_co2, by = "iso_code" ) |> # combinamos por iso_code 
slice ( 1 : 10 ) |> # 41.294 registros: imprimimos los 10 primeros 
knitr :: kable () # tabla 
iso_code 
location 
continent 
population.x 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
country 
year 
population.y 
gdp 
cement_co2 
cement_co2_per_capita 
co2 
co2_growth_abs 
co2_growth_prct 
co2_including_luc 
co2_including_luc_growth_abs 
co2_including_luc_growth_prct 
co2_including_luc_per_capita 
co2_including_luc_per_gdp 
co2_including_luc_per_unit_energy 
co2_per_capita 
co2_per_gdp 
co2_per_unit_energy 
coal_co2 
coal_co2_per_capita 
consumption_co2 
consumption_co2_per_capita 
consumption_co2_per_gdp 
cumulative_cement_co2 
cumulative_co2 
cumulative_co2_including_luc 
cumulative_coal_co2 
cumulative_flaring_co2 
cumulative_gas_co2 
cumulative_luc_co2 
cumulative_oil_co2 
cumulative_other_co2 
energy_per_capita 
energy_per_gdp 
flaring_co2 
flaring_co2_per_capita 
gas_co2 
gas_co2_per_capita 
ghg_excluding_lucf_per_capita 
ghg_per_capita 
land_use_change_co2 
land_use_change_co2_per_capita 
methane 
methane_per_capita 
nitrous_oxide 
nitrous_oxide_per_capita 
oil_co2 
oil_co2_per_capita 
other_co2_per_capita 
other_industry_co2 
primary_energy_consumption 
share_global_cement_co2 
share_global_co2 
share_global_co2_including_luc 
share_global_coal_co2 
share_global_cumulative_cement_co2 
share_global_cumulative_co2 
share_global_cumulative_co2_including_luc 
share_global_cumulative_coal_co2 
share_global_cumulative_flaring_co2 
share_global_cumulative_gas_co2 
share_global_cumulative_luc_co2 
share_global_cumulative_oil_co2 
share_global_cumulative_other_co2 
share_global_flaring_co2 
share_global_gas_co2 
share_global_luc_co2 
share_global_oil_co2 
share_global_other_co2 
share_of_temperature_change_from_ghg 
temperature_change_from_ch4 
temperature_change_from_co2 
temperature_change_from_ghg 
temperature_change_from_n2o 
total_ghg 
total_ghg_excluding_lucf 
trade_co2 
trade_co2_share 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1851 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1852 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1853 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1854 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1855 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1856 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1857 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1858 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1859 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
ABW 
Aruba 
North America 
106459 
41.2 
76.29 
13.085 
7.452 
35973.78 
NA 
NA 
11.62 
NA 
NA 
NA 
NA 
NA 
Aruba 
1860 
3100 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
0 
0 
0 
0 
0 
NA 
NA 
NA 
NA 
La instrucción by = "iso_code" indica que el nombre de la variable común es la misma en ambas tablas y es equivalente a poner join_by(iso_code == iso_code) . Esta segunda forma tiene la ventaja de que podríamos usar un campo común con diferentes nombres en ambas tablas.
Tipos de join 
Además de left_join , existen otros tipos de combinación que conviene conocer. Cada uno conserva registros distintos en función de si aparecen en una tabla, en la otra, o en ambas:
Figure 3.1: Tipos de join y los registros que conservan
En la práctica, left_join es el más utilizado porque conserva todos los registros de la tabla principal y añade información de la segunda tabla cuando existe coincidencia. Cuando no hay coincidencia, los campos de la segunda tabla se rellenan con NA . Existe además anti_join(A, B) que devuelve las filas de A que no tienen correspondencia en B, lo cual es muy útil para detectar registros que faltan en una tabla:
# Ejemplo: encontrar países de owid_country que no están en owid_co2 
anti_join (owid_country, owid_co2, by = "iso_code" ) |> 
knitr :: kable () 
iso_code 
location 
continent 
population 
median_age 
life_expectancy 
aged_65_older 
aged_70_older 
gdp_per_capit 
extreme_poverty 
cardiovasc_death_rat 
diabetes_prevalence 
female_smokers 
male_smokers 
handwashing_facilities 
hospital_beds_per_thousand 
human_development_index 
BLM 
Saint Barthelemy 
North America 
10994 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
CYM 
Cayman Islands 
North America 
68722 
NA 
83.92 
NA 
NA 
49903.03 
NA 
NA 
13.22 
NA 
NA 
NA 
NA 
NA 
GIB 
Gibraltar 
Europe 
32677 
NA 
79.93 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
GUM 
Guam 
Oceania 
171783 
31.4 
80.07 
9.551 
5.493 
NA 
NA 
310.496 
21.52 
NA 
NA 
NA 
NA 
NA 
MCO 
Monaco 
Europe 
36491 
NA 
86.75 
NA 
NA 
NA 
NA 
NA 
5.46 
NA 
NA 
NA 
13.8 
NA 
MNP 
Northern Mariana Islands 
Oceania 
49574 
NA 
76.74 
NA 
NA 
NA 
NA 
194.994 
NA 
NA 
NA 
NA 
NA 
NA 
PCN 
Pitcairn 
Oceania 
47 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
SMR 
San Marino 
Europe 
33690 
NA 
84.97 
NA 
NA 
56861.47 
NA 
NA 
5.64 
NA 
NA 
NA 
3.8 
NA 
TKL 
Tokelau 
Oceania 
1893 
NA 
81.86 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
VAT 
Vatican 
Europe 
808 
NA 
75.12 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
left_join manual usando nombres como campo común 
La función left_join solo funciona cuando el campo común en ambas tablas es idéntico, si el campo común es un string que representa, por ejemplo, el nombre de una región geográfica, puede haber pequeñas diferencias al escribir el nombre en ambas tablas lo que hace que la comparación falle. Lo ideal es que en todas las tablas, cada registro se acompañe
de un código identificativo único y universal. Por ejemplo, el INE utiliza un código identificativo para cada municipio, pero desafortunadamente, este código no acompaña
sistemáticamente a las tablas que resultan de hacer una consulta en el INE o en el ISTAC relacionada con municipios. Y lo que es peor, los nombres de los municipios pueden cambiar ligeramente de una consulta a otra, y por tanto, usar el nombre del municipio como identificador puede causar problemas. Para resolver de forma general este problema realizaremos un procedimiento en 3 pasos:
El emparejamiento manual, en tres pasos 
1. Emparejar los valores distintos. Se buscan las correspondencias entre los valores únicos de la columna de texto que usamos como campo común usando la función aedv_left_join_nearest_string que utiliza la función adist para calcular el string más cercano.
1. Verificar y corregir a mano. Se revisan los emparejamientos dudosos, se consultan alternativas y se corrige lo que esté mal, incluyendo declarar que un texto no tiene correspondencia .
1. Aplicar a las tablas completas. Con las correspondencias ya verificadas, se combinan las dos tablas originales.
La separación no es un capricho: el paso 2 no se puede automatizar , porque la distancia mínima entre strings no garantiza un emparejamiento correcto. Al aislarlo, queda un punto explícito del análisis donde consta qué se ha revisado y qué se ha decidido.
La función aedv_left_join_nearest_string , implementada por nosotros en el fichero utilidades.R , hace un “left join” entre dos vectores de strings u y v , que contienen los posibles nombres que vamos a comparar en las 2 tablas, usando la función adist : a cada texto de u le asigna el texto de v más parecido. Esta función devuelve un tibble con los siguientes campos:
1. pos1 : índices de los registros (filas) de la tabla u 
1. pos2 : índices de los registros en la tabla v que menor distancia tiene con el de la tabla u . Es decir el mejor matching de la fila pos1[k] en la primera tabla se encuentra en la fila pos2[k] de la segunda tabla.
1. value1 : el string de partida, es decir, el texto de u que ocupa la posición pos1 
1. value2 : el string de v que más se parece a value1 (el que ocupa la posición pos2 )
1. dis : la distancia entre los strings value1 y value2 
Esta función tiene como parámetro adicional ignore_case , que por defecto está asignado como ignore_case=FALSE (se distinguen mayúsculas y minúsculas), pero que puede modificarse añadiéndolo en la llamada a la función. Por dentro trabaja en dos pasadas , para reducir errores del emparejamiento automático. En la primera busca, para cada texto de u , el más cercano de todo v , sin restricciones; los que salen con dis 0 (matching perfecto) reservan su texto de v en exclusiva, porque ningún otro texto de u puede tener esa misma respuesta correcta. En la segunda pasada recalcula el mejor candidato SOLO para los textos que no han tenido matching perfecto (los que de todas formas hay que revisar a mano), buscando esta vez únicamente entre los textos de v que ningún otro texto se ha quedado ya de forma perfecta. Sin esta segunda pasada, un texto sin correspondencia real (una fila agregada, un total) podía aparecer “emparejado” con el texto de v que en realidad es la respuesta correcta de otro texto distinto, lo cual confunde la revisión manual del paso 2. Vamos a presentar un caso completo de emparejamiento usando este método. En concreto vamos a añadir a la tabla istac_poblacion el código INE que leemos de la tabla:
uclm_mun read.xlsx ( "https://ctim.es/AEDV/data/uclm-list-mun-2012.xlsx" , sheet= 1 ) |> # municipios con código INE 
as_tibble () |> filter (CA == "05" ) # solo Canarias 
uclm_mun |> 
glimpse () # estructura de la tabla 
## Rows: 88
## Columns: 11
## $ codine "35001", "35002", "35003", "35004", "35005", "35006",…
## $ Municipio "Agaete", "Agüimes", "Antigua", "Arrecife", "Artenara…
## $ Superficie 45.50, 79.28, 250.57, 22.72, 66.70, 33.01, 103.64, 15…
## $ Capitalidad "Agaete", "Agüimes", "Antigua", "Arrecife", "Artenara…
## $ Año NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, NA, N…
## $ CA "05", "05", "05", "05", "05", "05", "05", "05", "05",…
## $ Autonomía "Canarias", "Canarias", "Canarias", "Canarias", "Cana…
## $ CP "35", "35", "35", "35", "35", "35", "35", "35", "35",…
## $ Provincia "Palmas (Las)", "Palmas (Las)", "Palmas (Las)", "Palm…
## $ CPJ "3504", "3508", "3503", "3501", "3507", "3507", "3503…
## $ Partido_Judicial "Santa María de Guía de Gran Canaria", "Santa Lucía d… 
Antes de empezar conviene ver con qué contamos. De las once columnas de uclm_mun y las cinco de istac_poblacion solo nos interesan, de momento, las que contienen el nombre del municipio: son el campo común por el que hay que emparejar, y el problema es que están escritas de forma distinta en cada tabla. El resto de columnas (representadas por ... en el esquema) viajarán solas una vez resuelto el emparejamiento:
Figure 3.2: Las dos tablas que hay que combinar y su campo común
Obsérvese que en istac_poblacion el mismo municipio aparece repetido ( Arrecife sale una vez por cada uno de los 22 años de la serie), mientras que en uclm_mun cada municipio ocupa una sola fila. La correspondencia, sin embargo, se establece entre nombres , no entre filas: lo que hay que decidir es a qué municipio de uclm_mun corresponde cada nombre distinto, y esa decisión es la misma se repita el nombre una vez o veintidós. Por eso el paso siguiente trabaja con los valores únicos . Paso 1: emparejar los valores distintos. En la tabla uclm_mun cada municipio ya aparece en una sola fila. En la tabla istac_poblacion vamos a extraer los valores únicos de los municipios (además lo pasamos a tipo character para que la comparación funcione bien)
unicos istac_poblacion |> # población ISTAC 
mutate ( Municipios.por.islas= as.character (Municipios.por.islas)) |> # a character 
select (Municipios.por.islas) |> 
distinct () # municipios sin repetir 
unicos 
## # A tibble: 96 × 1
## Municipios.por.islas
## 
## 1 CANARIAS 
## 2 LANZAROTE 
## 3 Arrecife 
## 4 Haría 
## 5 San Bartolomé 
## 6 Teguise 
## 7 Tías 
## 8 Tinajo 
## 9 Yaiza 
## 10 FUERTEVENTURA 
## # ℹ 86 more rows 
Ahora lo combinamos con uclm_mun . El esquema siguiente resume la operación completa: entran los 96 valores únicos por un lado y los 88 municipios por otro, y sale una tabla res con una fila por valor único, en la que value1 es el texto de partida, value2 el mejor candidato encontrado y dis lo lejos que está uno de otro. Los colores recuerdan de qué tabla procede cada columna:
Figure 3.3: Paso 1: de los valores únicos a la tabla de correspondencias res
Las cinco filas de res del esquema ya adelantan que el resultado no es homogéneo: Arrecife y Haría coinciden literalmente ( dis 0), Oliva (La) y Oliva, La son el mismo municipio escrito de otra forma, San Miguel se ha emparejado con un municipio que no tiene nada que ver, y CANARIAS ni siquiera es un municipio. En código:
res aedv_left_join_nearest_string (unicos, uclm_mun |> select (Municipio)) # emparejamos por string más cercano 
dudosos res |> # nos quedamos con los que hay que revisar 
filter (dis > 0 ) |> # solo los que no coinciden literalmente 
arrange ( desc (dis)) # de mayor a menor distancia 
nrow (dudosos) # cuántos hay que mirar a mano 
## [1] 32 
De los 96 valores únicos, 64 coinciden literalmente con un municipio y se dan por buenos sin más. Quedan estos 32, que son los que hay que revisar uno a uno. La tabla siguiente los muestra todos , coloreados según las tres situaciones que describimos justo debajo. Conviene subrayar que ese color no lo ha calculado R : es el resultado de la revisión manual del paso 2, que aquí se adelanta para que se vea de un vistazo cómo se reparten los casos y por qué la distancia, por sí sola, no permite decidir:
#ldjxsphhjh table {
font-family: system-ui, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif, 'Apple Color Emoji', 'Segoe UI Emoji', 'Segoe UI Symbol', 'Noto Color Emoji';
-webkit-font-smoothing: antialiased;
-moz-osx-font-smoothing: grayscale;
}
#ldjxsphhjh thead, #ldjxsphhjh tbody, #ldjxsphhjh tfoot, #ldjxsphhjh tr, #ldjxsphhjh td, #ldjxsphhjh th {
border-style: none;
}
#ldjxsphhjh p {
margin: 0;
padding: 0;
}
#ldjxsphhjh .gt_table {
display: table;
border-collapse: collapse;
line-height: normal;
margin-left: auto;
margin-right: auto;
color: #333333;
font-size: 12px;
font-weight: normal;
font-style: normal;
background-color: #FFFFFF;
width: auto;
border-top-style: solid;
border-top-width: 2px;
border-top-color: #A8A8A8;
border-right-style: none;
border-right-width: 2px;
border-right-color: #D3D3D3;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #A8A8A8;
border-left-style: none;
border-left-width: 2px;
border-left-color: #D3D3D3;
}
#ldjxsphhjh .gt_caption {
padding-top: 4px;
padding-bottom: 4px;
}
#ldjxsphhjh .gt_title {
color: #333333;
font-size: 125%;
font-weight: initial;
padding-top: 4px;
padding-bottom: 4px;
padding-left: 5px;
padding-right: 5px;
border-bottom-color: #FFFFFF;
border-bottom-width: 0;
}
#ldjxsphhjh .gt_subtitle {
color: #333333;
font-size: 85%;
font-weight: initial;
padding-top: 3px;
padding-bottom: 5px;
padding-left: 5px;
padding-right: 5px;
border-top-color: #FFFFFF;
border-top-width: 0;
}
#ldjxsphhjh .gt_heading {
background-color: #FFFFFF;
text-align: center;
border-bottom-color: #FFFFFF;
border-left-style: none;
border-left-width: 1px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 1px;
border-right-color: #D3D3D3;
}
#ldjxsphhjh .gt_bottom_border {
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
}
#ldjxsphhjh .gt_col_headings {
border-top-style: solid;
border-top-width: 2px;
border-top-color: #D3D3D3;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
border-left-style: none;
border-left-width: 1px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 1px;
border-right-color: #D3D3D3;
}
#ldjxsphhjh .gt_col_heading {
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: normal;
text-transform: inherit;
border-left-style: none;
border-left-width: 1px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 1px;
border-right-color: #D3D3D3;
vertical-align: bottom;
padding-top: 5px;
padding-bottom: 6px;
padding-left: 5px;
padding-right: 5px;
overflow-x: hidden;
}
#ldjxsphhjh .gt_column_spanner_outer {
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: normal;
text-transform: inherit;
padding-top: 0;
padding-bottom: 0;
padding-left: 4px;
padding-right: 4px;
}
#ldjxsphhjh .gt_column_spanner_outer:first-child {
padding-left: 0;
}
#ldjxsphhjh .gt_column_spanner_outer:last-child {
padding-right: 0;
}
#ldjxsphhjh .gt_column_spanner {
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
vertical-align: bottom;
padding-top: 5px;
padding-bottom: 5px;
overflow-x: hidden;
display: inline-block;
width: 100%;
}
#ldjxsphhjh .gt_spanner_row {
border-bottom-style: hidden;
}
#ldjxsphhjh .gt_group_heading {
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: initial;
text-transform: inherit;
border-top-style: solid;
border-top-width: 2px;
border-top-color: #D3D3D3;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
border-left-style: none;
border-left-width: 1px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 1px;
border-right-color: #D3D3D3;
vertical-align: middle;
text-align: left;
}
#ldjxsphhjh .gt_empty_group_heading {
padding: 0.5px;
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: initial;
border-top-style: solid;
border-top-width: 2px;
border-top-color: #D3D3D3;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
vertical-align: middle;
}
#ldjxsphhjh .gt_from_md > :first-child {
margin-top: 0;
}
#ldjxsphhjh .gt_from_md > :last-child {
margin-bottom: 0;
}
#ldjxsphhjh .gt_row {
padding-top: 3px;
padding-bottom: 3px;
padding-left: 5px;
padding-right: 5px;
margin: 10px;
border-top-style: solid;
border-top-width: 1px;
border-top-color: #D3D3D3;
border-left-style: none;
border-left-width: 1px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 1px;
border-right-color: #D3D3D3;
vertical-align: middle;
overflow-x: hidden;
}
#ldjxsphhjh .gt_stub {
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: initial;
text-transform: inherit;
border-right-style: solid;
border-right-width: 2px;
border-right-color: #D3D3D3;
padding-left: 5px;
padding-right: 5px;
}
#ldjxsphhjh .gt_stub_row_group {
color: #333333;
background-color: #FFFFFF;
font-size: 100%;
font-weight: initial;
text-transform: inherit;
border-right-style: solid;
border-right-width: 2px;
border-right-color: #D3D3D3;
padding-left: 5px;
padding-right: 5px;
vertical-align: top;
}
#ldjxsphhjh .gt_row_group_first td {
border-top-width: 2px;
}
#ldjxsphhjh .gt_row_group_first th {
border-top-width: 2px;
}
#ldjxsphhjh .gt_summary_row {
color: #333333;
background-color: #FFFFFF;
text-transform: inherit;
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
}
#ldjxsphhjh .gt_first_summary_row {
border-top-style: solid;
border-top-color: #D3D3D3;
}
#ldjxsphhjh .gt_first_summary_row.thick {
border-top-width: 2px;
}
#ldjxsphhjh .gt_last_summary_row {
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
}
#ldjxsphhjh .gt_grand_summary_row {
color: #333333;
background-color: #FFFFFF;
text-transform: inherit;
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
}
#ldjxsphhjh .gt_first_grand_summary_row {
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
border-top-style: double;
border-top-width: 6px;
border-top-color: #D3D3D3;
}
#ldjxsphhjh .gt_last_grand_summary_row_top {
padding-top: 8px;
padding-bottom: 8px;
padding-left: 5px;
padding-right: 5px;
border-bottom-style: double;
border-bottom-width: 6px;
border-bottom-color: #D3D3D3;
}
#ldjxsphhjh .gt_striped {
background-color: rgba(128, 128, 128, 0.05);
}
#ldjxsphhjh .gt_table_body {
border-top-style: solid;
border-top-width: 2px;
border-top-color: #D3D3D3;
border-bottom-style: solid;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
}
#ldjxsphhjh .gt_footnotes {
color: #333333;
background-color: #FFFFFF;
border-bottom-style: none;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
border-left-style: none;
border-left-width: 2px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 2px;
border-right-color: #D3D3D3;
}
#ldjxsphhjh .gt_footnote {
margin: 0px;
font-size: 90%;
padding-top: 4px;
padding-bottom: 4px;
padding-left: 5px;
padding-right: 5px;
}
#ldjxsphhjh .gt_sourcenotes {
color: #333333;
background-color: #FFFFFF;
border-bottom-style: none;
border-bottom-width: 2px;
border-bottom-color: #D3D3D3;
border-left-style: none;
border-left-width: 2px;
border-left-color: #D3D3D3;
border-right-style: none;
border-right-width: 2px;
border-right-color: #D3D3D3;
}
#ldjxsphhjh .gt_sourcenote {
font-size: 90%;
padding-top: 4px;
padding-bottom: 4px;
padding-left: 5px;
padding-right: 5px;
}
#ldjxsphhjh .gt_left {
text-align: left;
}
#ldjxsphhjh .gt_center {
text-align: center;
}
#ldjxsphhjh .gt_right {
text-align: right;
font-variant-numeric: tabular-nums;
}
#ldjxsphhjh .gt_font_normal {
font-weight: normal;
}
#ldjxsphhjh .gt_font_bold {
font-weight: bold;
}
#ldjxsphhjh .gt_font_italic {
font-style: italic;
}
#ldjxsphhjh .gt_super {
font-size: 65%;
}
#ldjxsphhjh .gt_footnote_marks {
font-size: 75%;
vertical-align: 0.4em;
position: initial;
}
#ldjxsphhjh .gt_asterisk {
font-size: 100%;
vertical-align: 0;
}
#ldjxsphhjh .gt_indent_1 {
text-indent: 5px;
}
#ldjxsphhjh .gt_indent_2 {
text-indent: 10px;
}
#ldjxsphhjh .gt_indent_3 {
text-indent: 15px;
}
#ldjxsphhjh .gt_indent_4 {
text-indent: 20px;
}
#ldjxsphhjh .gt_indent_5 {
text-indent: 25px;
}
#ldjxsphhjh .katex-display {
display: inline-flex !important;
margin-bottom: 0.75em !important;
}
#ldjxsphhjh div.Reactable > div.rt-table > div.rt-thead > div.rt-tr.rt-tr-group-header > div.rt-th-group:after {
height: 0px !important;
}
value1 (istac_poblacion) 
value2 (uclm_mun) 
dis 
veredicto de la revisión manual 
FUERTEVENTURA 
Paso, El 
12 
no es un municipio: hay que anularlo 
GRAN CANARIA 
Guancha, La 
11 
no es un municipio: hay que anularlo 
LANZAROTE 
Oliva, La 
9 
no es un municipio: hay que anularlo 
EL HIERRO 
Oliva, La 
9 
no es un municipio: hay que anularlo 
CANARIAS 
Güímar 
8 
no es un municipio: hay que anularlo 
Santa Lucía 
Oliva, La 
8 
incorrecto: hay que corregirlo a mano 
TENERIFE 
Güímar 
8 
no es un municipio: hay que anularlo 
Laguna (La) 
Oliva, La 
8 
incorrecto: hay que corregirlo a mano 
LA GOMERA 
Güímar 
8 
no es un municipio: hay que anularlo 
LA PALMA 
Güímar 
8 
no es un municipio: hay que anularlo 
San Miguel 
Sauzal, El 
7 
incorrecto: hay que corregirlo a mano 
Oliva (La) 
Oliva, La 
3 
correcto: mismo municipio, otra grafía 
Palmas de Gran Canaria (Las) 
Palmas de Gran Canaria, Las 
3 
correcto: mismo municipio, otra grafía 
Aldea de San Nicolás (La) 
Aldea de San Nicolás, La 
3 
correcto: mismo municipio, otra grafía 
Guancha (La) 
Guancha, La 
3 
correcto: mismo municipio, otra grafía 
Matanza de Acentejo (La) 
Matanza de Acentejo, La 
3 
correcto: mismo municipio, otra grafía 
Orotava (La) 
Orotava, La 
3 
correcto: mismo municipio, otra grafía 
Realejos (Los) 
Realejos, Los 
3 
correcto: mismo municipio, otra grafía 
Rosario (El) 
Rosario, El 
3 
correcto: mismo municipio, otra grafía 
Sauzal (El) 
Sauzal, El 
3 
correcto: mismo municipio, otra grafía 
Silos (Los) 
Silos, Los 
3 
correcto: mismo municipio, otra grafía 
Tanque (El) 
Tanque, El 
3 
correcto: mismo municipio, otra grafía 
Victoria de Acentejo (La) 
Victoria de Acentejo, La 
3 
correcto: mismo municipio, otra grafía 
Llanos de Aridane (Los) 
Llanos de Aridane, Los 
3 
correcto: mismo municipio, otra grafía 
Paso (El) 
Paso, El 
3 
correcto: mismo municipio, otra grafía 
Pinar de El Hierro (El) 
Pinar de El Hierro, El 
3 
correcto: mismo municipio, otra grafía 
Güimar 
Güímar 
1 
correcto: mismo municipio, otra grafía 
Icod de Los Vinos 
Icod de los Vinos 
1 
correcto: mismo municipio, otra grafía 
Puerto de La Cruz 
Puerto de la Cruz 
1 
correcto: mismo municipio, otra grafía 
San Juan de La Rambla 
San Juan de la Rambla 
1 
correcto: mismo municipio, otra grafía 
San Sebastián de La Gomera 
San Sebastián de la Gomera 
1 
correcto: mismo municipio, otra grafía 
Santa Cruz de La Palma 
Santa Cruz de la Palma 
1 
correcto: mismo municipio, otra grafía 
El reparto es revelador: 21 de los 32 son correctos pese a no coincidir letra a letra, 8 son filas agregadas que no deberían emparejarse con nada, y solo 3 son emparejamientos equivocados que hay que rehacer. Y sobre todo, las tres categorías están mezcladas en todo el rango de distancias : arriba del todo, con las distancias más altas, hay agregados; pero el fallo de Santa Lucía tiene dis 8 y el de Güimar —que es correcto— tiene dis 1. No hay ningún umbral de dis que separe los aciertos de los fallos, y esa es exactamente la razón por la que el paso 2 no se puede automatizar. Paso 2: verificar y corregir. La tabla anterior mezcla tres situaciones muy distintas, y distinguirlas es justo el trabajo que no puede hacer el ordenador:
Cómo verificar los emparejamientos Hay que inspeccionar res ordenada por distancia y comparar, fila a fila, value1 (el texto de la primera tabla) y value2 (el más parecido encontrado en la segunda):
1. Una distancia alta no siempre indica error : “Guancha (La)” frente a “Guancha, La” es el mismo municipio escrito de otra forma. El emparejamiento es correcto, y lo mismo ocurre con todos los que llevan el artículo entre paréntesis.
1. Una distancia baja no garantiza acierto : “San Miguel” se empareja con “Sauzal, El” , que no tiene nada que ver; y “Laguna (La)” acaba en “Oliva, La” .
1. Y hay textos que no tienen correspondencia posible : CANARIAS o TENERIFE son filas agregadas (el total de la comunidad y el de cada isla), no municipios. Aun así reciben un emparejamiento, porque la función siempre devuelve el más parecido: si no se detectan, el total de Canarias acabaría contando como un municipio más.
Antes de consultar alternativas conviene reducir el campo de búsqueda. Un municipio que ya tiene un matching perfecto ( dis 0) con otro texto no puede ser también la respuesta correcta de este: ofrecerlo como candidato solo puede confundir la revisión. Construimos el vector restante , quitando de uclm_mun$Municipio los que ya están usados:
restante setdiff (uclm_mun $ Municipio, res $ value2[res $ dis == 0 ]) # fuera los 64 ya usados 
length (restante) # de los 88 municipios originales 
## [1] 24 
Para decidir qué hacer con un emparejamiento sospechoso, aedv_candidatos muestra los valores del vector restante más parecidos con dos medidas, porque cada una falla en casos distintos: la distancia de edición ( dis ) y el parecido entre los conjuntos de palabras ( similitud , de 0 a 100), que ignora el orden y las palabras sobrantes:
aedv_candidatos ( "San Miguel" , restante, n = 4 ) # 4 candidatos más parecidos, ya sin los usados 
## # A tibble: 4 × 4
## pos candidato dis similitud
## 
## 1 17 San Miguel de Abona 9 100 
## 2 20 Sauzal, El 7 52.6
## 3 22 Tanque, El 7 52.6
## 4 15 Rosario, El 9 50 
El caso correcto, San Miguel de Abona , obtiene una similitud de 100 frente al 52,6 del siguiente: la decisión es inequívoca. Y se ve por qué había fallado el automático: por distancia de edición está más lejos ( dis 9) que la incorrecta Sauzal, El ( dis 7), porque " de Abona" son nueve caracteres de diferencia. La distancia de edición penaliza mucho las diferencias de longitud. Veamos ahora un texto que no tiene correspondencia:
aedv_candidatos ( "CANARIAS" , restante, n = 4 ) # ningún candidato destaca 
## # A tibble: 4 × 4
## pos candidato dis similitud
## 
## 1 2 Palmas de Gran Canaria, Las 26 47.1
## 2 5 Guancha, La 11 44.4
## 3 16 San Juan de la Rambla 20 41.4
## 4 4 Santa Lucía de Tirajana 23 38.7 
Aquí ningún candidato llega ni de lejos a 100 (el máximo es 47,1): no hay un nombre que contenga las mismas palabras, solo parecidos sueltos de letras. Esa es la señal de que no hay correspondencia. Los dos casos anteriores resumen todo el paso 2, y conviene verlos juntos porque llevan a decisiones opuestas partiendo de filas que en res tenían una distancia de edición parecida ( San Miguel dis 7, CANARIAS dis 8). Lo que las separa no es dis , sino si en la lista de candidatos hay alguno que destaque sobre el resto:
Figure 3.4: De la fila dudosa a la decisión: los dos desenlaces posibles
Este proceso lo tenemos que hacer manualmente para cada caso dudoso. Finalmente, con esa información corregimos res , usando NA para declarar que un texto no tiene correspondencia :
# nombres que no tienen correspondencia en la otra tabla 
agregados c ( "CANARIAS" , "LANZAROTE" , "FUERTEVENTURA" , "GRAN CANARIA" , 
"TENERIFE" , "LA GOMERA" , "LA PALMA" , "EL HIERRO" ) 
# actualizamos el campo value2 de res con las correspondencias correctas 
res res |> 
mutate ( value2 = case_when ( 
value1 == "Laguna (La)" ~ "San Cristóbal de La Laguna" , # corregir 
value1 == "San Miguel" ~ "San Miguel de Abona" , # corregir 
value1 == "Santa Lucía" ~ "Santa Lucía de Tirajana" , # corregir 
value1 %in% agregados ~ NA_character_ , # anular 
.default = value2)) 
paste ( "emparejamientos anulados:" , sum ( is.na (res $ value2))) 
## [1] "emparejamientos anulados: 8" 
Paso 3: aplicar a las tablas completas. La función aedv_left_join_completo recibe las dos tablas originales y la tabla de correspondencias ya verificada, y devuelve la combinación:
poblacion_ine aedv_left_join_completo ( # aplicamos las correspondencias verificadas 
istac_poblacion, uclm_mun, res, 
izq_on = "Municipios.por.islas" , der_on = "Municipio" ) 
paste0 ( "filas antes: " , nrow (istac_poblacion), " | después: " , nrow (poblacion_ine), # comprobamos el nº de filas 
" | sin código (agregados): " , sum ( is.na (poblacion_ine $ codine))) 
## [1] "filas antes: 2112 | después: 2112 | sin código (agregados): 176" 
poblacion_ine |> 
head () |> 
knitr :: kable () # tabla 
Sexos 
Años 
Edades.año.a.año 
Municipios.por.islas 
value 
codine 
Superficie 
Capitalidad 
Año 
CA 
Autonomía 
CP 
Provincia 
CPJ 
Partido_Judicial 
AMBOS SEXOS 
2021 
TOTAL 
CANARIAS 
2172944 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
AMBOS SEXOS 
2020 
TOTAL 
CANARIAS 
2175952 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
AMBOS SEXOS 
2019 
TOTAL 
CANARIAS 
2153389 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
AMBOS SEXOS 
2018 
TOTAL 
CANARIAS 
2127685 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
AMBOS SEXOS 
2017 
TOTAL 
CANARIAS 
2108121 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
AMBOS SEXOS 
2016 
TOTAL 
CANARIAS 
2101924 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
NA 
El número de filas no cambia : es una combinación por la izquierda, así que las filas cuyo emparejamiento se anuló se conservan, con las columnas de la otra tabla a NA . Eso permite localizarlas y decidir qué hacer con ellas.
Por qué el nombre nunca es un buen identificador Además de las diferencias de escritura, los nombres tienen un problema que ninguna técnica de comparación puede resolver: dos municipios distintos pueden llamarse igual. En el fichero de municipios de toda España:
uclm_todos read.xlsx ( "https://ctim.es/AEDV/data/uclm-list-mun-2012.xlsx" , sheet = 1 ) |> # todos los municipios de España 
as_tibble () 
uclm_todos |> 
filter (Municipio %in% Municipio[ duplicated (Municipio)]) |> # solo nombres repetidos 
arrange (Municipio) |> # agrupados visualmente 
select (codine, Municipio, Autonomía) |> # columnas de interés 
print ( n = 6 ) # 6 primeras filas 
## # A tibble: 38 × 3
## codine Municipio Autonomía 
## 
## 1 10023 Arroyomolinos Extremadura 
## 2 28015 Arroyomolinos Madrid (Comunidad de)
## 3 12033 Cabanes Comunidad Valenciana 
## 4 17030 Cabanes Cataluña 
## 5 21018 Campillo, El Andalucía 
## 6 47031 Campillo, El Castilla y León 
## # ℹ 32 more rows 
Arroyomolinos existe en dos comunidades distintas, con códigos distintos. Ante el texto "Arroyomolinos" no hay forma de saber a cuál se refiere: cualquier emparejamiento por nombre asignará el mismo código a los dos, sin dejar ningún rastro del error. Por eso aedv_left_join_completo avisa en lugar de combinar en silencio: si le pasamos la tabla de toda España en vez de la de Canarias, se detiene señalando Fuencaliente , Moya y Valsequillo , tres municipios canarios que tienen homónimo en la península. En este caso, para evitar duplicidades podríamos construir un atributo combinado municipio/comunidad que podríamos usar para hacer las combinaciones. La conclusión es la de siempre: emparejar por nombre es el último recurso, y su resultado hay que revisarlo. Cuando existe un código oficial, se usa el código.
### Formato largo, formato ancho y tidy data 
La misma información se puede organizar de muy diversas formas. Por ejemplo, la información de los datos de población (en millones) de España, Francia y Alemania en los años 1985, 2000 y 2015 se puede organizar de las siguientes formas:
data tibble ( # un país por columna: formato ancho 
año = c ( 1985 , 2000 , 2015 ), 
España = c ( 38.734 , 40.75 , 46.122 ), 
Francia= c ( 55.38 , 59.387 , 64.395 ), 
Alemania= c ( 77.57 , 81.896 , 80.689 )) 
data |> 
knitr :: kable ( caption = "Tabla de datos en formato convencional o ancho" ) 
Table 3.2: Tabla de datos en formato convencional o ancho 
año 
España 
Francia 
Alemania 
1985 
38.734 
55.380 
77.570 
2000 
40.750 
59.387 
81.896 
2015 
46.122 
64.395 
80.689 
data |> 
pivot_longer ( c ( ` España ` , ` Francia ` , ` Alemania ` ), names_to = "country" , values_to = "population" ) |> # a formato largo 
knitr :: kable ( caption = "Tabla de datos en formato largo (en este caso, además, tidy)" ) 
Table 3.3: Tabla de datos en formato largo (en este caso, además, tidy) 
año 
country 
population 
1985 
España 
38.734 
1985 
Francia 
55.380 
1985 
Alemania 
77.570 
2000 
España 
40.750 
2000 
Francia 
59.387 
2000 
Alemania 
81.896 
2015 
España 
46.122 
2015 
Francia 
64.395 
2015 
Alemania 
80.689 
La primera forma, que llamamos convencional o formato ancho , es la forma en la que estamos acostumbrados a visualizar las tablas de datos. En este caso, los países se ponen por columnas, las fechas por filas y cada celda representa el valor de población asociado a la combinación. En la segunda forma, lo que hacemos es poner como columnas las variables categóricas y el valor observado, y en cada fila almacenamos una sola observación (población) acompañada de las variables categóricas que la identifican. Esta es la forma habitual en la que suministran los datos las grandes organizaciones como el INE o Eurostat porque permite almacenar fácilmente tablas multidimensionales donde se pueden usar muchas variables categóricas. Por ejemplo si quisiéramos añadir información sobre sexo y edad a la información que ya tenemos, en este formato solo tengo que añadir dos columnas adicionales (sexo y edad) a la tabla existente y rellenarlas con los valores que correspondan. Esta segunda forma se denomina formato largo y podemos obtenerla a partir de la primera forma usando la función pivot_longer que convierte automáticamente el primer tibble en uno largo eliminando columnas y añadiendo filas. En este ejemplo, además, la forma larga es la forma ordenada o tidy de los datos, un concepto que precisamos a continuación.
Esquema visual de pivot_longer y pivot_wider 
Las funciones pivot_longer y pivot_wider son transformaciones inversas entre sí. El siguiente esquema ilustra cómo operan:
Figure 3.5: Esquema visual de pivot_longer y pivot_wider
En resumen: pivot_longer toma columnas y las convierte en filas (la tabla se hace más “larga” y más “estrecha”), mientras que pivot_wider toma valores de una columna y los convierte en columnas nuevas (la tabla se hace más “ancha” y más “corta”). Siguiendo la definición de Wickham en R for Data Science , diremos que una tabla está organizada de forma ordenada o tidy si se cumple lo siguiente:
1. Cada variable es una columna. Las instancias de una misma variable no pueden estar repartidas en columnas distintas. Por ejemplo, en una tabla de datos de países, cada país no puede ser una columna distinta de la tabla: debe haber una única columna (por ejemplo country ) y los nombres de los países deben ser elementos de esa columna.
1. Cada observación es una fila. Una observación es todo lo que se mide sobre una misma unidad (por ejemplo, un país en un año), acompañado de las variables categóricas que la identifican. Si sobre esa unidad se miden varias variables (población y PIB, por ejemplo), cada una va en su propia columna dentro de la misma fila. Ojo con el vocabulario: en esta definición de Wickham, «observación» es la unidad sobre la que se mide (con todas sus variables); en el resto del curso llamamos observación a cada dato medido, como el valor de población de cada fila de la tabla larga anterior.
1. Cada celda contiene un único valor. 
«Tidy» no es lo mismo que «formato largo» Largo y ancho describen la forma de la tabla; tidy describe si sus columnas son variables y sus filas observaciones. A menudo coinciden, como en el ejemplo de los países, pero no siempre. Una tabla con una fila por país y año y dos columnas, population y gdp , es más ancha que una que apilase las dos en una única columna valor , y sin embargo es tidy : población y PIB son dos variables distintas medidas sobre la misma observación. Al revés, una tabla larga con una columna indicador que mezcla la renta media y la tasa de paro, y una columna valor con los dos, no es tidy : en la columna valor conviven dos variables distintas, con unidades distintas.
Además, si se van a combinar varias tablas, conviene que compartan una columna identificadora común que permita combinarlas sin errores, como se ha visto al combinar tablas y se verá de nuevo en la sección siguiente, con una tabla auxiliar pivote. Una ventaja importante de los “tidy data” es que hay muchos procesos y funciones diseñados para trabajar con esta organización de la información. En particular, muchos procesos de visualización de datos requieren “tidy data”. Es importante resaltar que el formato largo usa más memoria que el ancho al almacenar la misma información debido a la repetición de los posibles valores de las variables categóricas. En ocasiones es interesante hacer la operación contraria a pivot_longer que es pivot_wider que organiza la tabla añadiendo columnas y quitando filas. Esto permite separar los campos y manejarlos individualmente :
data |> 
pivot_longer ( c ( ` España ` , ` Francia ` , ` Alemania ` ), names_to = "country" , values_to = "population" ) |> # a largo 
pivot_wider ( names_from = country, values_from = population) # y de vuelta a ancho 
## # A tibble: 3 × 4
## año España Francia Alemania
## 
## 1 1985 38.7 55.4 77.6
## 2 2000 40.8 59.4 81.9
## 3 2015 46.1 64.4 80.7 
Observamos que hacer un pivot_longer y a continuación un pivot_wider nos lleva a la tabla original. Estas operaciones nos permiten manejar la misma tabla en el formato que nos interese en cada momento. Respecto a la organización de las bases de datos públicas que usamos en este curso, la OWID suele utilizar una fila por país y año con una columna por indicador (población, PIB, emisiones…), que es una organización tidy. Las tablas de UN , INE , ISTAC o Eurostat suelen proponer formatos largos (sobre todo si se descargan usando formatos profesionales como el px ), con una columna de valor y una columna por cada variable categórica; si una de esas columnas indica qué se mide (por ejemplo, «Tipo de dato» con valores absolutos y porcentajes), la tabla no es estrictamente tidy hasta que se separan las medidas en columnas con pivot_wider o se filtra una sola.
### Hacer un join usando una tabla auxiliar pivote 
Las bases de datos de la OWID utilizan un código ISO ( International Organization for Standardization ) de 3 letras para identificar los países.
Sin embargo las bases de datos de la UN utilizan su propia codificación. Para combinar tablas de las dos bases de datos utilizaremos la tabla auxiliar UN_code que contiene las equivalencias entre los diferentes códigos identificativos:
UN_code read.xlsx ( "https://ctim.es/AEDV/data/UN_code.xlsx" , sheet= 1 ) |> # tabla de códigos de país 
as_tibble () 
UN_code |> 
glimpse () # estructura de la tabla 
## Rows: 246
## Columns: 9
## $ ctyCode 533, 4, 24, 660, 8, 20, 784, 32, 51, 16, 10, 260,…
## $ ISO_A2 "AW", "AF", "AO", "AI", "AL", "AD", "AE", "AR", "…
## $ ISO_A3 "ABW", "AFG", "AGO", "AIA", "ALB", "AND", "ARE", …
## $ cty.Name.English "Aruba", "Afghanistan", "Angola", "Anguilla", "Al…
## $ cty.Fullname.English "Aruba", "Afghanistan", "Angola", "Anguilla", "Al…
## $ Cty.Abbreviation "Aruba", "Afghanistan", "Angola", "Anguilla", "Al…
## $ Cty.Comments "NULL", "NULL", "NULL", "NULL", "NULL", "NULL", "…
## $ Start.Valid.Year 1988, 1962, 1962, 1981, 1962, 1962, 1962, 1962, 1…
## $ End.Valid.Year 2061, 2061, 2061, 2061, 2061, 2061, 2061, 2061, 2… 
En esta tabla aparecen 3 códigos para cada país: en el campo ctyCode aparece un código numérico, en el campo ISO_A2 aparece un código de 2 caracteres y en el campo ISO_A3 aparece un código de 3 caracteres. A continuación leemos una tabla de la UN , le cambiamos el nombre a algunos campos de interés, seleccionamos
los campos y hacemos un pivot_wider 
UN_population read_csv ( "https://ctim.es/AEDV/data/UN_population.csv" , skip= 1 ) |> # datos de la UN 
rename ( un_code= ` Region/Country/Area ` , country= ... 2 ) |> # nombres más claros 
select (un_code,country,Year,Series,Value) |> # columnas de interés 
pivot_wider ( names_from = Series, values_from = Value) # una columna por serie 
UN_population |> 
glimpse () # estructura de la tabla 
## Rows: 1,056
## Columns: 11
## $ un_code 1, 1, 1, 1, 2, …
## $ country "Total, all cou…
## $ Year 2010, 2015, 202…
## $ `Population mid-year estimates (millions)` 6985.60, 7426.6…
## $ `Population mid-year estimates for males (millions)` 3514.41, 3737.4…
## $ `Population mid-year estimates for females (millions)` 3471.20, 3689.1…
## $ `Sex ratio (males per 100 females)` 101.2, 101.3, 1…
## $ `Population aged 0 to 14 years old (percentage)` 27.1, 26.4, 25.…
## $ `Population aged 60+ years old (percentage)` 11.1, 12.3, 13.…
## $ `Population density` 53.6, 57.0, 60.…
## $ `Surface area (thousand km2)` NA, 136162, 130… 
Ahora, usando un doble left_join con UN_code como tabla pivote combinamos las tablas y ordenamos un poco sus campos
owid_country |> # países OWID 
select (iso_code : population) |> # columnas de interés 
left_join (UN_code, join_by (iso_code == ISO_A3)) |> # primero: OWID con la tabla pivote 
left_join (UN_population, join_by (ctyCode == un_code)) |> # después: pivote con datos de la UN 
relocate (Year, .after= iso_code) |> # reordenamos columnas 
glimpse () # estructura de la tabla 
## Rows: 882
## Columns: 22
## $ iso_code "ABW", "ABW", "…
## $ Year 2010, 2015, 202…
## $ location "Aruba", "Aruba…
## $ continent "North America"…
## $ population 106459, 106459,…
## $ ctyCode 533, 533, 533, …
## $ ISO_A2 "AW", "AW", "AW…
## $ cty.Name.English "Aruba", "Aruba…
## $ cty.Fullname.English "Aruba", "Aruba…
## $ Cty.Abbreviation "Aruba", "Aruba…
## $ Cty.Comments "NULL", "NULL",…
## $ Start.Valid.Year 1988, 1988, 198…
## $ End.Valid.Year 2061, 2061, 206…
## $ country "Aruba", "Aruba…
## $ `Population mid-year estimates (millions)` 0.10, 0.10, 0.1…
## $ `Population mid-year estimates for males (millions)` 0.05, 0.05, 0.0…
## $ `Population mid-year estimates for females (millions)` 0.05, 0.05, 0.0…
## $ `Sex ratio (males per 100 females)` 91.2, 90.2, 89.…
## $ `Population aged 0 to 14 years old (percentage)` 20.7, 18.8, 17.…
## $ `Population aged 60+ years old (percentage)` 14.7, 18.2, 22.…
## $ `Population density` 557.5, 579.2, 5…
## $ `Surface area (thousand km2)` NA, 0, 0, NA, N… 
## 3.4 Calidad de los datos 
Antes de empezar a analizar o visualizar datos, es fundamental dedicar tiempo a evaluar su calidad. Los problemas de calidad pueden distorsionar completamente las conclusiones de un análisis. Los aspectos más habituales a verificar son los siguientes:
### Valores faltantes ( NA ) 
Los valores faltantes son muy comunes en datos reales. R los representa como NA . Podemos diagnosticar su presencia de varias formas:
# contamos NA por columna 
owid_country |> 
summarise ( across ( everything (), ~ sum ( is.na (.)))) |> # nº de NA de cada columna 
pivot_longer ( everything (), names_to = "variable" , values_to = "n_NA" ) |> # una fila por columna 
filter (n_NA > 0 ) |> # solo las que tienen algún NA 
arrange ( desc (n_NA)) # de más a menos NA 
## # A tibble: 13 × 2
## variable n_NA
## 
## 1 handwashing_facilities 142
## 2 extreme_poverty 113
## 3 male_smokers 93
## 4 female_smokers 91
## 5 hospital_beds_per_thousand 65
## 6 human_development_index 48
## 7 aged_65_older 45
## 8 gdp_per_capit 43
## 9 cardiovasc_death_rat 42
## 10 aged_70_older 39
## 11 median_age 37
## 12 diabetes_prevalence 32
## 13 life_expectancy 4 
Según la situación, disponemos de varias estrategias para manejar los NA :
# Estrategia 1: Eliminar filas con algún NA (pérdida de datos) 
owid_country |> drop_na () |> nrow () 
## [1] 45 
# Estrategia 2: Eliminar filas con NA solo en columnas concretas 
owid_country |> drop_na (life_expectancy, gdp_per_capit) |> nrow () 
## [1] 194 
# Estrategia 3: Reemplazar NA por un valor fijo, solo si el NA significa de verdad ese valor 
devoluciones tibble ( tienda = c ( "A" , "B" , "C" ), 
devoluciones = c ( 3 , NA , 1 )) # la tienda B no registró ninguna devolución 
devoluciones |> 
mutate ( devoluciones = replace_na (devoluciones, 0 )) # aquí NA significa 0 
## # A tibble: 3 × 2
## tienda devoluciones
## 
## 1 A 3
## 2 B 0
## 3 C 1 
# Estrategia 4: Imputar NA con la mediana del grupo (por continente) 
owid_country |> 
group_by (continent) |> # mediana propia por continente 
mutate ( life_expectancy = ifelse ( 
is.na (life_expectancy), 
median (life_expectancy, na.rm = TRUE ), # valor de reemplazo 
life_expectancy 
)) |> 
ungroup () |> 
select (location, continent, life_expectancy) |> head ( 5 ) 
## # A tibble: 5 × 3
## location continent life_expectancy
## 
## 1 Aruba North America 76.3
## 2 Afghanistan Asia 64.8
## 3 Angola Africa 61.2
## 4 Anguilla North America 81.9
## 5 Albania Europe 78.6 
La estrategia 3 solo es válida cuando sabemos que el NA significa de verdad ese valor, como en el ejemplo, donde una tienda sin devoluciones registradas no tuvo ninguna. Aplicada sin pensar es un error grave: en owid_country , handwashing_facilities (porcentaje de la población con instalaciones para lavarse las manos) falta en 47 de los 50 países europeos, incluidos España y Alemania, y no porque no tengan esas instalaciones, sino porque el indicador no se recoge en los países ricos. Ponerle un 0 diría justo lo contrario de la realidad. La elección de la estrategia depende del contexto. Eliminar filas es lo más seguro pero puede reducir mucho el tamaño de los datos. Imputar valores permite conservar registros pero introduce valores artificiales que pueden distorsionar los resultados. Lo importante es documentar siempre qué estrategia se ha aplicado. Otra posible situación de valores faltantes se produce cuando usamos series temporales donde hay fechas intermedias que no aparecen. Es decir, no figuran como NA , directamente no aparecen en la tabla. Como veremos en el tema de series temporales en este caso, como paso previo, se añaden a la tabla registros con las fechas faltantes asignando NA al valor observado.
### Valores duplicados 
Los registros duplicados pueden aparecer al combinar tablas o por errores en la fuente de datos:
ejemplo_dup tibble ( # con dos filas repetidas 
pais = c ( "Spain" , "France" , "Spain" , "Germany" , "France" ), 
valor = c ( 10 , 20 , 10 , 30 , 20 ) 
) 
ejemplo_dup |> filter ( duplicated (ejemplo_dup)) # solo las filas repetidas 
## # A tibble: 2 × 2
## pais valor
## 
## 1 Spain 10
## 2 France 20 
ejemplo_dup |> distinct () # sin duplicados 
## # A tibble: 3 × 2
## pais valor
## 
## 1 Spain 10
## 2 France 20
## 3 Germany 30 
Obsérvese que dentro de filter hemos tenido que repetir ejemplo_dup al llamar a duplicated , porque duplicated necesita la tabla completa y el pipe nativo |> no ofrece una forma de referirse a ella. La función pick() de dplyr lo resuelve: pick(everything()) devuelve, dentro de un verbo de dplyr , la tabla con las columnas indicadas (aquí, todas), sin necesidad de nombrarla:
ejemplo_dup |> filter ( duplicated ( pick ( everything ()))) # mismas filas repetidas, sin repetir el nombre 
## # A tibble: 2 × 2
## pais valor
## 
## 1 Spain 10
## 2 France 20 
### Valores atípicos (outliers) 
Los valores atípicos son observaciones que se alejan significativamente del rango habitual. Un criterio sencillo para detectarlos es el criterio de Tukey que consiste en usar el rango intercuartílico: se consideran atípicos los valores por debajo de \(Q_1 - k \cdot IQR\) o por encima de \(Q_3 + k \cdot IQR\) , donde \(IQR = Q_3 - Q_1\) . El valor de \(k\) se toma en función del contexto y variabilidad esperada, cuanto mayor es \(k\) menos outliers serán detectados. El valor por defecto que habitualmente se usa es \(k=1.5\) . Veamos un ejemplo con el PIB per cápita:
Q1 quantile (owid_country $ gdp_per_capit, 0.25 , na.rm = TRUE ) # percentil 25 
Q3 quantile (owid_country $ gdp_per_capit, 0.75 , na.rm = TRUE ) # percentil 75 
IQR_val Q3 - Q1 # rango intercuartílico 
owid_country |> 
filter ( ! is.na (gdp_per_capit)) |> # sin NA 
filter (gdp_per_capit Q1 - 1.5 * IQR_val | gdp_per_capit > Q3 + 1.5 * IQR_val) |> # criterio de Tukey 
select (location, gdp_per_capit) |> # columnas de interés 
arrange ( desc (gdp_per_capit)) # de mayor a menor 
## # A tibble: 9 × 2
## location gdp_per_capit
## 
## 1 Qatar 116936.
## 2 Macao 104862.
## 3 Luxembourg 94278.
## 4 Singapore 85535.
## 5 Brunei 71809.
## 6 Ireland 67335.
## 7 United Arab Emirates 67293.
## 8 Kuwait 65531.
## 9 Norway 64800. 
Es importante recordar que un valor atípico no siempre es un error; puede ser un dato legítimo que refleja una situación excepcional. Los outliers se deben investigar, no eliminar automáticamente.
### Consistencia de tipos 
Un problema frecuente es que un campo numérico se lea como character porque algún valor contiene texto inesperado (por ejemplo, un guion “-” en lugar de NA , o una nota al pie). Esto se detecta examinando los tipos con glimpse() y se puede resolver con coerción:
# Ejemplo: un vector con un dato problemático 
valores c ( "10.5" , "22.3" , "N/A" , "15.8" ) 
as.numeric (valores) # el "N/A" se convierte en NA con un warning 
## [1] 10.5 22.3 NA 15.8 
Cuando se detecta este problema en una tabla leída de un fichero, la solución habitual es usar mutate con as.numeric para forzar la conversión, sabiendo que los valores no numéricos se convertirán en NA :
tibble ( dato = c ( "10.5" , "22.3" , "N/A" , "15.8" )) |> 
mutate ( dato_numerico = as.numeric (dato)) # "N/A" pasa a NA 
## # A tibble: 4 × 2
## dato dato_numerico
## 
## 1 10.5 10.5
## 2 22.3 22.3
## 3 N/A NA 
## 4 15.8 15.8 
### Diagnóstico rápido: skimr , janitor y naniar 
El enfoque “manual” de las secciones anteriores (contar NA con summarise , examinar tipos con glimpse , etc.) tiene valor didáctico: obliga a entender qué se está comprobando. En los flujos de trabajo profesionales, sin embargo, es habitual apoyarse en herramientas dedicadas que hacen ese diagnóstico en una sola llamada. La función skim() de la librería skimr produce un resumen exploratorio completo de la tabla: número de filas y columnas, tipos, valores faltantes por columna y, para las variables numéricas, media, desviación, cuartiles e incluso un mini-histograma. El resumen tiene una fila por columna de la tabla original , así que solo se lee de un vistazo cuando el número de atributos es relativamente pequeño: sobre las 17 columnas de owid_country el resultado ya no cabría en una pantalla, así que antes seleccionamos las cuatro que nos interesan. Como aun así el resumen tiene muchas columnas propias, imprimimos el chunk dentro de un de clase tabla-scroll para poder recorrerlo con el slider horizontal (ver Imprimir tablas anchas en el capítulo 2):
owid_country |> 
select (continent, life_expectancy, gdp_per_capit, population) |> # columnas de interés 
skim () # resumen exploratorio completo 
Table 3.4: Data summary 
Name 
select(…) 
Number of rows 
237 
Number of columns 
4 
_______________________ 
Column type frequency: 
character 
1 
numeric 
3 
________________________ 
Group variables 
None 
Variable type: character 
skim_variable 
n_missing 
complete_rate 
min 
max 
empty 
n_unique 
whitespace 
continent 
0 
1 
4 
13 
0 
6 
0 
Variable type: numeric 
skim_variable 
n_missing 
complete_rate 
mean 
sd 
p0 
p25 
p50 
p75 
p100 
hist 
life_expectancy 
4 
0.98 
73.73 
7.42 
53.28 
69.59 
75.05 
79.46 
8.675000e+01 
▁▃▅▇▅ 
gdp_per_capit 
43 
0.82 
19241.05 
20460.48 
661.24 
3924.30 
12595.26 
27592.50 
1.169356e+05 
▇▂▁▁▁ 
population 
0 
1.00 
33654010.14 
135951803.01 
47.00 
395762.00 
5489744.00 
22125242.00 
1.425887e+09 
▇▁▁▁▁ 
La función clean_names() de la librería janitor normaliza los nombres de las columnas (elimina espacios, acentos y caracteres problemáticos, y los pasa a minúsculas con guiones bajos). Es la solución directa al problema, que aparecerá varias veces en el curso, de columnas con nombres como Comunidades.y.Ciudades.Autonómas o ...2 :
tibble ( ` Comunidades y Ciudades Autónomas ` = c ( "Canarias" ), # nombres de columna "sucios" 
` PIB per cápita (€) ` = c ( 23500 ), 
` ...2 ` = c ( NA )) |> 
clean_names () # nombres normalizados 
## # A tibble: 1 × 3
## comunidades_y_ciudades_autonomas pib_per_capita x2 
## 
## 1 Canarias 23500 NA 
Finalmente, la función gg_miss_var() de la librería naniar visualiza cuántos valores faltantes tiene cada variable, lo que conecta el diagnóstico de calidad con la visualización que veremos en el próximo capítulo:
owid_country |> 
gg_miss_var () + # nº de NA por variable 
labs ( title = "Valores faltantes por variable en owid_country" ) 
Figure 3.6: Valores faltantes por variable en la tabla owid_country usando naniar 
Método: diagnóstico rápido de una tabla recién cargada 
1. skim(tabla) — visión general: tipos, NA , distribución de cada columna.
1. clean_names(tabla) — si los nombres de columnas traen espacios, acentos o caracteres extraños.
1. gg_miss_var(tabla) — si skim revela muchos NA y se quiere ver su patrón de un vistazo.
1. Con los problemas ya localizados, aplicar las estrategias de las secciones anteriores (imputación, filtrado, coerción de tipos), que siguen siendo decisión del analista.
### Diagnóstico en formato largo 
La tabla owid_country tiene una fila por país y cada columna es una variable distinta, así que skim() y gg_miss_var() funcionan directamente sobre ella. Con una tabla en formato largo , que tiene varias filas por serie, aplicarlas sin más mezclaría todas las series (y todas las fechas) en una sola distribución, y el resumen no significaría nada. Es el caso de owid_co2 , que leímos al combinar tablas: tiene una fila por país y año, con la columna co2 como valor. Para diagnosticarla hay que pivotar antes a formato ancho , de modo que cada país pase a ser una columna:
co2_ancho owid_co2 |> 
filter (country %in% c ( "Spain" , "France" , "Germany" , "Italy" , "Portugal" )) |> # 5 países 
select (year, country, co2) |> # columnas de interés 
pivot_wider ( names_from = country, values_from = co2) |> # un país por columna 
arrange (year) # orden temporal 
skim (co2_ancho) # ahora cada fila del resumen es un país 
Table 3.5: Data summary 
Name 
co2_ancho 
Number of rows 
230 
Number of columns 
6 
_______________________ 
Column type frequency: 
numeric 
6 
________________________ 
Group variables 
None 
Variable type: numeric 
skim_variable 
n_missing 
complete_rate 
mean 
sd 
p0 
p25 
p50 
p75 
p100 
hist 
year 
0 
1.00 
1906.50 
66.54 
1792.00 
1849.25 
1906.50 
1963.75 
2021.00 
▇▇▇▇▇ 
France 
16 
0.93 
182.74 
159.54 
2.05 
41.81 
128.35 
332.58 
538.68 
▇▃▂▃▁ 
Germany 
0 
1.00 
405.61 
381.89 
0.44 
14.16 
337.76 
783.69 
1117.89 
▇▂▂▂▃ 
Italy 
68 
0.70 
154.72 
178.44 
0.03 
12.57 
40.08 
354.15 
502.26 
▇▁▁▂▂ 
Portugal 
78 
0.66 
17.47 
21.42 
0.02 
2.52 
4.84 
28.85 
69.72 
▇▁▁▂▁ 
Spain 
38 
0.83 
78.65 
108.82 
0.00 
3.77 
17.36 
159.38 
370.07 
▇▁▁▁▁ 
Ahora cada fila de la salida de skim() es un país, con su propia media, cuartiles e histograma de emisiones. Otra posibilidad, sin pivotar, es agrupar antes la tabla larga: skim() respeta los grupos de group_by() , de modo que owid_co2 |> filter(...) |> group_by(country) |> skim(co2) da también un resumen por país. Sobre esa misma tabla pivotada, la función vis_miss() de naniar es más útil aquí que gg_miss_var() : al conservar el orden temporal en el eje vertical, permite ver desde qué año empieza a haber datos de cada país.
co2_ancho |> 
select ( - year) |> # el año no tiene ausentes: solo añadiría ruido al gráfico 
vis_miss () + 
labs ( title = "Disponibilidad de datos de emisiones de CO2 por año y país" ) + 
# las etiquetas de las columnas se dibujan giradas sobre el gráfico: 
# ampliamos el margen superior para que no queden cortadas 
theme ( plot.margin = margin ( t = 34 , r = 12 , b = 4 , l = 4 )) 
Figure 3.7: Disponibilidad de datos de emisiones de CO2 por año y país (naniar, formato ancho)
El resultado muestra un patrón en forma de escalera : el dato empieza a registrarse antes en unos países que en otros. Podemos comprobarlo pidiendo el primer año con dato de cada uno:
co2_ancho |> 
summarise ( across ( - year, ~ min (year[ ! is.na (.x)]))) # primer año con dato, por país 
## # A tibble: 1 × 5
## France Germany Italy Portugal Spain
## 
## 1 1802 1792 1860 1870 1830 
Alemania tiene datos desde 1792 y Portugal solo desde 1870: casi ochenta años de diferencia. Es un patrón que gg_miss_var() sobre la tabla larga no habría revelado, porque contaría un total de ausentes por columna sin decir en qué años se concentran. Queda por diagnosticar el tamaño de cada serie : cuántos datos tiene y en qué rango de fechas. No es una salida de skim() ni de naniar , pero se calcula con un group_by que produzca una fila por serie:
resumen_co2 owid_co2 |> 
group_by (country) |> # una fila por país 
summarise ( n_obs = sum ( ! is.na (co2)), inicio = min (year), fin = max (year)) # tamaño y rango de cada serie 
resumen_co2 |> 
arrange (n_obs) |> # las series más cortas primero 
print ( n = 6 ) 
## # A tibble: 278 × 4
## country n_obs inicio fin
## 
## 1 Aland Islands 0 1850 2021
## 2 American Samoa 0 1850 2021
## 3 Falkland Islands 0 1850 2021
## 4 French Equatorial Africa (Jones et al. 2023) 0 1851 2021
## 5 French West Africa (Jones et al. 2023) 0 1851 2021
## 6 Guernsey 0 1850 2021
## # ℹ 272 more rows 
Lo que revela el tamaño de las series Ordenar por n_obs saca a la luz dos problemas que no se ven mirando la tabla por encima:
1. Hay 20 entidades sin ningún dato de co2 (de las 278 que contiene la tabla), pese a figurar en ella como si fueran países. Si se filtrara por nombre sin comprobarlo, aparecerían en los gráficos como líneas vacías.
1. Aparecen entidades que no son países : Kuwaiti Oil Fires (GCP) tiene una sola observación , la de 1991, porque no es un país sino un episodio puntual —los incendios petrolíferos de la guerra del Golfo— que el dataset registra como una entrada más. Y hay agregados como Africa (GCP) , Asia (GCP) o European Union (27) (GCP) que, sumados a los países, contarían dos veces las mismas emisiones.
Es el mismo tipo de valor atípico que vimos antes, aplicado ahora a la duración de una serie en lugar de a un valor numérico. La lección se repite: antes de agregar o dibujar, hay que saber qué representa cada fila.
n_obs , inicio y fin no distinguen una serie vacía de una serie con huecos por el medio : un país puede tener dato desde su inicio hasta su fin y aun así faltarle años intermedios, algo que no se ve comparando solo esas tres columnas. La forma más sencilla de detectarlo es comparar el tamaño del rango de fechas con el número de datos que realmente tiene la serie: si no falta ninguno, fin - inicio + 1 y n_obs coinciden.
resumen_co2 resumen_co2 |> 
mutate ( huecos = (fin - inicio + 1 ) - n_obs) # tamaño del rango menos años con dato 
resumen_co2 |> 
filter (country == "Belgium" ) 
## # A tibble: 1 × 5
## country n_obs inicio fin huecos
## 
## 1 Belgium 193 1802 2021 27 
Bélgica tiene datos entre 1802 y 2021, un rango de 220 años, pero solo 193 de ellos tienen dato: le faltan 27 años por el medio, un hueco que no aparece entre las series más cortas de la tabla anterior porque n_obs sigue siendo alto.
### Exportación de datos 
Una vez procesados los datos, es habitual necesitar guardarlos para compartirlos o para usarlos posteriormente. Las funciones de escritura más habituales son:
# Exportar a CSV (formato universal) 
write_csv (owid_country, "owid_country_procesado.csv" ) 
# Exportar a CSV con separador punto y coma (formato español) 
write_csv2 (owid_country, "owid_country_procesado_es.csv" ) 
# Exportar a Excel 
write.xlsx (owid_country, "owid_country_procesado.xlsx" ) 
# Exportar a RDS (formato nativo R, conserva tipos) 
saveRDS (owid_country, "owid_country_procesado.rds" ) 
# Exportar a JSON 
write_json (owid_country, "owid_country_procesado.json" , pretty = TRUE ) 
En general, si los datos van a ser usados solo en R, el formato RDS es el más recomendable porque conserva los tipos de datos y es rápido de leer/escribir. Si los datos se van a compartir con otras herramientas o personas, CSV o Excel son las mejores opciones por su universalidad. JSON es útil cuando los datos se van a consumir desde aplicaciones web o APIs.
¿Dónde se guarda el fichero? Rutas y directorio de trabajo En todas las instrucciones anteriores se ha escrito solo un nombre de fichero , sin indicar ninguna carpeta: eso es una ruta relativa , y el fichero se crea en el directorio de trabajo , que al compilar un documento RMarkdown es la carpeta donde está el propio .Rmd . Es también donde se buscan los ficheros al leerlos, así que read_csv("datos.csv") funciona si datos.csv está junto al documento. Para saber cuál es en cada momento se usa getwd() . Para cambiarlo manualmente se usa setwd("ruta") en la consola o en el chunk de configuración inicial con knitr::opts_knit$set(root.dir = "ruta") . Para organizar un proyecto conviene usar subcarpetas, indicándolas con barras normales ( / ), que funcionan igual en Windows, macOS y Linux:
saveRDS (owid_country, "datos/owid_country.rds" ) # subcarpeta "datos" (debe existir) 
En Windows las rutas se escriben con barra invertida ( C:\datos\fichero.csv ) y eso da problemas en R , porque \ inicia una secuencia de escape dentro de un texto ( \n es un salto de línea). Hay dos formas de evitarlo: escribir la ruta con barras normales ( "C:/datos/fichero.csv" , que R acepta sin problema) o duplicar las barras ( "C:\\datos\\fichero.csv" ). Salvo casos excepcionales, es preferible no usar rutas absolutas: un documento que solo funciona en la carpeta de un ordenador concreto no es reproducible. Por eso en este libro los datos se leen siempre desde una URL del repositorio del curso.
## 3.5 Análisis exploratorio inicial 
Cualquier análisis de datos debe empezar por entender el contenido y organización de los datos que se van a utilizar. La siguiente lista de pasos preliminares está pensada para usarse como tarjeta de referencia : conviene repasarla, punto por punto, cada vez que se aborda una tabla nueva, antes de cualquier procesado posterior.
1. Si los ficheros están en formato texto o Excel, abrirlos y analizar visualmente su contenido.
1. Localizar y entender los posibles metadatos asociados. Los metadatos que, en general, acompañan a los datos, nos suministran información muy valiosa para entender el contenido de los datos. Estos metadatos pueden estar en otros ficheros o incluidos en alguna parte del fichero de datos. Hay que tener en cuenta que en este caso, los metadatos se pierden al cargar los datos como un tibble y hay que mirarlos en los ficheros de datos originales. Esto pasa, por ejemplo, en los ficheros en formato px . Si es necesario buscar explicaciones de los metadatos usando un agente IA. 
1. Identificar los tipos de las variables. Si hay una variable con información de fechas, identificar su formato y frecuencia. Estudiar si hay que hacer coerción de variables y transformar la variable con información de fechas.
1. Identificar si los datos tienen una organización tidy (cada variable en una columna y cada observación en una fila) y si están en formato largo o ancho. En particular, comprobar si hay variables repartidas en varias columnas (por ejemplo, un país o un año por columna) o columnas que mezclan medidas distintas (una columna indicador con variables de unidades diferentes).
1. Identificar y entender el significado de los valores posibles de las variables categóricas. Por ejemplo, si la variable categórica es el sexo, identificar qué posibles valores puede tomar esta variable. Para ello podemos usar la funcionalidad de R unique(NombreVariable) . En tablas multidimensionales (que contienen varias variables categóricas) explorar qué combinaciones de las variables categóricas aparecen realmente en los datos.
1. Si existen series temporales, es decir datos que van cambiando con el tiempo, estudiar el tamaño de las series temporales y sus fechas de inicio y final.
1. Identificar si existe una variable índice que nos va a permitir combinar la información de nuestra tabla de datos con otras tablas.
1. Evaluar la calidad de los datos: Identificar la ausencia de datos NA , datos atípicos, etc.. En el caso de series temporales, la ausencia de datos puede deberse a que falten fechas intermedias.
Todo este análisis exploratorio inicial es fundamental y es necesario hacerlo como paso preliminar a cualquier procesado posterior de los datos.
## Equivalencias entre R base y tidyverse 
A lo largo de este curso utilizaremos intensivamente las funciones de tidyverse para manipular datos. Sin embargo, R tiene funciones base que cubren muchas de las mismas necesidades. Es importante conocer ambos enfoques porque el estudiante encontrará código con ambos estilos. La siguiente tabla resume las equivalencias más habituales:
Table 3.6: Equivalencias entre funciones de R base y tidyverse 
Operación 
R base 
tidyverse 
Seleccionar columnas 
df[, c("col1","col2")] 
select(df, col1, col2) 
Filtrar filas 
df[df$col > 5, ] o subset(df, col > 5) 
filter(df, col > 5) 
Crear/modificar columnas 
df$nueva_col 
mutate(df, nueva_col = col * 2) 
Ordenar filas 
df[order(df$col), ] 
arrange(df, col) 
Renombrar columnas 
names(df)[1] 
rename(df, nuevo = col1) 
Agrupar y resumir 
aggregate(col ~ grupo, df, mean) 
group_by(df, grupo) &#124;> summarise(media = mean(col)) 
Combinar tablas (left join) 
merge(df1, df2, by="id") 
left_join(df1, df2, by = "id") 
Leer CSV 
read.csv("archivo.csv") 
read_csv("archivo.csv") 
Eliminar NAs 
na.omit(df) o df[complete.cases(df), ] 
drop_na(df) 
En general, las funciones de tidyverse ofrecen una sintaxis más legible y consistente, especialmente cuando se combinan con el operador pipe |> . Las funciones de R base, por su parte, no requieren cargar librerías externas y pueden ser más convenientes para scripts sencillos o para publicar paquetes en CRAN.
## Referencias 
[ Pe15 ] Roger D. Peng. R Programming for Data Science , Lulu, 2015. [ WiÇeGa23 ] Wickham, Hadley, Mine Çetinkaya-Rundel and Garrett Grolemund. R for Data Science (2e) , O’Reilly Media, 2023.