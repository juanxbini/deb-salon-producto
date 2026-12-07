---
concepto: experimento
modulo: M3
estado: ok
resumen: "Datos del tramo 17–29 nov: 497 recibieron, 10 tocaron, 1 volvió con el cupón (0,2 %)."
actualizado: 2026-12-07
---

# Experimento o datos

> **Qué es:** Lo más barato que responde: datos que ya existen, concierge, prototipo, MVP.
> **Módulo:** M3 · Validación · ¿Es real? ¿Lo resolvemos?
> **Viene de:** [Umbral (antes de mirar)](04-umbral.md)
> **Alimenta:** [Veredicto](06-veredicto.md)

## Desarrollo

### Paso 1: mirar lo que ya pasó

Una sola consulta, de solo lectura, para el editor SQL de Railway. La corre Juan:

```sql
SELECT MIN(e.created_at)::date AS desde, MAX(e.created_at)::date AS hasta,
       COUNT(*) AS recibieron,
       COUNT(*) FILTER (WHERE e.abierto_at IS NOT NULL OR r.abierto_at IS NOT NULL OR u.abierto_at IS NOT NULL) AS abrieron,
       COUNT(*) FILTER (WHERE e.clics > 0 OR COALESCE(r.clics, 0) > 0 OR COALESCE(u.clics, 0) > 0) AS tocaron,
       COUNT(*) FILTER (WHERE x.reservo) AS reservaron,
       COUNT(*) FILTER (WHERE x.vino) AS vinieron,
       COUNT(*) FILTER (WHERE c.convertido_at IS NOT NULL) AS convertidos,
       COUNT(*) FILTER (WHERE c.baja_at IS NOT NULL) AS bajas,
       COUNT(*) FILTER (WHERE e.rebotado_at IS NOT NULL) AS rebotes,
       COUNT(*) FILTER (WHERE e.queja_at IS NOT NULL) AS quejas
FROM contactos_lista_vieja c
JOIN email_envios e ON e.id = c.envio_id
LEFT JOIN email_envios r ON r.id = c.recordatorio_envio_id
LEFT JOIN email_envios u ON u.id = c.ultimo_dia_envio_id
LEFT JOIN LATERAL (
  SELECT COUNT(*) > 0 AS reservo, COALESCE(BOOL_OR(t.estado = 'completado'), FALSE) AS vino
  FROM beneficio_codigos bc LEFT JOIN turnos t ON t.id = bc.turno_id
  WHERE bc.contacto_id = c.id AND bc.turno_id IS NOT NULL
) x ON TRUE;
```

Con eso se arma el embudo real: recibieron → abrieron → tocaron → reservaron → vinieron. Según el M7, el cuello de botella es la mayor caída relativa entre dos pasos, y cada caída tiene su causa:
- **Pocos abrieron:** asunto o remitente (entregabilidad).
- **Abrieron y no tocaron:** el beneficio no interesa. Acá el pedido de Dani tiene sentido.
- **Tocaron y no reservaron:** fricción en la reserva o falta de horarios.
- **Reservaron y no vinieron:** ausencias.

### Resultado del tramo enviado

| Recibieron | Abrieron | Tocaron | Reservaron | Vinieron | Volvieron en total | Bajas | Rebotes | Quejas |
|---|---|---|---|---|---|---|---|---|
| 497 (17 al 29 nov) | 0 ⚠ | 10 (2,0 %) | 1 | **1 (0,2 %)** | 2 (0,4 %) | 7 (1,4 %) | **38 (7,6 %)** | 0 |

"Volvieron en total" suma a quien volvió sin usar el cupón.

**Lectura**
- **Outcome: 0,2 %** con el cupón y 0,4 % contando a quien volvió por su cuenta. Las dos medidas quedan debajo de la línea de pivotar (0,5 %). Con el 1 % esperábamos unas 5 personas; volvieron 1 o 2. Con 497 envíos la muestra es chica, pero ya alcanza para decir que el resultado está lejos del 1 %.
- **"Abrieron = 0" es un problema de medición, no un dato:** 10 personas tocaron el botón, así que algunas abrieron. Las aperturas no se registran: o el seguimiento de aperturas está apagado en Resend, o el webhook no recibe `email.opened`. Sin aperturas no se puede separar "no lo abrió" (asunto o bandeja de spam) de "lo abrió y el beneficio no le interesó", que es justo lo que el pedido por género quiere atacar. Además, sin aperturas el recordatorio les llega a todos y el último día solo a los que tocaron.
- **Rebotes 7,6 %:** parecía una alerta de salud de la lista, pero al revisarlos el 6 dic solo 2,2 % son permanentes. Los demás son de casilla llena (ver más abajo).
- **La mayor caída medible: tocaron 10 → reservaron 1.** Nueve personas que se interesaron no reservaron. La métrica dice dónde se pierden, no por qué.
- **Ojo:** las ofertas de los últimos envíos vencen ~15 días después (hasta ~14 dic), así que puede aparecer alguna reserva más. No cambia el orden de magnitud.

