:- encoding(utf8).
% reglas.pl
% Reglas que revisan lo que propone la IA sobre las columnas
%
% Clases de propuesta:
%   tipo(Columna, TipoTexto)  tipo que da la IA
%   op(Columna, Operacion)    agregacion que propone
%   metrica(Id, Texto)        metrica o respuesta a una pregunta
%
% Cond dice de donde viene la propuesta:
% guiado, simple o preguntas (experimento),
% casos (pruebas) o usuario (interfaz)


:- discontiguous regla/6.


% propuestas

propuesta(Cond, D, tipo(C, T))       :- ia_columna(Cond, D, C, _Rol, T).
propuesta(Cond, D, op(C, O))         :- ia_agregacion(Cond, D, C, O).
propuesta(Cond, D, metrica(Id, Txt)) :- ia_metrica(Cond, D, Id, _Nombre, Txt).
propuesta(casos, D, P)               :- caso(_, D, P, _, _).

% objeto de una excepcion: la columna o la metrica
objeto_de(tipo(C, _), C).
objeto_de(op(C, _), C).
objeto_de(metrica(Id, _), Id).


% tipo de una columna


% tipo_desde_texto(Texto, Tipo): pasa el tipo que escribio la IA
% (monto, precio_kg, tasa morosidad) a un tipo de la base
tipo_desde_texto(Texto, T) :-
    normalizar(Texto, N),
    tipo_basico(N), !,
    T = N.
tipo_desde_texto(Texto, T) :-
    palabras(Texto, Ws),
    tipo_por_palabras(Ws, T, _).

% tipo_por_palabras(Palabras, Tipo, Usadas)
% las palabras conocidas deben dar una sola familia
tipo_por_palabras(Ws, T, Usadas) :-
    findall(W-Ti, ( member(W, Ws), conoce_palabra(W, Ti) ), Pares),
    Pares \== [],
    pairs_values(Pares, Ts0), sort(Ts0, Ts),
    maplist(familia_de, Ts, Fs0), sort(Fs0, [F]),
    ( Ts = [T] -> true ; T = F ),
    pairs_keys(Pares, Usadas).

conoce_palabra(W, T) :- palabra_tipo(W, T).
conoce_palabra(W, T) :- palabra_aprendida(W, T).

% tipo que dijo la IA, ya traducido
tipo_ia(Cond, D, C, T) :-
    ia_columna(Cond, D, C, _, Texto),
    tipo_desde_texto(Texto, T).

% tipo_evidencia(D, C, Tipo, Fuente)
% prioridad: usuario, datos y nombre
% corte rojo: si una fuente responde se ignoran las otras
% sin el corte saldrian varias evidencias, a veces contradictorias
% con el corte se lee como la mejor evidencia
tipo_evidencia(D, C, T, confirmado) :- tipo_confirmado(D, C, T), !.
tipo_evidencia(D, C, T, datos(M))   :- evidencia_datos(D, C, T, M), !.
tipo_evidencia(_, C, T, nombre(Ps)) :- palabras(C, Ws), tipo_por_palabras(Ws, T, Ps), !.
tipo_evidencia(D, C, T, datos(M))   :- evidencia_datos_general(D, C, T, M).

evidencia_datos(D, C, porcentaje, 'los valores terminan en %') :-
    perfil(D, C, clase(porcentaje)).
evidencia_datos(D, C, fecha, 'los valores son fechas') :-
    perfil(D, C, clase(fecha)).
evidencia_datos(D, C, clave, 'hay numeros con ceros a la izquierda') :-
    perfil(D, C, ceros_izquierda).
evidencia_datos(D, C, anio, 'todos son enteros entre 1900 y 2100') :-
    perfil(D, C, rango(Min, Max)), Min >= 1900, Max =< 2100.

evidencia_datos_general(D, C, medida, 'los valores llevan el signo $') :-
    perfil(D, C, clase(moneda)).
