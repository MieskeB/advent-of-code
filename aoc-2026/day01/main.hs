import System.IO
import Control.Monad
import Data.List (sort, sortBy, group, head, nub)
import Data.Function (on)

main :: IO()
main = do
    handle <- openFile "./day01/input.txt" ReadMode
    contents <- hGetContents handle
    let singlewords = (words contents)
    let list = strToInt singlewords
    print $ "Part I: " ++ (show $ multiplyFirstThree $ sortDecTup $ calculateNumberTimesFound list)
    print $ "Part II: " ++ (show $ multiplyFirstThree $ sortAscTup $ calculateNumberTimesFound list)
    hClose handle

strToInt :: [String] -> [Integer]
strToInt = map read

numTimesFound :: Ord a => a -> [a] -> Integer
numTimesFound _ [] = 0
numTimesFound x list = sum $ map (\a -> 1) $ filter (== x) list

calculateNumberTimesFound :: Ord a => [a] -> [(a, Integer)]
calculateNumberTimesFound [] = []
calculateNumberTimesFound list = sortBy (flip compare `on` snd) $ map (\a -> (a, numTimesFound a list)) (nub list)

sortAscTup :: [(a, Integer)] -> [(a, Integer)]
sortAscTup = sortBy (compare `on` snd)

sortDecTup :: [(a, Integer)] -> [(a, Integer)]
sortDecTup = sortBy (flip compare `on` snd)

multiplyFirstThree :: [(Integer, Integer)] -> Integer
multiplyFirstThree list = fst(list!!0) * fst(list!!1) * fst(list!!2)
