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
## 2026-12-04 19:23 - Tarea T?? - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] B1: paquete(s) NO permitido(s) en ./Memoria/ÁlvaroGinésGómezDelgado.Rmd: forecast
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1251): funciones que no salen de los ejemplos del libro/otros: auto.arima, stlf. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1251): chunk con funciones (tibble, left_join, na.approx, auto.arima, forecast) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1413): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1842): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1856): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1896): funciones que no salen de los ejemplos del libro/otros: floor_date. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1896): chunk con funciones (floor_date, ggplot, aes, geom_bar, geom_text) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinésGómezDelgado.Rmd (linea 1927): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] B3: el nombre de ÁlvaroGinésGómezDelgado.Rmd debe empezar por ÁlvaroGinés_GómezDelgado3
  * [FALLO] B1: imagen por URL externa (debe ser local): https://ctim.es/AEDV/1200px-CRISP-DM_Process_Diagram1.5x.png
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 19:34 - Tarea T?? - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] B1: paquete(s) NO permitido(s) en ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd: forecast
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1251): funciones que no salen de los ejemplos del libro/otros: auto.arima, stlf. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1251): chunk con funciones (tibble, left_join, na.approx, auto.arima, forecast) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1413): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1842): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1856): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1896): funciones que no salen de los ejemplos del libro/otros: floor_date. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1896): chunk con funciones (floor_date, ggplot, aes, geom_bar, geom_text) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1927): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] B1: imagen por URL externa (debe ser local): https://ctim.es/AEDV/1200px-CRISP-DM_Process_Diagram1.5x.png
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 19:52 - Tarea T?? - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] B1: paquete(s) NO permitido(s) en ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd: forecast
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1251): funciones que no salen de los ejemplos del libro/otros: auto.arima, stlf. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1251): chunk con funciones (tibble, left_join, na.approx, auto.arima, forecast) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1413): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1842): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1856): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1896): funciones que no salen de los ejemplos del libro/otros: floor_date. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1896): chunk con funciones (floor_date, ggplot, aes, geom_bar, geom_text) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1927): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] B1: imagen por URL externa (debe ser local): https://ctim.es/AEDV/1200px-CRISP-DM_Process_Diagram1.5x.png
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 20:02 - Tarea T?? - [AUTO] (modo estatico)
|- Que fallo:
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1374): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1803): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1817): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1857): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
|  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1891): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
|  * [FALLO] E5: no se detecta diagrama de cajas
|- Causa: Código sin BASE, funciones no permitidas, gráficas estáticas
|- Solucion: Añadir BASE a todos los chunks, reemplazar funciones no permitidas, usar gráficas dinámicas
|- Como evitarlo: Verificar INDICE.csv antes de usar funciones, seguir las normas del proyecto

## Correcciones necesarias
1. **include_graphics** - Reemplazar por alternativa o eliminar
2. **column_spec** - Reemplazar por kable
3. **gs4_deauth, read_sheet** - Leer desde archivo RDS local
4. **forecast, auto.arima, stlf** - Usar funciones de fpp3
5. **Gráficas estáticas** - Convertir a ggplotly
6. **Falta dashboard** - Crear archivo flexdashboard
7. **Falta boxplot** - Añadir chunk con boxplot
8. **Nombre del archivo** - Verificar prefijo correcto

## 2026-12-04 20:17 - Tarea T03 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1374): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1803): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1817): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1857): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1891): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 20:18 - Tarea T03 - [AUTO] (modo completo)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1374): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1803): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1817): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1857): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1891): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
  * [FALLO] KNIT: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd no compila: Tibble columns must have compatible sizes.
• Size 12: Existing data.
• Size 0: Column `ARIMA`.
ℹ Only values of size one are recycled.
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 20:21 - Tarea T02 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1375): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1804): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1818): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1858): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1892): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 20:21 - Tarea T04 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1375): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1804): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1818): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1858): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1892): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)

## 2026-12-04 20:24 - Tarea T03 - [AUTO] (modo estatico)
- Que fallo:
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 52): funciones que no salen de los ejemplos del libro/otros: include_graphics. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 57): chunk con funciones (theme_set, theme_bw) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): funciones que no salen de los ejemplos del libro/otros: column_spec. Busca un ejemplo en referencias/INDICE.md; si no existe, pide al alumno que lo apruebe en EXCEPCIONES_FUNCIONES.txt
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 414): chunk con funciones (tribble, kable, column_spec) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 760): chunk con funciones (n_distinct, sym, n, desc) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 796): chunk con funciones (n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 815): chunk con funciones (case_when, str_detect) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 834): chunk con funciones (n_distinct, left_join) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 864): chunk con funciones (n_distinct, pull) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 890): chunk con funciones (kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 904): chunk con funciones (transmute, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1008): chunk con funciones (if_else, count, tibble, kable, n) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1131): chunk con funciones (ungroup, n, desc, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1163): chunk con funciones (ggplot, aes, geom_line, facet_wrap, labs) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1250): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 05_series-temporales.R)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1376): chunk con funciones (tibble, bind_rows, kable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1805): chunk con funciones (gs4_deauth, read_sheet, as_tibble) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1819): chunk con funciones (ggplot, aes, geom_bar, geom_text, theme) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1859): '# BASE' cita IDs que no existen en INDICE.csv: (libro, 02_aspectos-basicos-r.R, -, ceiling_date)
  * [FALLO] REF: ./Memoria/ÁlvaroGinés_GómezDelgado3.Rmd (linea 1893): chunk con funciones (datatable) sin comentario '# BASE: ID' que cite el ejemplo de partida
  * [FALLO] E5: no se detecta diagrama de cajas
- Causa: (pendiente)
- Solucion: (pendiente)
- Como evitarlo: (pendiente)
