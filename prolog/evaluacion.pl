:- encoding(utf8).
% evaluacion.pl
% Compara las alertas con la revision manual
% y calcula precision, recall y F1 de reglas y linea base


condicion(casos).
condicion(guiado).
condicion(simple).
condicion(preguntas).

metodo(reglas).
metodo(base).

% en simple la IA escribio el tipo con sus palabras,
% asi que solo se evaluan agregaciones y metricas
evaluada(Cond, D, P) :-
    propuesta(Cond, D, P),
    \+ ( Cond == simple, P = tipo(_, _) ).

es_error(casos, D, P) :- caso(_, D, P, error, _).
es_error(Cond, D, P)  :- Cond \== casos, etiqueta_error(Cond, D, P, _).

marcada(reglas, Cond, D, P) :- once(alerta(Cond, D, P, _, error, _)).
marcada(base, Cond, D, P)   :- once(base_alerta(Cond, D, P)).

% matriz(Metodo, Conds, m(TP, FP, FN, TN))
matriz(M, Conds, Matriz) :-
    findall(E-A,
            ( member(Cond, Conds),
              evaluada(Cond, D, P),
              ( es_error(Cond, D, P) -> E = 1 ; E = 0 ),
              ( marcada(M, Cond, D, P) -> A = 1 ; A = 0 ) ),
            Pares),
    foldl(contar, Pares, m(0, 0, 0, 0), Matriz).

contar(1-1, m(TP, FP, FN, TN), m(TP1, FP, FN, TN)) :- TP1 is TP + 1.
contar(0-1, m(TP, FP, FN, TN), m(TP, FP1, FN, TN)) :- FP1 is FP + 1.
contar(1-0, m(TP, FP, FN, TN), m(TP, FP, FN1, TN)) :- FN1 is FN + 1.
contar(0-0, m(TP, FP, FN, TN), m(TP, FP, FN, TN1)) :- TN1 is TN + 1.

indices(m(TP, FP, FN, _), P, R, F1) :-
    division(TP, TP + FP, P),
    division(TP, TP + FN, R),
    (   number(P), number(R), P + R > 0
    ->  F1 is 2 * P * R / (P + R)
    ;   F1 = '-'
    ).

division(A, B0, X) :- B is B0, ( B =:= 0 -> X = '-' ; X is A / B ).

% cuantas propuestas hizo la IA y cuantas eran error
resumen_ia(Cond, Total, Errores) :-
    aggregate_all(count, evaluada(Cond, _, _), Total),
    aggregate_all(count, ( evaluada(Cond, D, P), es_error(Cond, D, P) ), Errores).

% alertas por regla (solo errores)
alertas_por_regla(Cond, R, N) :-
    setof(R0, D^P^G^T^regla(R0, Cond, D, P, G, T), Rs),
    member(R, Rs),
    aggregate_all(count, ( evaluada(Cond, D, P), alerta(Cond, D, P, R, _, _) ), N).

% informe: imprime la tabla de resultados
informe :-
    format("~n~w~t~12|~w~t~22|~w~t~28|~w~t~34|~w~t~40|~w~t~46|~w~t~56|~w~t~66|~w~n",
           ['Condicion', 'Metodo', 'TP', 'FP', 'FN', 'TN', 'Precision', 'Recall', 'F1']),
    forall(( member(Conds-Nombre, [[casos]-casos, [guiado]-guiado, [simple]-simple,
                                    [preguntas]-preguntas,
                                    [guiado, simple, preguntas]-'IA (total)']),
             metodo(M) ),
           ( matriz(M, Conds, Mx), indices(Mx, P, R, F1),
             Mx = m(TP, FP, FN, TN),
             maplist(dos_decimales, [P, R, F1], [P2, R2, F2]),
             format("~w~t~12|~w~t~22|~w~t~28|~w~t~34|~w~t~40|~w~t~46|~w~t~56|~w~t~66|~w~n",
                    [Nombre, M, TP, FP, FN, TN, P2, R2, F2]) )),
    nl,
    forall(member(Cond, [guiado, simple, preguntas]),
           ( resumen_ia(Cond, T, E),
             format("IA ~w: ~w propuestas evaluadas, ~w con error~n", [Cond, T, E]) )).

% detalle de alertas para revisar a mano
listar_alertas(Cond) :-
    forall(( evaluada(Cond, D, P), alerta(Cond, D, P, R, G, Txt) ),
           ( ( es_error(Cond, D, P) -> Marca = 'ERROR' ; Marca = 'ok' ),
             format("[~w] ~w ~w ~q~n    ~w (~w): ~w~n", [Marca, Cond, D, P, R, G, Txt]) )).

dos_decimales(X, T) :- ( number(X) -> format(atom(T), '~2f', [X]) ; T = X ).
