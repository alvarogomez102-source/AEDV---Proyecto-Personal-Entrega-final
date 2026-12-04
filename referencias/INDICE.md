# INDICE.md - Ejemplos de referencia (generado; NO EDITAR)

Busca aqui (Ctrl+F / grep) por tema o por nombre de funcion. Cada ejemplo tiene un ID que se cita en el codigo con `# BASE: ID`.
Los de libro estan en `referencias/libro/*.R` (busca `[ID]`); los de otros proyectos, en el fichero y linea indicados.

## Fuente: libro

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#instalación-y-carga-de-librerías)
- `L02-001` (l.4) library, require, source

### Tipos de datos (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#tipos-de-datos)
- `L02-002` (l.13) is.character
- `L02-003` (l.17) is.numeric
- `L02-004` (l.20) is.integer
- `L02-005` (l.23) class
- `L02-006` (l.26) as.numeric, class
- `L02-007` (l.29) as.factor, c
- `L02-008` (l.33) levels
- `L02-009` (l.36) table
- `L02-010` (l.39) as.numeric

### Función paste y paste0 (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#función-paste-y-paste0)
- `L02-011` (l.42) paste

### Extraer un fragmento de un string (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#extraer-un-fragmento-de-un-string)
- `L02-012` (l.47) substr

### Extraer una palabra de un string (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#extraer-una-palabra-de-un-string)
- `L02-013` (l.52) word
- `L02-014` (l.55) word
- `L02-015` (l.58) word

### Comparación de strings (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#comparación-de-strings)
- `L02-016` (l.61) 
- `L02-017` (l.66) tolower
- `L02-018` (l.69) str_detect
- `L02-019` (l.72) str_detect
- `L02-020` (l.75) str_detect, tolower

### Distancia entre strings con adist() (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#distancia-entre-strings-con-adist)
- `L02-021` (l.78) adist
- `L02-022` (l.81) adist
- `L02-023` (l.84) adist

### Manejo de fechas (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#manejo-de-fechas)
- `L02-024` (l.87) as.Date
- `L02-025` (l.90) as.Date
- `L02-026` (l.93) as.Date, format
- `L02-027` (l.96) as.Date, format
- `L02-028` (l.99) as.Date, format
- `L02-029` (l.102) as.Date
- `L02-030` (l.105) as.Date
- `L02-031` (l.108) ym
- `L02-032` (l.111) ceiling_date, ym
- `L02-033` (l.114) ym
- `L02-034` (l.117) ym
- `L02-035` (l.120) my
- `L02-036` (l.123) yq
- `L02-037` (l.126) ceiling_date, yq
- `L02-038` (l.129) yq
- `L02-039` (l.132) ym
- `L02-040` (l.135) yearmonth
- `L02-041` (l.138) yq
- `L02-042` (l.141) yearquarter
- `L02-043` (l.144) yearweek
- `L02-044` (l.147) yearweek
- `L02-045` (l.150) as.Date, yearweek
- `L02-046` (l.153) as.Date, yearweek
- `L02-047` (l.156) as.Date, year
- `L02-048` (l.159) as.Date, quarter
- `L02-049` (l.162) year, yearquarter
- `L02-050` (l.165) quarter, yearquarter
- `L02-051` (l.168) quarter, yearmonth

### Creación de un vector concatenando valores (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-concatenando-valores)
- `L02-052` (l.171) c, paste
- `L02-053` (l.175) c
- `L02-054` (l.178) c, class
- `L02-055` (l.181) c, class

### Creación de un vector repitiendo valores (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-repitiendo-valores)
- `L02-056` (l.184) rep
- `L02-057` (l.188) length, paste

### Creación de un vector usando números consecutivos (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-usando-números-consecutivos)
- `L02-058` (l.191) 

### Creación de un vector con valores descendentes (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-con-valores-descendentes)
- `L02-059` (l.194) seq

### Creación de un vector con tamaño asignado pero sin rellenar (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-con-tamaño-asignado-pero-sin-rellenar)
- `L02-060` (l.197) numeric
- `L02-061` (l.200) character

### Creación de un vector usando fechas consecutivas (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-de-un-vector-usando-fechas-consecutivas)
- `L02-062` (l.203) as.Date
- `L02-063` (l.206) as.Date, seq
- `L02-064` (l.210) yearmonth

### Eliminar elementos de un vector (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#eliminar-elementos-de-un-vector)
- `L02-065` (l.213) c
- `L02-066` (l.217) 
- `L02-067` (l.220) c

### Reemplazar elementos de un vector (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#reemplazar-elementos-de-un-vector)
- `L02-068` (l.223) c, gsub
- `L02-069` (l.227) gsub

### Encontrar la posición de un valor en un vector (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#encontrar-la-posición-de-un-valor-en-un-vector)
- `L02-070` (l.230) c, which
- `L02-071` (l.234) which

### Extraer los elementos sin repetir de un vector (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#extraer-los-elementos-sin-repetir-de-un-vector)
- `L02-072` (l.237) c, unique

### Operaciones de conjuntos entre dos vectores (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#operaciones-de-conjuntos-entre-dos-vectores)
- `L02-073` (l.240) c, union
- `L02-074` (l.246) intersect
- `L02-075` (l.249) setdiff

### Resumen numérico de un vector (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#resumen-numérico-de-un-vector)
- `L02-076` (l.252) c, length
- `L02-077` (l.256) sum
- `L02-078` (l.259) mean
- `L02-079` (l.262) max
- `L02-080` (l.265) min

### 2.1.0.1 Creación manual de un tibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#creación-manual-de-un-tibble)
- `L02-081` (l.268) as.Date, c, tibble
- `L02-082` (l.274) paste
- `L02-083` (l.277) paste
- `L02-084` (l.280) paste
- `L02-085` (l.283) as.Date, tribble

### 2.1.0.2 Acceso primeros y últimos valores deltibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#acceso-primeros-y-últimos-valores-deltibble)
- `L02-086` (l.291) head
- `L02-087` (l.294) tail

### Manejo básico de filas y columnas (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#manejo-básico-de-filas-y-columnas)
- `L02-088` (l.297) nrow
- `L02-089` (l.300) ncol
- `L02-090` (l.303) 
- `L02-091` (l.306) 
- `L02-092` (l.309) 
- `L02-093` (l.312) pull
- `L02-094` (l.315) colnames
- `L02-095` (l.318) c, set_names

### 2.1.0.3 Añadir un registro (fila) a un tibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#añadir-un-registro-fila-a-un-tibble)
- `L02-096` (l.322) add_row, as.Date

### Concatenar los registros de varios tibbles (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#concatenar-los-registros-de-varios-tibbles)
- `L02-097` (l.325) as.Date, c, rbind, tibble
- `L02-098` (l.334) as.Date, bind_rows, c, tibble

### 2.1.0.4 Añadir un campo (columna) a un tibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#añadir-un-campo-columna-a-un-tibble)
- `L02-099` (l.341) nrow

### Cambiar un valor en todo el tibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#cambiar-un-valor-en-todo-el-tibble)
- `L02-100` (l.346) 

### 2.1.0.5 Seleccionar registros usando slice (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#seleccionar-registros-usando-slice)
- `L02-101` (l.350) slice

### 2.1.0.6 Seleccionar los registros con el valor máximo o mínimo: slice_max/slice_min (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#seleccionar-los-registros-con-el-valor-máximo-o-mínimo-slice_maxslice_min)
- `L02-102` (l.353) slice_max
- `L02-103` (l.356) slice_min

### Hacer una operación en todos los elementos de campos seleccionados (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#hacer-una-operación-en-todos-los-elementos-de-campos-seleccionados)
- `L02-104` (l.359) across, mutate

### 2.1.0.7 Imprimir información de un tibble (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#imprimir-información-de-un-tibble)
- `L02-105` (l.362) print
- `L02-106` (l.365) str
- `L02-107` (l.368) glimpse
- `L02-108` (l.371) summary

### Imprimir tablas anchas con slider horizontal (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#tabla-scroll)
- `L02-109` (l.374) c, tibble
- `L02-110` (l.393) kable

### Listas (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#listas)
- `L02-111` (l.396) as.Date, list
- `L02-112` (l.400) 
- `L02-113` (l.403) 
- `L02-114` (l.406) 
- `L02-115` (l.409) 

### 2.2 Funciones en R (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#funciones-en-r)
- `L02-116` (l.412) return

### Argumentos con nombre y valores por defecto (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#argumentos-con-nombre-y-valores-por-defecto)
- `L02-117` (l.420) return, round
- `L02-118` (l.428) redondear
- `L02-119` (l.431) redondear
- `L02-120` (l.434) c, paste, ym
- `L02-121` (l.439) adist, c
- `L02-122` (l.443) adist, c
- `L02-123` (l.449) which.min

### Operadores lógicos (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#operadores-lógicos)
- `L02-124` (l.452) c
- `L02-125` (l.456) 
- `L02-126` (l.459) is.na

### Ejemplos de funciones (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#ejemplos-de-funciones)
- `L02-127` (l.462) c, is.na, return, seq_along
- `L02-128` (l.476) mean
- `L02-129` (l.479) mean, na.omit
- `L02-130` (l.482) c, return, seq_along
- `L02-131` (l.494) FindString
- `L02-132` (l.497) which
- `L02-133` (l.500) which
- `L02-134` (l.503) match
- `L02-135` (l.506) match

### El ámbito de las funciones (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#el-ámbito-de-las-funciones)
- `L02-136` (l.509) 

### La familia de funciones apply (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#la-familia-de-funciones-apply)
- `L02-137` (l.517) return
- `L02-138` (l.525) c, sapply
- `L02-139` (l.529) c, sapply

### Clasificar en intervalos: cut() (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#clasificar-en-intervalos-cut)
- `L02-140` (l.534) c, cut
- `L02-141` (l.539) c, cut
- `L02-142` (l.546) asignar_grupo_edad, c, character, cut, length, round, sample, sapply, seq_along, set.seed, ...

### Diferencias entre |> y %>% (https://lalvarezmat.github.io/AEDV-libro/aspectos-basicos-r.htmlaspectos-basicos-r.html#diferencias-entre-y)
- `L02-143` (l.564) c, rev, sort
- `L02-144` (l.568) c, rev, sort

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#instalación-y-carga-de-librerías-1)
- `L03-001` (l.4) library, require, source

### 3.1 Bases de datos (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#bases-de-datos)
- `L03-002` (l.25) head

### Formato CSV (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-csv)
- `L03-003` (l.30) glimpse, read_csv
- `L03-004` (l.36) 

### Formato TSV (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-tsv)
- `L03-005` (l.39) glimpse, read_tsv
- `L03-006` (l.43) 

### Formato EXCEL (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-excel)
- `L03-007` (l.46) as_tibble, glimpse, read.xlsx

### Formato PC-Axis (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-pc-axis)
- `L03-008` (l.53) as_tibble, print, read.px

### Formato RDS (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-rds)
- `L03-009` (l.61) file.path, saveRDS, tempdir
- `L03-010` (l.65) as_tibble, glimpse, readRDS
- `L03-011` (l.70) as_tibble, glimpse, readRDS, url

### Formato Parquet (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-parquet)
- `L03-012` (l.75) as_tibble, file.path, glimpse, read_parquet, tempdir, write_parquet

### Formato JSON (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-json)
- `L03-013` (l.85) as_tibble, fromJSON
- `L03-014` (l.90) as_tibble, fromJSON
- `L03-015` (l.99) c, tibble, toJSON

### Texto sin formato (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#texto-sin-formato)
- `L03-016` (l.103) read_lines
- `L03-017` (l.108) 
- `L03-018` (l.111) 
- `L03-019` (l.114) file.path, gsub, str_detect, tempdir, write_lines

### filter() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#filter)
- `L03-020` (l.124) filter, kable
- `L03-021` (l.130) filter, kable, regex, str_detect

### select() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#select)
- `L03-022` (l.136) filter, kable, select
- `L03-023` (l.143) arrange, desc, filter, kable, select

### arrange() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#arrange)
- `L03-024` (l.151) arrange, desc, filter, kable

### mutate() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#mutate)
- `L03-025` (l.157) arrange, desc, head, kable, mutate, select

### across() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#across)
- `L03-026` (l.165) across, head, mutate, round, select

### case_when() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#case_when)
- `L03-027` (l.171) case_when, head, is.na, mutate, select
- `L03-028` (l.183) case_when, count, is.na, mutate

### relocate() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#relocate)
- `L03-029` (l.194) kable, relocate, slice

### rename() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#rename)
- `L03-030` (l.202) arrange, desc, filter, kable, rename, select

### str_replace (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#str_replace)
- `L03-031` (l.210) filter, kable, mutate, str_replace
- `L03-032` (l.216) filter, select

### recode() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#recode)
- `L03-033` (l.223) c, filter, kable, mutate, recode

### group_by() y summarise() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#group_by-y-summarise)
- `L03-034` (l.233) group_by
- `L03-035` (l.237) group_by, n, summarise
- `L03-036` (l.242) filter, group_by, kable, n, slice, ungroup
- `L03-037` (l.250) group_by, kable, mutate, slice, sum, ungroup
- `L03-038` (l.258) arrange, desc, group_by, is.na, n, sum, summarise, ungroup
- `L03-039` (l.270) c, group_by, last, summarise, tibble
- `L03-040` (l.281) arrange, group_by, last, summarise
- `L03-041` (l.287) arrange, group_by, lag, mutate, ungroup

### distinct() (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#distinct)
- `L03-042` (l.295) distinct
- `L03-043` (l.299) c, distinct, tibble
- `L03-044` (l.308) distinct

### Combinando datos de varias tablas (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#combinando-datos-de-varias-tablas)
- `L03-045` (l.311) read_csv
- `L03-046` (l.314) kable, left_join, slice

### Tipos de join (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#tipos-de-join)
- `L03-047` (l.319) anti_join, kable

### left_join manual usando nombres como campo común (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#left_join-manual-usando-nombres-como-campo-común)
- `L03-048` (l.324) as_tibble, filter, glimpse, read.xlsx
- `L03-049` (l.330) as.character, distinct, mutate, select
- `L03-050` (l.337) aedv_left_join_nearest_string, arrange, desc, filter, nrow, select
- `L03-051` (l.346) length, setdiff
- `L03-052` (l.351) aedv_candidatos
- `L03-053` (l.354) aedv_candidatos
- `L03-054` (l.357) c, case_when, is.na, mutate, paste, sum
- `L03-055` (l.373) aedv_left_join_completo, is.na, nrow, paste0, sum
- `L03-056` (l.381) head, kable
- `L03-057` (l.386) arrange, as_tibble, duplicated, filter, print, read.xlsx, select

