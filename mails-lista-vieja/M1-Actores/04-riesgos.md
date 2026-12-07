---
concepto: riesgos
modulo: M1
estado: ok
resumen: "Valor: que la lista no responda · reputación: spam o mails a clientes · negocio: regalar de más."
actualizado: 2026-12-07
---

# Riesgos de entrada

> **Qué es:** De valor, negocio, técnicos y de reputación, escritos como algo medible.
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Actores](02-actores.md) · [Poder × interés](03-poder-interes.md)
> **Alimenta:** [Pedido = solución](../M2-Problema/01-pedido-solucion.md)

## Desarrollo

**Riesgos de entrada**
- **Valor:** que la lista vieja no responda. Son datos de hace tiempo.
- **Reputación:** mails a quien ya es cliente. Ya pasó y está arreglado en `develop`. Las quejas como spam pueden frenar la cuenta de Resend.
- **Negocio:** que el beneficio cueste más de lo que trae.

## Decisión

Aprobado por Juan el 6 dic 2026 (etapa 1). El riesgo de valor (que la lista no responda) es el principal: pasa a la etapa 3 como [supuesto más riesgoso](../M3-Validacion/03-supuesto-riesgoso.md).

## Evidencia

El riesgo de reputación ya pasó una vez: mails a gente que ya era cliente. El arreglo está en `fix/lista-vieja-ya-clientes` (en develop, no en main). Origen: `backend/docs/tandas-mails-producto.md` §1.

## Preguntas abiertas
