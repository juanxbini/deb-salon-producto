---
concepto: supuesto
modulo: M3
estado: borrador
resumen: "Candidato: usabilidad (que Dani arme una campaña entera solo). Factibilidad del género mitigada: deducido del nombre en ~85 %, el resto lo marca Dani por nombre."
actualizado: 2026-12-07
---

# Supuesto más riesgoso

> **Qué es:** El que, si es falso, hace caer todo. Se prueba primero.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Outcome](01-outcome.md)
> **Alimenta:** [Umbral (antes de mirar)](04-umbral.md)

## Desarrollo

Los supuestos de [H1](02-hipotesis.md), con los cuatro riesgos de Cagan (M3):

| Riesgo | Supuesto | Si es falso… | Evidencia |
|---|---|---|---|
| Valor | Dani quiere lanzar campañas él | No usa la sección | **Fuerte:** cambió el beneficio solo; pide cambios más de 3 veces por mes |
| **Usabilidad** | **Dani puede armar una campaña entera solo (grupo, texto y tono), no solo un campo** | Sigue pidiéndole a Juan que la arme | **Débil:** cambiar el beneficio es un campo; una campaña son varios pasos y escribir |
| Factibilidad | Hay un dato de género para armar el grupo | No hay grupos: H1 se cae | **Mitigada** (ver abajo) |
| Viabilidad | El costo queda bajo control | Riesgo R4 | Media: mandar cuesta $ 0 dentro del cupo gratis y el tope de envíos ya está hecho |

### Factibilidad del género (Juan, 7 dic 2026)

- El género **se deduce del nombre**. La primera pasada (spec de tandas, 3 dic 2026) dio 71 % hombres, 14 % mujeres y 15 % sin definir; Juan lo estima en ~80 % resuelto y ~5 % sin resolver por nombres dudosos.
- **Mitigación de los sin definir:** una lista de los nombres sin género, agrupados por nombre; Dani marca el género una vez por nombre y se aplica a todos los que lo comparten. El trabajo de Dani es por nombre distinto, no por persona.
- Hoy el género **no está guardado** en ningún lado: la deducción existe como regla y la columna está prevista en la spec de tandas (`contactos_lista_vieja.genero` y `genero_manual`). Es trabajo de construcción, no una incógnita.

## Decisión

## Evidencia

- Spec de tandas (`backend/docs/tandas-mails-spec.md`, 3 dic 2026): primera pasada 71 % / 14 % / 15 %.
- Juan, 7 dic 2026: ~80 % resuelto, ~5 % sin resolver; mitigación por nombre.

## Preguntas abiertas

- Los números no cierran entre sí: la primera pasada dejó 15 % sin definir y la estimación de Juan, ~5 %. ¿Hubo una segunda pasada? Se confirma al construir, contando sobre la lista cargada.
- ¿Cuántos nombres distintos hay entre los sin definir? Es el trabajo real que se le pide a Dani.
