# 02_aspectos-basicos-r - codigo extraido de https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.html
# NO EDITAR: se regenera con extraer_referencias.R

#### [L02-001] Instalación y carga de librerías
# Se instalan automáticamente si no están disponibles en el sistema
if (!require(fpp3)) install.packages('fpp3') 
library(fpp3)      # Series temporales: proporciona los tipos especiales yearmonth, yearquarter, yearweek
library(utils)     # Utilidades de R base: incluye adist() para calcular distancias entre strings
if (!require(tidyverse)) install.packages('tidyverse') 
library(tidyverse) # Ecosistema tidyverse: dplyr, tidyr, stringr, ggplot2, readr, entre otros
source("../utilidades.R") # Funciones auxiliares del curso

#### [L02-002] Tipos de datos
x <- "3.14"
is.character(x)        # ¿es texto?

#### [L02-003] Tipos de datos
is.numeric(x)          # ¿es numérico?

#### [L02-004] Tipos de datos
is.integer(2024L)      # ¿es un entero?

#### [L02-005] Tipos de datos
class(x)               # tipo del objeto

#### [L02-006] Tipos de datos
class(as.numeric(x))   # tipo tras la conversión

#### [L02-007] Tipos de datos
continentes <- as.factor(c("Europa","Asia","Europa","África","Asia","Europa"))
continentes

#### [L02-008] Tipos de datos
levels(continentes)      # valores posibles, ordenados alfabéticamente

#### [L02-009] Tipos de datos
table(continentes)       # número de apariciones de cada nivel

#### [L02-010] Tipos de datos
as.numeric(continentes)  # ojo: devuelve los códigos internos, no los valores

#### [L02-011] Función paste y paste0
# Construimos un mensaje combinando texto literal y el valor de la variable 'a'
a <- 5   
paste("la velocidad es",a, "km/h")

#### [L02-012] Extraer un fragmento de un string
s <- "esto es un string"  
# Extraemos los caracteres de la posición 3 a la 14 (ambas inclusive)
substr(s,3,14)

#### [L02-013] Extraer una palabra de un string
word(s,3)      # tercera palabra

#### [L02-014] Extraer una palabra de un string
word(s,-1)     # los índices negativos cuentan las palabras desde el final

#### [L02-015] Extraer una palabra de un string
word(s,2,4)    # con dos índices se extrae un rango de palabras

#### [L02-016] Comparación de strings
s1 <- "ABC"  
s2 <- "abc"
s1==s2                              # Comparación literal (distingue mayúsculas de minúsculas)

#### [L02-017] Comparación de strings
tolower(s1)==tolower(s2)            # Comparación insensible a mayúsculas/minúsculas

#### [L02-018] Comparación de strings
str_detect("UNITED NATIONS","NAT") # Comprueba si un string está contenido en otro

#### [L02-019] Comparación de strings
str_detect("UNITED NATIONS","nat") # str_detect también distingue mayúsculas: FALSE

#### [L02-020] Comparación de strings
str_detect(tolower("UNITED NATIONS"),tolower("nat")) # Búsqueda insensible

#### [L02-021] Distancia entre strings con adist()
adist("Antonio","San antonio")                          # Comparación literal

#### [L02-022] Distancia entre strings con adist()
adist("S. Antonio","San antonio")

#### [L02-023] Distancia entre strings con adist()
adist("Antonio","San antonio",ignore.case=TRUE)         # Ignora mayúsculas/minúsculas

#### [L02-024] Manejo de fechas
as.Date("2022-12-25")                                        # Coerción desde el formato estándar ISO 8601

#### [L02-025] Manejo de fechas
as.Date("25/12/2022",format = "%d/%m/%Y")                    # Lectura de un formato de fecha no estándar

#### [L02-026] Manejo de fechas
format(as.Date("2022-12-25"),"%A, %B, %d, %y")              # Extracción: nombre del día y del mes

