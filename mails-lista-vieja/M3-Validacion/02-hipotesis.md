---
concepto: hipotesis
modulo: M3
estado: ok
resumen: La lista vieja vuelve si el mail le ofrece algo que le interesa.
actualizado: 2026-12-06
---

# Hipótesis de valor

> **Qué es:** Creemos que [segmento] tiene [problema]; si ofrecemos [solución], veremos [resultado].
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Outcome](01-outcome.md)
> **Alimenta:** [Umbral (antes de mirar)](04-umbral.md)

## Desarrollo

> *Creemos que las personas de la lista vieja quieren volver a DEB Salón. Si les mandamos un mail con un beneficio que les interese, al menos **[umbral]** % de los que lo reciben va a reservar y venir, porque ya conocen el salón y el beneficio baja la barrera de volver.*

**El supuesto más riesgoso:** que la tasa de respuesta sea tan baja que ningún filtro la cambie. Si responde el 0,2 %, segmentar por género no salva la campaña.

**Línea en la arena**, fijada **antes** de mirar los números. Juan fijó el 1 % para seguir el 6 dic. El 0,5 % para pivotar es una propuesta de Claude, a confirmar:

| Si de los que recibieron el primer mail… | Entonces |
|---|---|
| volvieron y pagaron un turno **≥ 1 %** | Seguimos. La segmentación tiene sentido: etapa 4 |
| entre 0,5 % y 1 % | Probamos el beneficio por género **a mano**, antes de construir (ver abajo) |
| **< 0,5 %** | Pivotar: otro canal (WhatsApp a los 1.151 que solo tienen celular), otro beneficio, o abandonar la lista |

Se mide sobre los que recibieron el primer mail, no sobre los 2.489 cargados. Referencia: con 1.000 recibidos, el 1 % son 10 personas que reservan y vienen.

## Decisión

La lista vieja vuelve si el mail le ofrece algo que le interesa.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-producto.md §Outcome y §3`.

## Preguntas abiertas
