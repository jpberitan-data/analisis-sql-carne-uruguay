-- =====================================================================
-- 08 · ¿Cuánto más vale la carne enfriada que la congelada? (2025)
-- Técnicas: filtro por especie y tipo, precio por tonelada y
--           comparación contra la congelada con una subconsulta escalar.
-- =====================================================================
WITH bovina_refrigerada AS (
    SELECT
        presentacion,
        SUM(ton_peso_canal)              AS ton_peso_canal,
        SUM(usd) / 1e6                   AS millones_usd,
        SUM(usd) / SUM(ton_peso_canal)   AS usd_por_ton
    FROM exp_productos_2025
    WHERE especie = 'Carne bovina'
      AND tipo = 'Refrigerada'
    GROUP BY presentacion
)
SELECT
    presentacion                       AS "Presentación",
    ROUND(ton_peso_canal / 1000.0, 1)  AS "Miles t peso canal",
    ROUND(millones_usd, 1)             AS "Millones USD",
    ROUND(usd_por_ton)                 AS "USD por t",
    ROUND(usd_por_ton / (SELECT usd_por_ton FROM bovina_refrigerada
                         WHERE presentacion = 'Congelada'), 2) AS "Veces la congelada",
    ROUND(100.0 * millones_usd / SUM(millones_usd) OVER (), 1) AS "% del valor",
    ROUND(100.0 * ton_peso_canal / SUM(ton_peso_canal) OVER (), 1) AS "% de las toneladas"
FROM bovina_refrigerada
ORDER BY usd_por_ton DESC;
