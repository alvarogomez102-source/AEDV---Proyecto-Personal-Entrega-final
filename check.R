#!/usr/bin/env Rscript
# check.R - Comprobaciones automaticas del proyecto AEDV (ASCII a proposito, para evitar problemas de codificacion)
#
# Uso:  Rscript check.R estatico [T##] [ruta.Rmd]   rapido, sin knit
#       Rscript check.R completo [T##] [ruta.Rmd]   estatico + knit de la memoria + analisis del HTML
# Salida: codigo 0 = sin fallos, 1 = hay fallos (los avisos no hacen fallar).
# Los fallos se anaden solos a ERRORES.md. Ejecutar siempre desde la RAIZ del repositorio.

# ---------------- CONFIGURACION (editar) ----------------
PREFIJO_ALUMNO    <- "ÁlvaroGinés_GómezDelgado3"   # CAMBIAR: p.ej. "NombreApellido1". Los Rmd/html deben empezar asi.
FICHERO_PERMITIDO <- "PERMITIDO.md"
FICHERO_ERRORES   <- "ERRORES.md"
IGNORAR_RUTAS     <- c("DatasetSelection", "Memoria2")   # expresiones regulares de rutas a ignorar (material del curso)
REF_INDICE        <- file.path("referencias", "INDICE.csv")                  # generado por extraer_referencias.R
REF_FUNCS         <- file.path("referencias", "FUNCIONES_PERMITIDAS.txt")    # generado por extraer_referencias.R
REF_EXCEPC        <- file.path("referencias", "EXCEPCIONES_FUNCIONES.txt")   # SOLO la edita el alumno
UMBRAL_BASE       <- 0.5   # fraccion minima de funciones del chunk que deben aparecer en los ejemplos citados en '# BASE:' 
# --------------------------------------------------------

args    <- commandArgs(trailingOnly = TRUE)
modo    <- if (length(args) >= 1) args[1] else "estatico"
tarea   <- if (length(args) >= 2) args[2] else "T??"
rmd_arg <- if (length(args) >= 3) args[3] else NA_character_

fallos <- character(); avisos <- character(); oks <- 0L
fallo <- function(id, msg) fallos <<- c(fallos, paste0("[FALLO] ", id, ": ", msg))
aviso <- function(id, msg) avisos <<- c(avisos, paste0("[AVISO] ", id, ": ", msg))
bien  <- function() oks <<- oks + 1L
chk   <- function(cond, id, msg) { if (isTRUE(cond)) bien() else fallo(id, msg) }

norm <- function(x) {
  x <- enc2utf8(x)
  tolower(chartr("\u00e1\u00e9\u00ed\u00f3\u00fa\u00fc\u00f1\u00c1\u00c9\u00cd\u00d3\u00da\u00dc\u00d1",
                 "aeiouunAEIOUUN", x))
}
leer <- function(f) enc2utf8(readLines(f, warn = FALSE, encoding = "UTF-8"))

# ---- paquetes permitidos (PERMITIDO.md es la unica fuente de verdad) ----
leer_permitidos <- function() {
  if (!file.exists(FICHERO_PERMITIDO)) { fallo("CFG", "no existe PERMITIDO.md en la raiz"); return(character()) }
  l <- leer(FICHERO_PERMITIDO)
  ini <- grep("PAQUETES:INICIO", l, fixed = TRUE); fin <- grep("PAQUETES:FIN", l, fixed = TRUE)
  if (!length(ini) || !length(fin)) { fallo("CFG", "PERMITIDO.md sin los marcadores PAQUETES:INICIO / PAQUETES:FIN"); return(character()) }
  l <- l[(ini[1] + 1):(fin[1] - 1)]
  l <- l[!grepl("^#", l) & !grepl("^\\s*<!--", l)]
  l <- sub("^\\s*-\\s*[A-Za-z0-9.]+:", "", l)
  t <- unlist(strsplit(l, "[,[:space:]()]+"))
  unique(t[grepl("^[A-Za-z][A-Za-z0-9.]*$", t)])
}
permitidos <- leer_permitidos()

