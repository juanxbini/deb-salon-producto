-- ¿Cuánta gente tiene apagado el tilde de leído? Calibra el grupo «No lo leyó» de los trabados.
-- Producto: recencia-reaviso · concepto: M2-Problema/02-5-porques.md (porqué 2) · 18 dic 2026
--
-- SOLO LECTURA: una sola sentencia SELECT. Se puede pegar en el editor SQL de Railway.
--
-- Idea: quien reservó dentro de los 14 días o tocó el botón SEGURO vio el mensaje. Si igual
-- figura «enviado» o «entregado» (no «leído»), es porque tiene apagado el tilde de leído.
-- Ese % se usa como estimación para el resto.
--
-- Además separa, en los trabados sin «leído», a los que ni siquiera recibieron el mensaje
-- (estado «enviado», sin «entregado»): esos sí no lo vieron.

SELECT seccion, indicador, valor
FROM (
  WITH ctx AS (
    SELECT ca.id AS campania_id, ca.empresa_id
    FROM campanias ca
    JOIN empresas em ON em.id = ca.empresa_id
    WHERE ca.tipo = 'recencia' AND em.nombre ILIKE 'deb%'
  ),
  env AS (
    SELECT e.id, e.cliente_id, e.empresa_id, e.enviado_at, e.estado, e.primer_clic_at,
           (SELECT MIN(t.created_at) FROM turnos t
             WHERE t.empresa_id = e.empresa_id AND t.cliente_id = e.cliente_id
               AND t.estado <> 'cancelado' AND t.created_at > e.enviado_at) AS volvio_at
    FROM campania_envios e
    JOIN ctx ON ctx.campania_id = e.campania_id AND ctx.empresa_id = e.empresa_id
    WHERE e.estado IN ('enviado', 'entregado', 'leido') AND e.enviado_at IS NOT NULL
  ),
  vistos AS (
    -- Seguro lo vieron: tocaron el botón o reservaron dentro de los 14 días
    SELECT * FROM env
    WHERE primer_clic_at IS NOT NULL
       OR (volvio_at IS NOT NULL AND volvio_at <= enviado_at + INTERVAL '14 days')
  ),
  ult AS (
    SELECT DISTINCT ON (cliente_id) * FROM env ORDER BY cliente_id, enviado_at DESC
  ),
  trab AS (
    SELECT u.* FROM ult u
    JOIN clientes c ON c.id = u.cliente_id AND c.empresa_id = u.empresa_id
    WHERE u.volvio_at IS NULL AND c.marketing_baja_at IS NULL AND c.unificada_en IS NULL
  )
  SELECT 1 AS orden, 'A. Calibración (seguro lo vieron)' AS seccion, 'Avisos que seguro vieron' AS indicador, COUNT(*)::text AS valor FROM vistos
  UNION ALL SELECT 2, 'A. Calibración (seguro lo vieron)', '… figuran leído', COUNT(*) FILTER (WHERE estado = 'leido')::text FROM vistos
  UNION ALL SELECT 3, 'A. Calibración (seguro lo vieron)', '… figuran entregado o enviado (tilde apagado)', COUNT(*) FILTER (WHERE estado <> 'leido')::text FROM vistos
  UNION ALL SELECT 4, 'A. Calibración (seguro lo vieron)', '% con tilde apagado',
         COALESCE(ROUND(100.0 * COUNT(*) FILTER (WHERE estado <> 'leido') / NULLIF(COUNT(*), 0), 1)::text, '—') FROM vistos
  UNION ALL SELECT 10, 'B. Trabados sin leído, sin clic', 'Solo enviado (no le llegó)', COUNT(*) FILTER (WHERE estado = 'enviado')::text FROM trab WHERE primer_clic_at IS NULL AND estado <> 'leido'
  UNION ALL SELECT 11, 'B. Trabados sin leído, sin clic', 'Entregado (le llegó, no se sabe si lo vio)', COUNT(*) FILTER (WHERE estado = 'entregado')::text FROM trab WHERE primer_clic_at IS NULL AND estado <> 'leido'
) r
ORDER BY orden
