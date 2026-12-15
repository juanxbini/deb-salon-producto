---
concepto: blueprint
modulo: M6
estado: ok
resumen: "A) Nueva → grupo → beneficio → primer mail → prueba → prender = Activa (si algo falla, avisa y vuelve a ese paso) · B) embudo → lo que dejó → ¿se pagó sola? → Dani decide la siguiente."
actualizado: 2026-12-15
---

# Blueprint

> **Qué es:** El flujo con sus estados de carga, vacío y error.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

Un blueprint por flujo (M6, U3).

### Flujo A · Armar y prender una campaña (US1–US8)

```
Menú "Campañas de mail"
  └ Lista de campañas ── [VACÍO] "Todavía no armaste ninguna campaña" + Nueva
      └ Nueva campaña
         1. Grupo: género + máximo ── [CARGA] "Contando…"
            ◇ ¿entra alguien? ── no → [ERROR] "No entra nadie: probá otro grupo"
            ◇ ¿hay sin género? ── sí → "N quedan afuera · Marcarlos"
                                         └ US2: marcar por nombre → vuelve al paso 1, recontado
            · los que están en otra campaña activa quedan afuera, y se ve cuántos (US8)
            · cupo a la vista: "te quedan N · tarda ~D días" (US11)
         2. Beneficio ── aviso: "N ya recibieron este beneficio"
            ◇ ¿hay tope cargado? ── no → [ERROR] "Fijá el tope por persona"
            ◇ ¿supera el tope? ── sí → [ERROR] "Bajalo a X o menos"
         3. Primer mail
            ◇ ¿campos completos y con {beneficio}? ── no → [ERROR] marca el campo
         4. Vista previa → "Mandarme una prueba"
            ◇ ¿salió la prueba? ── no → [ERROR] "No se pudo mandar, reintentá" (no gasta nada)
         5. Prender
            ◇ ¿completa? ── no → [ERROR] "Falta: grupo / beneficio / texto" → lleva al paso
            ✔ [ÉXITO] "Activa · mañana sale el primer lote de N"
      Activa ⇄ Pausada (pausar frena todo) → Terminada
```

### Flujo B · Ver qué trajo (US9–US10)

```
Lista de campañas → una campaña
  └ Embudo ── [CARGA] skeleton · [VACÍO] "Todavía no salió ningún mail"
      recibieron → abrieron → tocaron → reservaron → vinieron
  └ Lo que dejó
      ◇ ¿terminó?
         no, sin vueltas → "Todavía no trajo a nadie" (sin veredicto)
         no, con vueltas → turnos y cobrado hasta hoy
         sí → ✔ turnos · cobrado · costo del beneficio · "Se pagó sola: sí / no"
  └ Decisión de Dani: repetir o cambiar grupo, tono o beneficio → Flujo A
```

### Pregunta de oro (¿falta información en algún punto?)

1. El género no existe todavía → T1, primera en el roadmap.
2. El número del tope → P8 (Dani); mientras falte, el flujo frena con un error recuperable.
3. "Vinieron" y "cobrado" se unen por el código de beneficio de un solo uso (C3): quien vuelve sin usarlo no se cuenta → pregunta abierta para el M7.

Gate de la PE6: 2 errores + 1 carga o vacío ✔ (6 errores, 2 cargas, 2 vacíos); cada criterio Gherkin es un camino del flujo ✔.

## Decisión

Juan, 11 dic 2026: aprobados los dos flujos, como están en FigJam.

## Evidencia

FigJam: https://www.figma.com/board/BeFWuaj0SC4tn0onrpXLBH (dos diagramas: Flujo A y Flujo B).

## Preguntas abiertas

- ¿Cómo se cuenta a quien vuelve sin usar el código? (M7)
