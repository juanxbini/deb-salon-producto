---
concepto: blueprint
modulo: M6
estado: ok
resumen: "A) Dani ve a cuántos les toca → elige el plazo → prende · B) cada día: ¿volvió? → ¿excluido? → ¿hay lugar? → sale el recordatorio · C) resultados por mensaje"
actualizado: 2026-12-18
---

# Blueprint

> **Qué es:** El flujo con sus estados de carga, vacío y error.
> **Módulo:** M6 · Definición · ¿Qué se construye exactamente?
> **Viene de:** [User stories](04-user-stories.md) · [Criterios Gherkin](05-criterios-gherkin.md)
> **Alimenta:** [Preguntas abiertas](08-preguntas-abiertas.md)

## Desarrollo

### A. Dani lo prende

1. Abre la configuración de «Ya te toca volver». **CARGA:** se ve el esqueleto de la pantalla. **ERROR:** «No se pudo cargar», con reintentar.
2. Elige los días (propuesta: 60) y ve a cuántos les tocaría ahora. **VACÍO:** «Hoy no hay nadie para recordar».
3. Guarda. **ERROR:** plazo menor al mínimo → le dice cuál es y vuelve al paso 2. **ERROR:** sin conexión → conserva lo escrito y vuelve al paso 3.
4. **ÉXITO:** queda prendido y sale desde el próximo envío.

### B. Cada día, solo

1. ¿Recibió el aviso y se cumplió el plazo? No → espera.
2. ¿Volvió o tiene turno? Sí → no recibe; arranca de cero cuando le toque.
3. ¿Ya recibió el recordatorio? Sí → no recibe.
4. ¿Tiene alguna exclusión? Sí → no recibe, y se ve el motivo.
5. ¿Queda lugar en el máximo del día, después de los avisos? No → espera a mañana.
6. Sale. **ERROR:** falló el envío → se reintenta con las reglas de hoy.

### C. Resultados

1. Dani elige el mes. **CARGA** mientras busca.
2. Ve aviso y recordatorio por separado, y los recuperados. **VACÍO:** «Todavía no salió ningún recordatorio».

## Decisión

Aprobado por Juan el 18 dic 2026, para el recordatorio. El mensaje de regreso tiene su [definición aparte](regreso/definicion.md).

## Evidencia

- Criterios Gherkin. 
- FigJam: https://www.figma.com/board/wPOiQJjpdDjLv9HsNmsNpP (A: Dani prende un mensaje · B: qué pasa cada día; incluyen el mensaje de regreso).

## Preguntas abiertas

- Ninguna.
