---
concepto: exito
modulo: M2
estado: ok
resumen: "Autonomía: pedidos de cambio a Juan de > 3 por mes → 0. Grupos: ≥ 2 campañas con grupo y beneficio propios en 2 meses. Resultado de cada campaña: métrica que mira Dani (referencia 0,4 %); el 1 % dejó de ser meta el 16 dic porque depende de la campaña que arme. Se le muestra como turnos que deja y si se paga sola."
actualizado: 2026-12-16
---

# Criterio de éxito

> **Qué es:** Cómo mide el usuario que se resolvió, en números. Semilla de la North Star.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [Problema raíz](03-problema-raiz.md)
> **Alimenta:** [Alternativas](06-alternativas.md) · [Propuesta de valor](07-propuesta-valor.md)

## Desarrollo

| Qué se resolvió | Cómo se ve | Número |
|---|---|---|
| **Autonomía** (parte 2 del [problema raíz](03-problema-raiz.md)) | Dani cambia texto, beneficio y secuencia sin pedírselo a Juan | Pedidos de cambio de Dani a Juan: de **más de 3 por mes** (P7) a **0** |
| **Grupos** (parte 1) | Dani arma campañas para grupos distintos, cada uno con su beneficio | Campañas con grupo y beneficio propios en los primeros 2 meses: **≥ 2** |
| **Síntoma** | Sale una campaña sin pasar por Juan | Igual que el [outcome](../M3-Validacion/01-outcome.md): campañas por mes que lanza solo |
| **Resultado, para Dani** (P10) | La campaña "funcionó" | **1 de cada 100** destinatarios vuelve (con 500 mails, 5 personas). Por debajo de 0,5 % (lo de hoy) se revisa grupo, tono o beneficio; cada campaña se compara con la anterior |

**Cómo se llegó al 1 %:** la primera tanda a la lista vieja (17–29 nov) dio 2 de 497 que volvieron (0,4 %), 1 con el cupón (0,2 %), y 10 tocaron el link (2 %). Dani dijo 10 %; Juan lo bajó primero a 5 % y después a **1 %**, para que la vara salga de lo medido y no de lo deseado: 2,5 veces lo de hoy, alcanzable si grupos y tono hacen su parte (la v1 había aprobado el mismo número como KR).

**Cómo se le cuenta a Dani:** no como porcentaje sino como resultado: cuántos turnos dejó la campaña y si **se pagó sola**. Mandar cuesta $ 0 dentro del cupo gratis de Resend y el beneficio solo lo usa quien viene, así que cada persona que vuelve deja plata. Con 500 mails, 5 turnos que no iban a existir.

### Por qué no prometer más que 1 %

1. **La vara sale de lo medido, no de lo deseado.** El único dato real es una tanda: 0,4 %. Prometer 5 % o 10 % es apostar a algo que nunca pasó.
2. **Una expectativa alta mata al producto aunque funcione.** Si Dani espera 10 % y una campaña trae 5 turnos (1 %), la va a leer como un fracaso y va a dejar de lanzarlas. Eso es el riesgo R1, la negación del [outcome](../M3-Validacion/01-outcome.md): el producto fracasa por la vara, no por los mails.
3. **Todavía no sabemos cuánto mueven los grupos y el tono.** La primera tanda fue sin grupos ni tono propio. Es la hipótesis del M3: se mide antes de prometer.
4. **Una parte del problema no la resuelve este producto.** De los 10 que tocaron el link, 8 no reservaron: el cuello está en la reserva desde el mail (F1–F4, guardado para después). Mientras eso siga igual, prometer mucho sería prometer algo que no depende de la campaña.
5. **La lista vieja es gente que dejó de venir.** Volver a traerla es lo más difícil de una campaña: un porcentaje bajo es lo esperable, no una falla.
6. **Es mejor superar que defraudar.** Si una campaña da 2 %, es el doble de lo acordado: genera confianza y la siguiente sale sola. La vara se sube después, con datos: cada campaña se compara con la anterior.

**En palabras para Dani (M8):** "La primera tanda trajo 2 personas de 500. Nos ponemos como meta que de cada 100 mails vuelva 1: con 500 son 5 turnos que no iban a existir, y mandar no cuesta nada. Si lo pasamos, subimos la meta con lo que vayamos viendo." El criterio de éxito **del producto** sigue siendo la autonomía; el 10 % es el resultado de cada campaña, el que Dani mira para decidir la siguiente.

Diferencia con el outcome: el criterio de éxito mira el problema ("¿dejó de pasar lo que dolía?"); el outcome, el cambio de comportamiento. Acá coinciden en el síntoma.

## Decisión

Aprobado por Juan el 7 dic 2026, en borrador: los números son provisorios hasta la entrevista.

Actualizado el 7 dic 2026 con la entrevista (respondida por Juan): línea de base > 3 pedidos por mes y vara de Dani 10 %. Juan, 7 dic 2026: la vara de resultado por campaña es **1 de cada 100 que vuelve** (antes 10 y 5), con la lectura de "se paga sola" para hablarlo con Dani. Aprobado; se acuerda con Dani en el M8. **16 dic 2026 (M8):** cuántos vuelven depende de la campaña que arma Dani, no de la sección: el 1 % deja de ser meta y pasa a ser una métrica que mira Dani en cada campaña, con el 0,4 % como referencia.

## Evidencia

- Observado por Juan: más de 3 pedidos de cambio en el mes (P7); "cada 100 que sean 10 es éxito" (P10). [Síntesis](entrevistas/sintesis.md).
- Medido (v1): 497 recibieron, 10 tocaron, 2 volvieron, 1 con cupón.

## Preguntas abiertas

- ¿"10 de cada 100" es que vuelvan, que toquen o que abran? Se asume "que vuelvan"; lo confirma Dani.
- ~~Acordar el 1 % con Dani~~ → 16 dic: no se acuerda una meta; se trata en la negociación del M8 como expectativa (R6).
- ¿Qué tiene que cambiar para pasar de 0,4 % a 1 %? Grupos y tono (este producto) y la reserva desde el mail (de 10 que tocaron, reservó 1) → hipótesis de valor (M3). La reserva quedó como producto aparte, problema a futuro: [Reserva desde el mail](../../reserva-desde-mail/README.md) (rama `reserva-desde-mail`).
- La meta de campañas por mes sigue sin número (P7 contó pedidos, no campañas).
