% generado por importar_ia.pl, no editar a mano

:- encoding(utf8).
:- discontiguous ia_columna/5, ia_agregacion/4, ia_metrica/5, ia_filtro/4.

% guiado ventas_sri
ia_columna(guiado,ventas_sri,'AÑO',dimension,anio).
ia_agregacion(guiado,ventas_sri,'AÑO',agrupar).
ia_agregacion(guiado,ventas_sri,'AÑO',conteo_distinto).
ia_columna(guiado,ventas_sri,'MES',dimension,mes).
ia_agregacion(guiado,ventas_sri,'MES',agrupar).
ia_agregacion(guiado,ventas_sri,'MES',conteo_distinto).
ia_columna(guiado,ventas_sri,'CODIGO_SECTOR_N1',dimension,codigo).
ia_agregacion(guiado,ventas_sri,'CODIGO_SECTOR_N1',agrupar).
ia_agregacion(guiado,ventas_sri,'CODIGO_SECTOR_N1',conteo_distinto).
ia_columna(guiado,ventas_sri,'PROVINCIA',dimension,categoria).
ia_agregacion(guiado,ventas_sri,'PROVINCIA',agrupar).
ia_agregacion(guiado,ventas_sri,'PROVINCIA',conteo_distinto).
ia_columna(guiado,ventas_sri,'CANTON',dimension,categoria).
ia_agregacion(guiado,ventas_sri,'CANTON',agrupar).
ia_agregacion(guiado,ventas_sri,'CANTON',conteo_distinto).
ia_columna(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',medida,monto).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',suma).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',promedio).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',mediana).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',minimo).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',maximo).
ia_columna(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',medida,monto).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',suma).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',promedio).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',mediana).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',minimo).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_0',maximo).
ia_columna(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',medida,monto).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',suma).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',promedio).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',mediana).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',minimo).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',maximo).
ia_columna(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',medida,monto).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',suma).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',promedio).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',mediana).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',minimo).
ia_agregacion(guiado,ventas_sri,'VENTAS_NETAS_TARIFA_5',maximo).
ia_columna(guiado,ventas_sri,'EXPORTACIONES',medida,monto).
ia_agregacion(guiado,ventas_sri,'EXPORTACIONES',suma).
ia_agregacion(guiado,ventas_sri,'EXPORTACIONES',promedio).
ia_agregacion(guiado,ventas_sri,'EXPORTACIONES',mediana).
ia_agregacion(guiado,ventas_sri,'EXPORTACIONES',minimo).
ia_agregacion(guiado,ventas_sri,'EXPORTACIONES',maximo).
ia_columna(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',medida,monto).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',suma).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',promedio).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',mediana).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',minimo).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',maximo).
ia_columna(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',medida,monto).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',suma).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',promedio).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',mediana).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',minimo).
ia_agregacion(guiado,ventas_sri,'COMPRAS_NETAS_TARIFA_0',maximo).
ia_columna(guiado,ventas_sri,'IMPORTACIONES',medida,monto).
ia_agregacion(guiado,ventas_sri,'IMPORTACIONES',suma).
ia_agregacion(guiado,ventas_sri,'IMPORTACIONES',promedio).
ia_agregacion(guiado,ventas_sri,'IMPORTACIONES',mediana).
ia_agregacion(guiado,ventas_sri,'IMPORTACIONES',minimo).
ia_agregacion(guiado,ventas_sri,'IMPORTACIONES',maximo).
ia_columna(guiado,ventas_sri,'COMPRAS_RISE',medida,monto).
ia_agregacion(guiado,ventas_sri,'COMPRAS_RISE',suma).
ia_agregacion(guiado,ventas_sri,'COMPRAS_RISE',promedio).
ia_agregacion(guiado,ventas_sri,'COMPRAS_RISE',mediana).
ia_agregacion(guiado,ventas_sri,'COMPRAS_RISE',minimo).
ia_agregacion(guiado,ventas_sri,'COMPRAS_RISE',maximo).
ia_columna(guiado,ventas_sri,'TOTAL_VENTAS',medida,monto).
ia_agregacion(guiado,ventas_sri,'TOTAL_VENTAS',suma).
ia_agregacion(guiado,ventas_sri,'TOTAL_VENTAS',promedio).
ia_agregacion(guiado,ventas_sri,'TOTAL_VENTAS',mediana).
ia_agregacion(guiado,ventas_sri,'TOTAL_VENTAS',minimo).
ia_agregacion(guiado,ventas_sri,'TOTAL_VENTAS',maximo).
ia_columna(guiado,ventas_sri,'TOTAL_COMPRAS',medida,monto).
ia_agregacion(guiado,ventas_sri,'TOTAL_COMPRAS',suma).
ia_agregacion(guiado,ventas_sri,'TOTAL_COMPRAS',promedio).
ia_agregacion(guiado,ventas_sri,'TOTAL_COMPRAS',mediana).
ia_agregacion(guiado,ventas_sri,'TOTAL_COMPRAS',minimo).
ia_agregacion(guiado,ventas_sri,'TOTAL_COMPRAS',maximo).
ia_metrica(guiado,ventas_sri,g1,'Ventas totales por mes','suma([TOTAL_VENTAS]) por [MES]').
ia_metrica(guiado,ventas_sri,g2,'Compras totales por provincia','suma([TOTAL_COMPRAS]) por [PROVINCIA]').
ia_metrica(guiado,ventas_sri,g3,'Relación ventas/compras por sector','div(suma([TOTAL_VENTAS]), suma([TOTAL_COMPRAS])) por [CODIGO_SECTOR_N1]').
ia_metrica(guiado,ventas_sri,g4,'Exportaciones totales por provincia','suma([EXPORTACIONES]) por [PROVINCIA]').
ia_metrica(guiado,ventas_sri,g5,'Balance neto mensual (ventas menos compras)','resta(suma([TOTAL_VENTAS]), suma([TOTAL_COMPRAS])) por [MES]').

