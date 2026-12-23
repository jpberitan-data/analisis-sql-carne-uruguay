-- =====================================================================
-- 02 · ¿Cuánto del crecimiento de 2025 vino del precio y cuánto del volumen?
-- Técnicas: CTE con los dos años en columnas (agregación condicional)
--           y descomposición en efecto volumen + efecto precio.
--   efecto volumen = (toneladas 2025 - toneladas 2024) x precio 2024
--   efecto precio  = (precio 2025 - precio 2024) x toneladas 2025
--   la suma de los dos tiene que dar la variación total (control = 0)
-- =====================================================================
WITH dos_anios AS (
    SELECT
        SUM(CASE WHEN anio = 2024 THEN millones_usd   END) AS valor_0,
        SUM(CASE WHEN anio = 2025 THEN millones_usd   END) AS valor_1,
        SUM(CASE WHEN anio = 2024 THEN ton_peso_canal END) AS ton_0,
        SUM(CASE WHEN anio = 2025 THEN ton_peso_canal END) AS ton_1,
        SUM(CASE WHEN anio = 2024 THEN usd_por_ton    END) AS precio_0,
        SUM(CASE WHEN anio = 2025 THEN usd_por_ton    END) AS precio_1
    FROM v_bovina_anual
),
efectos AS (
    SELECT
        valor_1 - valor_0                          AS variacion_total,
        (ton_1 - ton_0) * precio_0 / 1e6           AS efecto_volumen,
        (precio_1 - precio_0) * ton_1 / 1e6        AS efecto_precio
    FROM dos_anios
)
SELECT 'Efecto volumen' AS "Componente",
       ROUND(efecto_volumen, 1) AS "Millones USD",
       ROUND(100.0 * efecto_volumen / variacion_total, 1) AS "% de la variación"
FROM efectos
UNION ALL
SELECT 'Efecto precio',
       ROUND(efecto_precio, 1),
       ROUND(100.0 * efecto_precio / variacion_total, 1)
FROM efectos
UNION ALL
SELECT 'Variación total 2024-2025',
       ROUND(variacion_total, 1),
       100.0
FROM efectos
UNION ALL
SELECT 'Control (tiene que dar 0)',
       ROUND(variacion_total - efecto_volumen - efecto_precio, 6),
       NULL
FROM efectos;
