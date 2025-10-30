module HigherOrderFunction where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y la guarda en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    -- Aplicar la función a cada elemento de la lista
    let result = map func xs
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomName
    let fileName = randomName ++ ".txt"
    -- Guardar la lista resultante en el archivo
    writeFile fileName (show result)
    putStrLn $ "Lista guardada en: " ++ fileName

-- Función auxiliar para generar un nombre aleatorio
generateRandomName :: IO String
generateRandomName = do
    gen <- newStdGen
    let randomChars = take 10 (randomRs ('a', 'z') gen)
    return $ "archivo_" ++ randomChars