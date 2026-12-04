:- encoding(utf8).
% aprendizaje.pl
% Lo que aprende el sistema mientras se usa
% se guarda con persistency y sigue ahi al reiniciar
%
%   palabra_aprendida: palabra nueva y su tipo
%   tipo_confirmado: tipo real de una columna
%   excepcion: falsa alarma, la regla ya no se aplica
%   revision: historial de la revision humana


:- module(aprendizaje,
          [ abrir_conocimiento/1,
            palabra_aprendida/2,
            tipo_confirmado/3,
            excepcion/3,
            revision/4,
            aprender_palabra/2,
            confirmar_tipo/3,
            registrar_revision/5,
            olvidar_todo/0
          ]).

:- use_module(library(persistency)).

:- persistent
       palabra_aprendida(palabra:atom, tipo:atom),
       tipo_confirmado(dataset:atom, columna:atom, tipo:atom),
       excepcion(dataset:atom, columna:atom, regla:atom),
       revision(clave:any, regla:atom, veredicto:atom, fecha:atom).

% abrir_conocimiento(Archivo): carga lo aprendido
% y deja el archivo listo para guardar
abrir_conocimiento(Archivo) :-
    (   db_attached(Actual)
    ->  ( Actual == Archivo -> true ; db_detach, db_attach(Archivo, []) )
    ;   db_attach(Archivo, [])
    ).

aprender_palabra(Palabra0, Tipo) :-
    user:normalizar(Palabra0, Palabra),
    user:tipo_basico(Tipo),
    retractall_palabra_aprendida(Palabra, _),
    assert_palabra_aprendida(Palabra, Tipo).

confirmar_tipo(D, C, Tipo) :-
    user:tipo_basico(Tipo),
    retractall_tipo_confirmado(D, C, _),
    assert_tipo_confirmado(D, C, Tipo).

% registrar_revision(Clave, Regla, Dataset, Columna, Veredicto)
% Veredicto: error_real o falsa_alarma
% una falsa alarma se vuelve excepcion
registrar_revision(Clave, Regla, D, C, Veredicto) :-
    memberchk(Veredicto, [error_real, falsa_alarma]),
    get_time(Ahora),
    format_time(atom(Fecha), '%Y-%m-%d %H:%M', Ahora),
    retractall_revision(Clave, Regla, _, _),
    assert_revision(Clave, Regla, Veredicto, Fecha),
    (   Veredicto == falsa_alarma, \+ excepcion(D, C, Regla)
    ->  assert_excepcion(D, C, Regla)            % se guarda en el archivo
    ;   Veredicto == error_real
    ->  retractall_excepcion(D, C, Regla)
    ;   true
    ).

olvidar_todo :-
    retractall_palabra_aprendida(_, _),
    retractall_tipo_confirmado(_, _, _),
    retractall_excepcion(_, _, _),
    retractall_revision(_, _, _, _).
