---
concepto: nfr
modulo: M6
estado: ok
resumen: "Armar una campaña en una sentada (≤ 15 min) · cupo 90/día y 2.800/mes entre todas las campañas · contar grupo y embudo < 2 s · JWT y solo admin · mails enmascarados, sin exportar · 100 % con link de baja, baja corta todo en < 24 h · 0 mails duplicados al reintentar."
actualizado: 2026-12-16
---

# Requisitos no funcionales

> **Qué es:** Rendimiento, seguridad, privacidad y límites, medibles.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

| # | Requisito | Medida |
|---|---|---|
| NFR1 | Cupo de Resend | Nunca más de 90 mails por día ni 2.800 de campaña por mes, entre todas las campañas (límite ya hecho; el margen sobre el gratis de 100 y 3.000 queda para las pruebas, porque Resend se usa solo para la lista vieja) |
| NFR2 | Rapidez | Contar un grupo (US1) y abrir el embudo (US9) tardan < 2 s con ~2.500 contactos |
| NFR3 | Seguridad | `empresa_id` siempre del JWT; solo el admin (Dani) crea, prende, pausa y fija el descanso entre beneficios |
| NFR4 | Privacidad | Mails enmascarados en pantalla; nada de la lista se exporta |
| NFR5 | Legal | 100 % de los mails (incluida la prueba) con link de baja; una baja corta todo lo pendiente en < 24 h |
| NFR6 | Nada dos veces | Si Resend falla o el lote se corta, se reintenta sin duplicados: 0 personas reciben el mismo mail dos veces |
| NFR7 | Una sentada corta | Una campaña se arma de punta a punta (grupo → prender) en una sola sentada: **≤ 15 min**. Sale del input de eficiencia del [M4](../M4-Estrategia/05-inputs.md) |

La salud de la lista (rebotes, quejas) no va acá: es KPI ([guardias](../M4-Estrategia/08-kpi-guardias.md)) y se mide en el M7.

## Decisión

Juan, 10 dic 2026: aprobados los 6. NFR6 es nueva respecto de la v1 (por "pausar frena todo" y el lote diario).

NFR7 sumado el 11 dic 2026: era el requisito para el M6 que dejó el input de eficiencia (7 dic); Juan aprobó los 15 min el mismo día.

## Evidencia

Cupo y límite: v1, `M6-Definicion/06-requisitos-no-funcionales.md` (dato).

## Preguntas abiertas
