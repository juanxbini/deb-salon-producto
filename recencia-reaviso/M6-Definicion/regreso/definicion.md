---
estado: ok
resumen: "Mensaje de regreso con beneficio: sale una vez, si el recordatorio no alcanzó"
actualizado: 2026-12-18
---

# Mensaje de regreso · definición

> **Qué es:** El tercer y último mensaje, para quien recibió el aviso y el recordatorio y no volvió.
> **Viene de:** [Roadmap](../../M5-Priorizacion/04-roadmap.md) · [Definición del recordatorio](../02-alcance.md)

## Para qué

Recordar no alcanzó: hace falta **un motivo para volver**. Suma a la misma North Star, clientes recuperados por mes.

## Reglas propuestas

1. **Cuándo.** Sale si pasaron 30 días del recordatorio y la persona no volvió. El plazo lo elige Dani y se puede cambiar.
2. **Es el último.** Después no se le escribe más por esta campaña hasta que vuelva. Con este se completa el tope de 3.
3. **El beneficio es personal.** Se obtiene reservando desde el botón de su mensaje, dentro del plazo. Si reserva por otro lado, el salón se lo puede aplicar a mano.
4. **Sin regalar de más.** Si la persona usó un beneficio en los últimos 6 meses, no recibe este mensaje (propuesta).
5. **El beneficio lo maneja Dani.** Lo carga en Beneficios y **elige cuál usa cada campaña**; el mensaje toma de ahí el nombre y la fecha límite. Si no eligió ninguno, no sale y la pantalla lo avisa.
6. **Las mismas exclusiones de siempre:** baja, sin permiso, con turno, problemas de envío.

## Texto propuesto para WhatsApp

> Hola {{1}}, te extrañamos en DEB Salón. Reservá antes del {{2}} y tenés {{3}}. Elegí tu horario desde el botón 👇

- {{1}} nombre · {{2}} último día para reservar · {{3}} el beneficio.
- Pie: «Escribí BAJA para no recibir más mensajes». Botón: «Reservar turno».
- Ejemplo: «Hola Ana, te extrañamos en DEB Salón. Reservá antes del 15/02 y tenés 20 % en tu próximo servicio. Elegí tu horario desde el botón 👇»
- **Largo:** WhatsApp corta los mensajes de marketing a partir de unas 5 líneas («Leer más»). Este ocupa unas 4 y el beneficio queda antes del corte. El nombre del beneficio tiene que ser corto. Antes de prenderlo, se mira en un celular.

## Historias

- **R1.** Como Dani, quiero que quien no volvió con el recordatorio reciba un mensaje con un beneficio, para darle un motivo para volver.
- **R2.** Como Dani, quiero prender o apagar este mensaje y elegir a los cuántos días sale, para decidir yo cuánto se insiste.
- **R3.** Como clienta o cliente, quiero reservar desde el mensaje y ver el beneficio aplicado, para no tener que pedirlo.
- **R4.** Como Dani, quiero ver cuántos volvieron y cuántos beneficios se usaron, para saber si vale lo que regalo.
- **R5.** Como Dani, quiero elegir qué beneficio usa cada campaña, para ofrecer algo distinto a quien dejó de venir y a la lista vieja.

## Casos que hay que cubrir

- **Dado** alguien que recibió el recordatorio y no volvió / **Cuando** se cumple el plazo / **Entonces** recibe el mensaje con su beneficio.
- **Dado** alguien que volvió por cualquier servicio / **Cuando** se cumple el plazo / **Entonces** no lo recibe.
- **Dado** un beneficio vencido / **Cuando** toca el botón / **Entonces** puede reservar igual, sin el beneficio, y se le avisa antes de confirmar.
- **Dado** un beneficio ya usado / **Cuando** vuelve a tocar el botón / **Entonces** no se aplica otra vez.
- **Dado** un profesional que no participa / **Cuando** lo elige / **Entonces** ve que con esa persona no vale.
- **Dado** que reservó con el beneficio y canceló / **Cuando** reserva de nuevo dentro del plazo / **Entonces** lo conserva.
- **Dado** que la campaña de mails ya usa un beneficio / **Cuando** sale esta mejora / **Entonces** sigue usando el mismo, sin que Dani toque nada.
- **Dado** que Dani cambia el beneficio del regreso / **Cuando** sale el próximo mail a la lista vieja / **Entonces** ese mail no cambia.
- **Dado** que Dani apaga un beneficio que usa una campaña / **Cuando** confirma / **Entonces** la pantalla le avisa qué campaña se queda sin beneficio.
- **Dado** que Dani cambia el beneficio / **Cuando** reserva alguien que ya recibió el mensaje / **Entonces** vale el que le prometimos.

## Fuera de alcance

Regreso sin beneficio, distintos beneficios según la persona dentro de una misma campaña, y un cuarto mensaje.

## Preguntas abiertas

| Pregunta | Quién | ¿Frena? |
|---|---|---|
| ¿Qué beneficio usa este mensaje? Lo carga y lo elige Dani en la pantalla | Dani | Frena prenderlo |
| ¿A los cuántos días del recordatorio? (propuesta: 30) | Dani | Frena prenderlo |
| ¿Cada cuánto puede alguien usar otro beneficio? (propuesta: 6 meses) | Dani | No |
| ¿Aprueba Meta el texto? | Meta | Frena prenderlo |

## Decisión

Aprobada por Juan el 18 dic 2026: texto y reglas. El texto se acortó el mismo día por el corte de WhatsApp. Los plazos y el beneficio los define Dani.

## Evidencia

- Uno por campaña: decisión de Juan del 18 dic 2026. Hoy el sistema permite uno solo activo para todo.
- El beneficio con vigencia y los códigos personales con vencimiento: ya existen (migración 023). Hoy el beneficio se obtiene desde el link de un mail; desde WhatsApp hay que sumarlo.
- El plazo de 30 días es la pausa mínima actual entre dos mensajes. No hay datos que marquen un día mejor.
- El estilo del texto sigue el de las plantillas ya aprobadas.
