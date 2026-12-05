# DASHBOARD_DISENO.md — Diseño del cuadro de mandos (T50)

Documento de **diseño** (no de implementación): define páginas/pestañas, qué Inputs
controlan qué y dónde se gestiona cada variable original del dataset. La implementación
se hará en las tareas T51–T56 sobre `Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd`.

Base de partida:
- Dashboard actual: `Memoria/dashboard_AlvaroGines_GomezDelgado3.Rmd` (leído el 2026-12-04).
- Dataset: `Memoria/ISTAC_Selected.rds` (fuente: ISTAC, Instituto Canario de Estadística).
- Requisitos de rúbrica: F1–F7 (ver sección 5).
- Reglas: `PERMITIDO.md` (solo paquetes de su sección 4), `AGENTS.md`.

---

## 1. Datasets y variables originales

### 1.1 Dataset principal: `Memoria/ISTAC_Selected.rds`

- **Origen**: ISTAC (datos seleccionados de indicadores económicos y sociales de Canarias).
- **Formato**: RDS (obligatorio según `AGENTS.md`).
- **Estructura verificada hoy con Rscript** (`str`, `dim`, `unique`):

| Variable original | Tipo  | Descripción | Unidad |
|---|---|---|---|
| `GEOGRAPHICAL` | carácter | Código territorial del registro (municipio 35xxx/38xxx, isla, o código NUTS ES*/ESxxx; incluye `GEO_OTROS`) | código (sin unidad) |
| `NAME` | carácter | Nombre del territorio correspondiente a `GEOGRAPHICAL` (p. ej. "Agaete", "ES70") | texto (sin unidad) |
| `INDICATOR` | carácter | Indicador medido. Valores actuales (8): `AFILIACIONES_ASALARIADOS`, `CEMENTO_VENTAS`, `DEFUNCIONES_CANCER`, `HIDROCARBUROS_PRECIO_GASOLEO`, `INVERSION_ESPANOLA_BRUTA`, `IPC`, `POBLACION`, `VIVIENDAS_INICIADAS` | categoría |
| `TIME` | carácter | Periodo como texto, con formatos mezclados: años (`2000`), trimestres (`1993-Q1`), semanas (`2026-W36`); rango observado 1993–2026-W40 | periodo (texto) |
| `VALUE` | numérico | Valor del indicador en ese territorio y periodo | depende del indicador (personas, €, índice, toneladas…) |

- **Dimensiones actuales**: 48.853 filas × 5 columnas.

> **PENDIENTE: confirmar con el alumno la unidad exacta de `VALUE` por indicador**
> (la unidad cambia con `INDICATOR`; si el dashboard muestra valores mezclados debe
> indicarse la unidad en cada gráfica, nunca una global).

### 1.2 Desajuste documentado en `TAREAS.md` (riesgo R1)

`TAREAS.md` (nota de problema resuelto ISTAC) afirma que el dataset final tiene
**10.670 filas** y columnas **`ACTIVIDAD`** (actividad "Horas trabajadas") y
**`VALOR`**. El fichero actual de `Memoria/ISTAC_Selected.rds` **no** tiene esa
estructura: tiene 48.853 filas y columnas `INDICATOR`/`VALUE` (inglés) sin columna
`ACTIVIDAD`. Es decir, hay **dos versiones del dataset en conflicto**:

- La que usa el dashboard actual (`INDICATOR`, `VALUE`, `NAME`, `TIME`, `GEOGRAPHICAL`).
- La que describe `TAREAS.md` (`ACTIVIDAD`, `VALOR`, actividad "Horas trabajadas",
  presumiblemente la copia de `Memoria2/ISTAC_Selected.rds`).

**Decisión de diseño**: el dashboard debe escribirse contra la estructura **real**
del fichero que carga. Antes de T51–T56 hay que fijar cuál de las dos copias es la
definitiva y alinear nombre de columnas. Mientras tanto, el diseño usa nombres
neutros: `territorio` (GEOGRAPHICAL/NAME), `indicador` (INDICATOR o ACTIVIDAD) y
`valor` (VALUE o VALOR), y cualquier código se adaptará al fichero final.
**RESUELTO (2026-12-05, decisión del alumno, ver «Decisiones del alumno» en
`TAREAS.md`): la versión definitiva es la estructura real del fichero — esquema
crudo con `GEOGRAPHICAL`/`NAME`/`INDICATOR`/`TIME`/`VALUE` (48.853 filas), idéntico
en `Memoria/` y `Memoria2/`. No se transforma ni renombra nada; la nota
desactualizada de `TAREAS.md` se corrige en T05.**

