---
producto: "Ya te toca volver: segundo aviso"
una_linea: "Que «Ya te toca volver» pueda volver a avisarle, con tope, a quien no respondió el primer aviso y sigue sin volver."
cliente: DEB Salón
modo: funcionalidad
cursado_hasta: m8
modulo_actual: m8
actualizado: 2026-12-18
artifact_slug: "a0b9d841-d669-4736-9943-ae2810f99a55"
artifact_url: "https://claude.ai/artifact/Lr8jW1wzEnsrmfhe6LEsHN"
---

# Ya te toca volver: segundo aviso

**Próximo paso:** esperar la respuesta de Dani a **A** (¿es este el problema?) y **D** (plazos y tope). PDF **enviado por WhatsApp el 18 dic 2026**. Con eso arranca el desarrollo del recordatorio: una semana hasta la primera tanda. B y C se ven después.

**Origen:** pedido de Dani del 18 dic 2026 (texto armado con ChatGPT leyendo la pantalla de Campañas).

<!-- indice:inicio -->
**98 % definido** · mapa: https://claude.ai/artifact/Lr8jW1wzEnsrmfhe6LEsHN

### M1 · Actores · 100 %
¿Quiénes están en juego? → entrega: Actores y riesgos

| Concepto | Estado | Resumen |
|---|---|---|
| [Producto en una línea](M1-Actores/01-producto-en-una-linea.md) | ✅ definido | Un nuevo contacto, con tope, a los clientes que ignoraron el primer «Ya te toca volver» y siguen sin volver, para recuperar 1 de cada 10 sin cansar a nadie |
| [Actores](M1-Actores/02-actores.md) | ✅ definido | Dani usa, decide y paga · los trabados reciben (319 hoy + ~50–65 por mes) · Meta puede bloquear (calidad del número, tope de marketing) · los clientes con turno dependen del mismo número · profesionales atienden · Juan construye |
| [Poder × interés](M1-Actores/03-poder-interes.md) | ✅ definido | Gestionar de cerca: Dani · mantener satisfecho: Meta · monitorear con guardias: trabados y clientes con turno · informados: profesionales · Juan opera |
| [Riesgos de entrada](M1-Actores/04-riesgos.md) | ✅ definido | Principal: R1, los trabados convierten menos del 10 % porque ya ignoraron un aviso · además: crédito falso (31 % vuelve solo), bajas y calidad del número, tope de Meta, costo (bajo: ~USD 20 por tanda) |

### M2 · Problema · 93 %
¿Qué problema vale resolver? → entrega: Problema raíz

| Concepto | Estado | Resumen |
|---|---|---|
| [Pedido = solución](M2-Problema/01-pedido-solucion.md) | ✅ definido | «Que vuelvan a ser elegibles, con un máximo de recordatorios» es una solución; el problema es que los que no responden al primer aviso quedan perdidos para la campaña |
| [5 porqués](M2-Problema/02-5-porques.md) | ✅ definido | Elegible otra vez (pedido) ← nadie toca al que se fue ← 86 % vio el aviso y no volvió ← postergan o no tienen motivo ← un solo intento, siempre igual ← nunca se pensó el recorrido según el tiempo sin volver |
| [Problema raíz](M2-Problema/03-problema-raiz.md) | ⚠️ riesgo aceptado | DEB Salón no tiene un recorrido de recuperación según el tiempo sin volver: cada campaña hace un intento aislado y quien no responde queda perdido · riesgo aceptado (sin confirmar con Dani) |
| [JTBD](M2-Problema/04-jtbd.md) | ✅ definido | Dani: cuando ve clientes que dejaron de venir y ya fueron avisados, quiere que el sistema los vuelva a buscar solo, con algo que los haga volver, para recuperar turnos sin cansarlos ni tener que acordarse |
| [Criterio de éxito](M2-Problema/05-criterio-exito.md) | ✅ definido | Dani: cada mes ve en la pantalla clientes recuperados por el escalón siguiente (~5–6 turnos), sin tocar nada y sin quejas · semilla de la North Star: clientes recuperados por mes |
| [Alternativas](M2-Problema/06-alternativas.md) | ✅ definido | No hacer nada (31 % vuelve solo) · repetir el mismo aviso (pedido) · win-back con beneficio · Dani escribe a mano · otros salones que insisten |
| [Propuesta de valor](M2-Problema/07-propuesta-valor.md) | ✅ definido | Para Dani: el sistema vuelve a buscar solo a quien no respondió el primer aviso, con otro momento o un motivo según el tiempo que pasó, con tope; a diferencia de no hacer nada o repetir lo mismo |

### M3 · Validación · 92 %
¿Es real? ¿Lo resolvemos? → entrega: Veredicto

