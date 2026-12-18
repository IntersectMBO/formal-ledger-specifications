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
d_Tx_624 a0 = ()
-- _.epoch
d_epoch_708 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  AgdaAny -> AgdaAny
d_epoch_708 v0
  = coe
      MAlonzo.Code.Ledger.Core.Specification.Epoch.d_epoch_92
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_epochStructure_1792
         (coe v0))
-- _.Tx.body
d_body_1948 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446
d_body_1948 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
      (coe v0)
-- _.Tx.isValid
d_isValid_1950 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  Bool
d_isValid_1950 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_isValid_3672
      (coe v0)
-- _.Tx.txAD
d_txAD_1952 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  Maybe AgdaAny
d_txAD_1952 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txAD_3674
      (coe v0)
-- _.Tx.txsize
d_txsize_1954 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  Integer
d_txsize_1954 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txsize_3670
      (coe v0)
-- _.Tx.wits
d_wits_1956 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxWitnesses_3632
d_wits_1956 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_wits_3668
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,GOVS⦈_
d__'8866'_'8640''10631'_'44'GOVS'10632'__2132 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Gov.T_GovEnv_2962 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] -> ()
d__'8866'_'8640''10631'_'44'GOVS'10632'__2132 = erased
-- Ledger.Conway.Conformance.Ledger._.GovState
d_GovState_2138 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  ()
d_GovState_2138 = erased
-- Ledger.Conway.Conformance.Ledger._.HasCast-GovEnv
d_HasCast'45'GovEnv_2140 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'GovEnv_2140 ~v0 ~v1 = du_HasCast'45'GovEnv_2140
du_HasCast'45'GovEnv_2140 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'GovEnv_2140
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Gov.du_HasCast'45'GovEnv_2994
-- Ledger.Conway.Conformance.Ledger._.UTxOState
d_UTxOState_2182 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.updateDeposits
d_updateDeposits_2204 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_updateDeposits_2204 v0 ~v1 = du_updateDeposits_2204 v0
du_updateDeposits_2204 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_updateDeposits_2204 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_updateDeposits_3060
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.deposits
d_deposits_2228 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_deposits_2228 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_deposits_2524
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.donations
d_donations_2230 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  Integer
d_donations_2230 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_donations_2526
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.fees
d_fees_2232 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  Integer
d_fees_2232 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_fees_2522 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.UTxOState.utxo
d_utxo_2234 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_utxo_2234 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2520 (coe v0)
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,UTXOW⦈_
d__'8866'_'8640''10631'_'44'UTXOW'10632'__2238 a0 a1 a2 a3 a4 a5
  = ()
-- Ledger.Conway.Conformance.Ledger._._⊢_⇀⦇_,CERTS⦈_
d__'8866'_'8640''10631'_'44'CERTS'10632'__2250 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertEnv_1402 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1362] ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622 -> ()
d__'8866'_'8640''10631'_'44'CERTS'10632'__2250 = erased
-- Ledger.Conway.Conformance.Ledger._.CertState
d_CertState_2286 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.HasCast-CertEnv
d_HasCast'45'CertEnv_2360 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'CertEnv_2360 ~v0 ~v1 = du_HasCast'45'CertEnv_2360
du_HasCast'45'CertEnv_2360 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'CertEnv_2360
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.du_HasCast'45'CertEnv_1626
-- Ledger.Conway.Conformance.Ledger._.CertState.dState
d_dState_2570 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1586
d_dState_2570 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1630 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.CertState.gState
d_gState_2572 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_GState_1606
d_gState_2572 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_gState_1634 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.CertState.pState
d_pState_2574 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1442
d_pState_2574 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_pState_1632 (coe v0)
-- Ledger.Conway.Conformance.Ledger._.HasCast-LEnv
d_HasCast'45'LEnv_2696 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'LEnv_2696 ~v0 ~v1 = du_HasCast'45'LEnv_2696
du_HasCast'45'LEnv_2696 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'LEnv_2696
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasCast'45'LEnv_3044
-- Ledger.Conway.Conformance.Ledger._.LEnv
d_LEnv_2698 a0 a1 = ()
-- Ledger.Conway.Conformance.Ledger._.allColdCreds
d_allColdCreds_2702 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1190 ->
  [MAlonzo.Code.Ledger.Core.Specification.Address.T_Credential_20]
d_allColdCreds_2702 ~v0 ~v1 = du_allColdCreds_2702
du_allColdCreds_2702 ::
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1190 ->
  [MAlonzo.Code.Ledger.Core.Specification.Address.T_Credential_20]
