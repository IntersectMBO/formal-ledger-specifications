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

module MAlonzo.Code.Ledger.Dijkstra.Specification.BlockBody where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Equality
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Axiom.Set
import qualified MAlonzo.Code.Axiom.Set.Map
import qualified MAlonzo.Code.Axiom.Set.Map.Dec
import qualified MAlonzo.Code.Class.CommutativeMonoid.Core
import qualified MAlonzo.Code.Data.Nat.Properties
import qualified MAlonzo.Code.Ledger.Core.Specification.Crypto
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Certs
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Enact
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Ledgers
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Leios
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.PParams
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction
import qualified MAlonzo.Code.Ledger.Dijkstra.Specification.Utxo
import qualified MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory

-- _.Acnt
d_Acnt_42 a0 = ()
-- _.THash
d_THash_676 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  ()
d_THash_676 = erased
-- _.Sig
d_Sig_880 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  ()
d_Sig_880 = erased
-- _.Slot
d_Slot_884 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  ()
d_Slot_884 = erased
-- _.TopLevelTx
d_TopLevelTx_922 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  ()
d_TopLevelTx_922 = erased
-- _.VKey
d_VKey_974 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  ()
d_VKey_974 = erased
-- _.Acnt.reserves
d_reserves_1252 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.PParams.T_Acnt_202 ->
  Integer
d_reserves_1252 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.PParams.d_reserves_210
      (coe v0)
-- _.Acnt.treasury
d_treasury_1254 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.PParams.T_Acnt_202 ->
  Integer
d_treasury_1254 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.PParams.d_treasury_208
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState
d_EnactState_2692 a0 a1 = ()
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState.cc
d_cc_2742 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.T_EnactState_1332 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_cc_2742 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.d_cc_1344 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState.constitution
d_constitution_2744 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.T_EnactState_1332 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_constitution_2744 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.d_constitution_1346
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState.pparams
d_pparams_2746 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.T_EnactState_1332 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pparams_2746 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.d_pparams_1350
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState.pv
d_pv_2748 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.T_EnactState_1332 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pv_2748 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.d_pv_1348 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EnactState.withdrawals
d_withdrawals_2750 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.T_EnactState_1332 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_withdrawals_2750 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Enact.d_withdrawals_1352
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.LedgerState
d_LedgerState_2824 a0 a1 = ()
-- Ledger.Dijkstra.Specification.BlockBody._.LedgerState.certState
d_certState_2888 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.T_LedgerState_3946 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Certs.T_CertState_1614
d_certState_2888 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.d_certState_3958
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.LedgerState.govSt
d_govSt_2890 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.T_LedgerState_3946 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2890 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.d_govSt_3956
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.LedgerState.utxoSt
d_utxoSt_2892 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.T_LedgerState_3946 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Utxo.T_UTxOState_3316
d_utxoSt_2892 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.d_utxoSt_3954
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._⊢_⇀⦇_,LEDGERS⦈_
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2922 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledgers.T_LedgersEnv_3090 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.T_LedgerState_3946 ->
  [MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_Tx_3886] ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Ledger.T_LedgerState_3946 ->
  ()
d__'8866'_'8640''10631'_'44'LEDGERS'10632'__2922 = erased
-- Ledger.Dijkstra.Specification.BlockBody._.EBCert
d_EBCert_2964 a0 a1 = ()
-- Ledger.Dijkstra.Specification.BlockBody._.EBCert.sig
d_sig_2970 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.T_EBCert_1676 ->
  AgdaAny
d_sig_2970 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.d_sig_1684
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.EBCert.signers
d_signers_2972 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.T_EBCert_1676 ->
  [Integer]
