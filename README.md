# referencias/ — Biblioteca de referencia (única fuente de código permitido)

```
referencias/
  libro_html/                  copia CONGELADA de los capítulos del libro (se commitea; fija la versión)
  libro/                       código del libro extraído, un .R por capítulo (generado; no editar)
  otros/                       TU carpeta: exámenes, actividades resueltas, plantillas (.Rmd / .R). La rellena el alumno
  INDICE.csv                   id, fuente, fichero, línea, sección, url, funciones, paquetes   (lo lee check.R)
  INDICE.md                    índice legible para buscar ejemplos por tema o función           (lo lee el agente)
  FUNCIONES_PERMITIDAS.txt     funciones que aparecen en los ejemplos                          (lo lee check.R)
  EXCEPCIONES_FUNCIONES.txt    funciones aprobadas a mano por el alumno (opcional; SOLO el alumno lo edita)
  VERSION.md                   fecha y huellas md5 de la versión del libro usada
```

## Cómo se construye (lo hace el alumno una vez, y cada vez que cambie `otros/`)
1. Copia a `referencias/otros/` los exámenes, actividades y plantillas (mantén sus subcarpetas si quieres).
2. Desde la raíz del repo: `Rscript extraer_referencias.R` (necesita el paquete `xml2` y conexión; descarga el libro a `libro_html/`).
3. Revisa `VERSION.md` e `INDICE.md` (¿salen los capítulos y ejemplos que esperas?) y haz commit de `referencias/`.
4. Para actualizar el libro a su última versión: `Rscript extraer_referencias.R --refrescar` (cambia la versión congelada: hazlo solo a propósito).

## Reglas para los agentes
- **Solo lectura.** No se edita nada de `referencias/` (ni `EXCEPCIONES_FUNCIONES.txt`).
- Para escribir código: buscar en `INDICE.md` → copiar el ejemplo → adaptar → citar con `# BASE: ID`.
- Si en `otros/` hay un examen o actividad resuelto sobre el mismo tema, es un ejemplo tan válido como el libro (pero si contradice al libro, manda el libro).
