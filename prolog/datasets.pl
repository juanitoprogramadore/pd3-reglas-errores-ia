% datasets.pl
% Datasets del Portal de Datos Abiertos del Ecuador
% descargados el 1 de diciembre de 2026

% dataset(Id, Titulo, Institucion)
dataset(ventas_sri,          'Ventas y compras 2025',                      'SRI').
dataset(precios_molinos,     'Precios mensuales de molinos empresariales', 'MAG').
dataset(cartera_conafips,    'Saldos de cartera mensual 2025',             'CONAFIPS').
dataset(cartera_banecuador,  'Cartera por provincia (octubre 2021)',       'BanEcuador').
dataset(seguro_depositos,    'Pago del seguro de depositos',               'COSEDE').
dataset(depositos_entidades, 'Entidades contribuyentes al seguro',         'COSEDE').

% fuente(Id, Archivo, Separador, LineasASaltar)
% CONAFIPS trae una linea de titulo antes del encabezado
fuente(ventas_sri,          'datos/procesados/ventas_sri.csv',          coma, 0).
fuente(precios_molinos,     'datos/procesados/precios_molinos.csv',     punto_coma, 0).
fuente(cartera_conafips,    'datos/procesados/cartera_conafips.csv',    punto_coma, 1).
fuente(cartera_banecuador,  'datos/procesados/cartera_banecuador.csv',  punto_coma, 0).
fuente(seguro_depositos,    'datos/procesados/seguro_depositos.csv',    punto_coma, 0).
fuente(depositos_entidades, 'datos/procesados/depositos_entidades.csv', punto_coma, 0).

% codigo del separador para leer el csv
codigo_separador(coma, 0',).
codigo_separador(punto_coma, 0';).
