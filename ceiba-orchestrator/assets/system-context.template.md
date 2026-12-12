# System Context — <Nombre del Proyecto / Plataforma>

- Última sincronización: <YYYY-MM-DD | commit o snapshot>
- Estado de verificación: <verificado en repositorio | parcial — pendientes marcados>

> Memoria arquitectónica persistente del sistema (granularidad macro). Todos los agentes deben leer este archivo antes de planificar, auditar o implementar.
> **Regla de granularidad:** No listar aquí inventarios de archivos, clases o métodos internos. La trazabilidad a nivel archivo/método vive únicamente en `features/<id>/implementation-plan.md` y `features/<id>/decision-ledger.md` para el alcance de cada tarea. No almacenar secretos ni credenciales.

## 1. Propósito y dominio del sistema

- **Descripción:** <Qué resuelve la plataforma y quiénes son sus usuarios principales>
- **Límites del sistema (in-scope / out-of-scope):** <Qué pertenece a este ecosistema y qué depende de terceros>

## 2. Repositorios del sistema (`repo-id`)

| `repo-id` | Rol / Responsabilidad | Stack verificado | Acceso en workspace |
|---|---|---|---|
| `<web-app>` | <Frontend SPA/SSR> | <ej. Next.js 15, TypeScript> | `<local: ./frontend | remoto/sin-acceso>` |
| `<core-api>` | <API REST / dominio> | <ej. Node.js 22, Fastify, PostgreSQL> | `<local: ./api | remoto/sin-acceso>` |

## 3. Arquitectura y estructura macro

- **Patrón arquitectónico:** <ej. Frontend desacoplado + API REST modular / Multi-tenant SaaS>
- **Módulos principales por repositorio:**
  - `<web-app>`: `<src/modules/auth>, <src/modules/billing>` — <responsabilidad macro>
  - `<core-api>`: `<src/modules/users>, <src/modules/orders>` — <responsabilidad macro>
- **Flujos críticos:** <Autenticación, aislamiento de datos, procesamiento asíncrono, etc.>

## 4. Contratos entre repositorios y sistemas externos (`CTR-XXX`)

| ID | Proveedor → Consumidor | Interfaz / Endpoint / Evento | Esquema / Autenticación | Compatibilidad |
|---|---|---|---|---|
| **CTR-001** | `<core-api> → <web-app>` | `<REST /api/v1/...>` | `<JSON / Bearer JWT>` | `<Retrocompatible v1>` |

## 5. Reglas de negocio críticas (curadas)

> Sección protegida: no sobrescribir automáticamente sin autorización explícita del usuario.

- **BR-001:** <Regla de negocio invariante del dominio>
- **BR-002:** <Regla de negocio invariante del dominio>

## 6. Seguridad, persistencia e infraestructura

- **Persistencia:** <PostgreSQL, Redis, almacenamiento de objetos>
- **Restricciones de seguridad y datos:** <aislamiento por tenant, políticas de acceso, auditoría>
