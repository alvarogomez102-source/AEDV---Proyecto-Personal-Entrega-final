#!/usr/bin/env Rscript
# extraer_referencias.R - Construye la BIBLIOTECA DE REFERENCIA a partir del libro y de otros proyectos.
# (ASCII a proposito, para evitar problemas de codificacion en Windows)
#
# Uso (desde la RAIZ del repo):
#   Rscript extraer_referencias.R                 descarga el libro (si no esta en cache) y reconstruye todo
#   Rscript extraer_referencias.R --refrescar     vuelve a descargar el libro (cambia la version congelada)
#   Rscript extraer_referencias.R --sin-descarga  usa solo lo que ya hay en referencias/libro_html/
#
# Entradas : referencias/libro_html/*.html (copia congelada del libro)  y  referencias/otros/ (examenes, actividades, plantillas .Rmd/.R)
# Salidas  : referencias/libro/*.R            codigo del libro, un fichero por capitulo, con marcadores [ID]
#            referencias/INDICE.csv           id, fuente, fichero, linea, seccion, url, funciones, paquetes (lo lee check.R)
#            referencias/INDICE.md            indice legible para buscar ejemplos por tema
#            referencias/FUNCIONES_PERMITIDAS.txt  funciones que aparecen en los ejemplos (lo lee check.R)
#            referencias/VERSION.md           fecha y huellas md5 de la version del libro usada
# Requiere el paquete xml2 (esta en la lista de paquetes permitidos del curso).

LIBRO_URL <- "https://lalvarezmat.github.io/AEDV-libro/"
CAPITULOS <- c("01_introduccion" = "index.html",
               "02_aspectos-basicos-r" = "aspectos-basicos-r.html",
               "03_datos" = "datos.html",
               "04_visualizacion-estatica" = "visualizacion-estatica.html",
               "05_series-temporales" = "series-temporales.html",
               "06_visualizacion-dinamica" = "visualizacion-dinamica.html",
               "07_dashboards" = "cuadros-de-mando-dashboards.html",
               "08_analisis-atributos" = "analisis-atributos.html",
               "09_apendice-markdown" = "apendice-markdown.html")
DIR_REF   <- "referencias"
DIR_HTML  <- file.path(DIR_REF, "libro_html")
DIR_LIBRO <- file.path(DIR_REF, "libro")
DIR_OTROS <- file.path(DIR_REF, "otros")
# Funciones que aparecen en los ejemplos pero que NUNCA deben entrar en el proyecto
EXCLUIR_FUNCIONES <- c("install.packages", "install_github", "install_version", "setwd", "system", "system2", "shell.exec")

args <- commandArgs(trailingOnly = TRUE)
refrescar   <- "--refrescar" %in% args
sin_descarga <- "--sin-descarga" %in% args
if (!requireNamespace("xml2", quietly = TRUE)) stop("Falta el paquete xml2: install.packages('xml2')")
for (d in c(DIR_HTML, DIR_LIBRO, DIR_OTROS)) dir.create(d, recursive = TRUE, showWarnings = FALSE)

esc <- function(path, lines) { con <- file(path, "w", encoding = "UTF-8"); on.exit(close(con)); writeLines(enc2utf8(lines), con) }

# ---- funciones llamadas en un trozo de codigo ----
llamadas_de <- function(pd) {   # funciones llamadas, sin metodos tipo obj$metodo()
  t <- pd[pd$terminal, ]; t <- t[order(t$line1, t$col1), ]
  i <- which(t$token == "SYMBOL_FUNCTION_CALL")
  i <- i[!(i > 1 & t$token[pmax(i - 1, 1)] %in% c("'$'", "'@'"))]
  unique(t$text[i])
}

