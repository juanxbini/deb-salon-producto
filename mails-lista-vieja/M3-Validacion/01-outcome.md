---
concepto: outcome
modulo: M3
estado: ok
resumen: "Dani prueba una campaña por su cuenta y en 15 días sabe si funcionó. Guardias: $ 0, rebotes < 4 %, no regalar de más."
actualizado: 2026-12-07
---

# Outcome

> **Qué es:** El cambio de comportamiento que buscamos, con un número. No es lo que construimos (output).
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Alternativas](../M2-Problema/06-alternativas.md) · [Propuesta de valor](../M2-Problema/07-propuesta-valor.md)
> **Alimenta:** [Hipótesis de valor](02-hipotesis.md) · [Supuesto más riesgoso](03-supuesto-riesgoso.md)

## Desarrollo

Redefinido por Juan el 6 dic 2026, con más contexto sobre Dani:
- Dani investiga cómo hacer marketing y quiere probar sus propias ideas: a quién escribirle, qué decir, qué beneficio.
- No quiere gastar: WhatsApp ya le generó costo. El mail es gratis, con el límite de Resend.
- Lo que le falta es un sistema para manejar las campañas de mails.

**El usuario de este producto es Dani.** Es el "juego de la productividad" del M4.

**Job:** *Cuando se me ocurre una forma de traer de vuelta a gente de la lista vieja, quiero armar y mandar esa campaña yo mismo, gratis, y ver si funcionó, para quedarme con lo que sirve y dejar lo que no.*

| Nivel | Outcome | Cómo se mide |
|---|---|---|
| **Producto (el principal)** | **Dani prueba una idea de campaña por su cuenta y en 15 días sabe si funcionó**, sin gastar y sin depender de Juan | Campañas que Dani arma y prende solo, cada una con su embudo medido de punta a punta: recibieron → abrieron → tocaron → reservaron → vinieron |
| Negocio (resultado a mirar) | Personas de la lista vieja que vuelven y pagan un turno, por mes | Turno `completado` con el link o el cupón del mail. A los 3 meses: cuántos tienen 2 turnos o más |

**Guardias (no se rompen):**
- **$ 0:** dentro del cupo gratis de Resend.
- **Salud de la lista:** rebotes por debajo de 4 % y casi ninguna queja, para que Resend no frene la cuenta, que también manda los códigos.
- **Plata:** que no se regale de más. Lo cobrado menos el costo del beneficio no puede dar negativo.

**Límite:** la lista no crece. Son ~2.000 direcciones vivas y con el cupo gratis entran todas en un mes. Cada campaña le escribe a la misma gente, así que la herramienta tiene que cuidar el cansancio y las bajas: descanso entre campañas para la misma persona (era P2).

**Qué entra primero:** el ciclo mínimo **armar → mandar → ver qué pasó**:
- elegir a quiénes,
- escribir los textos y elegir el beneficio,
- ver el embudo de esa campaña.

El resto de la spec (filtros extra, dos asuntos, ventanas) pasa por la priorización de la etapa 5. Todo tiene que colgar del outcome de producto.

## Decisión

Dos decisiones de Juan, el 6 dic 2026:
1. Primer outcome: personas de la lista vieja que vuelven y pagan un turno, por mes.
2. Redefinido con más contexto sobre Dani: **Dani prueba una campaña por su cuenta y en 15 días sabe si funcionó.** El de negocio (vuelven y pagan) queda como resultado a mirar al lado.

## Evidencia

Contexto que dio Juan el 6 dic: Dani investiga marketing, quiere probar sus ideas, no quiere gastar (WhatsApp ya le costó ~USD 136) y le falta un sistema para manejar las campañas. Origen: `backend/docs/tandas-mails-producto.md` §Outcome.

## Preguntas abiertas
