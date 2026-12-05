# AGENTS.md — Reglas permanentes del proyecto (LEER ENTERO ANTES DE CADA TAREA)

## Qué es esto
Proyecto personal de la asignatura AEDV (Análisis Exploratorio de Datos y Visualización), **Entrega 3**:
una **memoria en HTML (Rmd)** siguiendo CRISP-DM + un **dashboard Shiny/flexdashboard** que se ejecuta en local
(el usuario lo sube luego al servidor shiny de la universidad; el agente NO lo sube).
Todo el texto de cara al lector va **en español**. Los comentarios de código también en español.

## Ficheros de referencia y control

- `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx` → rúbrica (no hay `RUBRICA.md`). Conserva sus identificadores (A1…G2) al evaluar criterios. (`Memoria2/` guarda una copia anterior; `check.R` la ignora.)
- `PERMITIDO.md` → **qué código se puede usar** y qué paquetes están autorizados. Léelo entero.
- `referencias/` → biblioteca de referencia, **solo lectura** (ver «Estructura de `referencias/`» más abajo).
- `referencias/INDICE.md` → índice de ejemplos (ID → tema/función). Se genera con `extraer_referencias.R`; no se edita a mano.
- `TAREAS.md` → planificación y estado de tareas. **Es la fuente de verdad** (el tablero Kanban es solo un espejo).
- `ERRORES.md` → registro que `check.R` crea/actualiza al detectar fallos. Léelo (últimas entradas) antes de empezar.
- `AUDITORIA.md` → resultado de T00 (estado de cada criterio A1–F7). `DASHBOARD_DISENO.md` → diseño del dashboard (T50).
- `check.R` → comprobador automático. Una tarea NO está hecha si `check.R` falla.
- Datos: `Memoria/ISTAC_Selected.rds` con columnas `GEOGRAPHICAL`, `NAME`, `INDICATOR`, `TIME`, `VALUE` (48.853 filas). No uses otros nombres de columna.

## Bucle de trabajo (una tarea cada vez)
1. Lee `AGENTS.md`, `TAREAS.md` y, si existe, las últimas entradas de `ERRORES.md`.
2. Toma la primera tarea `pendiente` cuyas dependencias estén `hecha`. Márcala `en_curso` (con fecha) y haz commit.
3. Crea una rama `tarea/T##` desde `master` (rama principal del repositorio).
4. Haz **solo** lo que dice la tarea, tocando **solo** los ficheros/secciones que nombra. **Antes de escribir cualquier código**: busca el ejemplo en `referencias/INDICE.md` (mapa tema→sección en `PERMITIDO.md`), cópialo, adáptalo y cita su ID en el chunk con `# BASE: ID`. No inventes IDs.
5. Ejecuta `Rscript check.R estatico T##`. Si la tarea cambió contenido del Rmd o del dashboard, ejecuta además `Rscript check.R completo T##` (knit).
6. Si falla: corrige, vuelve a comprobar. **Máximo 3 intentos**; al tercer fallo marca la tarea `bloqueada`, completa la entrada en `ERRORES.md` (qué falló, causa probable) y PARA. No sigas con otra tarea que dependa de ella.
7. Si pasa: marca `lista_para_revision` (NO `hecha`), commit `T##: descripción corta`, y para. Otra sesión (revisora) valida y marca `hecha`.