#### [L02-027] Manejo de fechas
format(as.Date("2022-12-25"),"%a, %b, %d, %Y, día dentro de la semana: %u")

#### [L02-028] Manejo de fechas
format(as.Date("2022-12-25"),"Nº semana del año: %W, día del año : %j")

#### [L02-029] Manejo de fechas
as.Date(0, origin = "1899-12-30")      # El número 0 corresponde a la fecha de referencia de Excel

#### [L02-030] Manejo de fechas
as.Date(45000, origin = "1899-12-30")  # Conversión de un número arbitrario a fecha

#### [L02-031] Manejo de fechas
ym("2008-02")                            # Devuelve el primer día del mes indicado

#### [L02-032] Manejo de fechas
ceiling_date(ym("2008-02"),"month")-1   # Último día del mes

#### [L02-033] Manejo de fechas
ym("2008/02")                            # ym() acepta distintos separadores

#### [L02-034] Manejo de fechas
ym("200802")                             # También sin separador

#### [L02-035] Manejo de fechas
my("02/2008")                            # Si el mes precede al año, usar my()

#### [L02-036] Manejo de fechas
yq("2008 Q2")                            # Primer día del segundo trimestre de 2008

#### [L02-037] Manejo de fechas
ceiling_date(yq("2008 Q2"),"quarter")-1 # Último día del trimestre

#### [L02-038] Manejo de fechas
yq("2008Q2")                             # También sin espacio

#### [L02-039] Manejo de fechas
ym("2008-02")+1          # Con ym(): suma 1 día → pasa al segundo día del mes

#### [L02-040] Manejo de fechas
yearmonth("2008-02")+1   # Con yearmonth() de fpp3: suma 1 mes → marzo de 2008

#### [L02-041] Manejo de fechas
yq("2008-Q2")+1          # Con yq(): suma 1 día

#### [L02-042] Manejo de fechas
yearquarter("2008-Q2")+1 # Con yearquarter() de fpp3: suma 1 trimestre → Q3 2008

#### [L02-043] Manejo de fechas
yearweek("2008-W2")+1    # Semana siguiente a la segunda semana de 2008

#### [L02-044] Manejo de fechas
yearweek("2008-W52")+1   # Semana siguiente a la última semana de 2008 (pasa al año siguiente)

#### [L02-045] Manejo de fechas
yearweek(as.Date("2024-12-29"))  # domingo: última semana de 2024

#### [L02-046] Manejo de fechas
yearweek(as.Date("2024-12-30"))  # lunes: pertenece ya a la primera semana de 2025

#### [L02-047] Manejo de fechas
year(as.Date("2022-12-25"))      # Año de una fecha diaria: 2022

#### [L02-048] Manejo de fechas
quarter(as.Date("2022-12-25"))   # Trimestre del año (1 a 4): diciembre está en el 4

#### [L02-049] Manejo de fechas
year(yearquarter("2008 Q2"))     # También con los tipos de fpp3: 2008

#### [L02-050] Manejo de fechas
quarter(yearquarter("2008 Q2"))  # 2

#### [L02-051] Manejo de fechas
quarter(yearmonth("2008-11"))    # Noviembre está en el cuarto trimestre: 4

#### [L02-052] Creación de un vector concatenando valores
v <- c(1,7,9)
paste("el segundo elemento de v es : ",v[2])  # Acceso por índice (base 1 en R)

#### [L02-053] Creación de un vector concatenando valores
c(1,"dos",3)           # todo pasa a character

#### [L02-054] Creación de un vector concatenando valores
class(c(1,"dos",3))

#### [L02-055] Creación de un vector concatenando valores
class(c(1,TRUE,3))     # TRUE vale 1 y FALSE vale 0: el resultado es numérico

#### [L02-056] Creación de un vector repitiendo valores
v <- rep(1,6)   # Repite el valor 1 seis veces
v

#### [L02-057] Creación de un vector repitiendo valores
paste("la longitud del vector es : ",length(v))

