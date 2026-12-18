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

module MAlonzo.Code.Ledger.Conway.Foreign.Utxo where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.List
import qualified MAlonzo.Code.Agda.Builtin.Maybe
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Agda.Builtin.String
import qualified MAlonzo.Code.Agda.Builtin.Unit
import qualified MAlonzo.Code.Axiom.Set
import qualified MAlonzo.Code.Axiom.Set.Map
import qualified MAlonzo.Code.Class.CommutativeMonoid.Core
import qualified MAlonzo.Code.Class.Convertible.Core
import qualified MAlonzo.Code.Class.Convertible.Foreign
import qualified MAlonzo.Code.Class.Convertible.Instances
import qualified MAlonzo.Code.Class.DecEq.Core
import qualified MAlonzo.Code.Class.DecEq.Instances
import qualified MAlonzo.Code.Class.Functor.Core
import qualified MAlonzo.Code.Class.Functor.Instances
import qualified MAlonzo.Code.Class.HasHsType.Core
import qualified MAlonzo.Code.Class.IsSet
import qualified MAlonzo.Code.Class.Show.Core
import qualified MAlonzo.Code.Class.Show.Instances
import qualified MAlonzo.Code.Data.List.Base
import qualified MAlonzo.Code.Data.Nat.Properties
import qualified MAlonzo.Code.Data.Nat.Show
import qualified MAlonzo.Code.Data.Product.Base
import qualified MAlonzo.Code.Data.Rational.Base
import qualified MAlonzo.Code.Data.String.Base
import qualified MAlonzo.Code.Foreign.Haskell.Coerce
import qualified MAlonzo.Code.Foreign.Haskell.Either
import qualified MAlonzo.Code.Foreign.Haskell.Pair
import qualified MAlonzo.Code.Interface.ComputationalRelation
import qualified MAlonzo.Code.Interface.TypeClasses.Hashable
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Utxo
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Utxo.Properties
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Utxow
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Utxow.Properties
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Certs
import qualified MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Gov
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core
import qualified MAlonzo.Code.Ledger.Conway.Foreign.PParams
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Script.Base
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure
import qualified MAlonzo.Code.Ledger.Conway.Foreign.Transaction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Certs
import qualified MAlonzo.Code.Ledger.Conway.Specification.PParams
import qualified MAlonzo.Code.Ledger.Conway.Specification.Script.Base
import qualified MAlonzo.Code.Ledger.Conway.Specification.Script.ScriptPurpose
import qualified MAlonzo.Code.Ledger.Conway.Specification.Script.Validation
import qualified MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base
import qualified MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin
import qualified MAlonzo.Code.Ledger.Conway.Specification.Transaction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Utxo
import qualified MAlonzo.Code.Ledger.Core.Foreign.Address
import qualified MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base
import qualified MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions
import qualified MAlonzo.Code.Ledger.Core.Specification.Address
import qualified MAlonzo.Code.Ledger.Core.Specification.Crypto
import qualified MAlonzo.Code.Ledger.Core.Specification.Epoch
import qualified MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes
import qualified MAlonzo.Code.Ledger.Prelude.Foreign.Util
import qualified MAlonzo.Code.Ledger.Prelude.Numeric.PositiveNat
import qualified MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval
import qualified MAlonzo.Code.Prelude
import qualified MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base

import GHC.Generics (Generic)
data UTxOEnv = MkUTxOEnv {ueSlot :: Integer, uePparams :: MAlonzo.Code.Ledger.Conway.Foreign.PParams.PParams, ueTreasury :: Integer}
  deriving (Show, Eq, Generic)
data UTxOState = MkUTxOState {utxo :: (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.HSMap (Integer, Integer) ((Either MAlonzo.Code.Ledger.Core.Foreign.Address.BaseAddr MAlonzo.Code.Ledger.Core.Foreign.Address.BootstrapAddr), (Integer, ((Maybe (Either Integer Integer)), (Maybe (Either MAlonzo.Code.Ledger.Conway.Foreign.Transaction.HSTimelock MAlonzo.Code.Ledger.Conway.Foreign.Transaction.HSPlutusScript)))))), fees :: Integer, deposits :: (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.HSMap MAlonzo.Code.Ledger.Conway.Foreign.Certs.DepositPurpose Integer), donations :: Integer}
  deriving (Show, Eq, Generic)
type UTxO = (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.HSMap (Integer, Integer) ((Either MAlonzo.Code.Ledger.Core.Foreign.Address.BaseAddr MAlonzo.Code.Ledger.Core.Foreign.Address.BootstrapAddr), (Integer, ((Maybe (Either Integer Integer)), (Maybe (Either MAlonzo.Code.Ledger.Conway.Foreign.Transaction.HSTimelock MAlonzo.Code.Ledger.Conway.Foreign.Transaction.HSPlutusScript))))))
type Redeemer = Integer
-- Ledger.Conway.Foreign.Utxo._.collectP2ScriptsWithContext
d_collectP2ScriptsWithContext_10 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_collectP2ScriptsWithContext_10
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.d_collectP2ScriptsWithContext_2962
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.credentialToP2Script
d_credentialToP2Script_12 ::
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Core.Specification.Address.T_Credential_20 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.T_HSPlutusScript_328
d_credentialToP2Script_12
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_credentialToP2Script_2920
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.credsNeeded
d_credsNeeded_14 ::
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_credsNeeded_14
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_credsNeeded_2844
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.evalP2Scripts
d_evalP2Scripts_16 ::
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] -> Bool
d_evalP2Scripts_16
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_evalP2Scripts_2970
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.getDatum
d_getDatum_18 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.ScriptPurpose.T_ScriptPurpose_2434 ->
  Maybe Integer
d_getDatum_18
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_getDatum_2690
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.indexedRdmrs
d_indexedRdmrs_20 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.ScriptPurpose.T_ScriptPurpose_2434 ->
  Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_indexedRdmrs_20
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.d_indexedRdmrs_2654
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.rdptr
d_rdptr_22 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.ScriptPurpose.T_ScriptPurpose_2434 ->
  Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rdptr_22
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.d_rdptr_2578
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.toScriptInput
d_toScriptInput_24 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_toScriptInput_24
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.d_toScriptInput_2938
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.txInfo
d_txInfo_26 ::
  MAlonzo.Code.Ledger.Conway.Foreign.Script.Base.T_HSLanguage_10 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Script.ScriptPurpose.T_TxInfo_2448
d_txInfo_26 v0 v1 v2 v3
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_txInfo_2718
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      v2 v3
-- Ledger.Conway.Foreign.Utxo._.txOutToDataHash
d_txOutToDataHash_28 ::
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 -> Maybe Integer
d_txOutToDataHash_28
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_txOutToDataHash_2916
-- Ledger.Conway.Foreign.Utxo._.txOutToP2Script
d_txOutToP2Script_30 ::
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.T_HSPlutusScript_328
d_txOutToP2Script_30
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_txOutToP2Script_2932
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._._⊢_⇀⦇_,UTXOS⦈_
d__'8866'_'8640''10631'_'44'UTXOS'10632'__34 a0 a1 a2 a3 = ()
-- Ledger.Conway.Foreign.Utxo._._⊢_⇀⦇_,UTXO⦈_
d__'8866'_'8640''10631'_'44'UTXO'10632'__36 a0 a1 a2 a3 = ()
-- Ledger.Conway.Foreign.Utxo._.HasCast-UTxOState
d_HasCast'45'UTxOState_38 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'UTxOState_38
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_HasCast'45'UTxOState_2562
-- Ledger.Conway.Foreign.Utxo._.Scripts-No-premises
d_Scripts'45'No'45'premises_42 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_Scripts'45'No'45'premises_42
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Utxo.d_Scripts'45'No'45'premises_2890
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.Scripts-Yes-premises
d_Scripts'45'Yes'45'premises_46 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_Scripts'45'Yes'45'premises_46
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Utxo.d_Scripts'45'Yes'45'premises_2888
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.UTXO-premises
d_UTXO'45'premises_50 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_UTXO'45'premises_50
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Utxo.d_UTXO'45'premises_3054
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo._.UTxOEnv
d_UTxOEnv_52 = ()
-- Ledger.Conway.Foreign.Utxo._.UTxOState
d_UTxOState_56 = ()
-- Ledger.Conway.Foreign.Utxo._.balance
d_balance_60 :: MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 -> Integer
d_balance_60
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_balance_2584
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.cbalance
d_cbalance_62 :: MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 -> Integer
d_cbalance_62
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_cbalance_2590
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.consumed
d_consumed_64 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  Integer
d_consumed_64
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_consumed_3398
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.depositRefunds
d_depositRefunds_66 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  Integer
d_depositRefunds_66
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_depositRefunds_3382
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.newDeposits
d_newDeposits_68 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  Integer
d_newDeposits_68
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_newDeposits_3390
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.outs
d_outs_70 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_outs_70
  = coe MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_outs_2578
-- Ledger.Conway.Foreign.Utxo._.produced
d_produced_72 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  Integer
d_produced_72
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_produced_3406
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.refScriptsSize
d_refScriptsSize_74 ::
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  Integer
d_refScriptsSize_74
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (let v1
             = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
                 (coe
                    MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
       coe
         (coe
            MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_refScriptsSize_2594
            (coe v0) (coe v1)))
-- Ledger.Conway.Foreign.Utxo._.totExUnits
d_totExUnits_76 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_totExUnits_76
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_totExUnits_2482
         (coe v0))
-- Ledger.Conway.Foreign.Utxo._.updateDeposits
d_updateDeposits_78 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_updateDeposits_78
  = let v0
          = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
              (coe
                 MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28) in
    coe
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_updateDeposits_3060
         (coe v0))
-- Ledger.Conway.Foreign.Utxo.UTxOEnv
d_UTxOEnv_91 = ()
type T_UTxOEnv_91 = UTxOEnv
pattern C_MkUTxOEnv_93 a0 a1 a2 = MkUTxOEnv a0 a1 a2
check_MkUTxOEnv_93 ::
  Integer ->
  MAlonzo.Code.Ledger.Conway.Foreign.PParams.T_PParams_11885 ->
  Integer -> T_UTxOEnv_91
