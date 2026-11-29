-- Recursive functions


-- Recursive squares
sqr_sum :: (Eq a, Num a) => a -> a
sqr_sum 0 = 0
sqr_sum n = (n*n) + sqr_sum(n-1)

-- odd factorial
odd_fact :: (Integral a) => a -> a
odd_fact 1 = 1
odd_fact n
    | even n    = odd_fact(n-1)
    | otherwise = n * odd_fact(n-2)

-- recursive counting
count :: (Eq a) => a -> [a] -> Integer
count a [] = 0
count a (x:xs)
    | a == x    = 1 + (count a xs)
    | otherwise = (count a xs)

-- selection sort
remove :: (Eq m) => m -> [m] -> [m]
remove _ [] = []
remove m (x:xs)
    | m == x    = xs
    | otherwise = [x] ++ remove m xs

mymin :: (Ord a) => [a] -> a
mymin [] = error "empty list error"
mymin [x] = x
mymin (x:xs) = min x (mymin xs)

ssort :: Ord a => [a] -> [a]
ssort [] = []
ssort xs = [m] ++ ssort (remove m xs)
           where m = mymin xs

is_unique :: Eq a => [a] -> Bool
is_unique [] = True
is_unique [_] = True
is_unique (x:y:rest) = if x == y then False else is_unique (y:rest)

uniquify :: Eq a => [a] -> [a]
uniquify [] = []
uniquify [x] = [x]
uniquify (x:y:rest) = if x == y then uniquify (y:rest) else x : uniquify (y:rest)