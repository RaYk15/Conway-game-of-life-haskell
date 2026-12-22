import System.IO (hSetEncoding, stdout, utf8)

-- Torres de Hanoi
hanoi :: Int -> String -> String -> String -> [(String, String)]
hanoi 0 _ _ _ = []
hanoi n origen destino auxiliar =
  hanoi (n - 1) origen auxiliar destino
    ++ [(origen, destino)]
    ++ hanoi (n - 1) auxiliar destino origen

-- Sucesión de Fibonacci
fibs :: [Integer]
fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

fib :: Int -> Integer
fib n = fibs !! n

-- Criba de Erastótenes
primos :: [Int]
primos = criba [2 ..]
  where
    criba [] = []
    criba (p : xs) = p : criba [x | x <- xs, x `mod` p /= 0]

-- Main
titulo :: String -> IO ()
titulo texto = putStrLn ("\n=== " ++ texto ++ " ===")

main :: IO ()
main = do
  titulo "Torres de Hanoi con 3 discos"
  mapM_
    (\(desde, hasta) -> putStrLn ("  mover disco de " ++ desde ++ " a " ++ hasta))
    (hanoi 3 "A" "C" "B")
  putStrLn ("Movimientos necesarios para 10 discos: " ++ show (length (hanoi 10 "A" "C" "B")))

  titulo "Fibonacci"
  putStrLn ("Primeros 15 numeros:  " ++ show (take 15 fibs))
  putStrLn ("Numero 100 de la sucesion = " ++ show (fib 100))

  titulo "Criba de Eratóstenes"
  putStrLn ("Primeros 20 primos: " ++ show (take 20 primos))
  putStrLn ("El primo numero 500: " ++ show (primos !! 499))