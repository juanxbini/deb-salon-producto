---
producto: "Ya te toca volver: segundo aviso"
una_linea: "Que «Ya te toca volver» pueda volver a avisarle, con tope, a quien no respondió el primer aviso y sigue sin volver."
cliente: DEB Salón
modo: funcionalidad
cursado_hasta: m8
modulo_actual: m2
actualizado: 2026-12-18
artifact_slug: ""
artifact_url: ""
---

# Ya te toca volver: segundo aviso

**Próximo paso:** Juan corre [trabados-por-grupo.sql](M3-Validacion/consultas/trabados-por-grupo.sql) en prod (solo lectura) → cerrar el porqué 2 por grupo y seguir con el porqué 3.

**Origen:** pedido de Dani del 18 dic 2026 (texto armado con ChatGPT leyendo la pantalla de Campañas).

<!-- indice:inicio -->
**17 % definido** · mapa: `mapa.html`

### M1 · Actores · 100 %
¿Quiénes están en juego? → entrega: Actores y riesgos

| Concepto | Estado | Resumen |
|---|---|---|
| [Producto en una línea](M1-Actores/01-producto-en-una-linea.md) | ✅ definido | Un nuevo contacto, con tope, a los clientes que ignoraron el primer «Ya te toca volver» y siguen sin volver, para recuperar 1 de cada 10 sin cansar a nadie |
| [Actores](M1-Actores/02-actores.md) | ✅ definido | Dani usa, decide y paga · los trabados reciben (319 hoy + ~50–65 por mes) · Meta puede bloquear (calidad del número, tope de marketing) · los clientes con turno dependen del mismo número · profesionales atienden · Juan construye |
| [Poder × interés](M1-Actores/03-poder-interes.md) | ✅ definido | Gestionar de cerca: Dani · mantener satisfecho: Meta · monitorear con guardias: trabados y clientes con turno · informados: profesionales · Juan opera |
| [Riesgos de entrada](M1-Actores/04-riesgos.md) | ✅ definido | Principal: R1, los trabados convierten menos del 10 % porque ya ignoraron un aviso · además: crédito falso (31 % vuelve solo), bajas y calidad del número, tope de Meta, costo (bajo: ~USD 20 por tanda) |

### M2 · Problema · 21 % · **acá estamos**
¿Qué problema vale resolver? → entrega: Problema raíz

| Concepto | Estado | Resumen |
|---|---|---|
| [Pedido = solución](M2-Problema/01-pedido-solucion.md) | ✅ definido | «Que vuelvan a ser elegibles, con un máximo de recordatorios» es una solución; el problema es que los que no responden al primer aviso quedan perdidos para la campaña |
| [5 porqués](M2-Problema/02-5-porques.md) | ✏️ borrador | En curso: porqué 1 (no hay campaña para el que se fue) · porqué 2 por grupo: no lo leyó, clic sin reserva, posterga, se fue (falta la consulta) |
| [Problema raíz](M2-Problema/03-problema-raiz.md) | ⬜ falta |  |
| [JTBD](M2-Problema/04-jtbd.md) | ⬜ falta |  |
| [Criterio de éxito](M2-Problema/05-criterio-exito.md) | ⬜ falta |  |
| [Alternativas](M2-Problema/06-alternativas.md) | ⬜ falta |  |
| [Propuesta de valor](M2-Problema/07-propuesta-valor.md) | ⬜ falta |  |

### M3 · Validación · 17 %
¿Es real? ¿Lo resolvemos? → entrega: Veredicto

| Concepto | Estado | Resumen |
|---|---|---|
| [Outcome](M3-Validacion/01-outcome.md) | ✅ definido | Vuelven los ya avisados que siguen sin volver: ≥ 10 % de reservas a 14 días del nuevo contacto, con ≤ 4,2 % de bajas · al lado, el control de Dani |
| [Hipótesis de valor](M3-Validacion/02-hipotesis.md) | ⬜ falta |  |
| [Supuesto más riesgoso](M3-Validacion/03-supuesto-riesgoso.md) | ⬜ falta |  |
| [Umbral (antes de mirar)](M3-Validacion/04-umbral.md) | ⬜ falta |  |
| [Experimento o datos](M3-Validacion/05-experimento.md) | ⬜ falta |  |
| [Veredicto](M3-Validacion/06-veredicto.md) | ⬜ falta |  |

