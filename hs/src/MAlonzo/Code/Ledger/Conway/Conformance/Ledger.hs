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

module MAlonzo.Code.Ledger.Conway.Conformance.Ledger where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.List
import qualified MAlonzo.Code.Agda.Builtin.Reflection
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Data.List.Base
import qualified MAlonzo.Code.Data.Product.Nary.NonDependent
import qualified MAlonzo.Code.Data.Sum.Base
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Certs
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Gov
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Utxow
import qualified MAlonzo.Code.Ledger.Conway.Specification.Abstract
import qualified MAlonzo.Code.Ledger.Conway.Specification.Certs
import qualified MAlonzo.Code.Ledger.Conway.Specification.Enact
import qualified MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions
import qualified MAlonzo.Code.Ledger.Conway.Specification.Ledger
import qualified MAlonzo.Code.Ledger.Conway.Specification.PParams
import qualified MAlonzo.Code.Ledger.Conway.Specification.Transaction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Utxo
import qualified MAlonzo.Code.Ledger.Core.Specification.Address
import qualified MAlonzo.Code.Ledger.Core.Specification.Epoch
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Derive

-- _.Tx
d_Tx_628 a0 = ()
-- _.epoch
d_epoch_712 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  AgdaAny -> AgdaAny
d_epoch_712 v0
  = coe
      MAlonzo.Code.Ledger.Core.Specification.Epoch.d_epoch_92
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_epochStructure_1804
         (coe v0))
-- _.Tx.body
d_body_1952 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3454
d_body_1952 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3670
      (coe v0)
-- _.Tx.isValid
d_isValid_1954 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658 ->
  Bool
d_isValid_1954 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_isValid_3676
      (coe v0)
-- _.Tx.txAD
d_txAD_1956 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658 ->
  Maybe AgdaAny
d_txAD_1956 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txAD_3678
      (coe v0)
-- _.Tx.txsize
d_txsize_1958 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658 ->
  Integer
d_txsize_1958 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txsize_3674
      (coe v0)
-- _.Tx.wits
d_wits_1960 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxWitnesses_3636
d_wits_1960 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_wits_3672
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,GOVS⦈_
d__'8866'_'8640''10631'_'44'GOVS'10632'__2134 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Gov.T_GovEnv_2964 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] -> ()
d__'8866'_'8640''10631'_'44'GOVS'10632'__2134 = erased
-- Ledger.Conway.Conformance.Ledger._.GovState
d_GovState_2140 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  ()
d_GovState_2140 = erased
-- Ledger.Conway.Conformance.Ledger._.HasCast-GovEnv
d_HasCast'45'GovEnv_2142 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'GovEnv_2142 ~v0 ~v1 = du_HasCast'45'GovEnv_2142
du_HasCast'45'GovEnv_2142 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'GovEnv_2142
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Gov.du_HasCast'45'GovEnv_2996
-- Ledger.Conway.Conformance.Ledger._.UTxOState
d_UTxOState_2184 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.updateDeposits
d_updateDeposits_2206 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3454 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_updateDeposits_2206 v0 ~v1 = du_updateDeposits_2206 v0
du_updateDeposits_2206 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3454 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_updateDeposits_2206 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_updateDeposits_2996
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.deposits
d_deposits_2230 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_deposits_2230 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_deposits_2530
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.donations
d_donations_2232 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516 ->
  Integer
d_donations_2232 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_donations_2532
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.fees
d_fees_2234 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516 ->
  Integer
d_fees_2234 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_fees_2528 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.utxo
d_utxo_2236 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_utxo_2236 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2526 (coe v0)
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,UTXOW⦈_
d__'8866'_'8640''10631'_'44'UTXOW'10632'__2240 a0 a1 a2 a3 a4 a5
  = ()
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,CERTS⦈_
d__'8866'_'8640''10631'_'44'CERTS'10632'__2252 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertEnv_1398 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1358] ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618 -> ()
d__'8866'_'8640''10631'_'44'CERTS'10632'__2252 = erased
-- Ledger.Conway.Conformance.Ledger._.CertState
d_CertState_2288 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.HasCast-CertEnv
d_HasCast'45'CertEnv_2362 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'CertEnv_2362 ~v0 ~v1 = du_HasCast'45'CertEnv_2362
du_HasCast'45'CertEnv_2362 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'CertEnv_2362
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.du_HasCast'45'CertEnv_1622
-- Ledger.Conway.Conformance.Ledger._.CertState.dState
d_dState_2572 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1582
d_dState_2572 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.CertState.gState
d_gState_2574 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_GState_1602
d_gState_2574 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_gState_1630 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.CertState.pState
d_pState_2576 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1438
d_pState_2576 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_pState_1628 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.HasCast-LEnv
d_HasCast'45'LEnv_2698 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'LEnv_2698 ~v0 ~v1 = du_HasCast'45'LEnv_2698
du_HasCast'45'LEnv_2698 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'LEnv_2698
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasCast'45'LEnv_3042
-- Ledger.Conway.Conformance.Ledger._.LEnv
d_LEnv_2700 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.allColdCreds
d_allColdCreds_2704 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186 ->
  [MAlonzo.Code.Ledger.Core.Specification.Address.T_Credential_20]
