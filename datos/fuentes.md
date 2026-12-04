# Fuentes de los datos

Todos los archivos se descargaron el **01/12/2026** del Portal de Datos Abiertos del Ecuador (https://www.datosabiertos.gob.ec). Los originales están en `datos/originales/` sin cambios.

| Id en el proyecto | Dataset (portal) | Institución | Archivo original | Licencia indicada |
|---|---|---|---|---|
| `ventas_sri` | Ventas_Compras 2025 (`ventas_compras-2025`) | SRI | `sri_ventas_compras_2025.csv` | CC BY |
| `precios_molinos` | Precios promedio mensuales de agroindustrias correspondientes a molinos empresariales | MAG | `mag_precios_molinos_2026septiembre.csv` (+ diccionario) | CC BY |
| `cartera_conafips` | CONAFIPS Cartera (saldos de cartera condensado a nivel mensual 2025) | CONAFIPS | `conafips_saldos_cartera_2025.csv` | CC No Comercial |
| `cartera_banecuador` | Cartera por provincia (octubre 2021) | BanEcuador | `banecuador_cartera_provincia_2021octubre.csv` | CC BY |
| `seguro_depositos` | 2026_COSEDE_Pago del Seguro de Depósitos (corte octubre 2026) | COSEDE | `cosede_pago_seguro_depositos_2026octubre.csv` | CC No Comercial |
| `depositos_entidades` | COSEDE_entidadescontribuyentesSD_202201 | COSEDE | `cosede_entidades_contribuyentes_202201.csv` | no indicada |

Enlaces de descarga:

- SRI: https://www.sri.gob.ec/o/sri-portlet-biblioteca-alfresco-internet/descargar/41a94fef-2f40-46b3-8b8b-8a1621467b6a/sri_ventas_2025.csv
- MAG: https://www.datosabiertos.gob.ec/dataset/ca6e7b9d-ee41-4829-9772-ecfc21ee943a/resource/68907c74-867c-4ac2-a8ae-6f40493434c4/download/mag_preciosagroindustriamolinos_2026septiembre.csv
- CONAFIPS: https://www.datosabiertos.gob.ec/dataset/1cadf07b-c315-4a69-9157-25ce402f6936/resource/04fb2922-af33-47f3-821f-4d067a87befd/download/saldos-de-cartera-condensado-a-nivel-mensual-conafips-ano-2025.csv
- BanEcuador: https://www.datosabiertos.gob.ec/dataset/7f22018c-7d59-4a57-82d0-91b4b4eba88c/resource/4255cb27-8d41-46a4-903b-cb6ff4b505d5/download/banec_carteraprovincia_2021octubre.csv
- COSEDE (pago): https://www.datosabiertos.gob.ec/dataset/d5ca708c-9a7e-4422-8c3b-0f188925b343/resource/e289bf36-83ae-4065-8211-c46a858c633b/download/2026-10-pago-del-seguro-de-depositos.csv
- COSEDE (contribuyentes): https://www.datosabiertos.gob.ec/dataset/a06315ab-77e4-4a4b-a8cc-7e2c10aaf71f/resource/84f7d363-ad0d-48c9-981e-dc9cd69eb105/download/01-cosede_entidadescontribuyentessd_202201.csv

## Datos procesados

`datos/procesados/` tiene los mismos archivos con un solo cambio: todos quedan en UTF-8 sin BOM, para que Prolog los lea igual.

- SRI, MAG y COSEDE (pago) venían en UTF-8 con BOM: se quitó el BOM.
- BanEcuador venía en Windows-1252: `iconv -f WINDOWS-1252 -t UTF-8`.
- COSEDE (contribuyentes) venía en CP850: `iconv -f CP850 -t UTF-8`.
- CONAFIPS venía en ASCII: se copió igual.

No se borró ni se corrigió ningún valor. Por ejemplo, el RUC de COSEDE (contribuyentes) viene en notación científica (`1.90E+11`) desde el portal y así se dejó, porque es justamente uno de los problemas que el sistema detecta.

`scripts/perfilar.pl` lee estos archivos y genera `datos/hechos/perfiles.pl` (clase de valor de cada columna, valores distintos, rango, ceros a la izquierda).
