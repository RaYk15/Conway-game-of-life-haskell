# Programación funcional con Haskell

Trabajo de **Programación de Servicios y Procesos** sobre el paradigma funcional. Incluye el Juego de la Vida de Conway y tres algoritmos clásicos, todos escritos en Haskell.

## Contenido

| Archivo | Descripción |
|---|---|
| `hola.hs` | Primera prueba en Haskell |
| `juego.hs` | Juego de la Vida de Conway animado en la terminal |
| `algoritmos.hs` | Torres de Hanói, Fibonacci y criba de Eratóstenes |

## Requisitos

- [GHCup](https://www.haskell.org/ghcup/), que instala el compilador GHC y el intérprete GHCi.
- Una terminal que admita códigos de escape ANSI para la animación, como la de VS Code o Windows Terminal.

## Cómo ejecutarlo

```bash
runghc juego.hs
runghc algoritmos.hs
```

Para probar las funciones una a una, se cargan en el intérprete:

```
ghci> :l juego.hs
ghci> siguienteGeneracion parpadeador
```

## El Juego de la Vida

Es un autómata celular en el que cada célula de una cuadrícula vive o muere según cuántas vecinas vivas tiene:

- Una célula viva con 2 o 3 vecinas sobrevive.
- Una célula muerta con exactamente 3 vecinas nace.
- En cualquier otro caso, muere o sigue muerta.

| Primeras generaciones | Generación avanzada |
|---|---|
| ![Primeras generaciones](./assets/Captura1Conway.PNG) | ![Generación avanzada](./assets/Captura2Conway.PNG) |

### Cómo está hecho

- El tablero es una **lista inmutable de células vivas**, así que es infinito y no tiene bordes.
- Cada generación es una **función pura** de la anterior (`siguienteGeneracion`).
- La partida completa es una **lista infinita** de generaciones (`iterate siguienteGeneracion inicial`). Gracias a la evaluación perezosa, solo se calcula a medida que se dibuja.
- Solo la parte que dibuja en pantalla y espera entre generaciones usa `IO`. Toda la lógica es pura.

| Función | Qué hace |
|---|---|
| `vecinos` | Devuelve las 8 células que rodean a una célula |
| `vecinasVivas` | Cuenta cuántas vecinas de una célula están vivas |
| `estaraViva` | Aplica las reglas de Conway |
| `candidatas` | Devuelve las células vivas y sus vecinas, sin repetir |
| `siguienteGeneracion` | Calcula el tablero de la generación siguiente |
| `desplazar` | Mueve un patrón para centrarlo en la pantalla |
| `pintarFila` / `pintar` | Convierten el tablero en texto (`#` viva, `.` muerta) |
| `mostrar` | Limpia la pantalla, dibuja el tablero y espera |

### Patrones incluidos

- **Parpadeador:** oscilador que alterna entre una línea vertical y una horizontal.
- **Planeador:** se desplaza en diagonal por el tablero.
- **R-pentomino:** solo 5 células que evolucionan de forma caótica durante 1103 generaciones.

Para cambiar el patrón inicial, el tamaño del tablero o el número de generaciones, se edita la función `main` de `juego.hs`.

## Algoritmos clásicos

- **Torres de Hanói:** solución recursiva que devuelve la lista de movimientos. Para n discos hacen falta 2ⁿ − 1 movimientos.
- **Fibonacci:** define la sucesión completa como una lista infinita que se calcula a sí misma:
  ```haskell
  fibs = 0 : 1 : zipWith (+) fibs (tail fibs)
  ```
- **Criba de Eratóstenes:** genera la lista infinita de todos los números primos eliminando los múltiplos de cada primo que encuentra.

## Autor
Marcos Villagómez