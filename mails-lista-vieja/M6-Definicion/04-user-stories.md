---
concepto: stories
modulo: M6
estado: ok
resumen: US1 a US8, con el formato Como Dani, quiero…, para…
actualizado: 2026-12-07
---

# User stories

> **Qué es:** Como [rol], quiero [acción], para [beneficio]. INVEST.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Alcance](02-alcance.md) · [Fuera de alcance](03-fuera-de-alcance.md)
> **Alimenta:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)

## Desarrollo

**US1 · Armar y manejar una tanda**
> Como Dani, quiero armar una tanda con nombre y prenderla, pausarla o terminarla, para probar una idea de campaña cuando se me ocurre.

- **Dado** que completé nombre, personas, beneficio y textos sin errores, **cuando** toco "Prender la tanda", **entonces** pasa a *activa* **y** el primer mail sale en el próximo lote, dentro del cupo.
- **Dado** que falta el nombre, o hay 0 personas, o un mail tiene errores, **cuando** llego a "Revisar", **entonces** "Prender la tanda" está deshabilitado **y** se lista lo que falta.
- **Dado** una tanda *activa*, **cuando** la pauso, **entonces** no sale ningún mail de esa tanda desde el próximo lote **y** los links ya mandados siguen valiendo hasta su vencimiento.
- **Dado** una tanda *borrador*, **cuando** salgo sin prenderla, **entonces** queda guardada y la puedo retomar.
- **Dado** una tanda en la que ya no queda nada por mandar y ya vencieron todas sus ofertas, **cuando** corre el lote, **entonces** pasa sola a *terminada*.

**US2 · Elegir a quiénes por género**
> Como Dani, quiero elegir hombres o mujeres de la lista vieja, con un máximo, para mandarle a cada grupo algo que le interese.

- **Dado** que elijo "Mujeres" y un máximo de 200, **cuando** se arma la lista, **entonces** entran hasta 200 mujeres que pueden recibir **y** veo cuántas son.
- Nunca entran:
  - las bajas,
  - los rebotes permanentes,
  - las quejas,
  - los mails dudosos o suprimidos,
  - quien tiene un turno futuro,
  - quien hoy es cliente, cruzado en cada lote.
- **Dado** un contacto con género "sin definir", **cuando** elijo hombres o mujeres, **entonces** no entra.
- **Estado vacío:** **dado** que nadie cumple el filtro, **cuando** se arma la lista, **entonces** veo "No hay personas para este grupo" **y** "Siguiente" está deshabilitado.

**US3 · Completar el género de los "sin definir"**
> Como Dani, quiero asignarles género a los que el sistema no pudo deducir, para no dejarlos afuera de las tandas.

- **Dado** 12 contactos "Ariel" sin definir, **cuando** asigno "Hombre" por nombre, **entonces** los 12 quedan como hombre **y** puedo deshacerlo.
- **Dado** un contacto al que le puse el género a mano, **cuando** se vuelve a deducir por nombre, **entonces** no se pisa.
- Asignar por nombre solo toca a los que estaban sin definir.

**US4 · Un beneficio por tanda**
> Como Dani, quiero elegir el beneficio de cada tanda, para probar qué regalo hace volver a cada grupo.

- **Dado** los beneficios de la pantalla Beneficios, **cuando** elijo uno, **entonces** solo puedo elegir los que tienen al menos un profesional activo.
- **Dado** una tanda prendida, **cuando** después se cambia o desactiva ese beneficio en Beneficios, **entonces** los mails y los links de la tanda siguen prometiendo el beneficio con el que se prendió.
- **Estado vacío:** si no hay ningún beneficio que se pueda usar, se ve un link a Beneficios.

**US5 · Redactar el primer mail**
> Como Dani, quiero escribir el asunto, el título, el texto y el botón del primer mail, para decir lo que busco en ese momento.

- Valen las reglas de los datos automáticos de la spec §3: el primer mail tiene que incluir `{nombre}` y `{beneficio}`.
- **Dado** que falta un dato obligatorio, o hay un dato que no existe, o una llave sin cerrar, **cuando** escribo, **entonces** se marca en el momento **y** no puedo pasar a "Revisar".
- **Dado** un texto con HTML o un link escrito a mano, **cuando** se arma el mail, **entonces** sale como texto: se escapa.
- **Dado** que alguien manda los textos salteando la pantalla, **cuando** el backend los guarda, **entonces** repite la validación **y** responde 400 si fallan.
- Los otros 3 mails (recordatorio, tocó y no reservó, último día) salen con los textos de hoy, usando el beneficio de la tanda.

**US6 · Ver y probar el mail antes de prender**
> Como Dani, quiero ver cómo le llega el mail a una persona y mandarme uno de prueba, para no equivocarme frente a cientos.

- **Dado** los textos, **cuando** miro la vista previa, **entonces** veo el mail con datos de ejemplo.
- **Dado** que toco "Mandarme uno de prueba", **cuando** hay cupo, **entonces** me llega al mail de mi usuario **y** cuenta en el cupo del día.
- **Error:** **dado** que no hay cupo hoy, **cuando** pido el de prueba, **entonces** veo "Hoy no queda cupo: sale mañana" **y** no se llama a Resend.

**US7 · Ver qué pasó con la tanda**
> Como Dani, quiero ver el embudo de cada tanda, para saber si mi idea funcionó.

- **Dado** una tanda prendida, **cuando** la abro, **entonces** veo recibieron → abrieron → tocaron → reservaron → vinieron, con cantidades y %.
- "Vinieron" es un turno completado reservado con el link o el cupón de esa tanda.
- Las aperturas llevan la aclaración "orientativo".
- **Dado** que vinieron menos de 5 personas, **cuando** miro el resultado, **entonces** veo un aviso de que el número es chico para sacar conclusiones.
- **Estado vacío:** "Todavía no salió ningún mail de esta tanda".
- **Carga:** esqueleto mientras se calcula.

**US8 · Una tanda a la vez por persona**
> Como Dani, quiero que nadie reciba mails de dos tandas al mismo tiempo, para no cansar a la gente.

- **Dado** un contacto en una tanda *activa* o *pausada*, **cuando** armo otra tanda, **entonces** no entra **y** veo cuántos quedan afuera por eso.
- **Dado** que esa tanda termina, **cuando** armo una nueva, **entonces** el contacto puede volver a entrar.

## Decisión

Aprobado por Juan el 6 dic 2026 (etapa 6, PRD). En el refinamiento, la US1 se dividió en US1a, US1b y US1c ([backlog](../M5-Priorizacion/05-backlog.md)).

## Evidencia

Origen: `backend/docs/tandas-mails-prd.md` §B.

## Preguntas abiertas
