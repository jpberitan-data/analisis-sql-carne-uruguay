-- =====================================================================
-- 00b · Vistas de apoyo
-- Se crean después de cargar los datos.
-- =====================================================================

-- Carne bovina por destino, con año, mes y el destino legible
CREATE VIEW v_bovina_destino AS
SELECT
    CAST(substr(e.fecha, 1, 4) AS INTEGER) AS anio,
    CAST(substr(e.fecha, 6, 2) AS INTEGER) AS mes,
    e.fecha,
    d.destino,
    d.mercado,
    d.grupo_destino,
    e.toneladas,
    e.miles_usd
FROM exp_bovina_destino AS e
JOIN dim_destino       AS d USING (cod_destino);

-- Carne bovina mensual (serie larga desde 1980)
CREATE VIEW v_bovina_mensual AS
SELECT
    CAST(substr(fecha, 1, 4) AS INTEGER) AS anio,
    CAST(substr(fecha, 6, 2) AS INTEGER) AS mes,
    fecha,
    ton_peso_canal,
    ton_peso_embarque,
    miles_usd
FROM exp_carne_mensual
WHERE especie = 'Bovina';

-- Carne bovina anual: valor, toneladas peso canal y precio por tonelada
CREATE VIEW v_bovina_anual AS
SELECT
    anio,
    SUM(miles_usd) / 1000.0                     AS millones_usd,
    SUM(ton_peso_canal)                         AS ton_peso_canal,
    SUM(miles_usd) * 1000.0 / SUM(ton_peso_canal) AS usd_por_ton
FROM v_bovina_mensual
GROUP BY anio;