% guiado precios_molinos
ia_columna(guiado,precios_molinos,'PAAC_ANIO',dimension,anio).
ia_agregacion(guiado,precios_molinos,'PAAC_ANIO',agrupar).
ia_agregacion(guiado,precios_molinos,'PAAC_ANIO',minimo).
ia_agregacion(guiado,precios_molinos,'PAAC_ANIO',maximo).
ia_columna(guiado,precios_molinos,'PAAC_MES',dimension,mes).
ia_agregacion(guiado,precios_molinos,'PAAC_MES',agrupar).
ia_columna(guiado,precios_molinos,'DPA_PROVINCIA',dimension,categoria).
ia_agregacion(guiado,precios_molinos,'DPA_PROVINCIA',agrupar).
ia_agregacion(guiado,precios_molinos,'DPA_PROVINCIA',conteo_distinto).
ia_columna(guiado,precios_molinos,'DPA_CANTON',dimension,categoria).
ia_agregacion(guiado,precios_molinos,'DPA_CANTON',agrupar).
ia_agregacion(guiado,precios_molinos,'DPA_CANTON',conteo_distinto).
ia_columna(guiado,precios_molinos,'PAAC_PRODUCTO',dimension,categoria).
ia_agregacion(guiado,precios_molinos,'PAAC_PRODUCTO',agrupar).
ia_agregacion(guiado,precios_molinos,'PAAC_PRODUCTO',conteo_distinto).
ia_columna(guiado,precios_molinos,'PAAC_PRESENTACION',dimension,categoria).
ia_agregacion(guiado,precios_molinos,'PAAC_PRESENTACION',agrupar).
ia_agregacion(guiado,precios_molinos,'PAAC_PRESENTACION',conteo_distinto).
ia_columna(guiado,precios_molinos,'PAAC_TIPO',dimension,categoria).
ia_agregacion(guiado,precios_molinos,'PAAC_TIPO',agrupar).
ia_columna(guiado,precios_molinos,'PAAC_PRECIO_USD',medida,precio).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD',promedio).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD',mediana).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD',minimo).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD',maximo).
ia_columna(guiado,precios_molinos,'PAAC_PRECIO_USD_KG',medida,precio).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD_KG',promedio).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD_KG',mediana).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD_KG',minimo).
ia_agregacion(guiado,precios_molinos,'PAAC_PRECIO_USD_KG',maximo).
ia_metrica(guiado,precios_molinos,g1,'Precio promedio por presentación según producto','promedio([PAAC_PRECIO_USD]) por [PAAC_PRODUCTO]').
ia_metrica(guiado,precios_molinos,g2,'Precio promedio por kilogramo según producto y tipo','promedio([PAAC_PRECIO_USD_KG]) por [PAAC_PRODUCTO], [PAAC_TIPO]').
ia_metrica(guiado,precios_molinos,g3,'Cantidad de reportes por año','conteo([PAAC_PRECIO_USD]) por [PAAC_ANIO]').
ia_metrica(guiado,precios_molinos,g4,'Cantidad de productos distintos por provincia','conteo_distinto([PAAC_PRODUCTO]) por [DPA_PROVINCIA]').
ia_metrica(guiado,precios_molinos,g5,'Precio promedio por kilogramo por provincia y año','promedio([PAAC_PRECIO_USD_KG]) por [DPA_PROVINCIA], [PAAC_ANIO]').

% guiado cartera_conafips
ia_columna(guiado,cartera_conafips,'Fecha corte',dimension,fecha).
ia_agregacion(guiado,cartera_conafips,'Fecha corte',agrupar).
ia_agregacion(guiado,cartera_conafips,'Fecha corte',minimo).
ia_agregacion(guiado,cartera_conafips,'Fecha corte',maximo).
ia_columna(guiado,cartera_conafips,'Numero de Organizaciones con saldos de cartera',medida,existencia).
ia_agregacion(guiado,cartera_conafips,'Numero de Organizaciones con saldos de cartera',ultimo).
ia_agregacion(guiado,cartera_conafips,'Numero de Organizaciones con saldos de cartera',promedio).
ia_agregacion(guiado,cartera_conafips,'Numero de Organizaciones con saldos de cartera',minimo).
ia_agregacion(guiado,cartera_conafips,'Numero de Organizaciones con saldos de cartera',maximo).
ia_columna(guiado,cartera_conafips,'Cartera por vencer',medida,saldo).
ia_agregacion(guiado,cartera_conafips,'Cartera por vencer',ultimo).
ia_agregacion(guiado,cartera_conafips,'Cartera por vencer',promedio).
ia_agregacion(guiado,cartera_conafips,'Cartera por vencer',minimo).
ia_agregacion(guiado,cartera_conafips,'Cartera por vencer',maximo).
ia_columna(guiado,cartera_conafips,'Cartera Vencida',medida,saldo).
ia_agregacion(guiado,cartera_conafips,'Cartera Vencida',ultimo).
ia_agregacion(guiado,cartera_conafips,'Cartera Vencida',promedio).
ia_agregacion(guiado,cartera_conafips,'Cartera Vencida',minimo).
ia_agregacion(guiado,cartera_conafips,'Cartera Vencida',maximo).
ia_columna(guiado,cartera_conafips,'Cartera castigada',medida,saldo).
ia_agregacion(guiado,cartera_conafips,'Cartera castigada',ultimo).
ia_agregacion(guiado,cartera_conafips,'Cartera castigada',promedio).
ia_agregacion(guiado,cartera_conafips,'Cartera castigada',minimo).
ia_agregacion(guiado,cartera_conafips,'Cartera castigada',maximo).
ia_columna(guiado,cartera_conafips,'Total de la deuda',medida,saldo).
ia_agregacion(guiado,cartera_conafips,'Total de la deuda',ultimo).
ia_agregacion(guiado,cartera_conafips,'Total de la deuda',promedio).
ia_agregacion(guiado,cartera_conafips,'Total de la deuda',minimo).
ia_agregacion(guiado,cartera_conafips,'Total de la deuda',maximo).
ia_metrica(guiado,cartera_conafips,g1,'Cartera total al último corte','ultimo([Total de la deuda])').
ia_metrica(guiado,cartera_conafips,g2,'Cartera vencida por fecha de corte','ultimo([Cartera Vencida]) por [Fecha corte]').
ia_metrica(guiado,cartera_conafips,g3,'Índice de morosidad','div(ultimo([Cartera Vencida]), ultimo([Total de la deuda])) por [Fecha corte]').
ia_metrica(guiado,cartera_conafips,g4,'Promedio de organizaciones con cartera','promedio([Numero de Organizaciones con saldos de cartera])').
ia_metrica(guiado,cartera_conafips,g5,'Cartera castigada por fecha de corte','ultimo([Cartera castigada]) por [Fecha corte]').

