module Main where

main :: IO ()
main = do
  putStrLn "Enter a number: "
  input <- getLine
  let number = read input :: Integer
  print $ chain number

chain :: Integer -> [Integer]
chain 1 = [1]
chain n
  | even n = n : chain (n `div` 2)
  | odd n = n : chain (3 * n + 1)
  | otherwise = []

collatzLength :: Integer -> Int
collatzLength n = length $ chain n

maxLength :: [(Integer, Int)]
maxLength = zip [1 ..] $ takeWhile (< 100) [collatzLength x | x <- [1 ..]]

totalLength :: Int
totalLength = length $ filter (> 15) (map collatzLength [1 .. 100])
