---
concepto: abiertas
modulo: M6
estado: ok
resumen: "Ninguna frena la construcción. Antes de prenderlo: Dani confirma el plazo; Juan mira el límite de antigüedad y la calidad del número"
actualizado: 2026-12-18
---

# Preguntas abiertas

> **Qué es:** Quién responde y si bloquean. Incluye la pregunta de oro: ¿falta algún dato?
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)
> **Alimenta:** [AARRR](../M7-Metricas/01-aarrr.md)

## Desarrollo

| # | Pregunta | Quién | ¿Frena? |
|---|---|---|---|
| Q1 | ¿A los cuántos días sale el recordatorio? (propuesta: 60 desde el aviso) | Dani | Frena prenderlo, no construirlo |
| Q2 | ¿«No escribirle a quien no viene hace más de…» tiene un número? Puede dejar afuera a trabados | Juan, en la pantalla | Frena prenderlo |
| Q3 | ¿La calidad del número en Meta está en verde? | Juan, en WhatsApp Manager | Frena prenderlo |
| Q4 | ¿El recordatorio con el mismo texto alcanza? | Los resultados | No. Si queda debajo del 10 %, se adelanta el texto propio |
| Q5 | Si los avisos llenan el máximo del día, ¿los recordatorios se atrasan? | Los primeros días en marcha | No. Se sube el máximo |

**Pregunta de oro: ¿falta algún dato?** Sí, uno: si un envío es aviso o recordatorio. Lo agrega la T1.

## Decisión

Aprobado por Juan el 18 dic 2026, para el recordatorio. El mensaje de regreso tiene su [definición aparte](regreso/definicion.md).

## Evidencia

- Dependencias (M5).

## Preguntas abiertas

- Ninguna.
