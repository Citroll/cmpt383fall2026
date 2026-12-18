-- CMPT 383 Practice Final: 7.5, the QuickCheck property
--
-- Write runLength and decode in Final.hs first; this file uses them.
--
-- Needs QuickCheck. If `import Test.QuickCheck` fails, install it with:
--
--     cabal install --lib QuickCheck
--
-- Then run (from this folder, so GHC can find Final.hs):
--
--     runghc FinalProps.hs
--
-- or load it in ghci (ghci FinalProps.hs) and type `main`.
--
-- 7.5: Write ONE QuickCheck property, with its type signature, that checks
-- that decode really undoes runLength.

import Test.QuickCheck
import Final (runLength, decode)

-- TODO: your property goes here.



main :: IO ()
main = do
  -- TODO: run your property, e.g.
  --   quickCheck prop_yourName
  putStrLn "Add your property to main."
