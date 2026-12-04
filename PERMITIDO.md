# PERMITIDO.md — Qué código se puede usar en este proyecto

## 1. Regla de oro
**Solo se usa código que ya existe en la biblioteca de referencia.** No vale "lo que sé de R", ni StackOverflow, ni ejemplos de internet, ni paquetes o funciones nuevos. Se **adapta** (nombres de variables, datos, etiquetas, parámetros), no se reinventa.

Fuentes permitidas, por orden de preferencia (si dos difieren, manda la de arriba):
1. **El libro AEDV**: el HTML del libro está actualmente en `referencias/book/` (entrada: `referencias/book.html`). El generador de índices, cuando se prepare, espera una copia congelada en `referencias/libro_html/` y extrae ejemplos a `referencias/libro/*.R`.
2. **Otros proyectos del curso**: en esta copia están organizados en `referencias/DashboardEjemplos/`, `referencias/ejercicios/` y `referencias/examenes/`. El generador espera los ficheros `.Rmd`/`.R` preparados en `referencias/otros/`; esa carpeta no está presente todavía.
3. **Funciones `aedv_*`** del material de la asignatura (p. ej. `aedv_incluir_dataset()`, `aedv_residuos()`): se usan tal cual, nunca se reescriben.
4. **Plantillas de estructura** (modelo de memoria, `Memoria/estilos.css`): mandan en la *estructura y formato* de la memoria. Si una plantilla y el libro difieren en *código*, manda el libro.

## 2. Procedimiento antes de escribir cualquier chunk
1. Identifica qué hace falta (usa el mapa de la sección 5).
2. **Busca el ejemplo**: cuando exista, usa `grep -i "palabra" referencias/INDICE.md` (o Ctrl+F). Cada ejemplo tiene un ID: `L05-012` (libro, capítulo 5) u `O03-004` (otros proyectos). En el estado actual de esta copia, `INDICE.md` todavía no está generado.
3. Abre el ejemplo (`referencias/libro/NN_*.R`, busca `[ID]`; o el fichero y línea que indique el índice), **cópialo y adáptalo**. Antes hay que preparar las entradas que espera `extraer_referencias.R` (`referencias/libro_html/` y `referencias/otros/`); los materiales incluidos están ahora en `referencias/book/`, `DashboardEjemplos/`, `ejercicios/` y `examenes/`.
4. Cita la fuente en el chunk con un comentario `# BASE:` (uno o varios IDs separados por comas):

```r
# BASE: L05-012, L06-031
fit <- datos |> model(arima = ARIMA(valor))
```
5. Ejecuta `Rscript check.R estatico T##`.

Un chunk de cuatro o más líneas de código que llame a funciones fuera de R base **debe** llevar `# BASE:`. Los chunks de `setup` están exentos.

## 3. Qué comprueba `check.R` (mecánicamente)
| Comprobación | Fallo si… |
|---|---|
| Paquetes | se carga o llama (`library`, `pkg::fun`) un paquete que no está en la lista de la sección 4 |
| Funciones | se llama a una función (fuera de R base y de las `aedv_*`) que **no aparece en ningún ejemplo** del libro u otros proyectos |
| Procedencia | un chunk no trivial no tiene `# BASE:`, cita un ID que no existe, o menos del 50 % de sus funciones aparecen en los ejemplos citados |
| Prohibidos | `install.packages()`, `setwd()`, rutas absolutas, imágenes por URL, `source()` desde URL |

Estas comprobaciones necesitan que existan `referencias/INDICE.csv` y `referencias/FUNCIONES_PERMITIDAS.txt`. `extraer_referencias.R` documenta cómo generarlos; no hay `referencias/README.md` en esta copia. El script espera `referencias/libro_html/` y `referencias/otros/`, que deben prepararse a partir del material incluido. Sin los índices, `check.R` avisa `REF` y no aplica la comprobación de procedencia.

## 4. Paquetes permitidos
Un paquete de la lista **no autoriza todas sus funciones**: solo las que aparecen en los ejemplos de referencia.

<!-- PAQUETES:INICIO -->
## Del curso
arrow, bookdown, curl, devtools, DT, factoextra, flexdashboard, fpp3, GGally, gganimate, ggplot2, ggrepel, gifski, googlesheets4, gt, highcharter, htmltools, janitor, jsonlite, kableExtra, knitr, leaflet, lmtest, MASS, naniar, openxlsx, patchwork, plotly, Polychrome, pxR, RColorBrewer, rmarkdown, scales, sf, shiny, skimr, tidyverse, urca, wordcloud, zoo, utils (base)

