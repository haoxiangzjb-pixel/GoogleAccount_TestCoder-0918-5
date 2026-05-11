-- | 递归计算列表长度
-- 类型签名：适用于任意类型的列表，返回整数长度
listLength :: [a] -> Int
listLength [] = 0
listLength (_:xs) = 1 + listLength xs

-- 示例用法
main :: IO ()
main = do
    putStrLn $ "Length of [1,2,3,4]: " ++ show (listLength [1,2,3,4])
    putStrLn $ "Length of \"hello\": " ++ show (listLength "hello")
    putStrLn $ "Length of []: " ++ show (listLength [])
