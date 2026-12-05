# TAREAS.md — Fuente de verdad de las tareas

Estados: `pendiente` · `en_curso` · `lista_para_revision` · `hecha` · `bloqueada`
Etiquetas: **[FUERTE]** = conviene un modelo fuerte o revisión humana (planificar, redactar texto clave, juzgar calidad) · **[DEBIL]** = mecánico, válido para un modelo débil · **[USUARIO]** = lo hace/decide el alumno.
Las tareas están pensadas para ser pequeñas (una sesión, un tema, pocos ficheros). Si una tarea se alarga, se divide.
IMPORTANTE: tras T00 (auditoría) esta lista se ajusta al estado real de la memoria: se marcan `hecha` las que ya cumplan y se añaden las que falten.

---

## Decisiones del alumno (2026-12-05)

Estas decisiones cerradas desbloquean T05, T21, T24, T50 y T62. No reabrir sin causa.

1. **Versión oficial del RDS**: el esquema crudo (`GEOGRAPHICAL`, `NAME`, `INDICATOR`, `TIME`, `VALUE`; 48.853 filas, 8 indicadores) es la única versión oficial. Ambas copias (`Memoria/` y `Memoria2/ISTAC_Selected.rds`) son idénticas con esta estructura y memoria y dashboard ya la usan. La nota «problema resuelto ISTAC» que describe `ACTIVIDAD`/`VALOR` (10.670 filas) está desactualizada: esa transformación no existe en el repo. T05 se limita a documentar esto; no se transforma ni renombra nada.
2. **Unidades de `VALUE`**: `PENDIENTE` (el alumno las confirmará más adelante). Mientras tanto, ninguna gráfica debe declarar una unidad.
3. **Nivel territorial del mapa coroplético**: islas de Canarias (NUTS ES703–ES709), como ya está implementado con la geometría local `referencias/examenes/ExamenParcial2PruebaConSoluciones/islas.geojson`.
4. **Atributos para el PCA (T24)**: agregar `POBLACION` y `AFILIACIONES_ASALARIADOS` de municipio a nivel de isla, para disponer de ≥4 atributos por isla junto a `CEMENTO_VENTAS`, `DEFUNCIONES_CANCER` e `HIDROCARBUROS_PRECIO_GASOLEO` (ya a nivel isla). `INVERSION_ESPANOLA_BRUTA`, `IPC` y `VIVIENDAS_INICIADAS` son de España/CCAA y quedan fuera del PCA por isla.
5. **Herramientas de IA (Anexo I, T62)**: confirmadas por el alumno: Hermes, Claude, Grok, ChatGPT, Gwen, Gemini, Llama. `PENDIENTE: confirmar el nombre exacto de "Gwen" (¿Qwen?)` al redactar T62.

---
## Fase 0 — Preparación y diagnóstico
- **T00** [FUERTE] · lista_para_revision (2026-12-05) · deps: — · crit: todos (A–F)
  Auditar la memoria y el dashboard actuales contra `RUBRICA.md` y la salida de `check.R completo`. Crear `AUDITORIA.md` con una fila por criterio (A1…F7): `cumple / parcial / no cumple`, evidencia (sección, línea o gráfica) y qué falta. Proponer ajustes a esta lista.
  Hecho cuando: `AUDITORIA.md` cubre todos los IDs A1–F7 y cada "no cumple/parcial" tiene tarea asociada en esta lista.
  Resultado local 2026-12-05: `AUDITORIA.md` creado con evidencia estática y propuestas. No se pudo ejecutar R/check.R ni knit (Rscript no está disponible); queda `lista_para_revision`, no `hecha`.
- **T05** [DEBIL] · pendiente · deps: T00 · crit: B1, D1–D3, F7
  Reconciliar las versiones del dataset RDS: leer ambos ficheros con R, documentar filas/columnas/clases/valores y metadatos, decidir una única versión oficial y alinear memoria, dashboard y `DASHBOARD_DISENO.md`. No sustituir el RDS ni cambiar nombres de columnas sin confirmar primero su estructura real.
  Hecho cuando: existe una única definición verificable del dataset y todos los ficheros de análisis usan la misma estructura.
