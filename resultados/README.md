# Resultados de las consultas

Generado con `python scripts/correr_consultas.py`. Cada tabla sale del archivo de `sql/` con el mismo número.

## 01 · ¿2025 fue un récord de toneladas o de precio?

Consulta: [`sql/01_resumen_anual.sql`](../sql/01_resumen_anual.sql)

| Año | Millones USD | Miles t peso canal | USD por t | Var. valor % | Var. toneladas % | Var. precio % | Puesto en valor | Puesto en toneladas | Puesto en precio |
|---|---|---|---|---|---|---|---|---|---|
| 2016 | 1.474,7 | 433,8 | 3.399 | 0,7 | 12,2 | -10,2 | 10 | 11 | 15 |
| 2017 | 1.542,1 | 446,6 | 3.453 | 4,6 | 2,9 | 1,6 | 9 | 10 | 14 |
| 2018 | 1.670,2 | 474,4 | 3.521 | 8,3 | 6,2 | 2,0 | 7 | 7 | 13 |
| 2019 | 1.823,3 | 469,6 | 3.883 | 9,2 | -1,0 | 10,3 | 6 | 8 | 8 |
| 2020 | 1.592,6 | 424,3 | 3.754 | -12,6 | -9,7 | -3,3 | 8 | 12 | 12 |
| 2021 | 2.463,6 | 572,2 | 4.305 | 54,7 | 34,9 | 14,7 | 3 | 1 | 3 |
| 2022 | 2.632,3 | 533,2 | 4.937 | 6,8 | -6,8 | 14,7 | 2 | 3 | 2 |
| 2023 | 2.108,8 | 505,2 | 4.174 | -19,9 | -5,2 | -15,5 | 4 | 4 | 5 |
| 2024 | 2.095,5 | 496,2 | 4.223 | -0,6 | -1,8 | 1,2 | 5 | 5 | 4 |
| 2025 | 2.748,9 | 545,8 | 5.036 | 31,2 | 10,0 | 19,3 | 1 | 2 | 1 |

## 02 · ¿Cuánto del crecimiento de 2025 vino del precio y cuánto del volumen?

Consulta: [`sql/02_precio_o_volumen.sql`](../sql/02_precio_o_volumen.sql)

| Componente | Millones USD | % de la variación |
|---|---|---|
| Efecto volumen | 209,6 | 32,1 |
| Efecto precio | 443,8 | 67,9 |
| Variación total 2024-2025 | 653,4 | 100,0 |
| Control (tiene que dar 0) | 0,0 |  |

## 03 · ¿A quién le vendemos y a qué precio? Los 10 destinos de 2025

Consulta: [`sql/03_destinos_2025.sql`](../sql/03_destinos_2025.sql)

| Puesto | Destino | Millones USD | Miles t | USD por t | Participación % | Acumulado % |
|---|---|---|---|---|---|---|
| 1 | Estados Unidos | 946,1 | 189,2 | 5.001 | 34,4 | 34,4 |
| 2 | China | 723,4 | 191,8 | 3.771 | 26,3 | 60,7 |
| 3 | Países Bajos | 284,4 | 34,8 | 8.170 | 10,3 | 71,1 |
| 4 | Italia | 123,2 | 16,9 | 7.302 | 4,5 | 75,6 |
| 5 | Israel | 94,9 | 16,4 | 5.776 | 3,5 | 79,0 |
| 6 | Canadá | 59,4 | 13,6 | 4.364 | 2,2 | 81,2 |
| 7 | Brasil | 59,0 | 8,1 | 7.278 | 2,1 | 83,3 |
| 8 | Portugal | 57,0 | 7,3 | 7.842 | 2,1 | 85,4 |
| 9 | Alemania | 56,1 | 5,9 | 9.583 | 2,0 | 87,4 |
| 10 | Reino Unido | 53,7 | 8,3 | 6.444 | 2,0 | 89,4 |

## 04 · ¿Quién fue el primer comprador cada año, y cuándo cambió?

Consulta: [`sql/04_primer_comprador.sql`](../sql/04_primer_comprador.sql)

