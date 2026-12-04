# Propuestas de la IA

Para el experimento le pedimos a una IA que describa los seis datasets. Usamos **Claude Haiku 5.5 (Anthropic)** el 01/12/2026, con una conversación nueva por dataset y por condición. La IA solo vio el prompt y las primeras líneas del archivo. No tuvo acceso a nuestras reglas ni a otros archivos: se le indicó que no usara herramientas y que respondiera directamente.

## Condiciones

| Condición | Prompt | Qué devuelve |
|---|---|---|
| `guiado` | `prompt_guiado.txt` | para cada columna: rol, tipo (de una lista con definiciones) y agregaciones válidas; además 5 métricas |
| `simple` | `prompt_simple.txt` | lo mismo, pero el tipo lo escribe la IA con sus palabras (sin lista ni definiciones) |
| `preguntas` | `prompt_preguntas.txt` + `preguntas.txt` | una expresión para responder cada una de 4 preguntas de negocio por dataset |

El bloque `DATASET` de cada prompt es el contenido de `entradas/<dataset>.txt`.

## Archivos

- `entradas/`: lo que vio la IA de cada dataset (nombre, descripción del portal y primeras filas).
- `respuestas/guiado`, `respuestas/simple`, `respuestas/preguntas`: respuestas JSON tal como llegaron, sin editar.
- `scripts/importar_ia.pl` convierte estas respuestas en hechos Prolog (`datos/hechos/propuestas_ia.pl`).

Nota: en la condición `guiado`, la respuesta de `depositos_entidades` no se entregó en el primer intento. Se le pidió otra vez a la misma conversación que la enviara, sin cambiar el prompt.

Para repetir el experimento con otra IA (por ejemplo ChatGPT), basta con pegar el prompt, guardar la respuesta JSON en la carpeta de la condición y volver a correr `scripts/importar_ia.pl`. Después hay que revisar a mano las propuestas nuevas y actualizar `pruebas/etiquetas.pl`.