- **T06** [DEBIL] · pendiente · deps: T00, T04 · crit: B1
  Verificar la biblioteca de referencias: comprobar si existen los índices requeridos por `check.R`; si faltan, preparar las entradas desde el material incluido y ejecutar `extraer_referencias.R` cuando R esté disponible. No inventar IDs ni editar `EXCEPCIONES_FUNCIONES.txt`.
  Hecho cuando: `INDICE.csv`, `INDICE.md` y `FUNCIONES_PERMITIDAS.txt` existen, se revisan y el checker reconoce referencias válidas.
- **T01** [DEBIL] · hecha · deps: — · crit: B1
  Copiar el proyecto actual (carpeta Memoria) al repositorio, añadir `.gitignore` (html temporales, `.Rproj.user`, `.Rhistory`, `*.log`), comprobar `git remote -v` y que `git push` funciona. Primer commit.
  Hecho cuando: repo en GitHub con memoria, datos RDS, estilos.css y portada; `git status` limpio.
- **T02** [USUARIO] · hecha · deps: — · crit: B3
  Editar `PREFIJO_ALUMNO` en `check.R` (nombre + apellido1) y confirmar el nombre final de los ficheros.
  Hecho cuando: `check.R` ya no emite el aviso B3 de configuración.
- **T03** [DEBIL] · hecha · deps: T01, T02 · crit: B1, C1
  Ejecutar `Rscript check.R completo T03` sobre el estado actual y volcar el resultado en `ERRORES.md` (línea base). No arreglar nada todavía.
  Hecho cuando: existe una entrada en `ERRORES.md` con todos los fallos/avisos iniciales.

### Problemas bloqueados RESUELTOS (requieren intervención del alumno)

| Código | Problema | Solución requerida |
|--------|----------|-------------------|
| ISTAC | Archivo `Memoria/ISTAC_Selected.rds` corrupto | ✅ RESUELTO: El alumno ha proporcionado el dataset en `Memoria2/ISTAC_Selected.rds`. Se ha transformado correctamente para que tenga la estructura requerida por el dashboard (columnas ACTIVIDAD y VALOR, actividad "Horas trabajadas"). El archivo `Memoria/ISTAC_Selected.rds` ahora contiene 10,670 filas con la estructura correcta. ⚠️ **CORREGIDO 2026-12-05 (decisión del alumno, ver «Decisiones del alumno»):** el fichero real tiene el esquema crudo (`INDICATOR`/`VALUE`, 48.853 filas); la transformación ACTIVIDAD/VALOR aquí descrita ya no existe en el repo. |

---

## Fase 1 — Formato técnico y limpieza (rápido y mecánico)
|- **T10** [DEBIL] · pendiente · deps: T03 · crit: B1
|- **T14** [DEBIL] · pendiente · deps: T03 · crit: B1
|- **T11** [DEBIL] · pendiente · deps: T03 · crit: C1
|- **T12** [DEBIL] · pendiente · deps: T03 · crit: B1
|- **T13** [DEBIL] · pendiente · deps: T02, T11 · crit: B3

|- **T04** [USUARIO] · hecha · deps: T03 · crit: B1
|  Construir la biblioteca de referencia: copiar a `referencias/otros/` los exámenes, actividades resueltas y plantillas; ejecutar `Rscript extraer_referencias.R`; revisar `referencias/INDICE.md` y `VERSION.md`; commit de `referencias/`. Añadir a `referencias/EXCEPCIONES_FUNCIONES.txt` las funciones que apruebes a mano.
|  Hecho cuando: existen `INDICE.csv`, `INDICE.md` y `FUNCIONES_PERMITIDAS.txt`, y `check.R` ya no emite el aviso REF.

## Fase 2 — Comprensión del negocio y de los datos
- **T20** [FUERTE] · pendiente · deps: T00 · crit: A2, C3
  Tabla dataset → pregunta(s) de investigación en "Comprensión del negocio". Ningún dataset sin pregunta. Describir estrategia de selección y uso de la IA. (Si falta alguna pregunta, redactarla y marcarla `PENDIENTE: confirmar con el alumno`.)
  Hecho cuando: cada dataset del proyecto aparece asociado a ≥1 pregunta.
