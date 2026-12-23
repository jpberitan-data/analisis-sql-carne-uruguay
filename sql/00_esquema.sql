-- =====================================================================
-- 00 · Esquema de la base
-- Base SQLite armada desde los CSV de datos/ (fuente: INAC).
-- Tablas con las mismas columnas que los CSV, más vistas que facilitan
-- las consultas (año, mes y precio por tonelada ya calculados).
-- =====================================================================

DROP VIEW  IF EXISTS v_bovina_destino;
DROP VIEW  IF EXISTS v_bovina_mensual;
DROP VIEW  IF EXISTS v_bovina_anual;
DROP TABLE IF EXISTS exp_bovina_destino;
DROP TABLE IF EXISTS exp_carne_mensual;
DROP TABLE IF EXISTS exp_sector_anual;
DROP TABLE IF EXISTS exp_productos_2025;
DROP TABLE IF EXISTS dim_destino;
DROP TABLE IF EXISTS dim_producto_sector;

-- Dimensión: 118 destinos con su mercado y grupo
CREATE TABLE dim_destino (
    cod_destino   TEXT PRIMARY KEY,      -- D001 ... D118
    destino_inac  TEXT NOT NULL,         -- nombre como lo publica INAC
    destino       TEXT NOT NULL UNIQUE,  -- nombre legible
    mercado       TEXT NOT NULL,         -- bloque (Unión Europea, Asia, USMCA...)
    grupo_destino TEXT NOT NULL,         -- China, Estados Unidos, Unión Europea, Israel, Resto del mundo
    orden_grupo   INTEGER NOT NULL
);

CREATE TABLE dim_producto_sector (
    producto TEXT PRIMARY KEY,
    orden    INTEGER NOT NULL
);

-- Hecho: carne bovina por destino y mes, 2004-2025
CREATE TABLE exp_bovina_destino (
    fecha       TEXT NOT NULL,           -- primer día del mes, AAAA-MM-DD
    cod_destino TEXT NOT NULL REFERENCES dim_destino (cod_destino),
    toneladas   REAL NOT NULL,           -- toneladas peso embarque
    miles_usd   REAL NOT NULL,           -- miles de USD FOB corrientes
    PRIMARY KEY (fecha, cod_destino)
);

-- Hecho: carne bovina y ovina por mes, 1980-2025
CREATE TABLE exp_carne_mensual (
    fecha              TEXT NOT NULL,
    especie            TEXT NOT NULL CHECK (especie IN ('Bovina', 'Ovina')),
    ton_peso_embarque  REAL,
    ton_peso_canal     REAL,
    miles_usd          REAL,
    PRIMARY KEY (fecha, especie)
);

-- Hecho: total del sector cárnico por año y producto, 1980-2025
CREATE TABLE exp_sector_anual (
    fecha         TEXT NOT NULL,
    producto      TEXT NOT NULL REFERENCES dim_producto_sector (producto),
    millones_usd  REAL NOT NULL,
    PRIMARY KEY (fecha, producto)
);

-- Hecho: detalle 2025 por especie, tipo y presentación
CREATE TABLE exp_productos_2025 (
    anio              INTEGER NOT NULL,
    clave_producto    TEXT PRIMARY KEY,
    especie           TEXT NOT NULL,
    tipo              TEXT NOT NULL,
    presentacion      TEXT,
    ton_peso_embarque REAL,
    ton_peso_canal    REAL,
    usd               REAL
);
