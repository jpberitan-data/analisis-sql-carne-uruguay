-- =====================================================================
-- 10 · ¿Cuándo fueron los 12 meses de mayor valor exportado?
-- Técnicas: la misma suma móvil de 12 meses, ordenada para ver los
--           picos, con la ventana que cubre cada uno.
-- =====================================================================
WITH movil AS (
    SELECT
        fecha,
        LAG(fecha, 11) OVER (ORDER BY fecha) AS desde,
        SUM(miles_usd / 1000.0) OVER (ORDER BY fecha
                                      ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS ultimos_12m
    FROM v_bovina_mensual
)
SELECT
    substr(desde, 1, 7) || ' a ' || substr(fecha, 1, 7) AS "Ventana de 12 meses",
    ROUND(ultimos_12m, 1)                              AS "Millones USD",
    RANK() OVER (ORDER BY ultimos_12m DESC)            AS "Puesto"
FROM movil
WHERE desde IS NOT NULL
ORDER BY ultimos_12m DESC
LIMIT 5;
