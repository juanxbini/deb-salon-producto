---
concepto: actores
modulo: M1
estado: ok
resumen: Dani usa y decide · la lista vieja recibe · profesionales atienden · Juan desarrolla · Resend y n8n mandan.
actualizado: 2026-12-07
---

# Actores

> **Qué es:** Quién paga, decide, usa, recibe y quién puede bloquear (terceros).
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Producto en una línea](01-producto-en-una-linea.md)
> **Alimenta:** [Riesgos de entrada](04-riesgos.md)

## Desarrollo

| Actor | Rol | Qué le importa | Poder sobre el resultado |
|---|---|---|---|
| **Dani** (dueño) | Paga, decide y usa el panel | Llenar la agenda sin regalar de más y sin quedar mal con nadie | Alto: decide el beneficio, los textos y si se prende |
| **Personas de la lista vieja** (2.489 cargadas con mail) | Reciben el mail | Que el beneficio les sirva y que no parezca spam | Alto: reservan o se dan de baja |
| **Profesionales** del equipo | Atienden a quien vuelve; el beneficio vale con ellos | Tener la agenda llena y que el beneficio no les coma la comisión | Medio |
| **Juan** | Desarrolla y opera | Que funcione solo y no se pase del cupo gratis | Medio |
| **Resend y n8n** (terceros) | Mandan y cuentan | Límite gratis: 100 por día y 3.000 por mes | Bloquean si se pasa el límite o hay muchas quejas |

## Decisión

Aprobado por Juan el 6 dic 2026 (etapa 1). Gate 1: actores con su interés y su poder ✔.

## Evidencia

Cantidades de la lista: 2.489 contactos con mail cargados en producción (7 nov 2026). Límite de Resend: plan gratis. Origen: `backend/docs/tandas-mails-producto.md` §1.

## Preguntas abiertas
