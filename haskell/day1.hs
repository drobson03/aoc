import Data.List (sortBy)
import Data.Map qualified as Map
import Data.Maybe (fromMaybe)
import Text.Read (readMaybe)

main :: IO ()
main = do
  input <- readFile "inputs/day1.txt"

  let nums = map (fromMaybe 0 . readMaybe) . lines $ input

  let freqs = foldl (\acc x -> Map.insertWith (\_ y -> succ y) x 1 acc) Map.empty nums

  -- part 1
  print . product . map fst . take 3 . sortBy (\(_, x) (_, y) -> compare y x) . Map.toList $ freqs

  -- part 2
  print . product . map fst . take 3 . sortBy (\(_, x) (_, y) -> compare x y) . Map.toList $ freqs
