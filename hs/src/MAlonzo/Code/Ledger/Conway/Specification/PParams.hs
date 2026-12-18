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

module MAlonzo.Code.Ledger.Conway.Specification.PParams where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Bool
import qualified MAlonzo.Code.Agda.Builtin.Equality
import qualified MAlonzo.Code.Agda.Builtin.List
import qualified MAlonzo.Code.Agda.Builtin.Maybe
import qualified MAlonzo.Code.Agda.Builtin.Reflection
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Agda.Builtin.Unit
import qualified MAlonzo.Code.Agda.Primitive
import qualified MAlonzo.Code.Axiom.Set
import qualified MAlonzo.Code.Axiom.Set.Map
import qualified MAlonzo.Code.Class.DecEq.Core
import qualified MAlonzo.Code.Class.DecEq.Instances
import qualified MAlonzo.Code.Class.Decidable.Core
import qualified MAlonzo.Code.Class.HasEmptySet
import qualified MAlonzo.Code.Class.HasSingleton
import qualified MAlonzo.Code.Class.Show.Core
import qualified MAlonzo.Code.Class.ToBool
import qualified MAlonzo.Code.Data.Bool.ListAction
import qualified MAlonzo.Code.Data.Empty
import qualified MAlonzo.Code.Data.Irrelevant
import qualified MAlonzo.Code.Data.List.Base
import qualified MAlonzo.Code.Data.List.Relation.Unary.Any
import qualified MAlonzo.Code.Data.Maybe.Base
import qualified MAlonzo.Code.Data.Nat.Base
import qualified MAlonzo.Code.Data.Nat.Show
import qualified MAlonzo.Code.Data.Product.Nary.NonDependent
import qualified MAlonzo.Code.Data.Rational.Base
import qualified MAlonzo.Code.Data.Rational.Properties
import qualified MAlonzo.Code.Data.Rational.Show
import qualified MAlonzo.Code.Data.Refinement.Base
import qualified MAlonzo.Code.Data.String.Base
import qualified MAlonzo.Code.Data.Sum.Base
import qualified MAlonzo.Code.Function.Bundles
import qualified MAlonzo.Code.Ledger.Conway.Specification.Script.Base
import qualified MAlonzo.Code.Ledger.Core.Specification.Crypto
import qualified MAlonzo.Code.Ledger.Core.Specification.Epoch
import qualified MAlonzo.Code.Ledger.Prelude.Base
import qualified MAlonzo.Code.Level
import qualified MAlonzo.Code.Prelude
import qualified MAlonzo.Code.Relation.Nullary.Decidable.Core
import qualified MAlonzo.Code.Relation.Nullary.Reflects
import qualified MAlonzo.Code.Tactic.Derive.Show
import qualified MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Derive
import qualified MAlonzo.Code.QstdlibZ45Zmeta.Tactic.Derive.DecEqRecord

-- _.DecEq-LanguageCostModels
d_DecEq'45'LanguageCostModels_90 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'LanguageCostModels_90 ~v0 ~v1 v2
  = du_DecEq'45'LanguageCostModels_90 v2
du_DecEq'45'LanguageCostModels_90 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'LanguageCostModels_90 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Base.du_DecEq'45'LanguageCostModels_450
      (coe v0)
-- _.LanguageCostModels
d_LanguageCostModels_112 a0 a1 a2 = ()
-- _.LanguageCostModels.languageCostModels
d_languageCostModels_184 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_languageCostModels_184 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
      (coe v0)
-- Ledger.Conway.Specification.PParams.Acnt
d_Acnt_190 a0 a1 a2 = ()
data T_Acnt_190 = C_'10214'_'44'_'10215''7491'_200 Integer Integer
-- Ledger.Conway.Specification.PParams.Acnt.treasury
d_treasury_196 :: T_Acnt_190 -> Integer
d_treasury_196 v0
  = case coe v0 of
      C_'10214'_'44'_'10215''7491'_200 v1 v2 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.Acnt.reserves
d_reserves_198 :: T_Acnt_190 -> Integer
d_reserves_198 v0
  = case coe v0 of
      C_'10214'_'44'_'10215''7491'_200 v1 v2 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.HasTreasury-Acnt
d_HasTreasury'45'Acnt_202 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Ledger.Prelude.Base.T_HasTreasury_90
d_HasTreasury'45'Acnt_202 ~v0 ~v1 ~v2 = du_HasTreasury'45'Acnt_202
du_HasTreasury'45'Acnt_202 ::
  MAlonzo.Code.Ledger.Prelude.Base.T_HasTreasury_90
du_HasTreasury'45'Acnt_202
  = coe
      MAlonzo.Code.Ledger.Prelude.Base.C_constructor_100
      (coe (\ v0 -> d_treasury_196 (coe v0)))
-- Ledger.Conway.Specification.PParams.HasReserves-Acnt
d_HasReserves'45'Acnt_204 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Ledger.Prelude.Base.T_HasReserves_70
d_HasReserves'45'Acnt_204 ~v0 ~v1 ~v2 = du_HasReserves'45'Acnt_204
du_HasReserves'45'Acnt_204 ::
  MAlonzo.Code.Ledger.Prelude.Base.T_HasReserves_70
du_HasReserves'45'Acnt_204
  = coe
      MAlonzo.Code.Ledger.Prelude.Base.C_constructor_80
      (coe (\ v0 -> d_reserves_198 (coe v0)))