d_allColdCreds_2704 ~v0 ~v1 = du_allColdCreds_2704
du_allColdCreds_2704 ::
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186 ->
  [MAlonzo.Code.Ledger.Core.Specification.Address.T_Credential_20]
du_allColdCreds_2704
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_allColdCreds_3112
-- Ledger.Conway.Conformance.Ledger._.rmOrphanDRepVotes
d_rmOrphanDRepVotes_2706 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1466 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_rmOrphanDRepVotes_2706 v0 ~v1 = du_rmOrphanDRepVotes_2706 v0
du_rmOrphanDRepVotes_2706 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1466 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_rmOrphanDRepVotes_2706 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_rmOrphanDRepVotes_3094
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.txgov
d_txgov_2708 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3454 ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30]
d_txgov_2708 ~v0 ~v1 = du_txgov_2708
du_txgov_2708 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3454 ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30]
du_txgov_2708
  = coe MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_txgov_3046
-- Ledger.Conway.Conformance.Ledger._.LEnv.enactState
d_enactState_2712 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
d_enactState_2712 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_enactState_2970
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.pparams
d_pparams_2714 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2714 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2968
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.ppolicy
d_ppolicy_2716 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  Maybe AgdaAny
d_ppolicy_2716 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_ppolicy_2966
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.slot
d_slot_2718 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  AgdaAny
d_slot_2718 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2964
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.treasury
d_treasury_2720 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  Integer
d_treasury_2720 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2972
      (coe v0)
