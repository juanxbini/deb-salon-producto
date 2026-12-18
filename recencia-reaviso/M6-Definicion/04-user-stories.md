---
concepto: stories
modulo: M6
estado: ok
resumen: "5 historias de Dani: que salga solo, elegir el plazo, que salga de a poco, entender quién recibe y ver qué trajo cada mensaje. T1 es tarea"
actualizado: 2026-12-18
---

# User stories

> **Qué es:** Como [rol], quiero [acción], para [beneficio]. INVEST.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Alcance](02-alcance.md) · [Fuera de alcance](03-fuera-de-alcance.md)
> **Alimenta:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)

## Desarrollo

**US1 · El recordatorio sale solo.** Como Dani, quiero que el sistema le vuelva a escribir una vez a quien recibió el aviso y no volvió, para no perder clientes sin tener que acordarme.

**US2 · Elijo cuándo.** Como Dani, quiero prender o apagar el recordatorio y elegir a los cuántos días sale, para decidir yo cuánto se insiste.

**US3 · De a poco.** Como Dani, quiero que los que ya están esperando reciban el recordatorio de a poco, para cuidar el WhatsApp del salón y no demorar los avisos nuevos.

**US4 · Entiendo quién recibe.** Como Dani, quiero ver quién recibe un aviso, quién un recordatorio y por qué alguien no recibe, para no tener que preguntarlo.

**US5 · Veo qué trajo cada uno.** Como Dani, quiero ver por separado las reservas y las bajas del aviso y del recordatorio, para saber si insistir funciona.

**T1 (tarea, no historia).** Guardar en cada envío si es el primer aviso o el recordatorio. Sin esto la base rechaza el segundo mensaje. Los envíos viejos quedan como primer aviso.

## Decisión

Aprobado por Juan el 18 dic 2026, para el recordatorio. El mensaje de regreso tiene su [definición aparte](regreso/definicion.md).

## Evidencia

- JTBD (M2) y Must (M5).

## Preguntas abiertas

- Ninguna.