-- Ledger.Conway.Specification.PParams.HasCast-Acnt
d_HasCast'45'Acnt_206 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'Acnt_206 ~v0 ~v1 ~v2 = du_HasCast'45'Acnt_206
du_HasCast'45'Acnt_206 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'Acnt_206
  = coe
      MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.C_constructor_30
      (coe
         MAlonzo.Code.Data.Product.Nary.NonDependent.du_uncurry'8345'_170
         (coe
            MAlonzo.Code.Data.List.Base.du_length_268
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Derive.d_getCodPi_8
                  (coe
                     MAlonzo.Code.Agda.Builtin.Reflection.C_pi_202
                     (coe
                        MAlonzo.Code.Agda.Builtin.Reflection.C_arg_98
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_arg'45'info_82
                           (coe MAlonzo.Code.Agda.Builtin.Reflection.C_visible_50)
                           (coe
                              MAlonzo.Code.Agda.Builtin.Reflection.C_modality_74
                              (coe MAlonzo.Code.Agda.Builtin.Reflection.C_relevant_58)
                              (coe MAlonzo.Code.Agda.Builtin.Reflection.C_quantity'45'ω_66)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_def_184
                           (coe
                              (MAlonzo.RTE.QName
                                 (190 :: Integer) (1789989497608360366 :: Integer)
                                 "Ledger.Conway.Specification.PParams.Acnt"
                                 (MAlonzo.RTE.Fixity MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                           (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.Reflection.C_abs_122
                        (coe ("r" :: Data.Text.Text))
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_def_184
                           (coe
                              (MAlonzo.RTE.QName
                                 (6 :: Integer) (14798748958053396954 :: Integer)
                                 "Ledger.Prelude.Base.Coin"
                                 (MAlonzo.RTE.Fixity MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                           (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Derive.d_getCodPi_8
                     (coe
                        MAlonzo.Code.Agda.Builtin.Reflection.C_pi_202
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_arg_98
                           (coe
                              MAlonzo.Code.Agda.Builtin.Reflection.C_arg'45'info_82
                              (coe MAlonzo.Code.Agda.Builtin.Reflection.C_visible_50)
                              (coe
                                 MAlonzo.Code.Agda.Builtin.Reflection.C_modality_74
                                 (coe MAlonzo.Code.Agda.Builtin.Reflection.C_relevant_58)
                                 (coe MAlonzo.Code.Agda.Builtin.Reflection.C_quantity'45'ω_66)))
                           (coe
                              MAlonzo.Code.Agda.Builtin.Reflection.C_def_184
                              (coe
                                 (MAlonzo.RTE.QName
                                    (190 :: Integer) (1789989497608360366 :: Integer)
                                    "Ledger.Conway.Specification.PParams.Acnt"
                                    (MAlonzo.RTE.Fixity
                                       MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                              (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_abs_122
                           (coe ("r" :: Data.Text.Text))
                           (coe
                              MAlonzo.Code.Agda.Builtin.Reflection.C_def_184
                              (coe
                                 (MAlonzo.RTE.QName
                                    (6 :: Integer) (14798748958053396954 :: Integer)
                                    "Ledger.Prelude.Base.Coin"
                                    (MAlonzo.RTE.Fixity
                                       MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                              (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
                  (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16))))
         (coe C_'10214'_'44'_'10215''7491'_200))
-- Ledger.Conway.Specification.PParams.PParamGroup
d_PParamGroup_208 a0 a1 a2 = ()
data T_PParamGroup_208
  = C_NetworkGroup_210 | C_EconomicGroup_212 | C_TechnicalGroup_214 |
    C_GovernanceGroup_216 | C_SecurityGroup_218
-- Ledger.Conway.Specification.PParams.DrepThresholds
d_DrepThresholds_220 a0 a1 a2 = ()
data T_DrepThresholds_220
  = C_constructor_262 MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
-- Ledger.Conway.Specification.PParams.DrepThresholds.P1
d_P1_242 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P1_242 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P2a
d_P2a_244 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P2a_244 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P2b
d_P2b_246 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P2b_246 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P3
d_P3_248 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P3_248 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P4
d_P4_250 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P4_250 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P5a
d_P5a_252 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P5a_252 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P5b
d_P5b_254 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P5b_254 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v7
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P5c
d_P5c_256 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P5c_256 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v8
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P5d
d_P5d_258 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P5d_258 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v9
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.DrepThresholds.P6
d_P6_260 ::
  T_DrepThresholds_220 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_P6_260 v0
  = case coe v0 of
      C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 -> coe v10
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PoolThresholds
d_PoolThresholds_264 a0 a1 a2 = ()
data T_PoolThresholds_264
  = C_constructor_286 MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6
-- Ledger.Conway.Specification.PParams.PoolThresholds.Q1
d_Q1_276 ::
  T_PoolThresholds_264 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_Q1_276 v0
  = case coe v0 of
      C_constructor_286 v1 v2 v3 v4 v5 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PoolThresholds.Q2a
d_Q2a_278 ::
  T_PoolThresholds_264 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_Q2a_278 v0
  = case coe v0 of
      C_constructor_286 v1 v2 v3 v4 v5 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PoolThresholds.Q2b
d_Q2b_280 ::
  T_PoolThresholds_264 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_Q2b_280 v0
  = case coe v0 of
      C_constructor_286 v1 v2 v3 v4 v5 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PoolThresholds.Q4
d_Q4_282 ::
  T_PoolThresholds_264 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_Q4_282 v0
  = case coe v0 of
      C_constructor_286 v1 v2 v3 v4 v5 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PoolThresholds.Q5
d_Q5_284 ::
  T_PoolThresholds_264 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_Q5_284 v0
  = case coe v0 of
      C_constructor_286 v1 v2 v3 v4 v5 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams
d_PParams_288 a0 a1 a2 = ()
data T_PParams_288
  = C_constructor_436 Integer Integer Integer AgdaAny AgdaAny Integer
                      Integer MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 Integer Integer
                      Integer Integer Integer
                      MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
                      MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 Integer AgdaAny
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6 Integer Integer
                      MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6 Integer AgdaAny Integer
                      MAlonzo.Code.Data.Rational.Base.T_ℚ_6 Integer
                      MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
                      T_PoolThresholds_264 T_DrepThresholds_220 Integer Integer Integer
                      Integer Integer AgdaAny
-- Ledger.Conway.Specification.PParams.PParams.maxBlockSize
d_maxBlockSize_362 :: T_PParams_288 -> Integer
d_maxBlockSize_362 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxTxSize
d_maxTxSize_364 :: T_PParams_288 -> Integer
d_maxTxSize_364 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxHeaderSize
d_maxHeaderSize_366 :: T_PParams_288 -> Integer
d_maxHeaderSize_366 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxTxExUnits
d_maxTxExUnits_368 :: T_PParams_288 -> AgdaAny
d_maxTxExUnits_368 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxBlockExUnits
d_maxBlockExUnits_370 :: T_PParams_288 -> AgdaAny
d_maxBlockExUnits_370 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxValSize
d_maxValSize_372 :: T_PParams_288 -> Integer
d_maxValSize_372 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxCollateralInputs
d_maxCollateralInputs_374 :: T_PParams_288 -> Integer
d_maxCollateralInputs_374 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v7
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.pv
d_pv_376 :: T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_376 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v8
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.a
d_a_378 :: T_PParams_288 -> Integer
d_a_378 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v9
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.b
d_b_380 :: T_PParams_288 -> Integer
d_b_380 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v10
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.keyDeposit
d_keyDeposit_382 :: T_PParams_288 -> Integer
d_keyDeposit_382 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v11
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.poolDeposit
d_poolDeposit_384 :: T_PParams_288 -> Integer
d_poolDeposit_384 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v12
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.minPoolCost
d_minPoolCost_386 :: T_PParams_288 -> Integer
d_minPoolCost_386 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v13
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.monetaryExpansion
d_monetaryExpansion_388 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_388 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v14
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.treasuryCut
d_treasuryCut_390 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_390 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v15
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.coinsPerUTxOByte
d_coinsPerUTxOByte_392 :: T_PParams_288 -> Integer
d_coinsPerUTxOByte_392 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v16
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.prices
d_prices_394 :: T_PParams_288 -> AgdaAny
d_prices_394 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v17
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_396 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_396 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v18
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_398 :: T_PParams_288 -> Integer
d_maxRefScriptSizePerTx_398 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v19
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_400 :: T_PParams_288 -> Integer
d_maxRefScriptSizePerBlock_400 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v20
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.refScriptCostStride
d_refScriptCostStride_402 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_402 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v21
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.refScriptCostMultiplier
d_refScriptCostMultiplier_404 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_404 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v22
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.minUTxOValue
d_minUTxOValue_406 :: T_PParams_288 -> Integer
d_minUTxOValue_406 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v23
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.Emax
d_Emax_408 :: T_PParams_288 -> AgdaAny
d_Emax_408 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v24
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.nopt
d_nopt_410 :: T_PParams_288 -> Integer
d_nopt_410 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v25
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.a0
d_a0_412 :: T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_412 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v26
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.collateralPercentage
d_collateralPercentage_414 :: T_PParams_288 -> Integer
d_collateralPercentage_414 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v27
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.costmdlsAssoc
d_costmdlsAssoc_416 ::
  T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdlsAssoc_416 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v28
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.poolThresholds
d_poolThresholds_418 :: T_PParams_288 -> T_PoolThresholds_264
d_poolThresholds_418 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v29
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.drepThresholds
d_drepThresholds_420 :: T_PParams_288 -> T_DrepThresholds_220
d_drepThresholds_420 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v30
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.ccMinSize
d_ccMinSize_422 :: T_PParams_288 -> Integer
d_ccMinSize_422 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v31
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.ccMaxTermLength
d_ccMaxTermLength_424 :: T_PParams_288 -> Integer
d_ccMaxTermLength_424 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v32
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.govActionLifetime
d_govActionLifetime_426 :: T_PParams_288 -> Integer
d_govActionLifetime_426 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v33
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.govActionDeposit
d_govActionDeposit_428 :: T_PParams_288 -> Integer
d_govActionDeposit_428 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v34
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.drepDeposit
d_drepDeposit_430 :: T_PParams_288 -> Integer
d_drepDeposit_430 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v35
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.drepActivity
d_drepActivity_432 :: T_PParams_288 -> AgdaAny
d_drepActivity_432 v0
  = case coe v0 of
      C_constructor_436 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v36
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParams.costmdls
d_costmdls_434 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_costmdls_434 ~v0 ~v1 v2 v3 = du_costmdls_434 v2 v3
du_costmdls_434 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_costmdls_434 v0 v1
  = coe
      MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
      (coe
         MAlonzo.Code.Axiom.Set.d_th_1516
         (coe
            MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'Language_234
         (coe
            MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
            (coe v0)))
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
         (coe d_costmdlsAssoc_416 (coe v1)))
-- Ledger.Conway.Specification.PParams.HasPParams
d_HasPParams_442 a0 a1 a2 a3 a4 = ()
newtype T_HasPParams_442
  = C_constructor_452 (AgdaAny -> T_PParams_288)
-- Ledger.Conway.Specification.PParams.HasPParams.PParamsOf
d_PParamsOf_450 :: T_HasPParams_442 -> AgdaAny -> T_PParams_288
d_PParamsOf_450 v0
  = case coe v0 of
      C_constructor_452 v1 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams._.PParamsOf
d_PParamsOf_456 :: T_HasPParams_442 -> AgdaAny -> T_PParams_288
d_PParamsOf_456 v0 = coe d_PParamsOf_450 (coe v0)
-- Ledger.Conway.Specification.PParams.HasCCMaxTermLength
d_HasCCMaxTermLength_462 a0 a1 a2 a3 a4 = ()
newtype T_HasCCMaxTermLength_462
  = C_constructor_472 (AgdaAny -> Integer)
-- Ledger.Conway.Specification.PParams.HasCCMaxTermLength.CCMaxTermLengthOf
d_CCMaxTermLengthOf_470 ::
  T_HasCCMaxTermLength_462 -> AgdaAny -> Integer
d_CCMaxTermLengthOf_470 v0
  = case coe v0 of
      C_constructor_472 v1 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams._.CCMaxTermLengthOf
d_CCMaxTermLengthOf_476 ::
  T_HasCCMaxTermLength_462 -> AgdaAny -> Integer
d_CCMaxTermLengthOf_476 v0 = coe d_CCMaxTermLengthOf_470 (coe v0)
-- Ledger.Conway.Specification.PParams.positivePParams
d_positivePParams_478 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> [Integer]
d_positivePParams_478 ~v0 ~v1 ~v2 v3 = du_positivePParams_478 v3
du_positivePParams_478 :: T_PParams_288 -> [Integer]
du_positivePParams_478 v0
  = coe
      MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
      (coe d_maxBlockSize_362 (coe v0))
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe d_maxTxSize_364 (coe v0))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe d_maxHeaderSize_366 (coe v0))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe d_maxValSize_372 (coe v0))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe d_coinsPerUTxOByte_392 (coe v0))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe d_poolDeposit_384 (coe v0))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe d_collateralPercentage_414 (coe v0))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe d_ccMaxTermLength_424 (coe v0))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe d_govActionLifetime_426 (coe v0))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe d_govActionDeposit_428 (coe v0))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                    (coe d_drepDeposit_430 (coe v0))
                                    (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))))
-- Ledger.Conway.Specification.PParams._._.Emax
d_Emax_488 :: T_PParams_288 -> AgdaAny
d_Emax_488 v0 = coe d_Emax_408 (coe v0)
-- Ledger.Conway.Specification.PParams._._.a
d_a_490 :: T_PParams_288 -> Integer
d_a_490 v0 = coe d_a_378 (coe v0)
-- Ledger.Conway.Specification.PParams._._.a0
d_a0_492 :: T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_492 v0 = coe d_a0_412 (coe v0)
-- Ledger.Conway.Specification.PParams._._.b
d_b_494 :: T_PParams_288 -> Integer
d_b_494 v0 = coe d_b_380 (coe v0)
-- Ledger.Conway.Specification.PParams._._.ccMaxTermLength
d_ccMaxTermLength_496 :: T_PParams_288 -> Integer
d_ccMaxTermLength_496 v0 = coe d_ccMaxTermLength_424 (coe v0)
-- Ledger.Conway.Specification.PParams._._.ccMinSize
d_ccMinSize_498 :: T_PParams_288 -> Integer
d_ccMinSize_498 v0 = coe d_ccMinSize_422 (coe v0)
-- Ledger.Conway.Specification.PParams._._.coinsPerUTxOByte
d_coinsPerUTxOByte_500 :: T_PParams_288 -> Integer
d_coinsPerUTxOByte_500 v0 = coe d_coinsPerUTxOByte_392 (coe v0)
-- Ledger.Conway.Specification.PParams._._.collateralPercentage
d_collateralPercentage_502 :: T_PParams_288 -> Integer
d_collateralPercentage_502 v0
  = coe d_collateralPercentage_414 (coe v0)
-- Ledger.Conway.Specification.PParams._._.costmdls
d_costmdls_504 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_costmdls_504 ~v0 ~v1 v2 v3 = du_costmdls_504 v2 v3
du_costmdls_504 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_costmdls_504 v0 v1 = coe du_costmdls_434 (coe v0) (coe v1)
-- Ledger.Conway.Specification.PParams._._.costmdlsAssoc
d_costmdlsAssoc_506 ::
  T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdlsAssoc_506 v0 = coe d_costmdlsAssoc_416 (coe v0)
-- Ledger.Conway.Specification.PParams._._.drepActivity
d_drepActivity_508 :: T_PParams_288 -> AgdaAny
d_drepActivity_508 v0 = coe d_drepActivity_432 (coe v0)
-- Ledger.Conway.Specification.PParams._._.drepDeposit
d_drepDeposit_510 :: T_PParams_288 -> Integer
d_drepDeposit_510 v0 = coe d_drepDeposit_430 (coe v0)
-- Ledger.Conway.Specification.PParams._._.drepThresholds
d_drepThresholds_512 :: T_PParams_288 -> T_DrepThresholds_220
d_drepThresholds_512 v0 = coe d_drepThresholds_420 (coe v0)
-- Ledger.Conway.Specification.PParams._._.govActionDeposit
d_govActionDeposit_514 :: T_PParams_288 -> Integer
d_govActionDeposit_514 v0 = coe d_govActionDeposit_428 (coe v0)
-- Ledger.Conway.Specification.PParams._._.govActionLifetime
d_govActionLifetime_516 :: T_PParams_288 -> Integer
d_govActionLifetime_516 v0 = coe d_govActionLifetime_426 (coe v0)
-- Ledger.Conway.Specification.PParams._._.keyDeposit
d_keyDeposit_518 :: T_PParams_288 -> Integer
d_keyDeposit_518 v0 = coe d_keyDeposit_382 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxBlockExUnits
d_maxBlockExUnits_520 :: T_PParams_288 -> AgdaAny
d_maxBlockExUnits_520 v0 = coe d_maxBlockExUnits_370 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxBlockSize
d_maxBlockSize_522 :: T_PParams_288 -> Integer
d_maxBlockSize_522 v0 = coe d_maxBlockSize_362 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxCollateralInputs
d_maxCollateralInputs_524 :: T_PParams_288 -> Integer
d_maxCollateralInputs_524 v0
  = coe d_maxCollateralInputs_374 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxHeaderSize
d_maxHeaderSize_526 :: T_PParams_288 -> Integer
d_maxHeaderSize_526 v0 = coe d_maxHeaderSize_366 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_528 :: T_PParams_288 -> Integer
d_maxRefScriptSizePerBlock_528 v0
  = coe d_maxRefScriptSizePerBlock_400 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_530 :: T_PParams_288 -> Integer
d_maxRefScriptSizePerTx_530 v0
  = coe d_maxRefScriptSizePerTx_398 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxTxExUnits
d_maxTxExUnits_532 :: T_PParams_288 -> AgdaAny
d_maxTxExUnits_532 v0 = coe d_maxTxExUnits_368 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxTxSize
d_maxTxSize_534 :: T_PParams_288 -> Integer
d_maxTxSize_534 v0 = coe d_maxTxSize_364 (coe v0)
-- Ledger.Conway.Specification.PParams._._.maxValSize
d_maxValSize_536 :: T_PParams_288 -> Integer
d_maxValSize_536 v0 = coe d_maxValSize_372 (coe v0)
-- Ledger.Conway.Specification.PParams._._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_538 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_538 v0
  = coe d_minFeeRefScriptCoinsPerByte_396 (coe v0)
-- Ledger.Conway.Specification.PParams._._.minPoolCost
d_minPoolCost_540 :: T_PParams_288 -> Integer
d_minPoolCost_540 v0 = coe d_minPoolCost_386 (coe v0)
-- Ledger.Conway.Specification.PParams._._.minUTxOValue
d_minUTxOValue_542 :: T_PParams_288 -> Integer
d_minUTxOValue_542 v0 = coe d_minUTxOValue_406 (coe v0)
-- Ledger.Conway.Specification.PParams._._.monetaryExpansion
d_monetaryExpansion_544 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_544 v0 = coe d_monetaryExpansion_388 (coe v0)
-- Ledger.Conway.Specification.PParams._._.nopt
d_nopt_546 :: T_PParams_288 -> Integer
d_nopt_546 v0 = coe d_nopt_410 (coe v0)
-- Ledger.Conway.Specification.PParams._._.poolDeposit
d_poolDeposit_548 :: T_PParams_288 -> Integer
d_poolDeposit_548 v0 = coe d_poolDeposit_384 (coe v0)
-- Ledger.Conway.Specification.PParams._._.poolThresholds
d_poolThresholds_550 :: T_PParams_288 -> T_PoolThresholds_264
d_poolThresholds_550 v0 = coe d_poolThresholds_418 (coe v0)
-- Ledger.Conway.Specification.PParams._._.prices
d_prices_552 :: T_PParams_288 -> AgdaAny
d_prices_552 v0 = coe d_prices_394 (coe v0)
-- Ledger.Conway.Specification.PParams._._.pv
d_pv_554 :: T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_554 v0 = coe d_pv_376 (coe v0)
-- Ledger.Conway.Specification.PParams._._.refScriptCostMultiplier
d_refScriptCostMultiplier_556 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_556 v0
  = coe d_refScriptCostMultiplier_404 (coe v0)
-- Ledger.Conway.Specification.PParams._._.refScriptCostStride
d_refScriptCostStride_558 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_558 v0
  = coe d_refScriptCostStride_402 (coe v0)
-- Ledger.Conway.Specification.PParams._._.treasuryCut
d_treasuryCut_560 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_560 v0 = coe d_treasuryCut_390 (coe v0)
-- Ledger.Conway.Specification.PParams.paramsWellFormed
d_paramsWellFormed_562 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> ()
d_paramsWellFormed_562 = erased
-- Ledger.Conway.Specification.PParams.paramsWF-elim
d_paramsWF'45'elim_570 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 ->
  (MAlonzo.Code.Data.List.Relation.Unary.Any.T_Any_34 ->
   MAlonzo.Code.Data.Irrelevant.T_Irrelevant_20) ->
  Integer ->
  MAlonzo.Code.Data.List.Relation.Unary.Any.T_Any_34 ->
  MAlonzo.Code.Data.Nat.Base.T__'8804'__22
d_paramsWF'45'elim_570 ~v0 ~v1 ~v2 ~v3 ~v4 v5 ~v6
  = du_paramsWF'45'elim_570 v5
du_paramsWF'45'elim_570 ::
  Integer -> MAlonzo.Code.Data.Nat.Base.T__'8804'__22
du_paramsWF'45'elim_570 v0
  = case coe v0 of
      0 -> coe MAlonzo.Code.Data.Empty.du_'8869''45'elim_12
      _ -> coe
             MAlonzo.Code.Data.Nat.Base.C_s'8804's_34
             (coe MAlonzo.Code.Data.Nat.Base.C_z'8804'n_26)
-- Ledger.Conway.Specification.PParams.DecEq-DrepThresholds
d_DecEq'45'DrepThresholds_590 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'DrepThresholds_590 ~v0 ~v1 ~v2
  = du_DecEq'45'DrepThresholds_590
du_DecEq'45'DrepThresholds_590 ::
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'DrepThresholds_590
  = coe
      MAlonzo.Code.Class.DecEq.Core.C_constructor_26
      (coe
         (\ v0 ->
            case coe v0 of
              C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10
                -> coe
                     (\ v11 ->
                        case coe v11 of
                          C_constructor_262 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21
                            -> let v22
                                     = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                         (coe v1) (coe v12) in
                               coe
                                 (case coe v22 of
                                    MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v23 v24
                                      -> if coe v23
                                           then let v25
                                                      = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                          (coe v2) (coe v13) in
                                                coe
                                                  (case coe v25 of
                                                     MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v26 v27
                                                       -> if coe v26
                                                            then let v28
                                                                       = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                           (coe v3) (coe v14) in
                                                                 coe
                                                                   (case coe v28 of
                                                                      MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v29 v30
                                                                        -> if coe v29
                                                                             then let v31
                                                                                        = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                            (coe v4)
                                                                                            (coe
                                                                                               v15) in
                                                                                  coe
                                                                                    (case coe v31 of
                                                                                       MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v32 v33
                                                                                         -> if coe
                                                                                                 v32
                                                                                              then let v34
                                                                                                         = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                             (coe
                                                                                                                v5)
                                                                                                             (coe
                                                                                                                v16) in
                                                                                                   coe
                                                                                                     (case coe
                                                                                                             v34 of
                                                                                                        MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v35 v36
                                                                                                          -> if coe
                                                                                                                  v35
                                                                                                               then let v37
                                                                                                                          = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                                              (coe
                                                                                                                                 v6)
                                                                                                                              (coe
                                                                                                                                 v17) in
                                                                                                                    coe
                                                                                                                      (case coe
                                                                                                                              v37 of
                                                                                                                         MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v38 v39
                                                                                                                           -> if coe
                                                                                                                                   v38
                                                                                                                                then let v40
                                                                                                                                           = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                                                               (coe
                                                                                                                                                  v7)
                                                                                                                                               (coe
                                                                                                                                                  v18) in
                                                                                                                                     coe
                                                                                                                                       (case coe
                                                                                                                                               v40 of
                                                                                                                                          MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v41 v42
                                                                                                                                            -> if coe
                                                                                                                                                    v41
                                                                                                                                                 then let v43
                                                                                                                                                            = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                                                                                (coe
                                                                                                                                                                   v8)
                                                                                                                                                                (coe
                                                                                                                                                                   v19) in
                                                                                                                                                      coe
                                                                                                                                                        (case coe
                                                                                                                                                                v43 of
                                                                                                                                                           MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v44 v45
                                                                                                                                                             -> if coe
                                                                                                                                                                     v44
                                                                                                                                                                  then let v46
                                                                                                                                                                             = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                                                                                                 (coe
                                                                                                                                                                                    v9)
                                                                                                                                                                                 (coe
                                                                                                                                                                                    v20) in
                                                                                                                                                                       coe
                                                                                                                                                                         (case coe
                                                                                                                                                                                 v46 of
                                                                                                                                                                            MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v47 v48
                                                                                                                                                                              -> if coe
                                                                                                                                                                                      v47
                                                                                                                                                                                   then let v49
                                                                                                                                                                                              = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                                                                                                                  (coe
                                                                                                                                                                                                     v10)
                                                                                                                                                                                                  (coe
                                                                                                                                                                                                     v21) in
                                                                                                                                                                                        coe
                                                                                                                                                                                          (case coe
                                                                                                                                                                                                  v49 of
                                                                                                                                                                                             MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v50 v51
                                                                                                                                                                                               -> if coe
                                                                                                                                                                                                       v50
                                                                                                                                                                                                    then coe
                                                                                                                                                                                                           MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                                                                                           (coe
                                                                                                                                                                                                              v50)
                                                                                                                                                                                                           (coe
                                                                                                                                                                                                              MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22
                                                                                                                                                                                                              erased)
                                                                                                                                                                                                    else coe
                                                                                                                                                                                                           MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                                                                                           (coe
                                                                                                                                                                                                              v50)
                                                                                                                                                                                                           (coe
                                                                                                                                                                                                              MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                                                                                                             _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                                                                                                                   else coe
                                                                                                                                                                                          MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                                                                          (coe
                                                                                                                                                                                             v47)
                                                                                                                                                                                          (coe
                                                                                                                                                                                             MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                                                                                            _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                                                                                                  else coe
                                                                                                                                                                         MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                                                         (coe
                                                                                                                                                                            v44)
                                                                                                                                                                         (coe
                                                                                                                                                                            MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                                                                           _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                                                                                 else coe
                                                                                                                                                        MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                                        (coe
                                                                                                                                                           v41)
                                                                                                                                                        (coe
                                                                                                                                                           MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                                                          _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                                                                else coe
                                                                                                                                       MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                                       (coe
                                                                                                                                          v38)
                                                                                                                                       (coe
                                                                                                                                          MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                                         _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                                               else coe
                                                                                                                      MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                      (coe
                                                                                                                         v35)
                                                                                                                      (coe
                                                                                                                         MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                        _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                              else coe
                                                                                                     MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                     (coe
                                                                                                        v32)
                                                                                                     (coe
                                                                                                        MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                       _ -> MAlonzo.RTE.mazUnreachableError)
                                                                             else coe
                                                                                    MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                    (coe v29)
                                                                                    (coe
                                                                                       MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                      _ -> MAlonzo.RTE.mazUnreachableError)
                                                            else coe
                                                                   MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                   (coe v26)
                                                                   (coe
                                                                      MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                     _ -> MAlonzo.RTE.mazUnreachableError)
                                           else coe
                                                  MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                  (coe v23)
                                                  (coe
                                                     MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                    _ -> MAlonzo.RTE.mazUnreachableError)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.DecEq-PoolThresholds
d_DecEq'45'PoolThresholds_592 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'PoolThresholds_592 ~v0 ~v1 ~v2
  = du_DecEq'45'PoolThresholds_592
du_DecEq'45'PoolThresholds_592 ::
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'PoolThresholds_592
  = coe
      MAlonzo.Code.Class.DecEq.Core.C_constructor_26
      (coe
         (\ v0 ->
            case coe v0 of
              C_constructor_286 v1 v2 v3 v4 v5
                -> coe
                     (\ v6 ->
                        case coe v6 of
                          C_constructor_286 v7 v8 v9 v10 v11
                            -> let v12
                                     = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                         (coe v1) (coe v7) in
                               coe
                                 (case coe v12 of
                                    MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v13 v14
                                      -> if coe v13
                                           then let v15
                                                      = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                          (coe v2) (coe v8) in
                                                coe
                                                  (case coe v15 of
                                                     MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v16 v17
                                                       -> if coe v16
                                                            then let v18
                                                                       = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                           (coe v3) (coe v9) in
                                                                 coe
                                                                   (case coe v18 of
                                                                      MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v19 v20
                                                                        -> if coe v19
                                                                             then let v21
                                                                                        = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                            (coe v4)
                                                                                            (coe
                                                                                               v10) in
                                                                                  coe
                                                                                    (case coe v21 of
                                                                                       MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v22 v23
                                                                                         -> if coe
                                                                                                 v22
                                                                                              then let v24
                                                                                                         = MAlonzo.Code.Data.Rational.Properties.d__'8799'__3028
                                                                                                             (coe
                                                                                                                v5)
                                                                                                             (coe
                                                                                                                v11) in
                                                                                                   coe
                                                                                                     (case coe
                                                                                                             v24 of
                                                                                                        MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32 v25 v26
                                                                                                          -> if coe
                                                                                                                  v25
                                                                                                               then coe
                                                                                                                      MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                      (coe
                                                                                                                         v25)
                                                                                                                      (coe
                                                                                                                         MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22
                                                                                                                         erased)
                                                                                                               else coe
                                                                                                                      MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                                      (coe
                                                                                                                         v25)
                                                                                                                      (coe
                                                                                                                         MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                                        _ -> MAlonzo.RTE.mazUnreachableError)
                                                                                              else coe
                                                                                                     MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                                     (coe
                                                                                                        v22)
                                                                                                     (coe
                                                                                                        MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                                       _ -> MAlonzo.RTE.mazUnreachableError)
                                                                             else coe
                                                                                    MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                                    (coe v19)
                                                                                    (coe
                                                                                       MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                                      _ -> MAlonzo.RTE.mazUnreachableError)
                                                            else coe
                                                                   MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                                   (coe v16)
                                                                   (coe
                                                                      MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                                     _ -> MAlonzo.RTE.mazUnreachableError)
                                           else coe
                                                  MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                                  (coe v13)
                                                  (coe
                                                     MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                                    _ -> MAlonzo.RTE.mazUnreachableError)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.DecEq-PParams
d_DecEq'45'PParams_594 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'PParams_594 ~v0 v1 v2 = du_DecEq'45'PParams_594 v1 v2
du_DecEq'45'PParams_594 ::
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'PParams_594 v0 v1
  = coe
      MAlonzo.Code.QstdlibZ45Zmeta.Tactic.Derive.DecEqRecord.du_record'45'equality_24
      (coe
         MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45''215'_182
         (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
         (coe
            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
            (coe
               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
               MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
               (coe
                  MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                  (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'ExUnits_248
                     (coe
                        MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                        (coe v1)))
                  (coe
                     MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                     (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'ExUnits_248
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                           (coe v1)))
                     (coe
                        MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                        MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                        (coe
                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                           (coe
                              MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                              (coe
                                 MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                                 MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                 MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                              (coe
                                 MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                                 MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                 (coe
                                    MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                    erased MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                    (coe
                                       MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                       erased MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                       (coe
                                          MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                          erased MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                          (coe
                                             MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased
                                             () erased
                                             MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                             (coe
                                                MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 ()
                                                erased () erased
                                                (coe
                                                   MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                   (coe
                                                      MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34))
                                                (coe
                                                   MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 ()
                                                   erased () erased
                                                   (coe
                                                      MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                      (coe
                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34))
                                                   (coe
                                                      MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                      () erased () erased
                                                      MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                      (coe
                                                         MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                         () erased () erased
                                                         (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEQ'45'Prices_250
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                               (coe v1)))
                                                         (coe
                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                            () erased () erased
                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34
                                                            (coe
                                                               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                               () erased () erased
                                                               MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                               (coe
                                                                  MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                  () erased () erased
                                                                  MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                  (coe
                                                                     MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                     () erased () erased
                                                                     (coe
                                                                        MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                                        (coe
                                                                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                     (coe
                                                                        MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                        () erased () erased
                                                                        MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34
                                                                        (coe
                                                                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                           () erased () erased
                                                                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                           (coe
                                                                              MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                              () erased () erased
                                                                              (MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Epoch_82
                                                                                 (coe v0))
                                                                              (coe
                                                                                 MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                 () erased () erased
                                                                                 MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                 (coe
                                                                                    MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                    () erased ()
                                                                                    erased
                                                                                    MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34
                                                                                    (coe
                                                                                       MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                       () erased ()
                                                                                       erased
                                                                                       MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                          () erased
                                                                                          () erased
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Specification.Script.Base.du_DecEq'45'LanguageCostModels_450
                                                                                             (coe
                                                                                                v1))
                                                                                          (coe
                                                                                             MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                             ()
                                                                                             erased
                                                                                             ()
                                                                                             erased
                                                                                             (coe
                                                                                                du_DecEq'45'PoolThresholds_592)
                                                                                             (coe
                                                                                                MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                ()
                                                                                                erased
                                                                                                ()
                                                                                                erased
                                                                                                (coe
                                                                                                   du_DecEq'45'DrepThresholds_590)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                               ()
                                                                                                               erased
                                                                                                               ()
                                                                                                               erased
                                                                                                               MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                                                               (MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Epoch_82
                                                                                                                  (coe
                                                                                                                     v0)))))))))))))))))))))))))))))))))))))
      (coe
         (\ v2 ->
            coe
              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
              (coe d_maxBlockSize_362 (coe v2))
              (coe
                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                 (coe d_maxTxSize_364 (coe v2))
                 (coe
                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                    (coe d_maxHeaderSize_366 (coe v2))
                    (coe
                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                       (coe d_maxTxExUnits_368 (coe v2))
                       (coe
                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                          (coe d_maxBlockExUnits_370 (coe v2))
                          (coe
                             MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                             (coe d_maxValSize_372 (coe v2))
                             (coe
                                MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                (coe d_maxCollateralInputs_374 (coe v2))
                                (coe
                                   MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                   (coe d_pv_376 (coe v2))
                                   (coe
                                      MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                      (coe d_a_378 (coe v2))
                                      (coe
                                         MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                         (coe d_b_380 (coe v2))
                                         (coe
                                            MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                            (coe d_keyDeposit_382 (coe v2))
                                            (coe
                                               MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                               (coe d_poolDeposit_384 (coe v2))
                                               (coe
                                                  MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                  (coe d_minPoolCost_386 (coe v2))
                                                  (coe
                                                     MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                     (coe d_monetaryExpansion_388 (coe v2))
                                                     (coe
                                                        MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                        (coe d_treasuryCut_390 (coe v2))
                                                        (coe
                                                           MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                           (coe d_coinsPerUTxOByte_392 (coe v2))
                                                           (coe
                                                              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                              (coe d_prices_394 (coe v2))
                                                              (coe
                                                                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                 (coe
                                                                    d_minFeeRefScriptCoinsPerByte_396
                                                                    (coe v2))
                                                                 (coe
                                                                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                    (coe
                                                                       d_maxRefScriptSizePerTx_398
                                                                       (coe v2))
                                                                    (coe
                                                                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                       (coe
                                                                          d_maxRefScriptSizePerBlock_400
                                                                          (coe v2))
                                                                       (coe
                                                                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                          (coe
                                                                             d_refScriptCostStride_402
                                                                             (coe v2))
                                                                          (coe
                                                                             MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                             (coe
                                                                                d_refScriptCostMultiplier_404
                                                                                (coe v2))
                                                                             (coe
                                                                                MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                (coe
                                                                                   d_minUTxOValue_406
                                                                                   (coe v2))
                                                                                (coe
                                                                                   MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                   (coe
                                                                                      d_Emax_408
                                                                                      (coe v2))
                                                                                   (coe
                                                                                      MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                      (coe
                                                                                         d_nopt_410
                                                                                         (coe v2))
                                                                                      (coe
                                                                                         MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                         (coe
                                                                                            d_a0_412
                                                                                            (coe
                                                                                               v2))
                                                                                         (coe
                                                                                            MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                            (coe
                                                                                               d_collateralPercentage_414
                                                                                               (coe
                                                                                                  v2))
                                                                                            (coe
                                                                                               MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                               (coe
                                                                                                  d_costmdlsAssoc_416
                                                                                                  (coe
                                                                                                     v2))
                                                                                               (coe
                                                                                                  MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                  (coe
                                                                                                     d_poolThresholds_418
                                                                                                     (coe
                                                                                                        v2))
                                                                                                  (coe
                                                                                                     MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                     (coe
                                                                                                        d_drepThresholds_420
                                                                                                        (coe
                                                                                                           v2))
                                                                                                     (coe
                                                                                                        MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                        (coe
                                                                                                           d_ccMinSize_422
                                                                                                           (coe
                                                                                                              v2))
                                                                                                        (coe
                                                                                                           MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                           (coe
                                                                                                              d_ccMaxTermLength_424
                                                                                                              (coe
                                                                                                                 v2))
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                              (coe
                                                                                                                 d_govActionLifetime_426
                                                                                                                 (coe
                                                                                                                    v2))
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                                 (coe
                                                                                                                    d_govActionDeposit_428
                                                                                                                    (coe
                                                                                                                       v2))
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                                    (coe
                                                                                                                       d_drepDeposit_430
                                                                                                                       (coe
                                                                                                                          v2))
                                                                                                                    (coe
                                                                                                                       d_drepActivity_432
                                                                                                                       (coe
                                                                                                                          v2))))))))))))))))))))))))))))))))))))))
-- Ledger.Conway.Specification.PParams.DecEq-PParamGroup
d_DecEq'45'PParamGroup_596 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'PParamGroup_596 ~v0 ~v1 ~v2
  = du_DecEq'45'PParamGroup_596
du_DecEq'45'PParamGroup_596 ::
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'PParamGroup_596
  = coe
      MAlonzo.Code.Class.DecEq.Core.C_constructor_26
      (coe
         (\ v0 ->
            case coe v0 of
              C_NetworkGroup_210
                -> coe
                     (\ v1 ->
                        case coe v1 of
                          C_NetworkGroup_210
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22 erased)
                          C_EconomicGroup_212
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_TechnicalGroup_214
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_GovernanceGroup_216
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_SecurityGroup_218
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              C_EconomicGroup_212
                -> coe
                     (\ v1 ->
                        case coe v1 of
                          C_NetworkGroup_210
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_EconomicGroup_212
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22 erased)
                          C_TechnicalGroup_214
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_GovernanceGroup_216
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_SecurityGroup_218
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              C_TechnicalGroup_214
                -> coe
                     (\ v1 ->
                        case coe v1 of
                          C_NetworkGroup_210
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_EconomicGroup_212
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_TechnicalGroup_214
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22 erased)
                          C_GovernanceGroup_216
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_SecurityGroup_218
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              C_GovernanceGroup_216
                -> coe
                     (\ v1 ->
                        case coe v1 of
                          C_NetworkGroup_210
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_EconomicGroup_212
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_TechnicalGroup_214
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_GovernanceGroup_216
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22 erased)
                          C_SecurityGroup_218
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              C_SecurityGroup_218
                -> coe
                     (\ v1 ->
                        case coe v1 of
                          C_NetworkGroup_210
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_EconomicGroup_212
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_TechnicalGroup_214
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_GovernanceGroup_216
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26)
                          C_SecurityGroup_218
                            -> coe
                                 MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
                                 (coe MAlonzo.Code.Agda.Builtin.Bool.C_true_10)
                                 (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'696'_22 erased)
                          _ -> MAlonzo.RTE.mazUnreachableError)
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.Show-DrepThresholds
d_Show'45'DrepThresholds_598 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.Show.Core.T_Show_10
d_Show'45'DrepThresholds_598 ~v0 ~v1 ~v2
  = du_Show'45'DrepThresholds_598
du_Show'45'DrepThresholds_598 ::
  MAlonzo.Code.Class.Show.Core.T_Show_10
du_Show'45'DrepThresholds_598
  = coe
      MAlonzo.Code.Class.Show.Core.C_mkShow_18
      (coe
         (\ v0 ->
            case coe v0 of
              C_constructor_262 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10
                -> coe
                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                     (coe
                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                        (coe
                           MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                           (coe
                              MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                              (coe
                                 MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                 (coe
                                    MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                    (coe
                                       MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                       (coe
                                          MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                          (coe
                                             MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                             (coe
                                                MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                (coe ("constructor" :: Data.Text.Text))
                                                (coe
                                                   MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                   (coe
                                                      MAlonzo.Code.Data.Rational.Show.d_show_6
                                                      (coe v1))))
                                             (coe
                                                MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                (coe
                                                   MAlonzo.Code.Data.Rational.Show.d_show_6
                                                   (coe v2))))
                                          (coe
                                             MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                             (coe
                                                MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v3))))
                                       (coe
                                          MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                          (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v4))))
                                    (coe
                                       MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                       (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v5))))
                                 (coe
                                    MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                    (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v6))))
                              (coe
                                 MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                 (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v7))))
                           (coe
                              MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                              (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v8))))
                        (coe
                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                           (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v9))))
                     (coe
                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                        (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v10)))
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.Show-PoolThresholds
d_Show'45'PoolThresholds_600 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.Show.Core.T_Show_10
d_Show'45'PoolThresholds_600 ~v0 ~v1 ~v2
  = du_Show'45'PoolThresholds_600
du_Show'45'PoolThresholds_600 ::
  MAlonzo.Code.Class.Show.Core.T_Show_10
du_Show'45'PoolThresholds_600
  = coe
      MAlonzo.Code.Class.Show.Core.C_mkShow_18
      (coe
         (\ v0 ->
            case coe v0 of
              C_constructor_286 v1 v2 v3 v4 v5
                -> coe
                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                     (coe
                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                        (coe
                           MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                           (coe
                              MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                              (coe
                                 MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                 (coe ("constructor" :: Data.Text.Text))
                                 (coe
                                    MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                    (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v1))))
                              (coe
                                 MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                 (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v2))))
                           (coe
                              MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                              (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v3))))
                        (coe
                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                           (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v4))))
                     (coe
                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                        (coe MAlonzo.Code.Data.Rational.Show.d_show_6 (coe v5)))
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.Show-PParams
d_Show'45'PParams_602 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.Show.Core.T_Show_10
d_Show'45'PParams_602 ~v0 v1 v2 = du_Show'45'PParams_602 v1 v2
du_Show'45'PParams_602 ::
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.Show.Core.T_Show_10
du_Show'45'PParams_602 v0 v1
  = coe
      MAlonzo.Code.Class.Show.Core.C_mkShow_18
      (coe
         (\ v2 ->
            case coe v2 of
              C_constructor_436 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36 v37 v38
                -> coe
                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                     (coe
                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                        (coe
                           MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                           (coe
                              MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                              (coe
                                 MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                 (coe
                                    MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                    (coe
                                       MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                       (coe
                                          MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                          (coe
                                             MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                             (coe
                                                MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                (coe
                                                   MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                   (coe
                                                      MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                      (coe
                                                         MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                         (coe
                                                            MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                            (coe
                                                               MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                               (coe
                                                                  MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                  (coe
                                                                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                     (coe
                                                                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                        (coe
                                                                           MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                           (coe
                                                                              MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                              (coe
                                                                                 MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                 (coe
                                                                                    MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                    (coe
                                                                                       MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                       (coe
                                                                                          MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                          (coe
                                                                                             MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                             (coe
                                                                                                MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                (coe
                                                                                                   MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                                                                              (coe
                                                                                                                                 ("constructor"
                                                                                                                                  ::
                                                                                                                                  Data.Text.Text))
                                                                                                                              (coe
                                                                                                                                 MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                                 (coe
                                                                                                                                    MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                                    v3)))
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                              (coe
                                                                                                                                 MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                                 v4)))
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                              v5)))
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Show.Core.d_show_16
                                                                                                                           (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_Show'45'ExUnits_252
                                                                                                                              (coe
                                                                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                                                                                 (coe
                                                                                                                                    v1)))
                                                                                                                           v6)))
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Show.Core.d_show_16
                                                                                                                        (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_Show'45'ExUnits_252
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                                                                              (coe
                                                                                                                                 v1)))
                                                                                                                        v7)))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                     v8)))
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                  v9)))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Data.String.Base.d_parens_46
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                     (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                                        (coe
                                                                                                                           v10)))
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                                                                                     (" , "
                                                                                                                      ::
                                                                                                                      Data.Text.Text)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                                        (MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30
                                                                                                                           (coe
                                                                                                                              v10))))))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                            v11)))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                         v12)))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                      v13)))
                                                                                             (coe
                                                                                                MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                                (coe
                                                                                                   MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                   v14)))
                                                                                          (coe
                                                                                             MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                             (coe
                                                                                                MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                                v15)))
                                                                                       (coe
                                                                                          MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                          (coe
                                                                                             MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Data.Refinement.Base.d_value_38
                                                                                                (coe
                                                                                                   v16)))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                       (coe
                                                                                          MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Data.Refinement.Base.d_value_38
                                                                                             (coe
                                                                                                v17)))))
                                                                                 (coe
                                                                                    MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                    (coe
                                                                                       MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                                       v18)))
                                                                              (coe
                                                                                 MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Show.Core.d_show_16
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_Show'45'Prices_254
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                                          (coe v1)))
                                                                                    v19)))
                                                                           (coe
                                                                              MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                              (coe
                                                                                 MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                                 (coe v20))))
                                                                        (coe
                                                                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                           (coe
                                                                              MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                              v21)))
                                                                     (coe
                                                                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                        (coe
                                                                           MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                           v22)))
                                                                  (coe
                                                                     MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                     (coe
                                                                        MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                        (MAlonzo.Code.Data.Refinement.Base.d_value_38
                                                                           (coe v23)))))
                                                               (coe
                                                                  MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                  (coe
                                                                     MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                     (coe v24))))
                                                            (coe
                                                               MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                               (coe
                                                                  MAlonzo.Code.Data.Nat.Show.d_show_56
                                                                  v25)))
                                                         (coe
                                                            MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                            (coe
                                                               MAlonzo.Code.Class.Show.Core.d_show_16
                                                               (MAlonzo.Code.Ledger.Core.Specification.Epoch.d_Show'45'Epoch_84
                                                                  (coe v0))
                                                               v26)))
                                                      (coe
                                                         MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                         (coe
                                                            MAlonzo.Code.Data.Nat.Show.d_show_56
                                                            v27)))
                                                   (coe
                                                      MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                      (coe
                                                         MAlonzo.Code.Data.Rational.Show.d_show_6
                                                         (coe v28))))
                                                (coe
                                                   MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                   (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v29)))
                                             (coe
                                                MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                (coe
                                                   MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                   (coe ("mkLanguageCostModels" :: Data.Text.Text))
                                                   (coe
                                                      MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                      (coe
                                                         MAlonzo.Code.Data.String.Base.d_braces_48
                                                         (coe
                                                            MAlonzo.Code.Data.String.Base.d_intersperse_30
                                                            (", " :: Data.Text.Text)
                                                            (coe
                                                               MAlonzo.Code.Data.List.Base.du_map_22
                                                               (coe
                                                                  MAlonzo.Code.Class.Show.Core.d_show_16
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Conway.Specification.Script.Base.du___454
                                                                     () erased () erased
                                                                     (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_Show'45'Language_240
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                           (coe v1)))
                                                                     (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_Show'45'CostModel_242
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                           (coe v1)))))
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                                                                  (coe v30)))))))))
                                          (coe
                                             MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                             (coe
                                                MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                (coe
                                                   MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                   (coe
                                                      MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                      (coe
                                                         MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                         (coe
                                                            MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                            (coe ("constructor" :: Data.Text.Text))
                                                            (coe
                                                               MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                               (coe
                                                                  MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                  (coe d_Q1_276 (coe v31)))))
                                                         (coe
                                                            MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                            (coe
                                                               MAlonzo.Code.Data.Rational.Show.d_show_6
                                                               (coe d_Q2a_278 (coe v31)))))
                                                      (coe
                                                         MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                         (coe
                                                            MAlonzo.Code.Data.Rational.Show.d_show_6
                                                            (coe d_Q2b_280 (coe v31)))))
                                                   (coe
                                                      MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                      (coe
                                                         MAlonzo.Code.Data.Rational.Show.d_show_6
                                                         (coe d_Q4_282 (coe v31)))))
                                                (coe
                                                   MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                   (coe
                                                      MAlonzo.Code.Data.Rational.Show.d_show_6
                                                      (coe d_Q5_284 (coe v31)))))))
                                       (coe
                                          MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                          (coe
                                             MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                             (coe
                                                MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                (coe
                                                   MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                   (coe
                                                      MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                      (coe
                                                         MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                         (coe
                                                            MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                            (coe
                                                               MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                               (coe
                                                                  MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                  (coe
                                                                     MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                     (coe
                                                                        MAlonzo.Code.Data.String.Base.d__'60''43''62'__50
                                                                        (coe
                                                                           ("constructor"
                                                                            ::
                                                                            Data.Text.Text))
                                                                        (coe
                                                                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                           (coe
                                                                              MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                              (coe
                                                                                 d_P1_242
                                                                                 (coe v32)))))
                                                                     (coe
                                                                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                        (coe
                                                                           MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                           (coe
                                                                              d_P2a_244
                                                                              (coe v32)))))
                                                                  (coe
                                                                     MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                     (coe
                                                                        MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                        (coe d_P2b_246 (coe v32)))))
                                                               (coe
                                                                  MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                                  (coe
                                                                     MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                     (coe d_P3_248 (coe v32)))))
                                                            (coe
                                                               MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                               (coe
                                                                  MAlonzo.Code.Data.Rational.Show.d_show_6
                                                                  (coe d_P4_250 (coe v32)))))
                                                         (coe
                                                            MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                            (coe
                                                               MAlonzo.Code.Data.Rational.Show.d_show_6
                                                               (coe d_P5a_252 (coe v32)))))
                                                      (coe
                                                         MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                         (coe
                                                            MAlonzo.Code.Data.Rational.Show.d_show_6
                                                            (coe d_P5b_254 (coe v32)))))
                                                   (coe
                                                      MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                      (coe
                                                         MAlonzo.Code.Data.Rational.Show.d_show_6
                                                         (coe d_P5c_256 (coe v32)))))
                                                (coe
                                                   MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                   (coe
                                                      MAlonzo.Code.Data.Rational.Show.d_show_6
                                                      (coe d_P5d_258 (coe v32)))))
                                             (coe
                                                MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                                (coe
                                                   MAlonzo.Code.Data.Rational.Show.d_show_6
                                                   (coe d_P6_260 (coe v32)))))))
                                    (coe
                                       MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                       (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v33)))
                                 (coe
                                    MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                    (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v34)))
                              (coe
                                 MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                                 (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v35)))
                           (coe
                              MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                              (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v36)))
                        (coe
                           MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                           (coe MAlonzo.Code.Data.Nat.Show.d_show_56 v37)))
                     (coe
                        MAlonzo.Code.Tactic.Derive.Show.d_wrapWithPars_48
                        (coe
                           MAlonzo.Code.Class.Show.Core.d_show_16
                           (MAlonzo.Code.Ledger.Core.Specification.Epoch.d_Show'45'Epoch_84
                              (coe v0))
                           v38))
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate
d_PParamsUpdate_606 a0 a1 a2 = ()
data T_PParamsUpdate_606
  = C_constructor_752 (Maybe Integer) (Maybe Integer) (Maybe Integer)
                      (Maybe Integer) (Maybe Integer) (Maybe AgdaAny) (Maybe AgdaAny)
                      (Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14) (Maybe Integer)
                      (Maybe Integer) (Maybe Integer) (Maybe Integer) (Maybe Integer)
                      (Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28)
                      (Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28)
                      (Maybe Integer) (Maybe AgdaAny)
                      (Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6) (Maybe Integer)
                      (Maybe Integer)
                      (Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28)
                      (Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6) (Maybe Integer)
                      (Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6) (Maybe AgdaAny)
                      (Maybe Integer) (Maybe Integer)
                      (Maybe
                         MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442)
                      (Maybe T_DrepThresholds_220) (Maybe T_PoolThresholds_264)
                      (Maybe Integer) (Maybe Integer) (Maybe Integer) (Maybe AgdaAny)
                      (Maybe Integer) (Maybe Integer)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxBlockSize
