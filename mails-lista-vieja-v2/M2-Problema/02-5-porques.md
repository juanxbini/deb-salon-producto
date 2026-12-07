---
concepto: porques
modulo: M2
estado: borrador
resumen: "En curso. 1: solo Juan puede cambiar los mails (hecho). 2: que suene a él y llegue a un tipo de cliente para que venga más gente. 3: agendas flojas y menos clientes. 4: con el cambio de sistema se perdió el contacto con parte de la gente."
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
| 2b | ídem | Que vuelva un tipo de cliente en particular en cada campaña | Hipótesis, con apoyo: el pedido de filtrar por género |
| 2c | ídem | Que venga más gente | Hipótesis (lo supone Juan) |

| 3a | ¿Por qué necesita que venga más gente? | Algunos profesionales tienen la agenda floja | Hipótesis **verificable con datos** (ocupación por profesional) |
| 3b | ídem | Bajaron los clientes respecto de antes | Hipótesis **verificable con datos** (clientes activos por mes) |
| 4 | ¿Por qué bajaron los clientes y hay agendas flojas? | Con el cambio del sistema anterior a este se perdió el contacto con parte de la gente | Hecho en parte: existe un grupo grande que solo está en el sistema viejo (3.764 personas, 2.610 con mail; filtro del 17 oct 2026). Que esa sea la causa de la baja es hipótesis |

Lectura del porqué 2: 2a y 2b son **medios** (cómo quiere que salga la campaña); 2c es el **fin** común a los dos. La cadena sigue por el fin.

## Decisión

## Evidencia

## Preguntas abiertas

- 3a y 3b se pueden medir con SQL de solo lectura que corre Juan: ocupación por profesional y clientes distintos por mes. Se arma al llegar al problema raíz, antes de darlo por bueno.
