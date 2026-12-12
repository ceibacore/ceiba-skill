# Plantillas de Documentos por Tarea (`features/<id>/`)

> Al iniciar `PLAN` en una tarea nueva, crear los cuatro archivos siguientes dentro de `features/<id>/` usando estos encabezados canónicos para garantizar referencias exactas (`ruta :: encabezado :: revisión`).

---

## Archivo 1: `requirements.md`

```markdown
# Requirements — <FEAT-XXX>: <Título>

## Objetivo
<Descripción breve del problema y resultado esperado>

## Requerimiento original
> <Preservar la petición original sustituyendo secretos y datos privados innecesarios por [REDACTADO]>

## Requisitos funcionales
- **REQ-001:** <Requisito verificable>
- **REQ-002:** <Requisito verificable>

## Restricciones y reglas aplicables
- Cumplimiento obligatorio de `project-context/system-context.md` y `project-context/development-rules.md`.
- <Restricciones técnicas, de contrato o de negocio adicionales>

## Exclusiones (Out of Scope)
- <Qué queda explícitamente fuera de esta tarea>

## Preguntas abiertas
- <Ninguna, o dudas pendientes de definición>
```

---

## Archivo 2: `architecture.md`

```markdown
# Architecture — <FEAT-XXX>: <Título>

## Contexto y alineación sistémica
<Repositorios afectados (`repo-id`) e impacto respecto a `project-context/system-context.md`>

## Alternativas evaluadas
- **Opción A (Elegida):** <Descripción, ventajas y compromisos>
- **Opción B (Descartada):** <Descripción y motivo técnico de descarte>

## Diseño técnico y contratos entre sistemas
<Componentes por `repo-id`, flujo de datos, cambios en contratos `CTR-XXX` y modelo de datos>

## Riesgos y mitigaciones
- **R-001:** <Riesgo técnico, de contrato o de negocio> → <Mitigación concreta>
```

---

## Archivo 3: `implementation-plan.md`

```markdown
# Implementation Plan — <FEAT-XXX>: <Título>

## Estrategia Git-Flow y orden de integración
- `<repo-id-1>`: rama `feature/<feat-xxx>-<short-english-slug>` desde `develop`
- `<repo-id-2>` (si aplica): rama `feature/<feat-xxx>-<short-english-slug>` desde `develop`
- Orden de despliegue/integración: <ej. 1. `core-api` (contrato retrocompatible) → 2. `web-app`>

## Mapa de impacto en código (alcance de tarea)
> Trazabilidad `repo -> ruta -> archivo -> módulo/método` únicamente para elementos afectados por esta tarea. Si un repo no es accesible en la sesión, marcar `pendiente-acceso-repo`.

| `repo:<repo-id>:<ruta>` | Módulo / Archivo / Método | Cambio previsto | Contrato / Impacto | Prueba asociada |
|---|---|---|---|---|
| `repo:<core-api>:src/...` | `<module :: file.ts :: methodName>` | `CREATE / MODIFY / DELETE` | `<CTR-001 / impacto>` | `<test path>` |
| `repo:<web-app>:src/...` | `<module :: file.tsx :: hookOrFn>` | `CREATE / MODIFY / DELETE` | `<Consume CTR-001>` | `<test path>` |

## Pasos de ejecución
1. <Paso atómico 1>
2. <Paso atómico 2>

## Plan de pruebas
- <Pruebas unitarias, de integración, pruebas de contrato y verificación de reglas de desarrollo>

## Condiciones de reversión
- <Cómo revertir de forma segura por repositorio si falla la validación>
```

---

## Archivo 4: `acceptance-criteria.md`

```markdown
# Acceptance Criteria — <FEAT-XXX>: <Título>

## Criterios funcionales
- **AC-001 (vinculado a REQ-001):** Dado <contexto>, cuando <acción>, entonces <resultado verificable>.

## Criterios de cumplimiento y calidad
- **AC-GOV-01:** Ramas Git-Flow (`feature/...`), commits, código y nombres de archivo redactados estrictamente en inglés en todos los repositorios afectados conforme a `project-context/development-rules.md`.
- **AC-GOV-02:** Contratos (`CTR-XXX`) respetados y pruebas automatizadas ejecutadas en verde sin regresiones.
```