du_allColdCreds_2702
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_allColdCreds_3116
-- Ledger.Conway.Conformance.Ledger._.rmOrphanDRepVotes
d_rmOrphanDRepVotes_2704 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1470 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_rmOrphanDRepVotes_2704 v0 ~v1 = du_rmOrphanDRepVotes_2704 v0
du_rmOrphanDRepVotes_2704 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1470 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14] ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_rmOrphanDRepVotes_2704 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_rmOrphanDRepVotes_3098
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.txgov
d_txgov_2706 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30]
d_txgov_2706 ~v0 ~v1 = du_txgov_2706
du_txgov_2706 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TxBody_3446 ->
  [MAlonzo.Code.Data.Sum.Base.T__'8846'__30]
du_txgov_2706
  = coe MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_txgov_3048
-- Ledger.Conway.Conformance.Ledger._.LEnv.enactState
d_enactState_2710 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1190
d_enactState_2710 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_enactState_2972
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.pparams
d_pparams_2712 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2712 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2970
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.ppolicy
d_ppolicy_2714 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  Maybe AgdaAny
d_ppolicy_2714 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_ppolicy_2968
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.slot
d_slot_2716 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  AgdaAny
d_slot_2716 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2966
      (coe v0)
-- Ledger.Conway.Conformance.Ledger._.LEnv.treasury
d_treasury_2718 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  Integer
d_treasury_2718 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2974
      (coe v0)
-- Ledger.Conway.Conformance.Ledger.LState
d_LState_2720 a0 a1 = ()
data T_LState_2720
  = C_'10214'_'44'_'44'_'10215''737'_2734 MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
                                          [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
                                          MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
-- Ledger.Conway.Conformance.Ledger.LState.utxoSt
d_utxoSt_2728 ::
  T_LState_2720 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
d_utxoSt_2728 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2734 v1 v2 v3 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.LState.govSt
d_govSt_2730 ::
  T_LState_2720 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2730 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2734 v1 v2 v3 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.LState.certState
d_certState_2732 ::
  T_LState_2720 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
d_certState_2732 v0
  = case coe v0 of
      C_'10214'_'44'_'44'_'10215''737'_2734 v1 v2 v3 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.HasCast-LState
d_HasCast'45'LState_2736 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'LState_2736 ~v0 ~v1 = du_HasCast'45'LState_2736
du_HasCast'45'LState_2736 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'LState_2736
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
                                 (2720 :: Integer) (16262344046643431141 :: Integer)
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
                                 (2182 :: Integer) (16262344046643431141 :: Integer)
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
                                    (2720 :: Integer) (16262344046643431141 :: Integer)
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
                                    (2138 :: Integer) (16262344046643431141 :: Integer)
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
                                       (2720 :: Integer) (16262344046643431141 :: Integer)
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
                                       (2286 :: Integer) (16262344046643431141 :: Integer)
                                       "Ledger.Conway.Conformance.Ledger._.CertState"
                                       (MAlonzo.RTE.Fixity
                                          MAlonzo.RTE.NonAssoc MAlonzo.RTE.Unrelated)))
                                 (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
                     (coe MAlonzo.Code.Agda.Builtin.List.C_'91''93'_16)))))
         (coe C_'10214'_'44'_'44'_'10215''737'_2734))
-- Ledger.Conway.Conformance.Ledger._⊢_⇀⦇_,LEDGER⦈_
d__'8866'_'8640''10631'_'44'LEDGER'10632'__2754 a0 a1 a2 a3 a4 a5
  = ()
data T__'8866'_'8640''10631'_'44'LEDGER'10632'__2754
  = C_LEDGER'45'V_2854 MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
                       MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 |
    C_LEDGER'45'I_2934 MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
