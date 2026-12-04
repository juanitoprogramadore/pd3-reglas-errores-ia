% perfilar.pl
% Lee los CSV procesados y genera perfiles.pl
% con lo que se ve en cada columna, sin IA
% hechos: filas, columna y perfil

:- use_module(library(csv)).
:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(pairs)).

:- ensure_loaded('../prolog/datasets').

:- initialization(main, main).

main :-
    Salida = 'datos/hechos/perfiles.pl',
    setup_call_cleanup(
        open(Salida, write, S, [encoding(utf8)]),
        ( format(S, '% generado por perfilar.pl, no editar a mano~n~n', []),
          format(S, ':- encoding(utf8).~n', []),
          format(S, ':- discontiguous columna/3, perfil/3.~n~n', []),
          forall(fuente(D, _, _, _), perfilar(S, D)) ),
        close(S)),
    format('Perfiles escritos en ~w~n', [Salida]).

perfilar(S, D) :-
    fuente(D, Archivo, NombreSep, Saltar),
    codigo_separador(NombreSep, Sep),
    csv_read_file(Archivo, Filas0,
                  [ separator(Sep), convert(false), strip(true),
                    match_arity(false), encoding(utf8) ]),
    length(Prefijo, Saltar),
    append(Prefijo, [Encabezado|Filas], Filas0),
    Encabezado =.. [_|Nombres],
    length(Filas, NF),
    format(S, 'filas(~q, ~d).~n', [D, NF]),
    forall(nth1(I, Nombres, Nombre),
           ( format(S, 'columna(~q, ~d, ~q).~n', [D, I, Nombre]),
             valores_columna(I, Filas, Valores),
             perfil_columna(Valores, Props),
             forall(member(P, Props),
                    format(S, 'perfil(~q, ~q, ~q).~n', [D, Nombre, P])) )),
    nl(S),
    length(Nombres, NC),
    format('  ~w: ~d filas, ~d columnas~n', [D, NF, NC]).

valores_columna(I, Filas, Valores) :-
    findall(V, ( member(F, Filas), arg(I, F, V0), atom_string(V0, V) ), Valores).

% perfil de una columna
perfil_columna(Valores, Props) :-
    maplist(clase_valor, Valores, Clases),
    exclude(==(vacio), Clases, Llenas),
    length(Clases, Total), length(Llenas, NLlenas),
    Vacios is Total - NLlenas,
    sort(Valores, Distintos), length(Distintos, ND),
    clase_mayoritaria(Llenas, Mayor),
    findall(P, propiedad_extra(Valores, Clases, P), Extra),
    append([clase(Mayor), distintos(ND), vacios(Vacios)], Extra, Props).

clase_mayoritaria([], vacio) :- !.
clase_mayoritaria(Clases, Mayor) :-
    msort(Clases, Ordenadas),
    clumped_pairs(Ordenadas, Pares),          % pares clase, cuantas
    transpose_pairs(Pares, PorCuenta),        % pares cuantas, clase
    max_member(_-Mayor, PorCuenta).

clumped_pairs(Lista, Pares) :-
    clumped(Lista, Pares).

% rango(Min, Max): solo si todos los valores son enteros
propiedad_extra(Valores, Clases, rango(Min, Max)) :-
    exclude(==(vacio), Clases, Llenas),
    Llenas \== [],
    forall(member(C, Llenas), memberchk(C, [entero, entero_ceros])),
    findall(N, ( member(V, Valores), clase_valor(V, C),
                 memberchk(C, [entero, entero_ceros]), number_string(N, V) ), Ns),
    min_list(Ns, Min), max_list(Ns, Max).
propiedad_extra(_, Clases, ceros_izquierda) :-
    memberchk(entero_ceros, Clases).

% clase de un valor, con una DCG
clase_valor(V, Clase) :-
    normalize_space(codes(Cs), V),
    (   phrase(valor(C0), Cs) -> Clase = C0
    ;   Clase = texto
    ).

valor(vacio)        --> [].
valor(vacio)        --> "N/A".
valor(vacio)        --> "-".
valor(fecha)        --> digitos(A), "/", digitos(B), "/", digitos(C),
                        { length(A, LA), LA =< 2, length(B, LB), LB =< 2,
                          length(C, 4) }.
valor(fecha)        --> digitos(A), "-", digitos(B), "-", digitos(C),
                        { length(A, 4), length(B, 2), length(C, 2) }.
valor(porcentaje)   --> numero, opt_espacio, "%".
valor(moneda)       --> "$", opt_espacio, numero.
valor(entero_ceros) --> "0", digito(_), digitos(_).
valor(entero)       --> digito(_), digitos(_).
valor(cientifico)   --> numero, ( "E" ; "e" ), ( "+" ; "-" ; [] ), digito(_), digitos(_).
valor(decimal)      --> numero.

numero --> ( "-" ; [] ), digito(_), digitos(_), resto_numero.
resto_numero --> [].
resto_numero --> separador, digito(_), digitos(_), resto_numero.
separador --> "." ; ",".

digitos([D|Ds]) --> digito(D), digitos(Ds).
digitos([])     --> [].
digito(D) --> [D], { code_type(D, digit) }.

opt_espacio --> " ", !.
opt_espacio --> [].