**Veredicto (6 dic 2026): pivotar.** La versión fija de la campaña (un solo texto y un solo beneficio para todos) rindió 0,2 %. **Reencuadre, después de redefinir el outcome:** el pivote es darle a Dani la herramienta para probar otras versiones, con un MVP chico. Pero para probar hay que poder medir. Antes de construir hay tres pasos baratos, que son requisito:
1. ✔ **Medir bien** (hecho el 6 dic): el seguimiento de aperturas no estaba configurado. Se creó el subdominio `links.debsalon.com`, con un CNAME en DonWeb que apunta a `links2.resend-dns.com`. Ya está verificado y mide solo las aperturas: los clics los sigue contando el link propio. El webhook ya escuchaba `email.opened`. Las aperturas son orientativas, porque algunos programas abren las imágenes solos.
2. ✔ **Limpiar la lista** (revisado el 6 dic): de los 38 rebotes, **11 son permanentes (2,2 %)**: la casilla no existe. El sistema ya saca a esas personas de la lista y las suprime. Los otros 27 (5,4 %) son de **casilla llena**, un rebote transitorio: la persona sigue en la lista. No hay dominios muertos para sacar (casi todo es Gmail y Hotmail). La guardia del 4 % se cumple. A tener en cuenta: en una lista vieja, una casilla llena suele ser una casilla abandonada. Queda como idea para la priorización: tratar el segundo rebote por casilla llena como permanente.
3. **Entender a los 10 que tocaron** (consulta del 6 dic):
   - Resultado: 1 volvió, 1 se dio de baja y **8 no reservaron**.
   - **5 de esos 8 tocaron 2 o 3 veces**: es interés real que se frenó en la reserva.
   - 9 tocaron en el primer mail y 1 en el recordatorio.
   - A 7 les llegó "Tocó y no reservó" y ninguno reservó después.
   - **A nadie le llegó "Último día"**, ni siquiera a quienes la oferta les vencía el 2 o el 3 dic. Como los primeros mails se cortan el 29 nov, lo más probable es que la campaña se haya pausado antes. Hay que confirmarlo con Juan. Si no fue así, es un bug.
   - **Lectura (M7):** la mayor caída relativa medible es la de tocar → reservar (10 → 1). La métrica dice dónde se pierden, no por qué. Las tres causas posibles:
     - **Interacción:** la página de reserva confunde o falla.
     - **Cognición:** no se entiende cómo se usa el beneficio, o con qué profesionales vale.
     - **Valor:** no hay horarios que le sirvan, o el precio con el descuento no alcanza.
   - **Recorrido de la reserva** (6 dic, en local, con tamaño de celular y un contacto de prueba de DEB Salón). La reserva se completa, pero tiene fricciones:

     | # | Fricción | Tipo (M7) |
     |---|---|---|
     | F1 | El "Reservar" del aviso del beneficio no abre la reserva: lleva a la lista de profesionales. El primer toque no hizo nada visible; con el segundo bajó a la lista | Interacción |
     | F2 | Camino largo: aviso → lista de profesionales → "Turnos" → "¿Qué querés hacer?" → servicio → fecha → hora → datos. Son ~10 toques y hay que elegir profesional antes de ver qué hay | Interacción y cognición |
     | F3 | **El teléfono es obligatorio y, en el celular, el error queda tapado** por la casilla de WhatsApp y los botones fijos. Al tocar "Confirmar turno" parece que no pasa nada | Interacción |
     | F4 | La casilla "Quiero recibir novedades de DEB Salón por WhatsApp" viene tildada | Confianza o consentimiento (a revisar) |

     **Lo que funciona bien:**
     - El precio con el descuento aparece en cada servicio.
     - Los profesionales con los que no vale el beneficio dicen "Sin el beneficio", y si se elige uno, un aviso lo explica.
     - El nombre y el mail vienen completos.
     - Se puede reservar un turno para después del vencimiento: lo que vence es el plazo para reservar.

     **Lo que el recorrido no puede ver:** si en producción había horarios que sirvieran (la causa de "valor"). La agenda local no es la de producción. Es una pregunta para Dani.
     - **Guardado para después (decisión de Juan, 6 dic):** arreglar F3 y F1 en una rama `fix/`, y revisar F4. No se hace ahora: primero se sigue con el producto.
     - **Hipótesis para los 8 que no reservaron:** F3 y F1/F2. F3 es la más fuerte: se trabaron al confirmar sin ver por qué. Se puede medir barato: si el backend no recibió ningún intento de reserva de ellos, se quedaron antes de confirmar.

La entrevista con Dani se hace igual, ahora con estos números: el problema raíz puede no ser "beneficio por género".

### Paso 2, si hace falta (concierge)

Antes de construir las tandas se prueba lo que pidió Dani, con lo que ya existe:
- Juan arma por script dos grupos de igual tamaño, uno de mujeres y otro de hombres, a partir de la lista.
- Cada grupo sale con su beneficio. Se cambia el beneficio activo entre un lote y otro.
- Se comparan las reservas de cada grupo durante 15 días, contra un umbral fijado antes.

Si el beneficio distinto **no mueve** la reserva, la segmentación por género no era el problema, y nos ahorramos construirla.

**Gate 3:** umbral fijado antes de mirar ✔ (1 %) · números del tramo enviado ✔ · veredicto escrito ✔ (pivotar, 6 dic)

## Decisión

Consulta de solo lectura corrida por Juan en Railway el 6 dic 2026. Resultado: 0,2 % (1 de 497).

## Evidencia

Tramo enviado del 17 al 29 nov 2026. Origen: `backend/docs/tandas-mails-producto.md` §3.

## Preguntas abiertas