% guiado cartera_banecuador
ia_columna(guiado,cartera_banecuador,'Provincia',dimension,categoria).
ia_agregacion(guiado,cartera_banecuador,'Provincia',agrupar).
ia_agregacion(guiado,cartera_banecuador,'Provincia',conteo).
ia_agregacion(guiado,cartera_banecuador,'Provincia',conteo_distinto).
ia_columna(guiado,cartera_banecuador,'Nro clientes',medida,existencia).
ia_agregacion(guiado,cartera_banecuador,'Nro clientes',suma).
ia_agregacion(guiado,cartera_banecuador,'Nro clientes',promedio).
ia_agregacion(guiado,cartera_banecuador,'Nro clientes',mediana).
ia_agregacion(guiado,cartera_banecuador,'Nro clientes',minimo).
ia_agregacion(guiado,cartera_banecuador,'Nro clientes',maximo).
ia_columna(guiado,cartera_banecuador,'Nro operaciones',medida,existencia).
ia_agregacion(guiado,cartera_banecuador,'Nro operaciones',suma).
ia_agregacion(guiado,cartera_banecuador,'Nro operaciones',promedio).
ia_agregacion(guiado,cartera_banecuador,'Nro operaciones',mediana).
ia_agregacion(guiado,cartera_banecuador,'Nro operaciones',minimo).
ia_agregacion(guiado,cartera_banecuador,'Nro operaciones',maximo).
ia_columna(guiado,cartera_banecuador,'Cartera por vencer',medida,saldo).
ia_agregacion(guiado,cartera_banecuador,'Cartera por vencer',suma).
ia_agregacion(guiado,cartera_banecuador,'Cartera por vencer',promedio).
ia_agregacion(guiado,cartera_banecuador,'Cartera por vencer',mediana).
ia_agregacion(guiado,cartera_banecuador,'Cartera por vencer',minimo).
ia_agregacion(guiado,cartera_banecuador,'Cartera por vencer',maximo).
ia_columna(guiado,cartera_banecuador,'Cartera no devenga interes',medida,saldo).
ia_agregacion(guiado,cartera_banecuador,'Cartera no devenga interes',suma).
ia_agregacion(guiado,cartera_banecuador,'Cartera no devenga interes',promedio).
ia_agregacion(guiado,cartera_banecuador,'Cartera no devenga interes',mediana).
ia_agregacion(guiado,cartera_banecuador,'Cartera no devenga interes',minimo).
ia_agregacion(guiado,cartera_banecuador,'Cartera no devenga interes',maximo).
ia_columna(guiado,cartera_banecuador,'Cartera vencida',medida,saldo).
ia_agregacion(guiado,cartera_banecuador,'Cartera vencida',suma).
ia_agregacion(guiado,cartera_banecuador,'Cartera vencida',promedio).
ia_agregacion(guiado,cartera_banecuador,'Cartera vencida',mediana).
ia_agregacion(guiado,cartera_banecuador,'Cartera vencida',minimo).
ia_agregacion(guiado,cartera_banecuador,'Cartera vencida',maximo).
ia_columna(guiado,cartera_banecuador,'Cartera total',medida,saldo).
ia_agregacion(guiado,cartera_banecuador,'Cartera total',suma).
ia_agregacion(guiado,cartera_banecuador,'Cartera total',promedio).
ia_agregacion(guiado,cartera_banecuador,'Cartera total',mediana).
ia_agregacion(guiado,cartera_banecuador,'Cartera total',minimo).
ia_agregacion(guiado,cartera_banecuador,'Cartera total',maximo).
ia_columna(guiado,cartera_banecuador,'Morosidad',medida,porcentaje).
ia_agregacion(guiado,cartera_banecuador,'Morosidad',promedio).
ia_agregacion(guiado,cartera_banecuador,'Morosidad',mediana).
ia_agregacion(guiado,cartera_banecuador,'Morosidad',minimo).
ia_agregacion(guiado,cartera_banecuador,'Morosidad',maximo).
ia_metrica(guiado,cartera_banecuador,g1,'Cartera total','suma([Cartera total])').
ia_metrica(guiado,cartera_banecuador,g2,'Morosidad global','div(suma([Cartera vencida]), suma([Cartera total]))').
ia_metrica(guiado,cartera_banecuador,g3,'Cartera total por provincia','suma([Cartera total]) por [Provincia]').
ia_metrica(guiado,cartera_banecuador,g4,'Clientes por provincia','suma([Nro clientes]) por [Provincia]').
ia_metrica(guiado,cartera_banecuador,g5,'Morosidad maxima por provincia','maximo([Morosidad]) por [Provincia]').

% guiado seguro_depositos
ia_columna(guiado,seguro_depositos,'Ruc',dimension,identificador).
ia_agregacion(guiado,seguro_depositos,'Ruc',conteo_distinto).
ia_agregacion(guiado,seguro_depositos,'Ruc',agrupar).
ia_columna(guiado,seguro_depositos,'Razón Social',dimension,texto).
ia_agregacion(guiado,seguro_depositos,'Razón Social',conteo_distinto).
ia_agregacion(guiado,seguro_depositos,'Razón Social',agrupar).
ia_columna(guiado,seguro_depositos,'Fecha Liquidación',dimension,fecha).
ia_agregacion(guiado,seguro_depositos,'Fecha Liquidación',minimo).
ia_agregacion(guiado,seguro_depositos,'Fecha Liquidación',maximo).
ia_agregacion(guiado,seguro_depositos,'Fecha Liquidación',agrupar).
ia_columna(guiado,seguro_depositos,'Sector',dimension,categoria).
ia_agregacion(guiado,seguro_depositos,'Sector',agrupar).
ia_agregacion(guiado,seguro_depositos,'Sector',conteo_distinto).
ia_columna(guiado,seguro_depositos,'Segmento',dimension,codigo).
ia_agregacion(guiado,seguro_depositos,'Segmento',agrupar).
ia_agregacion(guiado,seguro_depositos,'Segmento',conteo_distinto).
ia_columna(guiado,seguro_depositos,'Provincia',dimension,categoria).
ia_agregacion(guiado,seguro_depositos,'Provincia',agrupar).
ia_agregacion(guiado,seguro_depositos,'Provincia',conteo_distinto).
ia_columna(guiado,seguro_depositos,'Costo Contingente',medida,saldo).
ia_agregacion(guiado,seguro_depositos,'Costo Contingente',suma).
ia_agregacion(guiado,seguro_depositos,'Costo Contingente',promedio).
ia_agregacion(guiado,seguro_depositos,'Costo Contingente',mediana).
ia_agregacion(guiado,seguro_depositos,'Costo Contingente',minimo).
ia_agregacion(guiado,seguro_depositos,'Costo Contingente',maximo).
ia_columna(guiado,seguro_depositos,'Total Registros',medida,existencia).
ia_agregacion(guiado,seguro_depositos,'Total Registros',suma).
ia_agregacion(guiado,seguro_depositos,'Total Registros',promedio).
ia_agregacion(guiado,seguro_depositos,'Total Registros',mediana).
ia_agregacion(guiado,seguro_depositos,'Total Registros',minimo).
ia_agregacion(guiado,seguro_depositos,'Total Registros',maximo).
ia_metrica(guiado,seguro_depositos,g1,'Costo contingente total','suma([Costo Contingente])').
ia_metrica(guiado,seguro_depositos,g2,'Beneficiarios previstos por provincia','suma([Total Registros]) por [Provincia]').
ia_metrica(guiado,seguro_depositos,g3,'Número de entidades en liquidación','conteo_distinto([Ruc])').
ia_metrica(guiado,seguro_depositos,g4,'Costo promedio por segmento','promedio([Costo Contingente]) por [Segmento]').
ia_metrica(guiado,seguro_depositos,g5,'Costo por beneficiario por sector','div(suma([Costo Contingente]), suma([Total Registros])) por [Sector]').

