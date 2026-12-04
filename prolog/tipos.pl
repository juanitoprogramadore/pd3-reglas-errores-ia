:- encoding(utf8).
% tipos.pl
% Base de conocimiento: tipos de columna, jerarquia
% y operaciones validas para cada tipo
%
% Medidas segun aditividad (Kimball):
%   aditiva: se suma por cualquier dimension (ventas, pagos)
%   semiaditiva: no se suma en el tiempo (saldos)
%   no_aditiva: no se suma nunca (precios, porcentajes)


% hechos repartidos en el archivo
:- discontiguous subtipo/2, permite/2, palabra_tipo/2.


% jerarquia de tipos: subtipo(Hijo, Padre)

subtipo(medida,      columna).
subtipo(dimension,   columna).

subtipo(aditiva,     medida).
subtipo(semiaditiva, medida).
subtipo(no_aditiva,  medida).
subtipo(categorica,  dimension).
subtipo(clave,       dimension).
subtipo(temporal,    dimension).

subtipo(monto,         aditiva).      % flujo de dinero del periodo
subtipo(cantidad,      aditiva).      % cosas que pasaron en el periodo
subtipo(saldo,         semiaditiva).  % dinero a una fecha de corte
subtipo(existencia,    semiaditiva).  % cosas vigentes a una fecha de corte
subtipo(precio,        no_aditiva).
subtipo(porcentaje,    no_aditiva).
subtipo(tasa,          no_aditiva).
subtipo(indice,        no_aditiva).
subtipo(categoria,     categorica).
subtipo(texto,         categorica).
subtipo(codigo,        clave).
subtipo(identificador, clave).
subtipo(fecha,         temporal).
subtipo(anio,          temporal).
subtipo(mes,           temporal).

% familias: segundo nivel de la jerarquia
familia(aditiva).
familia(semiaditiva).
familia(no_aditiva).
familia(categorica).
familia(clave).
familia(temporal).

% tipos basicos (hojas), los que usa la IA
tipo_basico(T) :- subtipo(T, F), familia(F).

% es_un(T, A): T es A o desciende de A
es_un(T, T).                                   % caso base
es_un(T, A) :- subtipo(T, P), es_un(P, A).     % caso recursivo

% camino(T, A, Nodos): como es_un pero guarda el recorrido
% se usa para explicar las alertas
camino(T, T, [T]).
camino(T, A, [T|Resto]) :- subtipo(T, P), camino(P, A, Resto).

% familia_de(T, F): sube hasta la primera familia
% corte verde: una familia no esta dentro de otra,
% asi que el corte solo evita buscar de mas
familia_de(T, T) :- familia(T), !.
familia_de(T, F) :- subtipo(T, P), familia_de(P, F).


% operaciones y permisos

operacion(suma).
operacion(promedio).
operacion(mediana).
operacion(minimo).
operacion(maximo).
operacion(conteo).
operacion(conteo_distinto).
operacion(agrupar).
operacion(ultimo).

% permite(Nodo, Op): vale para el nodo y sus descendientes
permite(columna,     conteo).
permite(columna,     conteo_distinto).
permite(medida,      promedio).
permite(medida,      mediana).
permite(medida,      minimo).
permite(medida,      maximo).
permite(medida,      ultimo).
permite(aditiva,     suma).
permite(semiaditiva, suma).       % pero sin cruzar fechas
permite(dimension,   agrupar).
permite(temporal,    minimo).
permite(temporal,    maximo).
permite(temporal,    ultimo).

% operacion_valida(Tipo, Op) sirve en las dos direcciones:
%   operacion_valida(precio, O)  que se puede hacer con un precio
%   operacion_valida(T, suma)    que tipos se pueden sumar
operacion_valida(T, Op) :- es_un(T, A), permite(A, Op).


% tiempo: dia, mes, trimestre, anio

nivel_de(fecha, dia).
nivel_de(mes,   mes).
nivel_de(anio,  anio).

nivel_superior(dia,       mes).
nivel_superior(mes,       trimestre).
nivel_superior(trimestre, anio).

% mas_fino(A, B): el nivel A esta debajo de B
mas_fino(A, B) :- nivel_superior(A, B).                    % caso base
mas_fino(A, B) :- nivel_superior(A, X), mas_fino(X, B).    % caso recursivo


% palabras que dan pistas del tipo, sin tildes
% se buscan en el nombre de la columna y en el tipo de la IA
% el usuario puede ensenar mas en aprendizaje.pl

palabra_tipo(precio,        precio).
palabra_tipo(precios,       precio).
palabra_tipo(tasa,          tasa).
palabra_tipo(morosidad,     porcentaje).
palabra_tipo(porcentaje,    porcentaje).
palabra_tipo('%',           porcentaje).
palabra_tipo(indice,        indice).
palabra_tipo(saldo,         saldo).
palabra_tipo(saldos,        saldo).
palabra_tipo(cartera,       saldo).
palabra_tipo(deuda,         saldo).
palabra_tipo(depositos,     saldo).
palabra_tipo(clientes,      existencia).
palabra_tipo(socios,        existencia).
palabra_tipo(afiliados,     existencia).
palabra_tipo(poblacion,     existencia).
palabra_tipo(ventas,        monto).
palabra_tipo(compras,       monto).
palabra_tipo(exportaciones, monto).
palabra_tipo(importaciones, monto).
palabra_tipo(recaudacion,   monto).
palabra_tipo(costo,         monto).
palabra_tipo(pagos,         monto).
palabra_tipo(monto,         monto).
palabra_tipo(conteo,        cantidad).
palabra_tipo(ruc,           identificador).
palabra_tipo(cedula,        identificador).
palabra_tipo(id,            identificador).
palabra_tipo(codigo,        codigo).
palabra_tipo(anio,          anio).
palabra_tipo(ano,           anio).
palabra_tipo(mes,           mes).
palabra_tipo(fecha,         fecha).
palabra_tipo(provincia,     categoria).
palabra_tipo(canton,        categoria).
palabra_tipo(parroquia,     categoria).
palabra_tipo(sector,        categoria).
palabra_tipo(producto,      categoria).
palabra_tipo(tipo,          categoria).
palabra_tipo(nombre,        texto).
palabra_tipo(razon,         texto).