# ---- parseo de Rmd: separa chunks de texto ----
parsear <- function(lines) {
  chunks <- list(); texto <- character(); dentro <- FALSE; cur <- character(); ini <- NA; hdr <- ""
  for (i in seq_along(lines)) {
    l <- lines[i]
    if (!dentro && grepl("^\\s*`{3,}\\s*\\{", l, perl = TRUE)) {
      dentro <- TRUE; ini <- i; hdr <- l; cur <- character(); next
    }
    if (dentro && grepl("^\\s*`{3,}\\s*$", l, perl = TRUE)) {
      chunks[[length(chunks) + 1]] <- list(start = ini, header = hdr, code = cur); dentro <- FALSE; next
    }
    if (dentro) cur <- c(cur, l) else texto <- c(texto, l)
  }
  list(chunks = chunks, texto = texto)
}

paquetes_en <- function(code) {
  code <- code[!grepl("^\\s*#", code)]
  m1 <- unlist(regmatches(code, gregexpr("(library|require|requireNamespace|loadNamespace)\\(\\s*[\"']?[A-Za-z][A-Za-z0-9.]*", code, perl = TRUE)))
  p1 <- sub(".*\\(\\s*[\"']?", "", m1)
  m2 <- unlist(regmatches(code, gregexpr("[A-Za-z][A-Za-z0-9.]*:::?", code, perl = TRUE)))
  p2 <- sub(":+$", "", m2)
  unique(c(p1, p2))
}

# ---- localizar ficheros ----
todos <- list.files(".", pattern = "\\.(rmd|r)$", recursive = TRUE, full.names = TRUE, ignore.case = TRUE)
todos <- todos[!grepl("(^|/)(renv|\\.git|_book|packrat|referencias)/", todos)]
todos <- todos[!(basename(todos) %in% c("check.R", "extraer_referencias.R")) & !grepl("^README", basename(todos), ignore.case = TRUE)]
for (pat in IGNORAR_RUTAS) todos <- todos[!grepl(pat, todos)]
rmds <- todos[grepl("\\.rmd$", todos, ignore.case = TRUE)]

es_dash <- function(f) grepl("dashboard|cuadro|mando|shiny", norm(basename(f)))
es_aux  <- function(f) grepl("_analisis\\.rmd$|datasetselection", basename(f), ignore.case = TRUE)
if (!is.na(rmd_arg)) {
  memorias <- if (es_dash(rmd_arg)) character() else rmd_arg
  dashes   <- if (es_dash(rmd_arg)) rmd_arg else character()
} else {
  memorias <- rmds[!vapply(rmds, es_dash, logical(1)) & !vapply(rmds, es_aux, logical(1))]
  dashes   <- rmds[vapply(rmds, es_dash, logical(1))]
}
if (!length(memorias)) aviso("CFG", "no se encontro Rmd de memoria (pasa la ruta como 3er argumento)")
if (length(memorias) > 1) aviso("CFG", paste("varios candidatos a memoria:", paste(memorias, collapse = ", ")))
if (!any(grepl("\\.rds$", list.files(".", recursive = TRUE, ignore.case = TRUE)))) aviso("B1", "no hay ningun fichero .rds en el repo")


# ---- referencias: el codigo debe salir del libro / otros proyectos ----
base_funs <- unique(unlist(lapply(c("base", "stats", "utils", "graphics", "grDevices", "methods", "tools", "datasets"),
  function(p) tryCatch(ls(asNamespace(p), all.names = TRUE), error = function(e) character()))))
