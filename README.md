# DEB Salón · Trabajo de producto

Este repositorio guarda la **definición de producto** de las funcionalidades de DEB Salón antes de programarlas: qué problema resuelven, para quién, qué se construye primero, cómo se mide y qué se le propone al cliente. El código vive en otros repositorios (backend y frontend); acá vive **el porqué y el qué**.

Se trabaja con un proceso de Product Management en 8 módulos (el del curso de Product Manager de Coderhouse), con la skill `/producto` de Claude Code: un archivo por concepto, cada etapa cerrada con una aprobación y un mapa que muestra cuánto está definido.

## Productos

| Producto | Estado | Dónde |
|---|---|---|
| **Campañas de mails a la lista vieja (v2)** | ✅ Definido (M1–M8) · backlog en Jira · listo para desarrollar | [`mails-lista-vieja-v2/`](mails-lista-vieja-v2/README.md) |
| Tandas de mails a la lista vieja (v1) | Reemplazado por la v2; queda como dato y para comparar | [`mails-lista-vieja/`](mails-lista-vieja/README.md) |
| Reserva desde el mail | Problema a futuro: entre tocar el botón del mail y reservar se pierden 9 de cada 10 | rama [`reserva-desde-mail`](https://github.com/juanxbini/deb-salon-producto/tree/reserva-desde-mail) |

## Campañas de mails a la lista vieja (v2)

Una sección dentro de DEB Salón donde Dani, el dueño, **arma, manda y mide sus propias campañas de mails** a los clientes que dejaron de venir: elige el grupo (empezando por género), el beneficio y el texto, la prende y ve qué le trajo cada una, sin pedírsela a nadie.

- **Problema:** hoy solo se puede armar una campaña fija para toda la lista, y cada cambio pasa por un pedido (más de 3 por mes). La primera tanda (noviembre 2026) trajo 2 de 497.
- **North Star:** campañas por mes que Dani lanza solo y que terminan con su resultado medido (hoy 0).
- **OKR Q1 2027:** KR1 campañas que lanza solo, 0 → 2 · KR2 pedidos de cambio, > 3/mes → 0 en marzo.
- **MVP:** 11 historias imprescindibles (Must) + 1 tarea, en 2 sprints de 1 semana (9,75 días).

### Enlaces útiles

| Qué | Enlace |
|---|---|
| **Backlog en Jira** (espacio "Campañas Mails DEB", clave `MAILS`) | https://juanxbini.atlassian.net/jira/software/projects/MAILS/list |
| Backlog en CSV (lo que se importó a Jira) | [`mails-lista-vieja-v2/jira/backlog.csv`](mails-lista-vieja-v2/jira/backlog.csv) |
| Backlog refinado (sprints, dependencias, Definition of Ready) | [`M5-Priorizacion/05-backlog.md`](mails-lista-vieja-v2/M5-Priorizacion/05-backlog.md) |
| Historias de usuario | [`M6-Definicion/04-user-stories.md`](mails-lista-vieja-v2/M6-Definicion/04-user-stories.md) |
| Criterios de aceptación (Gherkin) | [`M6-Definicion/05-criterios-gherkin.md`](mails-lista-vieja-v2/M6-Definicion/05-criterios-gherkin.md) |
| Requisitos no funcionales | [`M6-Definicion/06-requisitos-no-funcionales.md`](mails-lista-vieja-v2/M6-Definicion/06-requisitos-no-funcionales.md) |
| Blueprint (flujos en FigJam) | https://www.figma.com/board/BeFWuaj0SC4tn0onrpXLBH |
| Métricas y embudos | [`M7-Metricas/`](mails-lista-vieja-v2/M7-Metricas/) |
| **Propuesta para Dani** (PDF, 10 páginas) | [`M8-Comunicacion/propuesta-dani.pdf`](mails-lista-vieja-v2/M8-Comunicacion/propuesta-dani.pdf) |
| Mapa del producto (cuánto está definido; abre solo con la cuenta de Juan) | https://claude.ai/artifact/AZDpPVmJnHqRSgpE9hFgvS |
| Bitácora de decisiones, con fecha | [`bitacora.md`](mails-lista-vieja-v2/bitacora.md) |
| Índice completo de conceptos | [`mails-lista-vieja-v2/README.md`](mails-lista-vieja-v2/README.md) |

### Pendiente

- Decidir si el veredicto del experimento de validación sale de lo que la sección registre en las 2 primeras campañas de Dani ([`M3-Validacion/05-experimento.md`](mails-lista-vieja-v2/M3-Validacion/05-experimento.md)).
- Presentarle la propuesta a Dani y acordar los 3 pedidos (cada cuánto otro beneficio, qué es el éxito, marcar los nombres sin género).
- Cargar la key de Resend en Railway para que la sección muestre el cupo real (US11).

## Cómo está organizado cada producto

```
<producto>/
├── README.md            qué es, módulo actual, próximo paso e índice (generado)
├── M1-Actores/          quién usa, decide, paga y puede frenar
├── M2-Problema/         del pedido al problema de fondo (5 porqués, JTBD, entrevistas)
├── M3-Validacion/       outcome, hipótesis, supuesto más riesgoso, experimento
├── M4-Estrategia/       visión, pilares, límites, North Star, OKR, guardias
├── M5-Priorizacion/     piezas, MoSCoW, roadmap, backlog, dependencias, estimación
├── M6-Definicion/       PRD, alcance, historias, Gherkin, NFR, blueprint, preguntas
├── M7-Metricas/         AARRR, embudos, eventos, cuello de botella, loops
├── M8-Comunicacion/     storytelling, propuesta, pedido al cliente, negociación
├── jira/backlog.csv     el backlog para importar en Jira
├── bitacora.md          las decisiones, con fecha
└── mapa.html            el mapa del producto (generado, no se edita a mano)
```

Cada archivo de concepto tiene el mismo formato: **qué es**, de dónde viene, a qué alimenta, **Desarrollo**, **Decisión** (quién aprobó y cuándo), **Evidencia** y **Preguntas abiertas**. El estado (`ok`, `borrador`, `riesgo`, `falta`) y el resumen de su encabezado son los que alimentan el mapa.

## Ramas

Cada producto tiene su rama; `main` guarda la v1 para comparar.

- [`mails-lista-vieja-v2`](https://github.com/juanxbini/deb-salon-producto/tree/mails-lista-vieja-v2): campañas de mails (v2).
- [`reserva-desde-mail`](https://github.com/juanxbini/deb-salon-producto/tree/reserva-desde-mail): reserva desde el mail.
- [`main`](https://github.com/juanxbini/deb-salon-producto/tree/main): v1 de las tandas.
- [Ya te toca volver: segundo aviso](recencia-reaviso/README.md)
