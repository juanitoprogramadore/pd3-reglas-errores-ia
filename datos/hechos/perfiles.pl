% generado por perfilar.pl, no editar a mano

:- encoding(utf8).
:- discontiguous columna/3, perfil/3.

filas(ventas_sri, 47784).
columna(ventas_sri, 1, 'AÑO').
perfil(ventas_sri, 'AÑO', clase(entero)).
perfil(ventas_sri, 'AÑO', distintos(1)).
perfil(ventas_sri, 'AÑO', vacios(0)).
perfil(ventas_sri, 'AÑO', rango(2025,2025)).
columna(ventas_sri, 2, 'MES').
perfil(ventas_sri, 'MES', clase(entero)).
perfil(ventas_sri, 'MES', distintos(12)).
perfil(ventas_sri, 'MES', vacios(0)).
perfil(ventas_sri, 'MES', rango(1,12)).
columna(ventas_sri, 3, 'CODIGO_SECTOR_N1').
perfil(ventas_sri, 'CODIGO_SECTOR_N1', clase(texto)).
perfil(ventas_sri, 'CODIGO_SECTOR_N1', distintos(26)).
perfil(ventas_sri, 'CODIGO_SECTOR_N1', vacios(96)).
columna(ventas_sri, 4, 'PROVINCIA').
perfil(ventas_sri, 'PROVINCIA', clase(texto)).
perfil(ventas_sri, 'PROVINCIA', distintos(24)).
perfil(ventas_sri, 'PROVINCIA', vacios(0)).
columna(ventas_sri, 5, 'CANTON').
perfil(ventas_sri, 'CANTON', clase(texto)).
perfil(ventas_sri, 'CANTON', distintos(219)).
perfil(ventas_sri, 'CANTON', vacios(0)).
columna(ventas_sri, 6, 'VENTAS_NETAS_TARIFA_GRAVADA').
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_GRAVADA', clase(decimal)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_GRAVADA', distintos(40561)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_GRAVADA', vacios(0)).
columna(ventas_sri, 7, 'VENTAS_NETAS_TARIFA_0').
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_0', clase(decimal)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_0', distintos(37462)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_0', vacios(0)).
columna(ventas_sri, 8, 'VENTAS_NETAS_TARIFA_VARIABLE').
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_VARIABLE', clase(entero)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_VARIABLE', distintos(966)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_VARIABLE', vacios(0)).
columna(ventas_sri, 9, 'VENTAS_NETAS_TARIFA_5').
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_5', clase(entero)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_5', distintos(8823)).
perfil(ventas_sri, 'VENTAS_NETAS_TARIFA_5', vacios(0)).
columna(ventas_sri, 10, 'EXPORTACIONES').
perfil(ventas_sri, 'EXPORTACIONES', clase(entero)).
perfil(ventas_sri, 'EXPORTACIONES', distintos(4644)).
perfil(ventas_sri, 'EXPORTACIONES', vacios(0)).
columna(ventas_sri, 11, 'COMPRAS_NETAS_TARIFA_GRAVADA').
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_GRAVADA', clase(decimal)).
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_GRAVADA', distintos(45559)).
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_GRAVADA', vacios(0)).
columna(ventas_sri, 12, 'COMPRAS_NETAS_TARIFA_0').
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_0', clase(decimal)).
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_0', distintos(42212)).
perfil(ventas_sri, 'COMPRAS_NETAS_TARIFA_0', vacios(0)).
columna(ventas_sri, 13, 'IMPORTACIONES').
perfil(ventas_sri, 'IMPORTACIONES', clase(entero)).
perfil(ventas_sri, 'IMPORTACIONES', distintos(10818)).
perfil(ventas_sri, 'IMPORTACIONES', vacios(0)).
columna(ventas_sri, 14, 'COMPRAS_RISE').
perfil(ventas_sri, 'COMPRAS_RISE', clase(entero)).
perfil(ventas_sri, 'COMPRAS_RISE', distintos(23729)).
perfil(ventas_sri, 'COMPRAS_RISE', vacios(0)).
columna(ventas_sri, 15, 'TOTAL_VENTAS').
perfil(ventas_sri, 'TOTAL_VENTAS', clase(decimal)).
perfil(ventas_sri, 'TOTAL_VENTAS', distintos(44118)).
perfil(ventas_sri, 'TOTAL_VENTAS', vacios(0)).
columna(ventas_sri, 16, 'TOTAL_COMPRAS').
perfil(ventas_sri, 'TOTAL_COMPRAS', clase(decimal)).
perfil(ventas_sri, 'TOTAL_COMPRAS', distintos(45940)).
perfil(ventas_sri, 'TOTAL_COMPRAS', vacios(0)).