---

## 2. Páginas / pestañas y su propósito

Estructura flexdashboard con `runtime: shiny` y `orientation: columns`
(la ya usada en el dashboard actual, criterio F1). Se proponen **5 pestañas**
(una por requisito F2–F6, más la portada de exploración):

| # | Pestaña (título) | Propósito | Requisito |
|---|---|---|---|
| 1 | **Exploración** | Visión general del indicador elegido: histograma/boxplot dinámico, estadísticos descriptivos (n, media, mediana, sd) y series temporales por territorio con `facet_wrap` | F2 (ya avanzada en T51, `lista_para_revision`) |
| 2 | **Predicción (ARIMA)** | Modelo ARIMA (paquete `fpp3`: `ARIMA()`, `forecast()`) sobre la serie del indicador/territorio elegido, con horizonte configurable por Input y gráfico dinámico de la predicción | F3 (T52) |
| 3 | **Mapa coroplético** | Mapa interactivo `leaflet` con polígonos (`addPolygons`) coloreados por el valor del indicador en el periodo elegido; geometrías vía `mapSpain`/`sf` (permisados) | F4 (T53) |
| 4 | **Transformaciones** | Comparación del atributo elegido sin transformar vs. transformado con Yeo-Johnson (`MASS::yeojohnson` o equivalente del libro, cap. 8.4), activable por Input | F5 (T54) |
| 5 | **Correlación y PCA** | Matriz de correlación y PCA (`prcomp`/`factoextra`) sobre los ≥4 atributos elegidos en T24, con selección de atributos por Input | F6 (T55) |

Notas de diseño general:
- Cada pestaña con su propia `Column {.sidebar}` para los Inputs propios (patrón
  ya presente en el dashboard actual).
- Todas las gráficas dinámicas: `plotly`/`ggplotly`, `highcharter`, `leaflet`
  (nada estático; regla E3/F1 de rúbrica).
- Ningún valor fijado a mano en el código final: todo lo que el usuario pueda
  variar va por Input (criterio F7, tarea T56).

---

## 3. Inputs → qué controla → qué página/panel

Inputs existentes hoy en el dashboard (se conservan) y Inputs previstos para
las pestañas nuevas. Ningún Input sustituye a otro: los de pestañas distintas
son independientes.

| Input (id propuesto) | Tipo (shiny) | Qué controla | Pestaña | Estado |
|---|---|---|---|---|
| `indicador_seleccionado` | `selectInput` | Filtra el dataset por `INDICATOR` (o `ACTIVIDAD` en el dataset definitivo); alimenta histograma, estadísticos y series | 1 Exploración | existe hoy |
| `municipio_seleccionado` | `selectInput` (múltiple) | Filtra territorios (`NAME`) que se muestran en las series con `facet_wrap` | 1 Exploración | existe hoy |
| `calcular` | `actionButton` | Recalcula los paneles de la pestaña 1 (aisla el recálculo caro) | 1 Exploración | existe hoy |
| `arima_territorio` | `selectInput` | Territorio (`NAME`) cuya serie se modela | 2 Predicción | nuevo (T52) |
| `arima_horizonte` | `numericInput` o `sliderInput` | Horizonte de predicción (nº de periodos) del `forecast()` | 2 Predicción | nuevo (T52) |
| `mapa_indicador` | `selectInput` | Indicador coloreado en el mapa | 3 Mapa | nuevo (T53) |
| `mapa_periodo` | `selectInput` | Periodo (`TIME`) cuyo valor pinta el mapa | 3 Mapa | nuevo (T53) |
| `yj_atributo` | `selectInput` | Atributo que se transforma con Yeo-Johnson | 4 Transformaciones | nuevo (T54) |
| `yj_activar` | `checkboxInput` | Activa/desactiva la transformación Yeo-Johnson en la comparación | 4 Transformaciones | nuevo (T54) |
| `pca_atributos` | `selectInput` (múltiple) | Atributos (≥4, elegidos en T24) que entran en correlación y PCA | 5 Correlación/PCA | nuevo (T55) |

