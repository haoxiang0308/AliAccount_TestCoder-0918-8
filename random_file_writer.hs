import System.Random
import Control.Monad
import Data.Time
import Data.Char

-- Gera um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    -- Gera um número aleatório
    randomNum <- randomRIO (100000, 999999) :: IO Int
    -- Obtém timestamp atual para adicionar mais aleatoriedade
    currentTime <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    return $ "file_" ++ timestamp ++ "_" ++ show randomNum ++ ".txt"

-- Lê entrada do usuário até que uma linha vazia seja inserida
readUserInput :: IO String
readUserInput = do
    putStrLn "Digite seu texto (pressione Enter em uma linha vazia para terminar):"
    lines <- readLines []
    return $ unlines lines
  where
    readLines acc = do
        line <- getLine
        if null line
            then return $ reverse acc
            else readLines (line:acc)

main :: IO ()
main = do
    putStrLn "Programa para salvar texto em arquivo com nome aleatório"
    
    -- Lê a entrada do usuário
    userInput <- readUserInput
    
    -- Gera nome aleatório para o arquivo
    fileName <- generateRandomFileName
    
    -- Escreve no arquivo
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName