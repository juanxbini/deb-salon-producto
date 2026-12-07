---
concepto: actores
modulo: M1
estado: ok
resumen: "Dani usa, decide y paga (único usuario) · los clientes reciben · profesionales atienden · Juan construye y hoy opera · Resend y n8n mandan."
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
| **n8n** | Orquesta los envíos (el backend decide, n8n manda) |

## Decisión

Aprobados por Juan el 7 dic 2026. Dani es el único usuario de la sección: no hay recepcionista ni administradora que arme campañas, así que no hacen falta roles ni permisos aparte.

## Evidencia

- Cómo funciona hoy DEB Salón (CLAUDE.md del proyecto: n8n es un filtro, los mails salen por la API de Resend).
- Juan, 7 dic 2026: "Solo Dani".

## Preguntas abiertas

- ¿El beneficio de la campaña afecta la comisión de los profesionales? Lo responde Dani.
