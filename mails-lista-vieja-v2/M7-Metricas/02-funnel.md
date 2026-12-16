---
concepto: funnel
modulo: M7
estado: ok
resumen: "A) Dani, por campaña: crea → grupo → beneficio → texto → prende → termina → ve el resultado (aha); cuello esperado: texto. B) clientes: 497 recibieron → 10 tocaron (2 %) → 1 reservó (10 %, cuello en la reserva: otro producto, riesgo del resultado) → 2 vinieron; segmentado por grupo."
actualizado: 2026-12-16
---

# Funnel del producto

> **Qué es:** Los pasos propios, con conversión relativa entre cada uno.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [AARRR](01-aarrr.md)
> **Alimenta:** [Evento por paso](03-eventos.md)

## Desarrollo

### Funnel A · Dani arma una campaña (el producto)

Un solo usuario: se cuenta **por campaña** (de las que Dani empieza, cuántas llegan a cada paso).

| # | Paso | Costo de transacción |
|---|---|---|
| 1 | Crea la campaña (borrador) | — |
| 2 | Completa el grupo | Tiempo: marcar los sin género |
| 3 | Completa el beneficio | — |
| 4 | Completa el texto | **Escribir**: el supuesto más riesgoso |
| 5 | La prende (con la prueba) | — |
| 6 | Termina | — (pasa solo) |
| 7 | **Ve el resultado** (aha) | — |
| → | Retención: lanza otra el mes siguiente | |

- Los pasos 2–4 son los del [experimento concierge](../M3-Validacion/05-experimento.md): funnel y umbral hablan el mismo idioma.
- **Cuello esperado: el paso 4 (texto).** Si se confirma, el veredicto da "ajustar" y sube la #27 (textos por tono).
- Con pocas campañas los porcentajes dicen poco: se lee campaña por campaña, junto con lo que diga Dani.

### Funnel B · La campaña trae clientes (el resultado, métrica que mira Dani)

Línea de base: primera tanda (17–29 nov 2026).

| Paso | Primera tanda | Conversión relativa |
|---|---|---|
| Recibieron | 497 | — |
| Abrieron | sin medir (aperturas activas desde el 6 dic) | — |
| Tocaron el link | 10 | 2 % de los que recibieron |
| Reservaron | 1 | **10 %** ← cuello |
| Vinieron | 2 (uno sin pasar por el link) | — |

- **El cuello actual (tocar → reservar) queda fuera del alcance** ([boundary 5](../M4-Estrategia/03-boundaries.md)): está en la reserva desde el mail (F1–F4), otro producto (`../reserva-desde-mail/`). Este producto mueve los pasos de arriba (abrir y tocar) con grupo y tono.
- **Se mide igual**, para que la caída se vea donde está y no se le cargue a la campaña.
- **Segmentado por grupo** (género) y por campaña: sin segmentar, una buena y una mala se promedian.

**Riesgo del resultado:** mientras la reserva siga igual, lo que trae cada campaña depende también de otro producto. Si Dani ve "trajo 2 turnos" y lo lee como que las campañas no sirven, es el riesgo R1 (deja de lanzarlas).

## Decisión

Juan, 15 dic 2026: aprobados los dos funnels; el cuello de la reserva queda fuera del alcance, medido y anotado como riesgo del KR3.

## Evidencia

Primera tanda: memoria del 6 dic 2026 (497 recibieron, 10 tocaron, 1 reservó, 2 volvieron, 1 con cupón).

## Preguntas abiertas

- ¿La Reserva desde el mail va antes de la segunda campaña de Dani? (Juan; no se anotó en el roadmap)