leer_lista <- function(p) { if (!file.exists(p)) return(character()); x <- trimws(leer(p)); x[nzchar(x) & !grepl("^#", x)] }
ref_funs <- leer_lista(REF_FUNCS); excepc <- leer_lista(REF_EXCEPC)
indice <- if (file.exists(REF_INDICE)) utils::read.csv(REF_INDICE, stringsAsFactors = FALSE, encoding = "UTF-8") else NULL
ref_activo <- !is.null(indice) && length(ref_funs) > 0
if (!ref_activo) aviso("REF", "falta referencias/INDICE.csv o FUNCIONES_PERMITIDAS.txt: ejecuta extraer_referencias.R. Sin ellos NO se comprueba que el codigo salga del libro")
llamadas_de <- function(pd) {   # funciones llamadas, sin metodos tipo obj$metodo()
  t <- pd[pd$terminal, ]; t <- t[order(t$line1, t$col1), ]
  i <- which(t$token == "SYMBOL_FUNCTION_CALL")
  i <- i[!(i > 1 & t$token[pmax(i - 1, 1)] %in% c("'$'", "'@'"))]
  unique(t$text[i])
}
funs_de <- function(code) {
  pd <- tryCatch(utils::getParseData(parse(text = paste(code, collapse = "\n"), keep.source = TRUE)), error = function(e) NULL)
  if (is.null(pd)) return(NULL)
  llamadas_de(pd)
}
asignados_de <- function(code) {
  m <- grep("^\\s*[A-Za-z.][A-Za-z0-9._]*\\s*(<-|=)", code, value = TRUE, perl = TRUE)
  unique(sub("^\\s*([A-Za-z.][A-Za-z0-9._]*)\\s*(<-|=).*$", "\\1", m, perl = TRUE))
}
revisar_referencias <- function(f, unidades) {
  loc <- asignados_de(unlist(lapply(unidades, function(u) u$code)))
  for (u in unidades) {
    Fs <- funs_de(u$code)
    if (is.null(Fs)) next   # error de sintaxis: ya lo avisa SINTAXIS
    Fs <- setdiff(Fs, c(base_funs, loc, excepc)); Fs <- Fs[!grepl("^aedv_", Fs)]
    if (!length(Fs)) next
    # 1) cada funcion no-base debe aparecer en algun ejemplo del libro/otros proyectos
    fuera <- setdiff(Fs, ref_funs)
    if (length(fuera)) {
      fallo("REF", sprintf("%s (linea %d): funciones que no salen de los ejemplos del libro/otros: %s. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt",
                           f, u$start, paste(head(fuera, 12), collapse = ", ")))
    } else bien()
    # 2) chunks no triviales: '# BASE: ID' obligatorio, con ID real y coherente
    nc <- u$code[nzchar(trimws(u$code)) & !grepl("^\\s*#", u$code)]
    if (length(nc) < 4 || grepl("setup", u$header)) next
    m <- grep("^\\s*#\\s*BASE:", u$code, value = TRUE, perl = TRUE)
    if (!length(m)) { fallo("REF", sprintf("%s (linea %d): chunk con funciones (%s) sin comentario '# BASE: ID' que cite el ejemplo de partida", f, u$start, paste(head(Fs, 5), collapse = ", "))); next }
    ids <- trimws(unlist(strsplit(sub("^\\s*#\\s*BASE:\\s*", "", m), "[,;[:space:]]+")))
    ids <- ids[nzchar(ids)]
    malos <- setdiff(ids, indice$id)
    if (length(malos)) { fallo("REF", sprintf("%s (linea %d): '# BASE' cita IDs que no existen en INDICE.csv: %s", f, u$start, paste(malos, collapse = ", "))); next }
    cit <- unique(unlist(strsplit(indice$funciones[indice$id %in% ids], ";", fixed = TRUE)))
    prop <- mean(Fs %in% cit)
    if (prop < UMBRAL_BASE) fallo("REF", sprintf("%s (linea %d): el chunk no se parece a los ejemplos citados (%s): solo %.0f%% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios",
                                                 f, u$start, paste(ids, collapse = ","), 100 * prop)) else bien()
  }
}