| Concepto | Estado | Resumen |
|---|---|---|
| [Outcome](M3-Validacion/01-outcome.md) | ✅ definido | Vuelven los ya avisados que siguen sin volver: ≥ 10 % de reservas a 14 días del nuevo contacto, con ≤ 4,2 % de bajas · al lado, el control de Dani |
| [Hipótesis de valor](M3-Validacion/02-hipotesis.md) | ✅ definido | Creemos que los ya avisados que no volvieron siguen siendo recuperables; con un segundo contacto según el tiempo, ≥ 10 % reserva en 14 días con ≤ 4,2 % de bajas |
| [Supuesto más riesgoso](M3-Validacion/03-supuesto-riesgoso.md) | ✅ definido | Que quien ya ignoró un aviso responda a un segundo: no hay ningún dato del sistema que lo muestre (nunca se le escribió dos veces a la misma persona por la misma visita) |
| [Umbral (antes de mirar)](M3-Validacion/04-umbral.md) | ✅ definido | Objetivo de seguimiento: 10 % de reservas a 14 días y 4,2 % de bajas como máximo · ya no es una regla para construir o apagar |
| [Experimento o datos](M3-Validacion/05-experimento.md) | ✅ definido | Sin prueba (Juan, 18 dic): se valida con los datos que ya existen y se construye; las opciones A, B y C quedan como registro |
| [Veredicto](M3-Validacion/06-veredicto.md) | ⚠️ riesgo aceptado | Seguir, sin prueba previa: el problema está confirmado con datos; que respondan a un segundo contacto queda como riesgo aceptado |

### M4 · Estrategia · 100 %
¿Adónde vamos y cómo medimos? → entrega: La vara para medir

| Concepto | Estado | Resumen |
|---|---|---|
| [Visión](M4-Estrategia/01-vision.md) | ✅ definido | Que DEB Salón no pierda a ningún cliente sin haberlo vuelto a buscar, en el momento justo y con un motivo |
| [Pilares](M4-Estrategia/02-pilares.md) | ✅ definido | 1) Sabe cuándo le toca a cada uno · 2) Cambia el mensaje según el tiempo sin volver · 3) Cuida al cliente y al número |
| [Boundaries](M4-Estrategia/03-boundaries.md) | ✅ definido | No es para la lista vieja ni por mail · no son promos masivas · no es más de 3 mensajes · no arregla la reserva · no mide ROI |
| [North Star](M4-Estrategia/04-north-star.md) | ✅ definido | Clientes recuperados por mes: reservan dentro de los 14 días del recordatorio o del mensaje de regreso · hoy 0 |
| [Inputs](M4-Estrategia/05-inputs.md) | ✅ definido | Amplitud: a cuántos de los que les toca se les escribe (0) · profundidad: % que reserva (0; el primer aviso, 19,3 %) · frecuencia: mensajes por cliente (1) · eficiencia: bajas (2,1 % en el primero) |
| [Objetivo (O)](M4-Estrategia/06-objetivo.md) | ✅ definido | Q1 2027: que nadie quede perdido después del primer aviso |
| [Key Results (KR)](M4-Estrategia/07-key-results.md) | ✅ definido | Q1 2027 · KR1: clientes recuperados, 0 → 30 · KR2: de los que cumplieron 2 meses sin volver, a cuántos se les volvió a escribir, 0 % → 90 % |
| [KPI / guardias](M4-Estrategia/08-kpi-guardias.md) | ✅ definido | Bajas ≤ 4,2 % por mensaje · calidad del número en verde · máximo 3 mensajes por cliente · exclusiones intactas · costo dentro de USD 30–45 por mes |

### M5 · Priorización · 100 %
¿Qué va primero? → entrega: Must y su orden

| Concepto | Estado | Resumen |
|---|---|---|
| [Piezas candidatas](M5-Priorizacion/01-piezas.md) | ✅ definido | 18 piezas: recordatorio (1 a 6), mensaje de regreso (7 a 12 y 18) e ideas sueltas (13 a 17). Aparte: los 23 que tocaron el botón y no reservaron |
| [MoSCoW / RICE](M5-Priorizacion/02-moscow.md) | ✅ definido | Must 6,5 d (35 % del alcance) · Should 9,5 · Could 2,5 · Won't 5,5 (estimación de Claude). El recordatorio es Must; el mensaje de regreso, Should |
| [Must (≤ 60 %)](M5-Priorizacion/03-must.md) | ✅ definido | El recordatorio completo, con el plazo que elija Dani: 6 piezas, 6,5 d. Usa la plantilla que Meta ya aprobó y no depende de Dani para construirse |
| [Roadmap](M5-Priorizacion/04-roadmap.md) | ✅ definido | Now: recordatorio (+ preparar plantilla y beneficio) → hito: primeros recuperados · Next: mensaje de regreso con beneficio y tope 3 · Later: regreso sin beneficio, texto propio, alerta |
| [Backlog refinado](M5-Priorizacion/05-backlog.md) | ✅ definido | Recordatorio: T1 + US1 a US5 (6,5 d de Claude). Regreso: plantilla + R1 a R5 (9,5 d, sin R4). Juan: una semana para el recordatorio |
| [Dependencias](M5-Priorizacion/06-dependencias.md) | ✅ definido | Código: el número de mensaje va antes que todo. Terceros: Meta aprueba la plantilla de regreso. Cliente: beneficio, días y tope. Datos: ver si el límite de antigüedad está cargado en prod |
| [Estimación](M5-Priorizacion/07-estimacion.md) | ✅ definido | Juan: una semana hasta lanzar la primera tanda de recordatorios. El mensaje de regreso se estima después (Claude: 9,5 d) |

