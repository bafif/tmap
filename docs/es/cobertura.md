# Cobertura de la enciclopedia

[English](../en/coverage.md)

> Este archivo lo genera `tools/enciclopedia/cobertura.py` a partir de los paquetes, de la asignación de población (`tools/enciclopedia/poblacion_regiones.json`) y de los datos del mapa; no se edita a mano. `python3 tools/enciclopedia/cobertura.py` lo rehace y `validar.py` avisa cuando quedó viejo.

## En números

- **Regiones:** 108 (81 de primer nivel) en 59 paquetes.
- **Tierra firme dentro de alguna región:** 99,6 % de los 135,4 millones de km² del mapa (sin la Antártida), medido con las 58 235 unidades del mapa.
- **Población:** 64 regiones tienen serie propia y 44 se cuentan dentro de otra; 26 tienen además estimaciones curadas de especialistas.
- **Capas:** 106 regiones con eras y 106 con religiones, culturas o idiomas.
- **Elementos:** 4749 fuentes (243 sin lugar de escritura), 4828 personas, 5070 hechos y 1939 lugares.

## Población: qué parte del mundo cubre cada época

La población mundial y la de cada país salen de Our World in Data (actualización del 2024-07-15): HYDE 3.3 hasta 1799, Gapminder v7 de 1800 a 1949 y la ONU (World Population Prospects 2024) desde 1950, siempre en las fronteras actuales. «Con serie» es la parte de la población mundial que vive en países asignados a alguna región. «Con estimación curada» es la parte que vive en regiones que, a menos de cien años de esa fecha, tienen además una estimación publicada por especialistas para esa región (Russell, Urlanis, Butzer, DellaPergola…); el resto es solo el modelo por país.

| Año | Población mundial | Con serie | Con estimación curada |
|---|---|---|---|
| 10000 a. C. | 4,5 millones | 99,9 % | 0,0 % |
| 5000 a. C. | 19,2 millones | 99,7 % | 0,0 % |
| 3000 a. C. | 44,6 millones | 99,6 % | 2,2 % |
| 1000 a. C. | 110,5 millones | 99,5 % | 0,0 % |
| 1 | 232,3 millones | 99,6 % | 35,2 % |
| 500 | 253,4 millones | 99,6 % | 5,7 % |
| 1000 | 323,5 millones | 99,7 % | 9,3 % |
| 1300 | 456,2 millones | 99,6 % | 16,2 % |
| 1500 | 503,1 millones | 99,6 % | 13,7 % |
| 1700 | 595,5 millones | 99,5 % | 0,1 % |
| 1800 | 983,1 millones | 99,7 % | 0,0 % |
| 1900 | 1,63 mil millones | 99,8 % | 0,0 % |
| 1950 | 2,49 mil millones | 100,0 % | 0,1 % |
| 2000 | 6,17 mil millones | 100,0 % | 0,2 % |
| 2023 | 8,09 mil millones | 100,0 % | 0,2 % |

Antes del año 1, HYDE extrapola con modelos de densidad y uso del suelo: las cifras son órdenes de magnitud, no recuentos. En las islas que se poblaron tarde (Islandia, Madagascar, el Caribe, Nueva Zelanda) se omiten los años anteriores al poblamiento.

## Regiones

Eras: cantidad y período. Población: estimaciones curadas y países que suma la serie (códigos ISO). Capas: entradas de religión · cultura · idioma. Elementos: fuentes · hechos · lugares que nombran la región.