# ---- reglas por fichero (aplican a TODOS los Rmd y R) ----
prohibidos <- list(
  list("install\\.packages\\(", "FALLO", "install.packages() en el codigo"),
  list("\\bsetwd\\(", "FALLO", "setwd() en el codigo"),
  list("[\"'][A-Za-z]:[\\\\/]", "FALLO", "ruta absoluta de Windows"),
  list("[\"']/(home|Users|mnt|tmp)/", "FALLO", "ruta absoluta de Unix"),
  list("\\bsource\\(\\s*[\"']https?://", "FALLO", "source() desde URL"),
  list("(read_csv|read\\.csv|read_tsv|read_excel|read\\.xlsx)\\(", "AVISO", "lectura de formato no RDS (la entrega debe usar RDS)")
)
for (f in todos) {
  l <- leer(f)
  code <- if (grepl("\\.rmd$", f, ignore.case = TRUE)) unlist(lapply(parsear(l)$chunks, function(c) c$code)) else l
  if (is.null(code)) code <- character()
  nopermitidos <- setdiff(paquetes_en(code), permitidos)
  if (length(permitidos)) {
    chk(length(nopermitidos) == 0, "B1", paste0("paquete(s) NO permitido(s) en ", f, ": ", paste(nopermitidos, collapse = ", ")))
  }
  if (ref_activo && !es_aux(f)) {
    unidades <- if (grepl("\\.rmd$", f, ignore.case = TRUE)) parsear(l)$chunks else list(list(start = 1L, header = "", code = l))
    revisar_referencias(f, unidades)
  }
  cod_sc <- code[!grepl("^\\s*#", code)]
  for (p in prohibidos) {
    hit <- any(grepl(p[[1]], cod_sc, perl = TRUE))
    if (!hit) next
    if (p[[2]] == "FALLO") fallo("B1", paste0(p[[3]], " en ", f)) else aviso("B1", paste0(p[[3]], " en ", f))
  }
}

# ---- sintaxis (rapida) de todos los Rmd ----
sintaxis <- function(f) {
  if (!requireNamespace("knitr", quietly = TRUE)) return(NA)
  tmp <- tempfile(fileext = ".R")
  tryCatch({ suppressWarnings(knitr::purl(f, output = tmp, quiet = TRUE, documentation = 0)); parse(tmp); TRUE },
           error = function(e) substr(conditionMessage(e), 1, 300))
}
for (f in rmds) {
  r <- sintaxis(f)
  if (is.na(r)) { aviso("SINTAXIS", "falta knitr, no se comprueba la sintaxis"); break }
  chk(isTRUE(r), "SINTAXIS", paste0("error de sintaxis en ", f, ": ", if (isTRUE(r)) "" else r))
}

# ---- memoria: formato, estructura, graficas ----
secciones <- c("introduccion", "aportaciones", "desarrollo", "herramientas empleadas", "metodologia",
               "comprension del negocio", "comprension de los datos", "preparacion de los datos",
               "modelado", "evaluacion", "despliegue", "conclusiones", "trabajo futuro", "bibliografia",
               "anexo i\\b", "anexo ii\\b")