## Para catálogos de datasets
eurostat, httr, ineapir, istacr, mapSpain, ncdf4, terra, wbstats, xml2

## Componentes de metapaquetes
- tidyverse: dplyr, tidyr, readr, purrr, tibble, stringr, forcats, lubridate, ggplot2
- fpp3: tsibble, tsibbledata, fable, feasts, fabletools, lubridate

## Paquetes base de R
stats, graphics, grDevices, utils, methods, datasets, tools, grid, parallel, compiler, splines, stats4
<!-- PAQUETES:FIN -->

(Fuente: libro, sección 1.4 "Librerías de R utilizadas en el curso".)

## 5. Mapa: necesito… → dónde buscar en el libro
Base: `https://lalvarezmat.github.io/AEDV-libro/` + la ruta de la tabla. La copia local del libro está en `referencias/book/`. Para el código exacto, usa `referencias/INDICE.md` una vez generado.

| Necesito (criterio) | Sección | Ruta |
|---|---|---|
| Leer/guardar RDS, exportar datos | 3.2 Formato RDS · 3.4 Exportación de datos | `datos.html#formato-rds` |
| Filtrar, agrupar, joins, formato largo/ancho | 3.3 Transformación de datos | `datos.html#transformación-de-datos` |
| NA, duplicados, outliers, calidad (D2) | 3.4 Calidad de los datos | `datos.html#calidad-datos` |
| Barras / barras agrupadas (E5) | 4.3 · 4.4 | `visualizacion-estatica.html#diagramas-de-barras` · `#geom-bar-agrupadas` |
| Disco y donut (E5) | 4.5 · 4.6 | `visualizacion-estatica.html#gráficos-circulares` · `#gráficos-de-donuts` |
| Diagramas de caja (E5) | 4.8 | `visualizacion-estatica.html#geom-box` |
| HeatMap (E5) | 4.16 | `visualizacion-estatica.html#heatmap` |
| Dispersión, ggpairs, líneas, área | 4.9–4.12 | `visualizacion-estatica.html#geom-point` … |
| Etiquetas, anotaciones, themes, colores (E2) | 4.14 · 4.18 · 4.19 | `visualizacion-estatica.html#anotaciones-y-etiquetas-en-los-gráficos` |
| **Gráfico pulido de referencia** (E2) | 4.20 | `visualizacion-estatica.html#un-gráfico-pulido-de-referencia` |
| Tablas `gt` | 4.21 | `visualizacion-estatica.html#una-tabla-pulida-de-referencia-gt` |
| tsibble, visualización, estacionalidad, ACF | 5.1–5.5 | `series-temporales.html#los-objetos-tsibble` … |
| Descomposición STL | 5.6 | `series-temporales.html#descomposicion` |
| ETS | 5.8 | `series-temporales.html#suavizado-exponencial-ets` |
| **ARIMA** (F3) y residuos | 5.9 | `series-temporales.html#el-modelo-arima` |
| STL + ARIMA, comparación, validación cruzada | 5.11–5.13 | `series-temporales.html#stl-arima` · `#comparacion-modelos` · `#cv-temporal` |
| Huecos y outliers en series | 5.14 | `series-temporales.html#rellenar-huecos` |
| Guía práctica series | 5.15 | `series-temporales.html#guia-practica` |
| Gráficas interactivas (E3): barras, circulares, donuts, cajas, dispersión | 6.1–6.5 | `visualizacion-dinamica.html#diagramas-de-barras-interactivos` … |
| `subplot`, `highcharter`, líneas, series interactivas | 6.6–6.10 | `visualizacion-dinamica.html#combinando-gráficos-interactivos-con-subplot` … |
| HeatMap interactivo | 6.9 | `visualizacion-dinamica.html#mapas-de-calor-interactivo` |
| Mapas `leaflet` | 6.11 | `visualizacion-dinamica.html#mapas-interactivos-con-leaflet` |
| **Mapas coropléticos** (F4) y España por CCAA | 6.13 | `visualizacion-dinamica.html#mapas-coropléticos` |
| Tablas dinámicas (DT) | 6.15 | `visualizacion-dinamica.html#visualización-dinámica-de-tablas` |
| Estructura y diseño de dashboards (F1) | 7.1 · 7.2 | `cuadros-de-mando-dashboards.html#la-estructura-de-un-cuadro-de-mando` |
| Reactividad, Inputs (F7) | 7.4 | `cuadros-de-mando-dashboards.html#funciones-reactivas-y-procesado-de-datos` |
| Dashboard completo, hchart, leaflet | 7.5–7.7 | `cuadros-de-mando-dashboards.html#ejemplo-organización-cuadro-de-mandos-completo` |
| Datos multidimensionales, interfaz dependiente | 7.9 | `cuadros-de-mando-dashboards.html#exploración-de-datos-multidimensionales` |
| Predicción de series en dashboard (F3) | 7.10 | `cuadros-de-mando-dashboards.html#predicción-de-series-temporales` |
| Elección de atributos (D4) | 8.2 | `analisis-atributos.html#eleccion-atributos` |
| **Yeo-Johnson** (F5) | 8.4 | `analisis-atributos.html#yeo-johnson-color` |
| **Matriz de correlación** (F6) | 8.5 | `analisis-atributos.html#la-matriz-de-correlación` |
| **PCA** (F6) y k-means | 8.6 · 8.7 | `analisis-atributos.html#análisis-de-componentes-principales-pca` · `#mas-alla-acp` |
| Guía práctica atributos | 8.8 | `analisis-atributos.html#guia-practica-atributos` |
| Sintaxis Rmd, estructura de la memoria (C3, C4) | Apéndice 1 | `apendice-markdown.html#el-modelo-de-memoria-del-proyecto` |