evidencia_datos_general(D, C, dimension, 'los valores no son numeros') :-
    perfil(D, C, clase(texto)).

% tipo para juzgar las operaciones: la evidencia,
% y si no hay, lo que dijo la IA
tipo_efectivo(_, D, C, T, F) :- tipo_evidencia(D, C, T, F), !.
tipo_efectivo(Cond, D, C, T, ia) :- tipo_ia(Cond, D, C, T).

% compatible(TipoIA, TipoEvidencia)
compatible(T, E) :- es_un(T, E), !.
compatible(T, E) :- familia_de(T, F), familia_de(E, G), mismo_uso(F, G).

% para agrupar da igual si es categoria o codigo
mismo_uso(F, F).
mismo_uso(categorica, clave).
mismo_uso(clave, categorica).


% tiempo y datos


% cruza_tiempo(Cond, D, Grupo, CT): el grupo mezcla fechas
% distintas, CT es la columna de tiempo
cruza_tiempo(Cond, D, Grupo, CT) :-
    columna_temporal(Cond, D, CT),
    perfil(D, CT, distintos(N)), N > 1,
    \+ cubre_tiempo(Cond, D, Grupo, CT),
    \+ clave_de_fila(D, _).

columna_temporal(Cond, D, C) :-
    columna(D, _, C),
    tipo_efectivo(Cond, D, C, T, _),
    es_un(T, temporal).

% el grupo separa los periodos si tiene la columna de tiempo
% o una fecha completa, que esta debajo de mes y anio
cubre_tiempo(_, _, Grupo, CT) :-
    memberchk(CT, Grupo).
cubre_tiempo(Cond, D, Grupo, CT) :-
    member(G, Grupo),
    tipo_efectivo(Cond, D, G, fecha, _),
    tipo_efectivo(Cond, D, CT, TCT, _),
    nivel_de(TCT, Nivel),
    mas_fino(dia, Nivel).

% clave_de_fila(D, C): texto casi sin repetidos,
% cada fila es una entidad y sumar no repite nada
clave_de_fila(D, C) :-
    filas(D, F),
    perfil(D, C, clase(texto)),
    perfil(D, C, distintos(N)),
    N >= 0.95 * F.

% identificador_danado(D, C, Distintos, Filas)
% numeros en notacion cientifica, se pierden digitos
identificador_danado(D, C, N, F) :-
    perfil(D, C, clase(cientifico)),
    perfil(D, C, distintos(N)),
    filas(D, F).


% reglas de error
% regla(Nombre, Cond, Dataset, Propuesta, Gravedad, Explicacion)


% R1 operacion que no sirve para el tipo de la columna
regla(operacion_invalida, Cond, D, op(C, O), error, Txt) :-
    tipo_efectivo(Cond, D, C, T, Fuente),
    \+ operacion_valida(T, O),
    explicar_operacion(C, O, T, Fuente, Txt).

% R2 el tipo de la IA contradice la evidencia
regla(tipo_contradice_evidencia, _, D, tipo(C, Texto), error, Txt) :-
    tipo_desde_texto(Texto, T),
    tipo_evidencia(D, C, E, Fuente),
    \+ compatible(T, E),
    describir_fuente(Fuente, DF),
    format(string(Txt),
           "La IA dice que ~w es ~w, pero ~w: es ~w (familias distintas).",
           [C, T, DF, E]).

% R3 aviso: la IA uso un tipo desconocido, se puede ensenar
regla(tipo_desconocido, _, _, tipo(C, Texto), aviso, Txt) :-
    \+ tipo_desde_texto(Texto, _),
    format(string(Txt),
           "No conozco el tipo '~w' que la IA uso para ~w. Se puede ensenar.",
           [Texto, C]).