### Formato largo, formato ancho y tidy data (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#formato-largo-formato-ancho-y-tidy-data)
- `L03-058` (l.396) c, kable, tibble
- `L03-059` (l.405) c, kable, pivot_longer

### Esquema visual de pivot_longer y pivot_wider (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#esquema-visual-de-pivot_longer-y-pivot_wider)
- `L03-060` (l.410) c, pivot_longer, pivot_wider

### Hacer un join usando una tabla auxiliar pivote (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#hacer-un-join-usando-una-tabla-auxiliar-pivote)
- `L03-061` (l.415) as_tibble, glimpse, read.xlsx
- `L03-062` (l.421) glimpse, pivot_wider, read_csv, rename, select
- `L03-063` (l.429) glimpse, join_by, left_join, relocate, select

### Valores faltantes (NA) (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#valores-faltantes-na)
- `L03-064` (l.437) across, arrange, desc, everything, filter, is.na, pivot_longer, sum, summarise
- `L03-065` (l.445) drop_na, nrow
- `L03-066` (l.449) drop_na, nrow
- `L03-067` (l.453) c, mutate, replace_na, tibble
- `L03-068` (l.460) group_by, head, ifelse, is.na, median, mutate, select, ungroup

### Valores duplicados (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#valores-duplicados)
- `L03-069` (l.472) c, duplicated, filter, tibble
- `L03-070` (l.479) distinct
- `L03-071` (l.482) duplicated, everything, filter, pick

### Valores atípicos (outliers) (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#valores-atípicos-outliers)
- `L03-072` (l.485) arrange, desc, filter, is.na, quantile, select

### Consistencia de tipos (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#consistencia-de-tipos)
- `L03-073` (l.496) as.numeric, c
- `L03-074` (l.501) as.numeric, c, mutate, tibble

### Diagnóstico rápido: skimr, janitor y naniar (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#diagnóstico-rápido-skimr-janitor-y-naniar)
- `L03-075` (l.505) select, skim
- `L03-076` (l.510) c, clean_names, tibble
- `L03-077` (l.516) gg_miss_var, labs

### Diagnóstico en formato largo (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#diagnóstico-en-formato-largo)
- `L03-078` (l.521) arrange, c, filter, pivot_wider, select, skim
- `L03-079` (l.530) labs, margin, select, theme, vis_miss
- `L03-080` (l.539) across, is.na, min, summarise
- `L03-081` (l.543) arrange, group_by, is.na, max, min, print, sum, summarise
- `L03-082` (l.552) filter, mutate

### Exportación de datos (https://lalvarezmat.github.io/AEDV-libro/datos.htmldatos.html#exportación-de-datos)
- `L03-083` (l.559) saveRDS, write.xlsx, write_csv, write_csv2, write_json
- `L03-084` (l.575) saveRDS

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#instalación-y-carga-de-librerías-2)
- `L04-001` (l.4) library, require, source
- `L04-002` (l.30) as_tibble, read.xlsx

### 4.2 Anatomía de un ggplot: construcción por capas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#anatomia-ggplot)
- `L04-003` (l.34) aes, geom_point, ggplot, labs, scale_x_continuous, theme_bw, wrap_plots

### La escala logarítmica (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#escala-logaritmica)
- `L04-004` (l.58) aes, c, coord_transform, geom_point, geom_smooth, ggplot, label_number, labs, scale_x_continuous, wrap_plots

### 4.3 Diagramas de barras (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#diagramas-de-barras)
- `L04-005` (l.79) aes, geom_col, ggplot, group_by, sum, summarise, theme
- `L04-006` (l.87) aes, arrange, factor, geom_col, ggplot, group_by, mutate, sum, summarise, theme

### 4.4 Diagramas de barras agrupadas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#geom-bar-agrupadas)
- `L04-007` (l.97) aes, filter, geom_bar, ggplot, group_by, is.na, mutate, pivot_longer, sum, summarise
- `L04-008` (l.110) aes, geom_bar, ggplot, group_by, pivot_longer, summarise, weighted.mean
- `L04-009` (l.120) aes, coord_flip, geom_col, ggplot, group_by, pivot_longer, scale_y_continuous, summarise, weighted.mean

### 4.5 Gráficos circulares (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#gráficos-circulares)
- `L04-010` (l.132) aes, coord_polar, geom_col, geom_text, ggplot, group_by, mutate, percent, position_stack, sum, ...
- `L04-011` (l.143) aes, coord_polar, filter, geom_bar, ggplot, group_by, is.na, mutate, pivot_longer, sum, ...
- `L04-012` (l.157) aedv_pareto_value, aes, as_tibble, coord_polar, geom_col, geom_text, ggplot, group_by, if_else, labs, ...

### 4.6 Gráficos de donuts (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#gráficos-de-donuts)
- `L04-013` (l.173) aes, c, coord_polar, geom_col, geom_text, ggplot, group_by, mutate, percent, position_stack, ...

### 4.7 Histogramas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#histogramas)
- `L04-014` (l.186) aes, geom_histogram, ggplot
- `L04-015` (l.191) aes, after_stat, geom_density, geom_histogram, ggplot
- `L04-016` (l.197) aes, facet_wrap, geom_histogram, ggplot
- `L04-017` (l.203) aes, everything, geom_histogram, geom_vline, ggplot, mean, median, pivot_longer, quantile, scale_x_continuous, ...

### 4.8 Diagramas de cajas (box-plots) (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#geom-box)
- `L04-018` (l.219) aes, geom_boxplot, ggplot, theme
- `L04-019` (l.225) aes, geom_boxplot, geom_jitter, ggplot, position_jitter, theme
- `L04-020` (l.232) aes, geom_violin, ggplot, theme

### 4.9 Diagramas de dispersión (scatterplot) (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#geom-point)
- `L04-021` (l.238) aes, geom_point, geom_smooth, ggplot, scale_x_continuous
- `L04-022` (l.245) aes, geom_point, geom_smooth, ggplot, scale_x_continuous

### 4.10 ggpairs para comparar variables (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#ggpairs-para-comparar-variables)
- `L04-023` (l.252) aes, ggpairs, select

### 4.11 Gráficos de líneas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#geom-line)
- `L04-024` (l.261) aes, as.Date, as_tibble, filter, geom_line, ggplot, mutate, read.xlsx, select, theme_bw
- `L04-025` (l.273) aes, as.Date, c, filter, geom_line, geom_rect, ggplot, mutate, select, theme_bw, ...

### facet_wrap vs. facet_grid (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#facet_wrap-vs.-facet_grid)
- `L04-026` (l.289) aes, as.integer, facet_wrap, filter, geom_line, ggplot, label_number, labs, mutate, nchar, ...
- `L04-027` (l.300) aes, as.integer, element_text, facet_grid, filter, geom_line, ggplot, label_number, labs, mutate, ...
- `L04-028` (l.311) aes, as.integer, element_text, facet_wrap, filter, geom_line, ggplot, if_else, label_number, labs, ...

### 4.12 Gráficos de área (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#gráficos-de-área)
- `L04-029` (l.327) aes, as.Date, filter, geom_area, geom_line, geom_ribbon, ggplot, labs, mutate, select, ...

### 4.13 Doble eje vertical (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#doble-eje-vertical)
- `L04-030` (l.344) aedv_doble_eje, as.Date, filter, mutate, select

### annotate para añadir texto y flechas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#annotate-para-añadir-texto-y-flechas)
- `L04-031` (l.352) aes, annotate, as.Date, filter, geom_line, ggplot, max, mutate, paste, select, ...

### geom_text y geom_label para etiquetar puntos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#geom_text-y-geom_label-para-etiquetar-puntos)
- `L04-032` (l.373) aes, filter, geom_point, geom_text, ggplot, labs, scale_x_continuous
- `L04-033` (l.382) aes, filter, geom_point, geom_text_repel, ggplot, labs, scale_x_continuous

### 4.15 Combinando gráficos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#combinando-gráficos)
- `L04-034` (l.391) aes, geom_point, ggplot, scale_x_continuous, wrap_plots

### 4.16 Mapas de calor (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#heatmap)
- `L04-035` (l.414) across, filter, is.na, max, mutate, round, select
- `L04-036` (l.422) aes, brewer.pal, element_text, geom_tile, ggplot, pivot_longer, scale_fill_gradientn, theme
- `L04-037` (l.432) aes, element_text, filter, geom_text, geom_tile, ggplot, group_by, is.na, max, min, ...

### 4.17 Wordcloud (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#wordcloud)
- `L04-038` (l.453) brewer.pal, wordcloud

### 4.18 Colores (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#colores)
- `L04-039` (l.457) aes, geom_col, ggplot, group_by, sum, summarise
- `L04-040` (l.464) aes, geom_col, ggplot, group_by, sum, summarise, theme
- `L04-041` (l.472) aes, c, geom_col, ggplot, group_by, scale_fill_manual, sum, summarise, theme
- `L04-042` (l.481) aes, geom_col, ggplot, group_by, scale_fill_brewer, sum, summarise, theme

### Ampliar el número de colores de una paleta cualitativa (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#ampliar-el-número-de-colores-de-una-paleta-cualitativa)
- `L04-043` (l.490) apply, as.character, as.matrix, brewer.pal, c, col2rgb, colorRampPalette, convertColor, createPalette, diag, ...
- `L04-044` (l.515) aes, arrange, coord_flip, desc, factor, geom_col, ggplot, mutate, scale_fill_manual, slice_max, ...

### Escalas de color accesibles (viridis) (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#colores-accesibles)
- `L04-045` (l.528) aes, geom_point, ggplot, labs, scale_color_viridis_d, scale_x_continuous

### 4.19 Themes (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#themes)
- `L04-046` (l.536) aes, geom_point, ggplot, labs, scale_x_continuous, theme_bw
- `L04-047` (l.545) aes, element_blank, element_line, element_rect, element_text, geom_point, ggplot, scale_x_continuous, theme
- `L04-048` (l.563) theme_bw, theme_set

### 4.19.1 Diseño títulos y ejes (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#diseño-títulos-y-ejes)
- `L04-049` (l.567) aes, geom_point, ggplot, labs, scale_x_continuous, scale_y_continuous

### coord_cartesian vs. ylim para hacer zoom (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#coord_cartesian-vs.-ylim-para-hacer-zoom)
- `L04-050` (l.580) aes, c, coord_cartesian, geom_point, geom_smooth, ggplot, labs, scale_x_continuous, scale_y_continuous, wrap_plots

### 4.20 Un gráfico pulido de referencia (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#un-gráfico-pulido-de-referencia)
- `L04-051` (l.599) aes, c, cut_short_scale, element_text, filter, geom_point, geom_text_repel, ggplot, is.na, label_number, ...

### 4.21 Una tabla pulida de referencia: gt (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#una-tabla-pulida-de-referencia-gt)
- `L04-052` (l.623) cols_label, filter, fmt_number, gt, is.na, select, slice_max, tab_header, tab_source_note

### Color condicional en gt: la filosofía de capas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#color-condicional-en-gt-la-filosofía-de-capas)
- `L04-053` (l.644) data_color

### 4.22 Exportar gráficos con ggsave (https://lalvarezmat.github.io/AEDV-libro/visualizacion-estatica.htmlvisualizacion-estatica.html#exportar-gráficos-con-ggsave)
- `L04-054` (l.655) aes, geom_point, ggplot, ggsave

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#instalación-y-carga-de-librerías-3)
- `L05-001` (l.4) library, require, source, theme_bw, theme_set

### 5.1 Los objetos tsibble (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#los-objetos-tsibble)
- `L05-002` (l.28) as_tibble, filter, read_csv
- `L05-003` (l.39) tsibble
- `L05-004` (l.48) as_tsibble, select

### 5.2 Visualización (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#tsibble)
- `L05-005` (l.58) autoplot, labs
- `L05-006` (l.63) gg_subseries, labs
- `L05-007` (l.68) aes, facet_wrap, geom_line, ggplot, labs
- `L05-008` (l.75) ggpairs, pivot_wider

### 5.3 Estacionalidad (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#estacionalidad)
- `L05-009` (l.81) as_tibble, glimpse, read.px
- `L05-010` (l.86) filter, glimpse, is.na, word
- `L05-011` (l.91) as.integer, c, make_yearmonth, match, tsibble, word
- `L05-012` (l.104) autoplot, labs
- `L05-013` (l.109) gg_season, labs
- `L05-014` (l.114) gg_subseries, labs
- `L05-015` (l.119) gg_lag, labs

### Definición (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#definición)
- `L05-016` (l.124) as_tibble, cor, read.xlsx
- `L05-017` (l.129) cor

### 5.5 Función de autocorrelación (ACF) (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#acf)
- `L05-018` (l.133) ACF, autoplot, labs

### El método STL: cómo se calcula la descomposición (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#el-método-stl-cómo-se-calcula-la-descomposición)
- `L05-019` (l.138) autoplot, components, labs, model, season, STL
- `L05-020` (l.147) aes, as_tibble, bind_rows, components, geom_line, geom_point, ggplot, group_by, labs, max, ...
- `L05-021` (l.195) bind_rows, components, model, mutate, round, sd, season, STL, tibble, trend

### Diagnóstico de residuos de la descomposición STL (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#diagnóstico-de-residuos-de-la-descomposición-stl)
- `L05-022` (l.211) aes, components, geom_line, ggplot, labs, model, season, STL
- `L05-023` (l.221) ACF, autoplot, labs
- `L05-024` (l.226) aes, geom_histogram, ggplot, labs
- `L05-025` (l.232) aedv_tabla_tests, aedv_tests_residuos
- `L05-026` (l.236) aes, geom_qq, geom_qq_line, ggplot, labs

### Doble estacionalidad (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#doble-estacionalidad-preview)
- `L05-027` (l.244) as.Date, as_tibble, format, length, mutate, read.xlsx, tsibble
- `L05-028` (l.265) as.Date, autoplot, filter, labs
- `L05-029` (l.271) autoplot, components, labs, model, season, STL
- `L05-030` (l.282) aedv_tabla_tests, aedv_tests_residuos

### Estimación óptima (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#intervalos-teoricos)
- `L05-031` (l.286) ETS, filter, model, report
- `L05-032` (l.292) forecast, kable
- `L05-033` (l.297) aedv_dibujar_prediccion, filter, labs
- `L05-047` (l.386) ARIMA, filter, model, report

