---
concepto: riesgos
modulo: M1
estado: ok
resumen: "Principal: R1, que Dani no lance campañas solo (0 en 2 meses). Además: no traen gente, spam y bajas, costo, Resend frena."
actualizado: 2026-12-07
---

# Riesgos de entrada

> **Qué es:** De valor, negocio, técnicos y de reputación, escritos como algo medible.
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Actores](02-actores.md) · [Poder × interés](03-poder-interes.md)
> **Alimenta:** [Pedido = solución](../M2-Problema/01-pedido-solucion.md)

## Desarrollo

| # | Tipo | Riesgo | Cómo se mide |
|---|---|---|---|
| **R1** | Valor | **Dani no lanza campañas solo y sigue pidiéndoselas a Juan** | Campañas lanzadas sin ayuda en los primeros 2 meses = 0 |
| R2 | Valor | Los mails no traen gente al salón | Turnos reservados por destinatarios dentro de los 30 días de cada campaña |
| R3 | Reputación | Los clientes marcan spam o se dan de baja en masa | Quejas y bajas por campaña sobre el umbral (referencia de la industria: quejas < 0,1 %, rebotes < 4 %) |
| R4 | Negocio | La campaña cuesta más de lo pensado (cupo de Resend o beneficio que regala de más) | Gasto por campaña contra el tope que fija Dani |
| R5 | Técnico | Resend frena los envíos por cupo o por rebotes | Envíos rechazados y rebotes por campaña |

Cada actor de poder alto de la [matriz](03-poder-interes.md) trae un riesgo: Dani → R1, clientes → R2 y R3, Resend → R4 y R5.

## Decisión

Juan, 7 dic 2026: el **riesgo principal es el R1**. Es la negación directa del [outcome](../M3-Validacion/01-outcome.md): si Dani sigue dependiendo de nosotros, el producto fracasa aunque los mails funcionen. Pasa al M3 como candidato a supuesto más riesgoso.

## Evidencia

- Umbrales de quejas y rebotes: referencia general de la industria del email, no medidos en DEB Salón.

## Preguntas abiertas

- Umbrales propios de quejas, bajas y rebotes: se fijan en el M3 (umbral).
- Tope de gasto por campaña: lo fija Dani → [entrevista P8](../M2-Problema/entrevistas/guia.md).
