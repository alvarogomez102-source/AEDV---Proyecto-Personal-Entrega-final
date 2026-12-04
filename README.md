# AEDV — Proyecto Personal (Entrega final)

Repositorio del proyecto personal de la asignatura AEDV (Análisis Exploratorio de Datos y Visualización). La memoria entregable está en `Memoria/`; las referencias y materiales de apoyo están en `referencias/`.

## Estructura actual del repositorio

```text
.
├── Memoria/
│   ├── ÁlvaroGinésGómezDelgado.Rmd
│   ├── ÁlvaroGinésGómezDelgado.html
│   ├── estilos.css
│   ├── portada.png
│   ├── ISTAC_Selected.rds
│   ├── ISTAC_Selected_metadatos.xlsx
│   └── RubricaEvaluaciónProyectoPersonal.xlsx
├── referencias/
│   ├── DashboardEjemplos/       ejemplos de dashboards en Rmd
│   ├── book/                    libro AEDV publicado (HTML y recursos)
│   ├── ejercicios/              entregas y ejercicios de los temas 2–8
│   ├── examenes/                exámenes y pruebas con soluciones
│   ├── book.html                página de entrada del libro
│   └── utilidades.R             utilidades del material de la asignatura
├── AGENTS.md                    reglas para agentes de IA
├── PERMITIDO.md                 reglas de código, fuentes y paquetes
├── PROMPTS.md                   prompts de trabajo y revisión
├── TAREAS.md                    planificación y seguimiento de tareas
├── Presentación Proyectos Personales.txt
├── check.R                      comprobador estático/completo
├── extraer_referencias.R        generador del índice de ejemplos
└── README.md
```

La estructura anterior refleja los ficheros presentes en esta copia del repositorio. No se incluyen aquí `.gitignore`, `RUBRICA.md`, `ERRORES.md`, `referencias/INDICE.md`, `referencias/INDICE.csv` ni `referencias/FUNCIONES_PERMITIDAS.txt`. Algunos de estos últimos se mencionan en el flujo de trabajo porque `check.R` y `extraer_referencias.R` los esperan o generan; no deben confundirse con ficheros ya existentes.

## Elementos principales

| Ruta | Contenido |
| --- | --- |
| `Memoria/` | Memoria del proyecto en R Markdown y HTML generado, hoja de estilos, portada y ficheros de datos/documentación asociados. |
| `Memoria/ÁlvaroGinésGómezDelgado.Rmd` | Fuente editable de la memoria. |
| `Memoria/ÁlvaroGinésGómezDelgado.html` | Versión HTML incluida en el repositorio. |
| `Memoria/estilos.css` y `Memoria/portada.png` | Recursos locales de presentación de la memoria. |
| `Memoria/ISTAC_Selected.rds` | Dataset RDS incluido con la memoria. |
| `Memoria/*metadatos.xlsx` y `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx` | Ficheros auxiliares de metadatos y rúbrica. |
| `referencias/book/` y `referencias/book.html` | Copia HTML del libro de la asignatura y sus recursos. |
| `referencias/DashboardEjemplos/` | Ejemplos de dashboards en R Markdown. |
| `referencias/ejercicios/` | Material de ejercicios y entregas de los temas 2 a 8. |
| `referencias/examenes/` | Material de exámenes y pruebas resueltas. |
| `referencias/utilidades.R` | Funciones auxiliares proporcionadas con el material. |
| `check.R` | Busca ficheros R/Rmd y aplica las comprobaciones definidas en el script. |
| `extraer_referencias.R` | Construye `INDICE.csv`, `INDICE.md`, `FUNCIONES_PERMITIDAS.txt` y `VERSION.md` a partir de sus directorios de entrada. |

## Estado de la biblioteca de referencias

La carpeta `referencias/` contiene actualmente `book/`, `DashboardEjemplos/`, `ejercicios/`, `examenes/`, `book.html` y `utilidades.R`. En esta copia todavía no aparecen los directorios de entrada y salida que espera el generador (`referencias/libro_html/`, `referencias/libro/` y `referencias/otros/`), ni los índices generados.

El script `extraer_referencias.R` documenta su propio flujo: espera el HTML del libro en `referencias/libro_html/` y ejemplos `.R`/`.Rmd` en `referencias/otros/`; genera `referencias/libro/`, `INDICE.csv`, `INDICE.md`, `FUNCIONES_PERMITIDAS.txt` y `VERSION.md`. Los directorios existentes `book/`, `DashboardEjemplos/`, `ejercicios/` y `examenes/` no se transforman automáticamente en esas entradas por el mero hecho de estar presentes. Antes de ejecutar el generador, hay que preparar/copiar los materiales en las rutas que el script espera y revisar sus resultados.

## Comprobaciones

Ejecuta los comandos desde la raíz del repositorio:

```sh
Rscript check.R estatico
Rscript check.R completo
```

`check.R` puede crear o actualizar `ERRORES.md` con los fallos detectados. La comprobación de procedencia del código solo queda activa cuando existen `referencias/INDICE.csv` y `referencias/FUNCIONES_PERMITIDAS.txt`; si faltan, el propio script muestra un aviso `REF`.

Para reconstruir la biblioteca, consulta los requisitos y las rutas de entrada descritas al principio de `extraer_referencias.R` y en `PERMITIDO.md`.