### Diagnóstico de residuos del modelo ETS (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#diagnóstico-de-residuos-del-modelo-ets)
- `L05-034` (l.304) aedv_residuos, aes, geom_line, ggplot, labs
- `L05-035` (l.312) ACF, autoplot, labs
- `L05-036` (l.317) aes, geom_histogram, ggplot, labs
- `L05-037` (l.323) aedv_tabla_tests, aedv_tests_residuos
- `L05-038` (l.327) ETS, model, report
- `L05-039` (l.332) forecast, kable
- `L05-040` (l.337) as_tibble, filter, is.na, make_yearmonth, match, mutate, read.px, word
- `L05-041` (l.343) aedv_dibujar_prediccion, aes, as.Date, filter, geom_point, labs, yearmonth
- `L05-042` (l.350) autoplot, components, labs

### Derivadas y estacionariedad ⚠️ (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#estacionariedad)
- `L05-043` (l.355) aedv_derivada, autoplot, filter, labs, wrap_plots
- `L05-044` (l.370) features, filter
- `L05-045` (l.376) features, filter

### ARIMA(p,d,q)(P,D,Q)\(_m\) ⚠️ (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#arimapdqpdq_m)
- `L05-046` (l.382) features

### Diagnóstico de residuos del modelo ARIMA (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#diagnóstico-de-residuos-del-modelo-arima)
- `L05-048` (l.392) aedv_residuos, aes, geom_line, ggplot, labs
- `L05-049` (l.400) ACF, autoplot, labs
- `L05-050` (l.405) aes, geom_histogram, ggplot, labs
- `L05-051` (l.411) aedv_tabla_tests, aedv_tests_residuos
- `L05-052` (l.415) forecast, kable
- `L05-053` (l.420) aedv_dibujar_prediccion, filter, labs
- `L05-054` (l.426) ARIMA, model, report
- `L05-055` (l.431) forecast
- `L05-056` (l.435) aedv_dibujar_prediccion, as.Date, filter, labs, yearmonth

### Transformación de la serie: el uso de log() (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#transformación-de-la-serie-el-uso-de-log)
- `L05-057` (l.441) as_tsibble, read_csv
- `L05-058` (l.447) autoplot, labs
- `L05-059` (l.452) ARIMA, log, model, report
- `L05-060` (l.457) ARIMA, model, report
- `L05-061` (l.462) forecast
- `L05-062` (l.466) aedv_dibujar_prediccion, labs
- `L05-063` (l.470) forecast
- `L05-064` (l.474) aedv_dibujar_prediccion, geom_hline, labs

### Predicciones acotadas a un intervalo \([a,b]\) (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#predicciones-acotadas-a-un-intervalo-ab)
- `L05-065` (l.480) ARIMA, exp, forecast, log, model, new_transformation
- `L05-066` (l.493) aedv_dibujar_prediccion, c, geom_hline, labs

### Estrategia 1: descomposición STL (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#estrategia-1-descomposición-stl)
- `L05-067` (l.500) aedv_dibujar_prediccion, as.Date, decomposition_model, ETS, filter, forecast, labs, model, season, STL

### Estrategia 2: regresión armónica dinámica (series de Fourier) (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#estrategia-2-regresión-armónica-dinámica-series-de-fourier)
- `L05-068` (l.517) ARIMA, as.integer, ceiling_date, days, fourier, model, mutate, pdq, PDQ, report
- `L05-069` (l.531) aedv_dibujar_prediccion, as.Date, as.integer, ceiling_date, days, filter, forecast, labs, mutate, new_data
- `L05-070` (l.541) aedv_residuos, aedv_tabla_tests, aedv_tests_residuos

### Una serie sin estacionalidad: el PIB de China (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#una-serie-sin-estacionalidad-el-pib-de-china)
- `L05-071` (l.546) as_tsibble, autoplot, filter, labs, readRDS, select, url
- `L05-072` (l.557) aedv_prediccion_stl_arima, tail
- `L05-073` (l.562) aedv_dibujar_stl_arima
- `L05-074` (l.568) aedv_dibujar_arima, aedv_prediccion_arima
- `L05-075` (l.576) aedv_dibujar_arima, aedv_prediccion_arima
- `L05-076` (l.584) aedv_modelo
- `L05-077` (l.587) aedv_modelo
- `L05-078` (l.590) attributes, names
- `L05-079` (l.593) aedv_modelo, tail

### Una serie estacional: la llegada de pasajeros (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#una-serie-estacional-la-llegada-de-pasajeros)
- `L05-080` (l.596) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima
- `L05-081` (l.604) aedv_dibujar_arima, aedv_prediccion_arima

### Comparar entre métodos: la desviación típica de los residuos (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#comparar-entre-métodos-la-desviación-típica-de-los-residuos)
- `L05-082` (l.612) aedv_sigma, ARIMA, as_tibble, augment, c, ETS, filter, glance, kable, model, ...
- `L05-083` (l.633) aedv_sigma, ARIMA, as_tibble, augment, c, ETS, filter, glance, kable, model, ...
- `L05-084` (l.648) aedv_prediccion_stl_arima, aedv_sigma, c, kable, tibble

### Los residuos del ajuste: aedv_residuos() (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#residuos-ajuste)
- `L05-085` (l.662) aedv_residuos, aes, geom_hline, geom_line, ggplot, labs
- `L05-086` (l.671) aedv_tabla_tests, aedv_tests_residuos
- `L05-087` (l.675) aedv_residuos, aedv_tabla_tests, aedv_tests_residuos

### Métricas del ajuste del ARIMA: RMSE, MAE y MASE (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#métricas-del-ajuste-del-arima-rmse-mae-y-mase)
- `L05-088` (l.680) aedv_arima_accuracy, bind_rows, kable, mutate

### PIB de China: validación cruzada con ARIMA y STL + ARIMA (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#pib-de-china-validación-cruzada-con-arima-y-stl-arima)
- `L05-089` (l.690) aedv_cv_arima, aedv_cv_stl_arima, bind_rows, kable, mutate

### Llegada de pasajeros: validación cruzada con ARIMA y STL + ARIMA (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#llegada-de-pasajeros-validación-cruzada-con-arima-y-stl-arima)
- `L05-090` (l.701) aedv_cv_arima, aedv_cv_stl_arima, bind_rows, kable, mutate

### Métricas por horizonte de predicción (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#métricas-por-horizonte-de-predicción)
- `L05-091` (l.712) aes, bind_rows, geom_hline, geom_line, geom_point, ggplot, labs, mutate, scale_x_continuous
- `L05-092` (l.726) aes, bind_rows, breaks_width, geom_hline, geom_line, geom_point, ggplot, labs, mutate, scale_x_continuous, ...

### Predicción a partir de la validación cruzada temporal con intervalos de confianza no paramétricos por horizonte (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#intervalos-no-parametricos)
- `L05-093` (l.740) aedv_aplicar_bandas_cv, aedv_dibujar_arima, aedv_prediccion_arima
- `L05-094` (l.749) aedv_aplicar_bandas_cv, aedv_dibujar_stl_arima, aedv_prediccion_stl_arima
- `L05-095` (l.758) aedv_aplicar_bandas_cv, aedv_dibujar_arima, aedv_prediccion_arima
- `L05-096` (l.767) aedv_aplicar_bandas_cv, aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### 5.14 Rellenar huecos en una serie temporal y sustituir datos anómalos (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#rellenar-huecos)
- `L05-097` (l.776) as.Date, as_tibble, as_tsibble, autoplot, mutate, paste0, read_csv, yearmonth
- `L05-098` (l.784) as.Date, autoplot, fill_gaps, filter
- `L05-099` (l.792) ARIMA, autoplot, interpolate, labs, model
- `L05-100` (l.799) autoplot, group_by, labs, mutate, na.approx, ungroup
- `L05-101` (l.807) ARIMA, as_tibble, as_tsibble, autoplot, components, group_by, interpolate, labs, model, STL, ...
- `L05-102` (l.822) autoplot, components, labs, model, mutate, na.approx, STL

### Cambiar la frecuencia de una serie (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#cambiar-la-frecuencia-de-una-serie)
- `L05-103` (l.830) head, index_by, n, sum, summarise, year
- `L05-104` (l.838) filter

### Interpolación de un hueco con estacionalidad semanal y calendario ⚠️ (https://lalvarezmat.github.io/AEDV-libro/series-temporales.htmlseries-temporales.html#interpolación-de-un-hueco-con-estacionalidad-semanal-y-calendario)
- `L05-105` (l.842) aes, ARIMA, as.Date, as.integer, as_tibble, c, ceiling_date, days, filter, geom_line, ...

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#instalación-y-carga-de-librerías-4)
- `L06-001` (l.4) library, require, source, theme_bw, theme_set
- `L06-002` (l.34) as_tibble, read.xlsx

### 6.1 Diagramas de barras interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#diagramas-de-barras-interactivos)
- `L06-003` (l.38) aes, filter, geom_bar, ggplot, ggplotly, group_by, is.na, labs, mutate, pivot_longer, ...
- `L06-004` (l.53) ggplotly, labs, layout, list, paste0

### 6.2 Gráficos circulares interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#gráficos-circulares-interactivos)
- `L06-005` (l.62) add_pie, group_by, hide_legend, layout, plot_ly, sum, summarise

### 6.3 Gráficos de donuts interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#gráficos-de-donuts-interactivos)
- `L06-006` (l.76) add_pie, group_by, hide_legend, layout, plot_ly, sum, summarise

### 6.4 Diagramas de cajas interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#diagramas-de-cajas-interactivos)
- `L06-007` (l.90) aedv_ocultar_atipicos_cajas, aes, c, geom_boxplot, geom_jitter, ggplot, ggplotly, labs, position_jitter, theme
- `L06-008` (l.100) aedv_ocultar_atipicos_cajas, aes, c, geom_boxplot, geom_jitter, ggplot, ggplotly, labs, paste, position_jitter, ...

### 6.5 Diagramas de dispersión interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#diagramas-de-dispersión-interactivos)
- `L06-009` (l.114) aes, geom_point, ggplot, ggplotly, labs, mutate, round, scale_x_continuous, theme

### 6.6 Combinando gráficos interactivos con subplot (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#combinando-gráficos-interactivos-con-subplot)
- `L06-010` (l.124) aes, geom_point, ggplot, ggplotly, labs, mutate, round, scale_x_continuous, subplot, theme

### 6.7 Gráficos interactivos con highcharter (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#gráficos-interactivos-con-highcharter)
- `L06-011` (l.143) group_by, hc_title, hc_xAxis, hc_yAxis, hcaes, hchart, list, sum, summarise
- `L06-012` (l.152) filter, hc_title, hc_tooltip, hc_xAxis, hc_yAxis, hcaes, hchart, is.na, list, mutate, ...

### 6.8 Gráficos de línea interactivos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#gráficos-de-línea-interactivos)
- `L06-013` (l.162) as_tibble, read.xlsx, str
- `L06-014` (l.167) aes, geom_line, geom_point, ggplot, ggplotly, labs, mutate, pivot_longer

### 6.9 Mapas de calor interactivo (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#mapas-de-calor-interactivo)
- `L06-015` (l.179) c, factor, filter, mutate, pivot_longer, pivot_wider, rev, round, select, str_replace_all, ...
- `L06-016` (l.201) aes, as.character, c, element_text, factor, geom_text, geom_tile, ggplot, ggplotly, group_by, ...

### 6.10 Series temporales interactivas y gráficos de área (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#series-temporales-interactivas-y-gráficos-de-área)
- `L06-017` (l.224) as_tibble, c, filter, read_csv
- `L06-018` (l.232) aes, geom_line, ggplot, ggplotly, labs, layout, rename
- `L06-019` (l.242) aes, geom_col, ggplot, ggplotly, group_by, labs, mutate, sum

### Representación interactiva de una predicción (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#representación-interactiva-de-una-predicción)
- `L06-020` (l.253) as.integer, as_tibble, as_tsibble, c, filter, is.na, make_yearmonth, match, mutate, read.px, ...
- `L06-021` (l.264) aedv_prediccion_arima, tail
- `L06-022` (l.271) aedv_dibujar_arima_dinamico
- `L06-023` (l.274) aedv_dibujar_stl_arima_dinamico, aedv_prediccion_stl_arima

### Predicción interactiva con intervalos no paramétricos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#predicción-interactiva-con-intervalos-no-paramétricos)
- `L06-024` (l.279) aedv_aplicar_bandas_cv, aedv_cv_stl_arima, aedv_prediccion_stl_arima
- `L06-025` (l.290) aedv_dibujar_stl_arima_dinamico

### Países del mundo (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#países-del-mundo)
- `L06-026` (l.293) aedv_leer_geojson, as_tibble
- `L06-027` (l.297) addPolygons, lapply, leaflet, paste0

### Datos de Canarias (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#datos-de-canarias)
- `L06-028` (l.304) aedv_leer_geojson, as_tibble, head, kable
- `L06-029` (l.310) addPolygons, lapply, leaflet, paste

### Datos de España (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#datos-de-españa)
- `L06-030` (l.319) addPolygons, lapply, leaflet

### Autonomías (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#autonomías)
- `L06-031` (l.327) aedv_leer_geojson, as_tibble, kable
- `L06-032` (l.332) mapa_poligonos

### Provincias (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#provincias)
- `L06-033` (l.335) aedv_leer_geojson, as_tibble, filter, kable
- `L06-034` (l.342) mapa_poligonos

### Municipios (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#municipios)
- `L06-035` (l.345) aedv_leer_geojson, as_tibble, filter, head, kable
- `L06-036` (l.353) mapa_poligonos

### 6.12 Mapas con OpenStreetMap (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#mapas-con-openstreetmap)
- `L06-037` (l.356) aedv_leer_geojson, as_tibble, print, rename, select
- `L06-038` (l.365) addMarkers, addTiles, lapply, leaflet, markerClusterOptions, paste
- `L06-039` (l.378) as_tibble, print, read.xlsx
- `L06-040` (l.385) c, is.na, left_join, select, sum
- `L06-041` (l.395) addCircles, addTiles, lapply, leaflet, paste, sqrt
- `L06-042` (l.409) addMiniMap, addPolygons, addTiles, lapply, leaflet, paste, setView

### Control de capas en mapas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#control-de-capas-en-mapas)
- `L06-043` (l.425) addLayersControl, addMarkers, addPolygons, addTiles, c, lapply, layersControlOptions, leaflet, markerClusterOptions, paste

