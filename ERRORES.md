# Registro de errores del proyecto AEDV

Generado automáticamente por check.R

---

## Estado actual de la auditoría

### Errores identificados (antes de corrección)

#### B1 - Paquetes no permitidos
- `forecast` no está en la lista de paquetes permitidos en PERMITIDO.md
- Se necesita usar funciones de `fpp3` en lugar de `forecast`

#### B1 - Imagen por URL externa  
- Contiene enlace a: https://ctim.es/AEDV/1200px-CRISP-DM_Process_Diagram1.5x.png
- Debe ser una imagen local en el repositorio

#### B3 - Nombre del archivo incorrecto
- El archivo actual se llama: `ÁlvaroGinésGómezDelgado.Rmd`
- Debe empezar por: `ÁlvaroGinés_GómezDelgado3`
- Nombre correcto: `ÁlvaroGinés_GómezDelgado3.Rmd`

#### E5 - Falta gráfica de diagrama de cajas
- No se detecta `boxplot` ni `geom_boxplot` en el código

---

## Pendientes de generación de referencias

- Falta `referencias/INDICE.csv` y `referencias/FUNCIONES_PERMITIDAS.txt`
- Necesario ejecutar `extraer_referencias.R` para generar estos archivos
- Actualmente check.R avisa: "falta referencias/INDICE.csv o FUNCIONES_PERMITIDAS.txt"

---

## Próximos pasos

1. **T01**: Configurar .gitignore y primer commit
2. **T02**: Actualizar PREFIJO_ALUMNO en check.R y renombrar archivo
3. **T04**: Generar biblioteca de referencia con extraer_referencias.R
4. **T03**: Ejecutar check.R completo y volcar resultados
5. **T10**: Eliminar paquete `forecast`, usar `fpp3` en su lugar

---

## 2026-12-04 22:15 - Tarea T03 - [AUTO] (modo estatico)

- Que fallo:
  * [AVISO] B1: lectura de formato no RDS (la entrega debe usar RDS) en ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd
  * [AVISO] E3: chunks con grafica posiblemente estatica (lineas 1166,1380) - revisar: en la Entrega 3 todas deben ser dinamicas
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 763): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 799): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 818): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 837): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 867): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 893): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 907): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1011): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1134): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1166): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1253): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1380): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 50): chunk con funciones (selectInput, actionButton) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 66): chunk con funciones (renderPlotly, req, ggplot, aes, geom_histogram) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 98): chunk con funciones (renderUI, req, tagList, HTML) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 125): chunk con funciones (select, drop_na) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 157): chunk con funciones (renderTable, tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): chunk con funciones (renderPlotly, ggplot, aes, geom_boxplot, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] F2: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta series temporales con facet_wrap
  * [FALFO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALFO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALFO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALFO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALFO] B1: dashboard: fichero no existe: Memoria/ISTAC_Selected.rds
- Causa:
- Solucion:
- Como evitarlo:

## 2026-12-04 22:15 - Tarea T03 - [AUTO] (modo estatico)

- Que fallo:
  * [AVISO] B1: lectura de formato no RDS (la entrega debe usar RDS) en ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd
  * [AVISO] E3: chunks con grafica posiblemente estatica (lineas 1166,1380) - revisar: en la Entrega 3 todas deben ser dinamicas
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 763): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 799): chunk con funciones (n) sin comentario '# BASE: ID' quecite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 818): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 837): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 867): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 893): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 907): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1011): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1134): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1166): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1253): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1380): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1824): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1864): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1896): '# BASE' cita IDs que no existen en INDICE.csv: E5, (ejemplo, de, boxplot, en, Anexo, II)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1920): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 50): chunk con funciones (selectInput, actionButton) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 66): chunk con funciones (renderPlotly, req, ggplot, aes, geom_histogram) sin comentario'# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 98): chunk con funciones (renderUI, req, tagList, HTML) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 125): chunk con funciones (select, drop_na) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 157): chunk con funciones (renderTable, tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): chunk con funciones (renderPlotly, ggplot, aes, geom_boxplot, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] F2: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta series temporales con facet_wrap
  * [FALFO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALFO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALFO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALFO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALFO] B1: dashboard: fichero no existe: Memoria/ISTAC_Selected.rds
- Causa:
- Solucion:
- Como evitarlo:

## 2026-12-04 22:15 - Tarea T03 - [AUTO] (modo estatico)

