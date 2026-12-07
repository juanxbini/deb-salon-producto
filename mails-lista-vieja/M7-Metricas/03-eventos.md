---
concepto: eventos
modulo: M7
estado: borrador
resumen: Aperturas y rebotes desde Resend · toque desde el link · vino = turno completado con el link o el cupón.
actualizado: 2026-12-07
---

# Evento por paso

> **Qué es:** Qué se registra y dónde se ve. Si no se registra, el paso no existe.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [Funnel del producto](02-funnel.md)
> **Alimenta:** [Cuello de botella](04-cuello-de-botella.md) · [Loops / adquisición](05-loops-adquisicion.md)

## Desarrollo

Qué se registra en cada paso y de dónde sale:

| Paso | Evento | Fuente |
|---|---|---|
| Recibieron | Mail entregado | Resend → webhook de n8n |
| Abrieron | `email.opened` (orientativo: algunos programas abren las imágenes solos) | Resend, con el subdominio `links.debsalon.com` |
| Tocaron | Visita al link del mail | Link propio de DEB Salón |
| Reservaron | Turno creado con el link o el cupón | Base de DEB Salón |
| Vinieron | Turno completado con el link o el cupón | Base de DEB Salón |
| Rebote y queja | `email.bounced` y `email.complained` | Resend → webhook de n8n |

Si un evento no se registra, el paso no existe: por eso las aperturas daban 0 hasta el 6 dic.

## Decisión

Borrador: las aperturas quedaron configuradas el 6 dic; falta revisar los eventos en la etapa 7.

## Evidencia

Configuración del 6 dic: CNAME en DonWeb a `links2.resend-dns.com`, verificado en Resend; seguimiento de aperturas sí, de clics no (los cuenta el link propio).

## Preguntas abiertas