% R4 sumar saldos de fechas de corte distintas
regla(suma_cruza_tiempo, Cond, D, op(C, suma), error, Txt) :-
    tipo_efectivo(Cond, D, C, T, _),
    familia_de(T, semiaditiva),
    cruza_tiempo(Cond, D, [], CT),
    perfil(D, CT, distintos(N)),
    format(string(Txt),
           "~w es ~w (se mide a una fecha de corte). Sumarla junta ~w fechas distintas de ~w: es como sumar el saldo de enero con el de febrero. Usar ultimo, promedio o agrupar por ~w.",
           [C, T, N, CT, CT]).

% R5 contar o agrupar con un identificador danado
regla(identificador_danado, _, D, op(C, O), error, Txt) :-
    memberchk(O, [conteo_distinto, agrupar]),
    identificador_danado(D, C, N, F),
    format(string(Txt),
           "~w viene en notacion cientifica (ej. 1.90E+11): hay ~w valores distintos en ~w filas, asi que ~w da un resultado falso.",
           [C, N, F, O]).

% R6 metricas: se leen con la DCG y se revisan
regla(R, Cond, D, metrica(_, Texto), error, Txt) :-
    (   leer_metrica(Texto, Expr, Grupo)
    ->  errores_metrica(Cond, D, Expr, Grupo, Problemas),
        member(problema(R, Txt), Problemas)
    ;   R = expresion_ilegible,
        format(string(Txt), "No pude leer la expresion: ~w", [Texto])
    ).


% revision recursiva de una metrica

errores_metrica(Cond, D, Expr, Grupo, Problemas) :-
    findall(P, ( member(G, Grupo), problema_grupo(Cond, D, G, P) ), P1),
    errores_expr(Cond, D, Grupo, Expr, P2),
    append(P1, P2, Problemas).

% errores_expr(Cond, D, Grupo, Expr, Problemas)
errores_expr(_, D, _, col(C), Ps) :- !,                          % caso base: una columna
    (   columna(D, _, C)
    ->  Ps = []
    ;   format(string(T), "La columna ~w no existe en el dataset.", [C]),
        Ps = [problema(columna_inexistente, T)]
    ).
errores_expr(Cond, D, G, E, Ps) :-                                % caso recursivo: op(arg)
    E =.. [Op, A], operacion(Op), !,
    errores_expr(Cond, D, G, A, Ps1),                             % llamada recursiva
    findall(P, problema_agregacion(Cond, D, G, Op, A, P), Ps2),
    append(Ps1, Ps2, Ps).
errores_expr(Cond, D, G, E, Ps) :-                                % caso recursivo: div o resta
    E =.. [F, A, B], combinador(F), !,
    errores_expr(Cond, D, G, A, Ps1),                             % llamada recursiva
    errores_expr(Cond, D, G, B, Ps2),                             % llamada recursiva
    append(Ps1, Ps2, Ps).
errores_expr(_, _, _, E, [problema(operacion_desconocida, T)]) :-
    format(string(T), "No conozco la operacion ~w.", [E]).

combinador(div).
combinador(resta).

problema_agregacion(Cond, D, _, Op, col(C), problema(operacion_invalida, Txt)) :-
    columna(D, _, C),
    tipo_efectivo(Cond, D, C, T, Fuente),
    \+ operacion_valida(T, Op),
    explicar_operacion(C, Op, T, Fuente, Txt).
problema_agregacion(Cond, D, G, suma, col(C), problema(suma_cruza_tiempo, Txt)) :-
    columna(D, _, C),
    tipo_efectivo(Cond, D, C, T, _),
    familia_de(T, semiaditiva),
    cruza_tiempo(Cond, D, G, CT),
    perfil(D, CT, distintos(N)),
    format(string(Txt),
           "suma([~w]) junta ~w fechas de corte de ~w (~w no se suma entre fechas). Agrupar por ~w o usar ultimo.",
           [C, N, CT, T, CT]).
problema_agregacion(_, D, _, conteo_distinto, col(C), problema(identificador_danado, Txt)) :-
    identificador_danado(D, C, N, F),
    format(string(Txt),
           "conteo_distinto([~w]) da ~w y no ~w: los valores estan en notacion cientifica.",
           [C, N, F]).