- Que fallo:
  * [AVISO] B1: lectura de formato no RDS (la entrega debe usar RDS) en ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd
  * [AVISO] E3: chunks con grafica posiblemente estatica (lineas 1166,1380) - revisar: en la Entrega 3 todas deben ser dinamicas
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pides el alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 763): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 799): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 818): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 837): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 867): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 893): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 907): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1011): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1134): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1166): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1253): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1380): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1824): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1827): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1865): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1897): '# BASE' cita IDs que no existen en INDICE.csv: E5, (ejemplo, de, boxplot, en, Anexo, II)
  * [FALFO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1921): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 50): chunk con funciones (selectInput, actionButton) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 66): chunk con funciones (renderPlotly, req, ggplot, aes, geom_histogram) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 98): chunk con funciones (renderUI, req, tagList, HTML) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 125): chunk con funciones (select, drop_na) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 157): chunk con funciones (renderTable, tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): chunk con funciones (renderPlotly, ggplot, aes, geom_boxplot, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALFO] F2: dashboard dashboard_AlvaroGines_GomezDelgado3.RmD: no se detecta series temporales con facet_wrap
  * [FALFO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALFO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALFO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALFO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALFO] B1: dashboard: fichero no existe: Memoria/ISTAC_Selected.rds
