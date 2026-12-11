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

module MAlonzo.Code.Qstdlib.Data.List where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Equality
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Data.List.Relation.Unary.Any

-- stdlib.Data.List.Is-[]
d_Is'45''91''93'_8 :: () -> [AgdaAny] -> ()
d_Is'45''91''93'_8 = erased
-- stdlib.Data.List.all-false⇒∃∈
d_all'45'false'8658''8707''8712'_20 ::
  () ->
  (AgdaAny -> Bool) ->
  [AgdaAny] ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_all'45'false'8658''8707''8712'_20 ~v0 v1 v2 ~v3
  = du_all'45'false'8658''8707''8712'_20 v1 v2
du_all'45'false'8658''8707''8712'_20 ::
  (AgdaAny -> Bool) ->
  [AgdaAny] -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_all'45'false'8658''8707''8712'_20 v0 v1
  = case coe v1 of
      (:) v2 v3
        -> let v4 = coe v0 v2 in
           coe
             (if coe v4
                then coe
                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                       (coe
                          MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                          (coe du_all'45'false'8658''8707''8712'_20 (coe v0) (coe v3)))
                       (coe
                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                          (coe
                             MAlonzo.Code.Data.List.Relation.Unary.Any.C_there_54
                             (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                (coe
                                   MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30
                                   (coe du_all'45'false'8658''8707''8712'_20 (coe v0) (coe v3)))))
                          (coe
                             MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30
                             (coe
                                MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30
                                (coe du_all'45'false'8658''8707''8712'_20 (coe v0) (coe v3)))))
                else coe
                       MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32 (coe v2)
                       (coe
                          MAlonzo.Code.Agda.Builtin.Sigma.C__'44'__32
                          (coe MAlonzo.Code.Data.List.Relation.Unary.Any.C_here_46 erased)
                          erased))
      _ -> MAlonzo.RTE.mazUnreachableError
