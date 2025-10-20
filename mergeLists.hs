import Data.List (union)

-- | Объединение двух списков без дубликатов
combineLists :: Eq a => [a] -> [a] -> [a]
combineLists = union

-- Пример использования
main :: IO ()
main = do
    let list1 = [1, 2, 3, 4]
    let list2 = [3, 4, 5, 6]
    print $ combineLists list1 list2
