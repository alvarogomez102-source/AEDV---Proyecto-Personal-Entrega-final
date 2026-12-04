# AGENTS.md — Reglas permanentes del proyecto (LEER ENTERO ANTES DE CADA TAREA)

## Qué es esto
Proyecto personal de la asignatura AEDV (Análisis Exploratorio de Datos y Visualización), **Entrega 3**:
una **memoria en HTML (Rmd)** siguiendo CRISP-DM + un **dashboard Shiny/flexdashboard** que se ejecuta en local
(el usuario lo sube luego al servidor shiny de la universidad; el agente NO lo sube).
Todo el texto de cara al lector va **en español**. Los comentarios de código también en español.

## Ficheros de referencia y control

- `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx` → rúbrica disponible en esta copia. No hay un `RUBRICA.md` en la raíz; consulta la hoja de cálculo y conserva sus identificadores al evaluar criterios.
- `PERMITIDO.md` → **qué código se puede usar** y qué paquetes están autorizados. Léelo entero.
- `referencias/` → materiales actualmente presentes: `book/`, `DashboardEjemplos/`, `ejercicios/`, `examenes/`, `book.html` y `utilidades.R`.
- `referencias/INDICE.md` → índice de ejemplos previsto por el flujo de trabajo. **No está incluido en esta copia**; `extraer_referencias.R` lo genera cuando se preparan sus directorios de entrada. No inventes IDs ni des por activa la comprobación de procedencia mientras falte.
- `TAREAS.md` → planificación y estado de tareas. **Es la fuente de verdad** (el tablero Kanban es solo un espejo).
- `ERRORES.md` → registro que `check.R` crea/actualiza al detectar fallos. **No está incluido inicialmente en esta copia**; si existe, léelo antes de empezar.
- `check.R` → comprobador automático. Una tarea NO está hecha si `check.R` falla.

## Bucle de trabajo (una tarea cada vez)
1. Lee `AGENTS.md`, `TAREAS.md` y, si existe, las últimas entradas de `ERRORES.md`.
2. Toma la primera tarea `pendiente` cuyas dependencias estén `hecha`. Márcala `en_curso` (con fecha) y haz commit.
3. Crea una rama `tarea/T##` desde `main`.
4. Haz **solo** lo que dice la tarea, tocando **solo** los ficheros/secciones que nombra. **Antes de escribir cualquier código**: busca el ejemplo en `referencias/INDICE.md` si ya se ha generado (mapa tema→sección en `PERMITIDO.md`), cópialo, adáptalo y cita su ID en el chunk con `# BASE: ID`. Si el índice aún no existe, prepara primero las entradas requeridas por `extraer_referencias.R`; no inventes IDs.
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
- No hagas `git push --force`, no reescribas historia, no toques `main` salvo para fusionar tareas revisadas.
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

## Nota sobre el estado de los ficheros

Las rutas de esta copia no coinciden todavía con todas las rutas previstas por el flujo de automatización. La rúbrica está en `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx`; no hay `RUBRICA.md` en la raíz. `ERRORES.md` y los índices de `referencias/` son artefactos generados/creados durante el trabajo y pueden no existir al comienzo. El generador `extraer_referencias.R` espera `referencias/libro_html/` y `referencias/otros/`, mientras que el material incluido actualmente está en `referencias/book/`, `referencias/DashboardEjemplos/`, `referencias/ejercicios/` y `referencias/examenes/`. No des por equivalentes esas carpetas sin preparar explícitamente las entradas.
