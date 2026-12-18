---
concepto: actores
modulo: M1
estado: ok
resumen: "Dani usa, decide y paga · los trabados reciben (319 hoy + ~50–65 por mes) · Meta puede bloquear (calidad del número, tope de marketing) · los clientes con turno dependen del mismo número · profesionales atienden · Juan construye"
actualizado: 2026-12-18
---

# Actores

> **Qué es:** Quién paga, decide, usa, recibe y quién puede bloquear (terceros).
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Producto en una línea](01-producto-en-una-linea.md)
> **Alimenta:** [Riesgos de entrada](04-riesgos.md)

## Desarrollo

Modo funcionalidad: los actores ya se conocen por las campañas en producción. Lo nuevo es quién recibe y quién puede salir perjudicado.

| Actor | Rol | Qué le importa | Poder sobre el resultado |
|---|---|---|---|
| **Dani** (dueño) | Usa, decide y paga (Meta) | Recuperar clientes; entender por qué alguien no recibe; no gastar de más | **Alto**: prende, apaga y configura la campaña |
| **Clientes trabados** (ya avisados sin volver: 319 hoy, ~50–65 nuevos por mes) | Reciben | No sentirse perseguidos; un motivo para volver | **Medio**: con BAJA, bloqueos o reportes bajan la calidad del número |
| **Clientes con turno** (todos) | Terceros afectados | Que les lleguen la confirmación y el recordatorio | **Bajo**, pero el daño sería alto: si cae la calidad del número, fallan sus avisos |
| **Meta (WhatsApp)** | Tercero que puede bloquear | Calidad del número; límite de mensajes de marketing por persona | **Alto**: puede pausar la plantilla, bajar el límite o no entregar mensajes |
| **Profesionales** | Atienden los turnos recuperados | Agenda llena | **Bajo** |
| **Juan** | Construye y opera (backend y n8n) | Que no rompa lo que ya anda; mantenimiento bajo | **Medio**: decide cómo se construye |

n8n no es un actor: es la herramienta que hace el envío.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- Campañas en prod desde el 1 oct (recencia abierta a todos el 5 oct).
- Spec de campañas §2.3 y riesgos de Meta (el número de marketing es el mismo de los avisos de turno).

## Preguntas abiertas

- Ninguna que bloquee.

