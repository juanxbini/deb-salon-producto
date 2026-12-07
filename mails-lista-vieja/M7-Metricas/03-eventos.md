---
concepto: eventos
modulo: M7
estado: borrador
resumen: Aperturas y rebotes desde Resend · toque desde el link · vino = turno completado con el link o el cupón.
actualizado: 2026-12-06
---

# Evento por paso

> **Qué es:** Qué se registra y dónde se ve. Si no se registra, el paso no existe.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [Funnel del producto](02-funnel.md)
> **Alimenta:** [Cuello de botella](04-cuello-de-botella.md) · [Loops / adquisición](05-loops-adquisicion.md)

## Desarrollo

- **Abrió:** evento de apertura de Resend (seguimiento activo desde el 6 dic, subdominio de links).
- **Rebote y queja:** eventos de Resend al webhook de n8n.
- **Tocó:** visita al link del mail.
- **Vino:** turno completado reservado con el link o el cupón de la tanda.

## Decisión

Borrador: Aperturas y rebotes desde Resend · toque desde el link · vino = turno completado con el link o el cupón.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-producto.md y el PRD`.

## Preguntas abiertas
