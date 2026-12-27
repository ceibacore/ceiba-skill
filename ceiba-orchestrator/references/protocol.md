# Protocolo v0.6

## 1. Contexto persistente del sistema (`project-context/`)

Dado que las sesiones y proveedores de IA son sin estado (*stateless*), la memoria operativa del sistema reside en dos archivos versionados en `project-context/` (o ruta equivalente indicada por el usuario):

- `project-context/system-context.md`: catálogo de repositorios del sistema (`repo-id`), arquitectura macro, límites entre servicios, stack tecnológico y versiones verificadas, **contratos entre sistemas** (`CTR-001`…: APIs, eventos, esquemas compartidos) y reglas de negocio críticas (`BR-001`…). **Prohibido** incluir inventarios exhaustivos de archivos o métodos internos.
- `project-context/development-rules.md`: reglas obligatorias de ingeniería y control de versiones aplicables a todos los repositorios (por defecto: flujo Git-Flow por repositorio, commits en inglés, código fuente y nombres de archivos/carpetas en inglés, estándares de pruebas y seguridad).

### Reglas de gobierno del contexto global

- **Lectura obligatoria:** Todo agente debe leer ambos archivos al iniciar cualquier intervención antes de planificar, auditar o implementar.
- **No sobreescritura destructiva:** `INIT` crea ambos archivos solo si no existen. Durante `PLAN`, `REVIEW`, `VALIDATE` e `IMPLEMENT` son de solo lectura como fuente normativa; cualquier incumplimiento detectado en un plan o código se registra como hallazgo (`CHALLENGE` / `CORRECT`) citando la regla violada (ej. `development-rules.md :: Git-Flow`).
- **Actualización controlada:** `system-context.md` solo se actualiza mediante `SYNC-CONTEXT` autorizado cuando cambia un repositorio, contrato, tecnología o regla de negocio del sistema, preservando intactas las secciones marcadas como curadas manualmente.
- **Interoperabilidad opcional:** En `INIT`, el agente puede sugerir (sin modificar sin permiso) enlazar `project-context/` desde `AGENTS.md`, `CLAUDE.md` o `GEMINI.md` si el workspace utiliza agentes autónomos locales.

## 2. Archivos por tarea (`features/<id>/`)

- `requirements.md`: objetivo, requisitos con IDs `REQ-001`…, restricciones, exclusiones y preguntas abiertas. Preservar el requerimiento original omitiendo secretos y datos privados innecesarios.
- `architecture.md`: alternativas relevantes, solución propuesta, dependencias, riesgos e impactos sobre `system-context.md` y contratos entre repositorios.
- `implementation-plan.md`: pasos, orden de despliegue multi-repo, mapa de impacto en código por `repo-id`, dependencias, pruebas y condiciones de reversión.
- `acceptance-criteria.md`: criterios verificables vinculados a `REQ-XXX`, contratos y reglas de `development-rules.md`.
- `decision-ledger.md`: único registro acumulativo de decisiones por tarea; no duplicar la documentación completa.
- `.revisions/<revision-id>/`: snapshots inmutables de los documentos de tarea por revisión (`r001`, `r002`…).

Utilizar rutas existentes indicadas por el usuario en vez de duplicar documentos. En el ledger, las rutas de tarea son relativas a `features/<id>/`; las del contexto global usan `project-context/...` y las de código usan `repo:<repo-id>:<ruta>`.

## 3. Identidad y resolución de revisiones en Git

- Cada intervención tiene ID `BLK-0001`, `BLK-0002`… y cada decisión `DEC-0001`, `DEC-0002`… único y secuencial dentro de la tarea. Registrar fecha ISO 8601 (si disponible), proveedor, modelo, rol y procedencia de identidad (`runtime | declarada por usuario | desconocida`).
- Toda referencia documental incluye `ruta :: encabezado :: revisión`.
- **Regla anti-paradoja en Git sin commit:** Nunca usar `HEAD` para archivos modificados o no comprometidos, y nunca ejecutar `git commit` sin autorización explícita (la aprobación de un documento autoriza su commit y su push, ver sección 9). Si existen cambios sin commit en el árbol de trabajo (por ejemplo, entre `PLAN` y `REVIEW`), el agente **debe** guardar un snapshot en `.revisions/<revision-id>/` con los cuatro documentos vigentes de la tarea, sin incluir el registro acumulativo ni snapshots anteriores. Conservar también la revisión del contexto global mediante commit o copia en el snapshot. No reutilizar IDs ni sobrescribir snapshots. Registrar hashes SHA-256 para archivos de código inspeccionados para que el siguiente proveedor tenga una referencia exacta y verificable.

