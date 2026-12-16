---
producto: Mails a la lista vieja (v2)
una_linea: "Una sección de campañas de mails dentro de DEB Salón para que Dani arme, mande y mida sus propias campañas sin depender de nosotros y con el costo bajo control."
cliente: DEB Salón
modo: funcionalidad
cursado_hasta: m7
modulo_actual: jira
actualizado: 2026-12-16
artifact_slug: "4d61f285-f5c2-480d-bbb3-a5c0388b6207"
artifact_url: "https://claude.ai/artifact/AZDpPVmJnHqRSgpE9hFgvS"
---

# Mails a la lista vieja (v2)

**Próximo paso:** producto definido (M1–M8) y backlog listo para importar en Jira ([`jira/backlog.csv`](jira/backlog.csv), 16 dic). Sigue: importarlo, presentarle la propuesta a Dani ([PDF](../../doc/informes-reunion/2026-12-propuesta-campanias-mail.pdf)) y arrancar el desarrollo. **Pendiente:** decidir si el veredicto del [experimento concierge](M3-Validacion/05-experimento.md) sale del funnel A (Dani ya no arma las 2 campañas por chat).

**Pendientes de la entrevista:** qué datos tienen los contactos del sistema viejo (P11, lo averigua Juan) · cada cuánto puede un cliente recibir otro beneficio (P8; 6 meses por defecto, no frena) · "10 de cada 100" de qué (P10, riesgo R6).

<!-- indice:inicio -->
**99 % definido** · mapa: https://claude.ai/artifact/AZDpPVmJnHqRSgpE9hFgvS

### M1 · Actores · 100 %
¿Quiénes están en juego? → entrega: Actores y riesgos

| Concepto | Estado | Resumen |
|---|---|---|
| [Producto en una línea](M1-Actores/01-producto-en-una-linea.md) | ✅ definido | Sección de campañas de mails en DEB Salón: Dani arma, manda y mide sus campañas a cualquier grupo, solo y con el costo bajo control. |
| [Actores](M1-Actores/02-actores.md) | ✅ definido | Dani usa, decide y paga (único usuario) · los clientes reciben · profesionales atienden · Juan construye y hoy opera · Resend manda (tercero con cupo). |
| [Poder × interés](M1-Actores/03-poder-interes.md) | ✅ definido | Gestionar de cerca: Dani · mantener satisfechos: clientes (spam y bajas) y Resend (cupo) · informado: Juan · monitorear: profesionales. |
| [Riesgos de entrada](M1-Actores/04-riesgos.md) | ✅ definido | Principal: R1, que Dani no lance campañas solo (0 en 2 meses). Además: no traen gente, spam y bajas, costo, Resend frena, y la expectativa de Dani (10 %), mitigada con una vara de 1 % atada a lo medido. |

### M2 · Problema · 100 %
¿Qué problema vale resolver? → entrega: Problema raíz

| Concepto | Estado | Resumen |
|---|---|---|
| [Pedido = solución](M2-Problema/01-pedido-solucion.md) | ✅ definido | Pedido explícito (filtrar por género, otro beneficio, reusable) + señales implícitas (Dani escribe para cambiar textos y filtros) → Juan dedujo una sección autogestionada. Todo es solución. |
| [5 porqués](M2-Problema/02-5-porques.md) | ✅ definido | Llegan a: el sistema trata a la lista como un solo grupo con un solo mensaje, beneficio y secuencia, y Dani no puede ver ni armar grupos sin Juan. Candidato a raíz. |
| [Problema raíz](M2-Problema/03-problema-raiz.md) | ✅ definido | La lista se trata como un solo grupo con un solo mensaje y beneficio; Dani no puede ver ni armar grupos (el primero: género) ni cambiar el tono sin Juan. Confirmado por lo que observó Juan. |
| [JTBD](M2-Problema/04-jtbd.md) | ✅ definido | Cuando quiere recuperar a un grupo que dejó de venir (empezando por género), Dani quiere mandarle mails con el tono y el beneficio de ese grupo, para que vuelvan y compren más, sin pedírselo a nadie y sin regalar de más. |
| [Criterio de éxito](M2-Problema/05-criterio-exito.md) | ✅ definido | Autonomía: pedidos de cambio a Juan de > 3 por mes → 0. Grupos: ≥ 2 campañas con grupo y beneficio propios en 2 meses. Resultado de cada campaña: métrica que mira Dani (referencia 0,4 %); el 1 % dejó de ser meta el 16 dic porque depende de la campaña que arme. Se le muestra como turnos que deja y si se paga sola. |
| [Alternativas](M2-Problema/06-alternativas.md) | ✅ definido | Hoy todo pasa por Juan. La que más compite: una herramienta de mailing externa (autonomía ya, pero sin turnos ni clientes: no sabe quién volvió ni controla el beneficio). |
| [Propuesta de valor](M2-Problema/07-propuesta-valor.md) | ✅ definido | Para Dani: sus propias campañas de mails con su tono, beneficio por grupo y secuencia, sin pedirlas. A diferencia de un mailing externo: conectada a clientes y turnos (grupos, beneficio de un solo uso, quién volvió). |