### M6 · Definición · 100 %
¿Qué se construye exactamente? → entrega: La spec para construir

| Concepto | Estado | Resumen |
|---|---|---|
| [PRD: contexto](M6-Definicion/01-prd-contexto.md) | ✅ definido | 319 clientes recibieron el aviso, no volvieron y el sistema no los busca más; se suman unos 50–65 por mes. Usuario: Dani. KR1 0 → 30 recuperados, KR2 0 → 90 % |
| [Alcance](M6-Definicion/02-alcance.md) | ✅ definido | El recordatorio completo: T1 + US1 a US5 (regla, ajuste, primera tanda, textos claros y resultados por mensaje) |
| [Fuera de alcance](M6-Definicion/03-fuera-de-alcance.md) | ✅ definido | Fuera: mensaje de regreso con beneficio (tramo siguiente), texto propio, alertas, editar textos, más de un recordatorio, mail, ROI y la reserva |
| [User stories](M6-Definicion/04-user-stories.md) | ✅ definido | 5 historias de Dani: que salga solo, elegir el plazo, que salga de a poco, entender quién recibe y ver qué trajo cada mensaje. T1 es tarea |
| [Criterios Gherkin](M6-Definicion/05-criterios-gherkin.md) | ✅ definido | Criterios de US1 a US5 con casos borde: volvió por otro servicio, reservó y canceló, varios servicios, plazo menor al mínimo, tope lleno, mes sin recordatorios |
| [Requisitos no funcionales](M6-Definicion/06-requisitos-no-funcionales.md) | ✅ definido | 0 duplicados · 0 mensajes a excluidos · un solo máximo diario para los dos mensajes · lista < 2 s · apagado corta el próximo envío · resultados viejos sin cambios · solo quien hoy entra a Campañas |
| [Blueprint](M6-Definicion/07-blueprint.md) | ✅ definido | A) Dani ve a cuántos les toca → elige el plazo → prende · B) cada día: ¿volvió? → ¿excluido? → ¿hay lugar? → sale el recordatorio · C) resultados por mensaje |
| [Preguntas abiertas](M6-Definicion/08-preguntas-abiertas.md) | ✅ definido | Ninguna frena la construcción. Antes de prenderlo: Dani confirma el plazo; Juan mira el límite de antigüedad y la calidad del número |

### M7 · Métricas · 100 %
¿Funciona? ¿Dónde se pierde la gente? → entrega: Qué evento mide cada paso

| Concepto | Estado | Resumen |
|---|---|---|
| [AARRR](M7-Metricas/01-aarrr.md) | ✅ definido | Es un producto de retención: traer de vuelta a quien ya era cliente. Adquisición y referidos no aplican |
| [Funnel del producto](M7-Metricas/02-funnel.md) | ✅ definido | Le toca → enviado → le llegó → tocó el botón → reservó (14 días) → vino. Uno por mensaje. Referencia: el primer aviso, 120 de 621 (19,3 %) |
| [Evento por paso](M7-Metricas/03-eventos.md) | ✅ definido | Casi todo ya se registra. Faltan tres: qué mensaje fue, a cuál corresponde cada baja, y los beneficios que salieron por WhatsApp |
| [Cuello de botella](M7-Metricas/04-cuello-de-botella.md) | ✅ definido | Hipótesis: lo ven y no tocan el botón (~86 % de los trabados). La causa sería de valor: falta un motivo. Se confirma con el primer mes |
| [Loops / adquisición](M7-Metricas/05-loops-adquisicion.md) | ✅ definido | No aplica: no busca clientes nuevos. El ciclo propio es que quien vuelve arranca de cero y recibe el próximo aviso a tiempo |

### M8 · Comunicación · 100 % · **acá estamos**
¿Cómo lo hacemos pasar? → entrega: La propuesta y el sí

| Concepto | Estado | Resumen |
|---|---|---|
| [Storytelling](M8-Comunicacion/01-storytelling.md) | ✅ definido | Tenías razón → el aviso funciona con 1 de cada 5 → 319 lo recibieron y no volvieron → casi todos lo vieron → hace falta insistir bien, no más |
| [Propuesta](M8-Comunicacion/02-propuesta.md) | ✅ definido | Un recorrido de 3 mensajes: aviso (ya funciona), recordatorio a los 2 meses, regreso con beneficio 30 días después. Se prende y queda andando solo |
| [Pedido al cliente](M8-Comunicacion/03-pedido-al-cliente.md) | ✅ definido | A) confirmar el problema · B) cada cuánto se repite el beneficio (lo carga él en la pantalla) · C) aprobar el texto · D) los plazos y el tope de 3 |
| [Negociación y expectativas](M8-Comunicacion/04-negociacion.md) | ✅ definido | Qué puede objetar Dani y cómo responder: antes de 2 meses, sin tope, garantía de resultado, descuento más grande |
<!-- indice:fin -->
