:- encoding(utf8).
% linea_base.pl
% Linea base: regla simple sin tipos
% solo revisa que las columnas existan y que no se hagan
% cuentas con columnas que no son numeros, como un motor SQL

columna_numerica(D, C) :-
    perfil(D, C, clase(K)),
    memberchk(K, [entero, entero_ceros, decimal, moneda, porcentaje, cientifico]).

operacion_numerica(suma).
operacion_numerica(promedio).
operacion_numerica(mediana).

% base_alerta(Cond, D, Propuesta)
base_alerta(_, D, op(C, O)) :-
    operacion_numerica(O),
    \+ columna_numerica(D, C).
base_alerta(_, D, tipo(C, Texto)) :-          % dice medida pero no es numero
    tipo_desde_texto(Texto, T),
    es_un(T, medida),
    \+ columna_numerica(D, C).
base_alerta(_, D, metrica(_, Texto)) :-
    (   leer_metrica(Texto, E, G)
    ->  base_problema(D, E, G)
    ;   true                                  % no se puede leer
    ).

base_problema(D, _, G) :-
    member(C, G), \+ columna(D, _, C).
base_problema(D, E, _) :-
    sub_term(col(C), E), \+ columna(D, _, C).
base_problema(D, E, _) :-
    sub_term(T, E), compound(T),
    T =.. [Op, col(C)], operacion_numerica(Op),
    \+ columna_numerica(D, C).
