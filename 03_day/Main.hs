module Main where

import Data.Array (Array, (!), bounds, listArray)

data Cell = Tree | Ground
    deriving (Eq, Show)

type Grid = Array (Int, Int) Cell

char_to_cell :: Char -> Cell
char_to_cell '#' = Tree
char_to_cell '.' = Ground
char_to_cell c   = error ("Carattere non valido: " ++ [c])

read_from_txt_to_matrix :: FilePath -> IO Grid
read_from_txt_to_matrix fileName = do
    content <- readFile fileName
    case filter (not . null) (lines content) of
        [] -> error "File di input vuoto"
        ls@(firstRow : _) ->
            let rows  = length ls
                cols  = length firstRow
                cells = map char_to_cell (concat ls)
            in return (listArray ((0, 0), (rows - 1, cols - 1)) cells)

corners_are_trees :: Grid -> Int -> Int -> Int -> Int -> Bool
corners_are_trees grid r c k rot =
    let endR = r + k - 1
        endC = c + k - 1
    in grid ! (r, c + rot) == Tree
    && grid ! (r + rot, endC) == Tree
    && grid ! (endR, endC - rot) == Tree
    && grid ! (endR - rot, c) == Tree

count_tree_squares :: Bool -> Grid -> Int
count_tree_squares withRotations grid =
    let ((minR, minC), (maxR, maxC)) = bounds grid
        rows    = maxR - minR + 1
        cols    = maxC - minC + 1
        maxSide = min rows cols
    in length
        [ ()
        | k   <- [2 .. maxSide]
        , let maxRot = if withRotations then k - 2 else 0
        , rot <- [0 .. maxRot]
        , r   <- [minR .. maxR - k + 1]
        , c   <- [minC .. maxC - k + 1]
        , corners_are_trees grid r c k rot
        ]

main :: IO ()
main = do
    grid <- read_from_txt_to_matrix "input.txt"
    putStrLn ("Matrice caricata con bounds: " ++ show (bounds grid))
    putStrLn ("Quadrati (senza rotazioni): " ++ show (count_tree_squares False grid))
    putStrLn ("Quadrati (con rotazioni):   " ++ show (count_tree_squares True grid))