Un solo responsable serializa los cambios a documentos, snapshots y registro. En una auditoría de solo lectura, solicitar una revisión conservada si aún no existe.

Ejemplo documental: `architecture.md :: Diseño técnico y contratos entre sistemas :: .revisions/r001/architecture.md`.

## 4. Referencias a código multi-repositorio y mapa de impacto

La trazabilidad profunda (`repositorio -> ruta -> archivo -> módulo/clase/método`) se exige **únicamente** para los elementos directamente creados, modificados o inspeccionados dentro del alcance de la tarea activa.

- **Formato técnico:** `repo:<repo-id>:<ruta> :: <módulo/símbolo/método> :: <líneas verificadas o pendiente> :: <commit | sha256:<hash> | working-tree-unverified | pendiente-acceso-repo> :: <INSPECT | MODIFY | CREATE | DELETE | TEST> (previsto|real)`.
- **Regla de frontera entre repositorios:** Un repositorio consumidor (ej. `web-app`) debe referenciar el **contrato** (`CTR-XXX` o endpoint/evento) y su propio punto de integración, no métodos internos privados del repositorio proveedor (ej. `core-api`). Si se requiere modificar ambos lados, documentar cada lado en su propio `repo-id` y explicitar el contrato que los une.
- **Degradación segura sin acceso:** Si un `repo-id` involucrado está marcado como `remoto/sin-acceso` en la sesión actual, registrar el contrato y marcar el archivo/método remoto como `pendiente-acceso-repo`; nunca inferir ni inventar rutas o métodos remotos.
- Para archivos nuevos usar `CREATE (previsto)` y ruta propuesta conforme a `development-rules.md`, sin inventar líneas.

El `implementation-plan.md` incluye una tabla compacta:
`repo:<repo-id>:<ruta> | módulo / archivo / método | cambio previsto | contrato / impacto | prueba`

## 5. Comunicación compacta en chat

- Omitir saludos, introducciones, narración de pasos rutinarios y recapitulaciones.
- Usar bloques compactos: `Estado / Bloque`, `Archivos`, `Hallazgos o bloqueos`, `Siguiente acción` (omitir apartados vacíos salvo `Estado / Bloque`).
- **Presupuesto de palabras:** Máximo orientativo de **100 palabras** en turnos sin hallazgos (`INIT`, `PLAN` limpio, `CONSOLIDATE`, `IMPLEMENT`). En `REVIEW` y `VALIDATE` con hallazgos, permitir **1 línea compacta adicional por hallazgo crítico, alto o medio** (`DEC-XXXX [gravedad]: resumen de impacto y corrección`), manteniendo la evidencia extensa únicamente en `decision-ledger.md`.

## 6. Semántica de decisiones y puertas de estado

- `PROPOSE`: plantea una decisión inicial.
- `CHALLENGE`: cuestiona una decisión o señala violación de `system-context.md` / `development-rules.md`, sin anularla.
- `CORRECT`: propone reemplazar o modificar una decisión anterior, sin aplicarla todavía.
- `SUPPORT`: ratifica o complementa una decisión con evidencia o prueba.
- `RESOLVE`: consolida una objeción aceptándola, rechazándola con evidencia o dejándola abierta (`CONSOLIDATE` autorizado).
- `OBSERVE`: registra una limitación, prueba ejecutada, desviación o revisión limpia dentro del alcance.

Gravedad: `crítica` (seguridad grave, pérdida de datos, ruptura de contrato en producción o imposibilidad de cumplir objetivo), `alta` (incumplimiento relevante, violación de regla obligatoria de desarrollo o riesgo material), `media` (defecto acotado), `baja` (mejora opcional), `ninguna` (sin hallazgo).

### Transiciones de estado

`INIT` → `PLANNED` → `REVIEWED` → `VALIDATED` → `CONSOLIDATED` → `APPROVED` → `IMPLEMENTED` (estados auxiliares: `BLOCKED`, `NEEDS_REVIEW`).

- **Regla de consolidación:** `CONSOLIDATE` pasa a `CONSOLIDATED` únicamente cuando todos los cambios aplicados provienen de correcciones respaldadas en `REVIEW`/`VALIDATE` y no quedan conflictos críticos/altos abiertos. Si `CONSOLIDATE` introduce cambios nuevos o fuera del alcance revisado, debe marcar `NEEDS_REVIEW` antes de solicitar aprobación humana.
- **Vigencia de aprobación:** Toda aprobación humana referencia el ID de revisión exacto (ej. `r002` o hash de commit). Cualquier cambio material posterior invalida la aprobación vigente.