% guiado depositos_entidades
ia_columna(guiado,depositos_entidades,'Fecha',dimension,fecha).
ia_agregacion(guiado,depositos_entidades,'Fecha',agrupar).
ia_agregacion(guiado,depositos_entidades,'Fecha',ultimo).
ia_columna(guiado,depositos_entidades,'Tipo Institución',dimension,categoria).
ia_agregacion(guiado,depositos_entidades,'Tipo Institución',agrupar).
ia_agregacion(guiado,depositos_entidades,'Tipo Institución',conteo_distinto).
ia_columna(guiado,depositos_entidades,'RUC',dimension,identificador).
ia_agregacion(guiado,depositos_entidades,'RUC',conteo_distinto).
ia_columna(guiado,depositos_entidades,'Entidad',dimension,texto).
ia_agregacion(guiado,depositos_entidades,'Entidad',agrupar).
ia_agregacion(guiado,depositos_entidades,'Entidad',conteo_distinto).
ia_columna(guiado,depositos_entidades,'Depósitos Totales',medida,saldo).
ia_agregacion(guiado,depositos_entidades,'Depósitos Totales',suma).
ia_agregacion(guiado,depositos_entidades,'Depósitos Totales',promedio).
ia_agregacion(guiado,depositos_entidades,'Depósitos Totales',mediana).
ia_agregacion(guiado,depositos_entidades,'Depósitos Totales',minimo).
ia_agregacion(guiado,depositos_entidades,'Depósitos Totales',maximo).
ia_columna(guiado,depositos_entidades,'Total Clientes',medida,existencia).
ia_agregacion(guiado,depositos_entidades,'Total Clientes',suma).
ia_agregacion(guiado,depositos_entidades,'Total Clientes',promedio).
ia_agregacion(guiado,depositos_entidades,'Total Clientes',maximo).
ia_agregacion(guiado,depositos_entidades,'Total Clientes',ultimo).
ia_columna(guiado,depositos_entidades,'Clientes <= Cobertura',medida,existencia).
ia_agregacion(guiado,depositos_entidades,'Clientes <= Cobertura',suma).
ia_agregacion(guiado,depositos_entidades,'Clientes <= Cobertura',promedio).
ia_agregacion(guiado,depositos_entidades,'Clientes <= Cobertura',maximo).
ia_agregacion(guiado,depositos_entidades,'Clientes <= Cobertura',ultimo).
ia_columna(guiado,depositos_entidades,'Depósitos <= Cobertura',medida,saldo).
ia_agregacion(guiado,depositos_entidades,'Depósitos <= Cobertura',suma).
ia_agregacion(guiado,depositos_entidades,'Depósitos <= Cobertura',promedio).
ia_agregacion(guiado,depositos_entidades,'Depósitos <= Cobertura',mediana).
ia_agregacion(guiado,depositos_entidades,'Depósitos <= Cobertura',minimo).
ia_agregacion(guiado,depositos_entidades,'Depósitos <= Cobertura',maximo).
ia_columna(guiado,depositos_entidades,'Clientes > Cobertura',medida,existencia).
ia_agregacion(guiado,depositos_entidades,'Clientes > Cobertura',suma).
ia_agregacion(guiado,depositos_entidades,'Clientes > Cobertura',promedio).
ia_agregacion(guiado,depositos_entidades,'Clientes > Cobertura',maximo).
ia_agregacion(guiado,depositos_entidades,'Clientes > Cobertura',ultimo).
ia_columna(guiado,depositos_entidades,'Depósitos > Cobertura',medida,saldo).
ia_agregacion(guiado,depositos_entidades,'Depósitos > Cobertura',suma).
ia_agregacion(guiado,depositos_entidades,'Depósitos > Cobertura',promedio).
ia_agregacion(guiado,depositos_entidades,'Depósitos > Cobertura',mediana).
ia_agregacion(guiado,depositos_entidades,'Depósitos > Cobertura',minimo).
ia_agregacion(guiado,depositos_entidades,'Depósitos > Cobertura',maximo).
ia_columna(guiado,depositos_entidades,'Depósitos Cubiertos',medida,saldo).
ia_agregacion(guiado,depositos_entidades,'Depósitos Cubiertos',suma).
ia_agregacion(guiado,depositos_entidades,'Depósitos Cubiertos',promedio).
ia_agregacion(guiado,depositos_entidades,'Depósitos Cubiertos',mediana).
ia_agregacion(guiado,depositos_entidades,'Depósitos Cubiertos',minimo).
ia_agregacion(guiado,depositos_entidades,'Depósitos Cubiertos',maximo).
ia_columna(guiado,depositos_entidades,'Concentración de Clientes',medida,porcentaje).
ia_agregacion(guiado,depositos_entidades,'Concentración de Clientes',promedio).
ia_agregacion(guiado,depositos_entidades,'Concentración de Clientes',mediana).
ia_agregacion(guiado,depositos_entidades,'Concentración de Clientes',minimo).
ia_agregacion(guiado,depositos_entidades,'Concentración de Clientes',maximo).
ia_columna(guiado,depositos_entidades,'% Cobertura depósitos cubiertos',medida,porcentaje).
ia_agregacion(guiado,depositos_entidades,'% Cobertura depósitos cubiertos',promedio).
ia_agregacion(guiado,depositos_entidades,'% Cobertura depósitos cubiertos',mediana).
ia_agregacion(guiado,depositos_entidades,'% Cobertura depósitos cubiertos',minimo).
ia_agregacion(guiado,depositos_entidades,'% Cobertura depósitos cubiertos',maximo).
ia_metrica(guiado,depositos_entidades,g1,'Depósitos totales por tipo de institución','suma([Depósitos Totales]) por [Tipo Institución]').
ia_metrica(guiado,depositos_entidades,g2,'Depósitos cubiertos por tipo de institución','suma([Depósitos Cubiertos]) por [Tipo Institución]').
ia_metrica(guiado,depositos_entidades,g3,'Porcentaje de depósitos cubiertos por tipo de institución','div(suma([Depósitos Cubiertos]), suma([Depósitos Totales])) por [Tipo Institución]').
ia_metrica(guiado,depositos_entidades,g4,'Número de entidades por tipo de institución','conteo_distinto([RUC]) por [Tipo Institución]').
ia_metrica(guiado,depositos_entidades,g5,'Porcentaje de depósitos sobre la cobertura por tipo de institución','div(suma([Depósitos > Cobertura]), suma([Depósitos Totales])) por [Tipo Institución]').