| Región | Paquete | Eras | Población | Capas | Elementos |
|---|---|---|---|---|---|
| Amazonía brasileña (en Brasil) | areas-culturales-de-america | 9 (11000 a. C. a hoy) | sin serie propia; cuenta en Brasil | 8 · 13 · 10 | 3 · 16 · 5 |
| Bosques del noreste (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 7 (14000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 11 · 21 · 11 | 63 · 150 · 30 |
| California indígena (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 6 (11000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 5 · 8 · 7 | 1 · 14 · 3 |
| Costa noroeste (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 5 (11800 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 5 · 7 · 9 | 9 · 15 · 3 |
| Gran Cuenca (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 7 (12300 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 7 · 8 · 7 | 5 · 3 · 2 |
| Grandes Llanuras (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 7 (13500 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 7 · 14 · 8 | 12 · 28 · 8 |
| Meseta del Columbia (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 6 (14000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 5 · 6 · 7 | 1 · 2 · 1 |
| Subártico norteamericano (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 6 (12000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 7 · 8 · 7 | 1 · 7 · 4 |
| Sudeste norteamericano (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 8 (12550 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 8 · 19 · 11 | 27 · 57 · 18 |
| Suroeste norteamericano (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 10 (21000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 6 · 17 · 11 | 16 · 37 · 15 |
| Área maya (en Mesoamérica) | areas-culturales-de-america | 8 (11000 a. C. a hoy) | curada: Canuto et al. (750–750); sin serie propia; cuenta en Mesoamérica | 9 · 11 · 8 | 5 · 59 · 37 |
| Ártico norteamericano (en Norteamérica (Estados Unidos y Canadá)) | areas-culturales-de-america | 6 (11000 a. C. a hoy) | curada: Ubelaker (1500–1500); sin serie propia; cuenta en Norteamérica (Estados Unidos y Canadá) | 7 · 10 · 10 | 18 · 30 · 6 |
| Alemania y los Países Bajos | edad-media | 19 (5500 a. C. a hoy) | curada: Urlanis (1000–1500); por país: DEU, AUT, NLD, BEL, CHE, LUX, LIE | 24 · 18 · 15 | 257 · 207 · 40 |
| Balcanes | edad-media | 12 (6500 a. C. a hoy) | por país: SRB, HRV, BIH, MNE, MKD, ALB, BGR, SVN, OWID_KOS | 14 · 25 · 18 | 83 · 59 · 5 |
| Bohemia y Moravia | edad-media | 18 (5500 a. C. a hoy) | por país: CZE | 19 · 15 · 8 | 43 · 33 · 4 |
| Britania | edad-media | 15 (5500 a. C. a hoy) | curada: Alcock, Harper, Urlanis (150–1500); por país: GBR, IMN, GGY, JEY | 18 · 18 · 15 | 403 · 352 · 95 |
| Cerdeña y Córcega | edad-media | 9 (3400 a. C. a hoy) | sin serie propia; cuenta en Italia | 8 · 17 · 10 | 13 · 25 · 12 |
| Escandinavia | edad-media | 10 (3400 a. C. a hoy) | curada: Urlanis (1000–1500); por país: SWE, NOR, DNK, FRO, SJM | 12 · 9 · 7 | 70 · 60 · 17 |
| Estepa póntica | edad-media | 13 (3400 a. C. a hoy) | sin serie propia; cuenta en Rus | 18 · 24 · 12 | 68 · 46 · 3 |
| Finlandia | edad-media | 8 (3400 a. C. a hoy) | por país: FIN | 10 · 10 · 8 | 12 · 7 · 2 |
| Francia | edad-media | 17 (5800 a. C. a hoy) | curada: Frier, Harper, Russell (14–1450); por país: FRA, MCO | 21 · 21 · 22 | 382 · 300 · 55 |
| Hungría | edad-media | 17 (6000 a. C. a hoy) | curada: Russell (500–1450); por país: HUN, SVK | 24 · 29 · 16 | 40 · 45 · 9 |
| Irlanda | edad-media | 12 (5500 a. C. a hoy) | curada: Urlanis (1000–1500); por país: IRL | 10 · 8 · 10 | 136 · 72 · 35 |
| Islandia | edad-media | 7 (3400 a. C. a hoy) | curada: Censo de Islandia de 1703 (1703–1703); por país: ISL | 8 · 4 · 4 | 11 · 6 · 2 |
| Península ibérica | edad-media | 16 (5600 a. C. a hoy) | curada: Frier, Harper, Russell (14–1450); por país: ESP, PRT, AND, GIB | 23 · 27 · 23 | 243 · 239 · 77 |
| Polonia | edad-media | 16 (5500 a. C. a hoy) | curada: Russell (1000–1450); por país: POL | 12 · 16 · 10 | 48 · 46 · 8 |
| Prusia, Lituania y Livonia | edad-media | 9 (3400 a. C. a hoy) | por país: EST, LVA, LTU | 14 · 13 · 11 | 23 · 13 · 3 |
| Rus | edad-media | 13 (3400 a. C. a hoy) | curada: Russell (1000–1450); por país: RUS, UKR, BLR | 18 · 26 · 21 | 125 · 72 · 9 |
| Sicilia y Malta | edad-media | 16 (3400 a. C. a hoy) | sin serie propia; cuenta en Italia | 12 · 16 · 14 | 23 · 23 · 15 |
| Valaquia y Moldavia | edad-media | 10 (6000 a. C. a hoy) | por país: ROU, MDA | 15 · 30 · 21 | 31 · 22 · 0 |
| Alto Egipto (en Egipto) | egipto | — | sin serie propia; cuenta en Egipto | — · — · — | 10 · 172 · 103 |
| Bajo Egipto (en Egipto) | egipto | — | sin serie propia; cuenta en Egipto | — · — · — | 8 · 163 · 25 |
| Egipto | egipto | 27 (5300 a. C. a hoy) | curada: Butzer (3000 a. C.–150 a. C.); por país: EGY | 12 · 13 · 10 | 293 · 355 · 172 |
| Nubia | egipto | 17 (3400 a. C. a hoy) | sin serie propia; cuenta en Sudán y Sudán del Sur | 11 · 13 · 14 | 33 · 59 · 34 |
| Anatolia | mundo | 13 (3400 a. C. a hoy) | curada: Frier, Harper (14–164); por país: TUR | 17 · 17 · 20 | 212 · 292 · 82 |
| Andes centrales | mundo | 10 (3400 a. C. a hoy) | por país: PER, BOL | 10 · 25 · 10 | 268 · 224 · 74 |
| China (cuencas del Amarillo y el Yangtsé) | mundo | 15 (3400 a. C. a hoy) | curada: Hanshu, Sima Biao (2–140); por país: CHN, HKG, MAC | 10 · 11 · 6 | 62 · 87 · 26 |
| Grecia | mundo | 12 (3400 a. C. a hoy) | por país: GRC | 13 · 17 · 14 | 140 · 176 · 123 |
| India (cuencas del Indo y el Ganges) | mundo | 11 (3400 a. C. a hoy) | por país: IND, PAK, BGD, NPL, BTN | 7 · 10 · 5 | 56 · 78 · 38 |
| Italia | mundo | 17 (6000 a. C. a hoy) | curada: Frier, Harper, Russell, Scheidel (14–1450); por país: ITA, SMR, VAT, MLT | 13 · 20 · 20 | 201 · 149 · 26 |
| Levante | mundo | 16 (3500 a. C. a hoy) | suma de sus hijas: ISR, PSE, LBN, SYR, JOR | 17 · 14 · 14 | 104 · 392 · 174 |
| Mesoamérica | mundo | 9 (3400 a. C. a hoy) | por país: MEX, GTM, BLZ, SLV | 8 · 24 · 10 | 303 · 227 · 98 |
| Mesopotamia | mundo | 22 (4000 a. C. a hoy) | por país: IRQ | 9 · 11 · 12 | 246 · 347 · 103 |
| Persia (meseta iraní) | mundo | 16 (3400 a. C. a hoy) | por país: IRN | 14 · 11 · 17 | 96 · 150 · 32 |
| Río de la Plata | mundo | 7 (10000 a. C. a hoy) | por país: ARG, URY, PRY | 6 · 14 · 6 | 511 · 588 · 94 |
| Armórica (Bretaña) (en Francia) | mundo-celta | 8 (5000 a. C. a hoy) | sin serie propia; cuenta en Francia | 7 · 11 · 10 | 9 · 16 · 5 |
| Caledonia (en Britania) | mundo-celta | 8 (4000 a. C. a hoy) | sin serie propia; cuenta en Britania | 10 · 10 · 11 | 10 · 31 · 17 |
| Celtiberia (en Península ibérica) | mundo-celta | 9 (5500 a. C. a hoy) | sin serie propia; cuenta en Península ibérica | 13 · 8 · 9 | 15 · 35 · 8 |
| Galacia (en Anatolia) | mundo-celta | 8 (1650 a. C. a hoy) | sin serie propia; cuenta en Anatolia | 9 · 7 · 7 | 12 · 77 · 18 |
| Galecia (Gallaecia) (en Península ibérica) | mundo-celta | 9 (4800 a. C. a hoy) | sin serie propia; cuenta en Península ibérica | 9 · 10 · 10 | 7 · 16 · 7 |
| Galia Cisalpina (en Italia) | mundo-celta | 15 (5500 a. C. a hoy) | sin serie propia; cuenta en Italia | 13 · 18 · 13 | 10 · 35 · 4 |
| Nórico (en Alemania y los Países Bajos) | mundo-celta | 12 (5500 a. C. a hoy) | sin serie propia; cuenta en Alemania y los Países Bajos | 16 · 11 · 10 | 9 · 13 · 3 |
| Afganistán | regiones-del-mundo | 15 (3400 a. C. a hoy) | por país: AFG | 19 · 18 · 16 | 11 · 14 · 5 |
| Amazonía andina (oriente peruano y boliviano) | regiones-del-mundo | 5 (1682 a hoy) | sin serie propia; cuenta en Andes centrales | 6 · 8 · 9 | 33 · 44 · 6 |
| Aridoamérica (norte de México) | regiones-del-mundo | 4 (1546 a hoy) | sin serie propia; cuenta en Mesoamérica | 5 · 8 · 6 | 32 · 37 · 4 |
| Asia central | regiones-del-mundo | 17 (3400 a. C. a hoy) | por país: KAZ, UZB, TKM, KGZ, TJK | 24 · 27 · 18 | 19 · 30 · 9 |
| Australia | regiones-del-mundo | 3 (1788 a hoy) | por país: AUS | 13 · 8 · 9 | 6 · 7 · 3 |
| Brasil | regiones-del-mundo | 4 (1500 a hoy) | por país: BRA | 14 · 15 · 13 | 138 · 143 · 29 |
| Caribe | regiones-del-mundo | 5 (1492 a hoy) | por país: CUB, HTI, DOM, JAM, PRI, BHS, TTO, BRB, ATG, DMA, GRD, KNA, LCA, VCT, ABW, CUW, VIR, VGB, CYM, TCA, AIA, MSR, SXM, MAF, BLM, BES, GLP, MTQ | 15 · 22 · 26 | 171 · 127 · 29 |
| Centroamérica (de Honduras a Panamá) | regiones-del-mundo | 4 (1502 a hoy) | por país: HND, NIC, CRI, PAN | 7 · 11 · 8 | 33 · 41 · 8 |
| Chile | regiones-del-mundo | 5 (7000 a. C. a hoy) | por país: CHL | 14 · 19 · 13 | 87 · 119 · 19 |
| China meridional | regiones-del-mundo | 10 (214 a. C. a hoy) | sin serie propia; cuenta en China (cuencas del Amarillo y el Yangtsé) | 11 · 5 · 7 | 5 · 11 · 0 |
| Corea | regiones-del-mundo | 8 (107 a. C. a hoy) | por país: KOR, PRK | 20 · 13 · 9 | 10 · 4 · 1 |
| Cáucaso | regiones-del-mundo | 13 (3400 a. C. a hoy) | por país: GEO, AZE | 17 · 24 · 20 | 9 · 16 · 7 |
| Etiopía y el Cuerno de África | regiones-del-mundo | 9 (3400 a. C. a hoy) | por país: ETH, ERI, DJI, SOM | 13 · 10 · 13 | 13 · 12 · 3 |
| Gran Chaco | regiones-del-mundo | 4 (1884 a hoy) | sin serie propia; cuenta en Río de la Plata | 8 · 7 · 7 | 85 · 22 · 2 |
| Groenlandia | regiones-del-mundo | 6 (3400 a. C. a hoy) | por país: GRL | 9 · 6 · 6 | 30 · 25 · 6 |
| Insulindia (sudeste asiático insular) | regiones-del-mundo | 8 (3400 a. C. a hoy) | por país: IDN, MYS, SGP, BRN, PHL, TLS | 13 · 11 · 18 | 13 · 16 · 2 |
| Japón | regiones-del-mundo | 11 (14000 a. C. a hoy) | por país: JPN | 7 · 14 · 11 | 16 · 18 · 10 |
| Lejano Oriente ruso | regiones-del-mundo | 13 (700 a. C. a hoy) | sin serie propia; cuenta en Rus | 13 · 10 · 10 | 9 · 4 · 0 |
| Madagascar y las islas del Índico | regiones-del-mundo | 6 (3400 a. C. a hoy) | por país: MDG, COM, MUS, SYC, REU, MYT | 10 · 8 · 4 | 2 · 1 · 0 |
| Manchuria | regiones-del-mundo | 18 (3400 a. C. a hoy) | sin serie propia; cuenta en China (cuencas del Amarillo y el Yangtsé) | 10 · 20 · 10 | 3 · 7 · 1 |
| Melanesia | regiones-del-mundo | 4 (1350 a. C. a hoy) | por país: PNG, SLB, VUT, NCL, FJI | 9 · 9 · 8 | 8 · 10 · 2 |
| Micronesia | regiones-del-mundo | 5 (3400 a. C. a hoy) | por país: FSM, PLW, GUM, MNP, MHL, NRU, KIR | 8 · 8 · 9 | 7 · 7 · 1 |
| Mongolia | regiones-del-mundo | 15 (3400 a. C. a hoy) | por país: MNG | 16 · 17 · 13 | 4 · 5 · 0 |
| Noreste de la India | regiones-del-mundo | 6 (3400 a. C. a hoy) | sin serie propia; cuenta en India (cuencas del Indo y el Ganges) | 10 · 5 · 8 | 3 · 1 · 0 |
| Noroeste argentino y Cuyo | regiones-del-mundo | 4 (1480 a hoy) | sin serie propia; cuenta en Río de la Plata | 10 · 12 · 6 | 164 · 142 · 21 |
| Norte de Rusia | regiones-del-mundo | 8 (3400 a. C. a hoy) | sin serie propia; cuenta en Rus | 9 · 7 · 7 | 17 · 4 · 0 |
| Norte de Sudamérica | regiones-del-mundo | 5 (3800 a. C. a hoy) | por país: COL, VEN, ECU, GUY, SUR, GUF | 11 · 20 · 13 | 126 · 166 · 46 |
| Norteamérica (Estados Unidos y Canadá) | regiones-del-mundo | 8 (3400 a. C. a hoy) | por país: USA, CAN, BMU, SPM | 21 · 23 · 15 | 475 · 483 · 113 |
| Nueva Zelanda (Aotearoa) | regiones-del-mundo | 5 (3400 a. C. a hoy) | por país: NZL | 16 · 9 · 8 | 0 · 1 · 0 |
| Paraguay oriental | regiones-del-mundo | 5 (1537 a hoy) | sin serie propia; cuenta en Río de la Plata | 8 · 9 · 6 | 54 · 60 · 1 |
| Patagonia argentina | regiones-del-mundo | 3 (1520 a hoy) | sin serie propia; cuenta en Río de la Plata | 8 · 8 · 10 | 137 · 57 · 13 |
| Polinesia | regiones-del-mundo | 5 (3400 a. C. a hoy) | por país: WSM, ASM, TON, NIU, WLF, TKL, COK, PYF, TUV | 10 · 7 · 7 | 15 · 16 · 6 |
| Sahara (norte) | regiones-del-mundo | 7 (9000 a. C. a hoy) | sin serie propia; cuenta en Magreb | 6 · 8 · 10 | 13 · 7 · 4 |
| Siberia | regiones-del-mundo | 14 (3400 a. C. a hoy) | sin serie propia; cuenta en Rus | 18 · 17 · 13 | 11 · 19 · 1 |
| Somalia, Yibuti y el Ogaden (en Etiopía y el Cuerno de África) | regiones-del-mundo | 6 (800 a hoy) | sin serie propia; cuenta en Etiopía y el Cuerno de África | 3 · 1 · 2 | 0 · 0 · 0 |
| Sri Lanka | regiones-del-mundo | 8 (3400 a. C. a hoy) | por país: LKA, MDV | 8 · 6 · 6 | 1 · 0 · 0 |
| Sudeste asiático continental | regiones-del-mundo | 13 (3400 a. C. a hoy) | por país: MMR, THA, LAO, KHM, VNM | 17 · 20 · 14 | 22 · 24 · 9 |
| Sudán y Sudán del Sur | regiones-del-mundo | 15 (3400 a. C. a hoy) | por país: SDN, SSD | 17 · 21 · 15 | 11 · 10 · 2 |
| Sur de la India (Decán) | regiones-del-mundo | 13 (3400 a. C. a hoy) | sin serie propia; cuenta en India (cuencas del Indo y el Ganges) | 14 · 11 · 12 | 4 · 8 · 6 |
| Taiwán | regiones-del-mundo | 7 (1624 a hoy) | por país: TWN | 12 · 12 · 10 | 4 · 8 · 0 |
| Turquestán oriental (Xinjiang) | regiones-del-mundo | 16 (3400 a. C. a hoy) | sin serie propia; cuenta en China (cuencas del Amarillo y el Yangtsé) | 21 · 19 · 15 | 4 · 9 · 1 |
| Tíbet | regiones-del-mundo | 8 (499 a. C. a hoy) | sin serie propia; cuenta en China (cuencas del Amarillo y el Yangtsé) | 7 · 8 · 6 | 1 · 3 · 1 |
| Volga y Urales | regiones-del-mundo | 13 (3400 a. C. a hoy) | sin serie propia; cuenta en Rus | 16 · 24 · 17 | 33 · 17 · 3 |
| África austral | regiones-del-mundo | 7 (200 a. C. a hoy) | por país: ZAF, NAM, BWA, ZWE, MOZ, ZMB, MWI, LSO, SWZ | 12 · 17 · 11 | 8 · 2 · 1 |
| África central | regiones-del-mundo | 7 (3400 a. C. a hoy) | por país: TCD, CMR, CAF, GNQ, GAB, COG, COD, AGO, STP | 11 · 23 · 16 | 10 · 6 · 2 |
| África occidental | regiones-del-mundo | 10 (3400 a. C. a hoy) | por país: SEN, GMB, GNB, GIN, SLE, LBR, CIV, GHA, TGO, BEN, NGA, BFA, MLI, NER, MRT, CPV | 9 · 31 · 14 | 14 · 11 · 9 |
| África oriental (Grandes Lagos y costa suajili) | regiones-del-mundo | 7 (3200 a. C. a hoy) | por país: KEN, UGA, TZA, RWA, BDI | 15 · 17 · 15 | 14 · 10 · 6 |
| Arabia | tierra-santa | 14 (3400 a. C. a hoy) | por país: SAU, YEM, OMN, ARE, QAT, BHR, KWT | 12 · 7 · 8 | 54 · 55 · 32 |
| Armenia (meseta armenia) | tierra-santa | 14 (3400 a. C. a hoy) | por país: ARM | 12 · 11 · 12 | 20 · 35 · 15 |
| Chipre | tierra-santa | 15 (3400 a. C. a hoy) | por país: CYP | 8 · 7 · 8 | 14 · 32 · 16 |
| Cilicia (en Anatolia) | tierra-santa | 8 (1500 a. C. a hoy) | sin serie propia; cuenta en Anatolia | 6 · 4 · 4 | 7 · 18 · 10 |
| Líbano (en Levante) | tierra-santa | 9 (3000 a. C. a hoy) | por país: LBN | 5 · 5 · 4 | 56 · 59 · 10 |
| Magreb | tierra-santa | 15 (3400 a. C. a hoy) | por país: MAR, DZA, TUN, LBY, ESH | 10 · 8 · 10 | 28 · 38 · 18 |
| Siria (en Levante) | tierra-santa | 22 (3500 a. C. a hoy) | por país: SYR | 13 · 11 · 18 | 163 · 209 · 49 |
| Tierra Santa (en Levante) | tierra-santa | 26 (12500 a. C. a hoy) | curada: Censos del Mandato británico de Palestina, DellaPergola, Oficina Central de Estadística de Israel, Village Statistics del gobierno del Mandato (1–2023); por país: ISR, PSE | 20 · 14 · 16 | 258 · 259 · 101 |
| Transjordania (en Levante) | tierra-santa | 11 (1200 a. C. a hoy) | por país: JOR | 4 · 4 · 3 | 22 · 24 · 23 |

## Lo que falta

### Tierra sin región

0,4 % de la tierra firme del mapa queda fuera de toda región. Por entidad política de Cliopatria en 2024 (solo las que suman más de 10 000 km²):

- Sin entidad política en Cliopatria: 172 683 km²
- Reino de Noruega: 62 031 km²
- Irak: 34 709 km²
- República Popular China: 31 878 km²
- Rusia: 22 873 km²
- Estados Unidos: 21 468 km²
- México: 18 730 km²
- Turquía: 14 874 km²
- Irán: 12 191 km²
- Quinta República francesa: 11 012 km²
- India: 10 513 km²
- Reino de Jordania: 10 092 km²

### Países sin región en la población

Territorios de la tabla de Our World in Data que ninguna región suma (población de 2023):

- Saint Helena (SHN): 5 316
- Falkland Islands (FLK): 3 498

### Regiones sin serie de población propia

Las series por país no se pueden partir: estas regiones no tienen población propia y se cuentan en otra.

- Alto Egipto: Parte de Egipto.
- Amazonía andina (oriente peruano y boliviano): Parte de Perú y Bolivia.
- Amazonía brasileña: Parte de Brasil.
- Aridoamérica (norte de México): Parte de México.
- Armórica (Bretaña): Parte de Francia (Bretaña).
- Bajo Egipto: Parte de Egipto.
- Bosques del noreste: Parte de los Estados Unidos y de Canadá.
- Caledonia: Parte de Britania: las series por país no separan Escocia del Reino Unido.
- California indígena: Parte de los Estados Unidos.
- Celtiberia: Parte de la península ibérica (España).
- Cerdeña y Córcega: Cerdeña se cuenta en Italia y Córcega en Francia.
- China meridional: Parte de China, con Hong Kong y Macao.
- Cilicia: Parte de Turquía (región Anatolia).
- Costa noroeste: Parte de los Estados Unidos y de Canadá.
- Estepa póntica: Su población se cuenta en Ucrania y Rusia (región Rus).
- Galacia: Parte de Anatolia (Turquía).
- Galecia (Gallaecia): Parte de la península ibérica (España y Portugal).
- Galia Cisalpina: Parte de Italia: las series por país no separan el norte.
- Gran Chaco: Se reparte entre Argentina y Paraguay (región Río de la Plata) y Bolivia (región Andes).
- Gran Cuenca: Parte de los Estados Unidos.
- Grandes Llanuras: Parte de los Estados Unidos y de Canadá.
- Lejano Oriente ruso: Parte de Rusia (región Rus).
- Manchuria: Parte de China.
- Meseta del Columbia: Parte de los Estados Unidos y de Canadá.
- Noreste de la India: Parte de la India y de Bangladés.
- Noroeste argentino y Cuyo: Parte de la Argentina.
- Norte de Rusia: Parte de Rusia (región Rus).
- Nubia: Se reparte entre Sudán (región Sudán) y Egipto.
- Nórico: Parte de la región de Alemania y los Países Bajos (Austria).
- Paraguay oriental: Parte de Paraguay.
- Patagonia argentina: Parte de la Argentina.
- Sahara (norte): Su población se cuenta en los países del Magreb.
- Siberia: Parte de Rusia (región Rus).
- Sicilia y Malta: Las series por país no separan Sicilia de Italia.
- Somalia, Yibuti y el Ogaden: Somalia, Yibuti y el este de Etiopía.
- Subártico norteamericano: Parte de Canadá y de los Estados Unidos (Alaska).
- Sudeste norteamericano: Parte de los Estados Unidos.
- Sur de la India (Decán): Parte de la India.
- Suroeste norteamericano: Parte de los Estados Unidos.
- Turquestán oriental (Xinjiang): Parte de China.
- Tíbet: Parte de China; Bután y Nepal se cuentan en la India.
- Volga y Urales: Parte de Rusia (región Rus).
- Área maya: Parte de México, Guatemala y Belice.
- Ártico norteamericano: Parte de los Estados Unidos (Alaska) y de Canadá.

### Regiones sin religiones, culturas ni idiomas (2)

Alto Egipto, Bajo Egipto.

### Regiones sin eras (2)

Alto Egipto, Bajo Egipto.

### Límites de los datos de población

- Las series por país usan las fronteras actuales: una región histórica más chica o más grande que sus países (la Rus, Mesoamérica, los Andes) recibe la población de los países enteros, y la nota de cada serie lo dice.
- Entre una estimación curada y la serie por país puede haber un salto: son métodos y territorios distintos, y el gráfico muestra la fuente de cada punto.
- Our World in Data no publica los escenarios bajo y alto de HYDE, así que las series no tienen rango de incertidumbre. Las grillas de HYDE, que permitirían sumar la población dentro de cada polígono, están en el servidor de la Universidad de Utrecht detrás de una verificación anti-bots.