### 6.13 Mapas coropléticos (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#mapas-coropléticos)
- `L06-044` (l.450) aedv_leer_geojson, as_tibble
- `L06-045` (l.454) c, is.na, left_join, select, sum
- `L06-046` (l.461) addLegend, addPolygons, colorQuantile, format, lapply, leaflet, length, paste, rgb, round, ...
- `L06-047` (l.486) aedv_mapa_coropletico

### Mapa coroplético de España por comunidades autónomas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#mapa-coroplético-de-españa-por-comunidades-autónomas)
- `L06-048` (l.490) as_tibble, filter, mutate, print, read.px, select, substr
- `L06-049` (l.503) aedv_leer_geojson, c, is.na, left_join, select, sum
- `L06-050` (l.512) addLegend, addPolygons, colorNumeric, lapply, leaflet, paste, round, setView

### 6.14 Gráficos animados (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#gráficos-animados)
- `L06-051` (l.533) as_tibble, readRDS, url
- `L06-052` (l.537) factor, filter, layout, mutate, paste0, plot_ly, unique
- `L06-053` (l.559) aes, animate, filter, geom_line, ggplot, group_by, labs, mutate, scale_colour_brewer, sum, ...

### Otras transiciones de gganimate (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#otras-transiciones-de-gganimate)
- `L06-054` (l.573) aes, animate, filter, geom_histogram, ggplot, is.na, labs, scale_x_continuous, shadow_mark, transition_states
- `L06-055` (l.585) animation_opts, arrange, as_tibble, c, factor, filter, layout, list, mutate, plot_ly, ...

### 6.15 Visualización dinámica de tablas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#visualización-dinámica-de-tablas)
- `L06-056` (l.635) datatable, list, relocate

### Formato condicional en tablas (https://lalvarezmat.github.io/AEDV-libro/visualizacion-dinamica.htmlvisualizacion-dinamica.html#formato-condicional-en-tablas)
- `L06-057` (l.648) c, datatable, filter, formatRound, formatStyle, is.na, list, range, select, styleColorBar, ...

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/cuadros-de-mando-dashboards.htmlcuadros-de-mando-dashboards.html#instalación-y-carga-de-librerías-5)
- `L07-001` (l.4) library, require, theme_bw, theme_set

### Instalación y carga de librerías (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#instalación-y-carga-de-librerías-6)
- `L08-001` (l.4) library, require, source, theme_bw, theme_set
- `L08-002` (l.20) as_tibble, read.xlsx

### Correlación (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#correlación)
- `L08-003` (l.24) as_tibble, read_csv
- `L08-004` (l.29) cor, paste
- `L08-005` (l.36) aes, geom_point, geom_smooth, ggplot, ggplotly
- `L08-006` (l.44) filter, mutate, read_csv
- `L08-007` (l.50) cor, paste, round
- `L08-008` (l.54) aes, c, case_when, geom_point, geom_smooth, ggplot, ggplotly, labs, mutate, scale_color_manual
- `L08-009` (l.69) cor, paste, round
- `L08-010` (l.73) aes, geom_point, geom_smooth, ggplot, ggplotly, labs, scale_color_manual

### Recta de regresión (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#recta-de-regresión)
- `L08-011` (l.84) across, aedv_lm_analisis, everything, mutate, signif
- `L08-012` (l.89) aedv_lm_error_grafico
- `L08-013` (l.97) aedv_lm_analisis, aedv_tabla_lm
- `L08-014` (l.102) aedv_lm_analisis, log
- `L08-015` (l.106) aedv_lm_error_grafico
- `L08-016` (l.113) aedv_tabla_lm
- `L08-017` (l.116) aedv_lm_error_grafico, log
- `L08-018` (l.123) aedv_tabla_lm

### 8.4 La transformada Yeo-Johnson (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#yeo-johnson-color)
- `L08-019` (l.126) all_of, c, column_to_rownames, filter, is.na, kable, mutate, round, sapply, select, ...
- `L08-020` (l.143) across, aedv_yeo_johnson, aedv_yeojohnson_lambda, aes, all_of, bind_rows, element_text, everything, facet_wrap, geom_tile, ...
- `L08-021` (l.167) aedv_yeojohnson_lambda, c, round, sapply

### 8.5 La matriz de correlación (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#la-matriz-de-correlación)
- `L08-022` (l.171) colSums, head, is.na, sort
- `L08-023` (l.174) all_of, c, complete.cases, select, sum
- `L08-024` (l.183) aedv_matriz_correlacion, cor
- `L08-025` (l.189) aedv_matriz_correlacion, cor

### Matriz de correlación tras normalizar con Yeo-Johnson (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#matriz-de-correlación-tras-normalizar-con-yeo-johnson)
- `L08-026` (l.195) across, aedv_matriz_correlacion, aedv_yeo_johnson, aedv_yeojohnson_lambda, cor, everything, mutate

### Ejemplo de PCA ⚠️ (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#ejemplo-de-pca)
- `L08-027` (l.204) column_to_rownames, filter, select
- `L08-028` (l.217) scale
- `L08-029` (l.221) cor, hchart, scale

### Cálculo PCA con prcomp (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#cálculo-pca-con-prcomp)
- `L08-030` (l.227) prcomp
- `L08-031` (l.230) abs, apply, sign, sweep, which.max
- `L08-032` (l.240) 
- `L08-033` (l.243) 
- `L08-034` (l.246) 

### Visualización PCA (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#visualización-pca)
- `L08-035` (l.249) aedv_pca_varianza_grafico, ggplotly
- `L08-036` (l.253) c, hc_title, hchart, list
- `L08-037` (l.259) all_of, column_to_rownames, fijar_signo, na.omit, nrow, prcomp, select
- `L08-038` (l.268) aedv_pca_varianza_grafico, ggplotly
- `L08-039` (l.272) across, aedv_yeo_johnson, aedv_yeojohnson_lambda, everything, fijar_signo, mutate, prcomp, sum
- `L08-040` (l.281) aedv_pca_varianza_grafico, ggplotly

### Interpretación de los loadings (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#interpretación-de-los-loadings)
- `L08-041` (l.285) abs, arrange, as.data.frame, desc, head, kable, rownames_to_column
- `L08-042` (l.293) 
- `L08-043` (l.297) aedv_pca_loadings_grafico, ggplotly
- `L08-044` (l.301) aedv_pca_loadings_grafico, ggplotly
- `L08-045` (l.305) names, sort

### Biplot del PCA (todos los indicadores) (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#biplot-del-pca-todos-los-indicadores)
- `L08-046` (l.309) aedv_pca_biplot, match, rownames

### 8.7 Aplicación del PCA: agrupación con k-means (https://lalvarezmat.github.io/AEDV-libro/analisis-atributos.htmlanalisis-atributos.html#mas-alla-acp)
- `L08-047` (l.320) aedv_pca_n_componentes
- `L08-048` (l.323) aedv_kmeans, aedv_kmeans_grafico, aedv_pca_n_componentes, paste0
- `L08-049` (l.332) aedv_kmeans_grupos, head
- `L08-050` (l.336) arrange, c, desc, group_by, kable, left_join, mean, n, rownames_to_column, summarise
- `L08-051` (l.348) aedv_kmeans, aedv_kmeans_grafico, aedv_pca_n_componentes, paste0

### Formato tablas (https://lalvarezmat.github.io/AEDV-libro/apendice-markdown.htmlapendice-markdown.html#formato-tablas)
- `L09-001` (l.4) c, kable, tibble

## Fuente: otros

### (inicio)  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-001` (l.60) bind_rows, c, exists, filter, group_by, is.finite, library, list, max, mutate, ...
- `O01-002` (l.167) abs, all_of, as.data.frame, as.matrix, c, column_to_rownames, complete.cases, count, datatable, exists, ...
- `O01-003` (l.308) abs, across, actionButton, aedv_kmeans, aedv_yeo_johnson, aedv_yeojohnson_lambda, apply, as.numeric, checkboxInput, eventReactive, ...

### Originales  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-004` (l.446) decimales_de, local, renderDataTable, tabla_dt

### Tipificados  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-005` (l.461) local, renderDataTable, tabla_dt

### Correlación  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-006` (l.477) aedv_matriz_correlacion, cor, local, paste0, renderPlotly

### PC's  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-007` (l.495) local, renderDataTable, tabla_dt

### Loadings  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-008` (l.510) aedv_pca_loadings_grafico, fillCol, ggplotly, is.null, local, need, plotlyOutput, renderPlotly, validate

### Varianza  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-009` (l.536) aedv_pca_varianza_grafico, ggplotly, local, paste0, renderPlotly

### Biplot  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-010` (l.553) aedv_pca_biplot, intersect, is.null, local, need, paste0, renderPlotly, rownames, validate

### k-means  [referencias/otros/Dashboard_atributos_analisis.Rmd]
- `O01-011` (l.577) aedv_kmeans_grafico, attr, intersect, is.null, local, ncol, need, paste0, renderPlotly, rownames, ...

### (inicio)  [referencias/otros/Dashboard_atributos_comparacion.Rmd]
- `O02-001` (l.49) as_tibble, exists, library, list, local, names, paste0, read.xlsx, select, where
- `O02-002` (l.122) abs, c, exists, length, library, paste, paste0, sign, source, switch
- `O02-003` (l.164) actionButton, aedv_lambda_optimo, aedv_lm_analisis, aedv_yeo_johnson, aedv_yeojohnson_lambda, all_of, checkboxInput, eventReactive, filter, is.finite, ...
- `O02-004` (l.270) cor, formatC, HTML, local, nrow, paste, renderUI, round

### Diagrama de dispersión  [referencias/otros/Dashboard_atributos_comparacion.Rmd]
- `O02-005` (l.323) aes, geom_point, geom_smooth, ggplot, ggplotly, labs, local, renderPlotly

### Error del ajuste y tests  [referencias/otros/Dashboard_atributos_comparacion.Rmd]
- `O02-006` (l.344) aedv_tabla_lm, aes, c, fillCol, geom_hline, geom_point, ggplot, ggplotly, is.null, labs, ...

### Valor de los indicadores transformados  [referencias/otros/Dashboard_atributos_comparacion.Rmd]
- `O02-007` (l.390) arrange, c, desc, local, names, prettyNum, renderTable, round, transmute

### (inicio)  [referencias/otros/Dashboard_basico1.Rmd]
- `O03-001` (l.9) c, selectInput

### Segunda columna del cuadro de mandos  [referencias/otros/Dashboard_basico1.Rmd]
- `O03-002` (l.23) paste, renderText

### (inicio)  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-001` (l.21) as_tibble, library, read.xlsx
- `O04-002` (l.58) c, selectInput, unique
- `O04-003` (l.78) filter, reactive
- `O04-004` (l.95) arrange, datos, desc, renderTable, select, sym

### Países  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-005` (l.121) datos, nrow, renderValueBox, valueBox

### Esperanza de vida media  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-006` (l.130) datos, ifelse, mean, paste0, renderValueBox, round, valueBox

### PIB per cápita medio  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-007` (l.142) datos, mean, paste0, renderValueBox, round, valueBox

### Dispersión  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-008` (l.170) aes, datos, geom_point, geom_smooth, ggplot, ggplotly, labs, need, nrow, renderPlotly, ...

### Tabla  [referencias/otros/Dashboard_basico2.Rmd]
- `O04-009` (l.197) arrange, c, datatable, datos, desc, formatRound, list, need, nrow, renderDataTable, ...

### (inicio)  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-001` (l.57) c, curl_download, library, list, readRDS, source, st_read, tempfile, theme_bw, theme_set, ...
- `O05-002` (l.142) all_of, as.integer, filter, is.na, match, mutate, names, pivot_longer, select, unname
- `O05-003` (l.153) arrange, c, desc, filter, group_by, max, pull, ungroup, unique
- `O05-004` (l.171) c, list, names
- `O05-005` (l.206) c, character, length, names, paste, setdiff, stop, vapply
- `O05-006` (l.225) checkboxInput, isFALSE, lapply, paste0, return, selectInput
- `O05-007` (l.272) crear_checkboxInput_pageId, crear_selectInput_pageId_main, div, renderUI, uiOutput
- `O05-008` (l.287) crear_selectInput_pageId, div, length, renderUI, uiOutput
- `O05-009` (l.302) crear_selectInput_pageId, div, length, renderUI, uiOutput
- `O05-010` (l.317) checkboxInput, div, id_control, numericInput, renderUI, uiOutput
- `O05-011` (l.350) actionButton, id_control
- `O05-012` (l.358) id_control, observeEvent, updateNumericInput
- `O05-013` (l.372) eventReactive, id_control, is.null, lapply, list, req
- `O05-014` (l.401) aes, facet_wrap, factor, filter, geom_line, ggplot, ggplotly, ifelse, isFALSE, labs, ...
- `O05-015` (l.497) all_of, as.integer, as_tsibble, c, filter, is.na, list, match, names, pivot_longer, ...
- `O05-016` (l.532) across, aedv_modelo, all, all_of, as.character, as.list, as.numeric, as_tibble, as_tsibble, c, ...
- `O05-017` (l.700) actionButton, aedv_arima_accuracy, aedv_prediccion_arima, aedv_prediccion_stl_arima, aedv_tendencia, aedv_tests_residuos, any, as.numeric, c, error_de, ...
- `O05-018` (l.861) is.null, local, renderUI, req
- `O05-019` (l.875) is.null, local, renderTable, req

### Predicción  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-020` (l.893) aedv_dibujar_arima_dinamico, aedv_dibujar_stl_arima_dinamico, filter, is.na, is.null, local, need, paste0, renderPlotly, req, ...

### Error del ajuste y tests de ruido blanco  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-021` (l.928) aedv_tabla_tests, aes, c, fillCol, geom_hline, geom_line, ggplot, ggplotly, is.null, labs, ...

### Descomposición STL  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-022` (l.968) .aedv_componentes_stl, aes, as.numeric, as_tibble, c, facet_grid, factor, geom_line, ggplot, ggplotly, ...
- `O05-023` (l.1027) as.integer, filter, group_by, list, max, mutate, n_distinct, paste0, pull, sort, ...
- `O05-024` (l.1056) actionButton, all_of, arrange, as.integer, desc, eventReactive, filter, is.na, list, local, ...
- `O05-025` (l.1099) format, local, renderTable, round, transmute
- `O05-026` (l.1120) aedv_mapa_coropletico, format, join_by, lapply, left_join, local, paste0, renderLeaflet, round
- `O05-027` (l.1160) all_of, as.integer, c, filter, group_by, is.na, list, match, max, n_distinct, ...
- `O05-028` (l.1200) abs, c, is.numeric, isTRUE, lapply, length, local, names, paste, paste0, ...
- `O05-029` (l.1258) actionButton, aedv_lambda_optimo, aedv_lm_analisis, aedv_yeo_johnson, aedv_yeojohnson_lambda, all_of, any, as.character, checkboxInput, eventReactive, ...
- `O05-030` (l.1375) cor, formatC, HTML, local, names, nrow, paste, paste0, renderUI, round, ...

