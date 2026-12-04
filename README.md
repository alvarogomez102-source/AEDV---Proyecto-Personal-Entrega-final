# AEDV — Proyecto Personal (Entrega final)

Repositorio del proyecto personal de la asignatura AEDV. El código se escribe en R y **solo** a partir de la biblioteca de referencia (`referencias/`); `check.R` lo verifica.

## Estructura del repositorio

```
.
├── Memoria/                          memoria del proyecto (entregable)
├── referencias/                      biblioteca de referencia (única fuente de código permitido)
├── AGENTS.md                         instrucciones para los agentes de IA
├── PERMITIDO.md                      qué está permitido (funciones, fuentes y uso de IA)
├── PROMPTS.md                        registro de los prompts utilizados
├── TAREAS.md                         lista y seguimiento de tareas
├── Presentación Proyectos Personales.txt   enunciado / pautas de la presentación
├── check.R                           comprueba que el código usa solo funciones permitidas
├── extraer_referencias.R             construye y actualiza la carpeta referencias/
├── .gitignore
└── README.md                         este fichero
```

| Elemento | Descripción |
| --- | --- |
| `Memoria/` | Documento(s) de la memoria final del proyecto. |
| `referencias/` | Libro congelado, código extraído, índices y ejemplos del alumno (ver más abajo). |
| `AGENTS.md` | Reglas que deben seguir los agentes al trabajar en el repo. |
| `PERMITIDO.md` | Criterios de lo que se puede usar en el proyecto. |
| `PROMPTS.md` | Prompts empleados durante el desarrollo, para dar trazabilidad. |
| `TAREAS.md` | Tareas pendientes y completadas. |
| `check.R` | Valida el código contra `INDICE.csv` y `FUNCIONES_PERMITIDAS.txt`. |
| `extraer_referencias.R` | Descarga el libro y genera los índices de `referencias/`. |

## referencias/ — Biblioteca de referencia (única fuente de código permitido)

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

### Cómo se construye (lo hace el alumno una vez, y cada vez que cambie `otros/`)

1. Copia a `referencias/otros/` los exámenes, actividades y plantillas (mantén sus subcarpetas si quieres).
2. Desde la raíz del repo: `Rscript extraer_referencias.R` (necesita el paquete `xml2` y conexión; descarga el libro a `libro_html/`).
3. Revisa `VERSION.md` e `INDICE.md` (¿salen los capítulos y ejemplos que esperas?) y haz commit de `referencias/`.
4. Para actualizar el libro a su última versión: `Rscript extraer_referencias.R --refrescar` (cambia la versión congelada: hazlo solo a propósito).

### Reglas para los agentes

- **Solo lectura.** No se edita nada de `referencias/` (ni `EXCEPCIONES_FUNCIONES.txt`).
- Para escribir código: buscar en `INDICE.md` → copiar el ejemplo → adaptar → citar con `# BASE: ID`.
- Si en `otros/` hay un examen o actividad resuelto sobre el mismo tema, es un ejemplo tan válido como el libro (pero si contradice al libro, manda el libro).

## Comprobación del código

Desde la raíz del repo:

```
Rscript check.R
```