check_MkUTxOEnv_93 = MkUTxOEnv
cover_UTxOEnv_91 :: UTxOEnv -> ()
cover_UTxOEnv_91 x
  = case x of
      MkUTxOEnv _ _ _ -> ()
-- Ledger.Conway.Foreign.Utxo._.UTxOEnv.pparams
d_pparams_94 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_94 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_pparams_2504
      (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOEnv.slot
d_slot_96 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  Integer
d_slot_96 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_slot_2502 (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOEnv.treasury
d_treasury_98 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  Integer
d_treasury_98 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_treasury_2506
      (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOState.deposits
d_deposits_102 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_deposits_102 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_deposits_2524
      (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOState.donations
d_donations_104 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  Integer
d_donations_104 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_donations_2526
      (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOState.fees
d_fees_106 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  Integer
d_fees_106 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_fees_2522 (coe v0)
-- Ledger.Conway.Foreign.Utxo._.UTxOState.utxo
d_utxo_108 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_utxo_108 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520 (coe v0)
-- Ledger.Conway.Foreign.Utxo._._⊢_⇀⦇_,UTXOW⦈_
d__'8866'_'8640''10631'_'44'UTXOW'10632'__112 a0 a1 a2 a3 = ()
-- Ledger.Conway.Foreign.Utxo._.UTXOW-inductive-premises
d_UTXOW'45'inductive'45'premises_116 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOEnv_2494 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_UTXOW'45'inductive'45'premises_116
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Utxow.d_UTXOW'45'inductive'45'premises_2992
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
      (coe
         MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
         (coe
            MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
-- Ledger.Conway.Foreign.Utxo.HsTy-UTxOEnv
d_HsTy'45'UTxOEnv_122 ::
  MAlonzo.Code.Class.HasHsType.Core.T_HasHsType_10
d_HsTy'45'UTxOEnv_122 = erased
-- Ledger.Conway.Foreign.Utxo.Conv-UTxOEnv
d_Conv'45'UTxOEnv_124 ::
  MAlonzo.Code.Class.Convertible.Core.T_Convertible_10
d_Conv'45'UTxOEnv_124
  = coe
      MAlonzo.Code.Class.Convertible.Core.C_constructor_24
      (coe
         (\ v0 ->
            case coe v0 of
              MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_constructor_2508 v1 v2 v3
                -> coe
                     C_MkUTxOEnv_93 (coe v1)
                     (coe
                        MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPParams_11887
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxBlockSize_362
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxTxSize_364
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxHeaderSize_366
                           (coe v2))
                        (coe
                           MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased () erased
                           (coe MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                           (coe
                              MAlonzo.Code.Data.Product.Base.du_map_128
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                 (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                              (coe
                                 (\ v4 ->
                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                      (coe
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxTxExUnits_368
                                 (coe v2))))
                        (coe
                           MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased () erased
                           (coe MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                           (coe
                              MAlonzo.Code.Data.Product.Base.du_map_128
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                 (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                              (coe
                                 (\ v4 ->
                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                      (coe
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxBlockExUnits_370
                                 (coe v2))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxValSize_372
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxCollateralInputs_374
                           (coe v2))
                        (coe
                           MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased () erased
                           (coe MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                           (coe
                              MAlonzo.Code.Data.Product.Base.du_map_128
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                 (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                              (coe
                                 (\ v4 ->
                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                      (coe
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.PParams.d_pv_376
                                 (coe v2))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_a_378 (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_b_380 (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_keyDeposit_382
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolDeposit_384
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_minPoolCost_386
                           (coe v2))
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                        -> coe
                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                             (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                      _ -> MAlonzo.RTE.mazUnreachableError))
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                        -> case coe v6 of
                                             0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                             _ -> coe
                                                    MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                    (coe v5) (coe v6)
                                      _ -> MAlonzo.RTE.mazUnreachableError)))
                           (MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_fromUnitInterval_72
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.PParams.d_monetaryExpansion_388
                                 (coe v2))))
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                        -> coe
                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                             (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                      _ -> MAlonzo.RTE.mazUnreachableError))
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                        -> case coe v6 of
                                             0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                             _ -> coe
                                                    MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                    (coe v5) (coe v6)
                                      _ -> MAlonzo.RTE.mazUnreachableError)))
                           (MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_fromUnitInterval_72
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.PParams.d_treasuryCut_390
                                 (coe v2))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_coinsPerUTxOByte_392
                           (coe v2))
                        (coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                        -> coe
                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                             (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                      _ -> MAlonzo.RTE.mazUnreachableError))
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                        -> case coe v6 of
                                             0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                             _ -> coe
                                                    MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                    (coe v5) (coe v6)
                                      _ -> MAlonzo.RTE.mazUnreachableError)))
                           (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_minFeeRefScriptCoinsPerByte_396
                              (coe v2)))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxRefScriptSizePerTx_398
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxRefScriptSizePerBlock_400
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Prelude.Numeric.PositiveNat.d_fromPosNat_16
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.PParams.d_refScriptCostStride_402
                              (coe v2)))
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                        -> coe
                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                             (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                      _ -> MAlonzo.RTE.mazUnreachableError))
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                        -> case coe v6 of
                                             0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                             _ -> coe
                                                    MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                    (coe v5) (coe v6)
                                      _ -> MAlonzo.RTE.mazUnreachableError)))
                           (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_refScriptCostMultiplier_404
                              (coe v2)))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_minUTxOValue_406
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Emax_408
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_nopt_410
                           (coe v2))
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                        -> coe
                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                             (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                      _ -> MAlonzo.RTE.mazUnreachableError))
                              (coe
                                 (\ v4 ->
                                    case coe v4 of
                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                        -> case coe v6 of
                                             0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                             _ -> coe
                                                    MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                    (coe v5) (coe v6)
                                      _ -> MAlonzo.RTE.mazUnreachableError)))
                           (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_a0_412
                              (coe v2)))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_collateralPercentage_414
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkLanguageCostModels_35
                           (coe
                              MAlonzo.Code.Class.Functor.Core.du_fmap_24
                              MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92 () erased
                              () erased
                              (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                    (coe
                                       MAlonzo.Code.Ledger.Conway.Foreign.Script.Base.d_Convert'45'HSLanguage_20)
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                       (coe (\ v4 -> coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
                                       (coe (\ v4 -> coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)))))
                              (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_costmdlsAssoc_416
                                    (coe v2)))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPoolThresholds_8881
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q1_276
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolThresholds_418
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q2a_278
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolThresholds_418
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q2b_280
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolThresholds_418
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q4_282
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolThresholds_418
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q5_284
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_poolThresholds_418
                                    (coe v2)))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkDrepThresholds_793
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P1_242
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P2a_244
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P2b_246
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P3_248
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P4_250
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5a_252
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5b_254
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5c_256
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5d_258
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2))))
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v5 v6
                                           -> coe
                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                (coe v5) (coe addInt (coe (1 :: Integer)) (coe v6))
                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                 (coe
                                    (\ v4 ->
                                       case coe v4 of
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v5 v6
                                           -> case coe v6 of
                                                0 -> coe MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                _ -> coe
                                                       MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                       (coe v5) (coe v6)
                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                              (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P6_260
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepThresholds_420
                                    (coe v2)))))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_ccMinSize_422
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_ccMaxTermLength_424
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_govActionLifetime_426
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_govActionDeposit_428
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepDeposit_430
                           (coe v2))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.PParams.d_drepActivity_432
                           (coe v2)))
                     (coe v3)
              _ -> MAlonzo.RTE.mazUnreachableError))
      (coe
         (\ v0 ->
            case coe v0 of
              C_MkUTxOEnv_93 v1 v2 v3
                -> coe
                     MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_constructor_2508
                     (coe v1)
                     (coe
                        MAlonzo.Code.Class.Convertible.Core.d_from_22
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                           (coe
                              (\ v4 ->
                                 case coe v4 of
                                   MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_436 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36 v37 v38 v39 v40
                                     -> coe
                                          MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPParams_11887
                                          (coe v5) (coe v6) (coe v7)
                                          (coe
                                             MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                             erased () erased
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                             (coe
                                                MAlonzo.Code.Data.Product.Base.du_map_128
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                   (coe
                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                (coe
                                                   (\ v41 ->
                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                        (coe
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                (coe v8)))
                                          (coe
                                             MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                             erased () erased
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                             (coe
                                                MAlonzo.Code.Data.Product.Base.du_map_128
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                   (coe
                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                (coe
                                                   (\ v41 ->
                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                        (coe
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                (coe v9)))
                                          (coe v10) (coe v11)
                                          (coe
                                             MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                             erased () erased
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                             (coe
                                                MAlonzo.Code.Data.Product.Base.du_map_128
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                   (coe
                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                (coe
                                                   (\ v41 ->
                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                        (coe
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                (coe v12)))
                                          (coe v13) (coe v14) (coe v15) (coe v16) (coe v17)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             (MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_fromUnitInterval_72
                                                (coe v18)))
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             (MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_fromUnitInterval_72
                                                (coe v19)))
                                          (coe v20) (coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v22)
                                          (coe v23) (coe v24)
                                          (coe
                                             MAlonzo.Code.Ledger.Prelude.Numeric.PositiveNat.d_fromPosNat_16
                                             (coe v25))
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v26)
                                          (coe v27) (coe v28) (coe v29)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v30)
                                          (coe v31)
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkLanguageCostModels_35
                                             (coe
                                                MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                () erased () erased
                                                (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                   (coe
                                                      MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                      (coe
                                                         MAlonzo.Code.Ledger.Conway.Foreign.Script.Base.d_Convert'45'HSLanguage_20)
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                         (coe
                                                            (\ v41 ->
                                                               coe
                                                                 MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
                                                         (coe
                                                            (\ v41 ->
                                                               coe
                                                                 MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)))))
                                                (MAlonzo.Code.Ledger.Conway.Specification.Script.Base.d_languageCostModels_446
                                                   (coe v32))))
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPoolThresholds_8881
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q1_276
                                                   (coe v33)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q2a_278
                                                   (coe v33)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q2b_280
                                                   (coe v33)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q4_282
                                                   (coe v33)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_Q5_284
                                                   (coe v33))))
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkDrepThresholds_793
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P1_242
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P2a_244
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P2b_246
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P3_248
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P4_250
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5a_252
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5b_254
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5c_256
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P5d_258
                                                   (coe v34)))
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                             -> coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                  (coe v42)
                                                                  (coe
                                                                     addInt (coe (1 :: Integer))
                                                                     (coe v43))
                                                           _ -> MAlonzo.RTE.mazUnreachableError))
                                                   (coe
                                                      (\ v41 ->
                                                         case coe v41 of
                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                             -> case coe v43 of
                                                                  0 -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                  _ -> coe
                                                                         MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                         (coe v42) (coe v43)
                                                           _ -> MAlonzo.RTE.mazUnreachableError)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.PParams.d_P6_260
                                                   (coe v34))))
                                          (coe v35) (coe v36) (coe v37) (coe v38) (coe v39)
                                          (coe v40)
                                   _ -> MAlonzo.RTE.mazUnreachableError))
                           (coe
                              (\ v4 ->
                                 case coe v4 of
                                   MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPParams_11887 v5 v6 v7 v8 v9 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29 v30 v31 v32 v33 v34 v35 v36 v37 v38 v39 v40
                                     -> coe
                                          MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_436
                                          (coe v5) (coe v6) (coe v7)
                                          (coe
                                             MAlonzo.Code.Data.Product.Base.du_map_128
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                (coe
                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                             (coe
                                                (\ v41 ->
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                     (coe
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                                erased () erased
                                                (coe
                                                   MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                v8))
                                          (coe
                                             MAlonzo.Code.Data.Product.Base.du_map_128
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                (coe
                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                             (coe
                                                (\ v41 ->
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                     (coe
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                                erased () erased
                                                (coe
                                                   MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                v9))
                                          (coe v10) (coe v11)
                                          (coe
                                             MAlonzo.Code.Data.Product.Base.du_map_128
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                (coe
                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                             (coe
                                                (\ v41 ->
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                     (coe
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                             (coe
                                                MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                                erased () erased
                                                (coe
                                                   MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                v12))
                                          (coe v13) (coe v14) (coe v15) (coe v16) (coe v17)
                                          (let v41
                                                 = MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_toUnitInterval_74
                                                     (coe
                                                        MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                        (coe
                                                           MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                           (coe
                                                              (\ v41 ->
                                                                 case coe v41 of
                                                                   MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                                     -> coe
                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                          (coe v42)
                                                                          (coe
                                                                             addInt
                                                                             (coe (1 :: Integer))
                                                                             (coe v43))
                                                                   _ -> MAlonzo.RTE.mazUnreachableError))
                                                           (coe
                                                              (\ v41 ->
                                                                 case coe v41 of
                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                                     -> case coe v43 of
                                                                          0 -> coe
                                                                                 MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                          _ -> coe
                                                                                 MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                 (coe v42) (coe v43)
                                                                   _ -> MAlonzo.RTE.mazUnreachableError)))
                                                        v18) in
                                           coe
                                             (case coe v41 of
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 v42
                                                  -> coe v42
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_nothing_18
                                                  -> coe
                                                       MAlonzo.Code.Ledger.Prelude.Foreign.Util.d_error_10
                                                       erased
                                                       (coe
                                                          MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                          ("Formal Spec: " :: Data.Text.Text)
                                                          (coe
                                                             MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                             (coe
                                                                MAlonzo.Code.Class.Show.Core.d_show_16
                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_Show'45'Rational_26
                                                                v18)
                                                             (" rational outside of unit interval"
                                                              ::
                                                              Data.Text.Text)))
                                                _ -> MAlonzo.RTE.mazUnreachableError))
                                          (let v41
                                                 = MAlonzo.Code.Ledger.Prelude.Numeric.UnitInterval.d_toUnitInterval_74
                                                     (coe
                                                        MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                        (coe
                                                           MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                           (coe
                                                              (\ v41 ->
                                                                 case coe v41 of
                                                                   MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                                     -> coe
                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                          (coe v42)
                                                                          (coe
                                                                             addInt
                                                                             (coe (1 :: Integer))
                                                                             (coe v43))
                                                                   _ -> MAlonzo.RTE.mazUnreachableError))
                                                           (coe
                                                              (\ v41 ->
                                                                 case coe v41 of
                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                                     -> case coe v43 of
                                                                          0 -> coe
                                                                                 MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                          _ -> coe
                                                                                 MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                 (coe v42) (coe v43)
                                                                   _ -> MAlonzo.RTE.mazUnreachableError)))
                                                        v19) in
                                           coe
                                             (case coe v41 of
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 v42
                                                  -> coe v42
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_nothing_18
                                                  -> coe
                                                       MAlonzo.Code.Ledger.Prelude.Foreign.Util.d_error_10
                                                       erased
                                                       (coe
                                                          MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                          ("Formal Spec: " :: Data.Text.Text)
                                                          (coe
                                                             MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                             (coe
                                                                MAlonzo.Code.Class.Show.Core.d_show_16
                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_Show'45'Rational_26
                                                                v19)
                                                             (" rational outside of unit interval"
                                                              ::
                                                              Data.Text.Text)))
                                                _ -> MAlonzo.RTE.mazUnreachableError))
                                          (coe v20) (coe MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v22)
                                          (coe v23) (coe v24)
                                          (let v41
                                                 = MAlonzo.Code.Ledger.Prelude.Numeric.PositiveNat.d_toPosNat_18
                                                     (coe v25) in
                                           coe
                                             (case coe v41 of
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_just_16 v42
                                                  -> coe v42
                                                MAlonzo.Code.Agda.Builtin.Maybe.C_nothing_18
                                                  -> coe
                                                       MAlonzo.Code.Ledger.Prelude.Foreign.Util.d_error_10
                                                       erased
                                                       ("Formal Spec: natural number is zero (not nonZero)"
                                                        ::
                                                        Data.Text.Text)
                                                _ -> MAlonzo.RTE.mazUnreachableError))
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v26)
                                          (coe v27) (coe v28) (coe v29)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v42 v43
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                               (coe v42)
                                                               (coe
                                                                  addInt (coe (1 :: Integer))
                                                                  (coe v43))
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v42 v43
                                                          -> case coe v43 of
                                                               0 -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                               _ -> coe
                                                                      MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                      (coe v42) (coe v43)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v30)
                                          (coe v31)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Specification.Script.Base.C_mkLanguageCostModels_448 v42
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkLanguageCostModels_35
                                                               (coe
                                                                  MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                  MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                  () erased () erased
                                                                  (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                     (coe
                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Conway.Foreign.Script.Base.d_Convert'45'HSLanguage_20)
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                           (coe
                                                                              (\ v43 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
                                                                           (coe
                                                                              (\ v43 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)))))
                                                                  v42)
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkLanguageCostModels_35 v42
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Script.Base.C_mkLanguageCostModels_448
                                                               (coe
                                                                  MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                  MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                  () erased () erased
                                                                  (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                     (coe
                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Conway.Foreign.Script.Base.d_Convert'45'HSLanguage_20)
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                           (coe
                                                                              (\ v43 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Agda.Builtin.Unit.C_tt_8))
                                                                           (coe
                                                                              (\ v43 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Agda.Builtin.Unit.C_tt_8)))))
                                                                  v42)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v32)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_286 v42 v43 v44 v45 v46
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPoolThresholds_8881
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v42)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v43)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v44)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v45)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v46)
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkPoolThresholds_8881 v42 v43 v44 v45 v46
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_286
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v42)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v43)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v44)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v45)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v48 v49
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v48)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v49))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v47 ->
                                                                           case coe v47 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v48 v49
                                                                               -> case coe v49 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v48)
                                                                                           (coe v49)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v46)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v33)
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Core.d_from_22
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_262 v42 v43 v44 v45 v46 v47 v48 v49 v50 v51
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkDrepThresholds_793
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v42)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v43)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v44)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v45)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v46)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v47)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v48)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v49)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v50)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v51)
                                                        _ -> MAlonzo.RTE.mazUnreachableError))
                                                (coe
                                                   (\ v41 ->
                                                      case coe v41 of
                                                        MAlonzo.Code.Ledger.Conway.Foreign.PParams.C_MkDrepThresholds_793 v42 v43 v44 v45 v46 v47 v48 v49 v50 v51
                                                          -> coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_262
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v42)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v43)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v44)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v45)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v46)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v47)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v48)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v49)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v50)
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Data.Rational.Base.C_mkℚ_24 v53 v54
                                                                               -> coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24
                                                                                    (coe v53)
                                                                                    (coe
                                                                                       addInt
                                                                                       (coe
                                                                                          (1 ::
                                                                                             Integer))
                                                                                       (coe v54))
                                                                             _ -> MAlonzo.RTE.mazUnreachableError))
                                                                     (coe
                                                                        (\ v52 ->
                                                                           case coe v52 of
                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C__'44'__24 v53 v54
                                                                               -> case coe v54 of
                                                                                    0 -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.d_0ℚ_184
                                                                                    _ -> coe
                                                                                           MAlonzo.Code.Data.Rational.Base.du__'47'__162
                                                                                           (coe v53)
                                                                                           (coe v54)
                                                                             _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                  v51)
                                                        _ -> MAlonzo.RTE.mazUnreachableError)))
                                             v34)
                                          (coe v35) (coe v36) (coe v37) (coe v38) (coe v39)
                                          (coe v40)
                                   _ -> MAlonzo.RTE.mazUnreachableError)))
                        v2)
                     (coe v3)
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Foreign.Utxo.HsTy-UTxOState
d_HsTy'45'UTxOState_126 ::
  MAlonzo.Code.Class.HasHsType.Core.T_HasHsType_10