### M3 · Validación · 92 %
¿Es real? ¿Lo resolvemos? → entrega: Veredicto

| Concepto | Estado | Resumen |
|---|---|---|
| [Outcome](M3-Validacion/01-outcome.md) | ✅ definido | Dani lanza sus propias campañas de mail sin pedirnos ayuda y decide la siguiente por los resultados, sin pasarse del costo. Número: campañas por mes que lanza solo (hoy 0). |
| [Hipótesis de valor](M3-Validacion/02-hipotesis.md) | ✅ definido | H1: si Dani elige grupo, tono y beneficio y ve qué pasó, lanza ≥ 2 campañas solo en 2 meses y los pedidos bajan de > 3/mes a 0 (ya cambió el beneficio solo). H2: 1 de cada 100 vuelve (hoy 0,4 %). |
| [Supuesto más riesgoso](M3-Validacion/03-supuesto-riesgoso.md) | ✅ definido | Usabilidad: que Dani pueda armar una campaña entera solo (grupo, texto y tono), no solo cambiar un campo. Valor con evidencia fuerte; factibilidad del género mitigada (85 % deducido, 15 % lo marca Dani por nombre). |
| [Umbral (antes de mirar)](M3-Validacion/04-umbral.md) | ✅ definido | En las próximas 2 campañas: Dani completa grupo, beneficio y texto solo → seguir · completa todo menos el texto → ajustar (textos por tono para elegir) · no lo completa → pivotar (el sistema arma, Dani aprueba). |
| [Experimento o datos](M3-Validacion/05-experimento.md) | ✅ definido | Concierge por el chat: en las próximas 2 campañas que pida, Dani completa grupo (con los números), beneficio y texto; Juan la manda como siempre y anota qué completó solo. |
| [Veredicto](M3-Validacion/06-veredicto.md) | ⚠️ riesgo aceptado | Pendiente: sale del experimento concierge (2 campañas). Gate del M3 aceptado como riesgo para seguir con el M4. |

### M4 · Estrategia · 100 %
¿Adónde vamos y cómo medimos? → entrega: La vara para medir

