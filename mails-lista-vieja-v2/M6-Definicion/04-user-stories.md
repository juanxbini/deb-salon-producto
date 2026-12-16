---
concepto: stories
modulo: M6
estado: ok
resumen: "US1–US11, una por Must (US11 cupo a la vista en mails, leído de Resend el 16 dic), todas 'Como Dani…'; T1 (guardar el género) es tarea, no historia. US3 es la grande: se divide en el refinamiento."
actualizado: 2026-12-16
---

# User stories

> **Qué es:** Como [rol], quiero [acción], para [beneficio]. INVEST.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Alcance](02-alcance.md) · [Fuera de alcance](03-fuera-de-alcance.md)
> **Alimenta:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)

## Desarrollo

| US | Must | Historia |
|---|---|---|
| **US1** | #2 | Como Dani, quiero elegir el grupo de la lista vieja por género y ponerle un máximo de personas, **para** hablarle a cada grupo con su tono y probar de a poco. |
| **US2** | #3 | Como Dani, quiero marcar el género de los nombres que el sistema no pudo deducir, una vez por nombre, **para** que ese 15 % no quede afuera de mis grupos. |
| **US3** | #1 | Como Dani, quiero crear una campaña con nombre, dejarla en marcha y pausarla cuando quiera, **para** que salga sola de a poco, sin pedírsela a nadie. |
| **US4** | #4 | Como Dani, quiero elegir el beneficio de cada campaña de los que ya tengo cargados, **para** ofrecerle a cada grupo lo que le sirve y no lo mismo a todos. |
| **US5** | #22 | Como Dani, quiero que quien ya usó un beneficio no reciba otro hasta que pase el tiempo que fijé, **para** que mis clientes no se acostumbren a venir solo con descuento. |
| **US6** | #5 | Como Dani, quiero escribir el asunto, el título, el texto y el botón del primer mail, con el nombre y el beneficio que se completan solos, **para** decirlo con mis palabras. |
| **US7** | #6 | Como Dani, quiero ver cómo queda el mail y mandarme uno de prueba antes de prender la campaña, **para** no mandarle un error a cientos de personas. |
| **US8** | #8 | Como Dani, quiero que una persona no reciba dos campañas a la vez, **para** no cansar a mis clientes ni que se den de baja. |
| **US9** | #7 | Como Dani, quiero ver cuántos recibieron, abrieron, tocaron, reservaron y vinieron, **para** saber en qué paso se me cae la campaña. |
| **US10** | #10+26 | Como Dani, quiero ver cuántos turnos y cuánta plata dejó la campaña y si se pagó sola, **para** decidir si repito o cambio grupo, tono o beneficio. |
| **US11** | #12+23 | Como Dani, quiero ver cuántos mails gratis me quedan hasta que se renueva el cupo y cuántos va a usar mi campaña (con sus recordatorios), **para** armarla a la medida del límite sin pagar. |

**Tarea, no historia:** **T1 · guardar el género en el contacto** (deducido del nombre y manual). Es lo que habilita US2 y US1; escrita como historia sería el error típico "como sistema quiero persistir…".

**INVEST:**
- Independientes: el único orden es el del roadmap (T1 → US2 → US1; US9 → US10), secuencia y no acoplamiento.
- Chicas: casi todas ≤ 1 día de Juan; **US3** (~2 días de Juan) se divide en el refinamiento (crear, lote diario, pausar).
- Testeables: cada una tiene un resultado visible; los criterios van en [Gherkin](05-criterios-gherkin.md).

## Decisión

Juan, 10 dic 2026: aprobadas las 10 historias.

Juan, 15 dic 2026 (refinamiento): suma la US11, idea suya ("una campaña adaptada al límite gratis, viendo cuánto me queda"). En el refinamiento la US3 se divide en US3a (crear y borrador), US3b (prender y lote diario) y US3c (pausar, reanudar y terminar).

Juan, 16 dic 2026: la US11 se reescribe. Cuenta **mails** (primer mail + recordatorios), no personas, y el cupo sale directo de Resend (`GET /usage`), no de contar nuestros envíos. Sin reserva para otros mails: Resend se usa solo para la lista vieja.

Juan, 16 dic 2026 (M8): la US5 deja de ser un tope de valor (Dani ya elige el beneficio, el tope lo frenaría a él mismo) y pasa a ser un **descanso entre beneficios por persona**: quien usó un código no recibe otro hasta que pase el tiempo que fija Dani (6 meses por defecto; P8). Ya no frena el primer uso.

## Evidencia

US11: respuesta de `GET https://api.resend.com/usage` (16 dic 2026): `emails.monthly` 350 de 3.000, `resets_at` 23 dic · `emails.daily` 0 de 100, se renueva 23:59 UTC (21 h de Argentina) · `received` 0. Ver [Gherkin](05-criterios-gherkin.md#us11--cupo-a-la-vista).

## Preguntas abiertas