## 6. Si no encuentras un ejemplo
No improvises.
1. Busca con otros términos (nombre de la función, del gráfico, del paquete) en `referencias/INDICE.md`, si ya está generado.
2. Combina dos ejemplos (cita ambos IDs en `# BASE:`).
3. Si sigue sin haber ejemplo: anota en `ERRORES.md` una entrada `SIN EJEMPLO: <qué necesitabas>`, marca la tarea `bloqueada` y pregunta al alumno.
4. **Solo el alumno** puede aprobar una excepción añadiendo la función a `referencias/EXCEPCIONES_FUNCIONES.txt` (una por línea, con un comentario `#` con el motivo y la fecha). Ese fichero aún no está incluido en esta copia; los agentes no lo crean ni lo editan. Los agentes tampoco modifican los materiales originales de `referencias/`.

## 7. Prohibido siempre
- `install.packages()` en el Rmd (el Rmd no instala nada), `setwd()`, rutas absolutas (`C:/`, `H:\`, `/home/...`).
- Imágenes por URL externa (la portada es un fichero local).
- Datos que no sean RDS en la entrega (CSV/XLSX solo como origen documentado).
- Paquetes fuera de la lista (p. ej. `ggthemes`, `echarts4r`, `reactable`, `car`, `forecast`, `prophet`, `tmap`).
- Código copiado de fuera de la biblioteca de referencia.

## 8. Funciones especiales (permitidas pero no usadas por defecto)

Estas funciones están aprobadas para **Anexo II** (lectura de hoja de dedicación G1 en Google Sheets, datos del alumno que no se almacenan en RDS), pero **no se usan por defecto** en el proyecto del alumno:

- `gs4_deauth()` — evita que R pida autenticarse con una cuenta de Google (para hojas públicas).
- `read_sheet()` — lee una hoja de cálculo de Google Sheets.

Ambas funciones pertenecen al paquete `googlesheets4`, que está en la lista de paquetes permitidos.

(Línea base: O15-007 en `referencias/otros/ejercicios/Entrega ejercicios tema 3 Parte2/Archivos/Tema3AulaAlumno2.Rmd`)

## Estado de las rutas de referencia en esta copia

La estructura real de `referencias/` contiene `book/`, `DashboardEjemplos/`, `ejercicios/`, `examenes/`, `book.html` y `utilidades.R`. No contiene todavía `libro_html/`, `libro/`, `otros/`, `INDICE.md`, `INDICE.csv`, `FUNCIONES_PERMITIDAS.txt`, `EXCEPCIONES_FUNCIONES.txt` ni `VERSION.md`. Estas son rutas/artefactos previstos por `extraer_referencias.R`, no contenido que deba darse por existente. El script espera que se preparen `libro_html/` y `otros/` antes de generar los índices.
