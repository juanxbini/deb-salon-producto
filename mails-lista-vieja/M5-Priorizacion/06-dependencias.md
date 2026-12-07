---
concepto: dependencias
modulo: M5
estado: ok
resumen: "Límite de mails y \"ya es cliente\" en develop, no en main · P1 de Dani. Frenan el primer uso, no el desarrollo."
actualizado: 2026-12-06
---

# Dependencias

> **Qué es:** De código, datos, terceros y cliente: qué bloquea qué.
> **Módulo:** M5 · Priorización · ¿Qué va primero?
> **Viene de:** [Roadmap](04-roadmap.md)
> **Alimenta:** [PRD: contexto](../M6-Definicion/01-prd-contexto.md)

## Desarrollo

| Dependencia | Tipo | Estado (6 dic) | Bloquea |
|---|---|---|---|
| Límite de mails (`feature/limite-mails`) | Código | En develop, **no en main** | El primer uso en producción (US6, US1b), no el desarrollo |
| "Ya es cliente" (`fix/lista-vieja-ya-clientes`) | Código | En develop, **no en main** | El primer uso en producción (US2) |
| P1: qué beneficio para cada grupo | Cliente (Dani) | Abierta | El primer uso |
| Aperturas en Resend | Terceros | Hechas (6 dic) | — |

## Decisión

Límite de mails y "ya es cliente" en develop, no en main · P1 de Dani. Frenan el primer uso, no el desarrollo.

## Evidencia

Migrado el 6 dic 2026 desde `backend/docs/tandas-mails-producto.md §Etapa 5 y §Refinamiento`.

## Preguntas abiertas
