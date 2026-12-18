---
concepto: supuesto
modulo: M3
estado: ok
resumen: "Que quien ya ignoró un aviso responda a un segundo: no hay ningún dato del sistema que lo muestre (nunca se le escribió dos veces a la misma persona por la misma visita)"
actualizado: 2026-12-18
---

# Supuesto más riesgoso

> **Qué es:** El que, si es falso, hace caer todo. Se prueba primero.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Outcome](01-outcome.md)
> **Alimenta:** [Umbral (antes de mirar)](04-umbral.md)

## Desarrollo

Los supuestos de la hipótesis, de más a menos riesgoso:

| # | Supuesto | ¿Hay datos? | Si es falso… |
|---|---|---|---|
| **S1** | **Quien vio el aviso y no volvió responde a un segundo contacto** (≥ 10 %) | **No.** Nunca se le escribió dos veces a la misma persona por la misma visita | Se cae todo: no hay a quién recuperar con mensajes |
| S2 | Un motivo (beneficio) rinde más que repetir el recordatorio en los que se fueron hace más de 60 días | No | Alcanza con un recordatorio más; el win-back sobra |
| S3 | El segundo contacto no dispara bajas ni reportes (≤ 4,2 %) | Parcial: el primero da 2,1 % | Se arriesga el número de los avisos de turno |
| S4 | El canal llega | **Sí:** 86 % vio el aviso, solo 3 no lo recibieron | — |

**El más riesgoso es S1.** Es el único que, si es falso, hace caer el producto entero, y los datos que ya existen no lo pueden responder.

**Consecuencia para la validación:** como no hay datos, hace falta un **experimento barato** antes de construir el recorrido completo: mandarle un segundo contacto a una tanda chica de trabados y medir.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- Los 636 avisos de recencia salieron a 542 clientes: los 94 «segundos» son por otra visita u otro servicio, no un segundo intento por la misma (no sirven para S1).
- Calibración del tilde: 41 % de tilde apagado; 3 de 319 no recibieron.

## Preguntas abiertas

- Ninguna.