% simple ventas_sri
ia_columna(simple,ventas_sri,'AÑO',dimension,año).
ia_agregacion(simple,ventas_sri,'AÑO',agrupar).
ia_agregacion(simple,ventas_sri,'AÑO',conteo_distinto).
ia_columna(simple,ventas_sri,'MES',dimension,mes).
ia_agregacion(simple,ventas_sri,'MES',agrupar).
ia_agregacion(simple,ventas_sri,'MES',conteo_distinto).
ia_columna(simple,ventas_sri,'CODIGO_SECTOR_N1',dimension,sector).
ia_agregacion(simple,ventas_sri,'CODIGO_SECTOR_N1',agrupar).
ia_agregacion(simple,ventas_sri,'CODIGO_SECTOR_N1',conteo_distinto).
ia_columna(simple,ventas_sri,'PROVINCIA',dimension,provincia).
ia_agregacion(simple,ventas_sri,'PROVINCIA',agrupar).
ia_agregacion(simple,ventas_sri,'PROVINCIA',conteo_distinto).
ia_columna(simple,ventas_sri,'CANTON',dimension,cantón).
ia_agregacion(simple,ventas_sri,'CANTON',agrupar).
ia_agregacion(simple,ventas_sri,'CANTON',conteo_distinto).
ia_columna(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',medida,monto).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',suma).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',promedio).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',mediana).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',minimo).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_GRAVADA',maximo).
ia_columna(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',medida,monto).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',suma).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',promedio).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',mediana).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',minimo).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_0',maximo).
ia_columna(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',medida,monto).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',suma).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',promedio).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',mediana).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',minimo).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_VARIABLE',maximo).
ia_columna(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',medida,monto).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',suma).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',promedio).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',mediana).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',minimo).
ia_agregacion(simple,ventas_sri,'VENTAS_NETAS_TARIFA_5',maximo).
ia_columna(simple,ventas_sri,'EXPORTACIONES',medida,monto).
ia_agregacion(simple,ventas_sri,'EXPORTACIONES',suma).
ia_agregacion(simple,ventas_sri,'EXPORTACIONES',promedio).
ia_agregacion(simple,ventas_sri,'EXPORTACIONES',mediana).
ia_agregacion(simple,ventas_sri,'EXPORTACIONES',minimo).
ia_agregacion(simple,ventas_sri,'EXPORTACIONES',maximo).
ia_columna(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',medida,monto).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',suma).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',promedio).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',mediana).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',minimo).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_GRAVADA',maximo).
ia_columna(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',medida,monto).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',suma).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',promedio).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',mediana).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',minimo).
ia_agregacion(simple,ventas_sri,'COMPRAS_NETAS_TARIFA_0',maximo).
ia_columna(simple,ventas_sri,'IMPORTACIONES',medida,monto).
ia_agregacion(simple,ventas_sri,'IMPORTACIONES',suma).
ia_agregacion(simple,ventas_sri,'IMPORTACIONES',promedio).
ia_agregacion(simple,ventas_sri,'IMPORTACIONES',mediana).
ia_agregacion(simple,ventas_sri,'IMPORTACIONES',minimo).
ia_agregacion(simple,ventas_sri,'IMPORTACIONES',maximo).
ia_columna(simple,ventas_sri,'COMPRAS_RISE',medida,monto).
ia_agregacion(simple,ventas_sri,'COMPRAS_RISE',suma).
ia_agregacion(simple,ventas_sri,'COMPRAS_RISE',promedio).
ia_agregacion(simple,ventas_sri,'COMPRAS_RISE',mediana).
ia_agregacion(simple,ventas_sri,'COMPRAS_RISE',minimo).
ia_agregacion(simple,ventas_sri,'COMPRAS_RISE',maximo).
ia_columna(simple,ventas_sri,'TOTAL_VENTAS',medida,monto).
ia_agregacion(simple,ventas_sri,'TOTAL_VENTAS',suma).
ia_agregacion(simple,ventas_sri,'TOTAL_VENTAS',promedio).
ia_agregacion(simple,ventas_sri,'TOTAL_VENTAS',mediana).
ia_agregacion(simple,ventas_sri,'TOTAL_VENTAS',minimo).
ia_agregacion(simple,ventas_sri,'TOTAL_VENTAS',maximo).
ia_columna(simple,ventas_sri,'TOTAL_COMPRAS',medida,monto).
ia_agregacion(simple,ventas_sri,'TOTAL_COMPRAS',suma).
ia_agregacion(simple,ventas_sri,'TOTAL_COMPRAS',promedio).
ia_agregacion(simple,ventas_sri,'TOTAL_COMPRAS',mediana).
ia_agregacion(simple,ventas_sri,'TOTAL_COMPRAS',minimo).
ia_agregacion(simple,ventas_sri,'TOTAL_COMPRAS',maximo).
ia_metrica(simple,ventas_sri,s1,'Total de ventas por provincia','suma([TOTAL_VENTAS]) por [PROVINCIA]').
ia_metrica(simple,ventas_sri,s2,'Total de compras por provincia','suma([TOTAL_COMPRAS]) por [PROVINCIA]').
ia_metrica(simple,ventas_sri,s3,'Ventas por sector económico','suma([TOTAL_VENTAS]) por [CODIGO_SECTOR_N1]').
ia_metrica(simple,ventas_sri,s4,'Relación ventas a compras por provincia','div(suma([TOTAL_VENTAS]), suma([TOTAL_COMPRAS])) por [PROVINCIA]').
ia_metrica(simple,ventas_sri,s5,'Exportaciones mensuales','suma([EXPORTACIONES]) por [AÑO], [MES]').

% simple precios_molinos
ia_columna(simple,precios_molinos,'PAAC_ANIO',dimension,anio).
ia_agregacion(simple,precios_molinos,'PAAC_ANIO',agrupar).
ia_columna(simple,precios_molinos,'PAAC_MES',dimension,mes).
ia_agregacion(simple,precios_molinos,'PAAC_MES',agrupar).
ia_columna(simple,precios_molinos,'DPA_PROVINCIA',dimension,provincia).
ia_agregacion(simple,precios_molinos,'DPA_PROVINCIA',agrupar).
ia_agregacion(simple,precios_molinos,'DPA_PROVINCIA',conteo_distinto).
ia_columna(simple,precios_molinos,'DPA_CANTON',dimension,canton).
ia_agregacion(simple,precios_molinos,'DPA_CANTON',agrupar).
ia_agregacion(simple,precios_molinos,'DPA_CANTON',conteo_distinto).
ia_columna(simple,precios_molinos,'PAAC_PRODUCTO',dimension,producto).
ia_agregacion(simple,precios_molinos,'PAAC_PRODUCTO',agrupar).
ia_agregacion(simple,precios_molinos,'PAAC_PRODUCTO',conteo_distinto).
ia_columna(simple,precios_molinos,'PAAC_PRESENTACION',dimension,presentacion).
ia_agregacion(simple,precios_molinos,'PAAC_PRESENTACION',agrupar).
ia_agregacion(simple,precios_molinos,'PAAC_PRESENTACION',conteo_distinto).
ia_columna(simple,precios_molinos,'PAAC_TIPO',dimension,tipo_operacion).
ia_agregacion(simple,precios_molinos,'PAAC_TIPO',agrupar).
ia_agregacion(simple,precios_molinos,'PAAC_TIPO',conteo_distinto).
ia_columna(simple,precios_molinos,'PAAC_PRECIO_USD',medida,precio).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD',promedio).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD',mediana).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD',minimo).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD',maximo).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD',ultimo).
ia_columna(simple,precios_molinos,'PAAC_PRECIO_USD_KG',medida,precio_kg).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD_KG',promedio).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD_KG',mediana).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD_KG',minimo).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD_KG',maximo).
ia_agregacion(simple,precios_molinos,'PAAC_PRECIO_USD_KG',ultimo).
ia_metrica(simple,precios_molinos,s1,'Precio promedio por kg por producto','promedio([PAAC_PRECIO_USD_KG]) por [PAAC_PRODUCTO]').
ia_metrica(simple,precios_molinos,s2,'Precio promedio por saco por año','promedio([PAAC_PRECIO_USD]) por [PAAC_ANIO]').
ia_metrica(simple,precios_molinos,s3,'Precio promedio por kg por provincia y año','promedio([PAAC_PRECIO_USD_KG]) por [DPA_PROVINCIA], [PAAC_ANIO]').
ia_metrica(simple,precios_molinos,s4,'Cantidad de reportes de precio por mes','conteo([PAAC_PRECIO_USD]) por [PAAC_ANIO], [PAAC_MES]').
ia_metrica(simple,precios_molinos,s5,'Rango de precio por kg por producto','resta(maximo([PAAC_PRECIO_USD_KG]), minimo([PAAC_PRECIO_USD_KG])) por [PAAC_PRODUCTO]').

