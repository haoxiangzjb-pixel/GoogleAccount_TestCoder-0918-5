{-# LANGUAGE OverloadedStrings #-}

import System.Random
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import Data.List (intercalate)

-- | Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO String
applyAndSaveRandom func xs = do
    -- Aplicar la función a cada elemento de la lista
    let result = map func xs
    
    -- Generar un nombre de archivo aleatorio
    randomName <- generateRandomName
    
    -- Guardar el resultado en el archivo
    TIO.writeFile randomName (T.pack $ show result)
    
    return randomName

-- | Genera un nombre de archivo aleatorio
generateRandomName :: IO T.Text
generateRandomName = do
    gen <- newStdGen
    let randomChars = take 10 (randomRs ('a', 'z') gen)
    return $ T.pack ("output_" ++ randomChars ++ ".txt")

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square x = x * x
    
    filename <- applyAndSaveRandom square numbers
    putStrLn $ "Resultado guardado en: " ++ T.unpack filename