- Causa:
- Solucion:
- Como evitarlo:
## 2026-12-04 21:26 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 416): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 763): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 799): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 818): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 837): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 867): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 893): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 907): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1011): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1134): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1166): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1253): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1380): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1824): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1864): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1898): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 50): chunk con funciones (selectInput, actionButton) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 66): chunk con funciones (renderPlotly, req, ggplot, aes, geom_histogram) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 98): chunk con funciones (renderUI, req, tagList, HTML) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 125): chunk con funciones (select, drop_na) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 157): chunk con funciones (renderTable, tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): chunk con funciones (renderPlotly, ggplot, aes, geom_boxplot, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: advertencias de R visibles en el HTML
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: salida cruda de R (##) visible en el HTML
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:26 - Tarea T03 - [BLOQUEADA]

- Que fallo:
  * El dashboard intenta leer `Memoria/ISTAC_Selected.rds` en la línea 37, pero el archivo está corrupto o dañado (error `gzfile: no se puede abrir la conexión`).
  * El archivo existe con 178KB pero R no puede leerlo como RDS.
  * También existe `Memoria/ISTAC_Selected_metadatos.xlsx` pero no hay ejemplo en `referencias/` de cómo generar o recuperar este dataset.
  * **No se puede continuar sin el dataset original.**

- Causa: El archivo RDS está corrupto o fue generado en un formato incompatible con la versión de R instalada.

- Solucion: El alumno debe proporcionar un archivo `ISTAC_Selected.rds` válido, o generar uno nuevo desde fuentes oficiales de ISTAC.

- Como evitarlo: Verificar la integridad del archivo antes de incluirlo en el proyecto.

## 2026-12-04 22:41 - Tarea T03 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 768): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 804): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 823): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 842): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 872): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 898): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 912): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1015): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1138): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1170): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1257): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R), -, Predicción, alternativa, STL, +, ARIMA
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1393): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1839): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1913): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:41 - Tarea T24 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 768): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 804): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 823): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 842): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 872): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 898): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 912): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1015): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1138): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1170): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1257): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R), -, Predicción, alternativa, STL, +, ARIMA
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1393): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1839): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1913): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:41 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 417): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 768): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 804): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 823): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 842): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 872): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 898): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 912): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1015): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1138): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1170): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1257): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R), -, Predicción, alternativa, STL, +, ARIMA
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1393): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1839): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1913): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: no se pudo encontrar la función "aedv_prediccion_stl_arima"
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:42 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R), -, Predicción, alternativa, STL, +, ARIMA
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1401): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1847): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1887): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1921): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: objeto 'formula_stl' no encontrado
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:45 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R), -, Predicción, alternativa, STL, +, ARIMA
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1428): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1874): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1914): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1948): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: objeto 'formula_stl' no encontrado
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:45 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1869): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1909): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1943): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: ℹ In argument: `cmp = map(.fit, components)`.
Caused by error in `UseMethod()`:
! no applicable method for 'components' applied to an object of class "null_mdl"
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:47 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1869): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1909): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1943): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: ℹ In argument: `cmp = map(.fit, components)`.
Caused by error in `UseMethod()`:
! no applicable method for 'components' applied to an object of class "null_mdl"
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:48 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1869): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1909): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1943): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: no applicable method for 'components' applied to an object of class "c('mdl_defn', 'R6')"
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:49 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1869): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1909): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1943): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: no applicable method for 'components' applied to an object of class "c('mdl_defn', 'R6')"
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:50 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1869): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1909): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1943): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: 'list' object cannot be coerced to type 'double'
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:52 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: advertencias de R visibles en el HTML
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: salida cruda de R (##) visible en el HTML
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:52 - Tarea T51 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 22:53 - Tarea T51 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 49): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 74): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 107): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 135): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 159): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 168): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 184): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 212): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 221): '# BASE' cita IDs que no existen en INDICE.csv: Dashboard_exploracion_series.Rmd
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] F3: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta modelos ARIMA
  * [FALLO] F4: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta mapa coropletico (leaflet addPolygons)
  * [FALLO] F5: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta Yeo-Johnson
  * [FALLO] F6: dashboard dashboard_AlvaroGines_GomezDelgado3.Rmd: no se detecta matriz de correlacion y PCA
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 14:25 - Tarea 53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 442): el chunk no se parece a los ejemplos citados (O25-019): solo 20% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 15:05 - Tarea 53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 15:38 - Tarea 53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 17:38 - Tarea T?? - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 425): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 776): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 812): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 831): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 850): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 906): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 920): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1023): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1146): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1178): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1265): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1423): chunk con funciones (tibble, bind_rows, kable, augment, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1879): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1919): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1953): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: advertencias de R visibles en el HTML
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: salida cruda de R (##) visible en el HTML
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 19:16 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 825): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 861): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 899): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 929): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 955): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 969): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1072): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1195): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1227): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1314): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1472): chunk con funciones (tibble, bind_rows, kable, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1928): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1968): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 2002): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 19:16 - Tarea T53 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 825): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 861): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 899): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 929): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 955): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 969): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1072): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1195): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1227): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1314): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1472): chunk con funciones (tibble, bind_rows, kable, glance) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1928): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1968): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 2002): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: advertencias de R visibles en el HTML
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: salida cruda de R (##) visible en el HTML
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 19:44 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 825): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 861): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 899): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 929): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 955): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 969): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1072): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1195): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1227): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1314): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1928): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1968): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 2002): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] SINTAXIS: error de sintaxis en ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd: se intenta usar un nombre de varible de longitud cero
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 19:47 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 825): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 861): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 899): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 929): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 955): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 969): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1072): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1195): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1227): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1314): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1928): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1968): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 2002): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 19:49 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 474): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 825): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 861): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 880): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 899): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 929): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 955): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 969): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1072): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1195): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1227): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1314): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1928): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1968): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 2002): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 20:00 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 58): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 826): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 862): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 881): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 900): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 930): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 956): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 970): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1073): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1196): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1228): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1315): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1929): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1969): el chunk no se parece a los ejemplos citados (L02-038): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 20:39 - Tarea T53 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 58): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 826): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 862): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 881): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 900): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 930): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 956): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 970): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1073): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1196): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1228): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1315): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1929): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1969): el chunk no se parece a los ejemplos citados (L02-038): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-05 20:39 - Tarea T53 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 58): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 475): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 826): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 862): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 881): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 900): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 930): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 956): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 970): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1073): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1196): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1228): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1315): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1929): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1969): el chunk no se parece a los ejemplos citados (L02-038): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 120): el chunk no se parece a los ejemplos citados (O06-005): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 148): el chunk no se parece a los ejemplos citados (O06-004): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 172): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 197): el chunk no se parece a los ejemplos citados (O06-007): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 225): funciones que no salen de los ejemplos del libro/otros: helpText. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 332): el chunk no se parece a los ejemplos citados (O10-002,O10-003,O10-006): solo 47% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 492): funciones que no salen de los ejemplos del libro/otros: mapa_calculo. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): funciones que no salen de los ejemplos del libro/otros: rename_at, starts_with. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 588): el chunk no se parece a los ejemplos citados (O02-003): solo 15% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 651): el chunk no se parece a los ejemplos citados (O02-003): solo 33% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 686): el chunk no se parece a los ejemplos citados (O02-003): solo 11% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 711): el chunk no se parece a los ejemplos citados (O02-003): solo 25% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 726): el chunk no se parece a los ejemplos citados (O02-003): solo 12% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 805): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 980): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] REF: ./Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd (linea 1001): el chunk no se parece a los ejemplos citados (O01-003): solo 0% de sus funciones aparecen en ellos. Cita el ejemplo correcto o varios
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: advertencias de R visibles en el HTML
  * [FALLO] C1: ÁlvaroGinés_GómezDelgado3.html: salida cruda de R (##) visible en el HTML
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)
