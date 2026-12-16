---
concepto: backlog
modulo: M5
estado: ok
resumen: "Épica MVP, 2 sprints de 1 semana (9,75 d de Juan). S1 (6 d): Dani arma una campaña para un grupo por género, a la medida del cupo, y se manda una prueba. S2 (3,75 d): la campaña sale sola y Dani ve qué le trajo. US3 dividida en 3a/3b/3c. DoR completa desde el 15 dic (eventos del M7)."
actualizado: 2026-12-16
---

# Backlog refinado

> **Qué es:** Historias que cumplen la Definition of Ready, divididas y ordenadas.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

**Épica:** MVP · Campañas de mail a la lista vieja (los 11 Must).
**Sprints:** de 1 semana, en días de Juan de calendario ([estimación](07-estimacion.md)).

**Definition of Ready:** formato · criterios claros · dependencias resueltas · estimada · medición definida · entra en un sprint.

### División de la US3 (por flujo)

- **US3a · Crear y guardar en borrador:** Como Dani, quiero crear una campaña con nombre y guardarla aunque no esté completa, **para** armarla en una o dos sentadas.
- **US3b · Prender y lote diario:** Como Dani, quiero prenderla y que salga sola de a un lote por día, **para** no tener que mandar nada a mano.
- **US3c · Pausar, reanudar y terminar:** Como Dani, quiero pausarla cuando quiera (se frena todo) y reanudarla, **para** tener el control si algo no me cierra.

Los criterios Gherkin de la US3 se reparten: "sin grupo, beneficio o texto no se prende" → 3b; "pausar frena todo" → 3c.

### Backlog

| Orden | Historia | Días | Depende de | DoR |
|---|---|---|---|---|
| **Sprint 1** | *Objetivo: Dani arma una campaña para un grupo por género, a la medida del cupo, y se manda una prueba* | **6** | | |
| 1 | T1 · Guardar el género (tarea) | 0,5 | — | ✅ |
| 2 | US2 · Marcar los sin definir | 0,5 | T1 | ✅ |
| 3 | US1 · Grupo por género | 1 | T1 | ✅ |
| 4 | US11 · Cupo a la vista | 0,75 | US1 · límite de mails (hecho) | ✅ |
| 5 | US3a · Crear y guardar en borrador | 0,5 | US1 | ✅ |
| 6 | US4 · Beneficio | 0,5 | US3a | ✅ |
| 7 | US5 · Descanso entre beneficios | 0,5 | US4 · P8 (6 meses por defecto) | ✅ |
| 8 | US6 · Primer mail | 1 | US3a | ✅ |
| 9 | US7 · Vista previa y prueba | 0,75 | US6 | ✅ |
| **Sprint 2** | *Objetivo: la campaña sale sola y Dani ve qué le trajo* | **3,75** | | |
| 10 | US3b · Prender y lote diario | 1 | Sprint 1 | ✅ |
| 11 | US3c · Pausar, reanudar y terminar | 0,5 | US3b | ✅ |
| 12 | US8 · Una a la vez | 0,25 | US3b | ✅ |
| 13 | US9 · Embudo | 1 | US3b | ✅ (eventos del M7) |
| 14 | US10 · Lo que dejó | 1 | US9 | ✅ (Q2 resuelta: "volvió por su cuenta" aparte) |
| | **Total** | **9,75** | | |

**Lo que no cumple la DoR todavía:**
- ~~US9 y US10: falta el evento que mide cada paso~~ → resuelto el 15 dic con el [evento por paso](../M7-Metricas/03-eventos.md). La US3a suma el id de campaña en cada envío.
- US5: se construye configurable con 6 meses por defecto; Dani lo ajusta cuando responda la P8 (no frena el primer uso).
- La medición de cada historia sale del [evento por paso](../M7-Metricas/03-eventos.md).

## Decisión

Juan, 15 dic 2026: suma la US11 (cupo a la vista) como Must en el sprint 1. Backlog aprobado por Juan el mismo día.

## Evidencia

- **Backlog para Jira (16 dic):** [`jira/backlog.csv`](../jira/backlog.csv), 28 issues: épica del MVP (T1 + 14 historias, labels `mvp sprint-1` / `mvp sprint-2`, prioridad Highest, story points = días de Juan, 9,75) y épica "Después del MVP" (6 Should `next` y 6 Could `later`, sin criterios todavía).
- **Importado en Jira (16 dic):** espacio "Campañas Mails DEB" (Scrum, gestionado por el equipo), clave `MAILS`. Épicas MAILS-1 (MVP) y MAILS-2 (después). Sprint 1: MAILS-3 a MAILS-11 (T1 → US7) · Sprint 2: MAILS-12 a MAILS-16 (US3b → US10) · Should y Could: MAILS-17 a MAILS-28.

Límite de mails y medidor: `backend/docs/limite-mails-plan.md` (en `develop`, 3 dic 2026).

## Preguntas abiertas
