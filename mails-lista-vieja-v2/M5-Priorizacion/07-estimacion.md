---
concepto: estimacion
modulo: M5
estado: ok
resumen: "La de Juan: la mitad de la de Claude, en días de Juan de calendario. Now ~9,75 d (unas 2 semanas) · Next ~2,75 · Later ~6 · Won't ~2,75. Must en 46 % (con la US11)."
actualizado: 2026-12-15
---

# Estimación

> **Qué es:** La pone quien construye: días o story points.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

**Unidad: días de Juan de calendario.** El desarrollo lo hace Claude, así que el cuello de botella es el tiempo de Juan: revisar, probar en la DB local, migrar a producción con su protocolo y tocar n8n.

| Fase | Claude (días de desarrollo) | **Juan (½, días de calendario)** |
|---|---|---|
| Now · Must | 19,5 | **9,75** (unas 2 semanas) |
| Next · Should | 5,5 | **2,75** |
| Later · Could | 12 | **6** |
| Won't | 5,5 | 2,75 |
| **Total** | 42,5 | **21,25** |

La proporción no cambia con la regla de la mitad: Must 46 % ✔ ≤ 60 % (42 % antes de sumar la US11 el 15 dic). Por pieza, la de Juan es la mitad de la columna "Días" del [MoSCoW](02-moscow.md).

## Decisión

Juan, 10 dic 2026: estimación a la mitad de la de Claude, en días suyos de calendario.

## Evidencia

Se contrasta con lo real al cerrar el Now (¿cuántos días de calendario llevó?).

## Preguntas abiertas