| Concepto | Estado | Resumen |
|---|---|---|
| [Visión](M4-Estrategia/01-vision.md) | ✅ definido | Dani maneja solo cómo DEB Salón vuelve a traer a sus clientes por mail: varias campañas a la vez, cada una con el grupo que elige, sabiendo qué funciona y cuánto cuesta (Resend pago). |
| [Pilares](M4-Estrategia/02-pilares.md) | ✅ definido | 1) Sabe quién volvió y cuánto dejó (conectado a turnos y cobros) · 2) Grupos de la lista vieja con datos propios (género, no repetir, sistema viejo); clientes actuales más adelante · 3) Costo y beneficio bajo control. |
| [Boundaries](M4-Estrategia/03-boundaries.md) | ✅ definido | No es multicanal (solo mail por Resend) · no es para clientes actuales por ahora · no es editor de diseño · no es CRM · no arregla la reserva · no se pasa del cupo ni regala de más. |
| [North Star](M4-Estrategia/04-north-star.md) | ✅ definido | Campañas por mes que Dani lanza solo y que terminan con su resultado medido. Hoy: 0. Juego de productividad. |
| [Inputs](M4-Estrategia/05-inputs.md) | ✅ definido | Amplitud: grupos por mes (hoy 1) · profundidad: partes que completa Dani solo (1 de 3) · frecuencia: pedidos de cambio a Juan (> 3/mes, baja) · eficiencia: días hasta que sale (hasta ~1 semana, por la revisión de Dani). |
| [Objetivo (O)](M4-Estrategia/06-objetivo.md) | ✅ definido | Q1 2027: Dani lanza por su cuenta sus campañas a la lista vieja, por grupo, y sabe qué le trajo cada una. |
| [Key Results (KR)](M4-Estrategia/07-key-results.md) | ✅ definido | Q1 2027 · KR1: campañas que Dani lanza solo con grupo y resultado, 0 → 2 · KR2: pedidos de cambio a Juan, > 3/mes → 0 en marzo. El ex KR3 (vuelven por campaña) pasa a métrica que mira Dani, referencia 0,4 % (16 dic). |
| [KPI / guardias](M4-Estrategia/08-kpi-guardias.md) | ✅ definido | Quejas < 0,1 % · rebotes permanentes < 4 % (hoy 2,2 %) · bajas < 1 % (hoy 0,2 %) · envíos dentro del cupo gratis de Resend · 0 beneficios a quien usó otro dentro del descanso (6 meses por defecto). |

### M5 · Priorización · 100 %
¿Qué va primero? → entrega: Must y su orden

| Concepto | Estado | Resumen |
|---|---|---|
| [Piezas candidatas](M5-Priorizacion/01-piezas.md) | ✅ definido | 28 piezas: las 21 de la spec de tandas (como dato, sin su MoSCoW) + 6 de la estrategia v2 (descanso entre beneficios, costo previo, no repetir, comparar, se pagó sola, textos por tono) + secuencia personalizada (idea de Juan). |
| [MoSCoW / RICE](M5-Priorizacion/02-moscow.md) | ✅ definido | Must 19,5 d (46 %, con la US11 cupo a la vista) · Should 5,5 · Could 12 · Won't 5,5 · total 42,5 d (estimación de Claude). Fusionadas #10+#26 y #12+#23. #28 secuencia personalizada en Could; #9 en Should. |
| [Must (≤ 60 %)](M5-Priorizacion/03-must.md) | ✅ definido | 11 Must, 19,5 d (46 %): campaña y lote, grupo por género, sin definir, cupo a la vista, beneficio, 1.er mail, vista previa, embudo, una a la vez, lo que dejó (se pagó sola) y descanso entre beneficios. |
| [Roadmap](M5-Priorizacion/04-roadmap.md) | ✅ definido | Now: 11 Must por dependencias (género primero) → hito: 1.ª campaña de Dani solo (línea base NSM) · Next: Should, #13 adelantada como habilitante → hito: veredicto del concierge · Later: #28 o #27 según el veredicto, y el resto de Could. |
| [Backlog refinado](M5-Priorizacion/05-backlog.md) | ✅ definido | Épica MVP, 2 sprints de 1 semana (9,75 d de Juan). S1 (6 d): Dani arma una campaña para un grupo por género, a la medida del cupo, y se manda una prueba. S2 (3,75 d): la campaña sale sola y Dani ve qué le trajo. US3 dividida en 3a/3b/3c. DoR completa desde el 15 dic (eventos del M7). |
| [Dependencias](M5-Priorizacion/06-dependencias.md) | ✅ definido | Código: guardar el género (habilitante, no existe) · #13 antes de #25 · #7 antes de #10+26. Cliente: descanso entre beneficios (P8, Dani) con 6 meses por defecto, no frena. Validación: veredicto del concierge decide Later. Beneficio de un solo uso: ya en prod. |
| [Estimación](M5-Priorizacion/07-estimacion.md) | ✅ definido | La de Juan: la mitad de la de Claude, en días de Juan de calendario. Now ~9,75 d (unas 2 semanas) · Next ~2,75 · Later ~6 · Won't ~2,75. Must en 46 % (con la US11). |