problema_agregacion(_, _, _, Op, A, problema(operacion_invalida, Txt)) :-
    A \= col(_),
    tipo_expr(A, T),
    \+ operacion_valida(T, Op),
    format(string(Txt), "~w aplicado a un resultado de tipo ~w no tiene sentido.", [Op, T]).

% tipo del resultado de una subexpresion (para agregaciones anidadas)
tipo_expr(div(_, _), porcentaje).
tipo_expr(resta(A, _), T) :- tipo_expr(A, T).
tipo_expr(col(_), medida).
tipo_expr(E, T) :-
    E =.. [Op, A], operacion(Op),
    (   memberchk(Op, [conteo, conteo_distinto]) -> T = cantidad
    ;   memberchk(Op, [promedio, mediana])        -> T = no_aditiva
    ;   tipo_expr(A, T)
    ).

problema_grupo(_, D, G, problema(columna_inexistente, Txt)) :-
    \+ columna(D, _, G),
    format(string(Txt), "Se agrupa por ~w, pero esa columna no existe.", [G]).
problema_grupo(Cond, D, G, problema(operacion_invalida, Txt)) :-
    columna(D, _, G),
    tipo_efectivo(Cond, D, G, T, Fuente),
    \+ operacion_valida(T, agrupar),
    explicar_operacion(G, agrupar, T, Fuente, Txt).
problema_grupo(_, D, G, problema(identificador_danado, Txt)) :-
    identificador_danado(D, G, N, F),
    format(string(Txt),
           "Agrupar por ~w junta entidades distintas: solo hay ~w valores para ~w filas.",
           [G, N, F]).


% explicaciones

explicar_operacion(C, Op, T, Fuente, Txt) :-
    describir_fuente(Fuente, DF),
    camino(T, columna, Nodos),
    atomic_list_concat(Nodos, ' > ', Cadena),
    (   setof(O, operacion_valida(T, O), Os)
    ->  atomic_list_concat(Os, ', ', Permitidas)
    ;   Permitidas = '(ninguna)'
    ),
    format(string(Txt),
           "~w no tiene sentido sobre ~w: ~w, es de tipo ~w (~w). Ese tipo solo permite: ~w.",
           [Op, C, DF, T, Cadena, Permitidas]).

describir_fuente(confirmado, 'el usuario lo confirmo').
describir_fuente(datos(M), Txt) :- format(atom(Txt), 'en los datos ~w', [M]).
describir_fuente(nombre(Ps), Txt) :-
    atomic_list_concat(Ps, ', ', L),
    format(atom(Txt), 'el nombre tiene la palabra ~w', [L]).
describir_fuente(ia, 'segun la propia IA').


% revision


% alerta: una regla se cumple y no hay
% una excepcion aprendida para esa columna
alerta(Cond, D, P, R, G, Txt) :-
    regla(R, Cond, D, P, G, Txt),
    \+ silenciada(D, P, R).

silenciada(D, P, R) :- objeto_de(P, X), excepcion(D, X, R).

% revisar(Cond, D, Alertas)
revisar(Cond, D, Alertas) :-
    findall(P, propuesta(Cond, D, P), Ps),
    revisar_lista(Cond, D, Ps, Alertas).

% revisar_lista: recorre la lista de propuestas
revisar_lista(_, _, [], []).                                  % caso base
revisar_lista(Cond, D, [P|Ps], Alertas) :-                    % caso recursivo
    findall(alerta(P, R, G, T), alerta(Cond, D, P, R, G, T), As0),
    sort(As0, As),
    revisar_lista(Cond, D, Ps, Resto),
    append(As, Resto, Alertas).

% probar: revisa una propuesta nueva del usuario
probar(D, P, Alertas) :-
    findall(alerta(P, R, G, T), alerta(usuario, D, P, R, G, T), As0),
    sort(As0, Alertas).
