# Decision Ledger — <ID de tarea>

- Protocolo: 0.4
- Tarea: <título>
- Requerimiento original: <ruta y sección>
- Contexto de proyecto: `project-context/system-context.md`, `project-context/development-rules.md`

> Historial acumulativo (*append-only*). Agregar nuevos bloques al final; no editar ni renumerar los existentes.
> Al inicializar el archivo, completar cabecera y reemplazar el siguiente bloque de ejemplo por la primera intervención real.

## BLK-0001 — PLAN

- Fecha: <ISO 8601 o desconocida>
- Proveedor: <nombre o desconocido>
- Modelo: <identificador o desconocido>
- Agente / rol: <nombre / rol>
- Identidad: <runtime | declarada por usuario | desconocida>
- Bloques revisados: ninguno
- Revisión de entrada: <id o ninguna>
- Revisión resultante: <id o sin cambios>
- Documentos consultados: `project-context/system-context.md`, `project-context/development-rules.md`, <rutas y revisiones>

### DEC-0001 — <título>

- Acción: <PROPOSE | CHALLENGE | CORRECT | SUPPORT | RESOLVE | OBSERVE>
- Referencias a decisiones: <ninguna | DEC-XXXX | BLK-XXXX (en revisión limpia)>
- Requisitos / Contratos / Reglas: <REQ-001, CTR-001, BR-001, development-rules.md :: Git-Flow, etc.>
- Referencias documentales: <ruta :: encabezado :: revisión conservada>
- Referencias técnicas: <repo:repo-id:ruta :: módulo/archivo/método :: líneas o pendiente :: commit/sha256/pendiente-acceso-repo :: acción; o no aplica>
- Decisión o hallazgo: <qué se propone o detecta>
- Justificación técnica: <por qué, restricciones y alternativa relevante>
- Evidencia: <referencia y resultado real, o no verificada>
- Gravedad: <crítica | alta | media | baja | ninguna>
- Corrección / impacto: <cambio propuesto, impacto y modo de verificarlo>
- Resultado: <propuesta | objeción abierta | respaldada | resuelta | observación>

### Cierre BLK-0001

- Estado: <INIT | PLANNED | REVIEWED | VALIDATED | CONSOLIDATED | APPROVED | IMPLEMENTED | BLOCKED | NEEDS_REVIEW>
- Conflictos pendientes: <IDs o ninguno>
- Aprobación humana: <no otorgada, o referencia y revisión exactas>
- Siguiente paso: <etapa recomendada>

<!-- Los siguientes bloques se agregan aquí. Repetir formato con IDs nuevos; para revisión sin hallazgos usar OBSERVE referenciando el BLK auditado y describir alcance y limitaciones. -->