### Diagrama de dispersión  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-031` (l.1422) aes, geom_point, geom_smooth, ggplot, ggplotly, labs, local, renderPlotly

### Error del ajuste y tests  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-032` (l.1442) aedv_tabla_lm, aes, c, fillCol, geom_hline, geom_point, ggplot, ggplotly, is.null, labs, ...

### Valor de los indicadores transformados  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-033` (l.1480) arrange, c, desc, local, names, prettyNum, renderTable, round, transmute
- `O05-034` (l.1513) as.integer, bind_rows, c, filter, list, mutate, names, setNames, transmute, year
- `O05-035` (l.1556) abs, all_of, as.data.frame, as.integer, as.matrix, c, column_to_rownames, count, datatable, filter, ...
- `O05-036` (l.1663) abs, across, actionButton, aedv_kmeans, aedv_yeo_johnson, aedv_yeojohnson_lambda, apply, as.numeric, checkboxInput, eventReactive, ...

### Originales  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-037` (l.1767) decimales_de, local, renderDataTable, tabla_dt

### Tipificados  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-038` (l.1780) local, renderDataTable, tabla_dt

### Correlación  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-039` (l.1793) aedv_matriz_correlacion, cor, local, paste0, renderPlotly

### PC's  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-040` (l.1809) local, renderDataTable, tabla_dt

### Loadings  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-041` (l.1822) aedv_pca_loadings_grafico, fillCol, ggplotly, is.null, local, need, plotlyOutput, renderPlotly, validate

### Varianza  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-042` (l.1845) aedv_pca_varianza_grafico, ggplotly, local, paste0, renderPlotly

### Biplot  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-043` (l.1860) aedv_pca_biplot, intersect, is.null, local, need, paste0, renderPlotly, rownames, validate

### k-means  [referencias/otros/Dashboard_eurostat_gasto_publico.Rmd]
- `O05-044` (l.1879) aedv_kmeans_grafico, attr, intersect, is.null, local, ncol, need, paste0, renderPlotly, rownames, ...

### Solicitantes de Asilo  [referencias/otros/Dashboard_exploracion_series.Rmd]
- `O06-001` (l.30) 
- `O06-002` (l.38) library, list, theme_bw, theme_set
- `O06-003` (l.76) as_tibble, readRDS, url
- `O06-004` (l.85) arrange, c, desc, filter, group_by, pull, sum, summarise, unique
- `O06-005` (l.98) arrange, c, desc, filter, group_by, pull, sum, summarise, unique
- `O06-006` (l.115) c, list, unique
- `O06-007` (l.164) c, character, length, names, paste, setdiff, stop, vapply
- `O06-008` (l.189) checkboxInput, isFALSE, lapply, paste0, return, selectInput
- `O06-009` (l.247) crear_checkboxInput_pageId, crear_selectInput_pageId_main, div, renderUI, uiOutput
- `O06-010` (l.266) crear_selectInput_pageId, div, length, renderUI, uiOutput
- `O06-011` (l.283) crear_selectInput_pageId, div, length, renderUI, uiOutput
- `O06-012` (l.300) checkboxInput, div, id_control, numericInput, renderUI, uiOutput
- `O06-013` (l.356) actionButton, id_control
- `O06-014` (l.369) id_control, observeEvent, updateSelectInput
- `O06-015` (l.388) eventReactive, id_control, is.null, lapply, list, req
- `O06-016` (l.435) aes, facet_wrap, factor, filter, geom_line, ggplot, ggplotly, ifelse, isFALSE, labs, ...

### (inicio)  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-001` (l.11) div, renderUI
- `O07-002` (l.48) c, selectInput
- `O07-003` (l.57) c, selectInput
- `O07-004` (l.67) sliderInput
- `O07-005` (l.77) textInput
- `O07-006` (l.85) numericInput
- `O07-007` (l.96) checkboxInput
- `O07-008` (l.104) dateInput
- `O07-009` (l.114) dateRangeInput
- `O07-010` (l.126) c, radioButtons
- `O07-011` (l.135) actionButton
- `O07-012` (l.141) eventReactive, list

### selectInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-013` (l.164) paste, renderText, seleccion

### selectInput eligiendo varias opciones desde un único desplegable  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-014` (l.173) length, paste, renderText, seleccion

### sliderInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-015` (l.182) paste, renderText, seleccion

### textInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-016` (l.191) paste, renderText, seleccion

### numericInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-017` (l.200) paste, renderText, seleccion

### checkboxInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-018` (l.209) paste, renderText, seleccion

### dateInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-019` (l.218) paste, renderText, seleccion

### dateRangeInput  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-020` (l.227) paste, renderText, seleccion

### radioButtons  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-021` (l.237) paste, renderText, seleccion

### Tabla 1  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-022` (l.253) c, data.frame, renderTable

### Tabla 2  [referencias/otros/Dashboard_formato_inputs.Rmd]
- `O07-023` (l.264) c, data.frame, renderTable

### (inicio)  [referencias/otros/Dashboard_hchart.Rmd]
- `O08-001` (l.7) library
- `O08-002` (l.12) 
- `O08-003` (l.22) as_tibble, read_csv
- `O08-004` (l.29) filter, hcaes, hchart, req, tsibble
- `O08-005` (l.53) c, selectInput, unique
- `O08-006` (l.64) first, selectInput, unique
- `O08-007` (l.73) last, selectInput, unique
- `O08-008` (l.88) eventReactive, list

###   [referencias/otros/Dashboard_hchart.Rmd]
- `O08-009` (l.111) dibujar_poblacion, renderHighchart, seleccion
- `O08-010` (l.120) dibujar_poblacion, renderHighchart, seleccion
- `O08-011` (l.137) dibujar_poblacion, renderHighchart, seleccion
- `O08-012` (l.146) dibujar_poblacion, renderHighchart, seleccion

### (inicio)  [referencias/otros/Dashboard_mapa_coropletico.Rmd]
- `O09-001` (l.37) as_tibble, colnames, curl_download, exists, library, list, local, paste0, read.xlsx, select, ...
- `O09-002` (l.107) exists, library, source
- `O09-003` (l.128) actionButton, all_of, arrange, desc, eventReactive, list, local, na.omit, req, select, ...
- `O09-004` (l.163) as.character, local, max, mutate, nchar, prettyNum, rename, renderTable, round, select
- `O09-005` (l.187) aedv_mapa_coropletico, lapply, left_join, local, paste, prettyNum, renderLeaflet, round, select

### (inicio)  [referencias/otros/Dashboard_prediccion_series.Rmd]
- `O10-001` (l.60) as_tsibble, exists, filter, library, list, readRDS, str_detect, transmute, url, yearmonth
- `O10-002` (l.130) all_of, as.character, as.numeric, as_tibble, as_tsibble, c, ceiling, exists, filter, floor, ...
- `O10-003` (l.285) actionButton, aedv_arima_accuracy, aedv_prediccion_arima, aedv_prediccion_stl_arima, aedv_residuos, aedv_tendencia, aedv_tests_residuos, as.numeric, as_tibble, c, ...
- `O10-004` (l.472) is.null, local, renderUI, req
- `O10-005` (l.490) is.null, local, renderTable, req

### Predicción  [referencias/otros/Dashboard_prediccion_series.Rmd]
- `O10-006` (l.524) aedv_dibujar_arima_dinamico, aedv_dibujar_stl_arima_dinamico, filter, is.na, is.null, local, need, paste0, renderPlotly, req, ...

### Error del ajuste y tests de ruido blanco  [referencias/otros/Dashboard_prediccion_series.Rmd]
- `O10-007` (l.565) aedv_tabla_tests, aes, c, fillCol, geom_hline, geom_line, ggplot, ggplotly, is.null, labs, ...

### Descomposición STL  [referencias/otros/Dashboard_prediccion_series.Rmd]
- `O10-008` (l.616) .aedv_componentes_stl, aes, as.numeric, as_tibble, c, facet_grid, factor, geom_line, ggplot, ggplotly, ...

### TRUCOS ÚTILES AL EDITAR:  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Archivos/Tema2AulaAlumno.Rmd]
- `O11-001` (l.32) 
- `O11-002` (l.41) library, require

### TRUCOS ÚTILES AL EDITAR:  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-001` (l.32) 
- `O12-002` (l.41) library, require

### Comprobar y convertir tipos escalares  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-003` (l.55) as.character, as.numeric, class, is.integer, is.numeric

### Variables categóricas : el tipo `factor`  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-004` (l.69) as.numeric, c, factor, unique

### Extraer palabras, extraer una parte por posición, combinar strings.  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-005` (l.81) paste, substr, word

### Detectar si un string está en otro  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-006` (l.88) str_detect

### Comparación de strings que no son exactamente iguales  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-007` (l.96) adist

### Pasar una fecha estándar en formato string a tipo fecha e imprimir el resultado en diferentes formatos  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-008` (l.105) as.Date, format

### Pasar un string que viene en diferentes formatos a tipo fecha  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-009` (l.114) as.Date, ceiling_date, my, paste, paste0, yearmonth, yearquarter, yearweek, ym, ymd, ...

### Fechas codificadas como un número : el parámetro `origin`  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-010` (l.135) as.Date, as.numeric

### Construcción de vectores y operaciones básicas  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-011` (l.157) c, gsub, paste, which

### Mezcla de tipos en un vector : coerción automática  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-012` (l.171) as.numeric, c, class

### Crear secuencias y seleccionar primero y últimos  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-013` (l.183) as.Date, head, tail

### Longitud y acceso por posición  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-014` (l.191) c, length

### Conversión de un vector con valores no convertibles: aparición de `NA`  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-015` (l.200) as.numeric, c, is.na

### Cálculos con valores faltantes  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-016` (l.209) c, is.na, mean, sum

### Selección de elementos con operadores lógicos  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-017` (l.219) c, is.na

### Construir un tibble por columnas  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-018` (l.229) as.Date, c, tibble

### Construir un tibble por filas  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-019` (l.238) tribble

### Operaciones básicas  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-020` (l.251) add_row, as.Date, c

### Filas, columnas y nombres de la tabla  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-021` (l.278) c, colnames, ncol, nrow, set_names

### Concatenar los registros de dos tibbles  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-022` (l.290) bind_rows, c, tibble

### En que semana cae el último día del año?  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-023` (l.298) as.Date, format, seq, tibble, yearweek

### Crear una lista y acceder a sus elementos  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-024` (l.310) c, list

### Función que asigna la estación del año a una fecha  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-025` (l.326) as.numeric, format, return
- `O12-026` (l.336) as.Date, c, sapply, tibble

### Función que asigna la estación del año a una fecha con `cut`  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-027` (l.346) as.numeric, c, format, tibble

### Argumentos con nombre y valores por defecto  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-028` (l.359) return

### Función para convertir a fecha string en formato especial  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-029` (l.372) as.Date, ceiling_date, paste0, substr
- `O12-030` (l.379) as.Date, c, sapply, tibble

### Una función que devuelve varios resultados en una lista  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-031` (l.388) c, is.na, list, max, mean, return, sum

### Bucle `for`: capital con interés compuesto  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-032` (l.407) numeric, tibble

### Bucle `while`: condición de parada desconocida a priori  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-033` (l.422) paste, round

### Bucle `for` con `next` : media ignorando los `NA`  [referencias/otros/ejercicios/Entrega ejercicios tema 2/Entrega/Tema2AulaÁlvaroGinésGómezDelgado.Rmd]
- `O12-034` (l.435) c, is.na, length, mean, return

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Archivos/Tema3AulaAlumno1.Rmd]
- `O13-001` (l.24) 
- `O13-002` (l.32) library, require
- `O13-003` (l.42) 

### Preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Archivos/Tema3AulaAlumno1.Rmd]
- `O13-004` (l.65) c, rep, tibble
- `O13-005` (l.75) tribble
- `O13-009` (l.204) as_tibble, read.px
- `O13-010` (l.242) arrange, as_tibble, readRDS, url
- `O13-011` (l.248) glimpse, unique
- `O13-012` (l.253) pivot_wider, rename
- `O13-013` (l.265) mutate, select
- `O13-014` (l.272) arrange, desc, group_by, lag, mutate, relocate, round, ungroup
- `O13-017` (l.520) as_tibble, readRDS, url

### Procesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Archivos/Tema3AulaAlumno1.Rmd]
- `O13-006` (l.122) as_tibble, read_csv
- `O13-007` (l.128) as_tibble, read_csv
- `O13-008` (l.134) as_tibble, read_csv

### Eliminación de agregados que no corresponden a países  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Archivos/Tema3AulaAlumno1.Rmd]
- `O13-015` (l.293) as_tibble, read.xlsx

### Emisión gases efecto invernadero  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Archivos/Tema3AulaAlumno1.Rmd]
- `O13-016` (l.505) cumsum, return, sort, sum, which

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-001` (l.24) 
- `O14-002` (l.32) library, require
- `O14-003` (l.42) 

### Preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-004` (l.65) c, rep, tibble
- `O14-005` (l.75) tribble
- `O14-017` (l.204) as_tibble, read.px
- `O14-018` (l.221) arrange, c, desc, filter
- `O14-019` (l.242) arrange, as_tibble, readRDS, url
- `O14-020` (l.248) glimpse, unique
- `O14-021` (l.253) pivot_wider, rename
- `O14-022` (l.265) mutate, select
- `O14-023` (l.272) arrange, desc, group_by, lag, mutate, relocate, round, ungroup
- `O14-034` (l.540) as_tibble, readRDS, url

### Añadir información de provincia combinando tablas  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-006` (l.91) glimpse, kable, left_join

### Añadir la variable densidad de población/superficie  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-007` (l.100) arrange, mutate

### Agregar datos por provincias  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-008` (l.108) group_by, n, sum, summarize

### Procesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-009` (l.122) as_tibble, read_csv
- `O14-010` (l.128) as_tibble, read_csv
- `O14-011` (l.134) as_tibble, read_csv
- `O14-012` (l.140) arrange, mutate, rbind, relocate

### Total de Casos en España por enfermedad y año  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-013` (l.154) arrange, filter, group_by, print, sum, summarise

### Variación anual en España del número total de casos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-014` (l.167) group_by, lag, mutate, print, ungroup