d_maxBlockSize_680 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_680 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxTxSize
d_maxTxSize_682 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_682 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxHeaderSize
d_maxHeaderSize_684 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_684 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxValSize
d_maxValSize_686 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_686 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxCollateralInputs
d_maxCollateralInputs_688 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_688 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxTxExUnits
d_maxTxExUnits_690 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_690 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxBlockExUnits
d_maxBlockExUnits_692 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_692 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v7
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.pv
d_pv_694 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_694 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v8
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.a
d_a_696 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_696 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v9
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.b
d_b_698 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_698 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v10
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.keyDeposit
d_keyDeposit_700 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_700 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v11
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.poolDeposit
d_poolDeposit_702 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_702 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v12
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.minPoolCost
d_minPoolCost_704 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_704 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v13
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.monetaryExpansion
d_monetaryExpansion_706 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_706 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v14
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.treasuryCut
d_treasuryCut_708 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_708 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v15
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.coinsPerUTxOByte
d_coinsPerUTxOByte_710 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_710 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v16
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.prices
d_prices_712 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_712 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v17
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_714 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_714 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v18
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_716 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_716 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v19
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_718 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_718 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v20
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.refScriptCostStride
d_refScriptCostStride_720 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_720 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v21
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.refScriptCostMultiplier
d_refScriptCostMultiplier_722 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_722 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v22
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.minUTxOValue
d_minUTxOValue_724 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_724 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v23
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.a0
d_a0_726 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_726 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v24
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.Emax
d_Emax_728 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_728 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v25
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.nopt
d_nopt_730 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_730 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v26
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.collateralPercentage
d_collateralPercentage_732 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_732 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v27
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.costmdls
d_costmdls_734 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_734 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v28
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.drepThresholds
d_drepThresholds_736 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_736 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v29
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.poolThresholds
d_poolThresholds_738 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_738 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v30
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.govActionLifetime
d_govActionLifetime_740 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_740 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v31
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.govActionDeposit
d_govActionDeposit_742 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_742 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v32
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.drepDeposit
d_drepDeposit_744 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_744 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v33
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.drepActivity
d_drepActivity_746 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_746 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v34
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.ccMinSize
d_ccMinSize_748 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_748 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v35
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.PParamsUpdate.ccMaxTermLength
d_ccMaxTermLength_750 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_750 v0
  = case coe v0 of
      C_constructor_752 v1 v2 v3 v4 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36
        -> coe v36
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.paramsUpdateWellFormed
d_paramsUpdateWellFormed_754 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> ()
d_paramsUpdateWellFormed_754 = erased
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.Emax
d_Emax_764 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_764 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.a
d_a_766 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_766 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.a0
d_a0_768 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_768 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.b
d_b_770 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_770 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.ccMaxTermLength
d_ccMaxTermLength_772 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_772 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.ccMinSize
d_ccMinSize_774 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_774 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.coinsPerUTxOByte
d_coinsPerUTxOByte_776 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_776 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.collateralPercentage
d_collateralPercentage_778 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_778 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.costmdls
d_costmdls_780 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_780 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.drepActivity
d_drepActivity_782 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_782 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.drepDeposit
d_drepDeposit_784 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_784 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.drepThresholds
d_drepThresholds_786 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_786 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.govActionDeposit
d_govActionDeposit_788 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_788 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.govActionLifetime
d_govActionLifetime_790 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_790 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.keyDeposit
d_keyDeposit_792 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_792 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxBlockExUnits
d_maxBlockExUnits_794 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_794 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxBlockSize
d_maxBlockSize_796 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_796 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxCollateralInputs
d_maxCollateralInputs_798 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_798 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxHeaderSize
d_maxHeaderSize_800 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_800 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_802 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_802 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_804 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_804 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxTxExUnits
d_maxTxExUnits_806 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_806 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxTxSize
d_maxTxSize_808 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_808 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.maxValSize
d_maxValSize_810 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_810 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_812 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_812 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.minPoolCost
d_minPoolCost_814 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_814 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.minUTxOValue
d_minUTxOValue_816 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_816 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.monetaryExpansion
d_monetaryExpansion_818 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_818 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.nopt
d_nopt_820 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_820 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.poolDeposit
d_poolDeposit_822 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_822 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.poolThresholds
d_poolThresholds_824 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_824 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.prices
d_prices_826 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_826 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.pv
d_pv_828 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_828 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.refScriptCostMultiplier
d_refScriptCostMultiplier_830 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_830 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.refScriptCostStride
d_refScriptCostStride_832 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_832 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._.treasuryCut
d_treasuryCut_834 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_834 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.paramsUpdateWellFormed?
d_paramsUpdateWellFormed'63'_838 ::
  T_PParamsUpdate_606 ->
  MAlonzo.Code.Relation.Nullary.Decidable.Core.T_Dec_20
