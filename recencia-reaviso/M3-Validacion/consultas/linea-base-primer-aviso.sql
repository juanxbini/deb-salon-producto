-- Línea de base del primer aviso de «Ya te toca volver» (recencia) · DEB Salón
-- Producto: recencia-reaviso · concepto: M3-Validacion/01-outcome.md · 18 dic 2026
--
-- SOLO LECTURA: una sola sentencia SELECT, no modifica nada. Se puede pegar en el editor
-- SQL de Railway (si agrega un LIMIT al final, no rompe nada) o correr con psql.
--
-- Devuelve una tabla: sección · indicador · valor.
--   A. Cómo le fue al primer aviso: conversión y bajas dentro de la ventana de 14 días.
--   B. Vuelta tardía: los que no reservaron en 14 días, ¿volvieron después? ¿cuándo?
--   C. Los «trabados» (~300 según Dani): avisados que todavía no volvieron, por antigüedad del aviso.
--
-- Criterios (los mismos que usa la pantalla de Campañas, simplificados):
--   - Envío que cuenta: estado enviado, entregado o leído.
--   - Volver = el mismo cliente CREÓ un turno no cancelado después del aviso (por la landing,
--     por el botón o por el salón). No mira si el turno ya se atendió.
--   - Ventana de conversión: 14 días (la que muestra la pantalla por defecto). Para la tasa
--     solo cuentan los avisos con la ventana ya cerrada (enviados hace más de 14 días).
--   - Baja atribuida al aviso: BAJA por WhatsApp dentro de los 14 días del aviso.
--
-- Diferencias con la pantalla (aproximaciones aceptadas):
--   - Va por ficha (cliente_id), no por teléfono: un cliente que volvió con otra ficha del mismo
--     número cuenta como que no volvió. Subestima un poco la vuelta.
--   - No descuenta el turno que ya es conversión de otro envío; con un aviso por visita casi no pasa.
--   - En C no replica todas las reglas de la campaña (permiso, teléfono, vencimiento): es el
--     universo de «avisados sin volver y sin baja», que es donde está el motivo «ya avisado».

