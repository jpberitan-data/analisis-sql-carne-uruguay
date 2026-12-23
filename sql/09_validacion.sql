-- =====================================================================
-- 09 · Control de calidad: ¿cierran las tablas entre sí?
-- La suma de todos los destinos tiene que coincidir con la serie
-- mensual de carne bovina en valor, año por año (2004-2025).
-- Técnicas: dos agregaciones independientes unidas con JOIN.
-- =====================================================================
WITH por_destinos AS (
    SELECT anio, SUM(miles_usd) AS miles_usd
    FROM v_bovina_destino
    GROUP BY anio
),
serie_mensual AS (
    SELECT anio, SUM(miles_usd) AS miles_usd
    FROM v_bovina_mensual
    WHERE anio >= 2004
    GROUP BY anio
)
SELECT
    s.anio                                              AS "Año",
    ROUND(s.miles_usd / 1000.0, 1)                      AS "Serie mensual (M USD)",
    ROUND(d.miles_usd / 1000.0, 1)                      AS "Suma de destinos (M USD)",
    ROUND(100.0 * ABS(d.miles_usd / s.miles_usd - 1), 3) AS "Diferencia %",
    CASE WHEN ABS(d.miles_usd / s.miles_usd - 1) <= 0.001 THEN 'OK' ELSE 'Revisar' END AS "Control"
FROM serie_mensual AS s
LEFT JOIN por_destinos AS d USING (anio)
ORDER BY s.anio;