filas(precios_molinos, 1705).
columna(precios_molinos, 1, 'PAAC_ANIO').
perfil(precios_molinos, 'PAAC_ANIO', clase(entero)).
perfil(precios_molinos, 'PAAC_ANIO', distintos(15)).
perfil(precios_molinos, 'PAAC_ANIO', vacios(0)).
perfil(precios_molinos, 'PAAC_ANIO', rango(2012,2026)).
columna(precios_molinos, 2, 'PAAC_MES').
perfil(precios_molinos, 'PAAC_MES', clase(texto)).
perfil(precios_molinos, 'PAAC_MES', distintos(12)).
perfil(precios_molinos, 'PAAC_MES', vacios(0)).
columna(precios_molinos, 3, 'DPA_PROVINCIA').
perfil(precios_molinos, 'DPA_PROVINCIA', clase(texto)).
perfil(precios_molinos, 'DPA_PROVINCIA', distintos(3)).
perfil(precios_molinos, 'DPA_PROVINCIA', vacios(0)).
columna(precios_molinos, 4, 'DPA_CANTON').
perfil(precios_molinos, 'DPA_CANTON', clase(texto)).
perfil(precios_molinos, 'DPA_CANTON', distintos(6)).
perfil(precios_molinos, 'DPA_CANTON', vacios(0)).
columna(precios_molinos, 5, 'PAAC_PRODUCTO').
perfil(precios_molinos, 'PAAC_PRODUCTO', clase(texto)).
perfil(precios_molinos, 'PAAC_PRODUCTO', distintos(4)).
perfil(precios_molinos, 'PAAC_PRODUCTO', vacios(0)).
columna(precios_molinos, 6, 'PAAC_PRESENTACION').
perfil(precios_molinos, 'PAAC_PRESENTACION', clase(texto)).
perfil(precios_molinos, 'PAAC_PRESENTACION', distintos(2)).
perfil(precios_molinos, 'PAAC_PRESENTACION', vacios(0)).
columna(precios_molinos, 7, 'PAAC_TIPO').
perfil(precios_molinos, 'PAAC_TIPO', clase(texto)).
perfil(precios_molinos, 'PAAC_TIPO', distintos(2)).
perfil(precios_molinos, 'PAAC_TIPO', vacios(0)).
columna(precios_molinos, 8, 'PAAC_PRECIO_USD').
perfil(precios_molinos, 'PAAC_PRECIO_USD', clase(decimal)).
perfil(precios_molinos, 'PAAC_PRECIO_USD', distintos(253)).
perfil(precios_molinos, 'PAAC_PRECIO_USD', vacios(0)).
columna(precios_molinos, 9, 'PAAC_PRECIO_USD_KG').
perfil(precios_molinos, 'PAAC_PRECIO_USD_KG', clase(decimal)).
perfil(precios_molinos, 'PAAC_PRECIO_USD_KG', distintos(67)).
perfil(precios_molinos, 'PAAC_PRECIO_USD_KG', vacios(0)).

filas(cartera_conafips, 12).
columna(cartera_conafips, 1, 'Fecha corte').
perfil(cartera_conafips, 'Fecha corte', clase(fecha)).
perfil(cartera_conafips, 'Fecha corte', distintos(12)).
perfil(cartera_conafips, 'Fecha corte', vacios(0)).
columna(cartera_conafips, 2, 'Numero de Organizaciones con saldos de cartera').
perfil(cartera_conafips, 'Numero de Organizaciones con saldos de cartera', clase(entero)).
perfil(cartera_conafips, 'Numero de Organizaciones con saldos de cartera', distintos(7)).
perfil(cartera_conafips, 'Numero de Organizaciones con saldos de cartera', vacios(0)).
perfil(cartera_conafips, 'Numero de Organizaciones con saldos de cartera', rango(228,239)).
columna(cartera_conafips, 3, 'Cartera por vencer').
perfil(cartera_conafips, 'Cartera por vencer', clase(decimal)).
perfil(cartera_conafips, 'Cartera por vencer', distintos(12)).
perfil(cartera_conafips, 'Cartera por vencer', vacios(0)).
columna(cartera_conafips, 4, 'Cartera Vencida').
perfil(cartera_conafips, 'Cartera Vencida', clase(entero)).
perfil(cartera_conafips, 'Cartera Vencida', distintos(2)).
perfil(cartera_conafips, 'Cartera Vencida', vacios(0)).
perfil(cartera_conafips, 'Cartera Vencida', rango(115,116)).
columna(cartera_conafips, 5, 'Cartera castigada').
perfil(cartera_conafips, 'Cartera castigada', clase(decimal)).
perfil(cartera_conafips, 'Cartera castigada', distintos(12)).
perfil(cartera_conafips, 'Cartera castigada', vacios(0)).
columna(cartera_conafips, 6, 'Total de la deuda').
perfil(cartera_conafips, 'Total de la deuda', clase(decimal)).
perfil(cartera_conafips, 'Total de la deuda', distintos(12)).
perfil(cartera_conafips, 'Total de la deuda', vacios(0)).

