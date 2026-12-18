---
concepto: backlog
modulo: M5
estado: borrador
resumen: "Recordatorio: T1 + US1 a US5 (6,5 d de Claude). Regreso: plantilla + R1 a R5 (9,5 d, sin R4). Falta la estimación de Juan"
actualizado: 2026-12-18
---

# Backlog refinado

> **Qué es:** Historias que cumplen la Definition of Ready, divididas y ordenadas.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

**Definition of Ready:** formato · criterios claros · dependencias resueltas · estimada · medición definida · entra en un sprint.

### Primero · El recordatorio

*Objetivo: quien no volvió con el aviso recibe un recordatorio, y Dani ve cuántos volvieron.*

| Orden | Historia | Claude | Juan | Depende de |
|---|---|---|---|---|
| 1 | T1 · Guardar qué mensaje es cada envío (tarea) | 1 | | — |
| 2 | US1 · El recordatorio sale solo | 2 | | T1 |
| 3 | US3 · De a poco | 0,5 | | US1 |
| 4 | US2 · Elijo cuándo | 1 | | US1 |
| 5 | US4 · Entiendo quién recibe | 0,5 | | US1 |
| 6 | US5 · Veo qué trajo cada uno | 1,5 | | T1 |
| | **Total** | **6,5** | | |

### Después · El mensaje de regreso

*Objetivo: quien no volvió con el recordatorio recibe un motivo, y Dani ve cuántos lo usaron.*

| Orden | Historia | Claude | Juan | Depende de |
|---|---|---|---|---|
| 7 | Plantilla en Meta (tarea) | 0,5 | | Texto aprobado por Dani |
| 8 | R1 · Sale solo, con el tope de 3 y su envío | 5 | | US1 · plantilla |
| 9 | R2 · Elijo cuándo | incluido en R1 | | R1 |
| 10 | R5 · Elijo el beneficio de cada campaña | 1,5 | | — |
| 11 | R3 · Reservo y veo el beneficio | 2,5 | | R1 · R5 |
| 12 | R4 · Veo cuántos volvieron y cuántos beneficios se usaron | a estimar | | US5 · R3 |
| | **Total** | **9,5, sin R4** | | |

**Qué falta para la DoR:** la estimación de Juan en todas. R1 es grande: se divide antes de construirla. R4 no estaba en las piezas del M5.

## Decisión

Pendiente de la estimación de Juan.

## Evidencia

- Criterios en el M6, medición en el M7 y días de Claude en el MoSCoW.

## Preguntas abiertas

- Estimación de Juan.