#### [L02-058] Creación de un vector usando números consecutivos
3:7  # El operador ':' genera una secuencia de enteros consecutivos

#### [L02-059] Creación de un vector con valores descendentes
seq(7, 3, by = -1)  # seq() permite controlar inicio, fin e incremento

#### [L02-060] Creación de un vector con tamaño asignado pero sin rellenar
numeric(5)    # Vector de ceros de tipo numérico con 5 posiciones

#### [L02-061] Creación de un vector con tamaño asignado pero sin rellenar
character(5)  # Vector de strings vacíos con 5 posiciones

#### [L02-062] Creación de un vector usando fechas consecutivas
as.Date("2022-12-31")+0:3  # Suma 0, 1, 2 y 3 días a la fecha inicial

#### [L02-063] Creación de un vector usando fechas consecutivas
# Vector con los primeros días de cada mes entre enero y junio de 2023
seq(as.Date("2023-01-01"), as.Date("2023-06-01"), by = "months")

#### [L02-064] Creación de un vector usando fechas consecutivas
yearmonth("2023-01")+ 0:5  # Añade 0, 1, ..., 5 meses al periodo inicial

#### [L02-065] Eliminar elementos de un vector
x <- c(2,3,2,3,5)
x[-2] # eliminamos la segunda posición

#### [L02-066] Eliminar elementos de un vector
x[-(2:3)] # eliminamos la segunda y tercera posición

#### [L02-067] Eliminar elementos de un vector
x[! x %in% c(2,5)]  #eliminamos todos los 2 y 5 existentes

#### [L02-068] Reemplazar elementos de un vector
x <- c("my book", "my car","your car")
gsub('my','your',x) # reemplaza "my" por "your"

#### [L02-069] Reemplazar elementos de un vector
gsub('car','tree',x) # reemplaza "car" por "tree"

#### [L02-070] Encontrar la posición de un valor en un vector
x <- c("my book", "my car","your car","my car")
which(x=='my car') # posiciones donde aparece "my car"

#### [L02-071] Encontrar la posición de un valor en un vector
which(x=='my car')[1] # solo la primera posición

#### [L02-072] Extraer los elementos sin repetir de un vector
unique(c("rojo","rojo","rojo","azul","azul")) # valores sin repetir

#### [L02-073] Operaciones de conjuntos entre dos vectores
a <- c("rojo", "azul", "verde")
b <- c("azul", "amarillo")

union(a, b)     # todos los colores, sin repetir

#### [L02-074] Operaciones de conjuntos entre dos vectores
intersect(a, b) # colores que están en los dos vectores

#### [L02-075] Operaciones de conjuntos entre dos vectores
setdiff(a, b)   # colores de 'a' que no están en 'b'

#### [L02-076] Resumen numérico de un vector
v <- c(4,15,2,NA,9)
length(v)               # número de elementos, incluidos los NA

#### [L02-077] Resumen numérico de un vector
sum(v, na.rm = TRUE)    # sin na.rm el resultado sería NA

#### [L02-078] Resumen numérico de un vector
mean(v, na.rm = TRUE)

#### [L02-079] Resumen numérico de un vector
max(v, na.rm = TRUE)

#### [L02-080] Resumen numérico de un vector
min(v, na.rm = TRUE)

#### [L02-081] 2.1.0.1 Creación manual de un tibble
tb <- tibble( # tibble con dos columnas
  date=as.Date("2022-12-31")+0:5,
  value=c(9,6,1,7,5,8))
tb # impresión por consola de tb

#### [L02-082] 2.1.0.1 Creación manual de un tibble
paste("El segundo valor del campo date del tibble es ",tb$date[2])

#### [L02-083] 2.1.0.1 Creación manual de un tibble
paste("El tercer valor del campo value del tibble es ",tb$value[3])

#### [L02-084] 2.1.0.1 Creación manual de un tibble
paste("El tercer valor del campo value del tibble es ",tb[3,2])

