---
concepto: vision
modulo: M4
estado: ok
resumen: "Dani maneja solo cómo DEB Salón vuelve a traer a sus clientes por mail: varias campañas a la vez, cada una con el grupo que elige, sabiendo qué funciona y cuánto cuesta (Resend pago)."
actualizado: 2026-12-07
---

# Visión

> **Qué es:** Adónde vamos en 2 o 3 años: el usuario y el cambio, en una línea.
> **Módulo:** M4 · Estrategia · ¿Adónde vamos y cómo medimos?
> **Viene de:** [Veredicto](../M3-Validacion/06-veredicto.md)
> **Alimenta:** [Pilares](02-pilares.md) · [Boundaries](03-boundaries.md)

## Desarrollo

> **Dani maneja por su cuenta cómo DEB Salón vuelve a traer a sus clientes por mail: corre varias campañas a la vez, cada una con el grupo que elige, sabe qué le funciona con cada grupo y cuánto le cuesta, y decide la próxima con esos datos.**

Horizonte: 2 a 3 años. El producto de hoy (una sección para armar una campaña con grupo, tono y beneficio) es el primer paso.

**Qué implica:**
- **Un solo canal: mail, por Resend.** La visión no se abre a otros canales (WhatsApp queda afuera → [boundaries](03-boundaries.md)).
- **Resend con plan pago.** Varias campañas a la vez no entran en el cupo gratis (90 por día, 2.800 por mes de campaña): mandar deja de costar $ 0 y el costo pasa a ser parte de lo que Dani controla. Le pega al riesgo R4 y a la lectura de "se paga sola" del [criterio de éxito](../M2-Problema/05-criterio-exito.md), que hoy supone envíos gratis.
- **Varias campañas en simultáneo, con grupos que elige Dani.** Cuando haya más de una a la vez, hay que cuidar que una persona no reciba dos (Dani ya lo piensa: "no repetir campañas a las mismas personas", entrevista P3).

## Decisión

Juan, 7 dic 2026: visión amplia, pero dentro del mail: por Resend con costo (plan pago) y varias campañas a la vez con los grupos que elija Dani, en lugar de sumar otros canales.

## Evidencia

- Entrevista (P3): el primer grupo es el género; el segundo, no repetirle campañas a la misma gente.
- Cupo gratis de Resend y tope de envíos ya construidos (rama `feature/limite-mails`, en develop).

## Preguntas abiertas

- ¿Cuánto cuesta el plan pago de Resend que haría falta, y desde cuántos mails por mes conviene? Lo averigua Juan; alimenta el tope de costo y R4.
- ¿Cuándo se pasa al plan pago: desde la primera campaña o cuando haya dos a la vez?
