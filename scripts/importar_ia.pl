:- encoding(utf8).
% importar_ia.pl
% Pasa las respuestas JSON de la IA a hechos Prolog
% y los escribe en propuestas_ia.pl
% hechos: ia_columna, ia_agregacion, ia_metrica, ia_filtro

:- if(exists_source(library(json))).
:- use_module(library(json)).
:- else.
:- use_module(library(http/json)).
:- endif.
:- ensure_loaded('../prolog/datasets').
:- ensure_loaded('../datos/hechos/preguntas').

:- initialization(main, main).

condicion(guiado,    'ia/respuestas/guiado',    g).
condicion(simple,    'ia/respuestas/simple',    s).
condicion(preguntas, 'ia/respuestas/preguntas', p).

main :-
    Salida = 'datos/hechos/propuestas_ia.pl',
    setup_call_cleanup(
        open(Salida, write, S, [encoding(utf8)]),
        ( format(S, '% generado por importar_ia.pl, no editar a mano~n', []),
          format(S, '~n:- encoding(utf8).~n', []),
          format(S, ':- discontiguous ia_columna/5, ia_agregacion/4, ia_metrica/5, ia_filtro/4.~n~n', []),
          forall(( condicion(Cond, Dir, Pref), dataset(D, _, _) ),
                 importar(S, Cond, Dir, Pref, D)) ),
        close(S)),
    format('Propuestas escritas en ~w~n', [Salida]).

importar(S, Cond, Dir, Pref, D) :-
    atomic_list_concat([Dir, '/', D, '.json'], Archivo),
    (   exists_file(Archivo)
    ->  setup_call_cleanup(open(Archivo, read, In, [encoding(utf8)]),
                           json_read_dict(In, J),
                           close(In)),
        format(S, '% ~w ~w~n', [Cond, D]),
        escribir_columnas(S, Cond, D, J),
        escribir_metricas(S, Cond, Pref, D, J),
        escribir_respuestas(S, Cond, Pref, D, J),
        nl(S)
    ;   format('  (no hay ~w)~n', [Archivo])
    ).

escribir_columnas(S, Cond, D, J) :-
    (   get_dict(columnas, J, Cols)
    ->  forall(member(Col, Cols),
               ( texto(Col, columna, C), texto(Col, rol, Rol), texto(Col, tipo, T),
                 format(S, '~q.~n', [ia_columna(Cond, D, C, Rol, T)]),
                 get_dict(agregaciones, Col, Ags),
                 forall(member(A, Ags),
                        ( atom_string(O, A),
                          format(S, '~q.~n', [ia_agregacion(Cond, D, C, O)]) )) ))
    ;   true
    ).

escribir_metricas(S, Cond, Pref, D, J) :-
    (   get_dict(metricas, J, Ms)
    ->  forall(nth1(I, Ms, M),
               ( format(atom(Id), '~w~w', [Pref, I]),
                 texto(M, nombre, N), texto(M, expresion, E),
                 format(S, '~q.~n', [ia_metrica(Cond, D, Id, N, E)]) ))
    ;   true
    ).

escribir_respuestas(S, Cond, Pref, D, J) :-
    (   get_dict(respuestas, J, Rs)
    ->  forall(member(R, Rs),
               ( get_dict(pregunta, R, Num),
                 format(atom(Id), '~w~w', [Pref, Num]),
                 pregunta(D, Num, Texto),
                 texto(R, expresion, E),
                 format(S, '~q.~n', [ia_metrica(Cond, D, Id, Texto, E)]),
                 (   get_dict(filtro, R, F0), F0 \== ""
                 ->  atom_string(F, F0),
                     format(S, '~q.~n', [ia_filtro(Cond, D, Id, F)])
                 ;   true
                 ) ))
    ;   true
    ).

texto(Dict, Clave, Atomo) :-
    get_dict(Clave, Dict, V),
    atom_string(Atomo, V).