d_paramsUpdateWellFormed'63'_838 v0
  = coe
      MAlonzo.Code.Relation.Nullary.Decidable.Core.du__'8594''63'__106
      (coe
         MAlonzo.Code.Class.Decidable.Core.d_dec_16
         (coe
            MAlonzo.Code.Axiom.Set.du_Dec'45''8712'_1720
            (coe
               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8)
            (coe
               MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
               (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
            (coe
               MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 (coe (0 :: Integer)))
            (coe
               MAlonzo.Code.Axiom.Set.du_fromList_456
               (coe
                  MAlonzo.Code.Axiom.Set.d_th_1516
                  (coe
                     MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe d_maxBlockSize_680 (coe v0))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe d_maxTxSize_682 (coe v0))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe d_maxHeaderSize_684 (coe v0))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe d_maxValSize_686 (coe v0))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe d_coinsPerUTxOByte_710 (coe v0))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe d_poolDeposit_702 (coe v0))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                    (coe d_collateralPercentage_732 (coe v0))
                                    (coe
                                       MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                       (coe d_ccMaxTermLength_750 (coe v0))
                                       (coe
                                          MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                          (coe d_govActionLifetime_740 (coe v0))
                                          (coe
                                             MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                             (coe d_govActionDeposit_742 (coe v0))
                                             (coe
                                                MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                                (coe d_drepDeposit_744 (coe v0))
                                                (coe
                                                   MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))))))))
      (coe
         MAlonzo.Code.Relation.Nullary.Decidable.Core.C__because__32
         (coe MAlonzo.Code.Agda.Builtin.Bool.C_false_8)
         (coe MAlonzo.Code.Relation.Nullary.Reflects.C_of'8319'_26))
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiesNetworkGroup
d_modifiesNetworkGroup_842 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> Bool
d_modifiesNetworkGroup_842 ~v0 ~v1 ~v2 v3
  = du_modifiesNetworkGroup_842 v3
