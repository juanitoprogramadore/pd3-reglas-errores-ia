:- encoding(utf8).
% cargar.pl
% Carga todo el sistema

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(pairs)).
:- use_module(library(aggregate)).

:- dynamic ia_columna/5, ia_agregacion/4, ia_metrica/5, ia_filtro/4.
:- dynamic etiqueta_error/4.

:- ensure_loaded(tipos).
:- ensure_loaded(datasets).
:- ensure_loaded(expresiones).
:- use_module(aprendizaje).
:- ensure_loaded(reglas).
:- ensure_loaded(linea_base).
:- ensure_loaded('../datos/hechos/perfiles').
:- ensure_loaded('../datos/hechos/propuestas_ia').
:- ensure_loaded('../datos/hechos/preguntas').
:- ensure_loaded('../pruebas/casos').
:- ensure_loaded('../pruebas/etiquetas').
:- ensure_loaded(evaluacion).

% las rutas son desde la carpeta del proyecto
:- prolog_load_context(directory, Dir),
   file_directory_name(Dir, Raiz),
   working_directory(_, Raiz).

% abre lo aprendido al iniciar
:- initialization(abrir_conocimiento('conocimiento/aprendido.db')).
