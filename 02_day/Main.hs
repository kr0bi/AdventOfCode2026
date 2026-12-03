module Main where

import Data.Char (isSpace)
import Data.List (dropWhileEnd, find, foldl')
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map

rainbow :: String
rainbow = "roygbv"

rainbow_stream :: String
rainbow_stream = cycle rainbow

type CharCounts = Map Char Int

read_from_txt_to_string :: FilePath -> IO String
read_from_txt_to_string fileName = do
    content <- readFile fileName
    return (dropWhileEnd isSpace content)

walk :: Int -> String -> String -> Int
walk idx [] _ = idx
walk idx _ [] = idx
walk idx (c : cs) (_ : rest) =
    let (skipped, nextStream) = span (/= c) rest
        newIdx = idx + length skipped + 1
    in newIdx `seq` walk newIdx cs nextStream

count_chars :: String -> CharCounts
count_chars = foldl' (\acc c -> Map.insertWith (+) c 1 acc) initialCounts
  where
    initialCounts = Map.fromList [(c, 0) | c <- rainbow]

candidates_by_distance :: Char -> [(Char, Int)]
candidates_by_distance cur =
    let nextSix = take (length rainbow) (drop 1 (dropWhile (/= cur) rainbow_stream))
    in reverse (zip nextSix [1..])

pick_farthest :: Char -> CharCounts -> Maybe (Char, Int)
pick_farthest cur counts =
    find (\(c, _) -> Map.findWithDefault 0 c counts > 0) (candidates_by_distance cur)

max_distance :: String -> Int
max_distance input = go 0 'r' (count_chars input)
  where
    go :: Int -> Char -> CharCounts -> Int
    go total cur counts =
        case pick_farthest cur counts of
            Nothing -> total
            Just (nextChar, dist) ->
                let newTotal  = total + dist
                    newCounts = Map.adjust (subtract 1) nextChar counts
                in newTotal `seq` go newTotal nextChar newCounts

main :: IO ()
main = do
    content <- read_from_txt_to_string "input.txt"
    let totalIndex = walk 0 content rainbow_stream
        maxDist    = max_distance content
    putStrLn ("Indice totale attraversato: " ++ show totalIndex)
    putStrLn ("Distanza massima riordinata: " ++ show maxDist)