#### [L02-085] 2.1.0.1 Creación manual de un tibble
tb_tri <- tribble( # misma tabla, fila a fila
  ~date,                    ~value,
  as.Date("2022-12-31"),    9,
  as.Date("2023-01-01"),    6
)
tb_tri

#### [L02-086] 2.1.0.2 Acceso primeros y últimos valores deltibble
head(tb,3) # primeras 3 filas de tb

#### [L02-087] 2.1.0.2 Acceso primeros y últimos valores deltibble
tail(tb,4) # últimas 4 filas de tb

#### [L02-088] Manejo básico de filas y columnas
nrow(tb)    # número de filas

#### [L02-089] Manejo básico de filas y columnas
ncol(tb)    # número de columnas

#### [L02-090] Manejo básico de filas y columnas
tb[1:3,] # selección de las 3 primeras filas

#### [L02-091] Manejo básico de filas y columnas
tb[,2:2] # selección de la segunda columna (como tibble de 1 columna)

#### [L02-092] Manejo básico de filas y columnas
tb[1:3,2:2] # selección combinada

#### [L02-093] Manejo básico de filas y columnas
pull(tb,value) # extrae el campo value como VECTOR, no como tibble

#### [L02-094] Manejo básico de filas y columnas
colnames(tb) # nombres de las columnas

#### [L02-095] Manejo básico de filas y columnas
tb2 <- set_names(tb,c("date_new","value_new")) # cambiamos los nombres de las columnas  
tb2

#### [L02-096] 2.1.0.3 Añadir un registro (fila) a un tibble
add_row(tb,date = as.Date("2023-01-25"),value=11) # añadimos una fila

#### [L02-097] Concatenar los registros de varios tibbles
tb1 <- tibble(
  date=as.Date("2022-12-31")+0:2,
  value=c(9,6,1))
tb2 <- tibble(
  date=as.Date("2022-12-31")+3:5,
  value=c(7,5,8))
rbind(tb1,tb2) # concatenamos las filas

#### [L02-098] Concatenar los registros de varios tibbles
tb3 <- tibble( # con una columna extra: pais
  date=as.Date("2023-01-01")+0:1,
  value=c(2,3),
  pais="España")
bind_rows(tb1,tb3) # rellena con NA lo que falta

#### [L02-099] 2.1.0.4 Añadir un campo (columna) a un tibble
tb$new_value <- 1:nrow(tb) # nueva columna con valores 1..n
tb$country <- "Spain" # nueva columna con valor constante
tb

#### [L02-100] Cambiar un valor en todo el tibble
tb[tb==5] <- NA # sustituimos todos los 5 por NA
tb

#### [L02-101] 2.1.0.5 Seleccionar registros usando slice
slice(tb,2:4) # filas de la 2 a la 4

#### [L02-102] 2.1.0.6 Seleccionar los registros con el valor máximo o mínimo: slice_max/slice_min
slice_max(tb,value,n=2) # los 2 registros con mayor value

#### [L02-103] 2.1.0.6 Seleccionar los registros con el valor máximo o mínimo: slice_max/slice_min
slice_min(tb,value,n=2) # los 2 registros con menor value

#### [L02-104] Hacer una operación en todos los elementos de campos seleccionados
tb |> mutate(across(value:new_value,as.character)) # ambas columnas a texto

#### [L02-105] 2.1.0.7 Imprimir información de un tibble
print(tb,n=3)   # las 3 primeras filas

#### [L02-106] 2.1.0.7 Imprimir información de un tibble
str(tb)         # estructura del tibble

#### [L02-107] 2.1.0.7 Imprimir información de un tibble
glimpse(tb)     # como str(), una línea por columna

#### [L02-108] 2.1.0.7 Imprimir información de un tibble
summary(tb)     # resumen estadístico