### Comparación por comunidades en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-015` (l.177) arrange, desc, filter, group_by, kable, lag, mutate, pivot_wider, round, ungroup

### Análisis en detalle del caso de Asturias  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-016` (l.193) arrange, filter, pivot_wider

### Evolución del gasto militar a nivel mundial  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-024` (l.286) filter

### Eliminación de agregados que no corresponden a países  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-025` (l.293) as_tibble, read.xlsx
- `O14-026` (l.300) filter, inner_join, select

### Países + Spain + Morocco con mayor gasto militar en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-027` (l.313) arrange, bind_rows, c, desc, distinct, filter, head

### Países + Spain + Morocco con mayor incremento anual de gasto militar en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-028` (l.328) arrange, bind_rows, c, desc, distinct, filter, head

### Países + Spain + Morocco con mayor peso en el PIB del gasto militar en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-029` (l.343) arrange, bind_rows, c, desc, distinct, filter, head

### Países + Spain + Morocco con mayor peso del gasto militar en el gasto público en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-030` (l.358) arrange, bind_rows, c, desc, distinct, filter, head

### Países + Spain + Morocco que más exportan en relación a su gasto militar en 2024  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-031` (l.373) arrange, bind_rows, c, desc, distinct, filter, head

### Países + Spain + Morocco con mayor incremento del gasto militar en los últimos 10 años  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-032` (l.388) arrange, bind_rows, c, desc, distinct, filter, group_by, head, lag, mutate, ...

### Emisión gases efecto invernadero  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-033` (l.525) cumsum, return, sort, sum, which

### Variación anual y variación a 10 años  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte1/Entrega/Tema3AulaÁlvaroGinésGómezDelgado1.Rmd]
- `O14-035` (l.548) arrange, group_by, lag, mutate, ungroup

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte2/Archivos/Tema3AulaAlumno2.Rmd]
- `O15-001` (l.24) 
- `O15-002` (l.32) library, require

### Preprocesado de datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte2/Archivos/Tema3AulaAlumno2.Rmd]
- `O15-003` (l.63) as_tibble, readRDS, url

### Preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte2/Archivos/Tema3AulaAlumno2.Rmd]
- `O15-004` (l.118) as_tibble, readRDS, url
- `O15-005` (l.123) glimpse, unique
- `O15-006` (l.128) pivot_wider, rename
- `O15-007` (l.200) as_tibble, gs4_deauth, library, read_sheet
- `O15-008` (l.208) as.Date, as.numeric, format, mutate
- `O15-009` (l.286) as_tibble, c, filter, pivot_wider, readRDS, select, url
- `O15-010` (l.295) mutate, round
- `O15-011` (l.456) arrange, as.character, as.numeric, as_tibble, mutate, readRDS, recode, rename, url

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Archivos/Tema4AulaAlumno.Rmd]
- `O16-001` (l.24) 
- `O16-002` (l.33) library, require
- `O16-003` (l.45) 

### Preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Archivos/Tema4AulaAlumno.Rmd]
- `O16-004` (l.67) as_tibble, mutate, readRDS, select, str_remove, unique, url

### Gráficos circulares con el principio de Pareto  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Archivos/Tema4AulaAlumno.Rmd]
- `O16-005` (l.118) cumsum, return, sort, sum, which

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-001` (l.24) 
- `O17-002` (l.33) library, require
- `O17-003` (l.45) 

### Preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-004` (l.67) as_tibble, mutate, readRDS, select, str_remove, unique, url

### Diagramas de barras agrupadas  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-005` (l.87) arrange, c, factor, filter, mutate, pull
- `O17-006` (l.104) aes, coord_flip, geom_col, ggplot, labs, theme, theme_bw

### Gráficos circulares con el principio de Pareto  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-007` (l.118) cumsum, return, sort, sum, which
- `O17-008` (l.132) aedv_pareto_value, arrange, desc, factor, filter, group_by, if_else, mutate, percent, sum, ...
- `O17-009` (l.148) aes, as.character, c, coord_polar, createPalette, geom_col, geom_text, ggplot, labs, nrow, ...

### Gráficos de donuts  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-010` (l.196) aes, c, coord_polar, geom_col, geom_text, ggplot, labs, position_stack, scale_fill_brewer, theme_void, ...

### Histogramas  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-011` (l.216) filter
- `O17-012` (l.225) aes, geom_histogram, geom_vline, ggplot, labs, mean, median, theme_bw

### Diagramas de cajas  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-013` (l.241) filter
- `O17-014` (l.250) aes, element_text, factor, geom_boxplot, geom_jitter, ggplot, labs, position_jitter, theme, theme_bw

### Diagramas de dispersión  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-015` (l.266) c, filter, pivot_wider, rename, select
- `O17-016` (l.278) aes, geom_point, geom_smooth, geom_text_repel, ggplot, labs, theme_bw

### Gráficos de líneas  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-017` (l.294) c, filter
- `O17-018` (l.303) aes, geom_line, ggplot, labs, theme, theme_bw

### Gráficos de área  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-019` (l.318) aedv_pareto_value, arrange, desc, factor, filter, group_by, if_else, mutate, pull, sum, ...
- `O17-020` (l.350) aes, as.character, c, createPalette, geom_area, ggplot, labs, nlevels, scale_fill_manual, theme_bw

### Mapas de calor  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-021` (l.367) arrange, factor, filter, mutate, pull
- `O17-022` (l.384) aes, geom_text, geom_tile, ggplot, labs, round, scale_fill_gradient, scale_x_continuous, theme_minimal

### Esfuerzo en el alquiler de un piso  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-023` (l.401) c, filter, is.na, mutate, pivot_wider, rename, select

### Diagrama de barras horizontal con el último dato disponible  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-024` (l.417) arrange, factor, filter, group_by, max, mutate, ungroup
- `O17-025` (l.430) aes, c, coord_flip, expansion, geom_col, geom_text, ggplot, labs, round, scale_fill_manual, ...
- `O17-028` (l.483) arrange, case_when, factor, filter, group_by, max, mutate, ungroup
- `O17-029` (l.497) aes, c, coord_flip, expansion, geom_col, geom_text, ggplot, labs, round, scale_fill_manual, ...

### Evolución del esfuerzo con `facet_wrap`  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-026` (l.449) aes, element_text, facet_wrap, geom_line, geom_point, ggplot, labs, theme, theme_bw
- `O17-030` (l.516) aes, element_text, facet_wrap, geom_line, ggplot, labs, theme, theme_bw

### Esfuerzo en la compra de un piso  [referencias/otros/ejercicios/Entrega ejercicios tema 4/Entrega/Tema4AulaÁlvaroGinésGómezDelgado.Rmd]
- `O17-027` (l.467) c, filter, is.na, mutate, pivot_wider, rename, select

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-001` (l.57) options, Sys.setenv
- `O18-002` (l.69) library, require, source, theme_gray, theme_set
- `O18-003` (l.90) as_tibble, c, filter, read_csv, select
- `O18-004` (l.100) as_tsibble
- `O18-005` (l.105) autoplot, labs

### Estacionalidad  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-006` (l.158) as.Date, as_tibble, filter, is.na, paste, read.px, tsibble, word, yearmonth
- `O18-007` (l.172) autoplot, labs

### Cada año, una curva (`gg_season`)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-008` (l.185) gg_season

### Evolución por mes (`gg_subseries`)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-009` (l.194) gg_subseries

### Descomposición STL  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-010` (l.213) autoplot, components, model, season, STL

### Diagnóstico de residuos de la descomposición STL  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-011` (l.226) components, model, season, STL
- `O18-012` (l.232) aes, geom_line, ggplot, labs
- `O18-013` (l.241) c, kable, rep, tibble

### Resultados tests diagnósticos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-014` (l.256) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Predicción ARIMA: la intuición  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-015` (l.270) autoplot, filter, labs, select

### Bucle `for` para implementar fórmula  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-016` (l.285) as_tibble, mutate, nrow

### Dato real frente al modelo  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-017` (l.307) aes, c, filter, geom_line, ggplot, is.na, labs, scale_color_manual

### El error del modelo y su diagnóstico  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-018` (l.322) aes, expression, filter, geom_hline, geom_line, ggplot, hat, is.na, labs
- `O18-019` (l.330) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Bucle `for` para añadir predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-020` (l.343) add_row, ifelse, is.na, last, nrow, tail

### Gráfica de la predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-021` (l.372) aes, c, filter, geom_line, ggplot, if_else, is.na, labs, mutate, paste, ...

### Modelo ARIMA con términos de error  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-022` (l.400) as_tibble, ifelse, is.na, mutate, nrow

### Dato real frente al modelo con términos de error  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-023` (l.419) aes, c, filter, geom_line, ggplot, is.na, labs, scale_color_manual

### El error del modelo con términos de error y su diagnóstico  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-024` (l.432) aes, expression, filter, geom_hline, geom_line, ggplot, hat, is.na, labs
- `O18-025` (l.440) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Bucle `for` para añadir predicción con términos de error  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-026` (l.452) add_row, ifelse, is.na, last, nrow, tail

### Gráfica de la predicción con términos de error  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-027` (l.483) aes, c, filter, geom_line, ggplot, if_else, is.na, labs, mutate, paste, ...

### Formulación del modelo ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-028` (l.527) aedv_derivada, autoplot, wrap_plots

### Ajuste de un ARIMA(1,2,0) — sin memoria del error (q = 0)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-029` (l.557) ARIMA, model, pdq, report

### Ajuste de un ARIMA(1,2,2) — con memoria del error (q = 2)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-030` (l.580) ARIMA, model, pdq, report

### Cálculo modelos e interpretación  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-031` (l.635) ARIMA, model, report

### El error de ajuste del modelo ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-032` (l.660) ARIMA, model, report

### Métricas de error de ajuste ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-033` (l.688) aedv_arima_accuracy, aedv_prediccion_arima

### Diagnóstico de residuos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-034` (l.708) aes, geom_hline, geom_line, ggplot, labs
- `O18-035` (l.716) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Predicción con intervalos de confianza  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-036` (l.725) ARIMA, model
- `O18-037` (l.734) aedv_dibujar_prediccion, filter, labs

### Predicción a 2 años: pasajeros a Canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-038` (l.747) aedv_dibujar_prediccion, as.Date, filter, labs, yearmonth

### Transformación de la serie: `log()`  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-039` (l.764) as_tsibble, read_csv
- `O18-040` (l.769) ARIMA, forecast, model
- `O18-041` (l.774) aedv_dibujar_prediccion, geom_hline, labs

### ARIMA sobre `log(nacimientos)`  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-042` (l.783) ARIMA, log, model, report
- `O18-043` (l.793) aedv_dibujar_prediccion, labs

### Predicción combinando STL y ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-044` (l.807) as_tsibble, filter, readRDS, select, url
- `O18-045` (l.814) aedv_dibujar_arima, aedv_prediccion_arima
- `O18-046` (l.833) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### STL + ARIMA para series estacionales  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-047` (l.846) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### Relleno de huecos y datos anómalos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-048` (l.862) as.Date, as_tibble, as_tsibble, autoplot, labs, mutate, paste0, read_csv, yearmonth
- `O18-049` (l.873) as.Date, autoplot, fill_gaps, filter, labs

### Relleno del hueco  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-050` (l.885) autoplot, group_by, labs, mutate, na.approx, ungroup
- `O18-051` (l.895) ARIMA, autoplot, interpolate, labs, model

### Aplicación STL a las series interpoladas  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Presentación_Tema5_SeriesTemporales.Rmd]
- `O18-052` (l.905) as_tibble, as_tsibble, group_by, sum, summarise, ungroup
- `O18-053` (l.914) autoplot, components, labs, model, mutate, na.approx, STL
- `O18-054` (l.923) ARIMA, autoplot, components, interpolate, labs, model, STL

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Tema5LaboratorioAlumno.Rmd]
- `O19-001` (l.24) 
- `O19-002` (l.33) library, require, source
- `O19-003` (l.52) 

### Lectura y preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Tema5LaboratorioAlumno.Rmd]
- `O19-004` (l.72) as_tibble, readRDS

### Temperatura media en las dos provincias canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Tema5LaboratorioAlumno.Rmd]
- `O19-005` (l.103) filter, max, select

### La serie de Las Palmas de los últimos 20 años  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Tema5LaboratorioAlumno.Rmd]
- `O19-006` (l.421) filter, is.na, max, select

### Lectura de los indicadores y serie de la renta media en Canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Archivos/Tema5LaboratorioAlumno.Rmd]
- `O19-007` (l.569) as_tibble, readRDS

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-001` (l.24) 
- `O20-002` (l.33) library, require, source
- `O20-003` (l.52) 

### Lectura y preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-004` (l.72) as_tibble, readRDS

### Temperatura media en las dos provincias canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-005` (l.91) aes, autoplot, c, filter, geom_vline, is.na, labs, max
- `O20-006` (l.103) filter, max, select

### La serie de los últimos 20 años  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-007` (l.118) autoplot, labs

### Cada año, una curva (`gg_season`)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-008` (l.128) gg_season, labs

### Evolución por mes (`gg_subseries`)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-009` (l.138) gg_subseries, labs

### Tendencia, estacionalidad y remainder  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-010` (l.150) components, model, season, STL
- `O20-011` (l.160) autoplot, labs

### Diagnóstico de residuos de la descomposición STL  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-012` (l.169) aes, geom_hline, geom_line, ggplot, labs

### Resultados de los tests de diagnóstico  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-013` (l.181) aedv_tabla_tests, aedv_tests_residuos

### La media anual de la serie completa  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-014` (l.192) as_tibble, group_by, mean, mutate, n, summarise, year
- `O20-015` (l.208) as_tsibble, filter, select
- `O20-016` (l.217) autoplot, labs

### Bucle `for` para implementar la fórmula  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-017` (l.227) as_tibble, mutate, nrow

### Dato real frente al modelo  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-018` (l.245) aes, c, filter, geom_line, ggplot, is.na, labs, scale_color_manual

### El error del modelo y su diagnóstico  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-019` (l.259) aedv_tabla_tests, aedv_tests_residuos, aes, filter, geom_hline, geom_line, ggplot, is.na, labs

### Bucle `for` para añadir la predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-020` (l.277) add_row, ifelse, is.na, last, nrow, tail

### Gráfica de la predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-021` (l.305) aes, c, geom_line, ggplot, if_else, is.na, labs, mutate, scale_color_manual, tail

### Ajuste de un ARIMA(1,1,0) — sin memoria del error (q = 0)  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-022` (l.326) ARIMA, model, pdq, report

