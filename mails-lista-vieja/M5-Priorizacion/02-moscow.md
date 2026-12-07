---
concepto: moscow
modulo: M5
estado: ok
resumen: Must 15 días · Should 6 · Could 8 · Won't 3,5.
actualizado: 2026-12-07
---

# MoSCoW / RICE

> **Qué es:** Must, Should, Could, Won't. Cada pieza cuelga de un KR o no entra.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Piezas candidatas](01-piezas.md)
> **Alimenta:** [Must (≤ 60 %)](03-must.md)

## Desarrollo

Método del M5: **MoSCoW**, con la regla de que los Must sean ≤ 60 % del esfuerzo. Cada pieza pasa por "¿y si no la hiciéramos?" y se cuelga del OKR. El esfuerzo está en días de desarrollo: es una estimación de Claude, con confianza media, y la ajusta Juan.

| # | Pieza (de la spec) | Cuelga de | ¿Y si no la hiciéramos? | Días | MoSCoW |
|---|---|---|---|---|---|
| 1 | La tanda: nombre, estados (borrador, activa, pausada, terminada) y lote diario por tanda | KR1 | No hay herramienta | 4 | **Must** |
| 2 | Elegir a quiénes por género, con un máximo | KR1 | Dani no puede probar su primera idea | 2 | **Must** |
| 3 | Asignar género a los "sin definir" (se guarda en el contacto) | KR1 | El filtro deja afuera a muchos | 2 | **Must** |
| 4 | Beneficio por tanda, elegido de Beneficios | KR1, KR2 | Un solo beneficio para todos: el problema de hoy | 1 | **Must** |
| 5 | Textos editables del primer mail, con los datos automáticos y su validación | KR1 | Dani no puede redactar según lo que busca | 2 | **Must** |
| 6 | Vista previa y mail de prueba | KR1, KR3 | Dani manda a ciegas: riesgo de un error frente a cientos | 1,5 | **Must** |
| 7 | Embudo de la tanda: recibieron → abrieron → tocaron → reservaron → vinieron | NSM | Sin resultado medido no hay NSM | 2 | **Must** |
| 8 | Una persona está en una sola tanda en marcha | KR3 | Mails cruzados y cansancio | 0,5 | **Must** |
| 9 | Editar los otros 3 mails (por ahora van con los textos de hoy) | KR1 | Salen igual, con el texto actual | 1 | Should |
| 10 | "Lo que dejó": cobrado, costo del beneficio y retorno | Guardia de plata | Se calcula a mano | 1,5 | Should |
| 11 | Descanso de 30 días entre tandas para la misma persona (P2) | KR3 | Riesgo de cansancio, recién desde la 2.ª tanda | 0,5 | Should |
| 12 | Proyección contra el límite de Resend al prender (el límite ya está hecho) | KR3 | Dani no sabe cuánto tarda en salir | 1 | Should |
| 13 | Lo enviado hasta hoy como "Tanda 1" | KR2 (línea base) | No hay con qué comparar | 1 | Should |
| 14 | Pausa automática si suben los rebotes o las quejas | KR3 | Lo vigila Juan a mano | 1 | Should |
| 15 | Resultados por grupo (género, zona…) | Aprendizaje | Se compara tanda contra tanda | 1 | Could |
| 16 | Ventana "A quiénes les llega", con sacar personas | KR1 | Dani confía en el filtro | 2 | Could |
| 17 | Dos asuntos | Aprendizaje | Con ~500 por tanda y 1 % que vuelve, las reservas no alcanzan para decidir: solo serviría para aperturas | 2 | Could |
| 18 | Resto de la ventana: reservas por día, con quién, "Para seguir", pestaña Personas | Aprendizaje | Se ve en la agenda | 2,5 | Could |
| 19 | El segundo rebote por casilla llena cuenta como permanente | KR3 | Algún rebote de más | 0,5 | Could |
| 20 | Otros filtros: interés, zona, beneficio ya recibido, última visita | KR1 | Depende de datos que quizás no existen (P6) | 3 | **Won't (por ahora)** |
| 21 | Casilla "Incluir a los que ya son clientes" | — | Choca con un boundary de la etapa 4: los clientes actuales van por WhatsApp | 0,5 | **Won't** |

**Totales:** Must 15 días (46 %) ✔ ≤ 60 % · Should 6 (18 %) · Could 8 (25 %) · Won't 3,5 (11 %). Total: 32,5 días.

## Decisión

Aprobado por Juan el 6 dic 2026 (etapa 5). Must 15 días (46 %) ✔ ≤ 60 %.

## Evidencia

Los días son una estimación de Claude, con confianza media; la ajusta Juan en la [estimación](07-estimacion.md). Origen: `backend/docs/tandas-mails-producto.md` §Etapa 5.

## Preguntas abiertas