### M6 · Definición · 100 %
¿Qué se construye exactamente? → entrega: La spec para construir

| Concepto | Estado | Resumen |
|---|---|---|
| [PRD: contexto](M6-Definicion/01-prd-contexto.md) | ✅ definido | La lista vieja va como un solo grupo con un solo mensaje: 2 de 497 volvieron (0,4 %) y Dani pide cambios a Juan > 3/mes. Usuario: Dani. O Q1 2027: lanza solo, por grupo, y sabe qué le trajo. NSM: campañas/mes que lanza solo con resultado medido (hoy 0). |
| [Alcance](M6-Definicion/02-alcance.md) | ✅ definido | Los 11 Must (US1–US11 + tarea T1 guardar el género): grupo por género, sin definir, campaña, beneficio, descanso entre beneficios, 1.er mail, vista previa, una a la vez, embudo, lo que dejó. |
| [Fuera de alcance](M6-Definicion/03-fuera-de-alcance.md) | ✅ definido | Fuera: Should (editar mails 2–4, Tanda 1, comparar, no repetir, descanso, pausa automática), Could (secuencia personalizada, textos por tono, ventanas), Won't (dos asuntos, otros filtros, clientes actuales), boundaries y la reserva desde el mail. |
| [User stories](M6-Definicion/04-user-stories.md) | ✅ definido | US1–US11, una por Must (US11 cupo a la vista en mails, leído de Resend el 16 dic), todas 'Como Dani…'; T1 (guardar el género) es tarea, no historia. US3 es la grande: se divide en el refinamiento. |
| [Criterios Gherkin](M6-Definicion/05-criterios-gherkin.md) | ✅ definido | Dado/Cuando/Entonces de US1–US10, cada una con su caso borde (grupo vacío, sin nombre, prueba que no cuenta, embudo vacío, 'todavía no trajo a nadie'). Decididos: pausar frena todo (también recordatorios) · descanso entre beneficios por persona (por defecto 6 meses; reemplaza al tope de valor, 16 dic). |
| [Requisitos no funcionales](M6-Definicion/06-requisitos-no-funcionales.md) | ✅ definido | Armar una campaña en una sentada (≤ 15 min) · cupo 90/día y 2.800/mes entre todas las campañas · contar grupo y embudo < 2 s · JWT y solo admin · mails enmascarados, sin exportar · 100 % con link de baja, baja corta todo en < 24 h · 0 mails duplicados al reintentar. |
| [Blueprint](M6-Definicion/07-blueprint.md) | ✅ definido | A) Nueva → grupo → beneficio → primer mail → prueba → prender = Activa (si algo falla, avisa y vuelve a ese paso) · B) embudo → lo que dejó → ¿se pagó sola? → Dani decide la siguiente. |
| [Preguntas abiertas](M6-Definicion/08-preguntas-abiertas.md) | ✅ definido | 9 pendientes (Q2 resuelta el 15 dic en el M7): ninguna frena el primer uso (P8, cada cuánto otro beneficio, arranca con 6 meses por defecto); pendientes: nombres sin definir, si Dani no pide campañas, expectativa del 10 %, #28, Resend pago, nombre, key de Resend en Railway, reserva si otro mail usa Resend). P9 (comisión) resuelta: va por el descuento existente. |

### M7 · Métricas · 100 %
¿Funciona? ¿Dónde se pierde la gente? → entrega: Qué evento mide cada paso

