-- =====================================================================
-- 03 · ¿A quién le vendemos y a qué precio? Los 10 destinos de 2025
-- Técnicas: GROUP BY con JOIN a la dimensión (vía la vista),
--           participación con SUM() OVER (), ranking y acumulado.
-- Nota: aquí las toneladas son peso embarque (como las publica INAC por destino).
-- =====================================================================
WITH por_destino AS (
    SELECT
        destino,
        SUM(miles_usd) / 1000.0 AS millones_usd,
        SUM(toneladas)          AS toneladas
    FROM v_bovina_destino
    WHERE anio = 2025
    GROUP BY destino
),
con_participacion AS (
    SELECT
        destino,
        millones_usd,
        toneladas,
        millones_usd * 1e6 / toneladas                         AS usd_por_ton,
        millones_usd / SUM(millones_usd) OVER ()               AS participacion,
        SUM(millones_usd) OVER (ORDER BY millones_usd DESC
                                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
            / SUM(millones_usd) OVER ()                        AS acumulado,
        RANK() OVER (ORDER BY millones_usd DESC)               AS puesto
    FROM por_destino
)
SELECT
    puesto                           AS "Puesto",
    destino                          AS "Destino",
    ROUND(millones_usd, 1)           AS "Millones USD",
    ROUND(toneladas / 1000.0, 1)     AS "Miles t",
    ROUND(usd_por_ton)               AS "USD por t",
    ROUND(100.0 * participacion, 1)  AS "Participación %",
    ROUND(100.0 * acumulado, 1)      AS "Acumulado %"
FROM con_participacion
WHERE puesto <= 10
ORDER BY puesto;
