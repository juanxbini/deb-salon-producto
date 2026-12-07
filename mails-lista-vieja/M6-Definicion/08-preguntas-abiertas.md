---
concepto: abiertas
modulo: M6
estado: ok
resumen: "Pregunta de oro: el género no existe (→ T1) · P1 beneficio por grupo (Dani) · P2, P6, P7."
actualizado: 2026-12-06
---

# Preguntas abiertas

> **Qué es:** Quién responde y si bloquean. Incluye la pregunta de oro: ¿falta algún dato?
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)
> **Alimenta:** [AARRR](../M7-Metricas/01-aarrr.md)

## Desarrollo

### Supuestos y riesgos

**Métricas de éxito:** los KR1 a KR3 y la NSM. Se miden en la ventana de cada tanda (US7) y por consulta.

**Supuestos y riesgos:**
- Dani confirma el problema en la entrevista. **El gate 2 está abierto: es un riesgo aceptado.**
- La deducción del género por nombre es una estimación. Los errores se corrigen a mano (US3).
- El KR2 depende de las fricciones F1 a F3 de la reserva, que están guardadas. Mientras no se arreglen, el 1 % va a costar más.
- Con grupos de ~300 a 500 personas y una respuesta de alrededor del 1 %, cada tanda da pocas reservas. Las conclusiones por tanda son débiles (lo avisa US7).

### Preguntas abiertas

**Preguntas abiertas:**

| # | Pregunta | Quién | Bloquea |
|---|---|---|---|
| P1 | Qué beneficio para hombres y cuál para mujeres | Dani | El primer uso, no el desarrollo |
| P3 | ¿Dani prende solo? → **Sí, lo pide el KR1.** Resuelta (Juan, 6 dic) | Juan | — |
| P7 | Costo del regalo (la ampolla) | Juan y Dani | Solo "Lo que dejó" (Should) |
| P2 | Descanso entre tandas | Dani | Should |
| P6 | Datos del sistema anterior | Dani | Won't |

**Referencias:**
- Maqueta: https://claude.ai/artifact/78JEx2L7uc3tyC9M3wN4BH. Tiene más que el MVP: lo que no es Must queda fuera.
- Spec: `tandas-mails-spec.md`. Límite: `limite-mails-plan.md`.
- Trabajo de producto: `tandas-mails-producto.md`.

## Decisión

Pregunta de oro: el género no existe (→ T1) · P1 beneficio por grupo (Dani) · P2, P6, P7.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-prd.md`.

## Preguntas abiertas