### M4 · Estrategia · 0 %
¿Adónde vamos y cómo medimos? → entrega: La vara para medir

| Concepto | Estado | Resumen |
|---|---|---|
| [Visión](M4-Estrategia/01-vision.md) | ⬜ falta |  |
| [Pilares](M4-Estrategia/02-pilares.md) | ⬜ falta |  |
| [Boundaries](M4-Estrategia/03-boundaries.md) | ⬜ falta |  |
| [North Star](M4-Estrategia/04-north-star.md) | ⬜ falta |  |
| [Inputs](M4-Estrategia/05-inputs.md) | ⬜ falta |  |
| [Objetivo (O)](M4-Estrategia/06-objetivo.md) | ⬜ falta |  |
| [Key Results (KR)](M4-Estrategia/07-key-results.md) | ⬜ falta |  |
| [KPI / guardias](M4-Estrategia/08-kpi-guardias.md) | ⬜ falta |  |

### M5 · Priorización · 0 %
¿Qué va primero? → entrega: Must y su orden

| Concepto | Estado | Resumen |
|---|---|---|
| [Piezas candidatas](M5-Priorizacion/01-piezas.md) | ⬜ falta |  |
| [MoSCoW / RICE](M5-Priorizacion/02-moscow.md) | ⬜ falta |  |
| [Must (≤ 60 %)](M5-Priorizacion/03-must.md) | ⬜ falta |  |
| [Roadmap](M5-Priorizacion/04-roadmap.md) | ⬜ falta |  |
| [Backlog refinado](M5-Priorizacion/05-backlog.md) | ⬜ falta |  |
| [Dependencias](M5-Priorizacion/06-dependencias.md) | ⬜ falta |  |
| [Estimación](M5-Priorizacion/07-estimacion.md) | ⬜ falta |  |

### M6 · Definición · 0 %
¿Qué se construye exactamente? → entrega: La spec para construir

| Concepto | Estado | Resumen |
|---|---|---|
| [PRD: contexto](M6-Definicion/01-prd-contexto.md) | ⬜ falta |  |
| [Alcance](M6-Definicion/02-alcance.md) | ⬜ falta |  |
| [Fuera de alcance](M6-Definicion/03-fuera-de-alcance.md) | ⬜ falta |  |
| [User stories](M6-Definicion/04-user-stories.md) | ⬜ falta |  |
| [Criterios Gherkin](M6-Definicion/05-criterios-gherkin.md) | ⬜ falta |  |
| [Requisitos no funcionales](M6-Definicion/06-requisitos-no-funcionales.md) | ⬜ falta |  |
| [Blueprint](M6-Definicion/07-blueprint.md) | ⬜ falta |  |
| [Preguntas abiertas](M6-Definicion/08-preguntas-abiertas.md) | ⬜ falta |  |

### M7 · Métricas · 0 %
¿Funciona? ¿Dónde se pierde la gente? → entrega: Qué evento mide cada paso

| Concepto | Estado | Resumen |
|---|---|---|
| [AARRR](M7-Metricas/01-aarrr.md) | ⬜ falta |  |
| [Funnel del producto](M7-Metricas/02-funnel.md) | ⬜ falta |  |
| [Evento por paso](M7-Metricas/03-eventos.md) | ⬜ falta |  |
| [Cuello de botella](M7-Metricas/04-cuello-de-botella.md) | ⬜ falta |  |
| [Loops / adquisición](M7-Metricas/05-loops-adquisicion.md) | ⬜ falta |  |

### M8 · Comunicación · 0 %
¿Cómo lo hacemos pasar? → entrega: La propuesta y el sí

| Concepto | Estado | Resumen |
|---|---|---|
| [Storytelling](M8-Comunicacion/01-storytelling.md) | ⬜ falta |  |
| [Propuesta](M8-Comunicacion/02-propuesta.md) | ⬜ falta |  |
| [Pedido al cliente](M8-Comunicacion/03-pedido-al-cliente.md) | ⬜ falta |  |
| [Negociación y expectativas](M8-Comunicacion/04-negociacion.md) | ⬜ falta |  |
<!-- indice:fin -->
