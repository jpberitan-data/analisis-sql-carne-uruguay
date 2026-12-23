-- =====================================================================
-- 07 · ¿La subida de 2025 es tendencia o un mes suelto? ¿Y es récord?
-- Técnicas: suma móvil de 12 meses (ROWS BETWEEN 11 PRECEDING AND
--           CURRENT ROW), variación contra 12 meses antes con LAG(…, 12)
--           y máximo histórico previo con MAX() OVER sobre toda la serie.
-- Ojo: el filtro de fechas va al final, porque WHERE se aplica antes que
--      las ventanas y cortaría la historia que necesitan.
-- =====================================================================
WITH movil AS (
    SELECT
        fecha,
        miles_usd / 1000.0 AS millones_usd,
        SUM(miles_usd / 1000.0) OVER (ORDER BY fecha
                                      ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS ultimos_12m,
        COUNT(*) OVER (ORDER BY fecha ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS meses_en_ventana
    FROM v_bovina_mensual
),
completas AS (
    SELECT fecha, millones_usd, ultimos_12m
    FROM movil
    WHERE meses_en_ventana = 12
),
con_historia AS (
    SELECT
        fecha,
        millones_usd,
        ultimos_12m,
        LAG(ultimos_12m, 12) OVER (ORDER BY fecha) AS hace_un_anio,
        MAX(ultimos_12m) OVER (ORDER BY fecha
                               ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS maximo_previo
    FROM completas
)
SELECT
    substr(fecha, 1, 7)                                          AS "Mes",
    ROUND(millones_usd, 1)                                       AS "Millones USD del mes",
    ROUND(ultimos_12m, 1)                                        AS "Últimos 12 meses",
    ROUND(100.0 * (ultimos_12m / hace_un_anio - 1), 1)           AS "Var. interanual %",
    ROUND(maximo_previo, 1)                                      AS "Máximo previo de 12 meses",
    ROUND(100.0 * (ultimos_12m / maximo_previo - 1), 1)          AS "Distancia al máximo %"
FROM con_historia
WHERE fecha >= '2025-01-01'
ORDER BY fecha;