| Año | Primer comprador | Millones USD | Participación % | Cambio |
|---|---|---|---|---|
| 2004 | Estados Unidos | 373,9 | 59,7 |  |
| 2005 | Estados Unidos | 506,5 | 65,3 |  |
| 2006 | Estados Unidos | 297,1 | 30,7 |  |
| 2007 | Estados Unidos | 315,1 | 37,6 |  |
| 2008 | Rusia | 283,3 | 23,2 | Cambio de líder |
| 2009 | Rusia | 177,7 | 18,3 |  |
| 2010 | Rusia | 281,7 | 25,0 |  |
| 2011 | Rusia | 321,5 | 24,0 |  |
| 2012 | Rusia | 256,8 | 17,8 |  |
| 2013 | China | 264,7 | 19,8 | Cambio de líder |
| 2014 | China | 276,9 | 18,8 |  |
| 2015 | China | 480,8 | 32,8 |  |
| 2016 | China | 497,8 | 33,8 |  |
| 2017 | China | 609,3 | 39,5 |  |
| 2018 | China | 726,9 | 43,5 |  |
| 2019 | China | 1.074,2 | 58,9 |  |
| 2020 | China | 748,8 | 47,0 |  |
| 2021 | China | 1.447,5 | 58,8 |  |
| 2022 | China | 1.482,4 | 56,3 |  |
| 2023 | China | 989,2 | 46,9 |  |
| 2024 | Estados Unidos | 659,1 | 31,5 | Cambio de líder |
| 2025 | Estados Unidos | 946,1 | 34,4 |  |

## 05 · ¿Cuánto dependemos de los compradores más grandes?

Consulta: [`sql/05_concentracion.sql`](../sql/05_concentracion.sql)

| Año | Índice HHI | Top 2 % | China % | Estados Unidos % | Destinos con ventas |
|---|---|---|---|---|---|
| 2004 | 3.785 | 71,7 | 0,0 | 59,7 | 51 |
| 2005 | 4.373 | 72,2 | 0,0 | 65,3 | 53 |
| 2006 | 1.520 | 49,7 | 0,0 | 30,7 | 55 |
| 2007 | 1.703 | 46,5 | 0,6 | 37,6 | 55 |
| 2008 | 939 | 32,5 | 1,5 | 8,5 | 67 |
| 2009 | 743 | 28,0 | 4,6 | 9,7 | 74 |
| 2010 | 961 | 33,2 | 3,2 | 8,3 | 66 |
| 2011 | 977 | 33,1 | 3,2 | 9,1 | 65 |
| 2012 | 841 | 29,1 | 5,5 | 11,0 | 61 |
| 2013 | 934 | 32,1 | 19,8 | 12,3 | 55 |
| 2014 | 953 | 33,3 | 18,8 | 14,5 | 52 |
| 2015 | 1.694 | 52,7 | 32,8 | 19,9 | 54 |
| 2016 | 1.675 | 49,9 | 33,8 | 16,2 | 48 |
| 2017 | 2.033 | 54,4 | 39,5 | 14,9 | 49 |
| 2018 | 2.290 | 58,0 | 43,5 | 14,5 | 46 |
| 2019 | 3.760 | 72,7 | 58,9 | 13,8 | 46 |
| 2020 | 2.719 | 66,5 | 47,0 | 19,5 | 41 |
| 2021 | 3.687 | 71,0 | 58,8 | 12,3 | 47 |
| 2022 | 3.466 | 70,5 | 56,3 | 14,2 | 47 |
| 2023 | 2.689 | 66,3 | 46,9 | 19,4 | 55 |
| 2024 | 2.042 | 61,4 | 30,0 | 31,5 | 55 |
| 2025 | 2.046 | 60,7 | 26,3 | 34,4 | 58 |

## 06 · ¿En qué meses se exporta más? Índice estacional 2015-2025

Consulta: [`sql/06_estacionalidad.sql`](../sql/06_estacionalidad.sql)

| Mes | Índice toneladas | Índice precio | Mínimo | Máximo |
|---|---|---|---|---|
| 1 | 85,7 | 97,5 | 67,5 | 108,9 |
| 2 | 97,4 | 99,3 | 80,0 | 111,8 |
| 3 | 107,2 | 99,0 | 94,6 | 116,6 |
| 4 | 96,8 | 98,1 | 78,0 | 117,4 |
| 5 | 96,5 | 101,5 | 74,2 | 113,1 |
| 6 | 102,2 | 99,5 | 86,6 | 131,9 |
| 7 | 91,0 | 100,6 | 76,6 | 109,2 |
| 8 | 95,8 | 101,9 | 82,5 | 109,8 |
| 9 | 101,7 | 101,2 | 77,3 | 116,0 |
| 10 | 101,6 | 98,8 | 81,3 | 144,1 |
| 11 | 109,0 | 101,8 | 85,6 | 131,5 |
| 12 | 115,1 | 100,8 | 93,4 | 147,2 |

## 07 · ¿La subida de 2025 es tendencia o un mes suelto? ¿Y es récord?

Consulta: [`sql/07_media_movil.sql`](../sql/07_media_movil.sql)

