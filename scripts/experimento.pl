:- encoding(utf8).
% experimento.pl
% Reproduce los resultados del articulo:
% 1. evalua sin conocimiento aprendido
% 2. aplica la revision humana y ensena palabras nuevas
% 3. evalua otra vez con lo aprendido
% la salida queda en resultados.txt

:- ensure_loaded('../prolog/cargar').
:- initialization(main, main).

% palabras que ensenamos al revisar los avisos
palabra_nueva(presentacion,  categoria).
palabra_nueva(operaciones,   existencia).
palabra_nueva(beneficiarios, existencia).
palabra_nueva(entidad,       texto).
palabra_nueva(segmento,      categoria).

main :-
    borrar('conocimiento/vacio.db'),
    borrar('conocimiento/experimento.db'),
    abrir_conocimiento('conocimiento/vacio.db'),
    with_output_to(string(A), fase('1. Sin conocimiento aprendido')),
    abrir_conocimiento('conocimiento/experimento.db'),
    with_output_to(string(B), revision_humana),
    with_output_to(string(C), fase('2. Con lo aprendido en la revision')),
    atomics_to_string([A, B, C], Todo),
    write(Todo),
    setup_call_cleanup(open('resultados/resultados.txt', write, S, [encoding(utf8)]),
                       write(S, Todo),
                       close(S)),
    abrir_conocimiento('conocimiento/aprendido.db').

borrar(F) :- ( exists_file(F) -> delete_file(F) ; true ).

fase(Titulo) :-
    format("=================== ~w ===================~n", [Titulo]),
    informe,
    forall(member(Cond, [guiado, simple, preguntas]),
           ( aggregate_all(count, ( evaluada_o_tipo(Cond, D, P),
                                    alerta(Cond, D, P, _, aviso, _) ), N),
             format("Avisos (tipo desconocido) en ~w: ~w~n", [Cond, N]) )),
    nl,
    format("Alertas sobre las propuestas de la IA:~n"),
    forall(member(Cond, [guiado, simple, preguntas]), listar_alertas(Cond)),
    nl.

evaluada_o_tipo(Cond, D, P) :- propuesta(Cond, D, P).

revision_humana :-
    format("=================== Revision humana ===================~n"),
    forall(( member(Cond, [guiado, simple, preguntas]),
             evaluada(Cond, D, P),
             alerta(Cond, D, P, R, error, _) ),
           ( ( es_error(Cond, D, P) -> V = error_real ; V = falsa_alarma ),
             objeto_de(P, X),
             registrar_revision(rev(Cond, D, P), R, D, X, V),
             format("~w: ~w ~w ~q (~w)~n", [V, Cond, D, P, R]) )),
    forall(palabra_nueva(W, T),
           ( aprender_palabra(W, T),
             format("palabra aprendida: ~w -> ~w~n", [W, T]) )),
    nl.