## 7. Control operacional y concurrencia

- **Verificación de concurrencia:** En el paso 1 se registra el último `BLK-XXXX` existente (y el SHA-256 de `decision-ledger.md` si hay acceso a shell). Antes de escribir en el paso 4, se relee o recalcula el hash; si difiere, se detiene la escritura, se reconcilian los bloques nuevos y se reasignan IDs consecutivos.
- **Límite de rondas:** Tras una revisión sin hallazgos nuevos o tras 3 rondas de auditoría, presentar pendientes al usuario y esperar decisión explícita. Nunca convertir un límite en aprobación automática.

## 8. Cierre de ciclo: ramas, worktrees y subsesiones

Las ramas, worktrees y subsesiones que sobreviven a su motivo confunden a agentes y desarrolladores: parecen trabajo pendiente. Todo elemento abierto tiene un motivo, un responsable (quien lo abrió) y un final.

**Al abrir:** comprobar primero si ya existe una rama, worktree o subsesión para el mismo motivo y reutilizarla. Nombrar la rama con el ID de la tarea. Registrar en el ledger, si la tarea lo tiene, lo que se abre y para qué.

**Cuándo se cierra:**

| Situación | Acción |
| --- | --- |
| Motivo cumplido y rama ya integrada | Borrar worktree, rama local y rama remota |
| Motivo cumplido y rama sin integrar | Fusionarla por git-flow, verificar y borrar |
| Plan o documento aprobado, o a la espera de decisión | Fusionar el documento a `develop`; el estado pendiente vive en el documento, no en la rama |
| Motivo descartado o reemplazado | Pedir confirmación al usuario, dejar constancia del motivo y borrar |
| Trabajo en curso o pausado | Conservar y anotar qué falta y quién lo retoma |
| Subsesión con su resultado entregado | Verificar el resultado, integrar su rama y archivar la sesión |

**Orden de cierre:**

1. Confirmar que nadie lo usa: sin sesión activa ni procesos en el worktree, `git status --porcelain` vacío y sin archivos ignorados que haya que conservar.
2. Confirmar que está integrado: `git merge-base --is-ancestor <rama> develop`. Comprobar por separado la rama local y la remota, porque pueden diferir.
3. `git worktree remove <ruta>`, sin `--force`. Si se niega, revisar qué contiene.
4. `git branch -d <rama>`, nunca `-D` salvo confirmación del usuario para esa rama.
5. Borrar la rama remota (`git push origin --delete <rama>`) con la misma autorización que cualquier push.
6. Archivar las subsesiones terminadas con el visto bueno del usuario.

**Excepciones:** las ramas permanentes (`main`, `develop` y las que declare `development-rules.md`) no se cierran.

**Al terminar cada tarea:** listar ramas y worktrees de los repositorios tocados (`git branch -a`, `git worktree list`) y declarar en la entrega lo cerrado y lo que queda abierto con su motivo.

## 9. Documentación aprobada: commit y push automáticos

Un documento que solo existe en un disco se puede perder. La aprobación del usuario sobre un documento autoriza también guardarlo y publicarlo.

**Qué incluye:** planes, requisitos, arquitectura, criterios, registros de decisiones, snapshots de `.revisions/`, contexto del sistema, reglas de desarrollo y registros de cierre o publicación de una tarea ya aprobada.

**Qué no incluye:** código de producto, configuración, releases, tags y ramas permanentes de otros repositorios. Tampoco los borradores: se pueden guardar en una rama, pero no se fusionan como aprobados.

**Procedimiento:**

1. Comprobar que el repositorio remoto es el previsto para documentación y que es privado si el contenido es interno.
2. Buscar secretos y datos privados. Si aparece alguno, no publicar y avisar.
3. Añadir solo los archivos del documento aprobado, por ruta. Nunca `git add -A` si hay cambios de otras personas o sesiones.
4. Hacer commit en una rama por git-flow, con el ID de la tarea, fusionarla a `develop` y hacer push de `develop`, sin `--force`.
5. Comprobar en el remoto que los archivos están (`git ls-tree -r origin/develop -- <ruta>`) y cerrar la rama según la sección 8.
6. Declarar en la entrega el commit publicado. Si el push falla, decirlo y dejar el commit local; nunca darlo por publicado.

**Al empezar y al terminar cada intervención:** revisar `git status` del repositorio de documentación. Si hay documentos aprobados sin commit, publicarlos; si no consta su aprobación, reportarlos al usuario.
