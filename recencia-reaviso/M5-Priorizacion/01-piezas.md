---
concepto: piezas
modulo: M5
estado: ok
resumen: "18 piezas: recordatorio (1 a 6), mensaje de regreso (7 a 12 y 18) e ideas sueltas (13 a 17). Aparte: los 23 que tocaron el botón y no reservaron"
actualizado: 2026-12-18
---

# Piezas candidatas

> **Qué es:** Todo lo que podría tener: spec, maqueta, ideas.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Objetivo (O)](../M4-Estrategia/06-objetivo.md) · [Key Results (KR)](../M4-Estrategia/07-key-results.md) · [KPI / guardias](../M4-Estrategia/08-kpi-guardias.md)
> **Alimenta:** [MoSCoW / RICE](02-moscow.md)

## Desarrollo

| # | Pieza | Cuelga de | Si no la hacemos |
|---|---|---|---|
| 1 | Guardar qué número de mensaje es cada envío (migración) | KR1 y KR2 | La base rechaza el segundo mensaje por la misma visita |
| 2 | Regla del recordatorio: a los días que elija Dani (propuesta: 60 desde el aviso), uno solo, con las exclusiones de hoy | KR1 y KR2 | Los 319 siguen trabados |
| 3 | Repartir la primera tanda con el tope diario, sin frenar los avisos nuevos | KR2 y guardia de calidad | Salen unos 200 de golpe, o tapan a los avisos del día |
| 4 | Ajuste en la pantalla: prender el recordatorio y a los cuántos días | KR2 | Cada cambio pasa por Juan |
| 5 | Textos claros: por qué alguien no recibe y qué es «Días mínimos entre dos avisos» | Problema (M2) | Dani vuelve a creer que ese ajuste repite avisos |
| 6 | Resultados por mensaje: enviados, reservas, bajas y recuperados por mes | North Star y guardias | No se puede saber si funciona |
| 7 | Plantilla del mensaje de regreso aprobada por Meta | KR1 | No hay mensaje de regreso |
| 8 | Regla del mensaje de regreso: a quién y cuándo, con las exclusiones de hoy | KR1 | El que se fue solo recibe el mismo texto repetido |
| 9 | Beneficio dentro del mensaje de regreso (usa los códigos que ya existen) | KR1 | El mensaje no da un motivo para volver |
| 10 | Tope de 3 mensajes en total por cliente | Guardia de bajas | Se puede cansar a la gente |
| 11 | Flujo de n8n del mensaje de regreso | KR1 | No se manda |
| 12 | Mensaje de regreso sin beneficio, por si Dani no lo tiene cargado | KR1 | Sin beneficio no sale el regreso |
| 13 | Texto propio para el recordatorio | KR1 | Se repite el del primer aviso |
| 14 | Alerta automática si suben las bajas | Guardia de bajas | Hay que mirarlo en la pantalla |
| 15 | Que Dani edite los textos de WhatsApp | Ninguno | Meta tiene que aprobar cada cambio |
| 16 | Grupo de control y ROI | Ninguno | Queda afuera por boundary |
| 17 | Más de 3 mensajes o pasos a medida | Ninguno | Contradice el tope |
| 18 | Un beneficio por campaña: Dani elige cuál usa cada una | KR1 | Cambiar el beneficio del regreso también cambia el de los mails |

**Aparte:** los 23 que tocaron el botón y no reservaron. Es un problema de la reserva, no de los avisos.

## Decisión

Aprobado por Juan el 18 dic 2026.

## Evidencia

- **Pieza 1:** el índice único `idx_campania_envios_dedupe` (campaña + cliente + turno de origen; migraciones 016 y 020) no deja guardar un segundo envío por la misma visita. Cambiar solo la regla no alcanza.
- **Pieza 9:** `beneficio_codigos.origen` ya admite `whatsapp`, pero `idx_beneficios_un_activo` permite **un solo beneficio activo por empresa** (migración 023).
- Textos `winback_regreso` y `winback_regreso_simple`: escritos en la rama congelada `feature/campanias`.

## Preguntas abiertas

- Ninguna.
