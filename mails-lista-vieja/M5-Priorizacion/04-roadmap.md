---
concepto: roadmap
modulo: M5
estado: borrador
resumen: "Now: los 8 Must · Next: Should · Later: Could. Hitos con sus dependencias; faltan fechas tentativas."
actualizado: 2026-12-07
---

# Roadmap

> **Qué es:** Now, Next, Later. Sin fechas exactas; con hitos y dependencias.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Must (≤ 60 %)](03-must.md)
> **Alimenta:** [Backlog refinado](05-backlog.md) · [Dependencias](06-dependencias.md) · [Estimación](07-estimacion.md)

## Desarrollo

**Now / Next / Later** (sin fechas exactas):
- **Now (MVP):** los 8 Must. Con eso Dani arma, prende y ve el resultado de su primera tanda por género.
- **Next:** los Should, después de que Dani use la primera tanda.
- **Later:** los Could, si los resultados de las primeras tandas los piden.

**Hitos y lo que bloquea cada uno:**

| Hito | Depende de | Bloquea |
|---|---|---|
| Entrevista con Dani | Juan la agenda | Cerrar el gate 2 (problema raíz y criterio de éxito) |
| Backlog estimado | Juan estima | Pasar a Jira y planificar el primer sprint |
| MVP construido | Backlog en orden de dependencias | La primera tanda |
| Límite y "ya es cliente" en main | Juan corre los merges | Prender la primera tanda en producción |
| P1: beneficio por grupo | Dani | La primera tanda |
| Primera tanda de Dani | Todo lo anterior | Medir KR1 y KR2 |

**Fuera de esta feature, pero pesa en el KR2:** las fricciones F1 a F3 de la reserva (guardadas, rama `fix/` aparte).

## Decisión

Now/Next/Later aprobado por Juan con la etapa 5 (6 dic 2026). Los hitos se suman en el refinamiento.

## Evidencia

[Dependencias](06-dependencias.md). Origen: `backend/docs/tandas-mails-producto.md` §Etapa 5.

## Preguntas abiertas

Faltan fechas tentativas de los hitos externos: la entrevista y los merges a main.
