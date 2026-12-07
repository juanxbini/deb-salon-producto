---
concepto: raiz
modulo: M2
estado: ok
resumen: "La lista se trata como un solo grupo con un solo mensaje y beneficio; Dani no puede ver ni armar grupos (el primero: género) ni cambiar el tono sin Juan. Confirmado por lo que observó Juan."
actualizado: 2026-12-07
---

# Problema raíz

> **Qué es:** El problema de fondo. Lo confirma el cliente, no el equipo.
> **Módulo:** M2 · Problema · ¿Qué problema vale resolver?
> **Viene de:** [5 porqués](02-5-porques.md)
> **Alimenta:** [JTBD](04-jtbd.md) · [Criterio de éxito](05-criterio-exito.md)

## Desarrollo

> **El sistema trata a toda la lista como un solo grupo, con un solo mensaje, un solo beneficio y una sola secuencia. Dani no tiene cómo ver qué grupos hay (el primero que necesita es el género) ni armar uno con su propio tono, texto y beneficio sin pasar por Juan.**

Sale de los [5 porqués](02-5-porques.md): las tres respuestas del porqué 4 convergen acá. Explica el síntoma (Dani le escribe a Juan para personalizar los mails) y, si se resuelve, Dani deja de escribir: es el [outcome](../M3-Validacion/01-outcome.md).

Tiene dos partes:
1. **Falta de grupos:** no hay forma de partir la lista en grupos con sentido para Dani (los filtros no alcanzan; no hay género) ni de ver cuánta gente tiene cada uno.
2. **Falta de autonomía:** el tono, el texto y la estructura del mensaje los cambia solo Juan. El beneficio ya lo puede editar Dani, pero hay uno solo activo: no puede tener uno por grupo.

Corrección del 7 dic 2026 (entrevista): el beneficio en sí no era el dolor; lo es **a quién va** y **cómo le habla**. Ver la [síntesis](entrevistas/sintesis.md).

## Decisión

Juan, 7 dic 2026: se acepta como candidato. Queda en borrador hasta que Dani lo confirme en la entrevista.

**Confirmado** (Juan, 7 dic 2026): Juan respondió la entrevista por Dani, con lo que ya observó de su comportamiento ([respuestas](entrevistas/2026-12-07-juan.md)). Deja de ser riesgo aceptado; el hito de la entrevista en persona ya no bloquea el M5.

Antes, **riesgo aceptado** (Juan, 7 dic 2026, gate del M2): se sigue al M3 y M4 sin la confirmación de Dani. **Hito:** la [entrevista](entrevistas/guia.md) se hace el **8 dic 2026** (Juan se reúne con Dani), antes de cerrar el M5; si Dani dice otra cosa, se corrige hacia atrás y queda en la bitácora.

## Evidencia

- Observado por Juan ([síntesis](entrevistas/sintesis.md)): Dani pide cambiar a quién va y el tono (P2); no sabe cuánta gente hay en cada grupo y Juan lo averigua con SQL (P4); el primer grupo es el género (P3); cada grupo lleva otro beneficio (P5).
- Datos: ni la lista vieja ni la ficha de cliente tienen género; la lista vieja solo tiene nombre, apellido, mail y teléfono.

## Preguntas abiertas

- ¿Dani quiere armar las campañas él, o que salgan como él quiere sin pedirlas? (porqué 1b). P6 contó cómo es hoy ("lo cambio yo"), no lo que Dani quiere: pasa al M3 como candidato a [supuesto más riesgoso](../M3-Validacion/03-supuesto-riesgoso.md).
- Grupos además del género y "no repetir campañas": Dani todavía no lo sabe (P3). Los datos del sistema viejo pueden abrir más (P11).
