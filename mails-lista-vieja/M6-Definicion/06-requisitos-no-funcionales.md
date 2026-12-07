---
concepto: nfr
modulo: M6
estado: ok
resumen: Cupo 90 por día y 2.800 por mes · contar < 2 s · JWT y admin · mails enmascarados · salud de la lista.
actualizado: 2026-12-06
---

# Requisitos no funcionales

> **Qué es:** Rendimiento, seguridad, privacidad y límites, medibles.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

| # | Requisito | Medida |
|---|---|---|
| NFR1 | Cupo de Resend | Nunca más de 90 mails por día ni 2.800 de campaña por mes. Es el límite ya hecho en `feature/limite-mails` |
| NFR2 | Rapidez al armar la lista | Contar las personas de un filtro tarda < 2 s con 2.500 contactos |
| NFR3 | Seguridad | `empresa_id` siempre del JWT. Solo admin arma, prende y pausa |
| NFR4 | Privacidad | Los mails se ven enmascarados en pantalla. Nada de la lista sale del sistema |
| NFR5 | Salud de la lista | Rebotes permanentes y quejas por tanda, visibles en el embudo |

## Decisión

Cupo 90 por día y 2.800 por mes · contar < 2 s · JWT y admin · mails enmascarados · salud de la lista.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-prd.md`.

## Preguntas abiertas