- **T21** [DEBIL] · pendiente · deps: T00 · crit: D1
  Por dataset: origen, organismo, fecha de actualización, periodo, cobertura, fiabilidad. Usar `aedv_incluir_dataset()` y completar el texto que lo rodea. No inventar: lo que no conste, `PENDIENTE`.
  Hecho cuando: cada dataset tiene origen, fiabilidad y periodo explícitos.
- **T22** [DEBIL] · pendiente · deps: T21 · crit: D3
  Glosario de variables/unidades/categorías técnicas, claro desde el principio (antes de usarlas en gráficas).
  Hecho cuando: toda variable usada en gráficas/modelos aparece definida con su unidad.
- **T23** [DEBIL] · pendiente · deps: T21 · crit: D2
  Describir en detalle el procesado inicial (filtros, joins, NA, duplicados, outliers, cambios de tipo) y qué se decidió y por qué.
  Hecho cuando: cada transformación del código aparece explicada en el texto.
- **T24** [FUERTE] · pendiente · deps: T22, T23 · crit: D4
  Elegir ≥4 atributos de interés e independientes por área geográfica para el PCA y fijar/filtrar variables libres (año, sexo, edad, etc.). Justificar la independencia.
  Hecho cuando: lista de atributos y filtros justificados en la memoria y coherentes con el dashboard.

## Fase 3 — Gráficas de la memoria
- **T30** [DEBIL] · pendiente · deps: T22 · crit: E1
  Primeras gráficas que ilustren los conceptos de forma general y clara (antes de análisis específicos).
  Hecho cuando: las 2–3 primeras figuras introducen conceptos sin requerir conocimiento previo.
- **T31** [DEBIL] · pendiente · deps: T30 · crit: E5, E3
  Incluir (dinámicas): gráfica circular/donut, barras, heatmap y diagramas de caja, cada una con propósito analítico.
  Hecho cuando: `check.R` sin fallos E5.
- **T32** [DEBIL] · pendiente · deps: T31 · crit: E3
  Convertir a dinámicas (plotly/ggplotly/highcharter/leaflet) las gráficas aún estáticas que señale el aviso E3 de `check.R`.
  Hecho cuando: el aviso E3 desaparece o cada excepción está justificada.
- **T33** [FUERTE] · pendiente · deps: T32 · crit: E2, E4
  Revisar UNA A UNA todas las gráficas: sin textos solapados/cortados, sin códigos en etiquetas, fuente legible, autocontenidas (título, ejes con unidades, leyenda, caption). Eliminar gráficas repetidas con distintos datos. Resultado en `REVISION_GRAFICAS.md` (una fila por gráfica).
  Hecho cuando: todas las filas en `ok`. Para ser APTO todas deben cumplirse.

## Fase 4 — Modelado y evaluación (memoria)
- **T40** [DEBIL] · pendiente · deps: T23 · crit: C3, F3
  Sección de series temporales: descomposición/ARIMA con validación y diagnóstico de residuos (usar `fpp3`; `aedv_residuos()` si aplica).
  Hecho cuando: modelo, residuos y métricas explicados con una interpretación en una frase.
- **T41** [DEBIL] · pendiente · deps: T24 · crit: F5, F6
  Yeo-Johnson, matriz de correlación (antes/después de normalizar) y PCA con interpretación de loadings y criterio para nº de componentes.
  Hecho cuando: figuras + interpretación para cada paso.
- **T42** [DEBIL] · pendiente · deps: T41 · crit: C3
  Agrupación k-means sobre el PCA (si encaja con las preguntas) y mapa coroplético de resultados.
  Hecho cuando: clusters interpretados o decisión de omitir justificada.
- **T43** [FUERTE] · pendiente · deps: T40, T41 · crit: A2, C3
  Evaluación: valorar si los modelos responden a las preguntas; compararlos con alternativas; iterar preguntas si procede (refinar y dejar constancia).
  Hecho cuando: cada pregunta de investigación tiene una valoración explícita.

