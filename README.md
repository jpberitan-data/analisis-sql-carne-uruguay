# Exportaciones de carne de Uruguay · análisis en SQL

Base SQLite con los datos oficiales de INAC (1980-2025) y 10 consultas comentadas que responden preguntas de negocio: ¿2025 fue récord de toneladas o de precio?, ¿a quién le vendemos y a qué precio?, ¿cuánto dependemos de los compradores más grandes?

![Lámina del análisis](capturas/vista-previa.png)

## Lo que muestran los datos

**El récord de 2025 fue de precio.** La carne bovina exportó USD 2.749 millones, 31% más que en 2024. Las toneladas subieron 10% y el precio 19%, hasta USD 5.036 por tonelada peso canal, el más alto de la serie. Del aumento de USD 653 millones, el precio explica el 68% y el volumen el 32% (consulta 02).

**Es récord de año calendario, no de 12 meses.** Los 12 meses de julio de 2021 a junio de 2022 sumaron USD 2.998 millones, y 2025 quedó 8% por debajo. La suma móvil de 2025 creció todo el año y cerró con +31% interanual, pero no alcanzó ese pico (consultas 07 y 10).

**Estados Unidos y China compran casi lo mismo, a precios muy distintos.** En 2025 Estados Unidos se llevó 189 mil toneladas y China 192 mil, pero Estados Unidos pagó USD 5.001 por tonelada y China USD 3.771. Por eso Estados Unidos pesa 34% del valor y China 26% (consulta 03).

**Estados Unidos volvió al primer puesto en 2024.** Había sido el primer comprador hasta 2007. Después lideró Rusia de 2008 a 2012 y China de 2013 a 2023 (consulta 04).

**La dependencia bajó casi a la mitad desde 2019.** El índice de concentración pasó de 3.760 en 2019, cuando China sola pagaba el 59%, a 2.046 en 2025. Los dos mayores compradores siguen pagando 6 de cada 10 dólares, pero ya no hay uno que domine (consulta 05).

**Diciembre es el mes fuerte en volumen, no en precio.** Entre 2015 y 2025, diciembre exportó en promedio 15% más toneladas que un mes típico y enero 14% menos. El precio, en cambio, casi no cambia de un mes a otro: se mueve entre 2,5% abajo y 2% arriba del promedio (consulta 06).

**La carne enfriada vale más del doble que la congelada.** En 2025 fue el 13% de las toneladas de carne bovina refrigerada y el 25% del valor: USD 9.424 por tonelada contra 4.427 (consulta 08).

## Las consultas

Cada archivo empieza con la pregunta que responde y las técnicas que usa. Los resultados están en [`resultados/README.md`](resultados/README.md) y, en CSV, en `resultados/`.

| # | Pregunta | Técnicas de SQL |
|---|---|---|
| [01](sql/01_resumen_anual.sql) | ¿2025 fue récord de toneladas o de precio? | Vista agregada, `LAG()`, `RANK()` |
| [02](sql/02_precio_o_volumen.sql) | ¿Cuánto del crecimiento vino del precio y cuánto del volumen? | CTE, agregación condicional con `CASE`, `UNION ALL`, control que da 0 |
| [03](sql/03_destinos_2025.sql) | ¿A quién le vendemos y a qué precio? | `JOIN` con la dimensión, `SUM() OVER ()`, acumulado con marco de ventana |
| [04](sql/04_primer_comprador.sql) | ¿Quién fue el primer comprador cada año? | `ROW_NUMBER() OVER (PARTITION BY …)`, `LAG()` para marcar cambios |
| [05](sql/05_concentracion.sql) | ¿Cuánto dependemos de los más grandes? | Índice Herfindahl-Hirschman, participaciones por partición |
| [06](sql/06_estacionalidad.sql) | ¿En qué meses se exporta más? | `AVG() OVER (PARTITION BY año)`, índice estacional |
| [07](sql/07_media_movil.sql) | ¿La subida de 2025 es tendencia? ¿Es récord? | Suma móvil de 12 meses, `LAG(…, 12)`, máximo histórico previo |
| [08](sql/08_enfriada_congelada.sql) | ¿Cuánto más vale la enfriada? | Subconsulta escalar, participación en valor y en toneladas |
| [09](sql/09_validacion.sql) | ¿Cierran las tablas entre sí? | Dos agregaciones independientes unidas con `JOIN` |
| [10](sql/10_pico_12_meses.sql) | ¿Cuándo fueron los 12 meses de mayor valor? | Suma móvil, `LAG(…, 11)` para la fecha de inicio, `RANK()` |

Un ejemplo, la consulta 04 resumida:

```sql
WITH anual_destino AS (
    SELECT anio, destino, SUM(miles_usd) / 1000.0 AS millones_usd
    FROM v_bovina_destino
    GROUP BY anio, destino
),
ordenado AS (
    SELECT anio, destino, millones_usd,
           ROW_NUMBER() OVER (PARTITION BY anio ORDER BY millones_usd DESC) AS puesto
    FROM anual_destino
)
SELECT anio, destino, millones_usd,
       LAG(destino) OVER (ORDER BY anio) AS lider_anterior
FROM ordenado
WHERE puesto = 1
ORDER BY anio;
```

