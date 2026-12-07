---
concepto: blueprint
modulo: M6
estado: ok
resumen: Tandas → nueva tanda en 4 pasos → prender → lote diario → embudo, con carga, vacío y error.
actualizado: 2026-12-06
---

# Blueprint

> **Qué es:** El flujo con sus estados de carga, vacío y error.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

```
Campañas → Lista vieja → Tandas
  ├─ [vacío] "Todavía no armaste ninguna tanda" + Nueva tanda
  └─ Nueva tanda
       1. A quiénes: nombre · género · máximo ──◇ ¿hay personas? ─ no → [vacío] Siguiente deshabilitado
                                                 └─ sí ─ (completar "sin definir": US3)
       2. Beneficio ──◇ ¿hay beneficios con profesional? ─ no → [vacío] link a Beneficios
       3. Primer mail ──◇ ¿datos completos? ─ no → [error] punto rojo + lista + Siguiente deshabilitado
       4. Revisar: vista previa · mail de prueba ──◇ ¿hay cupo? ─ no → [error] "sale mañana"
            └─ Prender ──◇ ¿nombre, personas y mails OK? ─ no → [error] lista de lo que falta
                 └─ sí → Tanda activa → lote diario (respeta el cupo) → embudo
                                ├─ [carga] esqueleto
                                └─ [vacío] "Todavía no salió ningún mail"
```

**Pregunta de oro para el desarrollo:** ¿hay algún punto donde el sistema necesite un dato que no tenemos? Sí: el **género**. Se deduce del nombre: 71 % hombres, 14 % mujeres y 15 % sin definir, en la primera pasada. US3 cubre el 15 %. El sesgo hacia hombres es un dato para Dani: una tanda de mujeres va a ser chica.

## Decisión

Tandas → nueva tanda en 4 pasos → prender → lote diario → embudo, con carga, vacío y error.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-prd.md`.

## Preguntas abiertas
