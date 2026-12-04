# PROMPTS.md — Prompts listos para usar (cortos a propósito: las reglas viven en AGENTS.md)

## 1) Sesión TRABAJADORA (tarea de Kanban o ejecución manual)
```
Trabajas en el repo del proyecto AEDV. Lee AGENTS.md, TAREAS.md y, si existe, las últimas entradas de ERRORES.md.
Tu tarea es SOLO {ID_TAREA}. Sigue el bucle de AGENTS.md. No marques la tarea como hecha: déjala en lista_para_revision.
Termina con un resumen de 5 líneas: qué cambiaste, ficheros tocados, resultado de check.R, dudas.
```

## 2) Sesión REVISORA (otra sesión, a poder ser otro modelo; no ve el razonamiento del autor)
```
Eres revisor independiente. Lee AGENTS.md, PERMITIDO.md, la rúbrica `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx`, `referencias/INDICE.md` si ya existe y la tarea {ID_TAREA} en TAREAS.md.
1. Ejecuta Rscript check.R completo {ID_TAREA}. Si falla, devuelve la tarea a pendiente con el motivo.
2. Mira el diff del commit de la tarea (git diff main...tarea/{ID_TAREA}).
3. Para cada criterio citado en la tarea responde: CUMPLE / NO CUMPLE + evidencia concreta (sección/línea/figura). Sin impresiones generales.
4. Para CADA chunk nuevo o modificado: abre el ejemplo citado en `# BASE:` (referencias/INDICE.md) y confirma que el chunk es una adaptación reconocible de él (misma lógica y funciones, solo cambian datos/etiquetas), no solo que cita un ID. Si el código hace algo que el ejemplo no hace, NO CUMPLE.
5. Comprueba además: ¿se borró contenido sin anotarlo? ¿hay datos o fuentes inventados? ¿todo en español? ¿se tocó algo fuera del alcance de la tarea?
6. Si todo CUMPLE: fusiona la rama en main y marca la tarea 'hecha'. Si no: marca 'pendiente', lista los fallos y regístralos en ERRORES.md.
```

## 3) CRON (reanudar el trabajo cada X horas)
```
Lee AGENTS.md y TAREAS.md. Si existe el fichero .lock, termina sin hacer nada. Lee también ERRORES.md si existe. Si no, créalo.
Coge la primera tarea 'pendiente' con dependencias 'hecha' y ejecútala siguiendo AGENTS.md (UNA sola tarea).
Si no quedan tareas pendientes, escribe 'SIN TAREAS' en CRON_LOG.md. Al acabar (con éxito o no), borra .lock y añade una línea a CRON_LOG.md con fecha, tarea y resultado.
Si una tarea lleva 3 fallos, márcala 'bloqueada' y continúa con otra independiente.
```
Recomendación: un cron para trabajadora y otro, desfasado, para revisora (que solo procesa tareas en `lista_para_revision`).

## 4) Plantilla para crear tareas en Kanban (una por fila de TAREAS.md)
```
Título: {ID} — {descripción corta}
Cuerpo: Sigue AGENTS.md. Alcance, criterios y 'Hecho cuando' están en TAREAS.md bajo {ID}. Rama tarea/{ID}.
Asignado a: {perfil trabajador} · Revisión: {perfil revisor}
```
Si Kanban da problemas (workers que quedan colgados, tareas en `running` eternas), usar el bucle manual:
`Rscript check.R estatico T##` + una sesión por tarea con el prompt 1, y otra con el prompt 2.

## Nota sobre los ficheros de referencia

En la copia actual no existe `RUBRICA.md`: la rúbrica está en `Memoria/RubricaEvaluaciónProyectoPersonal.xlsx`. `ERRORES.md` puede no existir hasta que `check.R` registre el primer resultado. `referencias/INDICE.md` también está pendiente de generarse con `extraer_referencias.R`; no inventes IDs de ejemplo si aún no está disponible.
