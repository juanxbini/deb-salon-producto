---
concepto: dependencias
modulo: M5
estado: ok
resumen: "Código: el número de mensaje va antes que todo. Terceros: Meta aprueba la plantilla de regreso. Cliente: beneficio, días y tope. Datos: ver si el límite de antigüedad está cargado en prod"
actualizado: 2026-12-18
---

# Dependencias

> **Qué es:** De código, datos, terceros y cliente: qué bloquea qué.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

| Tipo | Qué | Bloquea | Quién |
|---|---|---|---|
| Código | Guardar el número de mensaje (1) | Todo el recordatorio | Juan |
| Producción | Migración nueva, probada antes en local y con backup | Salida del Now | Juan |
| Datos | Si «No escribirle a quien no viene hace más de…» tiene un valor, puede dejar afuera a los trabados | Cuántos reciben el recordatorio | Juan lo mira en la pantalla |
| Cliente | Elegir cada cuánto se insiste (propuesta: 2 meses desde el aviso) y el tope (propuesta: 3) | Prender el Now (no construirlo) | Dani |
| Cliente | Beneficio del regreso | Next (9) | Dani |
| Terceros | Aprobación de la plantilla de regreso | Next (8 y 11) | Meta |

**Un beneficio por campaña (Juan, 18 dic).** Hoy hay uno solo activo para todo, y los mails de la lista vieja lo usan. El cambio toca esa campaña: al salir, tiene que seguir con el mismo beneficio que ya usa.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- `idx_beneficios_un_activo` (migración 023) y regla `visita_muy_antigua` en `ElegibilidadRecenciaService.ts`.

## Preguntas abiertas

- Valor actual de `antiguedad_max_dias` en producción.