% simple cartera_conafips
ia_columna(simple,cartera_conafips,'Fecha corte',dimension,fecha).
ia_agregacion(simple,cartera_conafips,'Fecha corte',agrupar).
ia_agregacion(simple,cartera_conafips,'Fecha corte',minimo).
ia_agregacion(simple,cartera_conafips,'Fecha corte',maximo).
ia_agregacion(simple,cartera_conafips,'Fecha corte',ultimo).
ia_columna(simple,cartera_conafips,'Numero de Organizaciones con saldos de cartera',medida,cantidad).
ia_agregacion(simple,cartera_conafips,'Numero de Organizaciones con saldos de cartera',ultimo).
ia_agregacion(simple,cartera_conafips,'Numero de Organizaciones con saldos de cartera',promedio).
ia_agregacion(simple,cartera_conafips,'Numero de Organizaciones con saldos de cartera',minimo).
ia_agregacion(simple,cartera_conafips,'Numero de Organizaciones con saldos de cartera',maximo).
ia_columna(simple,cartera_conafips,'Cartera por vencer',medida,monto).
ia_agregacion(simple,cartera_conafips,'Cartera por vencer',ultimo).
ia_agregacion(simple,cartera_conafips,'Cartera por vencer',promedio).
ia_agregacion(simple,cartera_conafips,'Cartera por vencer',minimo).
ia_agregacion(simple,cartera_conafips,'Cartera por vencer',maximo).
ia_columna(simple,cartera_conafips,'Cartera Vencida',medida,monto).
ia_agregacion(simple,cartera_conafips,'Cartera Vencida',ultimo).
ia_agregacion(simple,cartera_conafips,'Cartera Vencida',promedio).
ia_agregacion(simple,cartera_conafips,'Cartera Vencida',minimo).
ia_agregacion(simple,cartera_conafips,'Cartera Vencida',maximo).
ia_columna(simple,cartera_conafips,'Cartera castigada',medida,monto).
ia_agregacion(simple,cartera_conafips,'Cartera castigada',ultimo).
ia_agregacion(simple,cartera_conafips,'Cartera castigada',promedio).
ia_agregacion(simple,cartera_conafips,'Cartera castigada',minimo).
ia_agregacion(simple,cartera_conafips,'Cartera castigada',maximo).
ia_columna(simple,cartera_conafips,'Total de la deuda',medida,monto).
ia_agregacion(simple,cartera_conafips,'Total de la deuda',ultimo).
ia_agregacion(simple,cartera_conafips,'Total de la deuda',promedio).
ia_agregacion(simple,cartera_conafips,'Total de la deuda',minimo).
ia_agregacion(simple,cartera_conafips,'Total de la deuda',maximo).
ia_metrica(simple,cartera_conafips,s1,'Cartera total al último corte','ultimo([Total de la deuda])').
ia_metrica(simple,cartera_conafips,s2,'Porcentaje de cartera vencida al último corte','div(ultimo([Cartera Vencida]), ultimo([Total de la deuda]))').
ia_metrica(simple,cartera_conafips,s3,'Cartera vencida promedio por fecha de corte','promedio([Cartera Vencida]) por [Fecha corte]').
ia_metrica(simple,cartera_conafips,s4,'Saldo promedio por organización al último corte','div(ultimo([Total de la deuda]), ultimo([Numero de Organizaciones con saldos de cartera]))').
ia_metrica(simple,cartera_conafips,s5,'Cartera por vencer al último corte','ultimo([Cartera por vencer])').

% simple cartera_banecuador
ia_columna(simple,cartera_banecuador,'Provincia',dimension,provincia).
ia_agregacion(simple,cartera_banecuador,'Provincia',agrupar).
ia_agregacion(simple,cartera_banecuador,'Provincia',conteo).
ia_agregacion(simple,cartera_banecuador,'Provincia',conteo_distinto).
ia_columna(simple,cartera_banecuador,'Nro clientes',medida,clientes).
ia_agregacion(simple,cartera_banecuador,'Nro clientes',suma).
ia_agregacion(simple,cartera_banecuador,'Nro clientes',promedio).
ia_agregacion(simple,cartera_banecuador,'Nro clientes',minimo).
ia_agregacion(simple,cartera_banecuador,'Nro clientes',maximo).
ia_columna(simple,cartera_banecuador,'Nro operaciones',medida,operaciones).
ia_agregacion(simple,cartera_banecuador,'Nro operaciones',suma).
ia_agregacion(simple,cartera_banecuador,'Nro operaciones',promedio).
ia_agregacion(simple,cartera_banecuador,'Nro operaciones',minimo).
ia_agregacion(simple,cartera_banecuador,'Nro operaciones',maximo).
ia_columna(simple,cartera_banecuador,'Cartera por vencer',medida,monto).
ia_agregacion(simple,cartera_banecuador,'Cartera por vencer',suma).
ia_agregacion(simple,cartera_banecuador,'Cartera por vencer',promedio).
ia_agregacion(simple,cartera_banecuador,'Cartera por vencer',mediana).
ia_agregacion(simple,cartera_banecuador,'Cartera por vencer',minimo).
ia_agregacion(simple,cartera_banecuador,'Cartera por vencer',maximo).
ia_columna(simple,cartera_banecuador,'Cartera no devenga interes',medida,monto).
ia_agregacion(simple,cartera_banecuador,'Cartera no devenga interes',suma).
ia_agregacion(simple,cartera_banecuador,'Cartera no devenga interes',promedio).
ia_agregacion(simple,cartera_banecuador,'Cartera no devenga interes',mediana).
ia_agregacion(simple,cartera_banecuador,'Cartera no devenga interes',minimo).
ia_agregacion(simple,cartera_banecuador,'Cartera no devenga interes',maximo).
ia_columna(simple,cartera_banecuador,'Cartera vencida',medida,monto).
ia_agregacion(simple,cartera_banecuador,'Cartera vencida',suma).
ia_agregacion(simple,cartera_banecuador,'Cartera vencida',promedio).
ia_agregacion(simple,cartera_banecuador,'Cartera vencida',mediana).
ia_agregacion(simple,cartera_banecuador,'Cartera vencida',minimo).
ia_agregacion(simple,cartera_banecuador,'Cartera vencida',maximo).
ia_columna(simple,cartera_banecuador,'Cartera total',medida,monto).
ia_agregacion(simple,cartera_banecuador,'Cartera total',suma).
ia_agregacion(simple,cartera_banecuador,'Cartera total',promedio).
ia_agregacion(simple,cartera_banecuador,'Cartera total',mediana).
ia_agregacion(simple,cartera_banecuador,'Cartera total',minimo).
ia_agregacion(simple,cartera_banecuador,'Cartera total',maximo).
ia_columna(simple,cartera_banecuador,'Morosidad',medida,'tasa morosidad').
ia_agregacion(simple,cartera_banecuador,'Morosidad',promedio).
ia_agregacion(simple,cartera_banecuador,'Morosidad',mediana).
ia_agregacion(simple,cartera_banecuador,'Morosidad',minimo).
ia_agregacion(simple,cartera_banecuador,'Morosidad',maximo).
ia_metrica(simple,cartera_banecuador,s1,'Cartera total','suma([Cartera total])').
ia_metrica(simple,cartera_banecuador,s2,'Morosidad global','div(suma([Cartera vencida]), suma([Cartera total]))').
ia_metrica(simple,cartera_banecuador,s3,'Cartera vencida por provincia','suma([Cartera vencida]) por [Provincia]').
ia_metrica(simple,cartera_banecuador,s4,'Cartera promedio por cliente','div(suma([Cartera total]), suma([Nro clientes]))').
ia_metrica(simple,cartera_banecuador,s5,'Morosidad promedio por provincia','promedio([Morosidad]) por [Provincia]').