du_modifiesNetworkGroup_842 :: T_PParamsUpdate_606 -> Bool
du_modifiesNetworkGroup_842 v0
  = coe
      MAlonzo.Code.Data.Bool.ListAction.d_or_12
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe
            MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
            (coe d_maxBlockSize_680 (coe v0)))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
               (coe d_maxTxSize_682 (coe v0)))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                  (coe d_maxHeaderSize_684 (coe v0)))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                     (coe d_maxValSize_686 (coe v0)))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                        (coe d_maxCollateralInputs_688 (coe v0)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                           (coe d_maxTxExUnits_690 (coe v0)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe
                              MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                              (coe d_maxBlockExUnits_692 (coe v0)))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                 (coe d_pv_694 (coe v0)))
                              (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.Emax
d_Emax_848 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_848 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a
d_a_850 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_850 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a0
d_a0_852 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_852 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.b
d_b_854 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_854 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMaxTermLength
d_ccMaxTermLength_856 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_856 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMinSize
d_ccMinSize_858 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_858 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.coinsPerUTxOByte
d_coinsPerUTxOByte_860 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_860 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.collateralPercentage
d_collateralPercentage_862 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_862 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.costmdls
d_costmdls_864 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_864 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepActivity
d_drepActivity_866 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_866 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepDeposit
d_drepDeposit_868 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_868 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepThresholds
d_drepThresholds_870 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_870 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionDeposit
d_govActionDeposit_872 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_872 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionLifetime
d_govActionLifetime_874 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_874 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.keyDeposit
d_keyDeposit_876 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_876 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockExUnits
d_maxBlockExUnits_878 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_878 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockSize
d_maxBlockSize_880 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_880 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxCollateralInputs
d_maxCollateralInputs_882 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_882 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxHeaderSize
d_maxHeaderSize_884 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_884 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_886 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_886 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_888 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_888 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxExUnits
d_maxTxExUnits_890 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_890 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxSize
d_maxTxSize_892 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_892 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxValSize
d_maxValSize_894 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_894 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_896 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_896 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minPoolCost
d_minPoolCost_898 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_898 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minUTxOValue
d_minUTxOValue_900 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_900 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.monetaryExpansion
d_monetaryExpansion_902 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_902 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.nopt
d_nopt_904 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_904 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolDeposit
d_poolDeposit_906 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_906 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolThresholds
d_poolThresholds_908 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_908 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.prices
d_prices_910 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_910 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.pv
d_pv_912 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_912 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostMultiplier
d_refScriptCostMultiplier_914 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_914 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostStride
d_refScriptCostStride_916 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_916 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.treasuryCut
d_treasuryCut_918 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_918 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiesEconomicGroup
d_modifiesEconomicGroup_920 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> Bool
d_modifiesEconomicGroup_920 ~v0 ~v1 ~v2 v3
  = du_modifiesEconomicGroup_920 v3
du_modifiesEconomicGroup_920 :: T_PParamsUpdate_606 -> Bool
du_modifiesEconomicGroup_920 v0
  = coe
      MAlonzo.Code.Data.Bool.ListAction.d_or_12
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe
            MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
            (coe d_a_696 (coe v0)))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
               (coe d_b_698 (coe v0)))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                  (coe d_keyDeposit_700 (coe v0)))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                     (coe d_poolDeposit_702 (coe v0)))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                        (coe d_minPoolCost_704 (coe v0)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                           (coe d_monetaryExpansion_706 (coe v0)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe
                              MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                              (coe d_treasuryCut_708 (coe v0)))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                 (coe d_coinsPerUTxOByte_710 (coe v0)))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe
                                    MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                    (coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                    (coe
                                       MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                       (coe d_maxRefScriptSizePerTx_716 (coe v0)))
                                    (coe
                                       MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                       (coe
                                          MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                          (coe d_maxRefScriptSizePerBlock_718 (coe v0)))
                                       (coe
                                          MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                          (coe
                                             MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                             (coe d_refScriptCostStride_720 (coe v0)))
                                          (coe
                                             MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                             (coe
                                                MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                                (coe d_refScriptCostMultiplier_722 (coe v0)))
                                             (coe
                                                MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                                (coe
                                                   MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                                   (coe d_prices_712 (coe v0)))
                                                (coe
                                                   MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                                   (coe
                                                      MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                                      (coe d_minUTxOValue_724 (coe v0)))
                                                   (coe
                                                      MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16))))))))))))))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.Emax
d_Emax_926 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_926 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a
d_a_928 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_928 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a0
d_a0_930 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_930 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.b
d_b_932 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_932 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMaxTermLength
d_ccMaxTermLength_934 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_934 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMinSize
d_ccMinSize_936 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_936 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.coinsPerUTxOByte
d_coinsPerUTxOByte_938 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_938 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.collateralPercentage
d_collateralPercentage_940 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_940 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.costmdls
d_costmdls_942 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_942 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepActivity
d_drepActivity_944 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_944 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepDeposit
d_drepDeposit_946 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_946 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepThresholds
d_drepThresholds_948 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_948 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionDeposit
d_govActionDeposit_950 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_950 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionLifetime
d_govActionLifetime_952 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_952 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.keyDeposit
d_keyDeposit_954 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_954 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockExUnits
d_maxBlockExUnits_956 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_956 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockSize
d_maxBlockSize_958 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_958 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxCollateralInputs
d_maxCollateralInputs_960 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_960 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxHeaderSize
d_maxHeaderSize_962 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_962 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_964 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_964 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_966 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_966 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxExUnits
d_maxTxExUnits_968 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_968 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxSize
d_maxTxSize_970 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_970 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxValSize
d_maxValSize_972 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_972 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_974 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_974 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minPoolCost
d_minPoolCost_976 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_976 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minUTxOValue
d_minUTxOValue_978 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_978 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.monetaryExpansion
d_monetaryExpansion_980 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_980 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.nopt
d_nopt_982 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_982 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolDeposit
d_poolDeposit_984 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_984 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolThresholds
d_poolThresholds_986 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_986 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.prices
d_prices_988 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_988 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.pv
d_pv_990 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_990 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostMultiplier
d_refScriptCostMultiplier_992 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_992 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostStride
d_refScriptCostStride_994 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_994 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.treasuryCut
d_treasuryCut_996 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_996 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiesTechnicalGroup
d_modifiesTechnicalGroup_998 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> Bool
d_modifiesTechnicalGroup_998 ~v0 ~v1 ~v2 v3
  = du_modifiesTechnicalGroup_998 v3
du_modifiesTechnicalGroup_998 :: T_PParamsUpdate_606 -> Bool
du_modifiesTechnicalGroup_998 v0
  = coe
      MAlonzo.Code.Data.Bool.ListAction.d_or_12
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe
            MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
            (coe d_a0_726 (coe v0)))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
               (coe d_Emax_728 (coe v0)))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                  (coe d_nopt_730 (coe v0)))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                     (coe d_collateralPercentage_732 (coe v0)))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                        (coe d_costmdls_734 (coe v0)))
                     (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16))))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.Emax
d_Emax_1004 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_1004 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a
d_a_1006 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_1006 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a0
d_a0_1008 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_1008 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.b
d_b_1010 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_1010 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMaxTermLength
d_ccMaxTermLength_1012 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_1012 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMinSize
d_ccMinSize_1014 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_1014 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.coinsPerUTxOByte
d_coinsPerUTxOByte_1016 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_1016 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.collateralPercentage
d_collateralPercentage_1018 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_1018 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.costmdls
d_costmdls_1020 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_1020 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepActivity
d_drepActivity_1022 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_1022 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepDeposit
d_drepDeposit_1024 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_1024 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepThresholds
d_drepThresholds_1026 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_1026 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionDeposit
d_govActionDeposit_1028 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_1028 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionLifetime
d_govActionLifetime_1030 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_1030 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.keyDeposit
d_keyDeposit_1032 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_1032 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockExUnits
d_maxBlockExUnits_1034 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_1034 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockSize
d_maxBlockSize_1036 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_1036 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxCollateralInputs
d_maxCollateralInputs_1038 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_1038 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxHeaderSize
d_maxHeaderSize_1040 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_1040 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_1042 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_1042 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_1044 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_1044 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxExUnits
d_maxTxExUnits_1046 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_1046 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxSize
d_maxTxSize_1048 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_1048 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxValSize
d_maxValSize_1050 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_1050 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_1052 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_1052 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minPoolCost
d_minPoolCost_1054 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_1054 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minUTxOValue
d_minUTxOValue_1056 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_1056 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.monetaryExpansion
d_monetaryExpansion_1058 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_1058 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.nopt
d_nopt_1060 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_1060 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolDeposit
d_poolDeposit_1062 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_1062 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolThresholds
d_poolThresholds_1064 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_1064 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.prices
d_prices_1066 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_1066 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.pv
d_pv_1068 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_1068 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostMultiplier
d_refScriptCostMultiplier_1070 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_1070 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostStride
d_refScriptCostStride_1072 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_1072 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.treasuryCut
d_treasuryCut_1074 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_1074 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiesGovernanceGroup
d_modifiesGovernanceGroup_1076 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> Bool
d_modifiesGovernanceGroup_1076 ~v0 ~v1 ~v2 v3
  = du_modifiesGovernanceGroup_1076 v3
