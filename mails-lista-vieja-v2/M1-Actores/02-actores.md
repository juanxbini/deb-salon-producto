---
concepto: actores
modulo: M1
estado: ok
resumen: "Dani usa, decide y paga (único usuario) · los clientes reciben · profesionales atienden · Juan construye y hoy opera · Resend manda (tercero con cupo)."
actualizado: 2026-12-07
---

# Actores

> **Qué es:** Quién paga, decide, usa, recibe y quién puede bloquear (terceros).
> **Módulo:** M1 · Actores · ¿Quiénes están en juego?
> **Viene de:** [Producto en una línea](01-producto-en-una-linea.md)
> **Alimenta:** [Riesgos de entrada](04-riesgos.md)

## Desarrollo

| Actor | Rol |
|---|---|
| **Dani** (dueño) | Usa la sección, decide y paga. Es el único usuario |
| **Clientes del salón** (lista vieja, actuales, cualquier grupo) | Reciben los mails; si les sirve, vuelven a reservar |
| **Profesionales del salón** | Atienden los turnos que traen las campañas; el beneficio puede tocar su comisión |
| **Juan** | Construye y hoy opera cada campaña |
| **Resend** | Manda los mails; tiene cupo y costo, y puede frenar envíos |

## Decisión

Aprobados por Juan el 7 dic 2026. Dani es el único usuario de la sección: no hay recepcionista ni administradora que arme campañas, así que no hacen falta roles ni permisos aparte.

**n8n salió de los actores** (Juan, 7 dic 2026): lo hosteamos y armamos nosotros, no tiene reglas propias; es un componente y pasa al [blueprint](../M6-Definicion/07-blueprint.md). Criterio: es actor quien tiene intereses o reglas propias que no controlamos y que pueden frenar el producto (Resend sí; servidor, frontend, n8n, Railway no, salvo que una regla suya toque el producto, y entonces entra como riesgo).

## Evidencia

- Cómo funciona hoy DEB Salón (CLAUDE.md del proyecto: n8n es un filtro, los mails salen por la API de Resend).
- Juan, 7 dic 2026: "Solo Dani".

## Preguntas abiertas

- ~~¿El beneficio de la campaña afecta la comisión de los profesionales?~~ P9 (7 dic 2026): se decide al crear el beneficio, si es un descuento (sobre el precio lleno o con descuento). Requisito para el M6.
