# Guía de sustentación del Entregable 2

## Recorrido del análisis

1. `main.cpp` lee el archivo LP y ejecuta `Lexer::analizar()`.
2. El lexer entrega tokens, tabla de símbolos y errores léxicos.
3. `Parser::analizar()` toma esos tokens y verifica funciones, bloques, declaraciones, expresiones y sentencias.
4. Cada sentencia aceptada se representa como un nodo del AST. El programa imprime el árbol y guarda los reportes en `output/`.

## Funcionalidades añadidas

- `if` con rama opcional `else`.
- `while` con condición y cuerpo.
- `for` con inicialización, condición y actualización opcionales.
- `scanf` con una o más variables como destino.
- `println` con una o más expresiones como argumentos.
- Nodos diferenciados del AST para las construcciones anteriores.
- Recuperación sintáctica existente: ante errores, se sincroniza con el siguiente punto y coma, llave de cierre o inicio de sentencia.

## Cómo explicar el AST

Cada nodo guarda una etiqueta, un valor opcional, la posición de origen y sus hijos. Por ejemplo, un nodo `For` contiene `Inicializacion`, `Condicion`, `Actualizacion` y `Cuerpo`. El nodo `If` contiene la condición, la rama `Entonces` y, si existe, la rama `Sino`.

El AST es una representación del programa para su análisis posterior; esta etapa no ejecuta el código ni evalúa las expresiones.

## Nota sobre la gramática

El ZIP recibido no incluye el anexo oficial de producciones. La implementación documenta los supuestos aplicados a `for`, `scanf` y `println` en `GRAMATICA_LP.md`; cotejarlos con el anexo del curso antes de la sustentación.
