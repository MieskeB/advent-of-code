import System.IO
import Control.Monad
import Data.List (sort, sortBy, group, head, nub, head, sortOn, elemIndex)
import Data.Function (on)

main :: IO()
main = do
    handle <- openFile "./day02/input.txt" ReadMode
    contents <- hGetContents handle
    let singlewords = (words contents)
    let list = strToInt singlewords
    let fw = head singlewords
    print $ "Part I: "
    print (sum (toDists (toPos fw)))
    let fwt = sortOn (\a -> elemIndex a "rvbgyo") fw
    print $ "Part II: " ++ ""
    print (sum (toDists (toPos fwt)))
    hClose handle

strToInt :: [String] -> [Integer]
strToInt = map read

toPos :: String -> [(Char, Char)]
toPos list = zip appendedList (list)
    where appendedList = "r" ++ list

toDists ::[(Char, Char)] -> [Integer]
toDists tups = map (\x -> ((mod (fromVal (fst x) + toVal (snd x)) 6) + 1)) tups

fromVal :: Char -> Integer
fromVal x
    | x == 'v' = 0
    | x == 'b' = 1
    | x == 'g' = 2
    | x == 'y' = 3
    | x == 'o' = 4
    | x == 'r' = 5
    | otherwise = 0

toVal :: Char -> Integer
toVal x = 5 - (fromVal x)
