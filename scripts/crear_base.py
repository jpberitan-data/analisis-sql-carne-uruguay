"""Arma la base SQLite base/carne_uy.sqlite desde los CSV de datos/.

Uso (desde la carpeta del repo):
    python scripts/crear_base.py

Solo usa la biblioteca estándar de Python (sqlite3 y csv): no hay que instalar nada.
"""
import csv
import sqlite3
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
DATOS = RAIZ / "datos"
SQL = RAIZ / "sql"
BASE = RAIZ / "base" / "carne_uy.sqlite"

# csv -> (tabla, columnas del CSV en orden, columnas de la tabla, tipos)
CARGAS = [
    ("dim_destino.csv", "dim_destino",
     ["cod_destino", "destino_inac", "destino", "mercado", "grupo_destino", "orden_grupo"],
     [str, str, str, str, str, int]),
    ("dim_producto_sector.csv", "dim_producto_sector", ["producto", "orden"], [str, int]),
    ("exp_bovina_destino.csv", "exp_bovina_destino",
     ["fecha", "cod_destino", "toneladas", "miles_usd"], [str, str, float, float]),
    ("exp_carne_mensual.csv", "exp_carne_mensual",
     ["fecha", "especie", "ton_peso_embarque", "ton_peso_canal", "miles_usd"], [str, str, float, float, float]),
    ("exp_sector_anual.csv", "exp_sector_anual", ["fecha", "producto", "millones_usd"], [str, str, float]),
    ("exp_productos_2025.csv", "exp_productos_2025",
     ["anio", "clave_producto", "especie", "tipo", "presentacion", "ton_peso_embarque", "ton_peso_canal", "usd"],
     [int, str, str, str, str, float, float, float]),
]


def convertir(valor, tipo):
    if valor is None or valor.strip() == "":
        return None
    return tipo(valor)


def main():
    BASE.parent.mkdir(exist_ok=True)
    if BASE.exists():
        BASE.unlink()
    con = sqlite3.connect(BASE)
    con.execute("PRAGMA foreign_keys = ON")
    con.executescript((SQL / "00_esquema.sql").read_text(encoding="utf-8"))

    for archivo, tabla, columnas, tipos in CARGAS:
        with open(DATOS / archivo, encoding="utf-8", newline="") as f:
            lector = csv.reader(f)
            next(lector)  # encabezado
            filas = [tuple(convertir(v, t) for v, t in zip(fila, tipos)) for fila in lector]
        marcas = ", ".join("?" * len(columnas))
        con.executemany(f"INSERT INTO {tabla} ({', '.join(columnas)}) VALUES ({marcas})", filas)
        print(f"{tabla:<22} {len(filas):>6} filas")

    con.executescript((SQL / "00b_vistas.sql").read_text(encoding="utf-8"))
    con.commit()

    # Controles rápidos de integridad
    huerfanos = con.execute(
        "SELECT COUNT(*) FROM exp_bovina_destino e LEFT JOIN dim_destino d USING (cod_destino) "
        "WHERE d.cod_destino IS NULL").fetchone()[0]
    assert huerfanos == 0, "Hay filas con un destino que no está en dim_destino"
    meses = con.execute("SELECT COUNT(*) FROM v_bovina_mensual").fetchone()[0]
    assert meses == 46 * 12, "La serie mensual bovina tiene que tener 46 años completos"
    con.execute("VACUUM")
    con.close()
    print(f"Base lista: {BASE.relative_to(RAIZ)}")


if __name__ == "__main__":
    main()