## La base

Esquema estrella: una dimensión de destinos y cuatro tablas de hechos. El detalle de columnas está en [`sql/00_esquema.sql`](sql/00_esquema.sql).

![Esquema de la base](capturas/base-1-esquema.png)

| Tabla o vista | Contenido | Filas |
|---|---|---|
| `dim_destino` | 118 destinos con su mercado y grupo | 118 |
| `exp_bovina_destino` | Carne bovina por destino y mes, 2004-2025 | 9.487 |
| `exp_carne_mensual` | Carne bovina y ovina por mes, 1980-2025 | 984 |
| `exp_sector_anual` | Total del sector cárnico por producto y año, 1980-2025 | 230 |
| `exp_productos_2025` | Detalle 2025 por especie, tipo y presentación | 49 |
| `v_bovina_destino` | Vista: destinos con año, mes y nombre legible | |
| `v_bovina_mensual` | Vista: serie mensual bovina | |
| `v_bovina_anual` | Vista: valor, toneladas y precio por año | |

### Por dentro

Filas reales de cada tabla, tal como quedan cargadas:

![Muestra de filas de cada tabla](capturas/base-2-muestra.png)

Y el resultado de tres consultas:

![Resultado de tres consultas](capturas/base-3-consultas.png)

## Cómo usarlo

Solo hace falta Python 3, sin instalar nada: usa `sqlite3` y `csv`, que vienen con Python.

```bash
python scripts/crear_base.py        # arma base/carne_uy.sqlite desde datos/
python scripts/correr_consultas.py  # corre sql/01 a sql/10 y guarda resultados/
```

La base ya armada está en `base/carne_uy.sqlite`. Se puede abrir con [DB Browser for SQLite](https://sqlitebrowser.org/), DBeaver o la extensión de SQLite de VS Code y correr cualquier consulta de `sql/`.

## Validación

- La suma de todos los destinos coincide con la serie mensual de carne bovina en cada año de 2004 a 2025, con una diferencia máxima de 0,02% (consulta 09).
- La descomposición de la consulta 02 tiene un control: efecto precio más efecto volumen menos la variación total da 0.
- El script de carga controla que no haya destinos sin dimensión y que la serie mensual bovina tenga los 46 años completos.
- El índice de concentración coincide con el tablero [Concentración de compradores](https://github.com/jpberitan-data/concentracion-de-compradores): 3.760 en 2019 y 2.046 en 2025.

## Fuente y notas

Instituto Nacional de Carnes (INAC), Estadísticas > Exportaciones: https://www.inac.uy/innovaportal/v/5540/37/innova.bs/exportaciones

Los CSV de `datos/` son los mismos del tablero [exportaciones-carne-uruguay](https://github.com/jpberitan-data/exportaciones-carne-uruguay), limpiados desde los Excel de INAC. Datos hasta diciembre de 2025, en USD FOB corrientes (sin ajustar por inflación).

- El precio anual (consultas 01, 02 y 07) usa toneladas **peso canal**. El precio por destino (consulta 03) usa toneladas **peso embarque**, que es como INAC publica la serie por destino. Por eso no se comparan entre sí.
- INAC cambió agrupaciones con los años (NAFTA pasó a USMCA, Reino Unido salió de la Unión Europea). Cada destino quedó en el mercado de su último dato.

## Parte de la serie «Kilos y pesos»

Este repositorio es el complemento en SQL de la serie: seis tableros con datos públicos que desarman totales que parecen simples. ¿Se vendió más, o se vendió más caro?

| Capítulo | Tablero | Pregunta |
|---|---|---|
| 1 | [Exportaciones de carne](https://github.com/jpberitan-data/exportaciones-carne-uruguay) | ¿El récord de 2025 fue de toneladas o de precio? |
| 2 | [Inflación de alimentos](https://github.com/jpberitan-data/inflacion-alimentos-uruguay) | ¿Qué empuja la inflación, y por qué la carne? |
| 3 | [Del puerto al súper](https://github.com/jpberitan-data/del-puerto-al-super) | Si afuera pagan más por la carne, ¿acá la pagamos más cara? |
| 4 | [Ventas de un comercio online](https://github.com/jpberitan-data/ventas-retail-online) | ¿Creció por más pedidos o por más ticket? |
| 5 | [Concentración de compradores](https://github.com/jpberitan-data/concentracion-de-compradores) | ¿Cuánto se depende de los clientes más grandes? |
| 6 | [Plantilla de precio, volumen y mezcla](https://github.com/jpberitan-data/plantilla-precio-volumen-mezcla) | ¿Cómo desarmar cualquier total en tres efectos? |

## Qué hay en el repositorio

| Carpeta | Para qué |
|---|---|
| `datos/` | Los 6 CSV de origen |
| `sql/` | Esquema, vistas y las 10 consultas |
| `scripts/` | Carga de la base y ejecución de las consultas |
| `base/` | La base SQLite ya armada |
| `resultados/` | El resultado de cada consulta, en CSV y en tabla |
| `capturas/` | La lámina y las imágenes de la base de este README |

## Contacto

[LinkedIn](https://www.linkedin.com/in/jpberitan-data/)