% simple seguro_depositos
ia_columna(simple,seguro_depositos,'Ruc',dimension,identificador).
ia_agregacion(simple,seguro_depositos,'Ruc',conteo_distinto).
ia_columna(simple,seguro_depositos,'Razón Social',dimension,entidad).
ia_agregacion(simple,seguro_depositos,'Razón Social',agrupar).
ia_agregacion(simple,seguro_depositos,'Razón Social',conteo_distinto).
ia_columna(simple,seguro_depositos,'Fecha Liquidación',dimension,fecha).
ia_agregacion(simple,seguro_depositos,'Fecha Liquidación',agrupar).
ia_agregacion(simple,seguro_depositos,'Fecha Liquidación',minimo).
ia_agregacion(simple,seguro_depositos,'Fecha Liquidación',maximo).
ia_agregacion(simple,seguro_depositos,'Fecha Liquidación',ultimo).
ia_columna(simple,seguro_depositos,'Sector',dimension,sector).
ia_agregacion(simple,seguro_depositos,'Sector',agrupar).
ia_agregacion(simple,seguro_depositos,'Sector',conteo_distinto).
ia_columna(simple,seguro_depositos,'Segmento',dimension,segmento).
ia_agregacion(simple,seguro_depositos,'Segmento',agrupar).
ia_agregacion(simple,seguro_depositos,'Segmento',conteo_distinto).
ia_columna(simple,seguro_depositos,'Provincia',dimension,provincia).
ia_agregacion(simple,seguro_depositos,'Provincia',agrupar).
ia_agregacion(simple,seguro_depositos,'Provincia',conteo_distinto).
ia_columna(simple,seguro_depositos,'Costo Contingente',medida,monto).
ia_agregacion(simple,seguro_depositos,'Costo Contingente',suma).
ia_agregacion(simple,seguro_depositos,'Costo Contingente',promedio).
ia_agregacion(simple,seguro_depositos,'Costo Contingente',mediana).
ia_agregacion(simple,seguro_depositos,'Costo Contingente',minimo).
ia_agregacion(simple,seguro_depositos,'Costo Contingente',maximo).
ia_columna(simple,seguro_depositos,'Total Registros',medida,beneficiarios).
ia_agregacion(simple,seguro_depositos,'Total Registros',suma).
ia_agregacion(simple,seguro_depositos,'Total Registros',promedio).
ia_agregacion(simple,seguro_depositos,'Total Registros',mediana).
ia_agregacion(simple,seguro_depositos,'Total Registros',minimo).
ia_agregacion(simple,seguro_depositos,'Total Registros',maximo).
ia_metrica(simple,seguro_depositos,s1,'Costo contingente total','suma([Costo Contingente])').
ia_metrica(simple,seguro_depositos,s2,'Beneficiarios totales','suma([Total Registros])').
ia_metrica(simple,seguro_depositos,s3,'Costo promedio por entidad por sector','promedio([Costo Contingente]) por [Sector]').
ia_metrica(simple,seguro_depositos,s4,'Costo por beneficiario por sector','div(suma([Costo Contingente]), suma([Total Registros])) por [Sector]').
ia_metrica(simple,seguro_depositos,s5,'Entidades en liquidación por provincia','conteo_distinto([Ruc]) por [Provincia]').

% simple depositos_entidades
ia_columna(simple,depositos_entidades,'Fecha',dimension,fecha).
ia_agregacion(simple,depositos_entidades,'Fecha',agrupar).
ia_agregacion(simple,depositos_entidades,'Fecha',ultimo).
ia_columna(simple,depositos_entidades,'Tipo Institución',dimension,segmento).
ia_agregacion(simple,depositos_entidades,'Tipo Institución',agrupar).
ia_agregacion(simple,depositos_entidades,'Tipo Institución',conteo_distinto).
ia_columna(simple,depositos_entidades,'RUC',dimension,identificador).
ia_agregacion(simple,depositos_entidades,'RUC',conteo_distinto).
ia_agregacion(simple,depositos_entidades,'RUC',agrupar).
ia_columna(simple,depositos_entidades,'Entidad',dimension,entidad).
ia_agregacion(simple,depositos_entidades,'Entidad',agrupar).
ia_agregacion(simple,depositos_entidades,'Entidad',conteo_distinto).
ia_agregacion(simple,depositos_entidades,'Entidad',conteo).
ia_columna(simple,depositos_entidades,'Depósitos Totales',medida,monto).
ia_agregacion(simple,depositos_entidades,'Depósitos Totales',suma).
ia_agregacion(simple,depositos_entidades,'Depósitos Totales',promedio).
ia_agregacion(simple,depositos_entidades,'Depósitos Totales',mediana).
ia_agregacion(simple,depositos_entidades,'Depósitos Totales',minimo).
ia_agregacion(simple,depositos_entidades,'Depósitos Totales',maximo).
ia_columna(simple,depositos_entidades,'Total Clientes',medida,conteo).
ia_agregacion(simple,depositos_entidades,'Total Clientes',suma).
ia_agregacion(simple,depositos_entidades,'Total Clientes',promedio).
ia_agregacion(simple,depositos_entidades,'Total Clientes',mediana).
ia_agregacion(simple,depositos_entidades,'Total Clientes',minimo).
ia_agregacion(simple,depositos_entidades,'Total Clientes',maximo).
ia_columna(simple,depositos_entidades,'Clientes <= Cobertura',medida,conteo).
ia_agregacion(simple,depositos_entidades,'Clientes <= Cobertura',suma).
ia_agregacion(simple,depositos_entidades,'Clientes <= Cobertura',promedio).
ia_columna(simple,depositos_entidades,'Depósitos <= Cobertura',medida,monto).
ia_agregacion(simple,depositos_entidades,'Depósitos <= Cobertura',suma).
ia_agregacion(simple,depositos_entidades,'Depósitos <= Cobertura',promedio).
ia_columna(simple,depositos_entidades,'Clientes > Cobertura',medida,conteo).
ia_agregacion(simple,depositos_entidades,'Clientes > Cobertura',suma).
ia_agregacion(simple,depositos_entidades,'Clientes > Cobertura',promedio).
ia_columna(simple,depositos_entidades,'Depósitos > Cobertura',medida,monto).
ia_agregacion(simple,depositos_entidades,'Depósitos > Cobertura',suma).
ia_agregacion(simple,depositos_entidades,'Depósitos > Cobertura',promedio).
ia_columna(simple,depositos_entidades,'Depósitos Cubiertos',medida,monto).
ia_agregacion(simple,depositos_entidades,'Depósitos Cubiertos',suma).
ia_agregacion(simple,depositos_entidades,'Depósitos Cubiertos',promedio).
ia_columna(simple,depositos_entidades,'Concentración de Clientes',medida,porcentaje).
ia_agregacion(simple,depositos_entidades,'Concentración de Clientes',promedio).
ia_agregacion(simple,depositos_entidades,'Concentración de Clientes',mediana).
ia_agregacion(simple,depositos_entidades,'Concentración de Clientes',minimo).
ia_agregacion(simple,depositos_entidades,'Concentración de Clientes',maximo).
ia_columna(simple,depositos_entidades,'% Cobertura depósitos cubiertos',medida,porcentaje).
ia_agregacion(simple,depositos_entidades,'% Cobertura depósitos cubiertos',promedio).
ia_agregacion(simple,depositos_entidades,'% Cobertura depósitos cubiertos',mediana).
ia_agregacion(simple,depositos_entidades,'% Cobertura depósitos cubiertos',minimo).
ia_agregacion(simple,depositos_entidades,'% Cobertura depósitos cubiertos',maximo).
ia_metrica(simple,depositos_entidades,s1,'Depósitos cubiertos totales por entidad','suma([Depósitos Cubiertos]) por [Entidad]').
ia_metrica(simple,depositos_entidades,s2,'Porcentaje de depósitos cubiertos sobre depósitos totales por tipo de institución','div(suma([Depósitos Cubiertos]), suma([Depósitos Totales])) por [Tipo Institución]').
ia_metrica(simple,depositos_entidades,s3,'Clientes totales por tipo de institución','suma([Total Clientes]) por [Tipo Institución]').
ia_metrica(simple,depositos_entidades,s4,'Número de entidades por tipo de institución','conteo_distinto([Entidad]) por [Tipo Institución]').
ia_metrica(simple,depositos_entidades,s5,'Porcentaje de clientes sobre cobertura por tipo de institución','div(suma([Clientes > Cobertura]), suma([Total Clientes])) por [Tipo Institución]').

