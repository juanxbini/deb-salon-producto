---
concepto: moscow
modulo: M5
estado: ok
resumen: "Must 6,5 d (35 % del alcance) · Should 9,5 · Could 2,5 · Won't 5,5 (estimación de Claude). El recordatorio es Must; el mensaje de regreso, Should"
actualizado: 2026-12-18
---

# MoSCoW / RICE

> **Qué es:** Must, Should, Could, Won't. Cada pieza cuelga de un KR o no entra.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Piezas candidatas](01-piezas.md)
> **Alimenta:** [Must (≤ 60 %)](03-must.md)

## Desarrollo

| # | Pieza | Días | MoSCoW |
|---|---|---|---|
| 1 | Guardar qué número de mensaje es cada envío (migración) | 1 | Must |
| 2 | Regla del recordatorio: a los días que elija Dani (propuesta: 60 desde el aviso), uno solo, con las exclusiones de hoy | 2 | Must |
| 3 | Repartir la primera tanda con el tope diario, sin frenar los avisos nuevos | 0,5 | Must |
| 4 | Ajuste en la pantalla: prender el recordatorio y a los cuántos días | 1 | Must |
| 5 | Textos claros: por qué alguien no recibe y qué es «Días mínimos entre dos avisos» | 0,5 | Must |
| 6 | Resultados por mensaje: enviados, reservas, bajas y recuperados por mes | 1,5 | Must |
| 7 | Plantilla del mensaje de regreso aprobada por Meta | 0,5 | Should |
| 8 | Regla del mensaje de regreso: a quién y cuándo, con las exclusiones de hoy | 3 | Should |
| 9 | Beneficio dentro del mensaje de regreso (usa los códigos que ya existen) | 2,5 | Should |
| 10 | Tope de 3 mensajes en total por cliente | 1 | Should |
| 11 | Flujo de n8n del mensaje de regreso | 1 | Should |
| 12 | Mensaje de regreso sin beneficio, por si Dani no lo tiene cargado | 0,5 | Could |
| 13 | Texto propio para el recordatorio | 1 | Could |
| 14 | Alerta automática si suben las bajas | 1 | Could |
| 15 | Que Dani edite los textos de WhatsApp | 2 | Won't |
| 16 | Grupo de control y ROI | 1,5 | Won't |
| 17 | Más de 3 mensajes o pasos a medida | 2 | Won't |
| 18 | Un beneficio por campaña: Dani elige cuál usa cada una | 1,5 | Should |

**Totales:** Must 6,5 · Should 9,5 · Could 2,5 · Won't 5,5. El Must es el 35 % del alcance (sin contar Won't), dentro del límite de 60 %.

**Por qué el regreso es Should y no Must:** nadie lo necesita hasta un tiempo después del recordatorio. Construirlo segundo no le saca nada a ningún cliente, y destraba primero a los 319. Sigue comprometido: su preparación (texto, Meta y beneficio) arranca ya, en paralelo.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- KR1, KR2 y guardias (M4).
- «Los dos en paralelo» (Juan, 18 dic 2026): se prepara en paralelo, se construye en orden.

## Preguntas abiertas

- Ninguna.
