---
concepto: piezas
modulo: M5
estado: ok
resumen: "28 piezas: las 21 de la spec de tandas (como dato, sin su MoSCoW) + 6 de la estrategia v2 (descanso entre beneficios, costo previo, no repetir, comparar, se pagó sola, textos por tono) + secuencia personalizada (idea de Juan)."
actualizado: 2026-12-16
---

# Piezas candidatas

> **Qué es:** Todo lo que podría tener: spec, maqueta, ideas.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Objetivo (O)](../M4-Estrategia/06-objetivo.md) · [Key Results (KR)](../M4-Estrategia/07-key-results.md) · [KPI / guardias](../M4-Estrategia/08-kpi-guardias.md)
> **Alimenta:** [MoSCoW / RICE](02-moscow.md)

## Desarrollo

Todo lo que la sección podría tener, sin juzgarlo todavía. Las piezas de la v1 entran como **dato** (existen en la spec y la maqueta); su MoSCoW no se trae, porque fue una decisión contra otro OKR.

### De la spec de tandas (21, sin prioridad)

| # | Pieza |
|---|---|
| 1 | La campaña: nombre, estados (borrador, activa, pausada, terminada) y lote diario |
| 2 | Elegir el grupo por género, con un máximo |
| 3 | Asignar género a los "sin definir" (una vez por nombre) |
| 4 | Beneficio por campaña, elegido de Beneficios |
| 5 | Textos editables del primer mail, con datos automáticos y validación |
| 6 | Vista previa y mail de prueba |
| 7 | Embudo: recibieron → abrieron → tocaron → reservaron → vinieron |
| 8 | Una persona en una sola campaña activa |
| 9 | Editar los otros 3 mails (recordatorio, tocó y no reservó, último día) |
| 10 | "Lo que dejó": cobrado, costo del beneficio y retorno |
| 11 | Descanso de 30 días entre campañas para la misma persona |
| 12 | Proyección contra el cupo de Resend al prender |
| 13 | Lo enviado hasta hoy como "Tanda 1" (línea base) |
| 14 | Pausa automática si suben rebotes o quejas |
| 15 | Resultados por grupo |
| 16 | Ventana "A quiénes les llega", con sacar personas |
| 17 | Dos asuntos (prueba A/B) |
| 18 | Resto de la ventana: reservas por día, con quién, "Para seguir" (campaña nueva desde los resultados), pestaña Personas |
| 19 | El 2.º rebote por casilla llena cuenta como permanente |
| 20 | Otros filtros: interés, zona, beneficio ya recibido, última visita |
| 21 | Incluir a los que ya son clientes |

### De la estrategia de la v2 (6)

| # | Pieza | De dónde sale |
|---|---|---|
| 22 | Descanso entre beneficios por persona: quien usó un código no recibe otro hasta pasado el tiempo que fija Dani (antes: tope de valor por campaña; cambiado el 16 dic) | Pilar 3, boundary 6, guardia de beneficios |
| 23 | Costo visible antes de mandar (cupo de Resend + beneficio posible) | Pilar 3. Se superpone con la #12: se decide en el MoSCoW si se fusionan |
| 24 | Grupo "no le llegó ninguna campaña" como criterio del grupo | Pilar 2 ("no repetir"); distinta del descanso de 30 días (#11) |
| 25 | Comparar con la campaña anterior y con la referencia de hoy (0,4 %; antes "la vara de 1 de cada 100") | Criterio de éxito, métrica de resultado |
| 26 | "Se pagó sola": turnos que dejó y plata, en palabras para Dani | Criterio de éxito; se superpone con la #10 |
| 27 | Textos armados por tono para elegir | **Condicional:** solo si el veredicto del concierge da "ajustar" |

### Idea de Juan (10 dic 2026)

| # | Pieza | De dónde sale |
|---|---|---|
| 28 | **Secuencia personalizada:** Dani elige entre la secuencia **estándar** (la de hoy, por defecto) y una **personalizada**, en la que decide, según cómo respondió cada uno al primer mail (no abrió · abrió y no tocó · tocó y no reservó), a quién le llega cada mail siguiente, con qué texto y cuándo, o apaga una rama | JTBD y criterio de éxito ("texto, beneficio **y secuencia**"), pilar 2, KR1 |

La #28 es **dentro de la misma campaña** (mails 2 a 4); la "Para seguir" de la #18 arma una campaña nueva. La estándar existe siempre: lo que se decide en el MoSCoW es si la personalizada entra ahora o queda para más adelante. Choca con el [supuesto más riesgoso](../M3-Validacion/03-supuesto-riesgoso.md) (usabilidad): suma decisiones a una campaña que todavía no sabemos si Dani arma solo.

### Lo que no es pieza

- **Beneficio de un solo uso atado al turno** (pilar 3): ya está en producción (códigos de beneficio, C3). Es una dependencia cumplida.
- **Medir los pedidos de cambio a Juan** (KR2): es un registro manual de Juan, va al M7.

## Decisión

Juan, 10 dic 2026: entran las 28 piezas a la priorización. La #28 con la estándar como opción por defecto; si la personalizada va ahora o a futuro, lo decide el MoSCoW.

## Evidencia

Spec de tandas: `backend/docs/tandas-mails-spec.md` (secuencia fija en §1: recordatorio si no abrió ni tocó, tocó y no reservó a los 2 días, último día si abrió o tocó; máximo 3 mails por persona) · maqueta: https://claude.ai/artifact/78JEx2L7uc3tyC9M3wN4BH.

## Preguntas abiertas

- ¿Se fusionan #12 y #23, y #10 y #26? (se decide en el MoSCoW, con el esfuerzo a la vista)
- #28: ¿la personalizada incluye un beneficio distinto por rama, o solo texto y momento? (Juan)
