# AEDV — Proyecto Personal (Entrega final)

Proyecto personal de la asignatura AEDV (Análisis Exploratorio de Datos y Visualización): una **memoria en HTML (R Markdown, CRISP-DM)** y un **dashboard flexdashboard/Shiny** sobre indicadores socioeconómicos de Canarias (fuente: ISTAC). Autor: Álvaro Ginés Gómez Delgado.

La planificación y el estado de cada tarea están en [`TAREAS.md`](TAREAS.md); las reglas de trabajo, en [`AGENTS.md`](AGENTS.md).

## Estructura del repositorio

```text
.
├── Memoria/                                  entregable
│   ├── ÁlvaroGinés_GómezDelgado3.Rmd         memoria (fuente)
│   ├── dashboard_AlvaroGines_GomezDelgado3.Rmd   dashboard (fuente)
│   ├── estilos.css, portada.png, 1200px-CRISP-DM_Process_Diagram1.5x.png
│   ├── ISTAC_Selected.rds                    datos (48.853 filas: GEOGRAPHICAL, NAME, INDICATOR, TIME, VALUE)
│   ├── ISTAC_Selected_metadatos.xlsx
│   └── RubricaEvaluaciónProyectoPersonal.xlsx
├── Memoria2/                                 respaldo de una versión anterior (check.R la ignora)
├── referencias/                              biblioteca de referencia (solo lectura, ver abajo)
├── AGENTS.md                                 reglas para agentes de IA
├── PERMITIDO.md                              código, fuentes y paquetes permitidos
├── PROMPTS.md                                prompts de trabajo y revisión
├── TAREAS.md                                 planificación y estado (fuente de verdad)
├── AUDITORIA.md                              auditoría T00 (criterios A1–F7)
├── DASHBOARD_DISENO.md                       diseño del dashboard (T50)
├── ERRORES.md                                registro de fallos de check.R
├── check.R                                   comprobador estático/completo
├── extraer_referencias.R                     generador del índice de ejemplos
├── Presentación Proyectos Personales.txt     enunciado
└── .gitignore
```

Los HTML generados al hacer *knit* de `Memoria/` no se versionan (`.gitignore`); hay que generarlos para la entrega.

## Estructura de `referencias/`

Es la **única fuente de código permitido** (libro de la asignatura y ejercicios/exámenes del alumno). Es de solo lectura para los agentes.

```text
referencias/
  libro_html/                  copia CONGELADA de los capítulos del libro (fija la versión)
  libro/                       código del libro, un .R por capítulo (generado; no editar)
  otros/                       exámenes, ejercicios y plantillas del alumno (.Rmd / .R)
  INDICE.csv                   id, fuente, fichero, línea, sección, url, funciones, paquetes (lo lee check.R)
  INDICE.md                    índice legible para buscar ejemplos por tema o función
  FUNCIONES_PERMITIDAS.txt     funciones que aparecen en los ejemplos (lo lee check.R)
  EXCEPCIONES_FUNCIONES.txt    funciones aprobadas a mano (SOLO lo edita el alumno)
  VERSION.md                   fecha y huellas md5 de la versión del libro usada
  book/, book.html             libro original con recursos (copia de partida)
  DashboardEjemplos/           ejemplos de dashboards (también en otros/)
  ejercicios/, examenes/       material original (también en otros/)
  utilidades.R                 funciones aedv_*, cargadas por la memoria y el dashboard
```

Las cuatro últimas filas son copias originales. No se borran porque el proyecto las usa: la memoria y el dashboard cargan `referencias/utilidades.R`, y el mapa del dashboard lee `referencias/examenes/ExamenParcial2PruebaConSoluciones/islas.geojson`.

### Reconstruir la biblioteca

1. Copia a `referencias/otros/` los exámenes, actividades y plantillas (`.Rmd`/`.R`).
2. Desde la raíz: `Rscript extraer_referencias.R` (necesita `xml2` y conexión; descarga el libro a `libro_html/`).
3. Revisa `VERSION.md` e `INDICE.md` y haz commit de `referencias/`.
4. Para actualizar el libro: `Rscript extraer_referencias.R --refrescar` (cambia la versión congelada; hazlo solo a propósito).

Para escribir código: buscar en `INDICE.md` → copiar el ejemplo → adaptar → citar con `# BASE: ID`. Si en `otros/` hay un ejercicio resuelto sobre el mismo tema, es un ejemplo tan válido como el libro (si contradice al libro, manda el libro).

## Comprobaciones

Desde la raíz del repositorio:

```sh
Rscript check.R estatico
Rscript check.R completo
```

`check.R` añade los fallos a `ERRORES.md`. La comprobación de procedencia del código usa `referencias/INDICE.csv`, `referencias/FUNCIONES_PERMITIDAS.txt` y `referencias/EXCEPCIONES_FUNCIONES.txt`.
