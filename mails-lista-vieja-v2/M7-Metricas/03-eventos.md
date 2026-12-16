---
concepto: eventos
modulo: M7
estado: ok
resumen: "B (clientes): ya existen en email_envios y beneficio_codigos (entregado, abierto*, clic, reservado, usado); falta el id de campaña en cada envío (US3a). A (Dani): nacen con la sección; aha = primera vez que abre el resultado de una campaña terminada. Sin código: 'volvió por su cuenta' (mail o teléfono, ventana campaña + 15 días), aparte."
actualizado: 2026-12-16
---

# Evento por paso

> **Qué es:** Qué se registra y dónde se ve. Si no se registra, el paso no existe.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [Funnel del producto](02-funnel.md)
> **Alimenta:** [Cuello de botella](04-cuello-de-botella.md) · [Loops / adquisición](05-loops-adquisicion.md)

## Desarrollo

### Funnel B · clientes

| Paso | Evento | Dónde | ¿Existe? |
|---|---|---|---|
| Recibieron | Resend confirma la entrega | `email_envios.entregado_at` | ✅ |
| Abrieron | Resend avisa la apertura | `email_envios.abierto_at` | ✅ desde el 6 dic* |
| Tocaron | Tocan el botón del mail | `email_envios.primer_clic_at` | ✅ |
| Reservaron | Reservan con el código | `beneficio_codigos.reservado_at` + `turno_id` | ✅ |
| Vinieron (con el código) | Código usado y turno cobrado | `beneficio_codigos.usado_at` + la venta del turno | ✅ |
| Vinieron (por su cuenta) | Turno cobrado sin el código, de alguien que recibió la campaña, buscado por mail o teléfono, dentro de la ventana (campaña activa + 15 días) | Turnos y ventas, cruzados con los envíos de la campaña | Nuevo (US10) |

\* Aperturas infladas (algunos celulares precargan el mail): sirven para comparar campañas, no como número absoluto.

**Falta:** el **id de campaña en cada envío** (hoy había una sola campaña). Sin eso no se separa el embudo de una campaña del de otra → entra en la **US3a** (sprint 1).

### Funnel A · Dani (nace con la sección)

| Paso | Evento |
|---|---|
| 1 Crea | Se guarda la campaña |
| 2–4 Grupo, beneficio, texto | Cada parte queda completa, con su fecha |
| 5 Prende | Pasa a "activa" |
| 6 Termina | Pasa a "terminada" |
| 7 **Ve el resultado** (aha) | Primera vez que Dani abre el resultado de una campaña terminada; se guarda la fecha |

### Los KR se pueden calcular

- **KR1** (campañas que lanza solo con grupo y resultado): funnel A, pasos 5 y 7.
- **KR2** (pedidos de cambio a Juan): no lo registra el sistema → registro manual de Juan (como el del concierge), una línea por pedido.
- **Métrica de resultado** (vuelven por campaña, ex KR3): funnel B, "vinieron" con el código + por su cuenta, sobre "recibieron".

## Decisión

Juan, 15 dic 2026: aprobados. **Q2 resuelta (opción A):** quien vuelve sin el código se cuenta aparte como "volvió por su cuenta" (por mail o teléfono, ventana = campaña activa + 15 días); la métrica de resultado suma los dos y Dani ve cada uno por su lado.

## Evidencia

`backend/docs/database/migrations/023_mails_beneficios.sql` (tablas `email_envios` y `beneficio_codigos`).

## Preguntas abiertas
