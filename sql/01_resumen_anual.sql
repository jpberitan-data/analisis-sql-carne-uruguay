-- =====================================================================
-- 01 · ¿2025 fue un récord de toneladas o de precio?
-- Técnicas: vista agregada, LAG() para la variación interanual,
--           RANK() para ubicar cada año en la serie 1980-2025.
-- =====================================================================
WITH anual AS (
    SELECT anio, millones_usd, ton_peso_canal, usd_por_ton
    FROM v_bovina_anual
),
con_ranking AS (
    SELECT
        anio,
        millones_usd,
        ton_peso_canal,
        usd_por_ton,
        LAG(millones_usd)   OVER (ORDER BY anio) AS millones_usd_ant,
        LAG(ton_peso_canal) OVER (ORDER BY anio) AS ton_ant,
        LAG(usd_por_ton)    OVER (ORDER BY anio) AS precio_ant,
        RANK() OVER (ORDER BY millones_usd   DESC) AS puesto_valor,
        RANK() OVER (ORDER BY ton_peso_canal DESC) AS puesto_toneladas,
        RANK() OVER (ORDER BY usd_por_ton    DESC) AS puesto_precio
    FROM anual
)
SELECT
    anio                                                   AS "Año",
    ROUND(millones_usd, 1)                                 AS "Millones USD",
    ROUND(ton_peso_canal / 1000.0, 1)                      AS "Miles t peso canal",
    ROUND(usd_por_ton)                                     AS "USD por t",
    ROUND(100.0 * (millones_usd / millones_usd_ant - 1), 1) AS "Var. valor %",
    ROUND(100.0 * (ton_peso_canal / ton_ant - 1), 1)       AS "Var. toneladas %",
    ROUND(100.0 * (usd_por_ton / precio_ant - 1), 1)       AS "Var. precio %",
    puesto_valor                                           AS "Puesto en valor",
    puesto_toneladas                                       AS "Puesto en toneladas",
    puesto_precio                                          AS "Puesto en precio"
FROM con_ranking
WHERE anio >= 2016
ORDER BY anio;