## Reglas duras
- **Nunca** marques `hecha` tu propio trabajo. Solo la sesión revisora.
- **Nunca** borres contenido existente de la memoria sin anotarlo en el mensaje de commit. Edita solo lo que la tarea pide; no reescribas texto que ya está bien.
- **Nunca** escribas código que no parta de un ejemplo de `referencias/` (libro u otros proyectos). Nada de "lo que sé de R", internet ni funciones nuevas. Si no hay ejemplo: anota `SIN EJEMPLO: …` en `ERRORES.md`, marca la tarea `bloqueada` y pregunta. Solo el alumno aprueba excepciones (`EXCEPCIONES_FUNCIONES.txt`).
- **Nunca** uses un paquete fuera de `PERMITIDO.md`, `install.packages()`, `setwd()`, rutas absolutas ni imágenes por URL.
- Datos en **RDS**. La portada es un **fichero local** dentro del repo.
- Memoria: `echo=FALSE`, `message=FALSE`, `warning=FALSE` globales; **sin `toc: true`**; sin rastros de R en el HTML.
- Nombres de los ficheros finales: empiezan por nombre + primer apellido del alumno (ver `PREFIJO_ALUMNO` en `check.R`).
- Gráficas: dinámicas (plotly/highcharter/leaflet), sin textos solapados ni cortados, sin códigos en etiquetas, caption si hace falta, no repetir la misma gráfica cambiando datos.
- No inventes datos, cifras, fuentes ni referencias. Toda afirmación con dato debe poder rastrearse al dataset o a su fuente. Si no sabes, escribe `PENDIENTE: …` y pregunta.
- **G1 y G2 (hoja de dedicación en Google Sheets y horas) NO se tocan nunca**: son del alumno.
- No hagas `git push --force`, no reescribas historia, no toques `master` salvo para fusionar tareas revisadas.
- Un commit por tarea. Si algo se rompe, `git revert` del commit, no parches encima.

## Cuándo parar y preguntar al usuario
- Falta un dato, dataset, o decisión de diseño que no está en los ficheros.
- No existe en `referencias/` un ejemplo para lo que la tarea exige.
- Una tarea exige algo no permitido (paquete, función) y no hay alternativa permitida.
- `check.R` falla 3 veces seguidas en la misma tarea.
- Hay conflicto entre dos criterios de la rúbrica.

## Registro de errores
Cada fallo (de `check.R`, de knit, de git o de ejecución) debe quedar registrado en `ERRORES.md` con: qué falló, causa, solución y cómo evitarlo. `check.R` crea la entrada base automáticamente; tú completas causa y solución cuando la entiendas. El fichero puede no existir al iniciar el trabajo.

## Modelo de memoria (secciones obligatorias, cada cosa en su sitio)
1 Introducción (Estado actual, Motivación, Objetivos) · 2 Aportaciones (Principales, ODS) · 3 Desarrollo (Herramientas, Metodología [solo describe, no desarrolla], Comprensión del negocio, Comprensión de los datos, Preparación de los datos, Modelado, Evaluación, Despliegue) · 4 Conclusiones y trabajo futuro · Bibliografía · Anexo I (Agentes de IA y organización del trabajo con IA) · Anexo II (Seguimiento temporal; lo gestiona el alumno).
Los datasets se incluyen con `aedv_incluir_dataset()` (chunk con `results='asis'`, `cache=FALSE`), en la versión final con `validacion = FALSE`. `estilos.css` está actualmente en `Memoria/`, junto al Rmd.

## Estructura de `referencias/` (solo lectura para los agentes)

Material que lee el generador y el comprobador:
- `libro_html/` → copia congelada del libro (HTML). `libro/` → código del libro, un `.R` por capítulo (generado).
- `otros/` → exámenes, ejercicios y plantillas del alumno (`.Rmd`/`.R`); de aquí salen los IDs `O##-###`.
- `INDICE.csv`, `INDICE.md`, `FUNCIONES_PERMITIDAS.txt`, `VERSION.md` → generados por `extraer_referencias.R`. No editar.
- `EXCEPCIONES_FUNCIONES.txt` → funciones aprobadas a mano; **solo lo edita el alumno**. `check.R` lo lee en esta ruta (`referencias/`).

Copias originales, que se conservan porque el proyecto las usa o por trazabilidad:
- `book/`, `book.html` (libro original con recursos), `DashboardEjemplos/`, `ejercicios/`, `examenes/` (`otros/` contiene copia de `ejercicios/` y `examenes/`).
- `utilidades.R` → funciones `aedv_*`; lo cargan la memoria y el dashboard (`../referencias/utilidades.R`).
- `examenes/ExamenParcial2PruebaConSoluciones/islas.geojson` → lo lee el mapa del dashboard. **No borrar ni mover** estas copias sin cambiar antes el código que las usa.

`Memoria2/` es material de respaldo (versión previa de la memoria y del RDS); `check.R` lo ignora.
