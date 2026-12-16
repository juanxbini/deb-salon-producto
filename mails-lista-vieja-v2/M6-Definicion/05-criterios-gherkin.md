---
concepto: gherkin
modulo: M6
estado: ok
resumen: "Dado/Cuando/Entonces de US1–US10, cada una con su caso borde (grupo vacío, sin nombre, prueba que no cuenta, embudo vacío, 'todavía no trajo a nadie'). Decididos: pausar frena todo (también recordatorios) · descanso entre beneficios por persona (por defecto 6 meses; reemplaza al tope de valor, 16 dic)."
actualizado: 2026-12-16
---

# Criterios Gherkin

> **Qué es:** Dado / Cuando / Entonces, con casos borde.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [Alcance](02-alcance.md) · [Fuera de alcance](03-fuera-de-alcance.md)
> **Alimenta:** [Requisitos no funcionales](06-requisitos-no-funcionales.md) · [Blueprint](07-blueprint.md)

## Desarrollo

### US1 · Grupo por género
- **Dado** que entran 350 mujeres y puse un máximo de 200, **cuando** guardo, **entonces** la campaña toma 200 **y** veo "350 entran · 200 van · N sin género quedan afuera".
- *Borde:* **dado** un grupo en el que no entra nadie, **cuando** quiero seguir, **entonces** no puedo avanzar **y** veo por qué.

### US11 · Cupo a la vista
- **Dado** que Resend dice 350 de 3.000 usados y se renueva el 23, **cuando** elijo un grupo de 800 con 1 recordatorio, **entonces** veo "te quedan 2.650 hasta el 23 · esta campaña usa hasta 1.600 · el primer mail tarda ~9 días" **y** puedo achicar el grupo.
- *Borde:* **dado** que la campaña usa más de lo que queda, **entonces** veo cuántos mails pasan al ciclo que arranca el 23 **y** puedo armarla igual o achicarla.
- *Borde:* **dado** que Resend no responde, **entonces** veo "no pude consultar el cupo" **y** puedo armarla igual (el tope de envíos ya construido sigue cuidando el límite).
- *Cálculo:* te quedan = `monthly.limit − monthly.used` · se renueva = `monthly.resets_at` · días = mails del primer envío ÷ 90 (el día de Resend va de 21 h a 21 h de Argentina).

### US2 · Sin definir
- **Dado** 40 contactos llamados "Andrea" sin género, **cuando** marco "Andrea" como mujer, **entonces** los 40 pasan a mujer **y** "Andrea" sale de la lista.
- *Borde:* **dado** un nombre ya marcado, **cuando** lo cambio, **entonces** cambia en todos los que lo comparten.

### US3 · La campaña
- **Dado** una campaña completa en borrador, **cuando** la prendo, **entonces** pasa a "activa" **y** cada día sale un lote, sin pasar el cupo diario.
- *Borde:* **dado** una campaña sin grupo, beneficio o texto, **cuando** la quiero prender, **entonces** no puedo **y** veo qué falta.
- *Borde:* **dado** una campaña activa, **cuando** la pauso, **entonces** no sale ningún mail más (tampoco recordatorios) hasta que la reanude.

### US4 · Beneficio
- **Dado** mis beneficios cargados, **cuando** elijo uno, **entonces** queda atado a la campaña **y** cada persona recibe un código de un solo uso.
- *Borde:* **dado** que alguien del grupo ya recibió ese mismo beneficio, **entonces** me avisa cuántos son.

### US5 · Descanso entre beneficios (por persona)
- **Dado** que fijé 6 meses entre beneficios y alguien del grupo usó un código hace 2 meses, **cuando** elijo el grupo, **entonces** esa persona queda afuera **y** veo cuántos quedaron afuera por eso.
- *Borde:* **dado** que no cambié el tiempo, **entonces** vale el de por defecto (6 meses) y la campaña se puede prender igual.
- *Borde:* **dado** que alguien recibió un código y no lo usó, **entonces** no queda afuera (cuenta solo el beneficio usado).

### US6 · Primer mail
- **Dado** que escribo asunto, título, texto y botón, **cuando** guardo, **entonces** el nombre y el beneficio se completan solos en cada mail.
- *Borde:* **dado** un contacto sin nombre, **entonces** el saludo sale genérico (nunca "Hola undefined").
- *Borde:* **dado** un campo vacío o un texto sin `{beneficio}`, **entonces** no se guarda **y** marca el campo.

### US7 · Vista previa y prueba
- **Dado** el mail armado, **cuando** toco "Mandarme una prueba", **entonces** me llega con datos de ejemplo y "PRUEBA" en el asunto.
- *Borde:* la prueba no cuenta en el embudo, no gasta un código de beneficio ni el cupo de la campaña.

### US8 · Una a la vez
- **Dado** que alguien está en la campaña A activa, **cuando** armo la B con un grupo que lo incluye, **entonces** la B lo deja afuera **y** veo cuántos quedaron afuera por eso.
- *Borde:* **cuando** la A termina, esa persona vuelve a estar disponible.

### US9 · Embudo
- **Dado** una campaña activa, **cuando** la abro, **entonces** veo recibieron → abrieron → tocaron → reservaron → vinieron, con números y porcentajes.
- *Borde:* **dado** que todavía no salió ningún mail, **entonces** veo "todavía no salió ningún mail", no un embudo en cero.

### US10 · Lo que dejó
- **Dado** que 2 personas vinieron y se cobraron sus turnos, **cuando** abro el resultado, **entonces** veo turnos, lo cobrado, lo que costó el beneficio y "se pagó sola: sí".
- *Borde:* **dado** una campaña activa en la que todavía no volvió nadie, **entonces** veo "todavía no trajo a nadie", no "no se pagó"; el veredicto aparece cuando la campaña termina.
- *Borde:* **dado** que alguien que recibió la campaña sacó un turno sin el código dentro de la ventana (campaña activa + 15 días), **entonces** lo veo como "volvió por su cuenta", separado de "volvió con el código" (Q2, 15 dic).

## Decisión

Juan, 10 dic 2026: aprobados, con dos decisiones de negocio:
1. **Pausar frena todo**, también los recordatorios de quienes ya recibieron el primer mail.
2. ~~**El tope es por persona** (por ejemplo, "hasta 20 %"); sin tope cargado, ninguna campaña se prende.~~ **Reemplazado el 16 dic (M8):** Dani elige el beneficio, así que un tope de valor lo frenaría a él mismo. Pasa a ser un **descanso entre beneficios por persona**: quien usó un código no recibe otro hasta que pase el tiempo que fija Dani (por defecto 6 meses; P8).

## Evidencia

## Preguntas abiertas

- P8: cada cuánto puede un cliente recibir otro beneficio (Dani, en la reunión del M8; por defecto 6 meses).
