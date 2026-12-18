---
concepto: experimento
modulo: M3
estado: borrador
resumen: "Reemplazado: lanzamiento por etapas con el mismo umbral (Juan, 18 dic); antes se había elegido A, concierge con la plantilla aprobada de recencia a 100 trabados al azar; envío puntual, medición con SQL a los 14 días"
actualizado: 2026-12-18
---

# Experimento o datos

> **Qué es:** Lo más barato que responde: datos que ya existen, concierge, prototipo, MVP.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Umbral (antes de mirar)](04-umbral.md)
> **Alimenta:** [Veredicto](06-veredicto.md)

## Desarrollo

Experimento barato para probar S1 (quien vio el aviso y no volvió responde a un segundo contacto) **antes de construir**.

| Opción | Qué es | A favor | En contra |
|---|---|---|---|
| **A. Concierge con la plantilla actual** | Se le manda el mismo «Ya te toca volver» (plantilla ya aprobada por Meta) a **100 trabados al azar**, por única vez, a mano desde n8n con una lista sacada por SQL | Rápido (sin aprobación de Meta ni código en el sistema); prueba S1 directo; mide por antigüedad (≤ 60 y 61–90 días) | Prueba el recordatorio, no el motivo: si los de 61–90 rinden poco, no sabemos si un beneficio los hubiera traído |
| B. Dos brazos | Recordatorio a los que postergan (≤ 60 días) y win-back con beneficio a los que se fueron (61–90) | Prueba S1 y S2 a la vez | Más lento: plantilla nueva en Meta y beneficio definido por Dani |
| C. Dani escribe a mano | Desde el teléfono del salón, a unos 30 | Lo más barato en sistema | Otro tono y otro canal: no se compara con el automático; trabajo para Dani |

**Recomendada: A.** Responde la pregunta que más pesa (S1) en días y sin construir. Si los de 61–90 días quedan abajo del umbral y los de ≤ 60 arriba, el siguiente experimento es B solo para ese tramo.

**Cómo se haría A** (detalle a cerrar si se aprueba):
1. SQL de solo lectura: lista de 100 trabados al azar con teléfono, nombre y servicio (las mismas variables de la plantilla), respetando todas las exclusiones de hoy.
2. Envío puntual por la salida «Enviar WhatsApp» de n8n. Los textos son la plantilla aprobada; n8n no arma nada.
3. A los 14 días, SQL de solo lectura: reservas y bajas de esa lista desde la fecha del envío.

## Decisión

**18 dic 2026, Juan: se saltea el experimento A** porque Dani quiere la funcionalidad andando. **El lanzamiento por etapas es la validación:**
1. Recordatorio (recencia) con valores prudentes: un solo segundo contacto, a ≥ 60 días del primero, tope diario bajo.
2. Se prende primero para la primera camada (319) y se mide a los 14 días con el [umbral](04-umbral.md) aprobado: ≥ 10 % sigue · 5–10 % ajusta · < 5 % se apaga · bajas > 4,2 % se apaga ya.
3. **En paralelo** se prepara el win-back con beneficio para los avisados hace más de 60 días (~173 de los trabados, causa b): plantilla nueva en Meta y beneficio de Dani, desde ya.

Riesgo aceptado: se construye antes de saber si el segundo contacto rinde (S1). Antes se había elegido la opción A: Concierge con la plantilla actual a 100 trabados al azar. Pendiente: armar la lista (SQL), el envío (n8n) y la fecha.

## Evidencia

- 319 trabados, ~86 % vio el aviso (18 dic).
- Plantilla de recencia aprobada en Meta y en uso desde el 5 oct.

## Preguntas abiertas

- **Fecha:** evitar las fiestas. Propuesta: primera semana hábil de enero (lunes 4 o martes 5 de enero de 2027); la medición cierra 14 días después.
- **Exclusiones:** la lista tiene que respetar todas las de hoy (baja y turno próximo de cualquier ficha del mismo número, permiso, teléfono válido, vino hace poco, fallos, silencio por turno cancelado). Se saca el mismo día del envío, no antes.
- **Mensajes reales a clientes:** es un envío en producción a nombre del salón; Juan lo corre con su OK explícito el día del envío.
- El envío puntual no queda en `campania_envios`: la pantalla de Campañas no lo va a mostrar. Se mide solo con la SQL.
