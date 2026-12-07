---
concepto: supuesto
modulo: M3
estado: ok
resumen: Que la lista vieja responda.
actualizado: 2026-12-07
---

# Supuesto más riesgoso

> **Qué es:** El que, si es falso, hace caer todo. Se prueba primero.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Outcome](01-outcome.md)
> **Alimenta:** [Umbral (antes de mirar)](04-umbral.md)

## Desarrollo

**El supuesto más riesgoso:** que la lista vieja responda. Si responde el 0,2 %, segmentar por género no salva la campaña.

Por qué este y no otro: las tandas son una feature grande (filtros, cuatro mails editables, ventanas y métricas), y todo se apoya en que la lista reserve. Si eso es falso, se cae todo lo demás. Por eso se prueba primero, con lo más barato: los números de lo que ya se mandó.

## Decisión

Aprobado por Juan el 6 dic 2026 (etapa 3).

## Evidencia

La campaña ya había mandado mails entre el 7 nov y la pausa del 3 dic: era la evidencia más barata. Origen: `backend/docs/tandas-mails-producto.md` §3.

## Preguntas abiertas