d_HsTy'45'UTxOState_126 = erased
-- Ledger.Conway.Foreign.Utxo.Conv-UTxOState
d_Conv'45'UTxOState_128 ::
  MAlonzo.Code.Class.Convertible.Core.T_Convertible_10
d_Conv'45'UTxOState_128
  = coe
      MAlonzo.Code.Class.Convertible.Core.C_constructor_24
      (coe
         (\ v0 ->
            case coe v0 of
              MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528 v1 v2 v3 v4
                -> coe
                     C_MkUTxOState_1155
                     (coe
                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                              (coe
                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                    (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                    (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                       (coe
                                          MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                       (coe
                                          MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                       (coe
                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                       (coe
                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                (coe
                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                (coe
                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                          (coe
                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                           (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28 (coe v1))))
                     (coe v2)
                     (coe
                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                        (coe
                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                           (coe
                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                              (coe
                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84)
                                 (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                           (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28 (coe v3))))
                     (coe v4)
              _ -> MAlonzo.RTE.mazUnreachableError))
      (coe
         (\ v0 ->
            case coe v0 of
              C_MkUTxOState_1155 v1 v2 v3 v4
                -> coe
                     MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528
                     (coe
                        MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                        (coe
                           MAlonzo.Code.Axiom.Set.d_th_1516
                           (coe
                              MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                        (coe
                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4 () erased () erased
                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                        (coe
                           MAlonzo.Code.Class.Functor.Core.du_fmap_24
                           MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92 () erased
                           () erased
                           (\ v5 ->
                              coe
                                MAlonzo.Code.Data.Product.Base.du_map_128
                                (coe
                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                   (coe
                                      MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                      (coe
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                      (coe
                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                (coe
                                   (\ v6 ->
                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                        (coe
                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                           (coe
                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                              (coe
                                                 MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                              (coe
                                                 MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                           (coe
                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                              (coe
                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                              (coe
                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                 (coe
                                                    MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                    (coe
                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                       (coe
                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                       (coe
                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                 (coe
                                                    MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                    (coe
                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                       (coe
                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                       (coe
                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                (coe
                                   MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased ()
                                   erased (coe MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                   v5))
                           (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                              (coe v1))))
                     (coe v2)
                     (coe
                        MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                        (coe
                           MAlonzo.Code.Axiom.Set.d_th_1516
                           (coe
                              MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                        (let v5
                               = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                         coe
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DecEq'45'DepositPurpose_1226
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_govStructure_2674
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                    (coe v5)))))
                        (coe
                           MAlonzo.Code.Class.Functor.Core.du_fmap_24
                           MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92 () erased
                           () erased
                           (\ v5 ->
                              coe
                                MAlonzo.Code.Data.Product.Base.du_map_128
                                (coe
                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                   (coe
                                      MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84))
                                (coe
                                   (\ v6 ->
                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                        (coe
                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                (coe
                                   MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased ()
                                   erased (coe MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                   v5))
                           (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                              (coe v3))))
                     (coe v4)
              _ -> MAlonzo.RTE.mazUnreachableError))
-- Ledger.Conway.Foreign.Utxo.UTxOState
d_UTxOState_1153 = ()
type T_UTxOState_1153 = UTxOState
pattern C_MkUTxOState_1155 a0 a1 a2 a3 = MkUTxOState a0 a1 a2 a3
check_MkUTxOState_1155 ::
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSMap_52
    (MAlonzo.Code.Foreign.Haskell.Pair.T_Pair_22 () () Integer Integer)
    (MAlonzo.Code.Foreign.Haskell.Pair.T_Pair_22
       () ()
       (MAlonzo.Code.Foreign.Haskell.Either.T_Either_22
          () () MAlonzo.Code.Ledger.Core.Foreign.Address.T_BaseAddr_1313
          MAlonzo.Code.Ledger.Core.Foreign.Address.T_BootstrapAddr_2737)
       (MAlonzo.Code.Foreign.Haskell.Pair.T_Pair_22
          () () Integer
          (MAlonzo.Code.Foreign.Haskell.Pair.T_Pair_22
             () ()
             (MAlonzo.Code.Agda.Builtin.Maybe.T_Maybe_10
                ()
                (MAlonzo.Code.Foreign.Haskell.Either.T_Either_22
                   () () Integer Integer))
             (MAlonzo.Code.Agda.Builtin.Maybe.T_Maybe_10
                ()
                (MAlonzo.Code.Foreign.Haskell.Either.T_Either_22
                   () ()
                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_HSTimelock_2125
                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_HSPlutusScript_3139))))) ->
  Integer ->
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSMap_52
    MAlonzo.Code.Ledger.Conway.Foreign.Certs.T_DepositPurpose_2867
    Integer ->
  Integer -> T_UTxOState_1153
check_MkUTxOState_1155 = MkUTxOState
cover_UTxOState_1153 :: UTxOState -> ()
cover_UTxOState_1153 x
  = case x of
      MkUTxOState _ _ _ _ -> ()
-- Ledger.Conway.Foreign.Utxo._.utxo-step
utxoStep ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSComputationResult_116
    MAlonzo.Code.Agda.Builtin.String.T_String_6 T_UTxOState_1153
utxoStep = coe d_utxo'45'step_4726
d_utxo'45'step_4726 ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSComputationResult_116
    MAlonzo.Code.Agda.Builtin.String.T_String_6 T_UTxOState_1153
d_utxo'45'step_4726 v0 v1
  = coe
      MAlonzo.Code.Class.Convertible.Core.d_to_20
      (coe
         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Fun_34
         (coe d_Conv'45'UTxOState_128)
         (coe
            MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Fun_34
            (coe
               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34)
            (coe
               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.du_Conv'45'HSComputationResult_140
               (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvString_12)
               (coe d_Conv'45'UTxOState_128))))
      (coe
         MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased () erased
         (coe MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
         (coe
            MAlonzo.Code.Interface.ComputationalRelation.du_compute_348
            (coe
               MAlonzo.Code.Ledger.Conway.Conformance.Utxo.Properties.d_Computational'45'UTXO_2934
               (coe
                  MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                  (coe v0))
               (coe
                  MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
                  (coe v0))))
         (coe
            MAlonzo.Code.Class.Convertible.Core.d_from_22 d_Conv'45'UTxOEnv_124
            v1))
-- Ledger.Conway.Foreign.Utxo._.utxow-step
utxowStep ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSComputationResult_116
    MAlonzo.Code.Agda.Builtin.String.T_String_6 T_UTxOState_1153
utxowStep = coe d_utxow'45'step_4728
d_utxow'45'step_4728 ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.T_HSComputationResult_116
    MAlonzo.Code.Agda.Builtin.String.T_String_6 T_UTxOState_1153
d_utxow'45'step_4728 v0 v1
  = coe
      MAlonzo.Code.Class.Convertible.Core.d_to_20
      (coe
         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Fun_34
         (coe d_Conv'45'UTxOState_128)
         (coe
            MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Fun_34
            (coe
               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34)
            (coe
               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.du_Conv'45'HSComputationResult_140
               (coe MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvString_12)
               (coe d_Conv'45'UTxOState_128))))
      (coe
         MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 () erased () erased
         (coe MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
         (coe
            MAlonzo.Code.Interface.ComputationalRelation.du_compute_348
            (coe
               MAlonzo.Code.Ledger.Conway.Conformance.Utxow.Properties.d_Computational'45'UTXOW_2152
               (coe
                  MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                  (coe v0))
               (coe
                  MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
                  (coe v0))))
         (coe
            MAlonzo.Code.Class.Convertible.Core.d_from_22 d_Conv'45'UTxOEnv_124
            v1))
-- Ledger.Conway.Foreign.Utxo._.utxo-debug
utxoDebug ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
utxoDebug = coe d_utxo'45'debug_4730
d_utxo'45'debug_4730 ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
d_utxo'45'debug_4730 ~v0 v1 v2 v3 = du_utxo'45'debug_4730 v1 v2 v3
du_utxo'45'debug_4730 ::
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
du_utxo'45'debug_4730 v0 v1 v2
  = coe
      MAlonzo.Code.Data.String.Base.d_unlines_36
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe ("Consumed:" :: Data.Text.Text))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.String.Base.d__'43''43'__20
               ("\tInputs:      \t" :: Data.Text.Text)
               (coe
                  MAlonzo.Code.Data.Nat.Show.d_show_56
                  (coe
                     MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_balance_2584
                     (coe
                        MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                        (coe
                           MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                     (coe
                        MAlonzo.Code.Axiom.Set.Map.du__'8739'__1636
                        (coe
                           MAlonzo.Code.Axiom.Set.d_th_1516
                           (coe
                              MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                        (coe
                           MAlonzo.Code.Axiom.Set.d_'8712''45'sp_1648
                           MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8
                           erased
                           (coe
                              MAlonzo.Code.Class.DecEq.Instances.du_DecEq'45''215'_182
                              (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                              (coe MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                              d_Conv'45'UTxOState_128 v1))
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txIns_3488
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                 MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                 v2)))))))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe
                  MAlonzo.Code.Data.String.Base.d__'43''43'__20
                  ("\tMint:        \t" :: Data.Text.Text)
                  (coe
                     MAlonzo.Code.Data.Nat.Show.d_show_56
                     (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_mint_3522
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                           (coe
                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                              v2)))))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.String.Base.d__'43''43'__20
                     ("\tRefunds:     \t" :: Data.Text.Text)
                     (coe
                        MAlonzo.Code.Data.Nat.Show.d_show_56
                        (coe
                           MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base.d_inject_216
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin.du_Coin'45'TokenAlgebra_132)
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_depositRefunds_3382
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                 (coe
                                    MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_pparams_2504
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                    d_Conv'45'UTxOEnv_124 v0))
                              (coe
                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                    (coe
                                       (\ v3 ->
                                          case coe v3 of
                                            MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528 v4 v5 v6 v7
                                              -> coe
                                                   C_MkUTxOState_1155
                                                   (coe
                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                            (coe
                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                     (coe
                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                         (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                            (coe v4))))
                                                   (coe v5)
                                                   (coe
                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                            (coe
                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84)
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                         (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                            (coe v6))))
                                                   (coe v7)
                                            _ -> MAlonzo.RTE.mazUnreachableError))
                                    (coe
                                       (\ v3 ->
                                          case coe v3 of
                                            C_MkUTxOState_1155 v4 v5 v6 v7
                                              -> coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528
                                                   (coe
                                                      MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                      (coe
                                                         MAlonzo.Code.Axiom.Set.d_th_1516
                                                         (coe
                                                            MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                      (coe
                                                         MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                         () erased () erased
                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                         MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                      (coe
                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                         () erased () erased
                                                         (\ v8 ->
                                                            coe
                                                              MAlonzo.Code.Data.Product.Base.du_map_128
                                                              (coe
                                                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                 (coe
                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                    (coe
                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                    (coe
                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                              (coe
                                                                 (\ v9 ->
                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                      (coe
                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                         (coe
                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                            (coe
                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                            (coe
                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                         (coe
                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                            (coe
                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                            (coe
                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                               (coe
                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                  (coe
                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                     (coe
                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                     (coe
                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                               (coe
                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                  (coe
                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                     (coe
                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                     (coe
                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                              (coe
                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                 () erased () erased
                                                                 (coe
                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                 v8))
                                                         (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                            (coe v4))))
                                                   (coe v5)
                                                   (coe
                                                      MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                      (coe
                                                         MAlonzo.Code.Axiom.Set.d_th_1516
                                                         (coe
                                                            MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                      (let v8
                                                             = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                       coe
                                                         (coe
                                                            MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DecEq'45'DepositPurpose_1226
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_govStructure_2674
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                  (coe v8)))))
                                                      (coe
                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                         () erased () erased
                                                         (\ v8 ->
                                                            coe
                                                              MAlonzo.Code.Data.Product.Base.du_map_128
                                                              (coe
                                                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                 (coe
                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84))
                                                              (coe
                                                                 (\ v9 ->
                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                      (coe
                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                              (coe
                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                 () erased () erased
                                                                 (coe
                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                 v8))
                                                         (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                            (coe v6))))
                                                   (coe v7)
                                            _ -> MAlonzo.RTE.mazUnreachableError)))
                                 v1)
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                    v2))))))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe
                        MAlonzo.Code.Data.String.Base.d__'43''43'__20
                        ("\tWithdrawals: \t" :: Data.Text.Text)
                        (coe
                           MAlonzo.Code.Data.Nat.Show.d_show_56
                           (coe
                              MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base.d_inject_216
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin.du_Coin'45'TokenAlgebra_132)
                              (coe
                                 MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_indexedSum'7515'''_1468
                                 (let v3
                                        = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                  coe
                                    (let v4
                                           = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                               (coe v3) in
                                     coe
                                       (coe
                                          MAlonzo.Code.Ledger.Core.Specification.Address.du_DecEq'45'RewardAddress_340
                                          (coe
                                             MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Netw_332
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_globalConstants_1372
                                                (coe v4)))
                                          (coe
                                             MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'THash_26
                                             (coe
                                                MAlonzo.Code.Ledger.Core.Specification.Crypto.d_khs_220
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                   (coe v4))))
                                          (coe
                                             MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'ScriptHash_224
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                (coe v4))))))
                                 (coe
                                    MAlonzo.Code.Class.DecEq.Core.C_constructor_26
                                    (coe MAlonzo.Code.Data.Nat.Properties.d__'8799'__3032))
                                 (coe
                                    MAlonzo.Code.Class.CommutativeMonoid.Core.du_fromBundle_64
                                    (coe
                                       MAlonzo.Code.Data.Nat.Properties.d_'43''45'0'45'commutativeMonoid_3716))
                                 (coe (\ v3 -> v3))
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txWithdrawals_3506
                                    (coe
                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                       (coe
                                          MAlonzo.Code.Class.Convertible.Core.d_from_22
                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                          v2)))))))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.String.Base.d__'43''43'__20
                           ("\tTotal:       \t" :: Data.Text.Text)
                           (coe
                              MAlonzo.Code.Data.Nat.Show.d_show_56
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_consumed_3398
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                    (coe
                                       MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_pparams_2504
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                       d_Conv'45'UTxOEnv_124 v0))
                                 (coe
                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                       (coe
                                          (\ v3 ->
                                             case coe v3 of
                                               MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528 v4 v5 v6 v7
                                                 -> coe
                                                      C_MkUTxOState_1155
                                                      (coe
                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                            (coe
                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                  (coe
                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                     (coe
                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                     (coe
                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                            (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                               (coe v4))))
                                                      (coe v5)
                                                      (coe
                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                            (coe
                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84)
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                            (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                               (coe v6))))
                                                      (coe v7)
                                               _ -> MAlonzo.RTE.mazUnreachableError))
                                       (coe
                                          (\ v3 ->
                                             case coe v3 of
                                               C_MkUTxOState_1155 v4 v5 v6 v7
                                                 -> coe
                                                      MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528
                                                      (coe
                                                         MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                         (coe
                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                            (coe
                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                         (coe
                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                            () erased () erased
                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                         (coe
                                                            MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                            MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                            () erased () erased
                                                            (\ v8 ->
                                                               coe
                                                                 MAlonzo.Code.Data.Product.Base.du_map_128
                                                                 (coe
                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                    (coe
                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                       (coe
                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                       (coe
                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                 (coe
                                                                    (\ v9 ->
                                                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                         (coe
                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                            (coe
                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                               (coe
                                                                                  MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                               (coe
                                                                                  MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                            (coe
                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                               (coe
                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                               (coe
                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                  (coe
                                                                                     MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                     (coe
                                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                        (coe
                                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                        (coe
                                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                  (coe
                                                                                     MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                     (coe
                                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                        (coe
                                                                                           MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                        (coe
                                                                                           MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                                 (coe
                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                    () erased () erased
                                                                    (coe
                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                    v8))
                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                               (coe v4))))
                                                      (coe v5)
                                                      (coe
                                                         MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                         (coe
                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                            (coe
                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                         (let v8
                                                                = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                          coe
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DecEq'45'DepositPurpose_1226
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_govStructure_2674
                                                                  (coe
                                                                     MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                     (coe v8)))))
                                                         (coe
                                                            MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                            MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                            () erased () erased
                                                            (\ v8 ->
                                                               coe
                                                                 MAlonzo.Code.Data.Product.Base.du_map_128
                                                                 (coe
                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                    (coe
                                                                       MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84))
                                                                 (coe
                                                                    (\ v9 ->
                                                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                         (coe
                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                 (coe
                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                    () erased () erased
                                                                    (coe
                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                    v8))
                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                               (coe v6))))
                                                      (coe v7)
                                               _ -> MAlonzo.RTE.mazUnreachableError)))
                                    v1)
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                       MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                       v2)))))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe ("Produced:" :: Data.Text.Text))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                 ("\tOutputs:     \t" :: Data.Text.Text)
                                 (coe
                                    MAlonzo.Code.Data.Nat.Show.d_show_56
                                    (coe
                                       MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_balance_2584
                                       (coe
                                          MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                          (coe
                                             MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                       (coe
                                          MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_outs_2578
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                             (coe
                                                MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                v2))))))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe
                                    MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                    ("\tDonations:   \t" :: Data.Text.Text)
                                    (coe
                                       MAlonzo.Code.Data.Nat.Show.d_show_56
                                       (coe
                                          MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base.d_inject_216
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin.du_Coin'45'TokenAlgebra_132)
                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txDonation_3512
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                   v2))))))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                    (coe
                                       MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                       ("\tDeposits:    \t" :: Data.Text.Text)
                                       (coe
                                          MAlonzo.Code.Data.Nat.Show.d_show_56
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base.d_inject_216
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin.du_Coin'45'TokenAlgebra_132)
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_newDeposits_3390
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                   (coe
                                                      MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_pparams_2504
                                                   (coe
                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                      d_Conv'45'UTxOEnv_124 v0))
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                   (coe
                                                      MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                      (coe
                                                         (\ v3 ->
                                                            case coe v3 of
                                                              MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528 v4 v5 v6 v7
                                                                -> coe
                                                                     C_MkUTxOState_1155
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                                           (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                              (coe v4))))
                                                                     (coe v5)
                                                                     (coe
                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                        (coe
                                                                           MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84)
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                           (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                              (coe v6))))
                                                                     (coe v7)
                                                              _ -> MAlonzo.RTE.mazUnreachableError))
                                                      (coe
                                                         (\ v3 ->
                                                            case coe v3 of
                                                              C_MkUTxOState_1155 v4 v5 v6 v7
                                                                -> coe
                                                                     MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528
                                                                     (coe
                                                                        MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                        (coe
                                                                           MAlonzo.Code.Axiom.Set.d_th_1516
                                                                           (coe
                                                                              MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                        (coe
                                                                           MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                           () erased () erased
                                                                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                           MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                                        (coe
                                                                           MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                           MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                           () erased () erased
                                                                           (\ v8 ->
                                                                              coe
                                                                                MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                (coe
                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                   (coe
                                                                                      MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                      (coe
                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                      (coe
                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                (coe
                                                                                   (\ v9 ->
                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                        (coe
                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                           (coe
                                                                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                              (coe
                                                                                                 MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                              (coe
                                                                                                 MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                           (coe
                                                                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                              (coe
                                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                              (coe
                                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                    (coe
                                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                    (coe
                                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                                                (coe
                                                                                   MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                   () erased ()
                                                                                   erased
                                                                                   (coe
                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                   v8))
                                                                           (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                              (coe v4))))
                                                                     (coe v5)
                                                                     (coe
                                                                        MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                        (coe
                                                                           MAlonzo.Code.Axiom.Set.d_th_1516
                                                                           (coe
                                                                              MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                        (let v8
                                                                               = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                                         coe
                                                                           (coe
                                                                              MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DecEq'45'DepositPurpose_1226
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_govStructure_2674
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                                    (coe v8)))))
                                                                        (coe
                                                                           MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                           MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                           () erased () erased
                                                                           (\ v8 ->
                                                                              coe
                                                                                MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                (coe
                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                   (coe
                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84))
                                                                                (coe
                                                                                   (\ v9 ->
                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                        (coe
                                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                (coe
                                                                                   MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                   () erased ()
                                                                                   erased
                                                                                   (coe
                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                   v8))
                                                                           (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                              (coe v6))))
                                                                     (coe v7)
                                                              _ -> MAlonzo.RTE.mazUnreachableError)))
                                                   v1)
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                                   (coe
                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                      v2))))))
                                    (coe
                                       MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                       (coe
                                          MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                          ("\tFees:        \t" :: Data.Text.Text)
                                          (coe
                                             MAlonzo.Code.Data.Nat.Show.d_show_56
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Base.d_inject_216
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.TokenAlgebra.Coin.du_Coin'45'TokenAlgebra_132)
                                                (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txFee_3504
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                         MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                         v2))))))
                                       (coe
                                          MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                          (coe
                                             MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                             ("\tTotal:       \t" :: Data.Text.Text)
                                             (coe
                                                MAlonzo.Code.Data.Nat.Show.d_show_56
                                                (coe
                                                   MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_produced_3406
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                      (coe
                                                         MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_pparams_2504
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                         d_Conv'45'UTxOEnv_124 v0))
                                                   (coe
                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                         (coe
                                                            (\ v3 ->
                                                               case coe v3 of
                                                                 MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528 v4 v5 v6 v7
                                                                   -> coe
                                                                        C_MkUTxOState_1155
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                                              (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                 (coe v4))))
                                                                        (coe v5)
                                                                        (coe
                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                              (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                 (coe v6))))
                                                                        (coe v7)
                                                                 _ -> MAlonzo.RTE.mazUnreachableError))
                                                         (coe
                                                            (\ v3 ->
                                                               case coe v3 of
                                                                 C_MkUTxOState_1155 v4 v5 v6 v7
                                                                   -> coe
                                                                        MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_'10214'_'44'_'44'_'44'_'10215''7512'_2528
                                                                        (coe
                                                                           MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                           (coe
                                                                              MAlonzo.Code.Axiom.Set.d_th_1516
                                                                              (coe
                                                                                 MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                           (coe
                                                                              MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                              () erased () erased
                                                                              MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22
                                                                              MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                                           (coe
                                                                              MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                              MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                              () erased () erased
                                                                              (\ v8 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                   (coe
                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                      (coe
                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                         (coe
                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                         (coe
                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                   (coe
                                                                                      (\ v9 ->
                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                           (coe
                                                                                              MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                              (coe
                                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                              (coe
                                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                 (coe
                                                                                                    MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                    (coe
                                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                          (coe
                                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                          (coe
                                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                    (coe
                                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                       (coe
                                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                          (coe
                                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                          (coe
                                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22))))))))
                                                                                   (coe
                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                      () erased ()
                                                                                      erased
                                                                                      (coe
                                                                                         MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                      v8))
                                                                              (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                 (coe v4))))
                                                                        (coe v5)
                                                                        (coe
                                                                           MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                           (coe
                                                                              MAlonzo.Code.Axiom.Set.d_th_1516
                                                                              (coe
                                                                                 MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                           (let v8
                                                                                  = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                                            coe
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DecEq'45'DepositPurpose_1226
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_govStructure_2674
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                                       (coe v8)))))
                                                                           (coe
                                                                              MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                              MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                              () erased () erased
                                                                              (\ v8 ->
                                                                                 coe
                                                                                   MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                   (coe
                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                      (coe
                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DepositPurpose_84))
                                                                                   (coe
                                                                                      (\ v9 ->
                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                           (coe
                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                   (coe
                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                      () erased ()
                                                                                      erased
                                                                                      (coe
                                                                                         MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                      v8))
                                                                              (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                 (coe v6))))
                                                                        (coe v7)
                                                                 _ -> MAlonzo.RTE.mazUnreachableError)))
                                                      v1)
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                         MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                         v2)))))
                                          (coe
                                             MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                             (coe ("" :: Data.Text.Text))
                                             (coe
                                                MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                                (coe ("Reference Scripts Info:" :: Data.Text.Text))
                                                (coe
                                                   MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                                   (coe
                                                      MAlonzo.Code.Data.String.Base.d__'43''43'__20
                                                      ("\tTotal size: \t" :: Data.Text.Text)
                                                      (coe
                                                         MAlonzo.Code.Data.Nat.Show.d_show_56
                                                         (MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_refScriptsSize_2594
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSAbstractFunctions_3178
                                                               (coe
                                                                  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  d_Conv'45'UTxOState_128 v1))
                                                            (coe
                                                               MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                  (coe
                                                                     (\ v3 ->
                                                                        case coe v3 of
                                                                          MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3676 v4 v5 v6 v7 v8
                                                                            -> coe
                                                                                 MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTx_109949
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txIns_3488
                                                                                             (coe
                                                                                                v4))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_refInputs_3490
                                                                                             (coe
                                                                                                v4))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_collateralInputs_3492
                                                                                             (coe
                                                                                                v4))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_totalCollateral_3494
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_collateralReturn_3496
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                       () erased ()
                                                                                       erased
                                                                                       (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txOuts_3498
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txId_3500
                                                                                       (coe v4))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                       () erased ()
                                                                                       erased
                                                                                       (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txCerts_3502
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txFee_3504
                                                                                       (coe v4))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txWithdrawals_3506
                                                                                                (coe
                                                                                                   v4)))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                       () erased ()
                                                                                       erased
                                                                                       (coe
                                                                                          MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                                                                       (coe
                                                                                          MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (coe
                                                                                             (\ v9 ->
                                                                                                MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                  (coe
                                                                                                     MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                     (coe
                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txVldt_3508
                                                                                             (coe
                                                                                                v4))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txADhash_3510
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txDonation_3512
                                                                                       (coe v4))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                       () erased ()
                                                                                       erased
                                                                                       (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovVotes_3514
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                       () erased ()
                                                                                       erased
                                                                                       (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovProposals_3516
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txNetworkId_3518
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_currentTreasury_3520
                                                                                          (coe v4)))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_mint_3522
                                                                                       (coe v4))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_reqSignerHashes_3524
                                                                                             (coe
                                                                                                v4))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                       (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_scriptIntegrityHash_3526
                                                                                          (coe
                                                                                             v4))))
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                          (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_vkSigs_3642
                                                                                                (coe
                                                                                                   v5)))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_scripts_3644
                                                                                             (coe
                                                                                                v5))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                          (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txdats_3646
                                                                                             (coe
                                                                                                v5))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                          (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txrdmrs_3648
                                                                                                (coe
                                                                                                   v5))))))
                                                                                 (coe v6) (coe v7)
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                    v8)
                                                                          _ -> MAlonzo.RTE.mazUnreachableError))
                                                                  (coe
                                                                     (\ v3 ->
                                                                        case coe v3 of
                                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTx_109949 v4 v5 v6 v7 v8
                                                                            -> coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3676
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                                       (coe
                                                                                          (\ v9 ->
                                                                                             case coe
                                                                                                    v9 of
                                                                                               MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3528 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29
                                                                                                 -> coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            v10))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            v11))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            v12))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v13)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                         v14)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                         v15)
                                                                                                      (coe
                                                                                                         v16)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                                         v17)
                                                                                                      (coe
                                                                                                         v18)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                               (coe
                                                                                                                  v19))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (coe
                                                                                                               (\ v30 ->
                                                                                                                  MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                       (coe
                                                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                                            (coe
                                                                                                               v20)))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v21)
                                                                                                      (coe
                                                                                                         v22)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                                         v23)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                                         v24)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v25)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v26)
                                                                                                      (coe
                                                                                                         v27)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                            v28))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v29)
                                                                                               _ -> MAlonzo.RTE.mazUnreachableError))
                                                                                       (coe
                                                                                          (\ v9 ->
                                                                                             case coe
                                                                                                    v9 of
                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29
                                                                                                 -> coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3528
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v10))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v11))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v12))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v13)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                         v14)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                           (coe
                                                                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                         v15)
                                                                                                      (coe
                                                                                                         v16)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                                         v17)
                                                                                                      (coe
                                                                                                         v18)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (let v30
                                                                                                                = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                                                                          coe
                                                                                                            (let v31
                                                                                                                   = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                                                                       (coe
                                                                                                                          v30) in
                                                                                                             coe
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Core.Specification.Address.du_DecEq'45'RewardAddress_340
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Netw_332
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_globalConstants_1372
                                                                                                                        (coe
                                                                                                                           v31)))
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'THash_26
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Core.Specification.Crypto.d_khs_220
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                                                                                           (coe
                                                                                                                              v31))))
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'ScriptHash_224
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                                                                                        (coe
                                                                                                                           v31))))))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                            MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            (\ v30 ->
                                                                                                               coe
                                                                                                                 MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230))
                                                                                                                 (coe
                                                                                                                    (\ v31 ->
                                                                                                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                         (coe
                                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                                    v30))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                               (coe
                                                                                                                  v19))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                         (coe
                                                                                                            (\ v30 ->
                                                                                                               MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                            v20))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v21)
                                                                                                      (coe
                                                                                                         v22)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                                         v23)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                         ()
                                                                                                         erased
                                                                                                         ()
                                                                                                         erased
                                                                                                         (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                                         v24)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v25)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v26)
                                                                                                      (coe
                                                                                                         v27)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v28))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                         v29)
                                                                                               _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                                    v4)
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                                       (coe
                                                                                          (\ v9 ->
                                                                                             case coe
                                                                                                    v9 of
                                                                                               MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3652 v10 v11 v12 v13
                                                                                                 -> coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                            (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                               (coe
                                                                                                                  v10))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                                            v11))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                            v12))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                        (coe
                                                                                                                           MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                                            (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                               (coe
                                                                                                                  v13))))
                                                                                               _ -> MAlonzo.RTE.mazUnreachableError))
                                                                                       (coe
                                                                                          (\ v9 ->
                                                                                             case coe
                                                                                                    v9 of
                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155 v10 v11 v12 v13
                                                                                                 -> coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3652
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_DecEq'45'HSVKey_22)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                            MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            (\ v14 ->
                                                                                                               coe
                                                                                                                 MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40))
                                                                                                                 (coe
                                                                                                                    (\ v15 ->
                                                                                                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                         (coe
                                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                                    v14))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                               (coe
                                                                                                                  v10))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v11))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                               (coe
                                                                                                                  v12))))
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                            (coe
                                                                                                               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_DecEq'45'Tag_22
                                                                                                            MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                            MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                            ()
                                                                                                            erased
                                                                                                            ()
                                                                                                            erased
                                                                                                            (\ v14 ->
                                                                                                               coe
                                                                                                                 MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                       (coe
                                                                                                                          MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                                                       (coe
                                                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                                 (coe
                                                                                                                    (\ v15 ->
                                                                                                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                         (coe
                                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                            (coe
                                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                            (coe
                                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                               (coe
                                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                               (coe
                                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    ()
                                                                                                                    erased
                                                                                                                    (coe
                                                                                                                       MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                                    v14))
                                                                                                            (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                               (coe
                                                                                                                  v13))))
                                                                                               _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                                    v5)
                                                                                 (coe v6) (coe v7)
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                    v8)
                                                                          _ -> MAlonzo.RTE.mazUnreachableError)))
                                                               v2))))
                                                   (coe
                                                      MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16))))))))))))))))
-- Ledger.Conway.Foreign.Utxo._.utxow-debug
utxowDebug ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
utxowDebug = coe d_utxow'45'debug_4810
d_utxow'45'debug_4810 ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOEnv_91 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
d_utxow'45'debug_4810 v0 ~v1 v2 v3
  = du_utxow'45'debug_4810 v0 v2 v3
du_utxow'45'debug_4810 ::
  MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.T_ExternalFunctions_8 ->
  T_UTxOState_1153 ->
  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.T_Tx_109947 ->
  MAlonzo.Code.Agda.Builtin.String.T_String_6
du_utxow'45'debug_4810 v0 v1 v2
  = coe
      MAlonzo.Code.Data.String.Base.d_unlines_36
      (coe
         MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
         (coe ("neededVKeyHashes utxo txb = " :: Data.Text.Text))
         (coe
            MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
            (coe
               MAlonzo.Code.Data.String.Base.d_braces_48
               (coe
                  MAlonzo.Code.Data.String.Base.d_intersperse_30
                  (", " :: Data.Text.Text)
                  (coe
                     MAlonzo.Code.Data.List.Base.du_map_22
                     (coe
                        MAlonzo.Code.Class.Show.Core.d_show_16
                        (coe MAlonzo.Code.Class.Show.Instances.d_Show'45'ℕ_36))
                     (coe
                        MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                        (coe
                           MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_finiteness_1232
                           (coe
                              MAlonzo.Code.Axiom.Set.du_mapPartial_604
                              (MAlonzo.Code.Axiom.Set.d_th_1516
                                 (coe
                                    MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                              (\ v3 ->
                                 coe
                                   MAlonzo.Code.Ledger.Core.Specification.Address.du_isKeyHashObj_46
                                   (coe MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30 (coe v3)))
                              (coe
                                 MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_credsNeeded_2844
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                    (coe
                                       MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                       d_Conv'45'UTxOState_128 v1))
                                 (coe
                                    MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                    (coe
                                       MAlonzo.Code.Class.Convertible.Core.d_from_22
                                       MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                       v2)))))))))
            (coe
               MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
               (coe ("\nwitsKeyHashes = " :: Data.Text.Text))
               (coe
                  MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                  (coe
                     MAlonzo.Code.Data.String.Base.d_braces_48
                     (coe
                        MAlonzo.Code.Data.String.Base.d_intersperse_30
                        (", " :: Data.Text.Text)
                        (coe
                           MAlonzo.Code.Data.List.Base.du_map_22
                           (coe
                              MAlonzo.Code.Class.Show.Core.d_show_16
                              (coe MAlonzo.Code.Class.Show.Instances.d_Show'45'ℕ_36))
                           (coe
                              MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                              (coe
                                 MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_finiteness_1232
                                 (coe
                                    MAlonzo.Code.Axiom.Set.du_map_426
                                    (MAlonzo.Code.Axiom.Set.d_th_1516
                                       (coe
                                          MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                    (\ v3 ->
                                       MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_hvkStoredHash_18
                                         (coe v3))
                                    (coe
                                       MAlonzo.Code.Class.IsSet.du_dom_588
                                       (coe
                                          MAlonzo.Code.Axiom.Set.d_th_1516
                                          (coe
                                             MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                       (coe MAlonzo.Code.Class.IsSet.du_IsSet'45'Map_596)
                                       (coe
                                          MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_vkSigs_3642
                                          (coe
                                             MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44 ()
                                             erased () erased
                                             (coe MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                             (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_wits_3668
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                   v2)))))))))))
                  (coe
                     MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                     (coe ("\nneededScriptHashes = " :: Data.Text.Text))
                     (coe
                        MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                        (coe
                           MAlonzo.Code.Data.String.Base.d_braces_48
                           (coe
                              MAlonzo.Code.Data.String.Base.d_intersperse_30
                              (", " :: Data.Text.Text)
                              (coe
                                 MAlonzo.Code.Data.List.Base.du_map_22
                                 (coe
                                    MAlonzo.Code.Class.Show.Core.d_show_16
                                    (coe MAlonzo.Code.Class.Show.Instances.d_Show'45'ℕ_36))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                    (coe
                                       MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_finiteness_1232
                                       (coe
                                          MAlonzo.Code.Axiom.Set.du_mapPartial_604
                                          (MAlonzo.Code.Axiom.Set.d_th_1516
                                             (coe
                                                MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                          (\ v3 ->
                                             coe
                                               MAlonzo.Code.Ledger.Core.Specification.Address.du_isScriptObj_68
                                               (coe
                                                  MAlonzo.Code.Agda.Builtin.Sigma.d_snd_30
                                                  (coe v3)))
                                          (coe
                                             MAlonzo.Code.Ledger.Conway.Specification.Script.Validation.du_credsNeeded_2844
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                (coe
                                                   MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28))
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                   d_Conv'45'UTxOState_128 v1))
                                             (coe
                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
                                                (coe
                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                   MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                   v2)))))))))
                        (coe
                           MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                           (coe ("\nrefScriptHashes = " :: Data.Text.Text))
                           (coe
                              MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                              (coe
                                 MAlonzo.Code.Data.String.Base.d_braces_48
                                 (coe
                                    MAlonzo.Code.Data.String.Base.d_intersperse_30
                                    (", " :: Data.Text.Text)
                                    (coe
                                       MAlonzo.Code.Data.List.Base.du_map_22
                                       (coe
                                          MAlonzo.Code.Class.Show.Core.d_show_16
                                          (coe MAlonzo.Code.Class.Show.Instances.d_Show'45'ℕ_36))
                                       (coe
                                          MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                          (coe
                                             MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_finiteness_1232
                                             (coe
                                                MAlonzo.Code.Axiom.Set.du_map_426
                                                (MAlonzo.Code.Axiom.Set.d_th_1516
                                                   (coe
                                                      MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                (MAlonzo.Code.Interface.TypeClasses.Hashable.d_hash_18
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_hashRespectsUnion_400
                                                      (coe
                                                         MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_Hashable'45'HSTimelock_318)
                                                      (coe
                                                         MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_Hashable'45'HSPlutusScript_360)))
                                                (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_refScripts_3736
                                                   (coe
                                                      MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                      (coe v0))
                                                   (coe
                                                      MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                      () erased () erased
                                                      (coe
                                                         MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                      (coe
                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                            (coe
                                                               (\ v3 ->
                                                                  case coe v3 of
                                                                    MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3676 v4 v5 v6 v7 v8
                                                                      -> coe
                                                                           MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTx_109949
                                                                           (coe
                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txIns_3488
                                                                                       (coe v4))))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_refInputs_3490
                                                                                       (coe v4))))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_collateralInputs_3492
                                                                                       (coe v4))))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_totalCollateral_3494
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_collateralReturn_3496
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                 MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                 () erased () erased
                                                                                 (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txOuts_3498
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txId_3500
                                                                                 (coe v4))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                 MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                 () erased () erased
                                                                                 (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txCerts_3502
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txFee_3504
                                                                                 (coe v4))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txWithdrawals_3506
                                                                                          (coe
                                                                                             v4)))))
                                                                              (coe
                                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                 () erased () erased
                                                                                 (coe
                                                                                    MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                                                                 (coe
                                                                                    MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (coe
                                                                                       (\ v9 ->
                                                                                          MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                            (coe
                                                                                               MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                               (coe
                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txVldt_3508
                                                                                       (coe v4))))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txADhash_3510
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txDonation_3512
                                                                                 (coe v4))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                 MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                 () erased () erased
                                                                                 (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovVotes_3514
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                 MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                 () erased () erased
                                                                                 (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovProposals_3516
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txNetworkId_3518
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_currentTreasury_3520
                                                                                    (coe v4)))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_mint_3522
                                                                                 (coe v4))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_reqSignerHashes_3524
                                                                                       (coe v4))))
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                    (coe
                                                                                       MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                 (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_scriptIntegrityHash_3526
                                                                                    (coe v4))))
                                                                           (coe
                                                                              MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                    (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_vkSigs_3642
                                                                                          (coe
                                                                                             v5)))))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                          (coe
                                                                                             MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_scripts_3644
                                                                                       (coe v5))))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                    (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txdats_3646
                                                                                       (coe v5))))
                                                                              (coe
                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                    (coe
                                                                                       MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                       (coe
                                                                                          MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                          (coe
                                                                                             MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                             (coe
                                                                                                MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                             (coe
                                                                                                MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                    (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                       (coe
                                                                                          MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txrdmrs_3648
                                                                                          (coe
                                                                                             v5))))))
                                                                           (coe v6) (coe v7)
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                              v8)
                                                                    _ -> MAlonzo.RTE.mazUnreachableError))
                                                            (coe
                                                               (\ v3 ->
                                                                  case coe v3 of
                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTx_109949 v4 v5 v6 v7 v8
                                                                      -> coe
                                                                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3676
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                                 (coe
                                                                                    (\ v9 ->
                                                                                       case coe
                                                                                              v9 of
                                                                                         MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3528 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29
                                                                                           -> coe
                                                                                                MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      v10))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      v11))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      v12))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v13)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                   v14)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                   v15)
                                                                                                (coe
                                                                                                   v16)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                                   v17)
                                                                                                (coe
                                                                                                   v18)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                         (coe
                                                                                                            v19))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.du_pair'45'toFFI_92)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (coe
                                                                                                         (\ v30 ->
                                                                                                            MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                                      (coe
                                                                                                         v20)))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v21)
                                                                                                (coe
                                                                                                   v22)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                                   v23)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                                   v24)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v25)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v26)
                                                                                                (coe
                                                                                                   v27)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                      v28))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v29)
                                                                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                                                                 (coe
                                                                                    (\ v9 ->
                                                                                       case coe
                                                                                              v9 of
                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxBody_12213 v10 v11 v12 v13 v14 v15 v16 v17 v18 v19 v20 v21 v22 v23 v24 v25 v26 v27 v28 v29
                                                                                           -> coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3528
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v10))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v11))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v12))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v13)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                   v14)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BaseAddr_222)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'BootstrapAddr_226))
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                                     (coe
                                                                                                                        MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))))))
                                                                                                   v15)
                                                                                                (coe
                                                                                                   v16)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Certs.d_Conv'45'DCert_164))
                                                                                                   v17)
                                                                                                (coe
                                                                                                   v18)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (let v30
                                                                                                          = MAlonzo.Code.Ledger.Core.Foreign.ExternalFunctions.d_dummyExternalFunctions_28 in
                                                                                                    coe
                                                                                                      (let v31
                                                                                                             = MAlonzo.Code.Ledger.Conway.Foreign.ExternalStructures.d_HSTransactionStructure_704
                                                                                                                 (coe
                                                                                                                    v30) in
                                                                                                       coe
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Core.Specification.Address.du_DecEq'45'RewardAddress_340
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Specification.Epoch.d_DecEq'45'Netw_332
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_globalConstants_1372
                                                                                                                  (coe
                                                                                                                     v31)))
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'THash_26
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Core.Specification.Crypto.d_khs_220
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                                                                                     (coe
                                                                                                                        v31))))
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'ScriptHash_224
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_cryptoStructure_1414
                                                                                                                  (coe
                                                                                                                     v31))))))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                      MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      (\ v30 ->
                                                                                                         coe
                                                                                                           MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Ledger.Core.Foreign.Address.d_Conv'45'RewardAddress_230))
                                                                                                           (coe
                                                                                                              (\ v31 ->
                                                                                                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                   (coe
                                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                              ()
                                                                                                              erased
                                                                                                              ()
                                                                                                              erased
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                              v30))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                         (coe
                                                                                                            v19))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                   (coe
                                                                                                      (\ v30 ->
                                                                                                         MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'Maybe_16
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                      v20))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v21)
                                                                                                (coe
                                                                                                   v22)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Gov.Core.d_Conv'45'GovVote_120))
                                                                                                   v23)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                   MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                   ()
                                                                                                   erased
                                                                                                   ()
                                                                                                   erased
                                                                                                   (MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Gov.d_Conv'45'GovProposal_894))
                                                                                                   v24)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v25)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v26)
                                                                                                (coe
                                                                                                   v27)
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v28))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                   v29)
                                                                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                              v4)
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.C_constructor_24
                                                                                 (coe
                                                                                    (\ v9 ->
                                                                                       case coe
                                                                                              v9 of
                                                                                         MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3652 v10 v11 v12 v13
                                                                                           -> coe
                                                                                                MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                      (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                         (coe
                                                                                                            v10))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                                      v11))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSSet_74
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                      v12))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.C_MkHSMap_62
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_to_20
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                               (coe
                                                                                                                  MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                  (coe
                                                                                                                     MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                                      (MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                                                                         (coe
                                                                                                            v13))))
                                                                                         _ -> MAlonzo.RTE.mazUnreachableError))
                                                                                 (coe
                                                                                    (\ v9 ->
                                                                                       case coe
                                                                                              v9 of
                                                                                         MAlonzo.Code.Ledger.Conway.Foreign.Transaction.C_MkTxWitnesses_4155 v10 v11 v12 v13
                                                                                           -> coe
                                                                                                MAlonzo.Code.Ledger.Conway.Specification.Transaction.C_constructor_3652
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_DecEq'45'HSVKey_22)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                      MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      (\ v14 ->
                                                                                                         coe
                                                                                                           MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Ledger.Core.Foreign.Crypto.Base.d_Conv'45'HSVKey_40))
                                                                                                           (coe
                                                                                                              (\ v15 ->
                                                                                                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                   (coe
                                                                                                                      MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                              ()
                                                                                                              erased
                                                                                                              ()
                                                                                                              erased
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                              v14))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                         (coe
                                                                                                            v10))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Either_10
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSTimelock_18)
                                                                                                            (coe
                                                                                                               MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'HSPlutusScript_22)))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v11))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.du_fromList_456
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                      (coe
                                                                                                         MAlonzo.Code.Class.Convertible.Instances.du_Convertible'45'List_22
                                                                                                         (coe
                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_elems_72
                                                                                                         (coe
                                                                                                            v12))))
                                                                                                (coe
                                                                                                   MAlonzo.Code.Axiom.Set.Map.du_fromList'7504'_612
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Axiom.Set.d_th_1516
                                                                                                      (coe
                                                                                                         MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Prelude.d_DecEq'45''215''8242'_4
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_DecEq'45'Tag_22
                                                                                                      MAlonzo.Code.Class.DecEq.Instances.d_DecEq'45'ℕ_22)
                                                                                                   (coe
                                                                                                      MAlonzo.Code.Class.Functor.Core.du_fmap_24
                                                                                                      MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92
                                                                                                      ()
                                                                                                      erased
                                                                                                      ()
                                                                                                      erased
                                                                                                      (\ v14 ->
                                                                                                         coe
                                                                                                           MAlonzo.Code.Data.Product.Base.du_map_128
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tag_10)
                                                                                                                 (coe
                                                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))
                                                                                                           (coe
                                                                                                              (\ v15 ->
                                                                                                                 MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                                                                   (coe
                                                                                                                      MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                      (coe
                                                                                                                         MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                      (coe
                                                                                                                         MAlonzo.Code.Class.Convertible.Foreign.du_Convertible'45'Pair_6
                                                                                                                         (coe
                                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)
                                                                                                                         (coe
                                                                                                                            MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10)))))
                                                                                                           (coe
                                                                                                              MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                                                                              ()
                                                                                                              erased
                                                                                                              ()
                                                                                                              erased
                                                                                                              (coe
                                                                                                                 MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                                                                              v14))
                                                                                                      (MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_assocList_60
                                                                                                         (coe
                                                                                                            v13))))
                                                                                         _ -> MAlonzo.RTE.mazUnreachableError)))
                                                                              v5)
                                                                           (coe v6) (coe v7)
                                                                           (coe
                                                                              MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                              (coe
                                                                                 MAlonzo.Code.Class.Convertible.Core.du_Functor'8658'Convertible_62
                                                                                 (coe
                                                                                    MAlonzo.Code.Class.Functor.Instances.d_Functor'45'Maybe_6)
                                                                                 (coe
                                                                                    MAlonzo.Code.Ledger.Prelude.Foreign.HSTypes.d_iConvNat_10))
                                                                              v8)
                                                                    _ -> MAlonzo.RTE.mazUnreachableError)))
                                                         v2))
                                                   (coe
                                                      MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                      () erased () erased
                                                      (coe
                                                         MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                      (MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520
                                                         (coe
                                                            MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                            d_Conv'45'UTxOState_128 v1))))))))))
                              (coe
                                 MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
                                 (coe ("\nwitsScriptHashes = " :: Data.Text.Text))
                                 (coe
                                    MAlonzo.Code.Agda.Builtin.List.C__'8759'__22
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
                                                   MAlonzo.Code.Class.Show.Instances.d_Show'45'ℕ_36))
                                             (coe
                                                MAlonzo.Code.Agda.Builtin.Sigma.d_fst_28
                                                (coe
                                                   MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.du_finiteness_1232
                                                   (coe
                                                      MAlonzo.Code.Axiom.Set.du_map_426
                                                      (MAlonzo.Code.Axiom.Set.d_th_1516
                                                         (coe
                                                            MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
                                                      (MAlonzo.Code.Interface.TypeClasses.Hashable.d_hash_18
                                                         (coe
                                                            MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_hashRespectsUnion_400
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_Hashable'45'HSTimelock_318)
                                                            (coe
                                                               MAlonzo.Code.Ledger.Conway.Foreign.Script.Structure.du_Hashable'45'HSPlutusScript_360)))
                                                      (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_scripts_3644
                                                         (coe
                                                            MAlonzo.Code.Foreign.Haskell.Coerce.d_coerce_44
                                                            () erased () erased
                                                            (coe
                                                               MAlonzo.Code.Foreign.Haskell.Coerce.C_TrustMe_40)
                                                            (MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_wits_3668
                                                               (coe
                                                                  MAlonzo.Code.Class.Convertible.Core.d_from_22
                                                                  MAlonzo.Code.Ledger.Conway.Foreign.Transaction.d_Conv'45'Tx_34
                                                                  v2))))))))))
                                    (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))))))))
