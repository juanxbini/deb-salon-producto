---
concepto: pedido
modulo: M2
estado: ok
resumen: "«Que vuelvan a ser elegibles, con un máximo de recordatorios» es una solución; el problema es que los que no responden al primer aviso quedan perdidos para la campaña"
actualizado: 2026-12-18
---

# Pedido = solución

> **Qué es:** Lo que pide el cliente casi siempre es una solución: separarlo del problema.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [Riesgos de entrada](../M1-Actores/04-riesgos.md)
> **Alimenta:** [5 porqués](02-5-porques.md)

## Desarrollo

**El pedido de Dani (18 dic 2026), tal cual:** que los clientes excluidos por «Ya se le avisó después de su última visita» puedan volver a ser elegibles cuando cumplan la inactividad y el tiempo mínimo desde el último aviso; mantener consentimiento, bajas, fallos de envío y turnos reservados; evaluar un máximo de recordatorios por período.

**Por qué es una solución:** describe un cambio en una regla del sistema (quién es elegible) y una configuración (un tope). Se cumple el día del deploy aunque no vuelva nadie.

**El problema detrás:** los clientes que no responden al primer aviso quedan **perdidos para la campaña** hasta que vuelvan solos. Hoy son 319, y entran ~50–65 por mes.

**Lo que el pedido sí aporta y se conserva:** las exclusiones que no se tocan, y la idea de un tope por persona (pasó a ser una guardia del outcome).

## Decisión

Aprobado con el outcome y el M1 (18 dic 2026).

## Evidencia

- Texto de Dani, armado con ChatGPT leyendo la pantalla de Campañas.
- Código: un aviso por visita (`ya_avisado`).

## Preguntas abiertas

- Ninguna.

