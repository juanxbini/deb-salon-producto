---
concepto: porques
modulo: M2
estado: ok
resumen: "Llegan a: el sistema trata a la lista como un solo grupo con un solo mensaje, beneficio y secuencia, y Dani no puede ver ni armar grupos sin Juan. Candidato a raíz."
actualizado: 2026-12-07
---

# 5 porqués

> **Qué es:** Preguntar por qué hasta llegar a la causa raíz.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [Pedido = solución](01-pedido-solucion.md)
> **Alimenta:** [Problema raíz](03-problema-raiz.md)

## Desarrollo

> **Síntoma:** Dani le escribe a Juan para que personalice los mails según lo que él quiere.

| # | Por qué | Respuesta | Tipo |
|---|---|---|---|
| 1 | ¿Por qué Dani le escribe a Juan? | Porque Juan es el único que puede cambiar los mails: el sistema no le deja hacerlo a Dani | Hecho |
| 1b | — | Si pudiera, lo haría él | Hipótesis (lo deduce Juan) |
| 2a | ¿Por qué quiere personalizarlos? | Que el mail suene más a él | Hipótesis, con apoyo: los pedidos de cambio de texto |
| 2b | ídem | Captar clientes del sistema anterior con un beneficio adecuado para cada grupo, según los filtros que ya existen | Hipótesis, con apoyo: el pedido de filtrar por género con otro beneficio |
| 3 | ¿Por qué quiere un mail que suene a él y un beneficio por grupo, y no uno igual para todos? | Porque un mismo beneficio no le sirve a todos: lo que atrae a un grupo no atrae a otro | Hipótesis, con apoyo: el pedido de "otro beneficio" para un grupo por género |
| 4a | ¿Por qué hoy Dani no puede darle a cada grupo su beneficio? | Los filtros que existen no alcanzan para armar los grupos que él piensa (por ejemplo, el género no está cargado) | Hecho en parte: no hay dato de género en los clientes (dato de la v1). Qué otros grupos piensa Dani: hipótesis |
| 4b | ídem | Dani no sabe qué grupos hay ni cuánta gente tiene cada uno, así que no puede decidir a quién ofrecerle qué | Hipótesis (lo supone Juan) |
| 4c | ídem | La campaña se armó con un solo mail, un solo beneficio y una sola estrategia de envíos para todos (mail 1, mail 2 si pasa algo, mail 3 si pasa otra cosa, mail 4 de tiempo limitado…) | Hecho: así está cargada la campaña de la lista vieja |

**Candidato a problema raíz** (las tres respuestas del porqué 4 convergen): el sistema trata a toda la lista como un solo grupo, con un solo mensaje, un solo beneficio y una sola secuencia; y Dani no tiene cómo ver los grupos ni armar uno con su propio texto, beneficio y secuencia sin pasar por Juan.

**La cadena sigue por 2a y 2b** (Juan, 7 dic 2026): el porqué está en cómo quiere hablarle Dani a cada grupo de la lista vieja, no en "que venga más gente" en general.

### Rama explorada y dejada de lado: "que venga más gente"
Se recorrió primero y Juan volvió atrás. Queda como contexto, no como cadena:
- 2c: que venga más gente (hipótesis).
- 3a: algunos profesionales tienen la agenda floja (hipótesis verificable: ocupación por profesional).
- 3b: bajaron los clientes respecto de antes (hipótesis verificable: clientes distintos por mes).
- 4: con el cambio de sistema se perdió el contacto con parte de la gente. Hecho en parte: 3.764 personas solo están en el sistema viejo (2.610 con mail; filtro del 17 oct 2026).

## Decisión

Juan, 7 dic 2026: se cierra en el porqué 4 y el candidato pasa al [problema raíz](03-problema-raiz.md). Un quinto porqué ("¿por qué el sistema trata a todos igual?") lleva a la historia de cómo se construyó, que no se puede accionar.

## Evidencia

- Hechos: solo Juan puede cambiar los mails (1); no hay dato de género (4a); la campaña cargada tiene un solo mail, beneficio y secuencia (4c).
- El resto son hipótesis de Juan: las confirma la entrevista con Dani, sobre todo 1b (¿lo haría él?) y 4b (¿sabe qué grupos hay?).

## Preguntas abiertas

- 3a y 3b (rama dejada de lado) se pueden medir con SQL de solo lectura que corre Juan, si hiciera falta.