SELECT seccion, indicador, valor
FROM (
  WITH ctx AS (
    SELECT ca.id AS campania_id, ca.empresa_id
    FROM campanias ca
    JOIN empresas em ON em.id = ca.empresa_id
    WHERE ca.tipo = 'recencia' AND em.nombre ILIKE 'deb%'
  ),
  env AS (
    SELECT e.id, e.cliente_id, e.empresa_id, e.enviado_at,
           e.enviado_at <= NOW() - INTERVAL '14 days' AS ventana_cerrada
    FROM campania_envios e
    JOIN ctx ON ctx.campania_id = e.campania_id AND ctx.empresa_id = e.empresa_id
    WHERE e.estado IN ('enviado', 'entregado', 'leido') AND e.enviado_at IS NOT NULL
  ),
  d AS (
    SELECT x.*,
           EXTRACT(EPOCH FROM (x.volvio_at - x.enviado_at)) / 86400.0 AS dias
    FROM (
      SELECT env.*,
             (SELECT MIN(t.created_at) FROM turnos t
               WHERE t.empresa_id = env.empresa_id AND t.cliente_id = env.cliente_id
                 AND t.estado <> 'cancelado' AND t.created_at > env.enviado_at) AS volvio_at,
             EXISTS (SELECT 1 FROM clientes c
                      WHERE c.id = env.cliente_id AND c.empresa_id = env.empresa_id
                        AND c.marketing_baja_origen = 'whatsapp'
                        AND c.marketing_baja_at > env.enviado_at
                        AND c.marketing_baja_at <= env.enviado_at + INTERVAL '14 days') AS baja_14d
      FROM env
    ) x
  ),
  cerrados AS (SELECT * FROM d WHERE ventana_cerrada),
  tarde AS (SELECT * FROM cerrados WHERE volvio_at IS NULL OR dias > 14),
  ult AS (
    -- Último aviso de cada cliente
    SELECT DISTINCT ON (cliente_id) * FROM d ORDER BY cliente_id, enviado_at DESC
  ),
  trabados AS (
    SELECT u.*,
           CURRENT_DATE - (u.enviado_at AT TIME ZONE 'America/Argentina/Buenos_Aires')::date AS dias_desde_aviso
    FROM ult u
    JOIN clientes c ON c.id = u.cliente_id AND c.empresa_id = u.empresa_id
    WHERE u.volvio_at IS NULL AND c.marketing_baja_at IS NULL AND c.unificada_en IS NULL
  )
  SELECT 1 AS orden, 'A. Primer aviso' AS seccion, 'Primer y último aviso (fecha)' AS indicador,
         COALESCE(TO_CHAR(MIN(enviado_at), 'YYYY-MM-DD') || ' → ' || TO_CHAR(MAX(enviado_at), 'YYYY-MM-DD'), '—') AS valor FROM d
  UNION ALL SELECT 2, 'A. Primer aviso', 'Avisos enviados (todos)', COUNT(*)::text FROM d
  UNION ALL SELECT 3, 'A. Primer aviso', 'Clientes distintos avisados', COUNT(DISTINCT cliente_id)::text FROM d
  UNION ALL SELECT 4, 'A. Primer aviso', 'Avisos con la ventana de 14 días cerrada', COUNT(*)::text FROM cerrados
  UNION ALL SELECT 5, 'A. Primer aviso', 'Reservaron dentro de los 14 días', COUNT(*) FILTER (WHERE dias <= 14)::text FROM cerrados
  UNION ALL SELECT 6, 'A. Primer aviso', '% conversión a 14 días',
         COALESCE(ROUND(100.0 * COUNT(*) FILTER (WHERE dias <= 14) / NULLIF(COUNT(*), 0), 1)::text, '—') FROM cerrados
  UNION ALL SELECT 7, 'A. Primer aviso', 'Mediana de días hasta reservar (los que reservaron en 14)',
         COALESCE(ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY dias))::numeric, 1)::text, '—')
         FROM cerrados WHERE dias <= 14
  UNION ALL SELECT 8, 'A. Primer aviso', 'Bajas por WhatsApp dentro de los 14 días', COUNT(*) FILTER (WHERE baja_14d)::text FROM cerrados
  UNION ALL SELECT 9, 'A. Primer aviso', '% bajas a 14 días',
         COALESCE(ROUND(100.0 * COUNT(*) FILTER (WHERE baja_14d) / NULLIF(COUNT(*), 0), 1)::text, '—') FROM cerrados

  UNION ALL SELECT 20, 'B. Vuelta tardía (no reservaron en 14 días)', 'Total', COUNT(*)::text FROM tarde
  UNION ALL SELECT 21, 'B. Vuelta tardía (no reservaron en 14 días)', 'Volvieron entre 15 y 30 días', COUNT(*) FILTER (WHERE dias > 14 AND dias <= 30)::text FROM tarde
  UNION ALL SELECT 22, 'B. Vuelta tardía (no reservaron en 14 días)', 'Volvieron entre 31 y 60 días', COUNT(*) FILTER (WHERE dias > 30 AND dias <= 60)::text FROM tarde
  UNION ALL SELECT 23, 'B. Vuelta tardía (no reservaron en 14 días)', 'Volvieron entre 61 y 90 días', COUNT(*) FILTER (WHERE dias > 60 AND dias <= 90)::text FROM tarde
  UNION ALL SELECT 24, 'B. Vuelta tardía (no reservaron en 14 días)', 'Volvieron después de 90 días', COUNT(*) FILTER (WHERE dias > 90)::text FROM tarde
  UNION ALL SELECT 25, 'B. Vuelta tardía (no reservaron en 14 días)', 'Todavía no volvieron', COUNT(*) FILTER (WHERE volvio_at IS NULL)::text FROM tarde

  UNION ALL SELECT 40, 'C. Trabados (avisados, sin volver, sin baja)', 'Clientes', COUNT(*)::text FROM trabados
  UNION ALL SELECT 41, 'C. Trabados (avisados, sin volver, sin baja)', 'Aviso hace 0 a 30 días', COUNT(*) FILTER (WHERE dias_desde_aviso <= 30)::text FROM trabados
  UNION ALL SELECT 42, 'C. Trabados (avisados, sin volver, sin baja)', 'Aviso hace 31 a 60 días', COUNT(*) FILTER (WHERE dias_desde_aviso BETWEEN 31 AND 60)::text FROM trabados
  UNION ALL SELECT 43, 'C. Trabados (avisados, sin volver, sin baja)', 'Aviso hace 61 a 90 días', COUNT(*) FILTER (WHERE dias_desde_aviso BETWEEN 61 AND 90)::text FROM trabados
  UNION ALL SELECT 44, 'C. Trabados (avisados, sin volver, sin baja)', 'Aviso hace más de 90 días', COUNT(*) FILTER (WHERE dias_desde_aviso > 90)::text FROM trabados
) r
ORDER BY orden
