---
concepto: abiertas
modulo: M6
estado: ok
resumen: "9 pendientes (Q2 resuelta el 15 dic en el M7): ninguna frena el primer uso (P8, cada cuánto otro beneficio, arranca con 6 meses por defecto); pendientes: nombres sin definir, si Dani no pide campañas, expectativa del 10 %, #28, Resend pago, nombre, key de Resend en Railway, reserva si otro mail usa Resend). P9 (comisión) resuelta: va por el descuento existente."
actualizado: 2026-12-16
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
| Q1 | **P8:** cada cuánto puede un cliente recibir otro beneficio (reemplaza al tope de valor, 16 dic) | Dani (M8) | No: mientras tanto vale el de por defecto (6 meses) |
| ~~Q2~~ | ~~Quien vuelve sin usar el código, ¿cuenta como "vino"?~~ **Resuelta (15 dic, M7):** se cuenta aparte como "volvió por su cuenta", por mail o teléfono, ventana campaña + 15 días | Juan | — |
| Q3 | ¿Cuántos nombres distintos hay entre los sin definir? | Juan (SQL de solo lectura) | No; dimensiona la US2 en el refinamiento |
| Q4 | Si Dani no pide campañas en las próximas semanas, ¿Juan le propone una para no frenar el veredicto? | Juan | No frena el Now; frena decidir qué entra a Later |
| Q5 | **P10:** ¿"10 de cada 100" era que vuelvan? Ya no se acuerda un 1 % (16 dic): se trata como expectativa en la negociación del M8 | Dani (M8) | No |
| Q6 | **#28:** ¿la secuencia personalizada lleva un beneficio distinto por rama? | Juan | No (Later) |
| Q7 | ¿Cuánto cuesta el plan pago de Resend y desde cuántos mails conviene? | Juan | No (fuera del Q1) |
| Q8 | ¿Se renombra el producto a "Campañas de mails"? | Juan | No |
| Q9 | **US11:** el backend necesita la key de Resend para llamar a `GET /usage` (hoy está solo en n8n): cargarla en Railway | Juan | No el desarrollo; sí que la US11 muestre el cupo real en prod |
| Q10 | Si algún otro mail pasa a salir por Resend (turnos, cancelaciones), ¿cuánto se le reserva? `/usage` ya lo contaría; faltaría restar la reserva | Juan | No (hoy Resend es solo para la lista vieja) |

**Resuelta:** P9 (comisión). El beneficio entra por el camino de descuento que ya existe (`descuentoPorcentaje` + `descuentoAplicarA`): las comisiones se comportan igual que con un descuento manual. Dependencia cumplida, sin requisito nuevo.

**Referencias:** spec de tandas (`backend/docs/tandas-mails-spec.md`) · maqueta (https://claude.ai/artifact/78JEx2L7uc3tyC9M3wN4BH) · FigJam (https://www.figma.com/board/BeFWuaj0SC4tn0onrpXLBH) · v1 (`../mails-lista-vieja/`, como dato).

## Decisión

Juan, 11 dic 2026: quedan pendientes, con quién responde y si bloquean. Con esto cierra el gate del M6.

## Evidencia

P9: `backend/docs/mails-beneficios-spec.md` (Finanzas).

Q9 y Q10: `GET /usage` de Resend probado el 16 dic 2026 (ver [User stories](04-user-stories.md)).

## Preguntas abiertas

Las de la tabla.