**PENDIENTE: T24** — la lista concreta de ≥4 atributos independientes para las
pestañas 4 y 5 la fija la tarea T24 (elección de atributos, criterio D4). Hasta
que esté, `pca_atributos` y `yj_atributo` quedan definidos por su tipo y papel,
no por sus valores.

---

## 4. Mapa de variables originales → dónde se gestionan

Todas las variables originales del dataset (sección 1.1) con su ubicación
prevista en el código del dashboard. "Gestión" = dónde se lee, filtra o
transforma esa variable.

| Variable original | Dónde se gestiona | Cómo se gestiona |
|---|---|---|
| `GEOGRAPHICAL` | chunk global (setup) | Se usa para el join con las geometrías del mapa (pestaña 3); no tiene Input propio: llega emparejada con `NAME` |
| `NAME` | sidebar pestaña 1 (`municipio_seleccionado`) + sidebar pestaña 2 (`arima_territorio`) | Filtrado por Input; los choices se construyen del dataset (nunca a mano) |
| `INDICATOR` (o `ACTIVIDAD`) | sidebar pestaña 1 (`indicador_seleccionado`) + sidebar pestaña 3 (`mapa_indicador`) | Filtrado por Input; choices dinámicos desde `unique()` del dataset |
| `TIME` | sidebar pestaña 3 (`mapa_periodo`) | Se normaliza una sola vez en el chunk global (separar año/trimestre/semana); filtrado por Input en el mapa; eje X en series (pestaña 1) y predicción (pestaña 2) |
| `VALUE` (o `VALOR`) | chunk global + paneles de render | Sin Input: es la medida. Se agrega (media/suma por territorio-periodo, según indicador), se transforma (Yeo-Johnson pestaña 4) y se modela (ARIMA pestaña 2) |

Reglas de gestión (criterio F7):
- Un único `readRDS("ISTAC_Selected.rds")` en el chunk global; ningún panel
  recarga datos.
- Los `choices` de todo Input se derivan del dataset, nunca literales a mano.
- Las variables derivadas (p. ej. `anio` extraída de `TIME`) se crean una vez
  en el chunk global con `mutate`, y los Inputs filtran sobre ellas.
- **PENDIENTE: T24** fija qué atributos derivados (transformados, agregados)
  alimentan pestañas 4 y 5.

---

## 5. Requisitos F1–F7 y dónde se cumplen

| Req | Criterio (rúbrica) | Dónde se cumple |
|---|---|---|
| F1 | Estructura de cuadro de mando coherente (flexdashboard) | YAML `flexdashboard::flex_dashboard` + `orientation: columns`; 5 pestañas de la sección 2; libro cap. 7.1–7.2 |
| F2 | Series temporales con `facet_wrap` | Pestaña 1, panel "Series temporales por territorio" (ya detectado por `check.R`, T51 `lista_para_revision`) |
| F3 | Modelos ARIMA | Pestaña 2 con `fpp3` (`ARIMA()`, `forecast()`, libro cap. 5.9 y 7.10); Inputs `arima_territorio` y `arima_horizonte` |
| F4 | Mapa coroplético | Pestaña 3 con `leaflet::addPolygons` + `mapSpain`/`sf` para geometrías (libro cap. 6.11/6.13); Inputs `mapa_indicador` y `mapa_periodo` |
| F5 | Transformación Yeo-Johnson | Pestaña 4 (libro cap. 8.4) con `MASS` (permisado); Inputs `yj_atributo` y `yj_activar` |
| F6 | Matriz de correlación y PCA | Pestaña 5 (libro caps. 8.5–8.6) con `cor()`/`prcomp` y visualización dinámica; Input `pca_atributos` |
| F7 | Inputs: nada fijado a mano | Tabla de la sección 3; reglas de gestión de la sección 4; verificación final en T56 |

