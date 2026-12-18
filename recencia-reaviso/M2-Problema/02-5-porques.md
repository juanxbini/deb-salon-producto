---
concepto: porques
modulo: M2
estado: ok
resumen: "Elegible otra vez (pedido) ← nadie toca al que se fue ← 86 % vio el aviso y no volvió ← postergan o no tienen motivo ← un solo intento, siempre igual ← nunca se pensó el recorrido según el tiempo sin volver"
actualizado: 2026-12-18
---

# 5 porqués

> **Qué es:** Preguntar por qué hasta llegar a la causa raíz.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [Pedido = solución](01-pedido-solucion.md)
> **Alimenta:** [Problema raíz](03-problema-raiz.md)

## Desarrollo

Se hace como diálogo, un porqué por vez. Cada respuesta se marca: **hipótesis** (lo cree Juan), **dato** (lo muestran los números) o **confirmado** (lo dijo Dani).

**Pedido:** que los ya avisados vuelvan a ser elegibles para «Ya te toca volver».

1. **¿Por qué lo pide Dani?** Porque el freno de un solo aviso por visita deja afuera a clientes que hace meses no vuelven, y ninguna campaña los toca: el win-back, que era para ellos, nunca se hizo. *(Hipótesis de Juan, 18 dic · respaldada por el dato: 319 trabados, 206 avisados hace 61–90 días.)*
2. **¿Por qué esos clientes no volvieron después del primer aviso?** No hay una sola causa: se trabaja **por grupo** (Juan, 18 dic). Cada rama sigue sus propios porqués.

| Grupo | Causa posible | Estado | Qué implicaría |
|---|---|---|---|
| **1. No lo leyó** | (d) No vio el mensaje | **Se mide** con [trabados-por-grupo.sql](../M3-Validacion/consultas/trabados-por-grupo.sql) | Repetir el mismo aviso tiene sentido: nunca lo recibió de verdad |
| **2. Clic sin reserva** | Quiso volver y algo lo frenó (horario, profesional, el paso de reserva) | **Se mide** con la misma consulta | No es un problema de mensaje sino de reserva: va a otra rama |
| **3a. Lo leyó y posterga** | (a) Mal momento, se olvidó | Hipótesis de Juan · la apoya el dato de que el 31 % vuelve solo más tarde | Un recordatorio más, sin beneficio |
| **3b. Lo leyó y se fue** | (b) el mensaje no le da un motivo · (c) se fue a otro lado, precio, mudanza | Hipótesis de Juan · encaja con los 206 avisados hace 61–90 días | Un motivo para volver (win-back con beneficio), o nada |

3a y 3b no se distinguen con datos del sistema: los separa el **tiempo desde el aviso** (como aproximación, hasta 60 días posterga, después se fue) o la respuesta a un nuevo contacto.

**Resultado** (consulta corrida por Juan en prod el 18 dic 2026; 319 trabados, coincide con la línea de base):

| Grupo | 0–30 días | 31–60 | 61–90 | Total | % |
|---|---|---|---|---|---|
| 1. No lo leyó | 25 | 27 | 83 | **135** | **42 %** |
| 2. Clic sin reserva | 3 | 2 | 18 | **23** | **7 %** |
| 3. Lo leyó, sin clic | 21 | 35 | 105 | **161** | **50 %** |
| … 3a posterga (aviso ≤ 60 días) | 21 | 35 | | 56 | 18 % |
| … 3b se fue (aviso 61–90 días) | | | 105 | 105 | 33 % |

**Lectura contra la línea en la arena:**
- **Grupo 1 (42 %) era relativo** (Juan, 18 dic; calibrado abajo): Meta cuenta como «no leído» a quien tiene apagado el tilde de leído, aunque lo haya visto. Así como está, el 42 % **no sirve para decidir**. Se calibra con [tilde-leido.sql](../M3-Validacion/consultas/tilde-leido.sql): entre los que seguro lo vieron (reservaron en 14 días o tocaron el botón), qué % figura sin «leído»; y en el grupo 1, cuántos ni siquiera lo recibieron (solo «enviado»). *(Dato pendiente de calibrar.)*
- **Grupo 2 (7 %) queda debajo del 10 %.** La fricción en la reserva no es la causa principal. Se anota como aparte, no se sigue en esta cadena. *(Dato.)*
- **Grupo 3 (50 %) leyó y no hizo nada.** Es la mitad, y dentro de él pesa más 3b (105, avisados hace 61–90 días) que 3a (56). La separación 3a/3b es por tiempo, no por un dato del cliente. *(Hipótesis de Juan, con el tiempo como aproximación.)*