filas(cartera_banecuador, 25).
columna(cartera_banecuador, 1, 'Provincia').
perfil(cartera_banecuador, 'Provincia', clase(texto)).
perfil(cartera_banecuador, 'Provincia', distintos(25)).
perfil(cartera_banecuador, 'Provincia', vacios(0)).
columna(cartera_banecuador, 2, 'Nro clientes').
perfil(cartera_banecuador, 'Nro clientes', clase(decimal)).
perfil(cartera_banecuador, 'Nro clientes', distintos(25)).
perfil(cartera_banecuador, 'Nro clientes', vacios(0)).
columna(cartera_banecuador, 3, 'Nro operaciones').
perfil(cartera_banecuador, 'Nro operaciones', clase(decimal)).
perfil(cartera_banecuador, 'Nro operaciones', distintos(25)).
perfil(cartera_banecuador, 'Nro operaciones', vacios(0)).
columna(cartera_banecuador, 4, 'Cartera por vencer').
perfil(cartera_banecuador, 'Cartera por vencer', clase(moneda)).
perfil(cartera_banecuador, 'Cartera por vencer', distintos(25)).
perfil(cartera_banecuador, 'Cartera por vencer', vacios(0)).
columna(cartera_banecuador, 5, 'Cartera no devenga interes').
perfil(cartera_banecuador, 'Cartera no devenga interes', clase(moneda)).
perfil(cartera_banecuador, 'Cartera no devenga interes', distintos(25)).
perfil(cartera_banecuador, 'Cartera no devenga interes', vacios(0)).
columna(cartera_banecuador, 6, 'Cartera vencida').
perfil(cartera_banecuador, 'Cartera vencida', clase(moneda)).
perfil(cartera_banecuador, 'Cartera vencida', distintos(25)).
perfil(cartera_banecuador, 'Cartera vencida', vacios(0)).
columna(cartera_banecuador, 7, 'Cartera total').
perfil(cartera_banecuador, 'Cartera total', clase(moneda)).
perfil(cartera_banecuador, 'Cartera total', distintos(25)).
perfil(cartera_banecuador, 'Cartera total', vacios(0)).
columna(cartera_banecuador, 8, 'Morosidad').
perfil(cartera_banecuador, 'Morosidad', clase(porcentaje)).
perfil(cartera_banecuador, 'Morosidad', distintos(25)).
perfil(cartera_banecuador, 'Morosidad', vacios(0)).

filas(seguro_depositos, 240).
columna(seguro_depositos, 1, 'Ruc').
perfil(seguro_depositos, 'Ruc', clase(entero)).
perfil(seguro_depositos, 'Ruc', distintos(240)).
perfil(seguro_depositos, 'Ruc', vacios(0)).
perfil(seguro_depositos, 'Ruc', rango(190075958001,2490002092001)).
perfil(seguro_depositos, 'Ruc', ceros_izquierda).
columna(seguro_depositos, 2, 'Razón Social').
perfil(seguro_depositos, 'Razón Social', clase(texto)).
perfil(seguro_depositos, 'Razón Social', distintos(240)).
perfil(seguro_depositos, 'Razón Social', vacios(0)).
columna(seguro_depositos, 3, 'Fecha Liquidación').
perfil(seguro_depositos, 'Fecha Liquidación', clase(fecha)).
perfil(seguro_depositos, 'Fecha Liquidación', distintos(158)).
perfil(seguro_depositos, 'Fecha Liquidación', vacios(0)).
columna(seguro_depositos, 4, 'Sector').
perfil(seguro_depositos, 'Sector', clase(texto)).
perfil(seguro_depositos, 'Sector', distintos(3)).
perfil(seguro_depositos, 'Sector', vacios(0)).
columna(seguro_depositos, 5, 'Segmento').
perfil(seguro_depositos, 'Segmento', clase(entero)).
perfil(seguro_depositos, 'Segmento', distintos(8)).
perfil(seguro_depositos, 'Segmento', vacios(6)).
columna(seguro_depositos, 6, 'Provincia').
perfil(seguro_depositos, 'Provincia', clase(texto)).
perfil(seguro_depositos, 'Provincia', distintos(25)).
perfil(seguro_depositos, 'Provincia', vacios(0)).
columna(seguro_depositos, 7, 'Costo Contingente').
perfil(seguro_depositos, 'Costo Contingente', clase(moneda)).
perfil(seguro_depositos, 'Costo Contingente', distintos(239)).
perfil(seguro_depositos, 'Costo Contingente', vacios(0)).
columna(seguro_depositos, 8, 'Total Registros').
perfil(seguro_depositos, 'Total Registros', clase(entero)).
perfil(seguro_depositos, 'Total Registros', distintos(216)).
perfil(seguro_depositos, 'Total Registros', vacios(0)).

