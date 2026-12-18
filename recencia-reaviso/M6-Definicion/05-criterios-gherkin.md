---
concepto: gherkin
modulo: M6
estado: ok
resumen: "Criterios de US1 a US5 con casos borde: volvió por otro servicio, reservó y canceló, varios servicios, plazo menor al mínimo, tope lleno, mes sin recordatorios"
actualizado: 2026-12-18
---

# Criterios Gherkin

> **Qué es:** Dado / Cuando / Entonces, con casos borde.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Alcance](02-alcance.md) · [Fuera de alcance](03-fuera-de-alcance.md)
> **Alimenta:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)

## Desarrollo

### US1 · El recordatorio sale solo

- **Sale.** Dado un cliente que recibió el aviso, no volvió y no tiene turno / Cuando se cumple el plazo desde ese aviso / Entonces recibe un recordatorio con el mismo texto del aviso.
- **Una sola vez.** Dado un cliente que ya recibió el recordatorio / Cuando vuelve a pasar el plazo / Entonces no recibe otro, **aunque tenga varios servicios**.
- **Volvió por otro servicio.** Dado un cliente avisado por el corte que después vino por color / Cuando se cumple el plazo / Entonces no recibe el recordatorio del corte, porque volvió.
- **Reservó y canceló.** Dado un cliente que reservó después del aviso, canceló y no tiene otro turno / Cuando se cumple el plazo / Entonces recibe el recordatorio, si no le escribimos hace poco por esa cancelación.
- **Le toca un aviso nuevo.** Dado un cliente al que le toca el recordatorio de un servicio y el primer aviso de otro / Cuando corre la campaña / Entonces recibe solo el primer aviso.
- **Excluidos.** Dado un cliente con baja, sin permiso, con turno reservado, con problemas de envío o con otra exclusión de hoy / Cuando se cumple el plazo / Entonces no recibe nada.
- **Vuelve y empieza de cero.** Dado un cliente que recibió el recordatorio y volvió / Cuando le toca otra vez / Entonces recibe un primer aviso.

### US2 · Elijo cuándo

- **Apagado al salir.** Dado que la mejora recién se instaló / Cuando Dani abre la configuración / Entonces el recordatorio está apagado y propone 60 días.
- **Prender.** Dado el recordatorio apagado / Cuando lo prende y guarda / Entonces sale desde el próximo envío diario.
- **Plazo muy corto.** Dado que «Días mínimos entre dos mensajes» está en 30 / Cuando pone 20 días / Entonces no guarda y le explica que el mínimo es 30.
- **Apagar.** Dado el recordatorio prendido / Cuando lo apaga / Entonces no salen más y los primeros avisos siguen igual.
- **Falla al guardar.** Dado un problema de conexión / Cuando guarda / Entonces ve el error y no pierde lo que escribió.

### US3 · De a poco

- **Primero los avisos.** Dado un día con avisos y recordatorios para mandar / Cuando se llega al máximo diario / Entonces salieron primero los avisos y los recordatorios usaron los lugares que quedaban.
- **Siguen al otro día.** Dado recordatorios que no entraron / Cuando llega el día siguiente / Entonces siguen en la lista de espera.
- **Antes de prenderlo.** Dado el recordatorio apagado / Cuando Dani lo va a prender / Entonces ve a cuántos clientes les tocaría ahora.

### US4 · Entiendo quién recibe

- **Tipo de mensaje.** Dada la lista de quién recibe / Cuando Dani la mira / Entonces cada cliente dice «Aviso» o «Recordatorio».
- **Todavía no le toca.** Dado un cliente avisado hace menos del plazo / Cuando busca por qué no recibe / Entonces ve «Ya recibió el aviso. Si no vuelve, el recordatorio sale el …» con la fecha.
- **Ya recibió los dos.** Dado un cliente con aviso y recordatorio / Cuando busca por qué no recibe / Entonces ve «Ya recibió el aviso y el recordatorio».
- **El ajuste confuso.** Dada la configuración / Cuando lee «Días mínimos entre dos mensajes a la misma persona» / Entonces la ayuda aclara que es una pausa mínima y que no hace que el aviso se repita.

### US5 · Veo qué trajo cada uno

- **Separados.** Dado un mes con los dos mensajes / Cuando abre Resultados / Entonces ve enviados, reservas a 14 días y bajas de cada uno.
- **Recuperados.** Dado un cliente que reservó dentro de los 14 días del recordatorio / Cuando mira el mes / Entonces suma uno en «Clientes recuperados», **una sola vez** y no también en el primer aviso.
- **Mes vacío.** Dado un mes sin recordatorios / Cuando lo mira / Entonces dice «Todavía no salió ningún recordatorio», no 0 %.
- **Reservó y canceló.** Dado un recuperado que canceló el turno / Cuando mira el mes / Entonces no cuenta.

## Decisión

Aprobado por Juan el 18 dic 2026, para el recordatorio. El mensaje de regreso tiene su [definición aparte](regreso/definicion.md).

## Evidencia

- `ElegibilidadRecenciaService.ts`: exclusiones, pausa mínima, tope y orden. El orden de hoy ya manda primero a los que vencieron hace menos.
- La conversión actual ya atribuye cada turno a un solo envío y descarta los cancelados.

## Preguntas abiertas

- Ninguna.
