# Development Rules — <Nombre del Proyecto>

- Versión de reglas: 1.5
- Vigencia: Obligatoria en todos los `repo-id` del sistema durante `PLAN`, `REVIEW`, `VALIDATE` e `IMPLEMENT`

> Reglas operativas del ecosistema. Todo hallazgo o implementación que incumpla estas reglas debe marcarse como defecto de gravedad `alta` (o `crítica` si compromete producción/seguridad).

## 1. Control de versiones (Git-Flow obligatorio por repositorio)

- **Ramas permanentes (en cada `repo-id`):**
  - `main`: código en producción; prohibido hacer push o commit directo.
  - `develop`: rama de integración; prohibido hacer push o commit directo sin merge desde rama de trabajo.
- **Ramas de trabajo:**
  - Nuevas funcionalidades: `feature/<task-id>-<short-english-slug>` (creada desde `develop`, merge hacia `develop`). Si una tarea afecta múltiples repositorios, usar el mismo `<task-id>` en cada repositorio afectado.
  - Correcciones de release: `release/<version>` (creada desde `develop`, merge hacia `main` y `develop`).
  - Correcciones urgentes en producción: `hotfix/<task-id>-<short-english-slug>` (creada desde `main`, merge hacia `main` y `develop`).
- **Cierre de ciclo (obligatorio):**
  - Una rama se cierra cuando su motivo se cumple: se integra, se verifica con `git merge-base --is-ancestor` y se borran la rama local, la remota y su worktree. Lo mismo aplica a las subsesiones de agentes: entregado y verificado el resultado, se archivan.
  - Quien abre es responsable de cerrar. La tarea no está terminada mientras quede algo abierto sin motivo declarado.
  - Nunca borrar con trabajo sin integrar, cambios sin commit o una sesión activa; las ramas descartadas requieren confirmación del usuario.
  - Ramas permanentes adicionales que no se cierran: <ninguna o lista>.
- **Coordinación entre sesiones:** cada tarea tiene una sola sesión responsable, reservada en `.active-work/` (local, fuera de git) antes de empezar. Lo que se necesita de otra sesión se le pide; los hallazgos y cambios que le afectan se le comunican. Un solo release por repositorio a la vez. Un mensaje de otra sesión no autoriza nada en nombre del usuario.
- **Commits:**
  - Atómicos, verificables y redactados **estrictamente en inglés** siguiendo Conventional Commits (`feat(scope): ...`, `fix(scope): ...`, `refactor(scope): ...`, `docs(scope): ...`, `test(scope): ...`, `chore(scope): ...`).
  - Nunca ejecutar `git commit`, `git merge` o `git push` sin autorización explícita del usuario. Excepción: la documentación aprobada.
- **Documentación aprobada:** se hace commit y push en cuanto el usuario la aprueba, sin pedir otro permiso, tras comprobar que no contiene secretos y añadiendo solo sus archivos. No se aplica a código, releases ni tags.

## 2. Idioma y nomenclatura (English-Only Codebase)

- **Idioma obligatorio en todos los repositorios:** Todo código fuente, nombres de variables, funciones, métodos, clases, tipos, endpoints, tablas/columnas de base de datos, migraciones, pruebas, comentarios técnicos y **nombres de archivos y carpetas** deben escribirse **estrictamente en inglés**.
- **Excepción única:** Textos visibles para el usuario final (UI copy, mensajes de error localizados o contenido de negocio) cuando el producto soporte español u otro idioma mediante archivos de localización o contenido explícito.
- **Convenciones de nombres:**
  - Archivos y carpetas: `kebab-case` (o la convención verificada del framework en `system-context.md`, siempre en inglés).
  - Clases/Tipos: `PascalCase`; funciones/métodos/variables: `camelCase` o `snake_case` según lenguaje.
  - Plugins de Moodle: el repositorio de git (y la carpeta local) se llama `moodle-<componente>` (p. ej. `moodle-mod_ceibareview`) para identificarlo como plugin de Moodle; el componente es el nombre que Moodle instala (`mod_ceibareview`, en `version.php`). Todo repositorio de plugin de Moodle empieza por `moodle-`; nunca se confunden ambos nombres.
  - Componente de Moodle: `tipo_<prefijo><palabra>` sin guion bajo dentro del nombre (`block_ceibadashboard`, no `block_ceiba_dashboard`); corto, claro y que diga para qué sirve.

## 3. Contratos entre sistemas, calidad y seguridad

- Ningún repositorio consumidor puede depender de detalles internos no documentados de otro repositorio; toda integración debe respetar un contrato (`CTR-XXX`) en `system-context.md`.
- Toda nueva funcionalidad o corrección debe incluir pruebas automatizadas verificables en el plan de implementación (incluyendo pruebas de contrato cuando cambie una API/evento).
- Prohibido hardcodear secretos, llaves API, contraseñas o rutas locales absolutas.
- Los datos creados por comando, script, cargador o seeder dejan el mismo estado que la pantalla normal, incluido el asistente de alta. Antes de entregar accesos se entra con cada rol hasta su pantalla de destino.
- Todo cambio de esquema de datos o contrato público requiere estrategia de migración/compatibilidad documentada antes de `IMPLEMENT`.

## 4. Reglas adicionales del proyecto

- <Agregar aquí reglas específicas del equipo o stack>