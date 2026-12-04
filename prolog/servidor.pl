:- encoding(utf8).
% servidor.pl
% Servidor web de la interfaz, responde en JSON
% la pagina solo manda datos, la logica esta en Prolog

:- ensure_loaded(cargar).
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_files)).
:- use_module(library(http/http_parameters)).

:- dynamic carpeta_web/1.
:- prolog_load_context(directory, Dir),
   atom_concat(Dir, '/../web', Web),
   retractall(carpeta_web(_)),
   assertz(carpeta_web(Web)).

:- http_handler(root(.),                servir_web,       [prefix]).
:- http_handler(root(api/datasets),     api_datasets,     []).
:- http_handler(root(api/columnas),     api_columnas,     []).
:- http_handler(root(api/tipos),        api_tipos,        []).
:- http_handler(root(api/revisar),      api_revisar,      []).
:- http_handler(root(api/probar),       api_probar,       [method(post)]).
:- http_handler(root(api/revision),     api_revision,     [method(post)]).
:- http_handler(root(api/palabra),      api_palabra,      [method(post)]).
:- http_handler(root(api/confirmar),    api_confirmar,    [method(post)]).
:- http_handler(root(api/olvidar),      api_olvidar,      [method(post)]).
:- http_handler(root(api/conocimiento), api_conocimiento, []).
:- http_handler(root(api/resultados),   api_resultados,   []).

iniciar :- iniciar(8080).
iniciar(Puerto) :-
    http_server(http_dispatch, [port(Puerto)]),
    format("~nInterfaz lista: http://localhost:~w~n~n", [Puerto]).

:- initialization(iniciar).

% esperar deja el servidor corriendo sin consola
esperar :- thread_get_message(_).

servir_web(Request) :-
    carpeta_web(Web),
    http_reply_from_files(Web, [indexes(['index.html'])], Request).

% respuestas de la api
api_datasets(_) :-
    findall(_{id: D, titulo: T, institucion: I, filas: F, columnas: NC},
            ( dataset(D, T, I), filas(D, F),
              aggregate_all(count, columna(D, _, _), NC) ),
            Ds),
    reply_json_dict(_{datasets: Ds}).

api_columnas(Request) :-
    http_parameters(Request, [dataset(D, [atom])]),
    findall(_{columna: C, evidencia: E, fuente: F},
            ( columna(D, _, C),
              (   tipo_evidencia(D, C, E, F0)
              ->  describir_fuente(F0, F)
              ;   E = '-', F = 'sin evidencia'
              ) ),
            Cs),
    reply_json_dict(_{columnas: Cs}).

api_tipos(_) :-
    findall(T, tipo_basico(T), Ts),
    findall(O, operacion(O), Os),
    reply_json_dict(_{tipos: Ts, operaciones: Os}).

api_revisar(Request) :-
    http_parameters(Request, [cond(Cond, [atom]), dataset(D, [atom])]),
    aggregate_all(count, propuesta(Cond, D, _), NP),
    revisar(Cond, D, Alertas),
    maplist(alerta_json(Cond, D), Alertas, Js),
    reply_json_dict(_{propuestas: NP, alertas: Js}).

api_probar(Request) :-
    http_read_json_dict(Request, J),
    texto_atomo(J, dataset, D),
    get_dict(clase, J, Clase),
    propuesta_usuario(Clase, J, P),
    probar(D, P, Alertas),
    (   P = metrica(_, Txt), leer_metrica(Txt, E, G)
    ->  format(string(Leida), "~q  por  ~q", [E, G])
    ;   P = metrica(_, _)
    ->  Leida = "(no se pudo leer)"
    ;   Leida = ""
    ),
    maplist(alerta_json(usuario, D), Alertas, Js),
    reply_json_dict(_{alertas: Js, leida: Leida}).

propuesta_usuario("operacion", J, op(C, O)) :-
    texto_atomo(J, columna, C), texto_atomo(J, operacion, O).
propuesta_usuario("tipo", J, tipo(C, T)) :-
    texto_atomo(J, columna, C), texto_atomo(J, tipo, T).
propuesta_usuario("metrica", J, metrica(u1, T)) :-
    texto_atomo(J, texto, T).

api_revision(Request) :-
    http_read_json_dict(Request, J),
    texto_atomo(J, cond, Cond), texto_atomo(J, dataset, D),
    texto_atomo(J, regla, R), texto_atomo(J, veredicto, V),
    get_dict(propuesta, J, PS), term_string(P, PS),
    objeto_de(P, X),
    registrar_revision(rev(Cond, D, P), R, D, X, V),
    reply_json_dict(_{ok: true}).

api_palabra(Request) :-
    http_read_json_dict(Request, J),
    texto_atomo(J, palabra, W), texto_atomo(J, tipo, T),
    (   aprender_palabra(W, T)
    ->  reply_json_dict(_{ok: true})
    ;   reply_json_dict(_{ok: false, error: "tipo no valido"})
    ).

api_confirmar(Request) :-
    http_read_json_dict(Request, J),
    texto_atomo(J, dataset, D), texto_atomo(J, columna, C), texto_atomo(J, tipo, T),
    (   confirmar_tipo(D, C, T)
    ->  reply_json_dict(_{ok: true})
    ;   reply_json_dict(_{ok: false, error: "tipo no valido"})
    ).

api_olvidar(_) :-
    olvidar_todo,
    reply_json_dict(_{ok: true}).

api_conocimiento(_) :-
    findall(_{palabra: W, tipo: T}, palabra_aprendida(W, T), Ps),
    findall(_{dataset: D, columna: C, tipo: T}, tipo_confirmado(D, C, T), Ts),
    findall(_{dataset: D, objeto: X, regla: R}, excepcion(D, X, R), Es),
    findall(_{propuesta: S, regla: R, veredicto: V, fecha: F},
            ( revision(K, R, V, F), format(string(S), "~q", [K]) ),
            Rs),
    reply_json_dict(_{palabras: Ps, tipos: Ts, excepciones: Es, revisiones: Rs}).

api_resultados(_) :-
    findall(_{condicion: N, metodo: M, tp: TP, fp: FP, fn: FN, tn: TN,
              precision: P, recall: R, f1: F},
            ( member(Conds-N, [[casos]-casos, [guiado]-guiado, [simple]-simple,
                               [preguntas]-preguntas,
                               [guiado, simple, preguntas]-'IA total']),
              metodo(M),
              matriz(M, Conds, Mx), Mx = m(TP, FP, FN, TN),
              indices(Mx, P0, R0, F0),
              maplist(dos_decimales, [P0, R0, F0], [P, R, F]) ),
            Filas),
    reply_json_dict(_{filas: Filas}).

% alertas en json
alerta_json(Cond, D, alerta(P, R, G, T),
            _{cond: Cond, dataset: D, propuesta: PS, legible: L,
              regla: R, gravedad: G, explicacion: T, revisada: Rev}) :-
    format(string(PS), "~q", [P]),
    legible(P, L),
    (   revision(rev(Cond, D, P), R, V, _) -> Rev = V ; Rev = "" ).

legible(tipo(C, T), L)    :- format(string(L), "[~w] es de tipo ~w", [C, T]).
legible(op(C, O), L)      :- format(string(L), "~w([~w])", [O, C]).
legible(metrica(_, T), L) :- format(string(L), "~w", [T]).

texto_atomo(J, Clave, A) :-
    get_dict(Clave, J, V),
    atom_string(A, V).