#### [L02-109] Imprimir tablas anchas con slider horizontal
# Tabla ancha: 13 columnas (la ciudad y los 12 meses)
temperaturas <- tibble(
  ciudad     = c("Las Palmas", "Madrid", "Barcelona"),
  enero      = c(18.3,  6.3,  9.8),
  febrero    = c(18.5,  7.9, 10.9),
  marzo      = c(19.4, 11.2, 12.7),
  abril      = c(19.8, 12.9, 14.5),
  mayo       = c(20.8, 16.7, 17.6),
  junio      = c(22.3, 22.2, 21.5),
  julio      = c(23.8, 25.6, 24.3),
  agosto     = c(24.6, 25.1, 24.8),
  septiembre = c(24.4, 20.9, 22.1),
  octubre    = c(23.2, 15.1, 18.4),
  noviembre  = c(21.3,  9.9, 13.5),
  diciembre  = c(19.4,  6.9, 10.6)
)
temperaturas # la impresión por consola trunca las columnas que no caben

#### [L02-110] Imprimir tablas anchas con slider horizontal
 knitr::kable(temperaturas)

#### [L02-111] Listas
li <- list("date"=as.Date("2022-12-25"), "value1"= 1:3,"value2"=1:4) # creación lista
li

#### [L02-112] Listas
li[[2]] # acceso por posición: devuelve el elemento

#### [L02-113] Listas
li[["date"]] # acceso por nombre: devuelve el elemento

#### [L02-114] Listas
li["date"] # con corchete simple: devuelve una lista con ese elemento

#### [L02-115] Listas
li$value2 # acceso con el operador $ (equivale a li[["value2"]])

#### [L02-116] 2.2 Funciones en R
# recibe dos argumentos y devuelve su suma
suma <- function(x,y){
  z <- x+y # suma
  return(z)
}
suma(2,3) # llamada de prueba

#### [L02-117] Argumentos con nombre y valores por defecto
# 'decimales' tiene un valor por defecto: si no se indica, vale 2
redondear <- function(valor, decimales = 2){
  return(round(valor, digits = decimales))
}

redondear(3.14159)                 # sin indicar decimales: usa 2

#### [L02-118] Argumentos con nombre y valores por defecto
redondear(3.14159, 4)              # por posición

#### [L02-119] Argumentos con nombre y valores por defecto
redondear(3.14159, decimales = 0)  # por nombre

#### [L02-120] Argumentos con nombre y valores por defecto
# ym() se aplica elemento a elemento sobre el vector de fechas 'd'
d <- c("2008-01","2014-10","2023-12")
paste("la función ym() convierte",d,"en",ym(d))

#### [L02-121] Argumentos con nombre y valores por defecto
# adist() calcula la distancia entre cada par de strings de los dos vectores → resultado: matriz 2×3
adist(c("Teror","Galdar"),c("Telde","Arucas","San Mateo"))

#### [L02-122] Argumentos con nombre y valores por defecto
# Cada fila corresponde a un municipio buscado y cada columna a uno de referencia
referencia <- c("Telde","Arucas","Gáldar")
d <- adist(c("Teror","Galdar"),referencia,ignore.case=TRUE)
d

#### [L02-123] Argumentos con nombre y valores por defecto
referencia[which.min(d[2,])]  # fila 2: el más parecido a "Galdar"

#### [L02-124] Operadores lógicos
x <- c(3,8,15,NA,30)
x > 5                  # la comparación sobre el NA devuelve NA

#### [L02-125] Operadores lógicos
x[x > 5]               # el NA aparece en el resultado

#### [L02-126] Operadores lógicos
x[!is.na(x) & x > 5]   # forma correcta: descartar antes los NA

#### [L02-127] Ejemplos de funciones
MiMedia <- function(V){
  suma=0 # acumulador de la suma
  Nvalores=0 # contador de valores válidos
  for(i in seq_along(V)){ # seq_along: 1, 2, ..., length(V) (y nada si V está vacío)
    if(is.na(V[i])==TRUE) next # saltamos los NA
    suma=suma+V[i]
    Nvalores=Nvalores+1
  }
  return(suma/Nvalores) # media
}
V <- c(1.,NA,2.,3.)
MiMedia(V)

