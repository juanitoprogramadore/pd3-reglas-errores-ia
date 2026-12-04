# PD3 · Reglas que detectan errores de la IA al describir columnas

Proyecto final de Programación Declarativa (ICC505, paralelo A) – Universidad del Azuay, 2026.

Integrantes: Sebastián Prado, Diego Román, Juan Reyes.

- Video: https://youtu.be/J-wEbSYM7FE
- Repositorio: https://github.com/juanitoprogramadore/pd3-reglas-errores-ia

En el proyecto KORI una IA describe cada columna de un dataset (qué es y cómo se resume) para que después otra IA pueda responder preguntas sin ver las filas. Nuestro sistema revisa esas descripciones con reglas en Prolog. Detecta, por ejemplo, cuando la IA propone **sumar precios**, **sumar saldos de meses distintos**, **promediar un año** o **contar entidades con un RUC dañado**, y explica por qué es un error. Lo que el usuario revisa (falsas alarmas, tipos confirmados, palabras nuevas) se guarda y se sigue usando después de reiniciar.

## Versiones usadas

| Programa | Versión | Para qué |
|---|---|---|
| SWI-Prolog | 11.0.1 (64 bits, Windows 11) | todo el sistema: reglas, servidor web, scripts y pruebas |
| Navegador | cualquiera reciente (probado en Chromium) | interfaz (HTML + JavaScript, sin librerías) |
| Tectonic | 0.17.0 | compilar el artículo (también se puede subir `articulo/` a Overleaf) |

No hace falta Python ni otras dependencias. Las librerías que se usan (`csv`, `json`, `http`, `persistency`, `plunit`) vienen con SWI-Prolog. Debería funcionar también con SWI-Prolog 9.x.

## Estructura

```
prolog/          sistema en Prolog
  tipos.pl         base de conocimiento: jerarquía de tipos, operaciones válidas, palabras clave
  datasets.pl      datasets usados y sus archivos
  expresiones.pl   gramática DCG para leer las métricas de la IA
  reglas.pl        reglas que detectan errores y explican la alerta
  aprendizaje.pl   lo aprendido (library(persistency))
  linea_base.pl    regla simple sin IA para comparar
  evaluacion.pl    precisión, recall y F1
  servidor.pl      servidor HTTP/JSON de la interfaz
  cargar.pl        carga todo
web/             interfaz (solo envía datos y muestra respuestas)
datos/
  originales/      CSV tal como se descargaron
  procesados/      los mismos CSV en UTF-8 (ver datos/fuentes.md)
  hechos/          hechos generados: perfiles.pl, propuestas_ia.pl, preguntas.pl
ia/              prompts, datos que vio la IA y sus respuestas sin editar
conocimiento/    experimento.db = lo aprendido en el experimento del artículo
pruebas/         casos de prueba con respuesta conocida, revisión manual y pruebas unitarias
scripts/         perfilar.pl, importar_ia.pl, experimento.pl
resultados/      resultados.txt (salida de scripts/experimento.pl)
articulo/        fuente LaTeX del artículo y figuras
```

## Instalación

1. Instalar SWI-Prolog desde https://www.swi-prolog.org/download/stable (en Windows también sirve `winget install SWI-Prolog.SWI-Prolog`).
2. Descomprimir el proyecto y abrir una terminal en la carpeta `pd3-reglas-errores-ia`.

Si `swipl` no está en el PATH, usar la ruta completa, por ejemplo `"C:\Program Files\swipl\bin\swipl.exe"`.

## Ejecutar la interfaz

```
swipl prolog/servidor.pl
```

Abrir http://localhost:8080 . En Windows también se puede hacer doble clic en `iniciar.bat`. La consola de Prolog queda abierta para hacer consultas mientras la página está funcionando.

## Consultas en consola

```
swipl prolog/cargar.pl
?- revisar(preguntas, precios_molinos, A).
?- operacion_valida(precio, O).                % qué se puede hacer con un precio
?- operacion_valida(T, suma), tipo_basico(T).  % qué tipos se pueden sumar
?- es_un(precio, X).                           % recorrido de la jerarquía
?- leer_metrica('div(suma([Cartera vencida]), suma([Cartera total])) por [Provincia]', E, G).
?- probar(cartera_conafips, metrica(m1, 'suma([Total de la deuda])'), A).
?- informe.                                    % tabla de resultados
```

## Obtener los resultados del artículo

Desde la carpeta del proyecto, en este orden:

1. `swipl scripts/perfilar.pl` (opcional): vuelve a calcular `datos/hechos/perfiles.pl` desde los CSV de `datos/procesados`.
2. `swipl scripts/importar_ia.pl` (opcional): vuelve a convertir las respuestas de `ia/respuestas` en `datos/hechos/propuestas_ia.pl`.
3. `swipl scripts/experimento.pl`: evalúa sin lo aprendido, aplica la revisión humana, evalúa de nuevo y escribe `resultados/resultados.txt`. De ahí sale la Tabla 3 del artículo.
4. `swipl -g run_tests -t halt pruebas/pruebas.pl`: corre las 24 pruebas unitarias.

Los pasos 1 y 2 ya están hechos (los archivos generados vienen en el paquete), así que basta con el 3 para obtener los mismos números.

## Artículo

La fuente está en `articulo/articulo.tex` (plantilla Springer LNCS, clase `llncs`) y las figuras en `articulo/figuras/` (TikZ). Para compilar: `tectonic articulo/articulo.tex`, o subir la carpeta `articulo/` a Overleaf. Los enlaces del repositorio y del video están en `\enlacerepo` y `\enlacevideo`, al inicio del archivo.

## Datos

Seis datasets del Portal de Datos Abiertos del Ecuador (SRI, MAG, CONAFIPS, BanEcuador y dos de COSEDE), descargados el 01/12/2026. Fuentes, enlaces, licencias y la conversión que se hizo están en `datos/fuentes.md`. Todos juntos pesan unos 6 MB, así que van dentro del paquete.

## Propuestas de la IA

Las descripciones que se revisan las generó Claude Haiku 5.5 (Anthropic), con una conversación nueva por dataset y sin acceso a nuestras reglas. Hay tres condiciones: prompt guiado, prompt simple y preguntas de negocio. Los prompts, lo que vio la IA y sus respuestas sin editar están en `ia/` (ver `ia/LEEME.md`).
