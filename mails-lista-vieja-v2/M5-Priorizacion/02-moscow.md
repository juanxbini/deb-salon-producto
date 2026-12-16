---
concepto: moscow
modulo: M5
estado: ok
resumen: "Must 19,5 d (46 %, con la US11 cupo a la vista) · Should 5,5 · Could 12 · Won't 5,5 · total 42,5 d (estimación de Claude). Fusionadas #10+#26 y #12+#23. #28 secuencia personalizada en Could; #9 en Should."
actualizado: 2026-12-16
---

# MoSCoW / RICE

> **Qué es:** Must, Should, Could, Won't. Cada pieza cuelga de un KR o no entra.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Piezas candidatas](01-piezas.md)
> **Alimenta:** [Must (≤ 60 %)](03-must.md)

## Desarrollo

Método: **MoSCoW**, con la regla de Must ≤ 60 % del esfuerzo. Cada pieza cuelga del [OKR del Q1 2027](../M4-Estrategia/07-key-results.md) o de la North Star, y lo que choca con un [boundary](../M4-Estrategia/03-boundaries.md) va a Won't. No se usa RICE: son piezas de una misma sección, no iniciativas distintas.

**Esfuerzo:** días de desarrollo, **estimación de Claude** (los de la v1 como dato, los nuevos estimados ahora). Confianza media; los ajusta Juan en la [estimación](07-estimacion.md).

| # | Pieza | Cuelga de | ¿Y si no la hiciéramos? | Días | MoSCoW |
|---|---|---|---|---|---|
| 1 | La campaña: nombre, estados y lote diario | KR1 | No hay herramienta | 4 | **Must** |
| 2 | Grupo por género, con un máximo | KR1, pilar 2 | No hay grupos: el problema raíz sigue | 2 | **Must** |
| 3 | Asignar género a los sin definir | KR1 | El 15 % queda afuera de todo grupo | 2 | **Must** |
| 4 | Beneficio por campaña | KR1, KR2 | Un beneficio para todos: el problema de hoy | 1 | **Must** |
| 5 | Textos editables del 1.er mail | KR1, KR2 | Dani le pide el texto a Juan | 2 | **Must** |
| 6 | Vista previa y mail de prueba | KR1 | Dani manda a ciegas a cientos | 1,5 | **Must** |
| 7 | Embudo de la campaña | North Star | Sin resultado medido no hay North Star | 2 | **Must** |
| 8 | Una persona en una sola campaña activa | Guardias (bajas, quejas) | Mails cruzados y cansancio | 0,5 | **Must** |
| 10 + 26 | Lo que dejó y si se pagó sola (turnos, cobrado, costo del beneficio) | Pilar 1, objetivo ("sabe qué le trajo") | Dani no sabe qué le trajo: no decide la siguiente | 2 | **Must** |
| 22 | Descanso entre beneficios por persona (antes: tope de valor) | Guardia de beneficios, boundary 6 | Riesgo de regalar de más (clientes que solo vienen con descuento) | 1 | **Must** |
| 9 | Editar los mails 2 a 4 | KR2 | Salen con el texto de hoy; si Dani quiere cambiarlos, se lo pide a Juan | 1 | Should |
| 11 | Descanso de 30 días entre campañas | Guardias | Cansancio, recién desde la 2.ª campaña | 0,5 | Should |
| 12 + 23 | Cupo a la vista al armar: cuántos mails gratis quedan y cuántos días tarda (US11) | Pilar 3, guardia de cupo, KR2 | Dani arma un grupo que tarda semanas sin saberlo y le pregunta a Juan | 1,5 | **Must** (subida el 15 dic) |
| 13 | Lo enviado hasta hoy como "Tanda 1" | Métrica de resultado (referencia) | No hay con qué comparar la primera | 1 | Should |
| 14 | Pausa automática por rebotes o quejas | Guardias | Lo vigila Juan a mano | 1 | Should |
| 24 | Grupo "no le llegó ninguna campaña" | Pilar 2 (no repetir) | Se repite gente entre campañas | 1 | Should |
| 25 | Comparar con la anterior y con la referencia (0,4 %) | Métrica de resultado, criterio de éxito | Se compara a mano las primeras veces | 1 | Should |
| 15 | Resultados por grupo | Aprendizaje | Se compara campaña contra campaña | 1 | Could |
| 16 | Ventana "A quiénes les llega", con sacar personas | KR1 | Dani confía en el filtro | 2 | Could |
| 18 | Resto de la ventana (reservas por día, "Para seguir", Personas) | Aprendizaje | Se ve en la agenda | 2,5 | Could |
| 19 | El 2.º rebote blando cuenta como permanente | Guardia de rebotes | Algún rebote de más | 0,5 | Could |
| 27 | Textos por tono para elegir | Supuesto de usabilidad | — | 2 | Could · **sube a Must si el veredicto da "ajustar"** |
| 28 | Secuencia personalizada (estándar por defecto) | KR2, pilar 2 | La estándar cubre los mails 2 a 4 | 4 | Could · **primera candidata a subir si el concierge da "seguir"** |
| 17 | Dos asuntos | Aprendizaje | Con ~500 por campaña no alcanzan los datos para decidir | 2 | Won't |
| 20 | Otros filtros (interés, zona, última visita) | KR1 | Dependen de los datos del sistema viejo (P11) | 3 | Won't (por ahora) |
| 21 | Incluir a los clientes actuales | — | Choca con el boundary 2 | 0,5 | Won't |

**Totales:** Must 19,5 d (**46 %** ✔ ≤ 60 %) · Should 5,5 d (13 %) · Could 12 d (28 %) · Won't 5,5 d (13 %). Total 42,5 d.

**Fusiones:** #10 con #26 (lo que dejó, contado como "se pagó sola") y #12 con #23 (costo y cupo antes de mandar).

**Por qué la #28 va en Could:** agrega decisiones justo donde está el supuesto más riesgoso (usabilidad), la estándar ya cubre los mails 2 a 4, y antes conviene que Dani pueda editar sus textos (#9).

**Por qué la #12+23 subió a Must (15 dic):** idea de Juan en el refinamiento ("una campaña adaptada al límite gratis, viendo cuánto me queda"). La base (conteo del cupo y medidor) ya está hecha en el límite de mails, así que es barata; cuelga de la guardia de cupo y evita consultas a Juan (KR2).

**Por qué la #9 queda en Should:** el KR2 pide 0 pedidos de cambio, pero los mails 2 a 4 ya salen con un texto aprobado; si en el uso Dani pide cambiarlos, sube.

## Decisión

Juan, 10 dic 2026: aprobado así, con la #9 en Should y la #28 en Could.

Juan, 15 dic 2026: la #12+23 sube a Must como US11 (cupo a la vista al armar).

## Evidencia

Días de la v1 (`../mails-lista-vieja/M5-Priorizacion/02-moscow.md`) tomados como dato de estimación.

## Preguntas abiertas

- Señal para subir la #9: que Dani pida cambiar el texto de un recordatorio.
- Señal para subir la #28 o la #27: el veredicto del experimento concierge.