d_signers_2972 v0
  = coe
      MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.d_signers_1682
      (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._.BlocksMade
d_BlocksMade_2978 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  ()
d_BlocksMade_2978 = erased
-- Ledger.Dijkstra.Specification.BlockBody._.RBHeaderHash
d_RBHeaderHash_3086 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  ()
d_RBHeaderHash_3086 = erased
-- Ledger.Dijkstra.Specification.BlockBody.Announcement
d_Announcement_3088 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  ()
d_Announcement_3088 = erased
-- Ledger.Dijkstra.Specification.BlockBody.BHBody
d_BHBody_3090 a0 a1 = ()
data T_BHBody_3090
  = C_constructor_3120 AgdaAny Integer AgdaAny AgdaAny Integer
                       (Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14) Bool
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.bvkcold
d_bvkcold_3106 :: T_BHBody_3090 -> AgdaAny
d_bvkcold_3106 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.bsize
d_bsize_3108 :: T_BHBody_3090 -> Integer
d_bsize_3108 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.slot
d_slot_3110 :: T_BHBody_3090 -> AgdaAny
d_slot_3110 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.bhash
d_bhash_3112 :: T_BHBody_3090 -> AgdaAny
d_bhash_3112 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.hBbsize
d_hBbsize_3114 :: T_BHBody_3090 -> Integer
d_hBbsize_3114 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.announcedEB
d_announcedEB_3116 ::
  T_BHBody_3090 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_announcedEB_3116 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHBody.certifiesEB
d_certifiesEB_3118 :: T_BHBody_3090 -> Bool
d_certifiesEB_3118 v0
  = case coe v0 of
      C_constructor_3120 v1 v2 v3 v4 v5 v6 v7 -> coe v7
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHeader
d_BHeader_3122 a0 a1 = ()
data T_BHeader_3122 = C_constructor_3132 T_BHBody_3090 AgdaAny
-- Ledger.Dijkstra.Specification.BlockBody.BHeader.bhbody
d_bhbody_3128 :: T_BHeader_3122 -> T_BHBody_3090
d_bhbody_3128 v0
  = case coe v0 of
      C_constructor_3132 v1 v2 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.BHeader.bhsig
d_bhsig_3130 :: T_BHeader_3122 -> AgdaAny
d_bhsig_3130 v0
  = case coe v0 of
      C_constructor_3132 v1 v2 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block
d_Block_3134 a0 a1 = ()
data T_Block_3134
  = C_constructor_3168 T_BHeader_3122 AgdaAny
                       [MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_Tx_3886]
                       (Maybe
                          MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.T_EBCert_1676)
                       Integer AgdaAny
-- Ledger.Dijkstra.Specification.BlockBody.Block.bheader
d_bheader_3152 :: T_Block_3134 -> T_BHeader_3122
d_bheader_3152 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.bHeaderHash
d_bHeaderHash_3154 :: T_Block_3134 -> AgdaAny
d_bHeaderHash_3154 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.ts
d_ts_3156 ::
  T_Block_3134 ->
  [MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_Tx_3886]
d_ts_3156 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.ebCert
d_ebCert_3158 ::
  T_Block_3134 ->
  Maybe
    MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.T_EBCert_1676
d_ebCert_3158 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.bBodySize
d_bBodySize_3160 :: T_Block_3134 -> Integer
d_bBodySize_3160 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.bBodyHash
d_bBodyHash_3162 :: T_Block_3134 -> AgdaAny
d_bBodyHash_3162 v0
  = case coe v0 of
      C_constructor_3168 v1 v2 v3 v4 v5 v6 -> coe v6
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Dijkstra.Specification.BlockBody.Block.≡-bBodySize
d_'8801''45'bBodySize_3164 ::
  T_Block_3134 -> MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodySize_3164 = erased
-- Ledger.Dijkstra.Specification.BlockBody.Block.≡-bBodyHash
d_'8801''45'bBodyHash_3166 ::
  T_Block_3134 -> MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodyHash_3166 = erased
-- Ledger.Dijkstra.Specification.BlockBody.BBodyEnv
d_BBodyEnv_3170 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  ()
d_BBodyEnv_3170 = erased
-- Ledger.Dijkstra.Specification.BlockBody.BBodyState
d_BBodyState_3172 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  ()
d_BBodyState_3172 = erased
-- Ledger.Dijkstra.Specification.BlockBody.incrBlocks
d_incrBlocks_3174 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_incrBlocks_3174 v0 ~v1 v2 v3 = du_incrBlocks_3174 v0 v2 v3
du_incrBlocks_3174 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_incrBlocks_3174 v0 v1 v2
  = coe
      MAlonzo.Code.Axiom.Set.Map.Dec.du__'8746''8314'__584
      MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8
      (coe
         MAlonzo.Code.Class.CommutativeMonoid.Core.du_fromBundle_64
         (coe
            MAlonzo.Code.Data.Nat.Properties.d_'43''45'0'45'commutativeMonoid_3716))
      (MAlonzo.Code.Ledger.Core.Specification.Crypto.d_DecEq'45'THash_26
         (coe
            MAlonzo.Code.Ledger.Core.Specification.Crypto.d_khs_220
            (coe
               MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.d_cryptoStructure_1436
               (coe v0))))
      v2
      (coe
         MAlonzo.Code.Axiom.Set.Map.du_singleton'7504'_846
         (coe
            MAlonzo.Code.Axiom.Set.d_th_1516
            (coe
               MAlonzo.Code.QabstractZ45ZsetZ45Ztheory.FiniteSetTheory.d_List'45'Model'7496'_8))
         (coe v1) (coe (1 :: Integer)))
-- Ledger.Dijkstra.Specification.BlockBody.ValidLeiosBlock
d_ValidLeiosBlock_3180 ::
  MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_TransactionStructure_58 ->
  MAlonzo.Code.Ledger.Dijkstra.Specification.Abstract.T_AbstractFunctions_3268 ->
  T_Block_3134 -> ()
d_ValidLeiosBlock_3180 = erased
-- Ledger.Dijkstra.Specification.BlockBody._._.bBodyHash
d_bBodyHash_3190 :: T_Block_3134 -> AgdaAny
d_bBodyHash_3190 v0 = coe d_bBodyHash_3162 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.bBodySize
d_bBodySize_3192 :: T_Block_3134 -> Integer
d_bBodySize_3192 v0 = coe d_bBodySize_3160 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.bHeaderHash
d_bHeaderHash_3194 :: T_Block_3134 -> AgdaAny
d_bHeaderHash_3194 v0 = coe d_bHeaderHash_3154 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.bheader
d_bheader_3196 :: T_Block_3134 -> T_BHeader_3122
d_bheader_3196 v0 = coe d_bheader_3152 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.ebCert
d_ebCert_3198 ::
  T_Block_3134 ->
  Maybe
    MAlonzo.Code.Ledger.Dijkstra.Specification.Leios.T_EBCert_1676
d_ebCert_3198 v0 = coe d_ebCert_3158 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.ts
d_ts_3200 ::
  T_Block_3134 ->
  [MAlonzo.Code.Ledger.Dijkstra.Specification.Transaction.T_Tx_3886]
d_ts_3200 v0 = coe d_ts_3156 (coe v0)
-- Ledger.Dijkstra.Specification.BlockBody._._.≡-bBodyHash
d_'8801''45'bBodyHash_3202 ::
  T_Block_3134 -> MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodyHash_3202 = erased
-- Ledger.Dijkstra.Specification.BlockBody._._.≡-bBodySize
d_'8801''45'bBodySize_3204 ::
  T_Block_3134 -> MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodySize_3204 = erased
-- Ledger.Dijkstra.Specification.BlockBody._._.announcedEB
d_announcedEB_3208 ::
  T_Block_3134 -> Maybe MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_announcedEB_3208 v0
  = coe
      d_announcedEB_3116
      (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.bhash
d_bhash_3210 :: T_Block_3134 -> AgdaAny
d_bhash_3210 v0
  = coe
      d_bhash_3112 (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.bsize
d_bsize_3212 :: T_Block_3134 -> Integer
d_bsize_3212 v0
  = coe
      d_bsize_3108 (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.bvkcold
d_bvkcold_3214 :: T_Block_3134 -> AgdaAny
d_bvkcold_3214 v0
  = coe
      d_bvkcold_3106 (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.certifiesEB
d_certifiesEB_3216 :: T_Block_3134 -> Bool
d_certifiesEB_3216 v0
  = coe
      d_certifiesEB_3118
      (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.hBbsize
d_hBbsize_3218 :: T_Block_3134 -> Integer
d_hBbsize_3218 v0
  = coe
      d_hBbsize_3114 (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._._.slot
d_slot_3220 :: T_Block_3134 -> AgdaAny
d_slot_3220 v0
  = coe d_slot_3110 (coe d_bhbody_3128 (coe d_bheader_3152 (coe v0)))
-- Ledger.Dijkstra.Specification.BlockBody._⊢_⇀⦇_,BBODY⦈_
d__'8866'_'8640''10631'_'44'BBODY'10632'__3222 a0 a1 a2 a3 a4 a5
  = ()
newtype T__'8866'_'8640''10631'_'44'BBODY'10632'__3222
  = C_BBODY'45'Block'45'Body_3248 MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
