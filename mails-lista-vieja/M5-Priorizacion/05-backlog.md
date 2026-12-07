---
concepto: backlog
modulo: M5
estado: ok
resumen: US1 dividida en US1a, US1b y US1c, más la tarea T1 (género). Orden por dependencias aprobado.
actualizado: 2026-12-07
---

# Backlog refinado

> **Qué es:** Historias que cumplen la Definition of Ready, divididas y ordenadas.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

### División

La US1 hoy junta cuatro flujos (armar, prender, pausar, terminar), con unos 4 días. Se divide por flujo:
- **US1a · Armar y guardar una tanda:** nombre y borrador que se retoma.
- **US1b · Prender la tanda:** pasa a *activa*, sale en el lote diario dentro del cupo y el beneficio queda fijo. También el botón deshabilitado con la lista de lo que falta.
- **US1c · Pausar y terminar:** pausar, y el paso solo a *terminada*.

Se suma una tarea habilitadora, porque hoy no existe el dato del género en la base:
- **T1 · Género del contacto:** migración con la columna `genero` (hombre, mujer o sin definir, y si se cargó a mano) y la primera deducción por nombre.

### Backlog con su DoR

| Orden | Historia | Depende de | Medición | Estima (Juan) | DoR |
|---|---|---|---|---|---|
| 1 | T1 · Género del contacto | — | % de "sin definir" | | Falta estimar |
| 2 | US1a · Armar y guardar | — | — | | Falta estimar |
| 3 | US2 · Elegir por género | T1, US1a | Personas por filtro | | Falta estimar |
| 4 | US3 · Completar "sin definir" | T1 | "Sin definir" que bajan | | Falta estimar |
| 5 | US4 · Beneficio por tanda | US1a | — | | Falta estimar |
| 6 | US5 · Primer mail | US1a | — | | Falta estimar |
| 7 | US6 · Vista previa y prueba | US5, límite | — | | Falta estimar |
| 8 | US8 · Una tanda a la vez | US2 | Quedan afuera por esto | | Falta estimar |
| 9 | US1b · Prender | US2, US4, US5, US8, límite | Lote por tanda | | Falta estimar |
| 10 | US7 · Embudo | US1b | Es la medición de la NSM | | Falta estimar |
| 11 | US1c · Pausar y terminar | US1b | — | | Falta estimar |

## Decisión

Juan aprobó la división de la US1 en tres, la tarea T1 y el orden por dependencias el 6 dic 2026.

## Evidencia

La T1 apareció al refinar: ninguna migración tiene la columna de género, y el PRD lo daba por hecho. Origen: `backend/docs/tandas-mails-producto.md` §Refinamiento.

## Preguntas abiertas

Falta la [estimación](07-estimacion.md) de cada historia (Juan). Con eso se cumple la Definition of Ready.
