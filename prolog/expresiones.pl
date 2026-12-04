:- encoding(utf8).
% expresiones.pl
% 1. DCG para leer las metricas que escribe la IA
%    y pasarlas a un termino Prolog, por ejemplo
%    div(suma(col(A)), suma(col(B))) con su grupo
% 2. utilidades de texto: minusculas, sin tildes
%    y partir en palabras


% leer_metrica(Texto, Expr, Grupo)
% Grupo: columnas que van despues de por
leer_metrica(Texto, Expr, Grupo) :-
    text_to_string(Texto, S),
    string_codes(S, Cs),
    once(phrase(metrica(Expr, Grupo), Cs)).

metrica(E, G) --> blancos, expr(E), blancos, agrupacion(G), blancos.

agrupacion(G)  --> "por", blanco, blancos, lista_columnas(G).
agrupacion([]) --> [].

lista_columnas([C|Cs]) --> nombre_columna(C), blancos, resto_columnas(Cs).
resto_columnas(Cs) --> ",", blancos, lista_columnas(Cs).
resto_columnas([]) --> [].

% expr: una columna o una operacion con argumentos (recursivo)
expr(col(C)) --> nombre_columna(C).
expr(E) --> nombre(Op), blancos, "(", blancos, argumentos(Args), blancos, ")",
            { E =.. [Op|Args] }.

argumentos([A|As]) --> expr(A), blancos, resto_argumentos(As).
resto_argumentos(As) --> ",", blancos, argumentos(As).
resto_argumentos([]) --> [].

nombre_columna(C) --> "[", hasta_corchete(Cs), "]",
                     { atom_codes(C0, Cs), normalize_space(atom(C), C0) }.

hasta_corchete([C|Cs]) --> [C], { C \== 0'] }, hasta_corchete(Cs).
hasta_corchete([])     --> [].

nombre(Op) --> letra(L), letras(Ls), { atom_codes(Op, [L|Ls]) }.
letras([L|Ls]) --> letra(L), letras(Ls).
letras([])     --> [].
letra(L) --> [L], { code_type(L, csym) }.

blanco  --> [C], { code_type(C, space) }.
blancos --> blanco, blancos.
blancos --> [].


% texto


% normalizar(Texto, Atomo): minusculas y sin tildes
normalizar(Texto, Atomo) :-
    text_to_string(Texto, S0),
    string_lower(S0, S1),
    string_chars(S1, Cs0),
    maplist(sin_tilde, Cs0, Cs),
    atom_chars(Atomo, Cs).

sin_tilde(C0, C) :- ( tilde(C0, C1) -> C = C1 ; C = C0 ).

tilde('á', a). tilde('é', e). tilde('í', i). tilde('ó', o).
tilde('ú', u). tilde('ü', u). tilde('ñ', n).

% palabras(Texto, Palabras): parte el texto en palabras
% el signo de porcentaje cuenta como palabra
palabras(Texto, Palabras) :-
    normalizar(Texto, A),
    split_string(A, " _-<>=/.,()%", " _-<>=/.,()%", Trozos),
    exclude(==(""), Trozos, Trozos1),
    maplist(atom_string, Ps, Trozos1),
    (   sub_atom(A, _, _, _, '%')
    ->  Palabras = ['%'|Ps]
    ;   Palabras = Ps
    ).
