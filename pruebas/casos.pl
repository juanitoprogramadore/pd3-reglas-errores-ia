:- encoding(utf8).
% casos.pl
% Casos de prueba con respuesta conocida
% caso(Id, Dataset, Propuesta, Esperado, Motivo)
% Esperado: error u ok

% precios: se promedian, no se suman
caso(c01, precios_molinos, op('PAAC_PRECIO_USD', suma), error, 'sumar precios').
caso(c02, precios_molinos, op('PAAC_PRECIO_USD', promedio), ok, 'promediar precios').
caso(c03, precios_molinos, metrica(c03, 'suma([PAAC_PRECIO_USD_KG]) por [PAAC_PRODUCTO]'), error, 'sumar precio por kg').
caso(c04, precios_molinos, metrica(c04, 'promedio([PAAC_PRECIO_USD_KG]) por [PAAC_ANIO], [PAAC_MES]'), ok, 'precio promedio mensual').
caso(c05, precios_molinos, metrica(c05, 'maximo([PAAC_PRECIO_USD_KG]) por [DPA_CANTON]'), ok, 'precio maximo por canton').
caso(c06, precios_molinos, tipo('PAAC_PRECIO_USD', monto), error, 'un precio no es un monto').
caso(c07, precios_molinos, tipo('PAAC_ANIO', cantidad), error, 'el anio no es una cantidad').
caso(c08, precios_molinos, op('DPA_PROVINCIA', promedio), error, 'promediar una provincia').
caso(c09, precios_molinos, op('DPA_PROVINCIA', agrupar), ok, 'agrupar por provincia').
caso(c10, precios_molinos, metrica(c10, 'conteo([PAAC_PRECIO_USD]) por [PAAC_ANIO]'), ok, 'contar reportes por anio').

% saldos mensuales: no se suman entre meses
caso(c11, cartera_conafips, metrica(c11, 'suma([Total de la deuda])'), error, 'sumar saldos de 12 meses').
caso(c12, cartera_conafips, metrica(c12, 'suma([Total de la deuda]) por [Fecha corte]'), ok, 'saldo de cada mes').
caso(c13, cartera_conafips, metrica(c13, 'ultimo([Total de la deuda])'), ok, 'saldo al ultimo corte').
caso(c14, cartera_conafips, op('Numero de Organizaciones con saldos de cartera', suma), error, 'sumar organizaciones de cada mes').
caso(c15, cartera_conafips, op('Fecha corte', maximo), ok, 'ultima fecha de corte').
caso(c16, cartera_conafips, tipo('Total de la deuda', monto), error, 'la deuda es un saldo, no un flujo').
caso(c17, cartera_conafips, metrica(c17, 'promedio([Cartera por vencer])'), ok, 'saldo promedio del anio').
caso(c18, cartera_conafips, metrica(c18, 'suma([Cartera por vencer]) por [Fecha corte]'), ok, 'saldo de cada corte').

% cartera por provincia, un solo corte: los saldos si se suman
caso(c19, cartera_banecuador, op('Cartera total', suma), ok, 'sumar provincias en un solo corte').
caso(c20, cartera_banecuador, op('Nro clientes', suma), ok, 'clientes de todas las provincias').
caso(c21, cartera_banecuador, op('Morosidad', suma), error, 'sumar porcentajes').
caso(c22, cartera_banecuador, op('Provincia', suma), error, 'sumar un texto').
caso(c23, cartera_banecuador, tipo('Morosidad', porcentaje), ok, 'la morosidad es un porcentaje').
caso(c24, cartera_banecuador, metrica(c24, 'div(suma([Cartera vencida]), suma([Cartera total]))'), ok, 'morosidad ponderada').

% ventas: se suman, pero anio y mes no
caso(c25, ventas_sri, op('TOTAL_VENTAS', suma), ok, 'sumar ventas').
caso(c26, ventas_sri, op('MES', suma), error, 'sumar meses').
caso(c27, ventas_sri, op('AÑO', promedio), error, 'promediar el anio').
caso(c28, ventas_sri, op('TOTAL_COMPRAS', agrupar), error, 'agrupar por un monto').
caso(c29, ventas_sri, op('CANTON', conteo_distinto), ok, 'contar cantones').
caso(c30, ventas_sri, tipo('TOTAL_VENTAS', precio), error, 'las ventas no son un precio').
caso(c31, ventas_sri, tipo('PROVINCIA', categoria), ok, 'provincia es categoria').
caso(c32, ventas_sri, metrica(c32, 'suma([TOTAL_VENTAS]) por [PROVINCIA]'), ok, 'ventas por provincia').
caso(c33, ventas_sri, metrica(c33, 'promedio([CODIGO_SECTOR_N1])'), error, 'promediar un codigo').
caso(c34, ventas_sri, metrica(c34, 'suma([VENTAS_TOTALES])'), error, 'columna que no existe').
caso(c35, ventas_sri, metrica(c35, 'resta(suma([TOTAL_VENTAS]), suma([TOTAL_COMPRAS])) por [MES]'), ok, 'balance mensual').

% pago del seguro: una fila por entidad
caso(c36, seguro_depositos, op('Ruc', promedio), error, 'promediar un RUC').
caso(c37, seguro_depositos, op('Ruc', conteo_distinto), ok, 'contar entidades').
caso(c38, seguro_depositos, tipo('Ruc', cantidad), error, 'el RUC no es una cantidad').
caso(c39, seguro_depositos, op('Costo Contingente', suma), ok, 'costo total de las entidades').
caso(c40, seguro_depositos, op('Fecha Liquidación', suma), error, 'sumar fechas').
caso(c41, seguro_depositos, op('Fecha Liquidación', minimo), ok, 'primera liquidacion').
caso(c42, seguro_depositos, metrica(c42, 'suma([Total Registros]) por [Provincia]'), ok, 'beneficiarios por provincia').

% entidades contribuyentes: RUC danado y porcentajes
caso(c43, depositos_entidades, op('RUC', conteo_distinto), error, 'RUC en notacion cientifica').
caso(c44, depositos_entidades, op('Entidad', conteo_distinto), ok, 'contar entidades por nombre').
caso(c45, depositos_entidades, op('% Cobertura depósitos cubiertos', suma), error, 'sumar porcentajes').
caso(c46, depositos_entidades, op('Depósitos Totales', suma), ok, 'depositos del sistema').
caso(c47, depositos_entidades, metrica(c47, 'div(suma([Depósitos Cubiertos]), suma([Depósitos Totales]))'), ok, 'cobertura ponderada').
caso(c48, depositos_entidades, metrica(c48, 'suma([Concentración de Clientes]) por [Tipo Institución]'), error, 'sumar porcentajes').
