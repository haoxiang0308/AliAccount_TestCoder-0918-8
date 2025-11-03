module HigherOrderFunction where

import System.Random
import Control.Monad
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    -- Aplicar la función a cada elemento de la lista
    let result = map func xs
    
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomFileName
    
    -- Escribir el resultado en el archivo
    writeFile randomName (intercalate "\n" (map show result))
    putStrLn $ "Resultado guardado en: " ++ randomName

-- Función auxiliar para generar un nombre de archivo aleatorio
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Generar 10 caracteres aleatorios para el nombre del archivo
    randomChars <- replicateM 10 (randomRIO ('a', 'z'))
    return $ "output_" ++ randomChars ++ ".txt"