| Concepto | Estado | Resumen |
|---|---|---|
| [AARRR](M7-Metricas/01-aarrr.md) | ✅ definido | Sobre Dani (usuario del producto), no sobre los clientes. Aha = ve el resultado de la primera campaña que armó solo. Retención = campañas por mes que lanza solo (NSM). Revenue = cobrado − costo del beneficio (métrica de resultado, ex KR3). Referidos no aplica: hay un loop de aprendizaje. |
| [Funnel del producto](M7-Metricas/02-funnel.md) | ✅ definido | A) Dani, por campaña: crea → grupo → beneficio → texto → prende → termina → ve el resultado (aha); cuello esperado: texto. B) clientes: 497 recibieron → 10 tocaron (2 %) → 1 reservó (10 %, cuello en la reserva: otro producto, riesgo del resultado) → 2 vinieron; segmentado por grupo. |
| [Evento por paso](M7-Metricas/03-eventos.md) | ✅ definido | B (clientes): ya existen en email_envios y beneficio_codigos (entregado, abierto*, clic, reservado, usado); falta el id de campaña en cada envío (US3a). A (Dani): nacen con la sección; aha = primera vez que abre el resultado de una campaña terminada. Sin código: 'volvió por su cuenta' (mail o teléfono, ventana campaña + 15 días), aparte. |
| [Cuello de botella](M7-Metricas/04-cuello-de-botella.md) | ✅ definido | B (clientes): tocar → reservar (10 %), causa interacción (F3 teléfono con error tapado, F2 ~10 toques), medido y fuera del alcance (Reserva desde el mail). A (Dani): texto, hipótesis de cognición o valor, se prueba en las 2 campañas del concierge. |
| [Loops / adquisición](M7-Metricas/05-loops-adquisicion.md) | ✅ definido | Loop de aprendizaje (campaña → ve qué trajo → aprende → la siguiente mejor), no de crecimiento. La lista vieja es finita (~2.489) y se agota: después vienen los clientes actuales, trabajo futuro que Juan le cotiza aparte a Dani. Canal: mail propio, $ 0; riesgo: depender de Resend y de la reputación del dominio. |

### M8 · Comunicación · 100 % · leer
¿Cómo lo hacemos pasar? → entrega: La propuesta y el sí

| Concepto | Estado | Resumen |
|---|---|---|
| [Storytelling](M8-Comunicacion/01-storytelling.md) | ✅ definido | Pitch (A): tus campañas de mails, armadas por vos, para el grupo que elijas, y sabiendo cuántos clientes te trajo cada una. Historia: ~2.500 clientes viejos → 2 de 497 volvieron y cada cambio se pide (> 3/mes) → Dani arma la campaña solo en 15 min → 0 pedidos y sabe qué le trajo cada campaña para armar mejor la siguiente; se paga sola. |
| [Propuesta](M8-Comunicacion/02-propuesta.md) | ✅ definido | Respuesta: una sección de campañas en DEB Salón donde Dani arma solo, por grupo, y ve qué trajo cada una; ~2 semanas; cierra el trabajo de campañas que viene desde septiembre (sin precio aparte). Argumentos: impacto, riesgo de no hacerlo, factibilidad. Now 2 semanas · Next si funciona · Later según el veredicto. Qué no: otros canales, clientes actuales (aparte), diseño libre, la reserva, pasarse del cupo. |
| [Pedido al cliente](M8-Comunicacion/03-pedido-al-cliente.md) | ✅ definido | Tres pedidos a Dani: 1) cada cuánto puede un cliente recibir otro beneficio (si no, 6 meses) · 2) acordar que el éxito es lanzar su primera campaña solo y ver qué le trajo · 3) marcar los nombres sin género (~15 %) al armar la primera. No se le pide tiempo de prueba: se le entrega un tutorial en PDF. |
| [Negociación y expectativas](M8-Comunicacion/04-negociacion.md) | ✅ definido | Decide Dani, influyen las profesionales, ejecuta Juan, puede bloquear Resend (cupo). BATNA de Juan: seguir armando a mano; de Dani: mailing externo que no se integra con su sistema ni sus clientes. Dos temas: el '10 de cada 100' (interés: que valga la pena → ve turnos y si se pagó sola) y el descanso entre beneficios (meses flexibles). Innegociables: link de baja, no exportar mails, cupo, no prometer cuántos vuelven. Recap por WhatsApp. |
<!-- indice:fin -->
