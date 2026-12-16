---
concepto: riesgos
modulo: M1
estado: ok
resumen: "Principal: R1, que Dani no lance campañas solo (0 en 2 meses). Además: no traen gente, spam y bajas, costo, Resend frena, y la expectativa de Dani (10 %), mitigada con una vara de 1 % atada a lo medido."
actualizado: 2026-12-16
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
| R4 | Negocio | La campaña cuesta más de lo pensado (cupo de Resend o beneficio que regala de más) | Beneficios a quien ya usó otro dentro del descanso (debe ser 0) · costo del beneficio por campaña |
| R5 | Técnico | Resend frena los envíos por cupo o por rebotes | Envíos rechazados y rebotes por campaña |
| R7 | Dependencia | Los mails traen gente al botón, pero la reserva la frena: de 10 que tocaron, reservó 1. Aunque grupos y tono funcionen, el 1 % no llega | Reservas sobre clics por campaña. Se resuelve en otro producto: [Reserva desde el mail](../../reserva-desde-mail/README.md) (problema a futuro) |
| R6 | Expectativas | Dani espera 10 de cada 100 que vuelvan; la primera tanda dio 0,4 %. Si se mide contra su vara, toda campaña "fracasa" y Dani abandona el producto. **Mitigado (16 dic, M8):** el éxito de la sección es que Dani lance su campaña solo y vea qué le trajo; cuántos vuelven depende de su campaña y se muestra como métrica con la referencia de hoy (2 de 497), sin meta prometida | Que Dani mida la sección por lanzarla solo y no por cuántos vuelven (M8) · vuelven sobre destinatarios por campaña |

Cada actor de poder alto de la [matriz](03-poder-interes.md) trae un riesgo: Dani → R1, clientes → R2 y R3, Resend → R4 y R5.

## Decisión

Juan, 7 dic 2026: el **riesgo principal es el R1**. Es la negación directa del [outcome](../M3-Validacion/01-outcome.md): si Dani sigue dependiendo de nosotros, el producto fracasa aunque los mails funcionen. Pasa al M3 como candidato a supuesto más riesgoso.

## Evidencia

- Umbrales de quejas y rebotes: referencia general de la industria del email, no medidos en DEB Salón.

## Preguntas abiertas

- Umbrales propios de quejas, bajas y rebotes: se fijan en el M3 (umbral).
- Tope de gasto por campaña: lo fija Dani. P8 no dio número (último beneficio 20 %, quiere algo más llamativo). **16 dic (M8):** el tope de valor se cambia por un descanso entre beneficios por persona (Dani ya elige el beneficio).
- R6 sumado el 7 dic 2026 por la [entrevista](../M2-Problema/entrevistas/sintesis.md) (P10). Se trata en el umbral (M3) y en la negociación de expectativas (M8).