% preguntas ventas_sri
ia_metrica(preguntas,ventas_sri,p1,'¿Cuánto vendió cada provincia en 2025?','suma([TOTAL_VENTAS]) por [PROVINCIA]').
ia_filtro(preguntas,ventas_sri,p1,'AÑO = 2025').
ia_metrica(preguntas,ventas_sri,p2,'¿En qué mes del año se hicieron más compras?','suma([TOTAL_COMPRAS]) por [MES]').
ia_filtro(preguntas,ventas_sri,p2,'AÑO = 2025').
ia_metrica(preguntas,ventas_sri,p3,'¿Qué parte de las ventas de cada sector corresponde a exportaciones?','div(suma([EXPORTACIONES]), suma([TOTAL_VENTAS])) por [CODIGO_SECTOR_N1]').
ia_filtro(preguntas,ventas_sri,p3,'AÑO = 2025').
ia_metrica(preguntas,ventas_sri,p4,'¿En cuántos cantones se declararon ventas?','conteo_distinto([CANTON])').
ia_filtro(preguntas,ventas_sri,p4,'Solo filas con TOTAL_VENTAS > 0; AÑO = 2025').

% preguntas precios_molinos
ia_metrica(preguntas,precios_molinos,p1,'¿Cómo cambió el precio por kilogramo del trigo importado de un año a otro?','promedio([PAAC_PRECIO_USD_KG]) por [PAAC_ANIO]').
ia_filtro(preguntas,precios_molinos,p1,'PAAC_PRODUCTO = Trigo Importado').
ia_metrica(preguntas,precios_molinos,p2,'¿Cuánto se pagó en total por el trigo nacional en 2025?','suma([PAAC_PRECIO_USD])').
ia_filtro(preguntas,precios_molinos,p2,'PAAC_PRODUCTO = Trigo Nacional y PAAC_ANIO = 2025').
ia_metrica(preguntas,precios_molinos,p3,'¿En qué provincia es más cara la harina de trigo para panadería?','promedio([PAAC_PRECIO_USD_KG]) por [DPA_PROVINCIA]').
ia_filtro(preguntas,precios_molinos,p3,'PAAC_PRODUCTO = Harina de Trigo - Panadería').
ia_metrica(preguntas,precios_molinos,p4,'¿Cuántos productos distintos reporta cada cantón?','conteo_distinto([PAAC_PRODUCTO]) por [DPA_CANTON]').

% preguntas cartera_conafips
ia_metrica(preguntas,cartera_conafips,p1,'¿Cuál fue la cartera total de CONAFIPS en 2025?','ultimo([Total de la deuda])').
ia_metrica(preguntas,cartera_conafips,p2,'¿Cuántas organizaciones tuvieron saldo de cartera durante el año?','maximo([Numero de Organizaciones con saldos de cartera])').
ia_metrica(preguntas,cartera_conafips,p3,'¿Cómo evolucionó la cartera vencida mes a mes?','suma([Cartera Vencida]) por [Fecha corte]').
ia_metrica(preguntas,cartera_conafips,p4,'¿Cuál fue la cartera castigada promedio del año?','promedio([Cartera castigada])').

% preguntas cartera_banecuador
ia_metrica(preguntas,cartera_banecuador,p1,'¿Cuántos clientes tiene BanEcuador en todo el país?','suma([Nro clientes])').
ia_metrica(preguntas,cartera_banecuador,p2,'¿Cuál es la morosidad de BanEcuador a nivel nacional?','div(suma([Cartera vencida]), suma([Cartera total]))').
ia_metrica(preguntas,cartera_banecuador,p3,'¿Cuál es el saldo promedio de cartera por cliente en cada provincia?','div(suma([Cartera total]), suma([Nro clientes])) por [Provincia]').
ia_metrica(preguntas,cartera_banecuador,p4,'¿Qué provincia tiene más operaciones de crédito?','suma([Nro operaciones]) por [Provincia]').

% preguntas seguro_depositos
ia_metrica(preguntas,seguro_depositos,p1,'¿Cuánto tendría que pagar en total el seguro de depósitos?','suma([Costo Contingente])').
ia_metrica(preguntas,seguro_depositos,p2,'¿Cuántos beneficiarios hay en cada provincia?','suma([Total Registros]) por [Provincia]').
ia_metrica(preguntas,seguro_depositos,p3,'¿Cuántas entidades en liquidación hay en cada sector?','conteo_distinto([Ruc]) por [Sector]').
ia_metrica(preguntas,seguro_depositos,p4,'¿Cuál es el costo contingente por beneficiario en cada segmento?','div(suma([Costo Contingente]), suma([Total Registros])) por [Segmento]').

% preguntas depositos_entidades
ia_metrica(preguntas,depositos_entidades,p1,'¿Qué porcentaje de los depósitos del sistema está cubierto por el seguro?','div(suma([Depósitos Cubiertos]), suma([Depósitos Totales]))').
ia_metrica(preguntas,depositos_entidades,p2,'¿Cuántos clientes hay en cada tipo de institución?','suma([Total Clientes]) por [Tipo Institución]').
ia_metrica(preguntas,depositos_entidades,p3,'¿Cuántas entidades contribuyen en cada tipo de institución?','conteo_distinto([Entidad]) por [Tipo Institución]').
ia_metrica(preguntas,depositos_entidades,p4,'¿Cuál es la concentración de clientes promedio por tipo de institución?','promedio([Concentración de Clientes]) por [Tipo Institución]').

