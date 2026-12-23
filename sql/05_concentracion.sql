-- =====================================================================
-- 05 · ¿Cuánto dependemos de los compradores más grandes?
-- Técnicas: subconsultas en CTE, índice de concentración
--           Herfindahl-Hirschman (suma de participaciones al cuadrado,
--           en puntos: 10.000 sería un solo comprador) y peso de los 2 mayores.
-- =====================================================================
WITH anual_destino AS (
    SELECT anio, destino, SUM(miles_usd) AS miles_usd
    FROM v_bovina_destino
    GROUP BY anio, destino
),
participaciones AS (
    SELECT
        anio,
        destino,
        100.0 * miles_usd / SUM(miles_usd) OVER (PARTITION BY anio) AS part_pct,
        ROW_NUMBER() OVER (PARTITION BY anio ORDER BY miles_usd DESC) AS puesto
    FROM anual_destino
)
SELECT
    anio                                                        AS "Año",
    ROUND(SUM(part_pct * part_pct))                             AS "Índice HHI",
    ROUND(SUM(CASE WHEN puesto <= 2 THEN part_pct END), 1)      AS "Top 2 %",
    ROUND(SUM(CASE WHEN destino = 'China' THEN part_pct END), 1)          AS "China %",
    ROUND(SUM(CASE WHEN destino = 'Estados Unidos' THEN part_pct END), 1) AS "Estados Unidos %",
    COUNT(*)                                                    AS "Destinos con ventas"
FROM participaciones
GROUP BY anio
ORDER BY anio;
