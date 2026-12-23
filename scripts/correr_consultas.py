"""Corre cada consulta de sql/ (01 en adelante) contra la base y guarda
el resultado en resultados/ como CSV y en una tabla Markdown.

Uso (desde la carpeta del repo, después de crear_base.py):
    python scripts/correr_consultas.py
"""
import csv
import sqlite3
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
BASE = RAIZ / "base" / "carne_uy.sqlite"
SQL = RAIZ / "sql"
SALIDA = RAIZ / "resultados"


def numero(v, decimales):
    texto = f"{v:,.{decimales}f}"
    return texto.replace(",", "X").replace(".", ",").replace("X", ".")


def formato(v, decimales):
    """Formato rioplatense: punto de miles y coma decimal."""
    if v is None:
        return ""
    if isinstance(v, int):  # años, puestos y conteos van sin separador
        return str(v)
    if isinstance(v, float):
        return numero(v, decimales)
    return str(v)


def decimales_columna(filas, i):
    """Sin decimales si todos los valores de la columna son enteros."""
    nums = [f[i] for f in filas if isinstance(f[i], (int, float))]
    if not nums:
        return 0
    if all(float(n).is_integer() for n in nums):
        return 0
    # una decimal, salvo que la consulta haya redondeado a más (por ejemplo, 0,019 %)
    return 3 if any(round(n, 2) != n for n in nums) else 2 if any(round(n, 1) != n for n in nums) else 1


def titulo(texto_sql):
    for linea in texto_sql.splitlines():
        if linea.startswith("-- 0") or linea.startswith("-- 1"):
            return linea[3:].strip()
    return ""


def main():
    SALIDA.mkdir(exist_ok=True)
    con = sqlite3.connect(BASE)
    md = ["# Resultados de las consultas", "",
          "Generado con `python scripts/correr_consultas.py`. Cada tabla sale del archivo de `sql/` con el mismo número.", ""]
    for archivo in sorted(SQL.glob("[0-9][0-9]_*.sql")):
        if archivo.name.startswith("00"):
            continue
        texto = archivo.read_text(encoding="utf-8")
        cur = con.execute(texto)
        columnas = [c[0] for c in cur.description]
        filas = cur.fetchall()
        with open(SALIDA / f"{archivo.stem}.csv", "w", encoding="utf-8", newline="") as f:
            w = csv.writer(f)
            w.writerow(columnas)
            w.writerows(filas)
        md += [f"## {titulo(texto)}", "", f"Consulta: [`sql/{archivo.name}`](../sql/{archivo.name})", "",
               "| " + " | ".join(columnas) + " |",
               "|" + "|".join("---" for _ in columnas) + "|"]
        decs = [decimales_columna(filas, i) for i in range(len(columnas))]
        md += ["| " + " | ".join(formato(v, d) for v, d in zip(fila, decs)) + " |" for fila in filas]
        md.append("")
        print(f"{archivo.name:<28} {len(filas):>3} filas")
    (SALIDA / "README.md").write_text("\n".join(md), encoding="utf-8")
    con.close()


if __name__ == "__main__":
    main()