analizar <- function(code) {
  txt <- paste(code, collapse = "\n")
  pd <- tryCatch(getParseData(parse(text = txt, keep.source = TRUE)), error = function(e) NULL)
  if (!is.null(pd) && nrow(pd)) {
    f <- llamadas_de(pd)
  } else {  # codigo no parseable (pseudocodigo, '...'): extraccion aproximada
    m <- unlist(regmatches(txt, gregexpr("[A-Za-z.][A-Za-z0-9._]*\\(", txt, perl = TRUE)))
    f <- unique(sub("\\($", "", m))
  }
  asig <- sub("^\\s*([A-Za-z.][A-Za-z0-9._]*)\\s*(<-|=).*$", "\\1", grep("^\\s*[A-Za-z.][A-Za-z0-9._]*\\s*(<-|=)", code, value = TRUE, perl = TRUE))
  f <- setdiff(f, asig)
  lib <- unlist(regmatches(txt, gregexpr("(library|require)\\(\\s*[\"']?[A-Za-z][A-Za-z0-9.]*", txt, perl = TRUE)))
  qual <- unlist(regmatches(txt, gregexpr("[A-Za-z][A-Za-z0-9.]*::", txt, perl = TRUE)))
  pk <- unique(c(sub(".*\\(\\s*[\"']?", "", lib), sub("::$", "", qual)))
  list(funcs = setdiff(f, EXCLUIR_FUNCIONES), pkgs = pk)
}

filas <- list(); todas_funcs <- character(); md <- character()
agregar <- function(id, fuente, fichero, linea, seccion, url, a) {
  filas[[length(filas) + 1]] <<- data.frame(id = id, fuente = fuente, fichero = fichero, linea = linea, seccion = seccion,
    url = url, funciones = paste(sort(a$funcs), collapse = ";"), paquetes = paste(sort(a$pkgs), collapse = ";"), stringsAsFactors = FALSE)
  todas_funcs <<- c(todas_funcs, a$funcs)
}

# ---- 1) LIBRO ----
huellas <- character(); n_libro <- 0L
for (i in seq_along(CAPITULOS)) {
  nom <- names(CAPITULOS)[i]; fich <- CAPITULOS[[i]]
  dest <- file.path(DIR_HTML, paste0(nom, ".html"))
  if ((!file.exists(dest) || refrescar) && !sin_descarga) {
    ok <- tryCatch({ utils::download.file(paste0(LIBRO_URL, fich), dest, mode = "wb", quiet = TRUE); TRUE }, error = function(e) FALSE, warning = function(w) FALSE)
    if (!ok) cat("AVISO: no se pudo descargar", fich, "\n")
  }
  if (!file.exists(dest)) { cat("AVISO: falta", dest, "- capitulo omitido\n"); next }
  huellas <- c(huellas, paste0("- ", nom, ".html  md5=", unname(tools::md5sum(dest))))
  doc <- xml2::read_html(dest, encoding = "UTF-8")
  nodos <- xml2::xml_find_all(doc, "//pre[contains(@class,'sourceCode')][contains(concat(' ',normalize-space(@class),' '),' r ')]")
  salida <- c(paste0("# ", nom, " - codigo extraido de ", LIBRO_URL, fich), "# NO EDITAR: se regenera con extraer_referencias.R", "")
  k <- 0L
  for (nd in nodos) {
    code <- sub("\\s+$", "", xml2::xml_text(nd))
    if (nchar(code) < 3) next
    cl <- strsplit(code, "\n", fixed = TRUE)[[1]]
    an <- analizar(cl)
    if (!length(an$funcs) && grepl(paste(EXCLUIR_FUNCIONES, collapse = "|"), code)) next   # p.ej. solo install.packages()
    k <- k + 1L; n_libro <- n_libro + 1L
    id <- sprintf("L%02d-%03d", i, k)
    h <- xml2::xml_find_first(nd, "preceding::*[self::h1 or self::h2 or self::h3 or self::h4][1]")
    sec <- "(sin seccion)"; anc <- ""
    if (!inherits(h, "xml_missing")) {
      sec <- trimws(gsub("\\s+", " ", xml2::xml_text(h)))
      a <- xml2::xml_find_first(h, ".//a[contains(@class,'anchor')]")
      if (!inherits(a, "xml_missing")) anc <- xml2::xml_attr(a, "href")
      if (is.na(anc) || !nzchar(anc)) { pid <- xml2::xml_attr(xml2::xml_parent(h), "id"); anc <- if (!is.na(pid)) paste0("#", pid) else "" }
    }
    linea <- length(salida) + 1L
    salida <- c(salida, paste0("#### [", id, "] ", sec), cl, "")
    agregar(id, "libro", file.path(DIR_LIBRO, paste0(nom, ".R")), linea, sec, paste0(LIBRO_URL, fich, anc), an)
  }
  esc(file.path(DIR_LIBRO, paste0(nom, ".R")), salida)
  cat(sprintf("Libro %-28s %3d ejemplos\n", nom, k))
}