#### [L02-128] Ejemplos de funciones
mean(V,na.rm=TRUE) # usando el parámetro na.rm de la función mean

#### [L02-129] Ejemplos de funciones
mean(na.omit(V))   # eliminar previamente los NA con la función na.omit

#### [L02-130] Ejemplos de funciones
FindString <- function(s,sV){
  for(i in seq_along(sV)){
    if(s==sV[i]){
      return(i) # posición donde coincide
    }
  }
  return(NA) # no encontrado
}
sV <- c("abc","cde","efg")
FindString("cde",sV) # se encuentra

#### [L02-131] Ejemplos de funciones
FindString("cd",sV) # no se encuentra

#### [L02-132] Ejemplos de funciones
which(sV=="cde")

#### [L02-133] Ejemplos de funciones
which(sV=="cd")

#### [L02-134] Ejemplos de funciones
match("cde", sV)

#### [L02-135] Ejemplos de funciones
match("cd", sV)

#### [L02-136] El ámbito de las funciones
# evitamos conflictos de nombres entre librerías
select <- dplyr::select
mutate <- dplyr::mutate
filter <- dplyr::filter
group_by <- dplyr::group_by
summarise <- dplyr::summarise

#### [L02-137] La familia de funciones apply
asignar_grupo_edad <- function(edad){
  if(edad<=25) return("0-25 años") # primer tramo
  if(edad<=50) return("26-50 años")
  if(edad<=75) return("51-75 años")
  return("76 años o más") # el resto
}

#### [L02-138] La familia de funciones apply
edades <- c(5,20,40,60,70,90)
sapply(edades,asignar_grupo_edad) # aplicamos la función a cada edad

#### [L02-139] La familia de funciones apply
sV1 <- c("abc","cde","efg")
sV2 <- c("efg","abc","cde")
sapply(sV1,FindString,sV=sV2) # posición de cada elemento de sV1 dentro de sV2

#### [L02-140] Clasificar en intervalos: cut()
cut(edades,
    breaks = c(-Inf, 25, 50, 75, Inf),                                # puntos de corte
    labels = c("0-25 años","26-50 años","51-75 años","76 años o más"))

#### [L02-141] Clasificar en intervalos: cut()
# Con right = FALSE cada intervalo incluye su extremo izquierdo: [-Inf,25), [25,50)...
cut(c(24,25,26),
    breaks = c(-Inf, 25, 50, Inf),
    labels = c("menos de 25","de 25 a menos de 50","50 o más"),
    right  = FALSE)

#### [L02-142] Clasificar en intervalos: cut()
set.seed(1) # reproducibilidad
edades_grandes <- sample(0:100, 1000000, replace = TRUE) # un millón de edades

t_for <- system.time({ # con bucle for
  res <- character(length(edades_grandes))
  for(i in seq_along(edades_grandes)) res[i] <- asignar_grupo_edad(edades_grandes[i])
})

t_sapply <- system.time(sapply(edades_grandes, asignar_grupo_edad)) # con sapply

t_cut <- system.time(cut(edades_grandes, # con cut() vectorizado
                         breaks = c(-Inf, 25, 50, 75, Inf),
                         labels = c("0-25 años","26-50 años","51-75 años","76 años o más")))

tibble(metodo = c("bucle for","sapply","cut() vectorizado"), # comparamos tiempos
       milisegundos = round(1000*c(t_for[["elapsed"]], t_sapply[["elapsed"]], t_cut[["elapsed"]])))

#### [L02-143] Diferencias entre |> y %>%
# con |> (nativo de R, el que usaremos en el curso)
c(3, 1, 4, 1, 5) |> sort() |> rev() # ordenamos y revertimos

#### [L02-144] Diferencias entre |> y %>%
# con %>% (magrittr/tidyverse; frecuente en código antiguo)
c(3, 1, 4, 1, 5) %>% sort() %>% rev()