revisar_memoria <- function(f) {
  l <- leer(f); p <- parsear(l); texto <- paste(l, collapse = "\n")
  # nombre
  if (identical(PREFIJO_ALUMNO, "NOMBRE_APELLIDO1")) aviso("B3", "configura PREFIJO_ALUMNO en check.R")
  else chk(startsWith(norm(basename(f)), norm(PREFIJO_ALUMNO)), "B3", paste0("el nombre de ", basename(f), " debe empezar por ", PREFIJO_ALUMNO))
  # YAML sin toc
  d <- which(trimws(l) == "---")
  y <- if (length(d) >= 2 && d[1] == 1) l[(d[1] + 1):(d[2] - 1)] else character()
  chk(!any(grepl("^\\s*toc\\s*:\\s*(true|yes)", y, ignore.case = TRUE, perl = TRUE)), "C1", paste0("toc: true en la cabecera de ", f))
  # echo/message/warning globales
  chk(grepl("echo\\s*[=:]\\s*(FALSE|false)", texto, perl = TRUE), "C1", "falta echo=FALSE global (opts_chunk$set)")
  chk(grepl("message\\s*[=:]\\s*(FALSE|false)", texto, perl = TRUE), "C1", "falta message=FALSE global")
  chk(grepl("warning\\s*[=:]\\s*(FALSE|false)", texto, perl = TRUE), "C1", "falta warning=FALSE global")
  # secciones del modelo
  hs <- norm(p$texto[grepl("^#{1,6}\\s", p$texto, perl = TRUE)])
  for (s in secciones) {
    chk(any(grepl(paste0("^#+\\s*([0-9.]+\\s*)?", s), hs, perl = TRUE)), "C3", paste0("falta la seccion '", gsub("\\\\b", "", s), "'"))
  }
  # imagenes: locales y existentes
  mi  <- unlist(regmatches(texto, gregexpr("!\\[[^\\]]*\\]\\(([^)]+)\\)", texto, perl = TRUE)))
  mi  <- sub("^.*\\(([^)]+)\\)$", "\\1", mi)
  ig  <- unlist(regmatches(texto, gregexpr("include_graphics\\(\\s*[\"']([^\"']+)[\"']", texto, perl = TRUE)))
  ig  <- sub("^.*[\"']([^\"']+)[\"']$", "\\1", ig)
  ht  <- unlist(regmatches(texto, gregexpr("<img[^>]*src\\s*=\\s*[\"']([^\"']+)[\"']", texto, perl = TRUE)))
  ht  <- sub("^.*src\\s*=\\s*[\"']([^\"']+)[\"'].*$", "\\1", ht)
  imgs <- trimws(sub("\\s.*$", "", c(mi, ig, ht)))
  imgs <- imgs[nzchar(imgs) & !grepl("[`$]|^data:", imgs)]
  for (im in imgs) {
    if (grepl("^https?://", im)) fallo("B1", paste0("imagen por URL externa (debe ser local): ", im))
    else chk(file.exists(file.path(dirname(f), im)), "B1", paste0("imagen local no existe: ", im))
  }
  if (!length(imgs)) aviso("B1", "no se detecta imagen de portada local")
  # ficheros de datos referenciados
  rd <- unlist(regmatches(texto, gregexpr("(readRDS|aedv_incluir_dataset)\\(\\s*[\"']([^\"']+)[\"']", texto, perl = TRUE)))
  rd <- sub("^.*[\"']([^\"']+)[\"']$", "\\1", rd)
  for (r in unique(rd)) chk(file.exists(file.path(dirname(f), r)), "B1", paste0("fichero referenciado no existe: ", r))
  # tipos de grafica (E5)
  cod <- tolower(paste(unlist(lapply(p$chunks, function(c) c$code)), collapse = "\n"))
  chk(grepl("pie|donut|coord_polar|holesize", cod), "E5", "no se detecta grafica de disco (circular/donut)")
  chk(grepl("geom_bar|geom_col|type\\s*=\\s*[\"'](bar|column)|add_bars|\"column\"", cod, perl = TRUE), "E5", "no se detecta grafica de barras")
  chk(grepl("geom_tile|geom_raster|heatmap", cod), "E5", "no se detecta HeatMap")
  chk(grepl("boxplot|type\\s*=\\s*[\"']box|add_boxplot", cod, perl = TRUE), "E5", "no se detecta diagrama de cajas")
  # graficas dinamicas (E3, heuristico)
  est <- c()
  for (c in p$chunks) {
    cc <- paste(c$code, collapse = "\n")
    gg <- grepl("ggplot\\(", cc); base <- grepl("(^|[^A-Za-z_.])(plot|hist|barplot|boxplot|pie)\\(", cc, perl = TRUE)
    din <- grepl("ggplotly|plot_ly|hchart|highchart|leaflet|girafe|datatable", cc)
    if ((gg || base) && !din) est <- c(est, c$start)
  }
  if (length(est)) aviso("E3", paste0("chunks con grafica posiblemente estatica (lineas ", paste(est, collapse = ","), ") - revisar: en la Entrega 3 todas deben ser dinamicas"))
}
for (f in memorias) revisar_memoria(f)

# ---- dashboard ----
revisar_dashboard <- function(f) {
  texto <- paste(leer(f), collapse = "\n")
  req <- list(
    c("F2", "facet_wrap\\(", "series temporales con facet_wrap"),
    c("F3", "arima|ARIMA", "modelos ARIMA"),
    c("F4", "addPolygons|choropleth|coroplet", "mapa coropletico (leaflet addPolygons)"),
    c("F5", "yeo|Yeo|johnson|Johnson", "Yeo-Johnson"),
    c("F6", "\\bcor\\(|ggcorr|corrplot|fviz_pca|prcomp|princomp", "matriz de correlacion y PCA"),
    c("F7", "selectInput|sliderInput|checkboxGroupInput|radioButtons|numericInput|dateRangeInput|selectizeInput|pickerInput", "Inputs (nada fijado a mano)")
  )
  for (r in req) chk(grepl(r[[2]], texto, perl = TRUE), r[[1]], paste0("dashboard ", basename(f), ": no se detecta ", r[[3]]))
  if (!grepl("runtime:\\s*shiny", texto)) aviso("F7", paste0(basename(f), ": sin 'runtime: shiny' en la cabecera"))
  if (!grepl("flex_dashboard", texto)) aviso("F1", paste0(basename(f), ": no usa flexdashboard"))
  rd <- unlist(regmatches(texto, gregexpr("readRDS\\(\\s*[\"']([^\"']+)[\"']", texto, perl = TRUE)))
  rd <- sub("^.*[\"']([^\"']+)[\"']$", "\\1", rd)
  for (r in unique(rd)) chk(file.exists(file.path(dirname(f), r)), "B1", paste0("dashboard: fichero no existe: ", r))
}
for (f in dashes) revisar_dashboard(f)
if (!length(dashes)) aviso("F1", "no se encontro Rmd de dashboard (nombre con 'dashboard', 'cuadro' o 'mando')")

