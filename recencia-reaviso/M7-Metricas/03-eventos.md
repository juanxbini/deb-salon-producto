---
concepto: eventos
modulo: M7
estado: ok
resumen: "Casi todo ya se registra. Faltan tres: qué mensaje fue, a cuál corresponde cada baja, y los beneficios que salieron por WhatsApp"
actualizado: 2026-12-18
---

# Evento por paso

> **Qué es:** Qué se registra y dónde se ve. Si no se registra, el paso no existe.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [Funnel del producto](02-funnel.md)
> **Alimenta:** [Cuello de botella](04-cuello-de-botella.md) · [Loops / adquisición](05-loops-adquisicion.md)

## Desarrollo

| Qué se mira | ¿Se registra hoy? | Dónde se ve |
|---|---|---|
| Le toca y no salió, con su motivo | Sí | Lista de quién recibe |
| Enviado, llegó, tocó el botón | Sí | Resultados |
| Reservó en 14 días | Sí | Resultados |
| Vino al turno | Sí, el turno queda completado | Falta mostrarlo |
| **Si fue aviso, recordatorio o regreso** | **No** | Falta: es la tarea T1 |
| **A qué mensaje corresponde cada baja** | **No**: hoy se cuentan por mes | Falta: se asigna al último mensaje recibido en los 14 días previos |
| **Beneficio prometido y usado por WhatsApp** | **No**: hoy solo desde los mails | Falta: llega con el mensaje de regreso |

**Cómo se calculan los objetivos**
- **North Star y KR1:** clientes que reservaron dentro de los 14 días del recordatorio o del regreso, sin los que cancelaron. Cada uno cuenta una sola vez.
- **KR2:** de los que cumplieron el plazo sin volver y sin exclusiones, a cuántos se les escribió.
- **Guardias:** bajas por mensaje, mensajes por cliente y calidad del número (esta se mira en WhatsApp Manager).

Las dos primeras faltantes tienen que estar **antes de prender** el recordatorio.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- Tabla de envíos y consulta de métricas de la campaña (código, 18 dic 2026).

## Preguntas abiertas

- Ninguna.
