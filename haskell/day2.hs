import Data.List (delete, find, sortBy, uncons)
import Data.Map qualified as Map

pattern :: [Char]
pattern = "roygbv"

-- Path -> Program -> Distance
move :: [Char] -> [Char] -> Int
move _ [] = 0
move [] _ = 0
move (_ : path) (y : ys) = length moved + 1 + move remaining ys
  where
    (moved, remaining) = span (/= y) path

bestMoves :: Map.Map Char [(Char, Int)]
bestMoves = Map.fromList $ map movesFrom pattern
  where
    from c = dropWhile (/= c) (cycle pattern)
    movesFrom c = (c, sortBy (\(_, a) (_, b) -> compare b a) [(p, move (from c) [p]) | p <- pattern])

movePart2 :: [Char] -> [Char] -> Int
movePart2 _ [] = 0
movePart2 [] _ = 0
movePart2 (p : path) ys = case next of
  Nothing -> 0
  Just (y, rest) ->
    let (moved, remaining) = span (/= y) path
     in length moved + 1 + movePart2 remaining rest
  where
    next = case Map.lookup p bestMoves >>= find ((`elem` ys) . fst) of
      Just (y, _) -> Just (y, delete y ys)
      Nothing -> uncons ys

main :: IO ()
main = do
  input <- filter (`elem` pattern) <$> readFile "inputs/day2.txt"

  print $ move (cycle pattern) input
  print $ movePart2 (cycle pattern) input