-- Ledger.Conway.Conformance.Ledger._.certState
d_certState_2758 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
d_certState_2758 ~v0 ~v1 v2 = du_certState_2758 v2
du_certState_2758 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
du_certState_2758 v0
  = coe
      d_certState_2732 (coe d_'46'generalizedField'45's_9515 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.govSt
d_govSt_2760 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2760 ~v0 ~v1 v2 = du_govSt_2760 v2
du_govSt_2760 ::
  T_GeneralizeTel_9527 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_govSt_2760 v0
  = coe d_govSt_2730 (coe d_'46'generalizedField'45's_9515 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.utxoSt
d_utxoSt_2762 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
d_utxoSt_2762 ~v0 ~v1 v2 = du_utxoSt_2762 v2
du_utxoSt_2762 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
du_utxoSt_2762 v0
  = coe d_utxoSt_2728 (coe d_'46'generalizedField'45's_9515 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.txCerts
d_txCerts_2786 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1362]
d_txCerts_2786 ~v0 ~v1 v2 = du_txCerts_2786 v2
du_txCerts_2786 ::
  T_GeneralizeTel_9527 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DCert_1362]
du_txCerts_2786 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txCerts_3502
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
         (coe d_'46'generalizedField'45'tx_9517 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txGovVotes
d_txGovVotes_2794 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.T_GovVote_1030]
d_txGovVotes_2794 ~v0 ~v1 v2 = du_txGovVotes_2794 v2
du_txGovVotes_2794 ::
  T_GeneralizeTel_9527 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.T_GovVote_1030]
