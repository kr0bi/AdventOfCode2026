module Main where

import Data.IntMap.Strict (IntMap)
import qualified Data.IntMap.Strict as IntMap
import Data.List (foldl', sortOn)
import qualified Data.Ord as Ord

data Order = Up | Down

read_from_txt_to_ints :: FilePath -> IO [Int]
read_from_txt_to_ints fileName = do
    content <- readFile fileName
    return (map read (words content))

count_frequencies :: [Int] -> IntMap Int
count_frequencies = foldl' (\acc x -> IntMap.insertWith (+) x 1 acc) IntMap.empty

top_3_frequent :: Order -> IntMap Int -> [Int]
top_3_frequent Up   = map fst . take 3 . sortOn snd . IntMap.toList
top_3_frequent Down = map fst . take 3 . sortOn (Ord.Down . snd) . IntMap.toList

main :: IO ()
main = do
    nums <- read_from_txt_to_ints "input.txt"
    let freqs = count_frequencies nums
        top3 = top_3_frequent Down freqs
        least3 = top_3_frequent Up freqs
    putStrLn ("Top 3 (Down):   " ++ show top3 ++ " -> prodotto: " ++ show (product top3))
    putStrLn ("Least 3 (Up):   " ++ show least3 ++ " -> prodotto: " ++ show (product least3))
