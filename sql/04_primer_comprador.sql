-- =====================================================================
-- 04 · ¿Quién fue el primer comprador cada año, y cuándo cambió?
-- Técnicas: ROW_NUMBER() OVER (PARTITION BY año) para quedarse con el
--           primero de cada año, LAG() para marcar los cambios de líder.
-- =====================================================================
WITH anual_destino AS (
    SELECT anio, destino, SUM(miles_usd) / 1000.0 AS millones_usd
    FROM v_bovina_destino
    GROUP BY anio, destino
),
ordenado AS (
    SELECT
        anio,
        destino,
        millones_usd,
        millones_usd / SUM(millones_usd) OVER (PARTITION BY anio) AS participacion,
        ROW_NUMBER() OVER (PARTITION BY anio ORDER BY millones_usd DESC) AS puesto
    FROM anual_destino
),
lider AS (
    SELECT
        anio,
        destino,
        millones_usd,
        participacion,
        LAG(destino) OVER (ORDER BY anio) AS lider_anterior
    FROM ordenado
    WHERE puesto = 1
)
SELECT
    anio                              AS "Año",
    destino                           AS "Primer comprador",
    ROUND(millones_usd, 1)            AS "Millones USD",
    ROUND(100.0 * participacion, 1)   AS "Participación %",
    CASE WHEN lider_anterior IS NOT NULL AND lider_anterior <> destino
         THEN 'Cambio de líder' ELSE '' END AS "Cambio"
FROM lider
ORDER BY anio;