du_txGovVotes_2794 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txGovVotes_3514
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
         (coe d_'46'generalizedField'45'tx_9517 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txId
d_txId_2796 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> AgdaAny
d_txId_2796 ~v0 ~v1 v2 = du_txId_2796 v2
du_txId_2796 :: T_GeneralizeTel_9527 -> AgdaAny
du_txId_2796 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txId_3500
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
         (coe d_'46'generalizedField'45'tx_9517 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.txWithdrawals
d_txWithdrawals_2806 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_txWithdrawals_2806 ~v0 ~v1 v2 = du_txWithdrawals_2806 v2
du_txWithdrawals_2806 ::
  T_GeneralizeTel_9527 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_txWithdrawals_2806 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_txWithdrawals_3506
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Transaction.d_body_3666
         (coe d_'46'generalizedField'45'tx_9517 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.enactState
d_enactState_2810 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1190
d_enactState_2810 ~v0 ~v1 v2 = du_enactState_2810 v2
du_enactState_2810 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1190
du_enactState_2810 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_enactState_2972
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2812 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2812 ~v0 ~v1 v2 = du_pparams_2812 v2
du_pparams_2812 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2812 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2970
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.ppolicy
d_ppolicy_2814 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> Maybe AgdaAny
d_ppolicy_2814 ~v0 ~v1 v2 = du_ppolicy_2814 v2
du_ppolicy_2814 :: T_GeneralizeTel_9527 -> Maybe AgdaAny
du_ppolicy_2814 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_ppolicy_2968
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2816 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> AgdaAny
d_slot_2816 ~v0 ~v1 v2 = du_slot_2816 v2
du_slot_2816 :: T_GeneralizeTel_9527 -> AgdaAny
du_slot_2816 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2966
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.dState
d_dState_2822 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1586
d_dState_2822 ~v0 ~v1 v2 = du_dState_2822 v2
du_dState_2822 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1586
du_dState_2822 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1630
      (coe
         d_certState_2732 (coe d_'46'generalizedField'45's_9515 (coe v0)))
-- Ledger.Conway.Conformance.Ledger._.rewards
d_rewards_2832 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rewards_2832 ~v0 ~v1 v2 = du_rewards_2832 v2
du_rewards_2832 ::
  T_GeneralizeTel_9527 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_rewards_2832 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_rewards_1600
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1630
         (coe
            d_certState_2732 (coe d_'46'generalizedField'45's_9515 (coe v0))))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2846 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2846 ~v0 ~v1 v2 = du_pparams_2846 v2
du_pparams_2846 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2846 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2970
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2850 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> AgdaAny
d_slot_2850 ~v0 ~v1 v2 = du_slot_2850 v2
du_slot_2850 :: T_GeneralizeTel_9527 -> AgdaAny
du_slot_2850 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2966
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.treasury
d_treasury_2852 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_9527 -> Integer
d_treasury_2852 ~v0 ~v1 v2 = du_treasury_2852 v2
du_treasury_2852 :: T_GeneralizeTel_9527 -> Integer
du_treasury_2852 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2974
      (coe d_'46'generalizedField'45'Γ_9519 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.certState
d_certState_2858 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
d_certState_2858 ~v0 ~v1 v2 = du_certState_2858 v2
du_certState_2858 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
du_certState_2858 v0
  = coe
      d_certState_2732 (coe d_'46'generalizedField'45's_14669 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.govSt
d_govSt_2860 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2860 ~v0 ~v1 v2 = du_govSt_2860 v2
du_govSt_2860 ::
  T_GeneralizeTel_14677 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
du_govSt_2860 v0
  = coe d_govSt_2730 (coe d_'46'generalizedField'45's_14669 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.utxoSt
d_utxoSt_2862 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
d_utxoSt_2862 ~v0 ~v1 v2 = du_utxoSt_2862 v2
du_utxoSt_2862 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
du_utxoSt_2862 v0
  = coe
      d_utxoSt_2728 (coe d_'46'generalizedField'45's_14669 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.pparams
d_pparams_2926 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_pparams_2926 ~v0 ~v1 v2 = du_pparams_2926 v2
du_pparams_2926 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
du_pparams_2926 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_pparams_2970
      (coe d_'46'generalizedField'45'Γ_14673 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.slot
d_slot_2930 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 -> AgdaAny
d_slot_2930 ~v0 ~v1 v2 = du_slot_2930 v2
du_slot_2930 :: T_GeneralizeTel_14677 -> AgdaAny
du_slot_2930 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_slot_2966
      (coe d_'46'generalizedField'45'Γ_14673 (coe v0))
-- Ledger.Conway.Conformance.Ledger._.treasury
d_treasury_2932 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  T_GeneralizeTel_14677 -> Integer
d_treasury_2932 ~v0 ~v1 v2 = du_treasury_2932 v2
du_treasury_2932 :: T_GeneralizeTel_14677 -> Integer
du_treasury_2932 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_treasury_2974
      (coe d_'46'generalizedField'45'Γ_14673 (coe v0))
-- Ledger.Conway.Conformance.Ledger._⊢_⇀⦇_,LEDGERS⦈_
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2952 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2520 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954 ->
  T_LState_2720 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654] ->
  T_LState_2720 -> ()
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2952 = erased
-- Ledger.Conway.Conformance.Ledger..generalizedField-s
d_'46'generalizedField'45's_9515 ::
  T_GeneralizeTel_9527 -> T_LState_2720
d_'46'generalizedField'45's_9515 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-tx
d_'46'generalizedField'45'tx_9517 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654
d_'46'generalizedField'45'tx_9517 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-Γ
d_'46'generalizedField'45'Γ_9519 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954
d_'46'generalizedField'45'Γ_9519 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-utxoSt'
d_'46'generalizedField'45'utxoSt''_9521 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
d_'46'generalizedField'45'utxoSt''_9521 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-certState'
d_'46'generalizedField'45'certState''_9523 ::
  T_GeneralizeTel_9527 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
d_'46'generalizedField'45'certState''_9523 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-govSt'
d_'46'generalizedField'45'govSt''_9525 ::
  T_GeneralizeTel_9527 -> [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_'46'generalizedField'45'govSt''_9525 v0
  = case coe v0 of
      C_mkGeneralizeTel_9529 v1 v2 v3 v4 v5 v6 -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.GeneralizeTel
d_GeneralizeTel_9527 a0 a1 = ()
data T_GeneralizeTel_9527
  = C_mkGeneralizeTel_9529 T_LState_2720
                           MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654
                           MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954
                           MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
                           MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1622
                           [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
-- Ledger.Conway.Conformance.Ledger..generalizedField-s
d_'46'generalizedField'45's_14669 ::
  T_GeneralizeTel_14677 -> T_LState_2720
d_'46'generalizedField'45's_14669 v0
  = case coe v0 of
      C_mkGeneralizeTel_14679 v1 v2 v3 v4 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-tx
d_'46'generalizedField'45'tx_14671 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654
d_'46'generalizedField'45'tx_14671 v0
  = case coe v0 of
      C_mkGeneralizeTel_14679 v1 v2 v3 v4 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-Γ
d_'46'generalizedField'45'Γ_14673 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954
d_'46'generalizedField'45'Γ_14673 v0
  = case coe v0 of
      C_mkGeneralizeTel_14679 v1 v2 v3 v4 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger..generalizedField-utxoSt'
d_'46'generalizedField'45'utxoSt''_14675 ::
  T_GeneralizeTel_14677 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
d_'46'generalizedField'45'utxoSt''_14675 v0
  = case coe v0 of
      C_mkGeneralizeTel_14679 v1 v2 v3 v4 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Ledger.GeneralizeTel
d_GeneralizeTel_14677 a0 a1 = ()
data T_GeneralizeTel_14677
  = C_mkGeneralizeTel_14679 T_LState_2720
                            MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3654
                            MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LEnv_2954
                            MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2510