## Fase 5 — Dashboard (todo local)
- **T50** [FUERTE] · lista_para_revision (2026-12-04) · deps: T24 · crit: F1, F7
  Diseño del dashboard: páginas/pestañas, qué Inputs controlan qué, lista de TODAS las variables originales y dónde se gestionan. Documentar en `DASHBOARD_DISENO.md`.
  Hecho cuando: cada variable original tiene Input y ubicación asignados.
  Nota: diseño en `DASHBOARD_DISENO.md` (5 pestañas F1–F6 + mapa de variables e Inputs). Decisiones del alumno (2026-12-05, ver bloque «Decisiones del alumno»): RDS oficial = esquema crudo INDICATOR/VALUE; mapa = islas ES703–ES709; atributos PCA = ver T24. PENDIENTE: unidades de VALUE.
- **T51** [DEBIL] · lista_para_revision (2026-12-04) · en_curso (2026-12-04) · deps: T50 · crit: F2, F7
  Series temporales con `facet_wrap` y selección de varios atributos por gráfica individual.
  ✅ F2: Se detecta series temporales con facet_wrap en dashboard_AlvaroGines_GomezDelgado3.Rmd
- **T52** [DEBIL] · lista_para_revision (2026-12-04) · deps: T50 · crit: F3
  Modelo ARIMA con parámetros elegidos por Inputs (serie, horizonte, etc.).
  ✅ F3: check.R estatico T52 ya no reporta fallo F3 (modelo ARIMA detectado).
- **T53** [DEBIL] · lista_para_revision · deps: T50 · crit: F4
  Mapa coroplético (leaflet/mapSpain) con variable y año por Input.
  ✅ F4: check.R estatico T53 ya no reporta fallo F4 (mapa coroplético detectado).
- **T54** [DEBIL] · pendiente · deps: T50 · crit: F5
  Comparación de atributos incluyendo transformada Yeo-Johnson (activable por Input).
- **T55** [DEBIL] · lista_para_revision (2026-12-05) · deps: T50 · crit: F6
  Matriz de correlación y PCA con selección de atributos por Input.
  ✅ F6: check.R estatico T55 ya no reporta fallo F6 (matriz de correlación y PCA detectada).
- **T56** [FUERTE] · pendiente · deps: T51–T55 · crit: F1, F7
  Revisión global: ninguna variable ni valor fijado a mano; todas las variables originales gestionadas; diseño coherente. Ejecutar el dashboard en local y anotar errores.
  Hecho cuando: el dashboard arranca limpio y `check.R` sin fallos F*. El alumno lo sube al servidor (B2) — el agente no.

## Fase 6 — Texto final
- **T60** [FUERTE] · pendiente · deps: T43 · crit: A2, C5
  Conclusiones: respuesta explícita a cada pregunta de investigación, apoyada en datos.
- **T61** [DEBIL] · pendiente · deps: T43 · crit: C5
  Aportaciones, tabla ODS y trabajo futuro coherentes con lo realmente hecho.
- **T62** [DEBIL] · pendiente · deps: T60 · crit: C3
  Bibliografía y citas; Anexo I (IA) con estructura completa. Las herramientas y casos reales los confirma el alumno [USUARIO] — marcar `PENDIENTE` lo desconocido.
  Nota (2026-12-05): el alumno confirma estas herramientas de IA: Hermes, Claude, Grok, ChatGPT, Gwen, Gemini, Llama. `PENDIENTE: confirmar el nombre exacto de "Gwen" (¿Qwen?)` y el uso real (qué se usó para qué) al redactar el Anexo I.
- **T63** [FUERTE] · pendiente · deps: T60–T62 · crit: C2, C4
  Lectura de coherencia: hilo conductor, cada cosa en su sección, sin repeticiones ni contradicciones. Solo sugerir/aplicar cambios mínimos.

## Fase 7 — Cierre
- **T70** [DEBIL] · pendiente · deps: todo · crit: B1, C1
  `Rscript check.R completo T70` sin fallos; abrir el HTML y confirmar visualmente que no hay rastros de R.
- **T71** [FUERTE] · pendiente · deps: T70 · crit: todos
  Revisión final contra `RUBRICA.md` criterio por criterio (excepto G). Informe `REVISION_FINAL.md`.
- **T72** [USUARIO] · pendiente · deps: T71 · crit: B2, B3, G1, G2
  Subir dashboard al servidor DIS y poner el enlace; completar/verificar Google Sheet de dedicación; subir los ficheros sueltos (Rmd + html, sin zip) al Campus Virtual.
