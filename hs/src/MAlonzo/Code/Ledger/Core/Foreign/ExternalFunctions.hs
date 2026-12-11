{-# LANGUAGE BangPatterns #-}
{-# LANGUAGE EmptyCase #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# LANGUAGE ExistentialQuantification #-}
{-# LANGUAGE NoMonomorphismRestriction #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}

{-# OPTIONS_GHC -Wno-overlapping-patterns #-}

module MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Bool

data ExternalFunctions = MkExternalFunctions
  {
    extIsSigned :: Integer -> Integer -> Integer -> Bool
  , extIsValidPoP :: Integer -> Integer -> Bool
  , extValidPlutusScript :: Bool
  , extTxOutSize :: Integer -> Integer -> Integer
  }
-- Ledger.Core.Foreign.ExternalFunctions.ExternalFunctions
d_ExternalFunctions_8 = ()
type T_ExternalFunctions_8 = ExternalFunctions
pattern C_constructor_26 a0 a1 a2 a3 = MkExternalFunctions a0 a1 a2 a3
check_constructor_26 ::
  (Integer -> Integer -> Integer -> Bool) ->
  (Integer -> Integer -> Bool) ->
  Bool -> (Integer -> Integer -> Integer) -> T_ExternalFunctions_8
check_constructor_26 = MkExternalFunctions
cover_ExternalFunctions_8 :: ExternalFunctions -> ()
cover_ExternalFunctions_8 x
  = case x of
      MkExternalFunctions _ _ _ _ -> ()
-- Ledger.Core.Foreign.ExternalFunctions.ExternalFunctions.extIsSigned
d_extIsSigned_18 ::
  T_ExternalFunctions_8 -> Integer -> Integer -> Integer -> Bool
d_extIsSigned_18 v0
  = case coe v0 of
      C_constructor_26 v1 v2 v3 v4 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Core.Foreign.ExternalFunctions.ExternalFunctions.extIsValidPoP
d_extIsValidPoP_20 ::
  T_ExternalFunctions_8 -> Integer -> Integer -> Bool
d_extIsValidPoP_20 v0
  = case coe v0 of
      C_constructor_26 v1 v2 v3 v4 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Core.Foreign.ExternalFunctions.ExternalFunctions.extValidPlutusScript
d_extValidPlutusScript_22 :: T_ExternalFunctions_8 -> Bool
d_extValidPlutusScript_22 v0
  = case coe v0 of
      C_constructor_26 v1 v2 v3 v4 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Core.Foreign.ExternalFunctions.ExternalFunctions.extTxOutSize
d_extTxOutSize_24 ::
  T_ExternalFunctions_8 -> Integer -> Integer -> Integer
d_extTxOutSize_24 v0
  = case coe v0 of
      C_constructor_26 v1 v2 v3 v4 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Core.Foreign.ExternalFunctions.dummyExternalFunctions
dummyExternalFunctions :: T_ExternalFunctions_8
dummyExternalFunctions = coe d_dummyExternalFunctions_28
d_dummyExternalFunctions_28 :: T_ExternalFunctions_8
d_dummyExternalFunctions_28
  = coe
      C_constructor_26
      (coe (\ v0 v1 v2 -> coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10))
      (coe (\ v0 v1 -> coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10))
      (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
      (coe (\ v0 v1 -> 0 :: Integer))
