---
concepto: dependencias
modulo: M5
estado: ok
resumen: "Código: guardar el género (habilitante, no existe) · #13 antes de #25 · #7 antes de #10+26. Cliente: descanso entre beneficios (P8, Dani) con 6 meses por defecto, no frena. Validación: veredicto del concierge decide Later. Beneficio de un solo uso: ya en prod."
actualizado: 2026-12-16
---

# Dependencias

> **Qué es:** De código, datos, terceros y cliente: qué bloquea qué.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

| Tipo | Dependencia | Bloquea | Frena |
|---|---|---|---|
| Código | Guardar el género en el contacto (columna prevista en la spec, no existe) | #3, #2 | Desarrollo |
| Código | #7 embudo | #10+26 lo que dejó | Desarrollo |
| Código | #13 "Tanda 1" | #25 comparar | Desarrollo (Next) |
| Cliente | Cada cuánto puede un cliente recibir otro beneficio (P8, Dani, M8) | #22 | Nada: arranca con 6 meses por defecto |
| Validación | Veredicto del concierge | Qué entra a Later (#28 o #27) | Later |
| Terceros | Cupo de Resend (límite de envíos ya hecho) | — | Ninguna |
| Cumplida | Beneficio de un solo uso atado al turno (C3, en prod) | — | — |

## Decisión

Juan, 10 dic 2026: aprobadas con el roadmap.

## Evidencia

## Preguntas abiertas
