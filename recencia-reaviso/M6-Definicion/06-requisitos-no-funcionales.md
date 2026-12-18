---
concepto: nfr
modulo: M6
estado: ok
resumen: "0 duplicados · 0 mensajes a excluidos · un solo máximo diario para los dos mensajes · lista < 2 s · apagado corta el próximo envío · resultados viejos sin cambios · solo quien hoy entra a Campañas"
actualizado: 2026-12-18
---

# Requisitos no funcionales

> **Qué es:** Rendimiento, seguridad, privacidad y límites, medibles.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

| Requisito | Medida |
|---|---|
| Sin duplicados | 0 clientes con dos recordatorios por la misma ausencia, aunque n8n reintente (lo garantiza la base) |
| Exclusiones | 0 mensajes a alguien con baja, sin permiso o con turno |
| Cuidado del número | Avisos y recordatorios comparten el mismo máximo diario |
| Rendimiento | Calcular a quién le toca, en menos de 2 s con los datos de producción |
| Apagado | Al apagarlo, el próximo envío diario ya no lleva recordatorios |
| Histórico | Los resultados de octubre a diciembre dan lo mismo antes y después |
| Acceso | Solo quien hoy puede entrar a Campañas; la empresa sale de la sesión |

## Decisión

Aprobado por Juan el 18 dic 2026, para el recordatorio. El mensaje de regreso tiene su [definición aparte](regreso/definicion.md).

## Evidencia

- Reglas del proyecto y mediciones de rendimiento de la campaña (tramo B).

## Preguntas abiertas

- Ninguna.
