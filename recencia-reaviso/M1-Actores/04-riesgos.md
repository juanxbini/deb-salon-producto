---
concepto: riesgos
modulo: M1
estado: ok
resumen: "Principal: R1, los trabados convierten menos del 10 % porque ya ignoraron un aviso · además: crédito falso (31 % vuelve solo), bajas y calidad del número, tope de Meta, costo (bajo: ~USD 20 por tanda)"
actualizado: 2026-12-18
---

# Riesgos de entrada

> **Qué es:** De valor, negocio, técnicos y de reputación, escritos como algo medible.
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Actores](02-actores.md) · [Poder × interés](03-poder-interes.md)
> **Alimenta:** [Pedido = solución](../M2-Problema/01-pedido-solucion.md)

## Desarrollo

Cada riesgo se escribe como algo que se puede medir.

| # | Tipo | Riesgo (medible) | Cómo se mide | Peso |
|---|---|---|---|---|
| **R1** | Valor | **Los trabados reservan menos del 10 % a 14 días**, porque ya ignoraron un aviso | % de reservas a 14 días de una tanda de prueba | **Principal** |
| R2 | Valor | **Crédito falso:** el nuevo contacto se lleva vueltas que iban a pasar igual (el 31 % de los que no reservan vuelve solo entre los 15 y los 90 días) | Grupo de control: una parte de los trabados no recibe nada, y se compara la vuelta | Alto · **aceptado** (Juan, 18 dic): se mide por atribución, como la pantalla, sin grupo de control |
| R3 | Reputación | Las bajas superan el 4,2 %, o los bloqueos y reportes bajan la calidad del número y afectan los avisos de turno | Bajas a 14 días · calidad del número en WhatsApp Manager | Alto |
| R4 | Técnico | Meta no entrega por su límite de mensajes de marketing por persona (quedan como fallidos sin ser un error nuestro) | % de fallidos del nuevo contacto contra el primer aviso | Medio |
| R5 | Negocio | Costo | ~USD 0,06 por mensaje de marketing (508 mensajes ≈ USD 31 al 26 oct): los 319 de hoy ≈ USD 20 una vez, y después ~USD 3–4 por mes por los nuevos. Se paga con 1 o 2 turnos | Bajo |
| R6 | Producto | Choca con el win-back cuando se haga (el roadmap dice «mismo eje, excluyentes») | Que la regla de quién recibe qué quede definida en la Estrategia | Medio |

**Riesgo principal como hipótesis:** «Si a los clientes ya avisados que siguen sin volver les escribimos de nuevo, al menos el 10 % reserva dentro de los 14 días, con no más del 4,2 % de bajas.» Se valida con una tanda de prueba **antes** de prenderlo para todos.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- Línea de base del 18 dic (M3-Validacion/01-outcome.md): 19,3 % de reservas y 2,1 % de bajas en el primer aviso; 154 de 501 volvieron solos entre 15 y 90 días.
- Costo de Meta: memoria del proyecto, medido el 26 oct 2026 (`backend/docs/costos-meta-whatsapp.sql`).

## Preguntas abiertas

- R2: ¿un grupo de control es aceptable para Dani (dejar sin mensaje a una parte a propósito)? Se decide en Validación (experimento).

