---
concepto: abiertas
modulo: M6
estado: ok
resumen: "7 pendientes (Q2 resuelta el 15 dic en el M7): solo P8 (número del tope por persona, Dani) frena el primer uso; el resto no bloquea (sin código en el M7, nombres sin definir, si Dani no pide campañas, 1 %, #28, Resend pago, nombre). P9 (comisión) resuelta: va por el descuento existente."
actualizado: 2026-12-15
---

# Preguntas abiertas

> **Qué es:** Quién responde y si bloquean. Incluye la pregunta de oro: ¿falta algún dato?
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)
> **Alimenta:** [AARRR](../M7-Metricas/01-aarrr.md)

## Desarrollo

Juntadas de todos los conceptos del producto; quedan las vivas después del M6.

| # | Pregunta | Responde | ¿Bloquea? |
|---|---|---|---|
| Q1 | **P8:** el número del tope de beneficio por persona | Dani (M8) | **Bloquea el primer uso**, no el desarrollo (sin tope no se prende ninguna campaña) |
| ~~Q2~~ | ~~Quien vuelve sin usar el código, ¿cuenta como "vino"?~~ **Resuelta (15 dic, M7):** se cuenta aparte como "volvió por su cuenta", por mail o teléfono, ventana campaña + 15 días | Juan | — |
| Q3 | ¿Cuántos nombres distintos hay entre los sin definir? | Juan (SQL de solo lectura) | No; dimensiona la US2 en el refinamiento |
| Q4 | Si Dani no pide campañas en las próximas semanas, ¿Juan le propone una para no frenar el veredicto? | Juan | No frena el Now; frena decidir qué entra a Later |
| Q5 | **P10:** ¿"10 de cada 100" era que vuelvan? Acordar el 1 % | Dani (M8) | No |
| Q6 | **#28:** ¿la secuencia personalizada lleva un beneficio distinto por rama? | Juan | No (Later) |
| Q7 | ¿Cuánto cuesta el plan pago de Resend y desde cuántos mails conviene? | Juan | No (fuera del Q1) |
| Q8 | ¿Se renombra el producto a "Campañas de mails"? | Juan | No |

**Resuelta:** P9 (comisión). El beneficio entra por el camino de descuento que ya existe (`descuentoPorcentaje` + `descuentoAplicarA`): las comisiones se comportan igual que con un descuento manual. Dependencia cumplida, sin requisito nuevo.

**Referencias:** spec de tandas (`backend/docs/tandas-mails-spec.md`) · maqueta (https://claude.ai/artifact/78JEx2L7uc3tyC9M3wN4BH) · FigJam (https://www.figma.com/board/BeFWuaj0SC4tn0onrpXLBH) · v1 (`../mails-lista-vieja/`, como dato).

## Decisión

Juan, 11 dic 2026: quedan pendientes, con quién responde y si bloquean. Con esto cierra el gate del M6.

## Evidencia

P9: `backend/docs/mails-beneficios-spec.md` (Finanzas).

## Preguntas abiertas

Las de la tabla.
