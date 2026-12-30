# Historial de cambios

## [0.13.0] - 2026-12-29

### Añadido

- Regla de operaciones fuera de la interfaz: quien crea datos por comando, script, cargador o seeder deja el mismo estado
  que la pantalla normal, incluido el asistente de alta, y entra con cada rol antes de entregar accesos.

## [0.12.0] - 2026-12-27

### Añadido

- Regla de coordinación entre sesiones: registro local `.active-work/` con un archivo por tarea, que reserva la tarea y
  su número; mensajes `NECESITO`, `HALLAZGO`, `CAMBIO` y `LISTO`; y reparto de recursos compartidos. Un mensaje de otra
  sesión nunca equivale a la aprobación del usuario.

## [0.11.0] - 2026-12-27

### Añadido

- Regla de documentación aprobada: la aprobación del usuario autoriza su commit y su push inmediatos, con búsqueda de
  secretos, solo los archivos del documento y comprobación en el remoto. No se aplica a código, releases ni tags.

## [0.10.0] - 2026-12-27

### Añadido

- Regla de cierre de ciclo: toda rama, worktree o subsesión se cierra cuando se cumple el motivo por el que se abrió.
  Incluye el procedimiento de cierre en el protocolo, la regla en la plantilla de reglas de desarrollo y su
  comprobación al terminar `IMPLEMENT` y en la validación final.

## [0.9.0] - 2026-12-15

### Cambiado

- Regla de nombres de plugins de Moodle: el componente no lleva guion bajo dentro del nombre
  (`block_ceibadashboard`) y la carpeta local se llama igual que el repositorio `moodle-<componente>`.

## [0.8.0] - 2026-12-15

### Añadido

- Regla de nombres en la plantilla de reglas de desarrollo: los repositorios de plugins de Moodle se llaman
  `moodle-<componente>` y el componente es el nombre que instala Moodle.

## [0.7.0] - 2026-12-12

### Cambiado

- Renombrada la skill a **Ceiba Orchestrator** (`ceiba-orchestrator`).
- Actualizadas las rutas de instalación, instrucciones de carga y ejemplos.

## [0.6.0] - 2026-12-12

### Añadido

- Opción `copilot` en el instalador para copiar la skill a `.agents/skills`.
- Detección automática de Copilot en `auto` cuando el ejecutable está disponible en el `PATH`.

## [0.5.0] - 2026-12-12

### Añadido

- Instalador Bash con detección de Codex, Claude Code, Gemini CLI y Kimi Code CLI.
- Instalación por usuario o proyecto con protección de cambios locales.
- Comandos de instalación por cliente y comprobación de carga.

### Cambiado

- Distribución de Decision Orchestrator como paquete Agent Skills con cuatro plantillas y dos referencias.
- Reglas de revisión, aprobación y escritura coordinada entre agentes para el protocolo 0.4.
