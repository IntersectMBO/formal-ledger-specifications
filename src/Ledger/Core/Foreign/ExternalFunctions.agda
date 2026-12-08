module Ledger.Core.Foreign.ExternalFunctions where

open import Ledger.Prelude
open import Tactic.Derive.HsType

record ExternalFunctions : Set where
  field
    extIsSigned : ℕ → ℕ → ℕ → Bool
    extIsValidPoP : ℕ → ℕ → Bool
    extValidPlutusScript : Bool
    extTxOutSize : ℕ → ℕ → ℕ

{-# FOREIGN GHC
  data ExternalFunctions = MkExternalFunctions
    {
      extIsSigned :: Integer -> Integer -> Integer -> Bool
    , extIsValidPoP :: Integer -> Integer -> Bool
    , extValidPlutusScript :: Bool
    , extTxOutSize :: Integer -> Integer -> Integer
    }
#-}
{-# COMPILE GHC ExternalFunctions = data ExternalFunctions (MkExternalFunctions) #-}

dummyExternalFunctions : ExternalFunctions
dummyExternalFunctions =
  record { extIsSigned = λ _ _ _ → true
         ; extIsValidPoP = λ _ _ → true
         ; extValidPlutusScript = true
         ; extTxOutSize = λ _ _ → 0
         }
{-# COMPILE GHC dummyExternalFunctions as dummyExternalFunctions #-}
