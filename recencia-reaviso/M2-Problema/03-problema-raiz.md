---
concepto: raiz
modulo: M2
estado: riesgo
resumen: "DEB Salón no tiene un recorrido de recuperación según el tiempo sin volver: cada campaña hace un intento aislado y quien no responde queda perdido · riesgo aceptado (sin confirmar con Dani)"
actualizado: 2026-12-18
---

# Problema raíz

> **Qué es:** El problema de fondo. Lo confirma el cliente, no el equipo.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [5 porqués](02-5-porques.md)
> **Alimenta:** [JTBD](04-jtbd.md) · [Criterio de éxito](05-criterio-exito.md)

## Desarrollo

**Problema raíz:** DEB Salón **no tiene un recorrido de recuperación según el tiempo sin volver**. Cada campaña hace un intento aislado, siempre igual, y el cliente que no responde al primero queda perdido hasta que vuelva solo.

**En números:** 319 clientes en esa situación al 18 dic, y ~50–65 más por mes. ~86 % vio el aviso y no volvió: no es un problema de llegada, es que un recordatorio solo no alcanza (los que postergan necesitan otro momento; los que se fueron hace más tiempo, un motivo).

**Qué no es el problema:** que la regla de elegibilidad esté mal programada (hace lo que se decidió), ni que el mensaje no llegue (~7 % no lo vio).

## Decisión

**18 dic 2026, Juan: riesgo aceptado.** Se sigue sin la confirmación de Dani.
- **Riesgo:** que Dani no se reconozca en este problema y quiera otra cosa, por ejemplo solo un segundo recordatorio igual al primero, sin beneficio ni recorrido.
- **Por qué se acepta:** los datos son fuertes (86 % vio el aviso y no volvió) y Juan ya decidió no preguntarle el «para qué».
- **Hito:** se confirma con Dani en la propuesta (M8), antes de construir.

## Evidencia

- Cadena completa en [5 porqués](02-5-porques.md).
- Consultas: `linea-base-primer-aviso.sql`, `trabados-por-grupo.sql`, `tilde-leido.sql` (prod, 18 dic).

## Preguntas abiertas

- **Confirmación de Dani** (hito en M8): ¿se reconoce en «los que no vuelven con el primer aviso quedan perdidos»?

