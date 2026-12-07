---
concepto: experimento
modulo: M3
estado: ok
resumen: "Concierge por el chat: en las próximas 2 campañas que pida, Dani completa grupo (con los números), beneficio y texto; Juan la manda como siempre y anota qué completó solo."
actualizado: 2026-12-07
---

# Experimento o datos

> **Qué es:** Lo más barato que responde: datos que ya existen, concierge, prototipo, MVP.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Umbral (antes de mirar)](04-umbral.md)
> **Alimenta:** [Veredicto](06-veredicto.md)

## Desarrollo

**Tipo:** concierge (M3): se hace a mano lo que después haría el sistema y se mira cómo se comporta Dani, sin construir nada. Prueba el [supuesto más riesgoso](03-supuesto-riesgoso.md) (si Dani **decide y escribe** la campaña), no si sabe usar una pantalla: por eso va por el chat de siempre, sin herramientas nuevas.

### Cómo se hace

La próxima vez que Dani pida una campaña, Juan le responde por el chat:

> Esta vez armala vos y yo la mando. Completá:
> **1. ¿A quién va?** Hombres, mujeres o todos. *(Hoy hay ___ hombres y ___ mujeres en la lista)*
> **2. ¿Qué beneficio?** El que tenés activo en Beneficios, o cargá otro.
> **3. El texto del mail:** escribilo como se lo dirías a ellos: saludo, qué les ofrecés y cierre.

**Reglas para Juan:**
- Los números del punto 1 salen de una consulta SQL de solo lectura antes de mandarlo (simula el "ves a cuántos les llega" de la sección).
- No ayuda más allá de contestar cómo funciona. Si Dani pide "escribilo vos", no lo escribe en ese momento: lo anota, es el dato.
- Después manda la campaña como siempre (la parte del sistema la sigue haciendo Juan: eso es el concierge).

### Registro (uno por campaña)

| | Campaña 1 | Campaña 2 |
|---|---|---|
| Fecha del pedido | | |
| Completó solo el grupo | | |
| Completó solo el beneficio | | |
| Completó solo el texto | | |
| Qué preguntó o pidió que hiciera Juan | | |
| Cuánto tardó en devolverlo | | |
| Cambios de Juan al texto (forma / reescritura) | | |
| Veredicto según el [umbral](04-umbral.md) | | |

## Decisión

Juan, 7 dic 2026: experimento concierge por el chat, en las próximas 2 campañas que pida Dani.

## Evidencia

## Preguntas abiertas

- Si Dani no pide campañas en las próximas semanas, ¿se le propone una Juan para no frenar el veredicto?
