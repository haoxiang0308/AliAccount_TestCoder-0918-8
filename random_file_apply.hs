import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandomFile :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandomFile func xs = do
    randomSuffix <- randomString 8
    let fileName = "output_" ++ randomSuffix ++ ".txt"
    let result = map func xs
    writeFile fileName (unlines $ map show result)
    putStrLn $ "Resultado guardado en: " ++ fileName

-- Genera una cadena aleatoria de longitud n
randomString :: Int -> IO String
randomString n = do
    gen <- getStdGen
    let (randomValues, _) = splitRandoms gen
    return $ take n $ map randomChar randomValues
  where
    randomChar x = ['a'..'z'] !! (x `mod` 26)

-- Divide un generador estándar en una lista de valores aleatorios y un nuevo generador
splitRandoms :: StdGen -> ([Int], StdGen)
splitRandoms gen = (randoms gen, gen') where gen' = snd (split gen)

-- Ejemplo de uso
main :: IO ()
main = do
    applyAndSaveRandomFile (*2) [1, 2, 3, 4, 5]
    applyAndSaveRandomFile (^2) [1, 2, 3, 4, 5]