Paquetes implicados (todos en `PERMITIDO.md` sección 4): `flexdashboard`, `shiny`,
`plotly`, `highcharter`, `leaflet`, `fpp3` (fable/feasts/tsibble), `MASS`, `sf`,
`mapSpain`, `factoextra`, `tidyverse`. **No** se usarán: `forecast`, `corrplot`,
`modeldata`, `rnaturalearth`, `car`, `tmap` (prohibidos o no en la lista).

---

## 6. Riesgos y desajustes detectados

1. **R1 — Dos versiones del dataset en conflicto (el más grave).** El dashboard
   actual filtra por columnas `INDICATOR`/`VALUE` (verificadas hoy en
   `Memoria/ISTAC_Selected.rds`: 48.853 filas, 5 columnas, sin `ACTIVIDAD`).
   `TAREAS.md` declara como resuelto un dataset de 10.670 filas con `ACTIVIDAD`
   ("Horas trabajadas") y `VALOR`. Si se cambia el RDS sin adaptar el código,
   el dashboard rompe en todos los filtros. **Corrección necesaria**: fijar la
   versión definitiva del RDS y renombrar columnas en un solo punto (chunk
   global) antes de T51–T56.
   ✅ **RESUELTO (2026-12-05, alumno)**: versión definitiva = esquema crudo
   `INDICATOR`/`VALUE` (48.853 filas). No se renombra ni transforma nada; la
   nota desactualizada de `TAREAS.md` se corrige en T05.
2. **R2 — Unidades de `VALUE` mezcladas.** Con 8 indicadores de naturaleza
   distinta (población, IPC, precios, ventas…), un eje o una leyenda global con
   una sola unidad sería incorrecto. Cada gráfica debe declarar la unidad de su
   indicador; si el dataset no la trae, `PENDIENTE: confirmar con el alumno`.
   🔎 **Confirmado (2026-12-05, alumno)**: las unidades quedan `PENDIENTE`; el
   alumno las confirmará más adelante. Mientras tanto, ninguna gráfica declara
   una unidad de `VALUE`.
3. **R3 — `TIME` con formatos mezclados** (año, trimestre, semana). Para ARIMA
   (pestaña 2) hace falta una serie regular (tsibble); el diseño separa la
   normalización de `TIME` en el chunk global. Riesgo de frecuencias mixtas por
   indicador: un indicador no debería mezclar series anuales y semanales en un
   mismo modelo.
4. **R4 — Geometrías para el mapa coroplético (F4).** El dataset mezcla
   municipios canarios (35xxx/38xxx) y códigos NUTS nacionales (ES…). Hay que
   decidir el nivel del mapa (municipios de Canarias vs. CCAA de España) y
   conseguir las geometrías solo con `mapSpain`/`sf`.
   ✅ **RESUELTO (2026-12-05, alumno)**: nivel territorial = islas de Canarias
   (NUTS ES703–ES709), como ya está implementado con la geometría local
   `referencias/examenes/ExamenParcial2PruebaConSoluciones/islas.geojson`.
5. **R5 — Atributos para correlación/PCA (F6) sin elegir.** La tarea T24
   (paralela) debe fijar ≥4 atributos independientes; las pestañas 4 y 5
   dependen de esa lista. Marcado como `PENDIENTE: T24` en secciones 3 y 4.
   🔎 **Dirección decidida (2026-12-05, alumno)**: agregar `POBLACION` y
   `AFILIACIONES_ASALARIADOS` de municipio a nivel de isla y usar, junto a
   `CEMENTO_VENTAS`, `DEFUNCIONES_CANCER` e `HIDROCARBUROS_PRECIO_GASOLEO`,
   ≥4 atributos por isla. La lista definitiva y los filtros los cierra T24.
6. **R6 — Chunks del dashboard sin `# BASE:`.** `check.R` ya marca fallos REF
   en los chunks del dashboard actual (`selectInput`, `renderPlotly`, etc.).
   Al reimplementar cada pestaña (T51–T56) cada chunk debe partir de un ejemplo
   de `referencias/` y citar su ID, o quedará bloqueado por la regla de
   procedencia de `PERMITIDO.md`.
