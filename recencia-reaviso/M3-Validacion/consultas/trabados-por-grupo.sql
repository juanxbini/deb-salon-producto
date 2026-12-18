-- Trabados de «Ya te toca volver» por grupo: ¿vieron el aviso? ¿hicieron clic? ¿hace cuánto?
-- Producto: recencia-reaviso · concepto: M2-Problema/02-5-porques.md (porqué 2) · 18 dic 2026
--
-- SOLO LECTURA: una sola sentencia SELECT. Se puede pegar en el editor SQL de Railway.
--
-- Trabado = mismo criterio que la parte C de linea-base-primer-aviso.sql: su último aviso de
-- recencia salió (enviado, entregado o leído), no creó ningún turno no cancelado después,
-- no tiene baja y su ficha no está unificada en otra.
--
-- Grupos según su ÚLTIMO aviso:
--   1. No lo leyó      → estado enviado o entregado y sin clic.
--   2. Clic sin reserva → tocó el botón y no reservó (quiso y algo lo frenó).
--   3. Lo leyó, sin clic → estado leído y no tocó el botón.
-- Ojo: quien tiene apagadas las confirmaciones de lectura en WhatsApp nunca figura «leído»,
-- así que el grupo 1 incluye a algunos que sí lo vieron (es un techo, no un número exacto).
--
-- Columnas: grupo · aviso hace 0–30 · 31–60 · 61–90 · más de 90 · total.

SELECT grupo,
       COUNT(*) FILTER (WHERE dias <= 30)              AS "0-30 días",
       COUNT(*) FILTER (WHERE dias BETWEEN 31 AND 60)  AS "31-60 días",
       COUNT(*) FILTER (WHERE dias BETWEEN 61 AND 90)  AS "61-90 días",
       COUNT(*) FILTER (WHERE dias > 90)               AS "+90 días",
       COUNT(*)                                        AS total
FROM (
  WITH ctx AS (
    SELECT ca.id AS campania_id, ca.empresa_id
    FROM campanias ca
    JOIN empresas em ON em.id = ca.empresa_id
    WHERE ca.tipo = 'recencia' AND em.nombre ILIKE 'deb%'
  ),
  ult AS (
    SELECT DISTINCT ON (e.cliente_id)
           e.cliente_id, e.empresa_id, e.enviado_at, e.estado, e.primer_clic_at
    FROM campania_envios e
    JOIN ctx ON ctx.campania_id = e.campania_id AND ctx.empresa_id = e.empresa_id
    WHERE e.estado IN ('enviado', 'entregado', 'leido') AND e.enviado_at IS NOT NULL
    ORDER BY e.cliente_id, e.enviado_at DESC
  )
  SELECT CASE
           WHEN u.primer_clic_at IS NOT NULL THEN '2. Clic sin reserva'
           WHEN u.estado = 'leido'           THEN '3. Lo leyó, sin clic'
           ELSE                                   '1. No lo leyó'
         END AS grupo,
         CURRENT_DATE - (u.enviado_at AT TIME ZONE 'America/Argentina/Buenos_Aires')::date AS dias
  FROM ult u
  JOIN clientes c ON c.id = u.cliente_id AND c.empresa_id = u.empresa_id
  WHERE c.marketing_baja_at IS NULL
    AND c.unificada_en IS NULL
    AND NOT EXISTS (
      SELECT 1 FROM turnos t
      WHERE t.empresa_id = u.empresa_id AND t.cliente_id = u.cliente_id
        AND t.estado <> 'cancelado' AND t.created_at > u.enviado_at
    )
) x
GROUP BY grupo
ORDER BY grupo
