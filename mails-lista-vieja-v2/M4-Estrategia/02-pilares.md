---
concepto: pilares
modulo: M4
estado: ok
resumen: "1) Sabe quién volvió y cuánto dejó (conectado a turnos y cobros) · 2) Grupos de la lista vieja con datos propios (género, no repetir, sistema viejo); clientes actuales más adelante · 3) Costo y beneficio bajo control."
actualizado: 2026-12-16
---

# Pilares

> **Qué es:** Por qué esto y no la alternativa: lo difícil de copiar.
> **Módulo:** M4 · Estrategia · ¿Adónde vamos y cómo medimos?
> **Viene de:** [Visión](01-vision.md)
> **Alimenta:** [North Star](04-north-star.md)

## Desarrollo

La alternativa que más compite ([alternativas](../M2-Problema/06-alternativas.md)) es una herramienta de mailing externa: le da autonomía a Dani ya, pero no ve turnos ni clientes. Los pilares son lo que esa alternativa no puede dar.

| # | Pilar | Por qué un mailing externo no lo tiene |
|---|---|---|
| 1 | **Sabe quién volvió y cuánto dejó.** Cada campaña está conectada a los turnos y los cobros del salón (el contacto de la lista vieja que reserva pasa a cliente) | Llega hasta "abrió" o "tocó"; no ve la reserva ni la plata |
| 2 | **Grupos de la lista vieja con datos propios.** La lista vieja es el público principal: género (deducido del nombre y completado por Dani), a quién ya le llegó otra campaña para no repetir y, más adelante, los datos del sistema viejo. Los clientes del sistema nuevo quedan para más adelante | Habría que subir planillas a mano cada vez, sin historial ni género |
| 3 | **Costo y beneficio bajo control.** El beneficio es de un solo uso y queda atado al turno; Dani ve el costo antes de mandar y nadie recibe otro beneficio dentro del descanso | El cupón se reenvía y no se ata a un turno; el costo se ve en la factura |

**Candidato a cuarto pilar:** "hecho para Dani" (elige el tono sin escribir de cero). Solo si el [veredicto](../M3-Validacion/06-veredicto.md) da "ajustar".

## Decisión

Juan, 7 dic 2026: aprobados los tres pilares, con la corrección del 2: **la lista vieja es el público principal**; los clientes del sistema nuevo, más adelante.

## Evidencia

- [Propuesta de valor](../M2-Problema/07-propuesta-valor.md): conectada a clientes y turnos, beneficio de un solo uso, quién volvió.
- Lo que ya existe: contactos de la lista vieja con cupón y conversión a cliente, códigos de beneficio atados al turno, tope de envíos (migraciones 023 y 026, `feature/limite-mails`).

## Preguntas abiertas

- ¿Cuándo entran los clientes del sistema nuevo? Se decide en el roadmap (M5).