du_modifiesGovernanceGroup_1076 :: T_PParamsUpdate_606 -> Bool
du_modifiesGovernanceGroup_1076 v0
  = coe
      MAlonzo.Code.Data.Bool.ListAction.d_or_12
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe
            MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
            (coe d_drepThresholds_736 (coe v0)))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
               (coe d_poolThresholds_738 (coe v0)))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                  (coe d_govActionLifetime_740 (coe v0)))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                     (coe d_govActionDeposit_742 (coe v0)))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                        (coe d_drepDeposit_744 (coe v0)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                           (coe d_drepActivity_746 (coe v0)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe
                              MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                              (coe d_ccMinSize_748 (coe v0)))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                 (coe d_ccMaxTermLength_750 (coe v0)))
                              (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.Emax
d_Emax_1082 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_1082 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a
d_a_1084 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_1084 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a0
d_a0_1086 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_1086 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.b
d_b_1088 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_1088 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMaxTermLength
d_ccMaxTermLength_1090 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_1090 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMinSize
d_ccMinSize_1092 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_1092 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.coinsPerUTxOByte
d_coinsPerUTxOByte_1094 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_1094 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.collateralPercentage
d_collateralPercentage_1096 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_1096 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.costmdls
d_costmdls_1098 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_1098 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepActivity
d_drepActivity_1100 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_1100 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepDeposit
d_drepDeposit_1102 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_1102 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepThresholds
d_drepThresholds_1104 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_1104 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionDeposit
d_govActionDeposit_1106 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_1106 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionLifetime
d_govActionLifetime_1108 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_1108 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.keyDeposit
d_keyDeposit_1110 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_1110 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockExUnits
d_maxBlockExUnits_1112 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_1112 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockSize
d_maxBlockSize_1114 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_1114 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxCollateralInputs
d_maxCollateralInputs_1116 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_1116 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxHeaderSize
d_maxHeaderSize_1118 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_1118 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_1120 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_1120 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_1122 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_1122 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxExUnits
d_maxTxExUnits_1124 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_1124 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxSize
d_maxTxSize_1126 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_1126 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxValSize
d_maxValSize_1128 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_1128 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_1130 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_1130 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minPoolCost
d_minPoolCost_1132 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_1132 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minUTxOValue
d_minUTxOValue_1134 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_1134 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.monetaryExpansion
d_monetaryExpansion_1136 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_1136 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.nopt
d_nopt_1138 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_1138 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolDeposit
d_poolDeposit_1140 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_1140 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolThresholds
d_poolThresholds_1142 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_1142 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.prices
d_prices_1144 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_1144 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.pv
d_pv_1146 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_1146 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostMultiplier
d_refScriptCostMultiplier_1148 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_1148 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostStride
d_refScriptCostStride_1150 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_1150 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.treasuryCut
d_treasuryCut_1152 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_1152 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiesSecurityGroup
d_modifiesSecurityGroup_1154 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> Bool
d_modifiesSecurityGroup_1154 ~v0 ~v1 ~v2 v3
  = du_modifiesSecurityGroup_1154 v3
du_modifiesSecurityGroup_1154 :: T_PParamsUpdate_606 -> Bool
du_modifiesSecurityGroup_1154 v0
  = coe
      MAlonzo.Code.Data.Bool.ListAction.d_or_12
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe
            MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
            (coe d_maxBlockSize_680 (coe v0)))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
               (coe d_maxTxSize_682 (coe v0)))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                  (coe d_maxHeaderSize_684 (coe v0)))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                     (coe d_maxValSize_686 (coe v0)))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                        (coe d_maxBlockExUnits_692 (coe v0)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                           (coe d_b_698 (coe v0)))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe
                              MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                              (coe d_a_696 (coe v0)))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                 (coe d_coinsPerUTxOByte_710 (coe v0)))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe
                                    MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                    (coe d_govActionDeposit_742 (coe v0)))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                    (coe
                                       MAlonzo.Code.Data.Maybe.Base.du_is'45'just_20
                                       (coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)))
                                    (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.Emax
d_Emax_1160 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_1160 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a
d_a_1162 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_1162 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.a0
d_a0_1164 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_1164 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.b
d_b_1166 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_1166 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMaxTermLength
d_ccMaxTermLength_1168 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_1168 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.ccMinSize
d_ccMinSize_1170 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_1170 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.coinsPerUTxOByte
d_coinsPerUTxOByte_1172 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_1172 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.collateralPercentage
d_collateralPercentage_1174 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_1174 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.costmdls
d_costmdls_1176 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_1176 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepActivity
d_drepActivity_1178 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_1178 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepDeposit
d_drepDeposit_1180 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_1180 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.drepThresholds
d_drepThresholds_1182 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_1182 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionDeposit
d_govActionDeposit_1184 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_1184 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.govActionLifetime
d_govActionLifetime_1186 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_1186 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.keyDeposit
d_keyDeposit_1188 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_1188 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockExUnits
d_maxBlockExUnits_1190 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_1190 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxBlockSize
d_maxBlockSize_1192 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_1192 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxCollateralInputs
d_maxCollateralInputs_1194 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_1194 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxHeaderSize
d_maxHeaderSize_1196 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_1196 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_1198 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_1198 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_1200 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_1200 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxExUnits
d_maxTxExUnits_1202 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_1202 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxTxSize
d_maxTxSize_1204 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_1204 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.maxValSize
d_maxValSize_1206 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_1206 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_1208 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_1208 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minPoolCost
d_minPoolCost_1210 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_1210 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.minUTxOValue
d_minUTxOValue_1212 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_1212 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.monetaryExpansion
d_monetaryExpansion_1214 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_1214 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.nopt
d_nopt_1216 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_1216 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolDeposit
d_poolDeposit_1218 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_1218 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.poolThresholds
d_poolThresholds_1220 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_1220 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.prices
d_prices_1222 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_1222 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.pv
d_pv_1224 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_1224 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostMultiplier
d_refScriptCostMultiplier_1226 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_1226 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.refScriptCostStride
d_refScriptCostStride_1228 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_1228 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.treasuryCut
d_treasuryCut_1230 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_1230 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.modifiedUpdateGroups
d_modifiedUpdateGroups_1232 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 -> [T_PParamGroup_208]
d_modifiedUpdateGroups_1232 ~v0 ~v1 ~v2 v3
  = du_modifiedUpdateGroups_1232 v3
du_modifiedUpdateGroups_1232 ::
  T_PParamsUpdate_606 -> [T_PParamGroup_208]
du_modifiedUpdateGroups_1232 v0
  = coe
      MAlonzo.Code.Axiom.Set.du__'8746'__708
      (coe
         MAlonzo.Code.Axiom.Set.d_th_1516
         (coe
            MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
      (coe
         du__'63''9552''8658'__1240 (coe v0)
         (coe du_modifiesNetworkGroup_842) (coe C_NetworkGroup_210))
      (coe
         MAlonzo.Code.Axiom.Set.du__'8746'__708
         (coe
            MAlonzo.Code.Axiom.Set.d_th_1516
            (coe
               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
         (coe
            du__'63''9552''8658'__1240 (coe v0)
            (coe du_modifiesEconomicGroup_920) (coe C_EconomicGroup_212))
         (coe
            MAlonzo.Code.Axiom.Set.du__'8746'__708
            (coe
               MAlonzo.Code.Axiom.Set.d_th_1516
               (coe
                  MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
            (coe
               du__'63''9552''8658'__1240 (coe v0)
               (coe du_modifiesTechnicalGroup_998) (coe C_TechnicalGroup_214))
            (coe
               MAlonzo.Code.Axiom.Set.du__'8746'__708
               (coe
                  MAlonzo.Code.Axiom.Set.d_th_1516
                  (coe
                     MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
               (coe
                  du__'63''9552''8658'__1240 (coe v0)
                  (coe du_modifiesGovernanceGroup_1076) (coe C_GovernanceGroup_216))
               (coe
                  du__'63''9552''8658'__1240 (coe v0)
                  (coe du_modifiesSecurityGroup_1154) (coe C_SecurityGroup_218)))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._._?═⇒_
d__'63''9552''8658'__1240 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsUpdate_606 ->
  (T_PParamsUpdate_606 -> Bool) ->
  T_PParamGroup_208 -> [T_PParamGroup_208]
d__'63''9552''8658'__1240 ~v0 ~v1 ~v2 v3 v4 v5
  = du__'63''9552''8658'__1240 v3 v4 v5
du__'63''9552''8658'__1240 ::
  T_PParamsUpdate_606 ->
  (T_PParamsUpdate_606 -> Bool) ->
  T_PParamGroup_208 -> [T_PParamGroup_208]
du__'63''9552''8658'__1240 v0 v1 v2
  = coe
      MAlonzo.Code.Class.ToBool.du_if_then_else__38
      (coe MAlonzo.Code.Class.ToBool.d_ToBool'45'Bool_88) (coe v1 v0)
      (coe
         MAlonzo.Code.Level.C_lift_20
         (coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
      (coe
         (\ v3 ->
            coe
              MAlonzo.Code.Class.HasSingleton.d_'10100'_'10101'_338
              (coe
                 MAlonzo.Code.Class.HasSingleton.du_HasSingletonSet'45'Set_348
                 (coe
                    MAlonzo.Code.Axiom.Set.d_th_1516
                    (coe
                       MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8)))
              v2))
      (coe
         (\ v3 ->
            MAlonzo.Code.Class.HasEmptySet.d_'8709'_334
              (coe
                 MAlonzo.Code.Class.HasEmptySet.du_HasEmptySet'45'Set_344
                 (coe
                    MAlonzo.Code.Axiom.Set.d_th_1516
                    (coe
                       MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8)))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._?↗_
d__'63''8599'__1248 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  () -> Maybe AgdaAny -> AgdaAny -> AgdaAny
d__'63''8599'__1248 ~v0 ~v1 ~v2 ~v3 v4 v5
  = du__'63''8599'__1248 v4 v5
du__'63''8599'__1248 :: Maybe AgdaAny -> AgdaAny -> AgdaAny
du__'63''8599'__1248 v0 v1
  = case coe v0 of
      MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 v2 -> coe v2
      MAlonzo.Code.Agda.Builtin.Maybe.C_nothing_18 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate.≡-update
d_'8801''45'update_1262 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  () ->
  Maybe AgdaAny ->
  AgdaAny ->
  AgdaAny -> MAlonzo.Code.Function.Bundles.T_Equivalence_1858
d_'8801''45'update_1262 ~v0 ~v1 ~v2 ~v3 v4 ~v5 ~v6
  = du_'8801''45'update_1262 v4
du_'8801''45'update_1262 ::
  Maybe AgdaAny -> MAlonzo.Code.Function.Bundles.T_Equivalence_1858
du_'8801''45'update_1262 v0
  = coe
      MAlonzo.Code.Function.Bundles.du_mk'8660'_2474
      (\ v1 -> coe du_to_1282 (coe v0)) erased
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.to
d_to_1282 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  () ->
  Maybe AgdaAny ->
  AgdaAny ->
  AgdaAny ->
  () ->
  Maybe AgdaAny ->
  AgdaAny ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12 ->
  MAlonzo.Code.Data.Sum.Base.T__'8846'__30
d_to_1282 ~v0 ~v1 ~v2 ~v3 ~v4 ~v5 ~v6 ~v7 v8 ~v9 ~v10 ~v11
  = du_to_1282 v8
du_to_1282 ::
  Maybe AgdaAny -> MAlonzo.Code.Data.Sum.Base.T__'8846'__30
du_to_1282 v0
  = case coe v0 of
      MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 v1
        -> coe MAlonzo.Code.Data.Sum.Base.C_inj'8321'_38 erased
      MAlonzo.Code.Agda.Builtin.Maybe.C_nothing_18
        -> coe
             MAlonzo.Code.Data.Sum.Base.C_inj'8322'_42
             (coe MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32 erased erased)
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.from
d_from_1294 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  () ->
  Maybe AgdaAny ->
  AgdaAny ->
  AgdaAny ->
  () ->
  Maybe AgdaAny ->
  AgdaAny ->
  AgdaAny ->
  MAlonzo.Code.Data.Sum.Base.T__'8846'__30 ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_from_1294 = erased
-- Ledger.Conway.Specification.PParams.PParamsUpdate._∪ˡᶜᵐ_
d__'8746''737''7580''7504'__1296 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d__'8746''737''7580''7504'__1296 v0 v1 v2
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Base.C_mkLanguageCostModels_448
      (coe
         MAlonzo.Code.Axiom.Set.Map.du__'738'_580
         (coe
            MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
            (coe
               MAlonzo.Code.Axiom.Set.d_th_1516
               (coe
                  MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
            (coe
               MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'Language_234
               (coe
                  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                  (coe v0)))
            (coe
               MAlonzo.Code.Data.List.Base.du__'43''43'__32
               (coe
                  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                  (coe v1))
               (coe
                  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                  (coe v2)))))
-- Ledger.Conway.Specification.PParams.PParamsUpdate.applyPParamsUpdate
d_applyPParamsUpdate_1302 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> T_PParamsUpdate_606 -> T_PParams_288
d_applyPParamsUpdate_1302 ~v0 ~v1 v2 v3 v4
  = du_applyPParamsUpdate_1302 v2 v3 v4
du_applyPParamsUpdate_1302 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> T_PParamsUpdate_606 -> T_PParams_288
du_applyPParamsUpdate_1302 v0 v1 v2
  = coe
      C_constructor_436
      (coe
         du__'63''8599'__1248 (coe d_maxBlockSize_680 (coe v2))
         (coe d_maxBlockSize_362 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxTxSize_682 (coe v2))
         (coe d_maxTxSize_364 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxHeaderSize_684 (coe v2))
         (coe d_maxHeaderSize_366 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxTxExUnits_690 (coe v2))
         (coe d_maxTxExUnits_368 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxBlockExUnits_692 (coe v2))
         (coe d_maxBlockExUnits_370 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxValSize_686 (coe v2))
         (coe d_maxValSize_372 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxCollateralInputs_688 (coe v2))
         (coe d_maxCollateralInputs_374 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_pv_694 (coe v2))
         (coe d_pv_376 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_a_696 (coe v2)) (coe d_a_378 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_b_698 (coe v2)) (coe d_b_380 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_keyDeposit_700 (coe v2))
         (coe d_keyDeposit_382 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_poolDeposit_702 (coe v2))
         (coe d_poolDeposit_384 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_minPoolCost_704 (coe v2))
         (coe d_minPoolCost_386 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_monetaryExpansion_706 (coe v2))
         (coe d_monetaryExpansion_388 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_treasuryCut_708 (coe v2))
         (coe d_treasuryCut_390 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_coinsPerUTxOByte_710 (coe v2))
         (coe d_coinsPerUTxOByte_392 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_prices_712 (coe v2))
         (coe d_prices_394 (coe v1)))
      (coe
         du__'63''8599'__1248
         (coe d_minFeeRefScriptCoinsPerByte_714 (coe v2))
         (coe d_minFeeRefScriptCoinsPerByte_396 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxRefScriptSizePerTx_716 (coe v2))
         (coe d_maxRefScriptSizePerTx_398 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_maxRefScriptSizePerBlock_718 (coe v2))
         (coe d_maxRefScriptSizePerBlock_400 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_refScriptCostStride_720 (coe v2))
         (coe d_refScriptCostStride_402 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_refScriptCostMultiplier_722 (coe v2))
         (coe d_refScriptCostMultiplier_404 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_minUTxOValue_724 (coe v2))
         (coe d_minUTxOValue_406 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_Emax_728 (coe v2))
         (coe d_Emax_408 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_nopt_730 (coe v2))
         (coe d_nopt_410 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_a0_726 (coe v2))
         (coe d_a0_412 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_collateralPercentage_732 (coe v2))
         (coe d_collateralPercentage_414 (coe v1)))
      (coe
         MAlonzo.Code.Class.ToBool.du_if_then_else__38
         (coe MAlonzo.Code.Class.ToBool.du_ToBool'45'Maybe_100)
         (coe d_costmdls_734 (coe v2))
         (coe
            MAlonzo.Code.Level.C_lift_20
            (coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
         (coe
            (\ v3 ->
               coe
                 MAlonzo.Code.Ledger.Conway.Specification.Script.Base.C_mkLanguageCostModels_448
                 (coe
                    MAlonzo.Code.Axiom.Set.Map.du__'738'_580
                    (coe
                       MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                       (coe
                          MAlonzo.Code.Axiom.Set.d_th_1516
                          (coe
                             MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                       (coe
                          MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'Language_234
                          (coe
                             MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                             (coe v0)))
                       (coe
                          MAlonzo.Code.Data.List.Base.du__'43''43'__32
                          (coe
                             MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                             (coe v3))
                          (coe
                             MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                             (coe d_costmdlsAssoc_416 (coe v1))))))))
         (coe (\ v3 -> d_costmdlsAssoc_416 (coe v1))))
      (coe
         du__'63''8599'__1248 (coe d_poolThresholds_738 (coe v2))
         (coe d_poolThresholds_418 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_drepThresholds_736 (coe v2))
         (coe d_drepThresholds_420 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_ccMinSize_748 (coe v2))
         (coe d_ccMinSize_422 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_ccMaxTermLength_750 (coe v2))
         (coe d_ccMaxTermLength_424 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_govActionLifetime_740 (coe v2))
         (coe d_govActionLifetime_426 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_govActionDeposit_742 (coe v2))
         (coe d_govActionDeposit_428 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_drepDeposit_744 (coe v2))
         (coe d_drepDeposit_430 (coe v1)))
      (coe
         du__'63''8599'__1248 (coe d_drepActivity_746 (coe v2))
         (coe d_drepActivity_432 (coe v1)))
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.Emax
d_Emax_1314 :: T_PParams_288 -> T_PParamsUpdate_606 -> AgdaAny
d_Emax_1314 v0 ~v1 = du_Emax_1314 v0
du_Emax_1314 :: T_PParams_288 -> AgdaAny
du_Emax_1314 v0 = coe d_Emax_408 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.a
d_a_1316 :: T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_a_1316 v0 ~v1 = du_a_1316 v0
du_a_1316 :: T_PParams_288 -> Integer
du_a_1316 v0 = coe d_a_378 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.a0
d_a0_1318 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_1318 v0 ~v1 = du_a0_1318 v0
du_a0_1318 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
du_a0_1318 v0 = coe d_a0_412 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.b
d_b_1320 :: T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_b_1320 v0 ~v1 = du_b_1320 v0
du_b_1320 :: T_PParams_288 -> Integer
du_b_1320 v0 = coe d_b_380 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.ccMaxTermLength
d_ccMaxTermLength_1322 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_ccMaxTermLength_1322 v0 ~v1 = du_ccMaxTermLength_1322 v0
du_ccMaxTermLength_1322 :: T_PParams_288 -> Integer
du_ccMaxTermLength_1322 v0 = coe d_ccMaxTermLength_424 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.ccMinSize
d_ccMinSize_1324 :: T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_ccMinSize_1324 v0 ~v1 = du_ccMinSize_1324 v0
du_ccMinSize_1324 :: T_PParams_288 -> Integer
du_ccMinSize_1324 v0 = coe d_ccMinSize_422 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.coinsPerUTxOByte
d_coinsPerUTxOByte_1326 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_coinsPerUTxOByte_1326 v0 ~v1 = du_coinsPerUTxOByte_1326 v0
du_coinsPerUTxOByte_1326 :: T_PParams_288 -> Integer
du_coinsPerUTxOByte_1326 v0 = coe d_coinsPerUTxOByte_392 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.collateralPercentage
d_collateralPercentage_1328 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_collateralPercentage_1328 v0 ~v1
  = du_collateralPercentage_1328 v0
du_collateralPercentage_1328 :: T_PParams_288 -> Integer
du_collateralPercentage_1328 v0
  = coe d_collateralPercentage_414 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.costmdls
d_costmdls_1330 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 ->
  T_PParamsUpdate_606 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_costmdls_1330 ~v0 ~v1 v2 v3 ~v4 = du_costmdls_1330 v2 v3
du_costmdls_1330 ::
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_costmdls_1330 v0 v1 = coe du_costmdls_434 (coe v0) (coe v1)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.costmdlsAssoc
d_costmdlsAssoc_1332 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdlsAssoc_1332 v0 ~v1 = du_costmdlsAssoc_1332 v0
du_costmdlsAssoc_1332 ::
  T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
du_costmdlsAssoc_1332 v0 = coe d_costmdlsAssoc_416 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.drepActivity
d_drepActivity_1334 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> AgdaAny
d_drepActivity_1334 v0 ~v1 = du_drepActivity_1334 v0
du_drepActivity_1334 :: T_PParams_288 -> AgdaAny
du_drepActivity_1334 v0 = coe d_drepActivity_432 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.drepDeposit
d_drepDeposit_1336 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_drepDeposit_1336 v0 ~v1 = du_drepDeposit_1336 v0
du_drepDeposit_1336 :: T_PParams_288 -> Integer
du_drepDeposit_1336 v0 = coe d_drepDeposit_430 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.drepThresholds
d_drepThresholds_1338 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> T_DrepThresholds_220
d_drepThresholds_1338 v0 ~v1 = du_drepThresholds_1338 v0
du_drepThresholds_1338 :: T_PParams_288 -> T_DrepThresholds_220
du_drepThresholds_1338 v0 = coe d_drepThresholds_420 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.govActionDeposit
d_govActionDeposit_1340 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_govActionDeposit_1340 v0 ~v1 = du_govActionDeposit_1340 v0
du_govActionDeposit_1340 :: T_PParams_288 -> Integer
du_govActionDeposit_1340 v0 = coe d_govActionDeposit_428 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.govActionLifetime
d_govActionLifetime_1342 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_govActionLifetime_1342 v0 ~v1 = du_govActionLifetime_1342 v0
du_govActionLifetime_1342 :: T_PParams_288 -> Integer
du_govActionLifetime_1342 v0 = coe d_govActionLifetime_426 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.keyDeposit
d_keyDeposit_1344 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_keyDeposit_1344 v0 ~v1 = du_keyDeposit_1344 v0
du_keyDeposit_1344 :: T_PParams_288 -> Integer
du_keyDeposit_1344 v0 = coe d_keyDeposit_382 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxBlockExUnits
d_maxBlockExUnits_1346 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> AgdaAny
d_maxBlockExUnits_1346 v0 ~v1 = du_maxBlockExUnits_1346 v0
du_maxBlockExUnits_1346 :: T_PParams_288 -> AgdaAny
du_maxBlockExUnits_1346 v0 = coe d_maxBlockExUnits_370 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxBlockSize
d_maxBlockSize_1348 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxBlockSize_1348 v0 ~v1 = du_maxBlockSize_1348 v0
du_maxBlockSize_1348 :: T_PParams_288 -> Integer
du_maxBlockSize_1348 v0 = coe d_maxBlockSize_362 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxCollateralInputs
d_maxCollateralInputs_1350 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxCollateralInputs_1350 v0 ~v1 = du_maxCollateralInputs_1350 v0
du_maxCollateralInputs_1350 :: T_PParams_288 -> Integer
du_maxCollateralInputs_1350 v0
  = coe d_maxCollateralInputs_374 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxHeaderSize
d_maxHeaderSize_1352 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxHeaderSize_1352 v0 ~v1 = du_maxHeaderSize_1352 v0
du_maxHeaderSize_1352 :: T_PParams_288 -> Integer
du_maxHeaderSize_1352 v0 = coe d_maxHeaderSize_366 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_1354 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxRefScriptSizePerBlock_1354 v0 ~v1
  = du_maxRefScriptSizePerBlock_1354 v0
du_maxRefScriptSizePerBlock_1354 :: T_PParams_288 -> Integer
du_maxRefScriptSizePerBlock_1354 v0
  = coe d_maxRefScriptSizePerBlock_400 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_1356 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxRefScriptSizePerTx_1356 v0 ~v1
  = du_maxRefScriptSizePerTx_1356 v0
du_maxRefScriptSizePerTx_1356 :: T_PParams_288 -> Integer
du_maxRefScriptSizePerTx_1356 v0
  = coe d_maxRefScriptSizePerTx_398 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxTxExUnits
d_maxTxExUnits_1358 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> AgdaAny
d_maxTxExUnits_1358 v0 ~v1 = du_maxTxExUnits_1358 v0
du_maxTxExUnits_1358 :: T_PParams_288 -> AgdaAny
du_maxTxExUnits_1358 v0 = coe d_maxTxExUnits_368 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxTxSize
d_maxTxSize_1360 :: T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxTxSize_1360 v0 ~v1 = du_maxTxSize_1360 v0
du_maxTxSize_1360 :: T_PParams_288 -> Integer
du_maxTxSize_1360 v0 = coe d_maxTxSize_364 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.maxValSize
d_maxValSize_1362 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_maxValSize_1362 v0 ~v1 = du_maxValSize_1362 v0
du_maxValSize_1362 :: T_PParams_288 -> Integer
du_maxValSize_1362 v0 = coe d_maxValSize_372 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_1364 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_1364 v0 ~v1
  = du_minFeeRefScriptCoinsPerByte_1364 v0
du_minFeeRefScriptCoinsPerByte_1364 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
du_minFeeRefScriptCoinsPerByte_1364 v0
  = coe d_minFeeRefScriptCoinsPerByte_396 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.minPoolCost
d_minPoolCost_1366 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_minPoolCost_1366 v0 ~v1 = du_minPoolCost_1366 v0
du_minPoolCost_1366 :: T_PParams_288 -> Integer
du_minPoolCost_1366 v0 = coe d_minPoolCost_386 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.minUTxOValue
d_minUTxOValue_1368 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_minUTxOValue_1368 v0 ~v1 = du_minUTxOValue_1368 v0
du_minUTxOValue_1368 :: T_PParams_288 -> Integer
du_minUTxOValue_1368 v0 = coe d_minUTxOValue_406 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.monetaryExpansion
d_monetaryExpansion_1370 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_1370 v0 ~v1 = du_monetaryExpansion_1370 v0
du_monetaryExpansion_1370 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
du_monetaryExpansion_1370 v0 = coe d_monetaryExpansion_388 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.nopt
d_nopt_1372 :: T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_nopt_1372 v0 ~v1 = du_nopt_1372 v0
du_nopt_1372 :: T_PParams_288 -> Integer
du_nopt_1372 v0 = coe d_nopt_410 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.poolDeposit
d_poolDeposit_1374 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> Integer
d_poolDeposit_1374 v0 ~v1 = du_poolDeposit_1374 v0
du_poolDeposit_1374 :: T_PParams_288 -> Integer
du_poolDeposit_1374 v0 = coe d_poolDeposit_384 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.poolThresholds
d_poolThresholds_1376 ::
  T_PParams_288 -> T_PParamsUpdate_606 -> T_PoolThresholds_264
d_poolThresholds_1376 v0 ~v1 = du_poolThresholds_1376 v0
du_poolThresholds_1376 :: T_PParams_288 -> T_PoolThresholds_264
du_poolThresholds_1376 v0 = coe d_poolThresholds_418 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.prices
d_prices_1378 :: T_PParams_288 -> T_PParamsUpdate_606 -> AgdaAny
d_prices_1378 v0 ~v1 = du_prices_1378 v0
du_prices_1378 :: T_PParams_288 -> AgdaAny
du_prices_1378 v0 = coe d_prices_394 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.pv
d_pv_1380 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_1380 v0 ~v1 = du_pv_1380 v0
du_pv_1380 ::
  T_PParams_288 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_pv_1380 v0 = coe d_pv_376 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.refScriptCostMultiplier
d_refScriptCostMultiplier_1382 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_1382 v0 ~v1
  = du_refScriptCostMultiplier_1382 v0
du_refScriptCostMultiplier_1382 ::
  T_PParams_288 -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
du_refScriptCostMultiplier_1382 v0
  = coe d_refScriptCostMultiplier_404 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.refScriptCostStride
d_refScriptCostStride_1384 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_1384 v0 ~v1 = du_refScriptCostStride_1384 v0
du_refScriptCostStride_1384 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
du_refScriptCostStride_1384 v0
  = coe d_refScriptCostStride_402 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.P.treasuryCut
d_treasuryCut_1386 ::
  T_PParams_288 ->
  T_PParamsUpdate_606 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_1386 v0 ~v1 = du_treasuryCut_1386 v0
du_treasuryCut_1386 ::
  T_PParams_288 -> MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
du_treasuryCut_1386 v0 = coe d_treasuryCut_390 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.Emax
d_Emax_1390 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_Emax_1390 v0 = coe d_Emax_728 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.a
d_a_1392 :: T_PParamsUpdate_606 -> Maybe Integer
d_a_1392 v0 = coe d_a_696 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.a0
d_a0_1394 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_a0_1394 v0 = coe d_a0_726 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.b
d_b_1396 :: T_PParamsUpdate_606 -> Maybe Integer
d_b_1396 v0 = coe d_b_698 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.ccMaxTermLength
d_ccMaxTermLength_1398 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMaxTermLength_1398 v0 = coe d_ccMaxTermLength_750 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.ccMinSize
d_ccMinSize_1400 :: T_PParamsUpdate_606 -> Maybe Integer
d_ccMinSize_1400 v0 = coe d_ccMinSize_748 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.coinsPerUTxOByte
d_coinsPerUTxOByte_1402 :: T_PParamsUpdate_606 -> Maybe Integer
d_coinsPerUTxOByte_1402 v0 = coe d_coinsPerUTxOByte_710 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.collateralPercentage
d_collateralPercentage_1404 :: T_PParamsUpdate_606 -> Maybe Integer
d_collateralPercentage_1404 v0
  = coe d_collateralPercentage_732 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.costmdls
d_costmdls_1406 ::
  T_PParamsUpdate_606 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_LanguageCostModels_442
d_costmdls_1406 v0 = coe d_costmdls_734 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.drepActivity
d_drepActivity_1408 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_drepActivity_1408 v0 = coe d_drepActivity_746 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.drepDeposit
d_drepDeposit_1410 :: T_PParamsUpdate_606 -> Maybe Integer
d_drepDeposit_1410 v0 = coe d_drepDeposit_744 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.drepThresholds
d_drepThresholds_1412 ::
  T_PParamsUpdate_606 -> Maybe T_DrepThresholds_220
d_drepThresholds_1412 v0 = coe d_drepThresholds_736 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.govActionDeposit
d_govActionDeposit_1414 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionDeposit_1414 v0 = coe d_govActionDeposit_742 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.govActionLifetime
d_govActionLifetime_1416 :: T_PParamsUpdate_606 -> Maybe Integer
d_govActionLifetime_1416 v0 = coe d_govActionLifetime_740 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.keyDeposit
d_keyDeposit_1418 :: T_PParamsUpdate_606 -> Maybe Integer
d_keyDeposit_1418 v0 = coe d_keyDeposit_700 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxBlockExUnits
d_maxBlockExUnits_1420 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxBlockExUnits_1420 v0 = coe d_maxBlockExUnits_692 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxBlockSize
d_maxBlockSize_1422 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxBlockSize_1422 v0 = coe d_maxBlockSize_680 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxCollateralInputs
d_maxCollateralInputs_1424 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxCollateralInputs_1424 v0
  = coe d_maxCollateralInputs_688 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxHeaderSize
d_maxHeaderSize_1426 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxHeaderSize_1426 v0 = coe d_maxHeaderSize_684 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_1428 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerBlock_1428 v0
  = coe d_maxRefScriptSizePerBlock_718 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxRefScriptSizePerTx
d_maxRefScriptSizePerTx_1430 ::
  T_PParamsUpdate_606 -> Maybe Integer
d_maxRefScriptSizePerTx_1430 v0
  = coe d_maxRefScriptSizePerTx_716 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxTxExUnits
d_maxTxExUnits_1432 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_maxTxExUnits_1432 v0 = coe d_maxTxExUnits_690 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxTxSize
d_maxTxSize_1434 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxTxSize_1434 v0 = coe d_maxTxSize_682 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.maxValSize
d_maxValSize_1436 :: T_PParamsUpdate_606 -> Maybe Integer
d_maxValSize_1436 v0 = coe d_maxValSize_686 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.minFeeRefScriptCoinsPerByte
d_minFeeRefScriptCoinsPerByte_1438 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_minFeeRefScriptCoinsPerByte_1438 v0
  = coe d_minFeeRefScriptCoinsPerByte_714 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.minPoolCost
d_minPoolCost_1440 :: T_PParamsUpdate_606 -> Maybe Integer
d_minPoolCost_1440 v0 = coe d_minPoolCost_704 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.minUTxOValue
d_minUTxOValue_1442 :: T_PParamsUpdate_606 -> Maybe Integer
d_minUTxOValue_1442 v0 = coe d_minUTxOValue_724 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.monetaryExpansion
d_monetaryExpansion_1444 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_monetaryExpansion_1444 v0 = coe d_monetaryExpansion_706 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.nopt
d_nopt_1446 :: T_PParamsUpdate_606 -> Maybe Integer
d_nopt_1446 v0 = coe d_nopt_730 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.poolDeposit
d_poolDeposit_1448 :: T_PParamsUpdate_606 -> Maybe Integer
d_poolDeposit_1448 v0 = coe d_poolDeposit_702 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.poolThresholds
d_poolThresholds_1450 ::
  T_PParamsUpdate_606 -> Maybe T_PoolThresholds_264
d_poolThresholds_1450 v0 = coe d_poolThresholds_738 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.prices
d_prices_1452 :: T_PParamsUpdate_606 -> Maybe AgdaAny
d_prices_1452 v0 = coe d_prices_712 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.pv
d_pv_1454 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_1454 v0 = coe d_pv_694 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.refScriptCostMultiplier
d_refScriptCostMultiplier_1456 ::
  T_PParamsUpdate_606 -> Maybe MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_refScriptCostMultiplier_1456 v0
  = coe d_refScriptCostMultiplier_722 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.refScriptCostStride
d_refScriptCostStride_1458 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_refScriptCostStride_1458 v0
  = coe d_refScriptCostStride_720 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate._.U.treasuryCut
d_treasuryCut_1460 ::
  T_PParamsUpdate_606 ->
  Maybe MAlonzo.Code.Data.Refinement.Base.T_Refinement_28
d_treasuryCut_1460 v0 = coe d_treasuryCut_708 (coe v0)
-- Ledger.Conway.Specification.PParams.PParamsUpdate.DecEq-PParamsUpdate
d_DecEq'45'PParamsUpdate_1464 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'PParamsUpdate_1464 ~v0 v1 v2
  = du_DecEq'45'PParamsUpdate_1464 v1 v2
du_DecEq'45'PParamsUpdate_1464 ::
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
du_DecEq'45'PParamsUpdate_1464 v0 v1
  = coe
      MAlonzo.Code.QstdlibZ45Zmeta.Tactic.Derive.DecEqRecord.du_record'45'equality_24
      (coe
         MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45''215'_182
         (coe
            MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
            (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
         (coe
            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
            (coe
               MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
               (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
            (coe
               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
               (coe
                  MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                  (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
               (coe
                  MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                  (coe
                     MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                     (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                  (coe
                     MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                     (coe
                        MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                        (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                     (coe
                        MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                        (coe
                           MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'ExUnits_248
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                 (coe v1))))
                        (coe
                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                           (coe
                              MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEq'45'ExUnits_248
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                    (coe v1))))
                           (coe
                              MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                              (coe
                                 MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                 (coe
                                    MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                    erased MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                    MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                              (coe
                                 MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                                 (coe
                                    MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                    (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                 (coe
                                    MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                    erased
                                    (coe
                                       MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                       (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                    (coe
                                       MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                       erased
                                       (coe
                                          MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                          (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                       (coe
                                          MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased ()
                                          erased
                                          (coe
                                             MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                             (coe
                                                MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                          (coe
                                             MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased
                                             () erased
                                             (coe
                                                MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                (coe
                                                   MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                             (coe
                                                MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 ()
                                                erased () erased
                                                (coe
                                                   MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                   (coe
                                                      MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                      (coe
                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34)))
                                                (coe
                                                   MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 ()
                                                   erased () erased
                                                   (coe
                                                      MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                      (coe
                                                         MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                         (coe
                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34)))
                                                   (coe
                                                      MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                      () erased () erased
                                                      (coe
                                                         MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                         (coe
                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                      (coe
                                                         MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                         () erased () erased
                                                         (coe
                                                            MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_DecEQ'45'Prices_250
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_ps_334
                                                                  (coe v1))))
                                                         (coe
                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                            () erased () erased
                                                            (coe
                                                               MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                               (coe
                                                                  MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34))
                                                            (coe
                                                               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                               () erased () erased
                                                               (coe
                                                                  MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                  (coe
                                                                     MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                               (coe
                                                                  MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                  () erased () erased
                                                                  (coe
                                                                     MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                     (coe
                                                                        MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                  (coe
                                                                     MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                     () erased () erased
                                                                     (coe
                                                                        MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                        (coe
                                                                           MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Refinement_150
                                                                           (coe
                                                                              MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)))
                                                                     (coe
                                                                        MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                        () erased () erased
                                                                        (coe
                                                                           MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                           (coe
                                                                              MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34))
                                                                        (coe
                                                                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                           () erased () erased
                                                                           (coe
                                                                              MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                              (coe
                                                                                 MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                           (coe
                                                                              MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                              () erased () erased
                                                                              (coe
                                                                                 MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℚ_34))
                                                                              (coe
                                                                                 MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                 () erased () erased
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Epoch_82
                                                                                       (coe v0)))
                                                                                 (coe
                                                                                    MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                    () erased ()
                                                                                    erased
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                    (coe
                                                                                       MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                       () erased ()
                                                                                       erased
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                       (coe
                                                                                          MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                          () erased
                                                                                          () erased
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Script.Base.du_DecEq'45'LanguageCostModels_450
                                                                                                (coe
                                                                                                   v1)))
                                                                                          (coe
                                                                                             MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                             ()
                                                                                             erased
                                                                                             ()
                                                                                             erased
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                (coe
                                                                                                   du_DecEq'45'DrepThresholds_590))
                                                                                             (coe
                                                                                                MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                ()
                                                                                                erased
                                                                                                ()
                                                                                                erased
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                   (coe
                                                                                                      du_DecEq'45'PoolThresholds_592))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Epoch_82
                                                                                                                  (coe
                                                                                                                     v0)))
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                               ()
                                                                                                               erased
                                                                                                               ()
                                                                                                               erased
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45'Maybe_142
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)))))))))))))))))))))))))))))))))))))
      (coe
         (\ v2 ->
            coe
              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
              (coe d_maxBlockSize_680 (coe v2))
              (coe
                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                 (coe d_maxTxSize_682 (coe v2))
                 (coe
                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                    (coe d_maxHeaderSize_684 (coe v2))
                    (coe
                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                       (coe d_maxValSize_686 (coe v2))
                       (coe
                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                          (coe d_maxCollateralInputs_688 (coe v2))
                          (coe
                             MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                             (coe d_maxTxExUnits_690 (coe v2))
                             (coe
                                MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                (coe d_maxBlockExUnits_692 (coe v2))
                                (coe
                                   MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                   (coe d_pv_694 (coe v2))
                                   (coe
                                      MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                      (coe d_a_696 (coe v2))
                                      (coe
                                         MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                         (coe d_b_698 (coe v2))
                                         (coe
                                            MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                            (coe d_keyDeposit_700 (coe v2))
                                            (coe
                                               MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                               (coe d_poolDeposit_702 (coe v2))
                                               (coe
                                                  MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                  (coe d_minPoolCost_704 (coe v2))
                                                  (coe
                                                     MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                     (coe d_monetaryExpansion_706 (coe v2))
                                                     (coe
                                                        MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                        (coe d_treasuryCut_708 (coe v2))
                                                        (coe
                                                           MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                           (coe d_coinsPerUTxOByte_710 (coe v2))
                                                           (coe
                                                              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                              (coe d_prices_712 (coe v2))
                                                              (coe
                                                                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                 (coe
                                                                    d_minFeeRefScriptCoinsPerByte_714
                                                                    (coe v2))
                                                                 (coe
                                                                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                    (coe
                                                                       d_maxRefScriptSizePerTx_716
                                                                       (coe v2))
                                                                    (coe
                                                                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                       (coe
                                                                          d_maxRefScriptSizePerBlock_718
                                                                          (coe v2))
                                                                       (coe
                                                                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                          (coe
                                                                             d_refScriptCostStride_720
                                                                             (coe v2))
                                                                          (coe
                                                                             MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                             (coe
                                                                                d_refScriptCostMultiplier_722
                                                                                (coe v2))
                                                                             (coe
                                                                                MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                (coe
                                                                                   d_minUTxOValue_724
                                                                                   (coe v2))
                                                                                (coe
                                                                                   MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                   (coe
                                                                                      d_a0_726
                                                                                      (coe v2))
                                                                                   (coe
                                                                                      MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                      (coe
                                                                                         d_Emax_728
                                                                                         (coe v2))
                                                                                      (coe
                                                                                         MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                         (coe
                                                                                            d_nopt_730
                                                                                            (coe
                                                                                               v2))
                                                                                         (coe
                                                                                            MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                            (coe
                                                                                               d_collateralPercentage_732
                                                                                               (coe
                                                                                                  v2))
                                                                                            (coe
                                                                                               MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                               (coe
                                                                                                  d_costmdls_734
                                                                                                  (coe
                                                                                                     v2))
                                                                                               (coe
                                                                                                  MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                  (coe
                                                                                                     d_drepThresholds_736
                                                                                                     (coe
                                                                                                        v2))
                                                                                                  (coe
                                                                                                     MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                     (coe
                                                                                                        d_poolThresholds_738
                                                                                                        (coe
                                                                                                           v2))
                                                                                                     (coe
                                                                                                        MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                        (coe
                                                                                                           d_govActionLifetime_740
                                                                                                           (coe
                                                                                                              v2))
                                                                                                        (coe
                                                                                                           MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                           (coe
                                                                                                              d_govActionDeposit_742
                                                                                                              (coe
                                                                                                                 v2))
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                              (coe
                                                                                                                 d_drepDeposit_744
                                                                                                                 (coe
                                                                                                                    v2))
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                                 (coe
                                                                                                                    d_drepActivity_746
                                                                                                                    (coe
                                                                                                                       v2))
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                                                                                                                    (coe
                                                                                                                       d_ccMinSize_748
                                                                                                                       (coe
                                                                                                                          v2))
                                                                                                                    (coe
                                                                                                                       d_ccMaxTermLength_750
                                                                                                                       (coe
                                                                                                                          v2))))))))))))))))))))))))))))))))))))))
-- Ledger.Conway.Specification.PParams.PParamsDiff
d_PParamsDiff_1466 a0 a1 a2 = ()
data T_PParamsDiff_1466
  = C_constructor_1498 (T_PParams_288 -> AgdaAny -> T_PParams_288)
                       (AgdaAny -> [T_PParamGroup_208])
                       (AgdaAny -> MAlonzo.Code.Class.Decidable.Core.T__'8263'_10)
-- Ledger.Conway.Specification.PParams.PParamsDiff.UpdateT
d_UpdateT_1480 :: T_PParamsDiff_1466 -> ()
d_UpdateT_1480 = erased
-- Ledger.Conway.Specification.PParams.PParamsDiff.applyUpdate
d_applyUpdate_1482 ::
  T_PParamsDiff_1466 -> T_PParams_288 -> AgdaAny -> T_PParams_288
d_applyUpdate_1482 v0
  = case coe v0 of
      C_constructor_1498 v2 v3 v4 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsDiff.updateGroups
d_updateGroups_1484 ::
  T_PParamsDiff_1466 -> AgdaAny -> [T_PParamGroup_208]
d_updateGroups_1484 v0
  = case coe v0 of
      C_constructor_1498 v2 v3 v4 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsDiff.ppWF?
d_ppWF'63'_1490 ::
  T_PParamsDiff_1466 ->
  AgdaAny -> MAlonzo.Code.Class.Decidable.Core.T__'8263'_10
d_ppWF'63'_1490 v0
  = case coe v0 of
      C_constructor_1498 v2 v3 v4 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.PParamsDiff.ppdWellFormed
d_ppdWellFormed_1492 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsDiff_1466 -> AgdaAny -> ()
d_ppdWellFormed_1492 = erased
-- Ledger.Conway.Specification.PParams.GovParams
d_GovParams_1500 a0 a1 a2 = ()
data T_GovParams_1500
  = C_constructor_1534 T_PParamsDiff_1466
                       MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
-- Ledger.Conway.Specification.PParams._.UpdateT
d_UpdateT_1506 :: T_PParamsDiff_1466 -> ()
d_UpdateT_1506 = erased
-- Ledger.Conway.Specification.PParams._.applyUpdate
d_applyUpdate_1508 ::
  T_PParamsDiff_1466 -> T_PParams_288 -> AgdaAny -> T_PParams_288
d_applyUpdate_1508 v0 = coe d_applyUpdate_1482 (coe v0)
-- Ledger.Conway.Specification.PParams._.ppWF?
d_ppWF'63'_1510 ::
  T_PParamsDiff_1466 ->
  AgdaAny -> MAlonzo.Code.Class.Decidable.Core.T__'8263'_10
d_ppWF'63'_1510 v0 = coe d_ppWF'63'_1490 (coe v0)
-- Ledger.Conway.Specification.PParams._.ppdWellFormed
d_ppdWellFormed_1512 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_PParamsDiff_1466 -> AgdaAny -> ()
d_ppdWellFormed_1512 = erased
-- Ledger.Conway.Specification.PParams._.updateGroups
d_updateGroups_1514 ::
  T_PParamsDiff_1466 -> AgdaAny -> [T_PParamGroup_208]
d_updateGroups_1514 v0 = coe d_updateGroups_1484 (coe v0)
-- Ledger.Conway.Specification.PParams.GovParams.ppUpd
d_ppUpd_1518 :: T_GovParams_1500 -> T_PParamsDiff_1466
d_ppUpd_1518 v0
  = case coe v0 of
      C_constructor_1534 v1 v2 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.PParams.GovParams._.UpdateT
d_UpdateT_1522 :: T_GovParams_1500 -> ()
d_UpdateT_1522 = erased
-- Ledger.Conway.Specification.PParams.GovParams._.applyUpdate
d_applyUpdate_1524 ::
  T_GovParams_1500 -> T_PParams_288 -> AgdaAny -> T_PParams_288
d_applyUpdate_1524 v0
  = coe d_applyUpdate_1482 (coe d_ppUpd_1518 (coe v0))
-- Ledger.Conway.Specification.PParams.GovParams._.ppWF?
d_ppWF'63'_1526 ::
  T_GovParams_1500 ->
  AgdaAny -> MAlonzo.Code.Class.Decidable.Core.T__'8263'_10
d_ppWF'63'_1526 v0
  = coe d_ppWF'63'_1490 (coe d_ppUpd_1518 (coe v0))
-- Ledger.Conway.Specification.PParams.GovParams._.ppdWellFormed
d_ppdWellFormed_1528 ::
  MAlonzo.Code.Ledger.Core.Specification.Crypto.T_CryptoStructure_140 ->
  MAlonzo.Code.Ledger.Core.Specification.Epoch.T_EpochStructure_22 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.Base.T_ScriptStructure_286 ->
  T_GovParams_1500 -> AgdaAny -> ()
d_ppdWellFormed_1528 = erased
-- Ledger.Conway.Specification.PParams.GovParams._.updateGroups
d_updateGroups_1530 ::
  T_GovParams_1500 -> AgdaAny -> [T_PParamGroup_208]
d_updateGroups_1530 v0
  = coe d_updateGroups_1484 (coe d_ppUpd_1518 (coe v0))
-- Ledger.Conway.Specification.PParams.GovParams.DecEq-UpdT
d_DecEq'45'UpdT_1532 ::
  T_GovParams_1500 -> MAlonzo.Code.Class.DecEq.Core.T_DecEq_10
d_DecEq'45'UpdT_1532 v0
  = case coe v0 of
      C_constructor_1534 v1 v2 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