filas(depositos_entidades, 512).
columna(depositos_entidades, 1, 'Fecha').
perfil(depositos_entidades, 'Fecha', clase(fecha)).
perfil(depositos_entidades, 'Fecha', distintos(3)).
perfil(depositos_entidades, 'Fecha', vacios(0)).
columna(depositos_entidades, 2, 'Tipo Institución').
perfil(depositos_entidades, 'Tipo Institución', clase(texto)).
perfil(depositos_entidades, 'Tipo Institución', distintos(7)).
perfil(depositos_entidades, 'Tipo Institución', vacios(0)).
columna(depositos_entidades, 3, 'RUC').
perfil(depositos_entidades, 'RUC', clase(cientifico)).
perfil(depositos_entidades, 'RUC', distintos(55)).
perfil(depositos_entidades, 'RUC', vacios(0)).
columna(depositos_entidades, 4, 'Entidad').
perfil(depositos_entidades, 'Entidad', clase(texto)).
perfil(depositos_entidades, 'Entidad', distintos(509)).
perfil(depositos_entidades, 'Entidad', vacios(0)).
columna(depositos_entidades, 5, 'Depósitos Totales').
perfil(depositos_entidades, 'Depósitos Totales', clase(decimal)).
perfil(depositos_entidades, 'Depósitos Totales', distintos(512)).
perfil(depositos_entidades, 'Depósitos Totales', vacios(0)).
columna(depositos_entidades, 6, 'Total Clientes').
perfil(depositos_entidades, 'Total Clientes', clase(decimal)).
perfil(depositos_entidades, 'Total Clientes', distintos(497)).
perfil(depositos_entidades, 'Total Clientes', vacios(0)).
columna(depositos_entidades, 7, 'Clientes <= Cobertura').
perfil(depositos_entidades, 'Clientes <= Cobertura', clase(decimal)).
perfil(depositos_entidades, 'Clientes <= Cobertura', distintos(499)).
perfil(depositos_entidades, 'Clientes <= Cobertura', vacios(0)).
columna(depositos_entidades, 8, 'Depósitos <= Cobertura').
perfil(depositos_entidades, 'Depósitos <= Cobertura', clase(decimal)).
perfil(depositos_entidades, 'Depósitos <= Cobertura', distintos(512)).
perfil(depositos_entidades, 'Depósitos <= Cobertura', vacios(0)).
columna(depositos_entidades, 9, 'Clientes > Cobertura').
perfil(depositos_entidades, 'Clientes > Cobertura', clase(entero)).
perfil(depositos_entidades, 'Clientes > Cobertura', distintos(347)).
perfil(depositos_entidades, 'Clientes > Cobertura', vacios(0)).
columna(depositos_entidades, 10, 'Depósitos > Cobertura').
perfil(depositos_entidades, 'Depósitos > Cobertura', clase(decimal)).
perfil(depositos_entidades, 'Depósitos > Cobertura', distintos(503)).
perfil(depositos_entidades, 'Depósitos > Cobertura', vacios(0)).
columna(depositos_entidades, 11, 'Depósitos Cubiertos').
perfil(depositos_entidades, 'Depósitos Cubiertos', clase(decimal)).
perfil(depositos_entidades, 'Depósitos Cubiertos', distintos(512)).
perfil(depositos_entidades, 'Depósitos Cubiertos', vacios(0)).
columna(depositos_entidades, 12, 'Concentración de Clientes').
perfil(depositos_entidades, 'Concentración de Clientes', clase(porcentaje)).
perfil(depositos_entidades, 'Concentración de Clientes', distintos(414)).
perfil(depositos_entidades, 'Concentración de Clientes', vacios(0)).
columna(depositos_entidades, 13, '% Cobertura depósitos cubiertos').
perfil(depositos_entidades, '% Cobertura depósitos cubiertos', clase(porcentaje)).
perfil(depositos_entidades, '% Cobertura depósitos cubiertos', distintos(486)).
perfil(depositos_entidades, '% Cobertura depósitos cubiertos', vacios(0)).

