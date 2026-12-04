:- encoding(utf8).
% pruebas.pl
% Pruebas unitarias con plunit

:- ensure_loaded('../prolog/cargar').
:- use_module(library(plunit)).

% auxiliares para probar propuestas del usuario
alerta_usuario(D, P, R) :- probar(D, P, As), memberchk(alerta(P, R, error, _), As).
sin_errores(D, P) :- probar(D, P, As), \+ memberchk(alerta(_, _, error, _), As).

:- begin_tests(base_de_conocimiento).

test(precio_es_no_aditivo) :-
    es_un(precio, no_aditiva).
test(saldo_no_es_aditivo, [fail]) :-
    es_un(saldo, aditiva).
test(familia_de_monto, [true(F == aditiva)]) :-
    familia_de(monto, F).
test(operaciones_de_precio, [true(Os == [conteo, conteo_distinto, maximo, mediana,
                                         minimo, promedio, ultimo])]) :-
    setof(O, operacion_valida(precio, O), Os).
% la misma relacion al reves: tipos que se pueden sumar
test(tipos_que_se_suman, [true(Ts == [cantidad, existencia, monto, saldo])]) :-
    setof(T, ( operacion_valida(T, suma), tipo_basico(T) ), Ts).
test(mes_mas_fino_que_anio) :-
    mas_fino(mes, anio).
test(camino_de_porcentaje, [true(C == [porcentaje, no_aditiva, medida, columna])]) :-
    camino(porcentaje, columna, C).

:- end_tests(base_de_conocimiento).

:- begin_tests(gramatica).

test(metrica_simple, [true(E-G == suma(col('TOTAL_VENTAS'))-['PROVINCIA'])]) :-
    leer_metrica('suma([TOTAL_VENTAS]) por [PROVINCIA]', E, G).
test(metrica_anidada, [true(E == div(suma(col('Cartera vencida')), suma(col('Cartera total'))))]) :-
    leer_metrica('div(suma([Cartera vencida]), suma([Cartera total]))', E, []).
test(columna_con_por, [true(E == ultimo(col('Cartera por vencer')))]) :-
    leer_metrica('ultimo([Cartera por vencer])', E, []).
test(texto_mal_escrito, [fail]) :-
    leer_metrica('suma(TOTAL_VENTAS', _, _).
test(palabras_de_columna, [true(Ws == ['%', cobertura, depositos, cubiertos])]) :-
    palabras('% Cobertura depósitos cubiertos', Ws).

:- end_tests(gramatica).

:- begin_tests(reglas).

% ejemplos del enunciado
test(sumar_precio_unitario) :-
    alerta_usuario(precios_molinos, op('PAAC_PRECIO_USD', suma), operacion_invalida).
test(promediar_precio) :-
    sin_errores(precios_molinos, op('PAAC_PRECIO_USD', promedio)).
test(sumar_saldos_entre_meses) :-
    alerta_usuario(cartera_conafips, metrica(t1, 'suma([Total de la deuda])'), suma_cruza_tiempo).
test(saldo_de_cada_mes) :-
    sin_errores(cartera_conafips, metrica(t2, 'suma([Total de la deuda]) por [Fecha corte]')).
% un solo corte: los saldos si se suman
test(saldos_de_un_solo_corte) :-
    sin_errores(cartera_banecuador, op('Cartera total', suma)).
test(columna_inexistente) :-
    alerta_usuario(ventas_sri, metrica(t3, 'suma([VENTAS_TOTALES])'), columna_inexistente).
test(ruc_en_notacion_cientifica) :-
    alerta_usuario(depositos_entidades, op('RUC', conteo_distinto), identificador_danado).
test(tipo_equivocado) :-
    alerta_usuario(precios_molinos, tipo('PAAC_PRECIO_USD', monto), tipo_contradice_evidencia).
test(expresion_ilegible) :-
    alerta_usuario(ventas_sri, metrica(t4, 'suma(TOTAL_VENTAS'), expresion_ilegible).

:- end_tests(reglas).

:- begin_tests(aprendizaje, [ setup(abrir_conocimiento('resultados/prueba.db')),
                              cleanup(( olvidar_todo,
                                        abrir_conocimiento('conocimiento/aprendido.db') )) ]).

test(confirmar_tipo_cambia_la_respuesta) :-
    olvidar_todo,
    sin_errores(seguro_depositos, op('Segmento', promedio)),    % no sabe que es Segmento
    confirmar_tipo(seguro_depositos, 'Segmento', codigo),         % lo aprende
    alerta_usuario(seguro_depositos, op('Segmento', promedio), operacion_invalida).
test(falsa_alarma_se_vuelve_excepcion) :-
    olvidar_todo,
    P = tipo('Costo Contingente', saldo),
    alerta_usuario(seguro_depositos, P, tipo_contradice_evidencia),
    registrar_revision(prueba, tipo_contradice_evidencia, seguro_depositos,
                       'Costo Contingente', falsa_alarma),
    \+ alerta_usuario(seguro_depositos, P, tipo_contradice_evidencia).
test(se_guarda_en_el_archivo) :-
    olvidar_todo,
    aprender_palabra(beneficiarios, existencia),
    abrir_conocimiento('conocimiento/aprendido.db'),             % simula reiniciar
    abrir_conocimiento('resultados/prueba.db'),
    palabra_aprendida(beneficiarios, existencia).

:- end_tests(aprendizaje).
