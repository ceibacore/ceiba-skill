# Ceiba Skill · Decision Orchestrator

Planifica y revisa cambios de software entre uno o varios repositorios. Permite que un agente prepare el plan, otro contraste sus decisiones y el usuario autorice una revisión concreta antes de implementar. Cada sesión retoma el trabajo desde archivos compartidos.

**Versión 0.4.1** · [Licencia MIT](LICENSE) · [Instrucciones del agente](decision-orchestrator/SKILL.md)

## Instalación

Copia la carpeta completa `decision-orchestrator/` desde este repositorio. El cliente descubre la skill mediante `SKILL.md` y carga sus recursos cuando los necesita. La instalación depende del cliente que ejecuta el modelo.

| Cliente | En la raíz del proyecto | Para el usuario |
| --- | --- | --- |
| [OpenAI Codex](https://learn.chatgpt.com/docs/build-skills) | `.agents/skills/` | `~/.agents/skills/` |
| [Anthropic Claude Code](https://code.claude.com/docs/en/skills) | `.claude/skills/` | `~/.claude/skills/` |
| [Google Gemini CLI](https://geminicli.com/docs/cli/skills/) | `.agents/skills/` | `~/.agents/skills/` |
| [Moonshot Kimi Code CLI](https://moonshotai.github.io/kimi-code/en/customization/skills) | `.agents/skills/` | `~/.agents/skills/` |

Desde la raíz de este repositorio, ejecuta en Bash o WSL la instalación para tu usuario. Selecciona la carpeta correspondiente al entorno donde corre el cliente.

```bash
destino="$HOME/.agents/skills"
# Para Claude Code, usa en su lugar la siguiente asignación
# destino="$HOME/.claude/skills"
mkdir -p "$destino"
if [ -e "$destino/decision-orchestrator" ] || [ -L "$destino/decision-orchestrator" ]; then
    echo "Ya existe una instalación. Revisa los cambios locales antes de actualizar."
else
    cp -R decision-orchestrator "$destino/"
fi
```

Para instalar en un proyecto, cambia `destino` por la ruta absoluta a la carpeta indicada en la tabla. Kimi busca las skills del proyecto desde la raíz Git. Si usas los tres clientes que comparten `.agents/skills/`, basta una copia por entorno.

### Comprobar la carga

Abre una sesión nueva en un proyecto de prueba. Busca `decision-orchestrator` en el catálogo de skills del cliente. En Codex puedes escribir `$decision-orchestrator`, en Claude Code `/decision-orchestrator`, en Gemini CLI consultar `/skills list` y en Kimi Code CLI usar `/skill:decision-orchestrator`.

> Usa decision-orchestrator en modo de solo lectura. Lee references/protocol.md e indica qué cuatro documentos forman una revisión y cuándo se permite implementar.

Comprueba que identifica requisitos, arquitectura, plan y criterios de aceptación, y exige una revisión consolidada aprobada por el usuario sin conflictos críticos o altos abiertos.

### Otros modelos, chats y API

Si el cliente admite [Agent Skills](https://agentskills.io/specification), instala la misma carpeta en su ruta de descubrimiento. En un chat sin cargador de skills, adjunta `SKILL.md`, el protocolo y las plantillas pertinentes, junto con los documentos de trabajo autorizados. Pide explícitamente la etapa y guarda las propuestas de forma manual. En una integración por API, la aplicación debe proporcionar esos archivos y gestionar las escrituras.

El usuario elige cada proveedor y comparte solo los archivos autorizados. La skill carece de conectores a proveedores y de un servicio de sincronización. Antes de cambiar de sesión, confirma que ambas pueden consultar la misma revisión.

## Ejemplo de trabajo entre agentes

Usa una carpeta de prueba con permisos de escritura. Los ejemplos se ejecutan por separado. Sustituye `r002` por la revisión real que hayas revisado.

| Etapa | Petición de ejemplo |
| --- | --- |
| INIT | Inicializa el contexto del proyecto desde los repositorios disponibles. Conserva mis reglas manuales. |
| PLAN | Planifica FEAT-001 para añadir el campo opcional idioma al perfil en la API y en la web. Incluye compatibilidad y reversión. |
| REVIEW | Audita FEAT-001 contra el contrato de la API. Registra los hallazgos en el historial y conserva el plan vigente. |
| VALIDATE | Contrasta cada objeción con las pruebas y el código disponible. Identifica lo que sigue pendiente. |
| CONSOLIDATE | Autorizo consolidar las correcciones respaldadas de FEAT-001. Conserva la revisión previa y presenta la nueva. |
| IMPLEMENT | Apruebo FEAT-001, revisión r002, y autorizo implementar exclusivamente ese alcance. |
| SYNC-CONTEXT | Actualiza el contrato global del perfil con los cambios implementados y comprobados. |

Un cambio material exige una nueva revisión y aprobación. Para evitar que dos agentes asignen el mismo identificador, designa un único escritor por tarea. Comparar hashes ayuda a detectar cambios concurrentes, pero el protocolo depende de esa coordinación.

## Estructura y alcance de la auditoría

El paquete incluye los recursos necesarios para ejecutar el protocolo manualmente. El nombre de la carpeta coincide con el campo YAML `name`. El archivo de entrada distingue mayúsculas y minúsculas.

```text
decision-orchestrator/
├── SKILL.md
├── assets/
│   ├── system-context.template.md
│   ├── development-rules.template.md
│   ├── task-docs.template.md
│   └── decision-ledger.template.md
└── references/
    ├── protocol.md
    └── evaluation.md
```

Las cuatro plantillas definen el contexto, las reglas, los documentos por tarea y el historial. La plantilla de reglas propone Git Flow y código en inglés. Revisa esas convenciones al inicializar cada proyecto. Los scripts y metadatos específicos de un cliente son opcionales.

**Archivos generados en el proyecto**

- `project-context/` contiene `system-context.md` y `development-rules.md`.
- `features/FEAT-001/` contiene `requirements.md`, `architecture.md`, `implementation-plan.md`, `acceptance-criteria.md` y el historial acumulativo `decision-ledger.md`.
- `features/FEAT-001/.revisions/r001/` conserva la revisión cuando hay cambios pendientes de commit. Al compartir archivos, incluye esta carpeta oculta y excluye secretos.

**Verificación local.** Se revisaron el formato, las rutas internas y las plantillas. La tabla recoge compatibilidad documentada por los clientes. La activación efectiva y el cumplimiento del flujo deben probarse en cada cliente y versión. Consulta el [protocolo](decision-orchestrator/references/protocol.md) y los [casos de evaluación](decision-orchestrator/references/evaluation.md), que incluyen aprobación ausente, repositorio inaccesible y modificaciones concurrentes.