# ---- 2) OTROS PROYECTOS (examenes, actividades, plantillas) ----
ficheros <- sort(list.files(DIR_OTROS, pattern = "\\.(rmd|r)$", recursive = TRUE, full.names = TRUE, ignore.case = TRUE))
n_otros <- 0L
for (j in seq_along(ficheros)) {
  f <- ficheros[j]; l <- enc2utf8(readLines(f, warn = FALSE, encoding = "UTF-8")); k <- 0L
  if (grepl("\\.rmd$", f, ignore.case = TRUE)) {
    dentro <- FALSE; cur <- character(); ini <- NA; sec <- "(inicio)"
    for (n in seq_along(l)) {
      if (!dentro && grepl("^\\s*`{3,}\\s*\\{r", l[n], perl = TRUE)) { dentro <- TRUE; ini <- n; cur <- character(); next }
      if (dentro && grepl("^\\s*`{3,}\\s*$", l[n], perl = TRUE)) {
        dentro <- FALSE
        if (length(cur) >= 2) { k <- k + 1L; n_otros <- n_otros + 1L; agregar(sprintf("O%02d-%03d", j, k), "otros", f, ini, sec, "", analizar(cur)) }
        next
      }
      if (dentro) cur <- c(cur, l[n]) else if (grepl("^#{1,6}\\s", l[n], perl = TRUE)) sec <- trimws(sub("^#+\\s*", "", l[n]))
    }
  } else {
    n_otros <- n_otros + 1L; agregar(sprintf("O%02d-001", j), "otros", f, 1L, basename(f), "", analizar(l))
  }
}
cat(sprintf("Otros proyectos: %d ficheros, %d ejemplos\n", length(ficheros), n_otros))

# ---- salidas ----
if (!length(filas)) stop("No se extrajo ningun ejemplo: revisa referencias/libro_html/ y referencias/otros/")
idx <- do.call(rbind, filas)
utils::write.csv(idx, file.path(DIR_REF, "INDICE.csv"), row.names = FALSE, fileEncoding = "UTF-8")
funcs <- sort(unique(todas_funcs)); esc(file.path(DIR_REF, "FUNCIONES_PERMITIDAS.txt"), funcs)

md <- c("# INDICE.md - Ejemplos de referencia (generado; NO EDITAR)",
        "", "Busca aqui (Ctrl+F / grep) por tema o por nombre de funcion. Cada ejemplo tiene un ID que se cita en el codigo con `# BASE: ID`.",
        "Los de libro estan en `referencias/libro/*.R` (busca `[ID]`); los de otros proyectos, en el fichero y linea indicados.", "")
for (src in c("libro", "otros")) {
  sub_idx <- idx[idx$fuente == src, ]; if (!nrow(sub_idx)) next
  md <- c(md, paste0("## Fuente: ", src), "")
  for (s in unique(paste(sub_idx$fichero, sub_idx$seccion, sep = " | "))) {
    r <- sub_idx[paste(sub_idx$fichero, sub_idx$seccion, sep = " | ") == s, ]
    md <- c(md, paste0("### ", r$seccion[1], if (nzchar(r$url[1])) paste0(" (", r$url[1], ")") else paste0("  [", r$fichero[1], "]")))
    for (q in seq_len(nrow(r))) {
      ff <- strsplit(r$funciones[q], ";", fixed = TRUE)[[1]]
      md <- c(md, paste0("- `", r$id[q], "` (l.", r$linea[q], ") ", paste(head(ff, 10), collapse = ", "), if (length(ff) > 10) ", ..." else ""))
    }
    md <- c(md, "")
  }
}
esc(file.path(DIR_REF, "INDICE.md"), md)
esc(file.path(DIR_REF, "VERSION.md"), c("# Version de referencia", "", paste0("Extraido el ", format(Sys.time(), "%Y-%m-%d %H:%M")),
    paste0("Ejemplos del libro: ", n_libro, " | de otros proyectos: ", n_otros, " | funciones distintas: ", length(funcs)), "",
    "HTML del libro congelado (referencias/libro_html/):", huellas))
cat(sprintf("\nListo: %d ejemplos, %d funciones distintas. Revisa y haz commit de referencias/.\n", nrow(idx), length(funcs)))
