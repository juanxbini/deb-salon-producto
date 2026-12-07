---
concepto: friccion
modulo: M7
estado: ok
resumen: "Tocar → reservar: 1 de 10. Fricciones F1–F4 de la reserva, guardadas."
actualizado: 2026-12-07
---

# Cuello de botella

> **Qué es:** La mayor caída relativa. Causa: interacción, cognición o valor.
> **Módulo:** M7 · Métricas · ¿Funciona? ¿Dónde se pierde la gente?
> **Viene de:** [Evento por paso](03-eventos.md)
> **Alimenta:** [Storytelling](../M8-Comunicacion/01-storytelling.md)

## Desarrollo

**Dónde se pierde la gente:** la mayor caída relativa medible es **tocar → reservar (10 → 1)**.

Los 10 que tocaron (consulta del 6 dic):
- 1 volvió, 1 se dio de baja y **8 no reservaron**.
- **5 de esos 8 tocaron 2 o 3 veces:** es interés real que se frenó en la reserva.
- 9 tocaron en el primer mail y 1 en el recordatorio.
- A 7 les llegó "Tocó y no reservó" y ninguno reservó después.

La métrica dice dónde, no por qué. Tres causas posibles (M7): **interacción** (la reserva confunde o falla), **cognición** (no se entiende el beneficio) o **valor** (no hay horarios o el precio no alcanza).

**Recorrido de la reserva** (6 dic, en local, tamaño celular, contacto de prueba de DEB Salón):

| # | Fricción | Tipo |
|---|---|---|
| F1 | El "Reservar" del aviso del beneficio lleva a la lista de profesionales, no a la reserva | Interacción |
| F2 | Camino de ~10 toques; hay que elegir profesional antes de ver horarios | Interacción y cognición |
| F3 | El teléfono es obligatorio y en el celular el error queda tapado: parece que "Confirmar" no hace nada | Interacción |
| F4 | La casilla de novedades por WhatsApp viene tildada | Consentimiento |

Lo que funciona bien: el precio con descuento en cada servicio, el aviso de "Sin el beneficio", los datos precargados.

**Hipótesis más fuerte:** F3. Se mide barato: si el backend no recibió ningún intento de reserva de esas personas, se quedaron antes de confirmar.

## Decisión

Juan guardó F1 a F4 para después (6 dic 2026): se arreglan en una rama `fix/` aparte. Primero se sigue con el producto.

## Evidencia

Consulta de los 10 que tocaron y recorrido del 6 dic. Origen: `backend/docs/tandas-mails-producto.md` §3.

## Preguntas abiertas

¿Había horarios que sirvieran en producción? (causa de valor; se le pregunta a Dani)