| Mes | Millones USD del mes | Últimos 12 meses | Var. interanual % | Máximo previo de 12 meses | Distancia al máximo % |
|---|---|---|---|---|---|
| 2025-01 | 184,4 | 2.113,2 | -1,2 | 2.997,5 | -29,5 |
| 2025-02 | 235,6 | 2.167,0 | 1,0 | 2.997,5 | -27,7 |
| 2025-03 | 208,6 | 2.217,1 | 5,9 | 2.997,5 | -26,0 |
| 2025-04 | 198,9 | 2.244,3 | 6,3 | 2.997,5 | -25,1 |
| 2025-05 | 258,6 | 2.332,4 | 11,6 | 2.997,5 | -22,2 |
| 2025-06 | 209,4 | 2.355,4 | 11,1 | 2.997,5 | -21,4 |
| 2025-07 | 229,8 | 2.445,6 | 15,0 | 2.997,5 | -18,4 |
| 2025-08 | 263,6 | 2.537,6 | 20,1 | 2.997,5 | -15,3 |
| 2025-09 | 216,4 | 2.581,1 | 22,0 | 2.997,5 | -13,9 |
| 2025-10 | 184,8 | 2.578,8 | 20,0 | 2.997,5 | -14,0 |
| 2025-11 | 315,6 | 2.681,6 | 24,6 | 2.997,5 | -10,5 |
| 2025-12 | 243,0 | 2.748,9 | 31,2 | 2.997,5 | -8,3 |

## 08 · ¿Cuánto más vale la carne enfriada que la congelada? (2025)

Consulta: [`sql/08_enfriada_congelada.sql`](../sql/08_enfriada_congelada.sql)

| Presentación | Miles t peso canal | Millones USD | USD por t | Veces la congelada | % del valor | % de las toneladas |
|---|---|---|---|---|---|---|
| Enfriada | 69,3 | 653,5 | 9.424 | 2,13 | 24,5 | 13,2 |
| Congelada | 455,5 | 2.016,7 | 4.427 | 1,00 | 75,5 | 86,8 |

## 09 · Control de calidad: ¿cierran las tablas entre sí?

Consulta: [`sql/09_validacion.sql`](../sql/09_validacion.sql)

| Año | Serie mensual (M USD) | Suma de destinos (M USD) | Diferencia % | Control |
|---|---|---|---|---|
| 2004 | 626,7 | 626,7 | 0,000 | OK |
| 2005 | 776,0 | 776,0 | 0,000 | OK |
| 2006 | 968,4 | 968,4 | 0,000 | OK |
| 2007 | 838,2 | 838,2 | 0,000 | OK |
| 2008 | 1.222,0 | 1.221,8 | 0,019 | OK |
| 2009 | 970,8 | 970,8 | 0,000 | OK |
| 2010 | 1.128,7 | 1.128,7 | 0,000 | OK |
| 2011 | 1.342,3 | 1.342,3 | 0,000 | OK |
| 2012 | 1.441,5 | 1.441,4 | 0,008 | OK |
| 2013 | 1.338,0 | 1.338,1 | 0,004 | OK |
| 2014 | 1.472,1 | 1.471,9 | 0,011 | OK |
| 2015 | 1.464,3 | 1.464,2 | 0,007 | OK |
| 2016 | 1.474,7 | 1.474,7 | 0,000 | OK |
| 2017 | 1.542,1 | 1.542,1 | 0,000 | OK |
| 2018 | 1.670,2 | 1.670,2 | 0,000 | OK |
| 2019 | 1.823,3 | 1.823,3 | 0,000 | OK |
| 2020 | 1.592,6 | 1.592,6 | 0,000 | OK |
| 2021 | 2.463,6 | 2.463,6 | 0,000 | OK |
| 2022 | 2.632,3 | 2.632,3 | 0,000 | OK |
| 2023 | 2.108,8 | 2.108,8 | 0,000 | OK |
| 2024 | 2.095,5 | 2.095,5 | 0,000 | OK |
| 2025 | 2.748,9 | 2.748,9 | 0,000 | OK |

## 10 · ¿Cuándo fueron los 12 meses de mayor valor exportado?

Consulta: [`sql/10_pico_12_meses.sql`](../sql/10_pico_12_meses.sql)

| Ventana de 12 meses | Millones USD | Puesto |
|---|---|---|
| 2021-07 a 2022-06 | 2.997,5 | 1 |
| 2021-08 a 2022-07 | 2.979,2 | 2 |
| 2021-09 a 2022-08 | 2.947,2 | 3 |
| 2021-10 a 2022-09 | 2.883,7 | 4 |
| 2021-06 a 2022-05 | 2.875,1 | 5 |
