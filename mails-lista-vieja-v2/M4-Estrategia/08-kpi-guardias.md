---
concepto: kpi
modulo: M4
estado: ok
resumen: "Quejas < 0,1 % · rebotes permanentes < 4 % (hoy 2,2 %) · bajas < 1 % (hoy 0,2 %) · envíos dentro del cupo gratis de Resend · 0 beneficios a quien usó otro dentro del descanso (6 meses por defecto)."
actualizado: 2026-12-16
---

# KPI / guardias

> **Qué es:** La salud que no se puede romper mientras avanzamos.
> **Módulo:** M4 · Estrategia · ¿Adónde vamos y cómo medimos?
> **Viene de:** [Inputs](05-inputs.md)
> **Alimenta:** [Piezas candidatas](../M5-Priorizacion/01-piezas.md)

## Desarrollo

Números que no se rompen mientras se persiguen los [KR](07-key-results.md). No se mejoran: se cuidan.

| Guardia | Límite | Hoy | Riesgo que cuida |
|---|---|---|---|
| Quejas por spam por campaña | **< 0,1 %** | 0 | R3 (reputación) |
| Rebotes permanentes por campaña | **< 4 %** | 2,2 % (11 de 497) | R3 y R5 (que Resend frene) |
| Bajas por campaña | **< 1 %** | 0,2 % (1 de 497) | R3 (la lista se gasta) |
| Envíos dentro del cupo gratis de Resend | **90 por día y 2.800 por mes** | Con tope ya construido | R4 y R5 (el plan pago no entra este trimestre) |
| Beneficios a quien ya usó otro dentro del descanso | **0** | Descanso: 6 meses por defecto, lo ajusta Dani (P8) | R4 (regalar de más) |

- Quejas y rebotes: referencias de la industria del mail ([riesgos](../M1-Actores/04-riesgos.md)); rebotes además con dato propio.
- Bajas: propuesta de Claude, cinco veces lo de la primera tanda. Si se pasa, el grupo o el tono molestan.

## Decisión

Juan, 7 dic 2026: aprobadas las cinco, con el tope de beneficio pendiente.

## Evidencia

- Primera tanda (17–29 nov 2026): 497 recibieron, 11 rebotes permanentes (ya suprimidos), 27 de casilla llena (transitorios), 1 baja, 0 quejas.
- Cupo y tope de envíos: `feature/limite-mails` (en develop).

## Preguntas abiertas

- ~~Tope de beneficio por campaña~~ → reemplazado el 16 dic (M8) por el descanso entre beneficios por persona; el tiempo lo fija Dani (P8).