# ---- knit completo ----
if (identical(modo, "completo")) {
  for (f in memorias) {
    if (!requireNamespace("rmarkdown", quietly = TRUE)) { fallo("KNIT", "falta el paquete rmarkdown"); break }
    t0 <- Sys.time()
    res <- tryCatch(rmarkdown::render(f, quiet = TRUE, envir = new.env()), error = function(e) e)
    if (inherits(res, "error")) { fallo("KNIT", paste0(f, " no compila: ", substr(conditionMessage(res), 1, 400))); next }
    bien(); cat(sprintf("Knit de %s: %.0f s\n", basename(f), as.numeric(difftime(Sys.time(), t0, units = "secs"))))
    h <- paste(leer(res), collapse = "\n")
    pat <- list(
      list("Attaching", "mensajes de carga de librerias en el HTML"),
      list("Loading required package", "mensajes 'Loading required package' en el HTML"),
      list("The following objects? (is|are) masked", "mensajes de enmascaramiento (conflictos de paquetes)"),
      list("class=\"sourceCode|<pre class=\"r\"", "codigo R visible en el HTML (echo=FALSE)"),
      list("Warning( message)?s?:", "advertencias de R visibles en el HTML"),
      list("<pre><code>## ", "salida cruda de R (##) visible en el HTML"),
      list("Error (in|:)", "texto de error de R en el HTML"),
      list("<img[^>]+src=\"https?://", "imagen por URL externa en el HTML")
    )
    for (q in pat) chk(!grepl(q[[1]], h, perl = TRUE), "C1", paste0(basename(res), ": ", q[[2]]))
    chk(grepl("<h1", h), "C3", paste0(basename(res), ": HTML sin titulos"))
    # idioma (heuristica)
    t <- gsub("(?s)<script.*?</script>|(?s)<style.*?</style>", " ", h, perl = TRUE)
    t <- tolower(gsub("<[^>]+>", " ", t))
    cnt <- function(w) lengths(regmatches(t, gregexpr(paste0("\\s", w, "\\s"), t, perl = TRUE)))
    en <- sum(cnt("the"), cnt("and"), cnt("of"), cnt("with")); es <- sum(cnt("el"), cnt("la"), cnt("de"), cnt("que"), cnt("los"))
    if (en > 0.3 * es) aviso("IDIOMA", paste0(basename(res), ": mucho texto en ingles (en=", en, " es=", es, "). La memoria debe estar en espanol"))
  }
}

# ---- informe + registro ----
cat("\n=== check.R | modo:", modo, "| tarea:", tarea, "===\n")
for (m in avisos) cat(m, "\n")
for (m in fallos) cat(m, "\n")
cat(sprintf("\nResumen: %d OK, %d avisos, %d fallos\n", oks, length(avisos), length(fallos)))
if (length(fallos)) {
  if (file.exists(FICHERO_ERRORES)) {
    txt <- c("", paste0("## ", format(Sys.time(), "%Y-%m-%d %H:%M"), " - Tarea ", tarea, " - [AUTO] (modo ", modo, ")"),
             "- Que fallo:", paste0("  * ", fallos),
             "- Causa: (pendiente)", "- Solucion: (pendiente)", "- Como evitarlo: (pendiente)")
    cat(paste0(txt, collapse = "\n"), "\n", file = FICHERO_ERRORES, append = TRUE, sep = "")
  }
  quit(status = 1)
}
quit(status = 0)