**Calibración del grupo 1** ([tilde-leido.sql](../M3-Validacion/consultas/tilde-leido.sql), prod, 18 dic 2026):
- De 175 avisos que **seguro** se vieron (reservó en 14 días o tocó el botón), 72 figuran sin «leído»: **41 % tiene el tilde apagado**.
- Del grupo 1 (135), solo **3** quedaron en «enviado» (no les llegó); 132 figuran «entregado».
- Estimación, suponiendo el mismo 41 % entre los trabados: los 161 «leído» son el 59 % de los que lo vieron sin hacer clic, así que lo vieron ~273. Del grupo 1, **~112 lo vieron** con el tilde apagado y **solo ~23 no lo vieron de verdad** (7 % de los trabados).

**Grupos recalculados** (estimación):

| Grupo | Clientes | % |
|---|---|---|
| No lo vio | ~23 | ~7 % |
| Clic sin reserva | 23 | 7 % |
| **Lo vio y no volvió** | **~273** | **~86 %** |
| … aviso hace 60 días o menos (posterga, 3a) | ~100 | |
| … aviso hace 61–90 días (se fue, 3b) | ~173 | |

**Respuesta al porqué 2 (dato, calibrado):** casi todos **vieron el aviso y no les alcanzó para volver** (~86 %). No verlo (~7 %) y la fricción en la reserva (7 %) son causas menores. El grupo 1 no cruza el 40 % una vez calibrado. Consecuencia: **repetir el mismo mensaje tiene poco sentido**; el próximo porqué es por qué no les alcanzó.

**Línea en la arena** (fijada antes de correr la consulta):
- Si el grupo 1 es **40 % o más** de los trabados, el primer problema es que el aviso no se ve, y un segundo envío igual vale como «primer aviso real».
- Si el grupo 2 es **10 % o más**, hay una fricción en la reserva que se mira aparte.


3. **¿Por qué ver el aviso no les alcanzó para volver?** Por dos razones, según el tiempo desde el aviso: *(hipótesis de Juan, 18 dic; los datos no las separan)*
   - **(a) No era el momento: postergan.** Sobre todo los ~100 avisados hace 60 días o menos. Lo apoya el dato de que el 31 % de los que no reservan vuelve solo más tarde.
   - **(b) El mensaje no les da un motivo: solo recuerda.** Sobre todo los ~173 avisados hace 61–90 días, para quienes recordar no alcanzó.
   - Descartada como principal: **(c) algo los alejó** (precio, experiencia, otro salón). No se puede medir con el sistema; si pesa, lo va a mostrar un nuevo contacto que no convierte.
4. **¿Por qué el sistema no les da otro momento ni un motivo?** Porque **le da a cada cliente un solo intento, siempre igual, sin importar cuánto tiempo pasó**. *(Dato: código y roadmap; aprobado por Juan, 18 dic.)*
   - Para (a): la regla es un aviso por visita, decidida en la spec original para cuidar el número de WhatsApp. No hay segundo intento.
   - Para (b): «Ya te toca volver» se diseñó como recordatorio, sin beneficio. La campaña con motivo para el cliente perdido era el win-back, postergada el 10 oct. Los beneficios existen (C3), pero solo los usa el mail a la lista vieja.
5. **¿Por qué no hay un escalón siguiente?** Porque **nunca se pensó el recorrido completo del cliente a medida que pasa el tiempo sin volver**. *(Aprobado por Juan, 18 dic.)*
   - Las campañas se diseñaron una por una, cada una con su regla de un solo intento. *(Dato: specs y roadmap.)*
   - Cómo convive el win-back con recencia quedó como pregunta abierta en el roadmap. *(Dato.)*
   - El escalón del tramo largo (win-back) quedó atado a la base vieja y se postergó el 10 oct; mientras, la base actual fue generando clientes perdidos. *(Dato.)*

**Problema raíz:** ver [Problema raíz](03-problema-raiz.md).
## Decisión

Cadena cerrada por Juan el 18 dic 2026. Porqués 2, 4 y 5 son datos; 1 y 3 son hipótesis de Juan. Nada está confirmado por Dani: el problema raíz queda como riesgo aceptado.

## Evidencia

- Línea de base del 18 dic: 19,3 % reserva en 14 días; 31 % de los que no reservan vuelve solo entre 15 y 90 días; 347 avisos sin vuelta todavía.

## Preguntas abiertas

- Ninguna por ahora.

