-- =====================================================================
-- 06 · ¿En qué meses se exporta más? Índice estacional 2015-2025
-- Técnicas: AVG() OVER (PARTITION BY año) para el promedio mensual de
--           cada año, y luego el promedio del índice por mes.
--   índice = toneladas del mes / promedio mensual de ese año x 100
--   (100 = mes típico; 110 = 10% por encima del promedio del año)
-- =====================================================================
WITH mensual AS (
    SELECT
        anio,
        mes,
        ton_peso_canal,
        AVG(ton_peso_canal) OVER (PARTITION BY anio) AS promedio_anio,
        miles_usd * 1000.0 / ton_peso_canal          AS usd_por_ton,
        AVG(miles_usd * 1000.0 / ton_peso_canal) OVER (PARTITION BY anio) AS precio_prom_anio
    FROM v_bovina_mensual
    WHERE anio BETWEEN 2015 AND 2025
)
SELECT
    mes                                                        AS "Mes",
    ROUND(AVG(100.0 * ton_peso_canal / promedio_anio), 1)      AS "Índice toneladas",
    ROUND(AVG(100.0 * usd_por_ton / precio_prom_anio), 1)      AS "Índice precio",
    ROUND(MIN(100.0 * ton_peso_canal / promedio_anio), 1)      AS "Mínimo",
    ROUND(MAX(100.0 * ton_peso_canal / promedio_anio), 1)      AS "Máximo"
FROM mensual
GROUP BY mes
ORDER BY mes;