### Cálculo del modelo e interpretación  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-023` (l.343) ARIMA, model, report

### Diagnóstico de residuos  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-024` (l.366) aedv_tabla_tests, aedv_tests_residuos, aes, geom_hline, geom_line, ggplot, labs, residuals

### Predicción con intervalos de confianza  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-025` (l.383) aedv_dibujar_prediccion, filter, forecast, labs, max

### ARIMA directo  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-026` (l.399) aedv_dibujar_arima, aedv_prediccion_arima

### Predicción STL + ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-027` (l.409) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima
- `O20-036` (l.621) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### La serie de Las Palmas de los últimos 20 años  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-028` (l.421) filter, is.na, max, select

### Relleno de los huecos con un modelo ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-029` (l.433) ARIMA, autoplot, interpolate, labs, model

### Aplicación de STL a la serie interpolada  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-030` (l.447) autoplot, components, labs, model, season, STL

### Lectura de los indicadores y serie de la renta media en Canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-031` (l.569) as_tibble, readRDS

### Predicción ARIMA sobre el logaritmo y diagnóstico  [referencias/otros/ejercicios/Entrega ejercicios tema 5/Entrega/Tema5LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O20-032` (l.577) as_tsibble, filter, select
- `O20-033` (l.586) ARIMA, log, model, report
- `O20-034` (l.593) aedv_dibujar_prediccion, forecast, labs
- `O20-035` (l.603) aedv_tabla_tests, aedv_tests_residuos, aes, geom_hline, geom_line, ggplot, labs, residuals

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Archivos/Tema6LaboratorioAlumno.Rmd]
- `O21-001` (l.24) 
- `O21-002` (l.33) library, require, source
- `O21-003` (l.62) 

### Lectura y preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Archivos/Tema6LaboratorioAlumno.Rmd]
- `O21-004` (l.85) as_tibble, case_when, mutate, paste0, readRDS, select, str_remove, year
- `O21-005` (l.98) distinct, filter, print, substr
- `O21-006` (l.105) distinct, filter, substr
- `O21-007` (l.112) filter, mutate, substr

### Mapas coropléticos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Archivos/Tema6LaboratorioAlumno.Rmd]
- `O21-008` (l.485) select, st_read, st_transform

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-001` (l.24) 
- `O22-002` (l.33) library, require, source
- `O22-003` (l.62) 

### Lectura y preprocesado de los datos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-004` (l.85) as_tibble, case_when, mutate, paste0, readRDS, select, str_remove, year
- `O22-005` (l.98) distinct, filter, print, substr
- `O22-006` (l.105) distinct, filter, substr
- `O22-007` (l.112) filter, mutate, substr

### Diagramas de barras interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-008` (l.126) arrange, factor, filter, group_by, mutate, sum, ungroup, unique
- `O22-009` (l.140) aes, as.character, c, coord_flip, createPalette, geom_col, ggplot, ggplotly, labs, scale_fill_manual, ...

### Gráficos circulares interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-010` (l.160) filter
- `O22-011` (l.169) add_pie, hide_legend, layout, plot_ly

### Gráficos de donuts interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-012` (l.186) filter
- `O22-013` (l.195) add_pie, hide_legend, layout, plot_ly

### Diagramas de cajas interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-014` (l.214) c, distinct, filter, left_join

### Diagramas de dispersión interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-015` (l.247) c, distinct, filter, if_else, left_join, mutate, pivot_wider, select
- `O22-016` (l.263) aes, geom_point, ggplot, ggplotly, labs, paste, round, scale_y_continuous, theme_bw

### Combinando gráficos interactivos con `subplot`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-017` (l.283) aes, geom_point, ggplot, ggplotly, labs, paste, round, scale_y_continuous, subplot, theme, ...

### Diagramas de barras con `hchart`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-018` (l.307) arrange, desc, filter, mutate, round
- `O22-019` (l.318) hc_title, hc_xAxis, hc_yAxis, hcaes, hchart, list

### Diagramas de dispersión con `hchart`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-020` (l.330) c, filter, mutate, round
- `O22-021` (l.341) hc_title, hc_tooltip, hc_xAxis, hc_yAxis, hcaes, hchart, list

### Gráficos de línea interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-022` (l.356) c, filter

### Gráficos de área  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-023` (l.393) aes, geom_col, ggplot, ggplotly, labs, scale_fill_manual, theme_bw

### Mapas de calor interactivos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-024` (l.409) filter, group_by, max, min, mutate, sum, ungroup
- `O22-025` (l.423) aes, element_text, geom_text, geom_tile, ggplot, ggplotly, labs, paste, round, scale_fill_gradient, ...

### La serie del VAB del comercio y turismo en Canarias  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-026` (l.442) as_tsibble, filter, select

### Predicción ARIMA interactiva  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-027` (l.453) aedv_prediccion_arima, c, n, slice
- `O22-028` (l.463) aedv_dibujar_arima_dinamico

### Predicción STL + ARIMA interactiva  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-029` (l.471) aedv_prediccion_stl_arima, c, n, slice
- `O22-030` (l.477) aedv_dibujar_stl_arima_dinamico

### Mapas coropléticos  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-031` (l.485) select, st_read, st_transform

### Mapa coroplético del VAB por habitante  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-032` (l.497) filter, left_join, select
- `O22-033` (l.509) addLegend, addPolygons, colorNumeric, lapply, leaflet, paste, round, setView

### Mapa coroplético del peso del comercio y turismo  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-034` (l.531) c, filter, mutate, pivot_wider, round, select
- `O22-035` (l.543) left_join
- `O22-036` (l.552) aedv_mapa_coropletico, lapply, paste

### Diagrama de barras animado con `plotly`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-037` (l.566) arrange, factor, filter, if_else, mutate
- `O22-038` (l.579) c, layout, levels, list, plot_ly

### Gráfico de líneas animado con `gganimate`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-039` (l.599) c, filter, mutate, pivot_wider, select
- `O22-040` (l.611) aes, animate, geom_line, geom_point, ggplot, labs, theme_bw, transition_reveal

### Diagrama de dispersión animado con `plotly`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-041` (l.628) arrange, c, filter, mutate, pivot_wider, select
- `O22-042` (l.641) animation_opts, c, layout, list, plot_ly

### Tablas interactivas con `DT`  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-043` (l.667) filter, left_join, pivot_wider, relocate, select
- `O22-044` (l.682) datatable, formatRound, list

### Formato condicional en tablas  [referencias/otros/ejercicios/Entrega ejercicios tema 6/Entrega/Tema6LaboratorioÁlvaroGinésGómezDelgado.Rmd]
- `O22-045` (l.699) c, datatable, formatRound, formatStyle, list, range, styleColorBar, styleInterval

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-001` (l.16) c, coalesce, distinct, left_join, library, mutate, names, readRDS, select, sort, ...
- `O23-002` (l.69) 
- `O23-003` (l.76) reactive
- `O23-004` (l.86) renderTable

### Evolución por sectores  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-005` (l.98) renderPlotly

### Valor por sector y año  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-006` (l.107) renderPlotly
- `O23-007` (l.121) 

### Diagrama de dispersión por países  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-008` (l.133) renderPlotly
- `O23-009` (l.147) 
- `O23-010` (l.154) reactive
- `O23-011` (l.162) renderTable, renderText
- `O23-012` (l.176) div, renderTable, tableOutput

### Predicción {data-height=400}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-013` (l.192) renderPlotly

### Remainder {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-014` (l.201) renderPlotly

### Tests de los residuos {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-015` (l.210) renderUI
- `O23-016` (l.223) 
- `O23-017` (l.230) reactive
- `O23-018` (l.240) renderTable

### Mapa coroplético  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7DashboardAlumno.Rmd]
- `O23-019` (l.252) renderLeaflet

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7LaboratorioAlumno.Rmd]
- `O24-001` (l.24) 
- `O24-002` (l.33) library, require, source
- `O24-003` (l.52) 

### Lectura de los datos y variables comunes a todas las páginas  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7LaboratorioAlumno.Rmd]
- `O24-004` (l.75) readRDS, theme_bw, theme_set
- `O24-005` (l.83) c, coalesce, distinct, left_join, mutate, select, st_read
- `O24-006` (l.97) names, select, sort, unique, year

### Controles de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Archivos/Tema7LaboratorioAlumno.Rmd]
- `O24-007` (l.110) c
- `O24-008` (l.191) 
- `O24-009` (l.236) 
- `O24-010` (l.327) 

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-001` (l.16) c, coalesce, distinct, left_join, library, mutate, names, readRDS, select, sort, ...
- `O25-002` (l.69) c, selectInput
- `O25-003` (l.91) filter, is.na, reactive, select
- `O25-004` (l.104) as.integer, filter, group_by, mutate, procesado_page_1, renderTable, select, slice_max, ungroup, year

### Evolución por sectores  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-005` (l.122) aes, facet_wrap, geom_line, ggplot, labs, paste, procesado_page_1, renderPlotly

### Valor por sector y año  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-006` (l.136) animation_slider, arrange, as.character, c, complete, factor, filter, if_else, is.na, layout, ...
- `O25-007` (l.170) selectInput

### Diagrama de dispersión por países  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-008` (l.214) aes, c, drop_na, filter, geom_point, geom_smooth, ggplot, ggplotly, labs, paste0, ...
- `O25-009` (l.250) c, selectInput
- `O25-010` (l.288) aedv_prediccion_arima, aedv_prediccion_stl_arima, as_tsibble, filter, is.na, mutate, reactive, select, year
- `O25-011` (l.307) aedv_arima_accuracy, procesado_page_3, renderTable, renderText
- `O25-012` (l.325) as.character, as.integer, as_tibble, div, if_else, is.na, mutate, paste0, procesado_page_3, renderTable, ...

### Predicción {data-height=400}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-013` (l.347) aedv_dibujar_arima_dinamico, aedv_dibujar_stl_arima_dinamico, paste0, procesado_page_3, renderPlotly

### Remainder {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-014` (l.362) aedv_residuos, aes, geom_hline, geom_line, ggplot, ggplotly, labs, paste, procesado_page_3, renderPlotly

### Tests de los residuos {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-015` (l.377) aedv_residuos, aedv_tabla_tests, aedv_tests_residuos, paste, procesado_page_3, renderUI
- `O25-016` (l.393) selectInput
- `O25-017` (l.423) filter, is.na, reactive, select, year
- `O25-018` (l.437) arrange, procesado_page_4, renderTable, select

### Mapa coroplético  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7DashboardAlumno.Rmd]
- `O25-019` (l.451) aedv_mapa_coropletico, c, format, if_else, is.na, left_join, paste0, procesado_page_4, renderLeaflet, round

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-001` (l.24) 
- `O26-002` (l.33) library, require, source
- `O26-003` (l.52) 

### Lectura de los datos y variables comunes a todas las páginas  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-004` (l.75) readRDS, theme_bw, theme_set
- `O26-005` (l.83) c, coalesce, distinct, left_join, mutate, select, st_read
- `O26-006` (l.97) names, select, sort, unique, year

### Controles de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-007` (l.110) c
- `O26-013` (l.191) 
- `O26-016` (l.236) 
- `O26-023` (l.327) 

### Filtrado de los datos de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-008` (l.117) filter, is.na, select
- `O26-024` (l.335) filter, is.na, select, year

### Tabla del Total en el último año disponible  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-009` (l.130) as.integer, filter, group_by, mutate, procesado_page_1, select, slice_max, ungroup, year

### Evolución de cada sector  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-010` (l.142) aes, facet_wrap, geom_line, ggplot, ggplotly, labs, paste, procesado_page_1

### Valor por sector y año, animado  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-011` (l.157) arrange, as.character, complete, factor, filter, if_else, is.na, mutate, procesado_page_1, replace_na, ...
- `O26-012` (l.173) animation_slider, c, layout, list, max, min, paste, paste0, plot_ly

### Tabla del diagrama de dispersión  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-014` (l.200) c, drop_na, filter, pivot_wider, select, year

### Diagrama de dispersión con la recta de regresión  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-015` (l.214) aes, c, geom_point, geom_smooth, ggplot, ggplotly, labs, paste0, round, scale_colour_manual, ...

### Serie y predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-017` (l.245) aedv_prediccion_arima, aedv_prediccion_stl_arima, as_tsibble, filter, is.na, mutate, select, year

### Métricas de ajuste ARIMA  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-018` (l.266) 

### Tabla de la serie y la predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-019` (l.280) as.character, as.integer, as_tibble, if_else, is.na, mutate, paste0, procesado_page_3, round, select

### Gráfico de la predicción  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-020` (l.292) aedv_dibujar_arima_dinamico, aedv_dibujar_stl_arima_dinamico, paste0, procesado_page_3

### Gráfico del remainder  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-021` (l.304) aedv_residuos, aes, geom_hline, geom_line, ggplot, ggplotly, labs, paste, procesado_page_3

### Tabla de los tests de los residuos  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-022` (l.316) aedv_residuos, aedv_tabla_tests, aedv_tests_residuos, paste, procesado_page_3

### Tabla del valor por país  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-025` (l.348) arrange, procesado_page_4, select

### Mapa coroplético  [referencias/otros/ejercicios/Entrega ejercicios tema 7/Entrega/Tema7LaboratorioAlumno.Rmd]
- `O26-026` (l.356) aedv_mapa_coropletico, c, format, if_else, is.na, left_join, paste0, procesado_page_4, round

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-001` (l.18) 
- `O27-002` (l.24) as_tibble, c, case_when, library, mutate, readRDS, select, setdiff, sort, source, ...
- `O27-003` (l.69) 
- `O27-004` (l.78) 
- `O27-005` (l.85) reactive
- `O27-006` (l.95) renderTable

### Diagrama de dispersión y recta de regresión {data-height=400}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-007` (l.107) renderPlotly

### Error de la recta de regresión {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-008` (l.117) renderPlotly

### Análisis del ajuste por la recta de regresión {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-009` (l.126) renderUI
- `O27-010` (l.139) 
- `O27-011` (l.147) reactive

### Originales  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-012` (l.169) renderTable

### Tipificados  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-013` (l.178) renderTable

### Correlación  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-014` (l.187) renderPlotly

### PC's  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-015` (l.196) renderTable

### Loadings  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-016` (l.205) fillCol, plotlyOutput, renderPlotly

### Varianza  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-017` (l.223) renderPlotly

### Biplot  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-018` (l.232) renderPlotly

