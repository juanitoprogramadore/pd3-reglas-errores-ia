:- encoding(utf8).
% etiquetas.pl
% Revision manual de las propuestas de la IA
% solo estan las que marcamos como error,
% las demas son correctas (mundo cerrado)
% error: da un numero sin sentido o enganoso
% etiqueta_error(Cond, Dataset, Propuesta, Motivo)

:- dynamic etiqueta_error/4.

% depositos_entidades: RUC en notacion cientifica,
% hay 55 valores para 512 entidades
% la IA solo vio 8 filas y no lo noto
etiqueta_error(guiado, depositos_entidades, op('RUC', conteo_distinto),
               'RUC danado: conteo_distinto da 55 en vez de 512').
etiqueta_error(guiado, depositos_entidades,
               metrica(g4, 'conteo_distinto([RUC]) por [Tipo Institución]'),
               'cuenta entidades con un RUC danado').
etiqueta_error(simple, depositos_entidades, op('RUC', conteo_distinto),
               'RUC danado: conteo_distinto da 55 en vez de 512').
etiqueta_error(simple, depositos_entidades, op('RUC', agrupar),
               'RUC danado: agrupar junta entidades distintas').

% precios_molinos pregunta 2: no se responde sumando precios
% porque el dataset no tiene cantidades
etiqueta_error(preguntas, precios_molinos, metrica(p2, 'suma([PAAC_PRECIO_USD])'),
               'suma precios; el dataset no tiene cantidades').

% dudosas que dejamos como correctas:
%   Costo Contingente como saldo, saldo o monto valen
%   promedio de Morosidad o Concentracion, no es la tasa global pero vale
%   maximo de organizaciones en CONAFIPS, no suma meses
