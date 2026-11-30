-- Higher order functions

doublemap :: (a -> a) -> [a] -> [a]
doublemap _ [] = []
doublemap f (x:xs) = f (f x) : doublemap f xs

myfilter :: (a -> Bool) -> [a] -> [a]
myfilter _ [] = []
myfilter p (x:xs) = if p x
                    then x : myfilter p xs
                    else myfilter p xs

removeIf :: (a->Bool) -> [a] -> [a]
removeIf _ [] = []
removeIf p (x:xs) = if p x
                    then removeIf p xs
                    else x : removeIf p xs

myall :: (a->Bool) -> [a] -> Bool
myall _ []  = True
myall f (x:xs) = f x && myall f xs

myany :: (a->Bool) -> [a] -> Bool
myany _ []  = False
myany p (x:xs) = p x || myany p xs

none :: (a->Bool) -> [a] -> Bool
none _ [] = True
none p (x:xs) = if p x
                then False
                else none p xs

mytakeWhile :: (a->Bool) -> [a] -> [a]
mytakeWhile _ [] = []
mytakeWhile p (x:xs) =
    if p x
    then x : mytakeWhile p xs
    else []

mydropWhile :: (a->Bool) -> [a] -> [a]
mydropWhile _ [] = []
mydropWhile p (x:xs) = 
    if p x
    then mydropWhile p xs
    else x:xs

change_val :: (Eq a, Eq b) => (a->b) -> a -> b -> (a -> b)
change_val f x y = \input -> if input == x then y else f input

fcount :: Int -> [Int] -> Int
fcount _ [] = 0
fcount n lst = foldr (\x acc -> if x == n then 1 + acc else acc) 0 lst