### k-means  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoDashboardTema8.Rmd]
- `O27-019` (l.241) renderPlotly

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoEnunciadoTema8.Rmd]
- `O28-001` (l.24) 
- `O28-002` (l.33) library, require, source
- `O28-003` (l.48) kable, knit_print

### Lectura de los datos y variables comunes a todas las páginas  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoEnunciadoTema8.Rmd]
- `O28-004` (l.75) as_tibble, case_when, mutate, readRDS, select, theme_bw, theme_set, year
- `O28-005` (l.89) c, setdiff, sort, unique

### Controles de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Archivos/AlumnoEnunciadoTema8.Rmd]
- `O28-006` (l.102) 
- `O28-007` (l.230) 

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-001` (l.18) 
- `O29-002` (l.24) as_tibble, c, case_when, library, mutate, readRDS, select, setdiff, sort, source, ...
- `O29-003` (l.69) selectInput
- `O29-004` (l.105) checkboxInput
- `O29-005` (l.122) aedv_lambda_optimo, aedv_yeo_johnson, aedv_yeojohnson_lambda, c, drop_na, filter, group_by, list, mutate, pivot_wider, ...
- `O29-006` (l.174) add_row, as.character, c, cor, nrow, procesado_page_1, renderTable, round, tibble

### Diagrama de dispersión y recta de regresión {data-height=400}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-007` (l.201) aes, c, element_text, geom_point, geom_smooth, ggplot, ggplotly, labs, paste0, procesado_page_1, ...

### Error de la recta de regresión {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-008` (l.228) aedv_lm_error_grafico, procesado_page_1, renderPlotly

### Análisis del ajuste por la recta de regresión {data-height=250}  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-009` (l.241) aedv_lm_analisis, aedv_tabla_lm, procesado_page_1, renderUI
- `O29-010` (l.257) c, checkboxInput, selectInput
- `O29-011` (l.291) abs, across, aedv_yeo_johnson, aedv_yeojohnson_lambda, apply, column_to_rownames, drop_na, everything, filter, group_by, ...

### Originales  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-012` (l.341) procesado_atributos_page_2, renderTable, round

### Tipificados  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-013` (l.351) procesado_normalizada_page_2, renderTable, round, scale

### Correlación  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-014` (l.362) aedv_matriz_correlacion, cor, paste0, procesado_normalizada_page_2, renderPlotly

### PC's  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-015` (l.374) procesado_pca_page_2, renderTable, round

### Loadings  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-016` (l.384) aedv_pca_loadings_grafico, fillCol, ggplotly, plotlyOutput, procesado_pca_page_2, renderPlotly

### Varianza  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-017` (l.404) aedv_pca_varianza_grafico, ggplotly, paste0, procesado_pca_page_2, renderPlotly

### Biplot  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-018` (l.415) aedv_pca_biplot, intersect, paste0, procesado_pca_page_2, renderPlotly, rownames

### k-means  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoDashboardTema8.Rmd]
- `O29-019` (l.427) aedv_kmeans, aedv_kmeans_grafico, as.numeric, intersect, paste0, procesado_pca_page_2, renderPlotly, rownames

### (inicio)  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-001` (l.24) 
- `O30-002` (l.33) library, require, source
- `O30-003` (l.48) kable, knit_print

### Lectura de los datos y variables comunes a todas las páginas  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-004` (l.75) as_tibble, case_when, mutate, readRDS, select, theme_bw, theme_set, year
- `O30-005` (l.89) c, setdiff, sort, unique

### Controles de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-006` (l.102) 
- `O30-011` (l.230) 

### Datos de la página  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-007` (l.113) aedv_lambda_optimo, aedv_yeo_johnson, aedv_yeojohnson_lambda, c, drop_na, filter, group_by, list, mutate, pivot_wider, ...

### Diagrama de dispersión con la recta de regresión  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-008` (l.186) aes, c, element_text, geom_point, geom_smooth, ggplot, ggplotly, labs, paste0, procesado_page_1, ...

### Error de la recta de regresión  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-009` (l.209) aedv_lm_error_grafico, procesado_page_1

### Análisis del ajuste por la recta de regresión  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-010` (l.219) aedv_lm_analisis, aedv_tabla_lm, procesado_page_1

### Tabla de atributos  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-012` (l.239) column_to_rownames, drop_na, filter, group_by, pivot_wider, select, slice_max, ungroup

### Tabla de atributos normalizada  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-013` (l.268) across, aedv_yeo_johnson, aedv_yeojohnson_lambda, everything, mutate, procesado_atributos_page_2

### Componentes principales  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-014` (l.283) abs, apply, prcomp, procesado_normalizada_page_2, sign, sweep, which.max

### Pestaña de los atributos originales  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-015` (l.297) procesado_atributos_page_2, round

### Pestaña de los atributos tipificados  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-016` (l.304) procesado_normalizada_page_2, round, scale

### Pestaña de la matriz de correlación  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-017` (l.312) aedv_matriz_correlacion, cor, paste0, procesado_normalizada_page_2

### Pestaña de las componentes principales  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-018` (l.321) procesado_pca_page_2, round

### Pestaña de los loadings  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-019` (l.328) aedv_pca_loadings_grafico, ggplotly, procesado_pca_page_2
- `O30-020` (l.333) aedv_pca_loadings_grafico, ggplotly, procesado_pca_page_2

### Pestaña de la varianza explicada  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-021` (l.340) aedv_pca_varianza_grafico, ggplotly, paste0, procesado_pca_page_2

### Pestaña del biplot  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-022` (l.348) aedv_pca_biplot, intersect, paste0, procesado_pca_page_2, rownames

### Pestaña del k-means  [referencias/otros/ejercicios/Entrega ejercicios tema 8/Entrega/AlumnoEnunciadoTema8.Rmd]
- `O30-023` (l.357) aedv_kmeans, aedv_kmeans_grafico, as.numeric, intersect, paste0, procesado_pca_page_2, rownames

### (inicio)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-001` (l.24) 
- `O31-002` (l.33) library, require, source
- `O31-003` (l.52) 

### Lectura y preprocesado de los datos  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-004` (l.72) arrange, as_tibble, mutate, readRDS, rename, select, str_remove, str_replace, unique, yearquarter

### La serie de ocupados en Canarias  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-005` (l.203) as_tsibble, filter, select

### Serie anual de los ocupados en Canarias  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-006` (l.346) as_tibble, filter, group_by, mean, mutate, n, summarise, year
- `O31-007` (l.358) as_tsibble, filter, select
- `O31-008` (l.367) autoplot, labs

### Bucle `for` con la fórmula del modelo para la serie anual de Canarias  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-009` (l.377) as_tibble, mutate, nrow

### Modelo ARIMA y diagnóstico de los residuos para Canarias (0,5 puntos)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/ExamenParcial1PruebaAlumno.Rmd]
- `O31-010` (l.536) readRDS

### (inicio)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-001` (l.57) options, Sys.setenv
- `O32-002` (l.69) library, require, source, theme_gray, theme_set
- `O32-003` (l.90) as_tibble, c, filter, read_csv, select
- `O32-004` (l.100) as_tsibble
- `O32-005` (l.105) autoplot, labs

### Estacionalidad  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-006` (l.158) as.Date, as_tibble, filter, is.na, paste, read.px, tsibble, word, yearmonth
- `O32-007` (l.172) autoplot, labs

### Cada año, una curva (`gg_season`)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-008` (l.185) gg_season

### Evolución por mes (`gg_subseries`)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-009` (l.194) gg_subseries

### Descomposición STL  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-010` (l.213) autoplot, components, model, season, STL

### Diagnóstico de residuos de la descomposición STL  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-011` (l.226) components, model, season, STL
- `O32-012` (l.232) aes, geom_line, ggplot, labs
- `O32-013` (l.241) c, kable, rep, tibble

### Resultados tests diagnósticos  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-014` (l.256) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Predicción ARIMA: la intuición  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-015` (l.270) autoplot, filter, labs, select

### Bucle `for` para implementar fórmula  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-016` (l.285) as_tibble, mutate, nrow

### Dato real frente al modelo  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-017` (l.307) aes, c, filter, geom_line, ggplot, is.na, labs, scale_color_manual

### El error del modelo y su diagnóstico  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-018` (l.322) aes, expression, filter, geom_hline, geom_line, ggplot, hat, is.na, labs
- `O32-019` (l.330) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Bucle `for` para añadir predicción  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-020` (l.343) add_row, ifelse, is.na, last, nrow, tail

### Gráfica de la predicción  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-021` (l.372) aes, c, filter, geom_line, ggplot, if_else, is.na, labs, mutate, paste, ...

### Modelo ARIMA con términos de error  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-022` (l.400) as_tibble, ifelse, is.na, mutate, nrow

### Dato real frente al modelo con términos de error  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-023` (l.419) aes, c, filter, geom_line, ggplot, is.na, labs, scale_color_manual

### El error del modelo con términos de error y su diagnóstico  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-024` (l.432) aes, expression, filter, geom_hline, geom_line, ggplot, hat, is.na, labs
- `O32-025` (l.440) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Bucle `for` para añadir predicción con términos de error  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-026` (l.452) add_row, ifelse, is.na, last, nrow, tail

### Gráfica de la predicción con términos de error  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-027` (l.483) aes, c, filter, geom_line, ggplot, if_else, is.na, labs, mutate, paste, ...

### Formulación del modelo ARIMA  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-028` (l.527) aedv_derivada, autoplot, wrap_plots

### Ajuste de un ARIMA(1,2,0) — sin memoria del error (q = 0)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-029` (l.557) ARIMA, model, pdq, report

### Ajuste de un ARIMA(1,2,2) — con memoria del error (q = 2)  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-030` (l.580) ARIMA, model, pdq, report

### Cálculo modelos e interpretación  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-031` (l.635) ARIMA, model, report

### El error de ajuste del modelo ARIMA  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-032` (l.660) ARIMA, model, report

### Métricas de error de ajuste ARIMA  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-033` (l.688) aedv_arima_accuracy, aedv_prediccion_arima

### Diagnóstico de residuos  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-034` (l.708) aes, geom_hline, geom_line, ggplot, labs
- `O32-035` (l.716) aedv_tabla_tests, aedv_tests_residuos, mutate, replace

### Predicción con intervalos de confianza  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-036` (l.725) ARIMA, model
- `O32-037` (l.734) aedv_dibujar_prediccion, filter, labs

### Predicción a 2 años: pasajeros a Canarias  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-038` (l.747) aedv_dibujar_prediccion, as.Date, filter, labs, yearmonth

### Transformación de la serie: `log()`  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-039` (l.764) as_tsibble, read_csv
- `O32-040` (l.769) ARIMA, forecast, model
- `O32-041` (l.774) aedv_dibujar_prediccion, geom_hline, labs

### ARIMA sobre `log(nacimientos)`  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-042` (l.783) ARIMA, log, model, report
- `O32-043` (l.793) aedv_dibujar_prediccion, labs

### Predicción combinando STL y ARIMA  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-044` (l.807) as_tsibble, filter, readRDS, select, url
- `O32-045` (l.814) aedv_dibujar_arima, aedv_prediccion_arima
- `O32-046` (l.833) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### STL + ARIMA para series estacionales  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-047` (l.846) aedv_dibujar_stl_arima, aedv_prediccion_stl_arima

### Relleno de huecos y datos anómalos  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-048` (l.862) as.Date, as_tibble, as_tsibble, autoplot, labs, mutate, paste0, read_csv, yearmonth
- `O32-049` (l.873) as.Date, autoplot, fill_gaps, filter, labs

### Relleno del hueco  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-050` (l.885) autoplot, group_by, labs, mutate, na.approx, ungroup
- `O32-051` (l.895) ARIMA, autoplot, interpolate, labs, model

### Aplicación STL a las series interpoladas  [referencias/otros/examenes/ExamenParcial1PruebaConSoluciones/Presentación_Tema5_SeriesTemporales.Rmd]
- `O32-052` (l.905) as_tibble, as_tsibble, group_by, sum, summarise, ungroup
- `O32-053` (l.914) autoplot, components, labs, model, mutate, na.approx, STL
- `O32-054` (l.923) ARIMA, autoplot, components, interpolate, labs, model, STL

### (inicio)  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-001` (l.24) 
- `O33-002` (l.30) as_tibble, bind_rows, c, case_when, distinct, filter, left_join, library, mutate, paste, ...
- `O33-003` (l.151) 
- `O33-004` (l.158) reactive
- `O33-005` (l.165) renderUI
- `O33-006` (l.172) renderTable

### Predicción {data-height=400}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-007` (l.184) renderPlotly

### Error del ajuste (ARIMA) o remainder de la descomposición STL (STL + ARIMA) {data-height=250}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-008` (l.193) renderPlotly

### Tests de ruido blanco {data-height=250}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-009` (l.202) renderUI
- `O33-010` (l.215) 
- `O33-011` (l.224) 
- `O33-012` (l.231) reactive
- `O33-013` (l.241) renderTable

### Diagrama de dispersión y recta de regresión {data-height=400}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-014` (l.253) renderPlotly

### Error de la recta de regresión {data-height=250}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-015` (l.263) renderPlotly

### Análisis del ajuste por la recta de regresión {data-height=250}  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-016` (l.272) renderUI
- `O33-017` (l.285) 
- `O33-018` (l.293) reactive

### Originales  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-019` (l.315) renderTable

### Tipificados  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-020` (l.324) renderTable

### Correlación  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-021` (l.333) renderPlotly

### PC's  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-022` (l.342) renderTable

### Loadings  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-023` (l.351) fillCol, plotlyOutput, renderPlotly

### Varianza  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-024` (l.369) renderPlotly

### Biplot  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-025` (l.378) renderPlotly

### k-means  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoDashboardP2P.Rmd]
- `O33-026` (l.387) renderPlotly

### (inicio)  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoEnunciadoP2P.Rmd]
- `O34-001` (l.24) 
- `O34-002` (l.33) library, require, source
- `O34-003` (l.52) kable, knit_print

### Lectura de los datos y variables comunes a todas las páginas  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoEnunciadoP2P.Rmd]
- `O34-004` (l.79) as_tibble, c, case_when, filter, mutate, paste0, readRDS, select, str_remove, substr, ...
- `O34-005` (l.102) c, distinct, filter, pull, setdiff, sort, substr, unique
- `O34-006` (l.135) bind_rows, c, filter, left_join, mutate, paste, rename, select, sort, unique

### Controles de la página  [referencias/otros/examenes/ExamenParcial2PruebaConSoluciones/AlumnoEnunciadoP2P.Rmd]
- `O34-007` (l.172) 
- `O34-008` (l.275) 
- `O34-009` (l.403) 