-- Ledger.Conway.Conformance.Ledger.LState
d_LState_2722 a0 a1 = ()
data T_LState_2722
  = C_'10214'_'44'_'44'_'10215''737'_2736 MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
                                          [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
                                          MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
-- Ledger.Conway.Conformance.Ledger.LState.utxoSt
d_utxoSt_2730 ::
  T_LState_2722 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_2730 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2736 v1 v2 v3 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.LState.govSt
d_govSt_2732 ::
  T_LState_2722 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2732 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2736 v1 v2 v3 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.LState.certState
d_certState_2734 ::
  T_LState_2722 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_certState_2734 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2736 v1 v2 v3 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.HasCast-LState
d_HasCast'45'LState_2738 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'LState_2738 ~v0 ~v1 = du_HasCast'45'LState_2738
du_HasCast'45'LState_2738 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'LState_2738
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
                                 (2722 :: Integer) (16262344046643431141 :: Integer)
                                 "Ledger.Conway.Conformance.Ledger.LState"
                                 (MAlonzo.RTE.Fixity MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                           (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))
                     (coe
                        MAlonzo.Code.Agda.Builtin.Reflection.C_abs_122
                        (coe ("r" :: Data.Text.Text))
                        (coe
                           MAlonzo.Code.Agda.Builtin.Reflection.C_def_184
                           (coe
                              (MAlonzo.RTE.QName
                                 (2184 :: Integer) (16262344046643431141 :: Integer)
                                 "Ledger.Conway.Conformance.Ledger._.UTxOState"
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
                                    (2722 :: Integer) (16262344046643431141 :: Integer)
                                    "Ledger.Conway.Conformance.Ledger.LState"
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
                                    (2140 :: Integer) (16262344046643431141 :: Integer)
                                    "Ledger.Conway.Conformance.Ledger._.GovState"
                                    (MAlonzo.RTE.Fixity
                                       MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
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
                                       (2722 :: Integer) (16262344046643431141 :: Integer)
                                       "Ledger.Conway.Conformance.Ledger.LState"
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
                                       (2288 :: Integer) (16262344046643431141 :: Integer)
                                       "Ledger.Conway.Conformance.Ledger._.CertState"
                                       (MAlonzo.RTE.Fixity
                                          MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                                 (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
                     (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
         (coe C_'10214'_'44'_'44'_'10215''737'_2736))
-- Ledger.Conway.Conformance.Ledger._⊢_⇀⦇_,LEDGER⦈_
d__'8866'_'8640''10631'_'44'LEDGER'10632'__2756 a0 a1 a2 a3 a4 a5
  = ()
data T__'8866'_'8640''10631'_'44'LEDGER'10632'__2756
  = C_LEDGER'45'V_2854 MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
                       MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 |
    C_LEDGER'45'I_2932 MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
-- Ledger.Conway.Conformance.Ledger._.certState
d_certState_2760 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_certState_2760 ~v0 ~v1 v2 = du_certState_2760 v2
du_certState_2760 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
du_certState_2760 v0
  = coe
      d_certState_2734 (coe d_'46'generalizedField'45's_9573 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.govSt
d_govSt_2762 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2762 ~v0 ~v1 v2 = du_govSt_2762 v2
du_govSt_2762 ::
  T_GeneralizeTel_9585 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_govSt_2762 v0
  = coe d_govSt_2732 (coe d_'46'generalizedField'45's_9573 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.utxoSt
d_utxoSt_2764 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_2764 ~v0 ~v1 v2 = du_utxoSt_2764 v2
du_utxoSt_2764 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
du_utxoSt_2764 v0
  = coe d_utxoSt_2730 (coe d_'46'generalizedField'45's_9573 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.txCerts
d_txCerts_2786 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1358]
d_txCerts_2786 ~v0 ~v1 v2 = du_txCerts_2786 v2
du_txCerts_2786 ::
  T_GeneralizeTel_9585 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1358]
du_txCerts_2786 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txCerts_3506
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3670
         (coe d_'46'generalizedField'45'tx_9575 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txGovVotes
d_txGovVotes_2794 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.T_GovVote_1026]
d_txGovVotes_2794 ~v0 ~v1 v2 = du_txGovVotes_2794 v2
du_txGovVotes_2794 ::
  T_GeneralizeTel_9585 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.T_GovVote_1026]
du_txGovVotes_2794 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovVotes_3518
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3670
         (coe d_'46'generalizedField'45'tx_9575 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txId
d_txId_2796 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> AgdaAny
d_txId_2796 ~v0 ~v1 v2 = du_txId_2796 v2
du_txId_2796 :: T_GeneralizeTel_9585 -> AgdaAny
du_txId_2796 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txId_3504
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3670
         (coe d_'46'generalizedField'45'tx_9575 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txWithdrawals
d_txWithdrawals_2806 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_txWithdrawals_2806 ~v0 ~v1 v2 = du_txWithdrawals_2806 v2
du_txWithdrawals_2806 ::
  T_GeneralizeTel_9585 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_txWithdrawals_2806 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txWithdrawals_3510
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3670
         (coe d_'46'generalizedField'45'tx_9575 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.enactState
d_enactState_2810 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
d_enactState_2810 ~v0 ~v1 v2 = du_enactState_2810 v2
du_enactState_2810 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
du_enactState_2810 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_enactState_2970
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2812 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2812 ~v0 ~v1 v2 = du_pparams_2812 v2
du_pparams_2812 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2812 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2968
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.ppolicy
d_ppolicy_2814 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> Maybe AgdaAny
d_ppolicy_2814 ~v0 ~v1 v2 = du_ppolicy_2814 v2
du_ppolicy_2814 :: T_GeneralizeTel_9585 -> Maybe AgdaAny
du_ppolicy_2814 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_ppolicy_2966
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2816 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> AgdaAny
d_slot_2816 ~v0 ~v1 v2 = du_slot_2816 v2
du_slot_2816 :: T_GeneralizeTel_9585 -> AgdaAny
du_slot_2816 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2964
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.dState
d_dState_2822 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1582
d_dState_2822 ~v0 ~v1 v2 = du_dState_2822 v2
du_dState_2822 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1582
du_dState_2822 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
      (coe
         d_certState_2734 (coe d_'46'generalizedField'45's_9573 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.rewards
d_rewards_2832 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rewards_2832 ~v0 ~v1 v2 = du_rewards_2832 v2
du_rewards_2832 ::
  T_GeneralizeTel_9585 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_rewards_2832 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_rewards_1596
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
         (coe
            d_certState_2734 (coe d_'46'generalizedField'45's_9573 (coe v0))))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2846 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2846 ~v0 ~v1 v2 = du_pparams_2846 v2
du_pparams_2846 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2846 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2968
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2850 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> AgdaAny
d_slot_2850 ~v0 ~v1 v2 = du_slot_2850 v2
du_slot_2850 :: T_GeneralizeTel_9585 -> AgdaAny
du_slot_2850 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2964
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.treasury
d_treasury_2852 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_9585 -> Integer
d_treasury_2852 ~v0 ~v1 v2 = du_treasury_2852 v2
du_treasury_2852 :: T_GeneralizeTel_9585 -> Integer
du_treasury_2852 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2972
      (coe d_'46'generalizedField'45'Γ_9577 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.certState
d_certState_2858 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_certState_2858 ~v0 ~v1 v2 = du_certState_2858 v2
du_certState_2858 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
du_certState_2858 v0
  = coe
      d_certState_2734 (coe d_'46'generalizedField'45's_14785 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.govSt
d_govSt_2860 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2860 ~v0 ~v1 v2 = du_govSt_2860 v2
du_govSt_2860 ::
  T_GeneralizeTel_14793 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_govSt_2860 v0
  = coe d_govSt_2732 (coe d_'46'generalizedField'45's_14785 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.utxoSt
d_utxoSt_2862 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_2862 ~v0 ~v1 v2 = du_utxoSt_2862 v2
du_utxoSt_2862 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
du_utxoSt_2862 v0
  = coe
      d_utxoSt_2730 (coe d_'46'generalizedField'45's_14785 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2924 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2924 ~v0 ~v1 v2 = du_pparams_2924 v2
du_pparams_2924 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2924 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2968
      (coe d_'46'generalizedField'45'Γ_14789 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2928 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 -> AgdaAny
d_slot_2928 ~v0 ~v1 v2 = du_slot_2928 v2
du_slot_2928 :: T_GeneralizeTel_14793 -> AgdaAny
du_slot_2928 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2964
      (coe d_'46'generalizedField'45'Γ_14789 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.treasury
d_treasury_2930 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_14793 -> Integer
d_treasury_2930 ~v0 ~v1 v2 = du_treasury_2930 v2
du_treasury_2930 :: T_GeneralizeTel_14793 -> Integer
du_treasury_2930 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2972
      (coe d_'46'generalizedField'45'Γ_14789 (coe v0))
-- Ledger.Conway.Conformance.Ledger._⊢_⇀⦇_,LEDGERS⦈_
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2950 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952 ->
  T_LState_2722 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658] ->
  T_LState_2722 -> ()
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2950 = erased
-- Ledger.Conway.Conformance.Ledger..generalizedField-s
d_'46'generalizedField'45's_9573 ::
  T_GeneralizeTel_9585 -> T_LState_2722
d_'46'generalizedField'45's_9573 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-tx
d_'46'generalizedField'45'tx_9575 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658
d_'46'generalizedField'45'tx_9575 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-Γ
d_'46'generalizedField'45'Γ_9577 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952
d_'46'generalizedField'45'Γ_9577 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-utxoSt'
d_'46'generalizedField'45'utxoSt''_9579 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_'46'generalizedField'45'utxoSt''_9579 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-certState'
d_'46'generalizedField'45'certState''_9581 ::
  T_GeneralizeTel_9585 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_'46'generalizedField'45'certState''_9581 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-govSt'
d_'46'generalizedField'45'govSt''_9583 ::
  T_GeneralizeTel_9585 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_'46'generalizedField'45'govSt''_9583 v0
  = case coe v0 of
      C_mkGeneralizeTel_9587 v1 v2 v3 v4 v5 v6 -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.GeneralizeTel
d_GeneralizeTel_9585 a0 a1 = ()
data T_GeneralizeTel_9585
  = C_mkGeneralizeTel_9587 T_LState_2722
                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658
                           MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952
                           MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
                           MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
                           [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
-- Ledger.Conway.Conformance.Ledger..generalizedField-s
d_'46'generalizedField'45's_14785 ::
  T_GeneralizeTel_14793 -> T_LState_2722
d_'46'generalizedField'45's_14785 v0
  = case coe v0 of
      C_mkGeneralizeTel_14795 v1 v2 v3 v4 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-tx
d_'46'generalizedField'45'tx_14787 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658
d_'46'generalizedField'45'tx_14787 v0
  = case coe v0 of
      C_mkGeneralizeTel_14795 v1 v2 v3 v4 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-Γ
d_'46'generalizedField'45'Γ_14789 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952
d_'46'generalizedField'45'Γ_14789 v0
  = case coe v0 of
      C_mkGeneralizeTel_14795 v1 v2 v3 v4 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-utxoSt'
d_'46'generalizedField'45'utxoSt''_14791 ::
  T_GeneralizeTel_14793 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_'46'generalizedField'45'utxoSt''_14791 v0
  = case coe v0 of
      C_mkGeneralizeTel_14795 v1 v2 v3 v4 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.GeneralizeTel
d_GeneralizeTel_14793 a0 a1 = ()
data T_GeneralizeTel_14793
  = C_mkGeneralizeTel_14795 T_LState_2722
                            MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658
                            MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2952
                            MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
