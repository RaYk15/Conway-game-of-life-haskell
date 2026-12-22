-- imports
import Data.List (nub)
import Control.Concurrent (threadDelay)

-- definición de tipos
type Celula = (Int, Int)
type Tablero = [Celula]

-- tablero de prueba
parpadeador :: Tablero
parpadeador = [(1,0), (1,1), (1,2)]
-- patrón de tablero diferente a parpadeador, con esta "seed" las células recorren el tablero en diagonal
planeador :: Tablero
planeador = [(1,0), (2,1), (0,2), (1,2), (2,2)]
-- otro tablero
prueba :: Tablero
prueba = [(1,0), (2,0), (0,1), (1,1), (1,2)]

-- función vecinos
vecinos :: Celula -> [Celula]
-- devuelve una lista de Celula que rodean a la Celula que recibe
vecinos (x, y) = [(x + dx, y + dy) | dx <- [-1, 0, 1], dy <- [-1, 0, 1], (dx, dy) /= (0, 0)]

-- funcion vecinasVivas
vecinasVivas :: Tablero -> Celula -> Int
-- recibe un Tablero y Celula y devuelve la longitud de la lista vecinos, filtrada a los vecinos que están dentro del tablero
-- en este caso, el tablero no tiene límites. Estar dentro del tablero significa que la célula está viva
vecinasVivas tablero celula = length (filter (\v -> v `elem` tablero) (vecinos celula))

-- funcion estaraViva
estaraViva :: Bool -> Int -> Bool
-- una célula viva sobrevive si tiene 2 o 3 vecinas
estaraViva True n = n == 2 || n == 3
-- una célula muerta nace si tiene exactamente 3 vecinas
estaraViva False n = n == 3

-- función candidatas
candidatas :: Tablero -> [Celula]
-- devuelve una lista de Celula, sumando la lista de Tablero (células vivas), y las vecinas de cada célula del tablero.
-- nub lo que hace es eliminar los valores repetidos en la lista
candidatas tablero = nub (tablero ++ concatMap vecinos tablero)

-- función siguienteGeneracion
-- de las células candidatas, se queda con cada c que estará viva según si ahora está viva y cuántas vecinas vivas tiene
siguienteGeneracion :: Tablero -> Tablero
siguienteGeneracion tablero = filter (\c -> estaraViva(c `elem` tablero) (vecinasVivas tablero c)) (candidatas tablero)

-- función pintar para pintar el tablero de células vivas en la consola. Recibe ancho y alto del tablero, y el tablero.
-- devuelve el texto dibujado # para células vivas . para las muertas
pintarFila :: Int -> Int -> Tablero -> String
pintarFila ancho y tablero = [if (x, y) `elem` tablero then '#' else '.' | x <- [0..(ancho - 1)]]
pintar :: Int -> Int -> Tablero -> String
pintar ancho alto tablero = unlines [ pintarFila ancho y tablero | y <- [0..(alto - 1)]]

-- función para mostrar el tablero en la pantalla, con un poco de delay
mostrar :: Tablero -> IO ()
mostrar tablero = do
    putStr "\ESC[2J\ESC[H"
    putStr (pintar 140 30 tablero)
    threadDelay 100000

-- mueve todas las células de un tablero dx columnas y dy filas (para que las células de inicio empiecen centradas en el tablero)
desplazar :: Int -> Int -> Tablero -> Tablero
desplazar dx dy tablero = map (\(x, y) -> (x + dx, y + dy)) tablero

main :: IO ()
main = mapM_ mostrar (take 4000 (iterate siguienteGeneracion (desplazar 70 15 prueba)))