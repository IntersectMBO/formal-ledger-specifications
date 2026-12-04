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

module MAlonzo.Code.Ledger.Conway.Specification.Chain where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Equality
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Agda.Builtin.Unit
import qualified MAlonzo.Code.Agda.Primitive
import qualified MAlonzo.Code.Class.Functor.Core
import qualified MAlonzo.Code.Class.Functor.Instances
import qualified MAlonzo.Code.Data.Nat.ListAction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Abstract
import qualified MAlonzo.Code.Ledger.Conway.Specification.BlockBody
import qualified MAlonzo.Code.Ledger.Conway.Specification.Certs
import qualified MAlonzo.Code.Ledger.Conway.Specification.Enact
import qualified MAlonzo.Code.Ledger.Conway.Specification.Epoch
import qualified MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions
import qualified MAlonzo.Code.Ledger.Conway.Specification.Ledger
import qualified MAlonzo.Code.Ledger.Conway.Specification.PParams
import qualified MAlonzo.Code.Ledger.Conway.Specification.RewardUpdate
import qualified MAlonzo.Code.Ledger.Conway.Specification.Rewards
import qualified MAlonzo.Code.Ledger.Conway.Specification.Transaction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Utxo
import qualified MAlonzo.Code.Ledger.Prelude
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base

-- _.HasCast-HashProtected
d_HasCast'45'HashProtected_258 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  () ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'HashProtected_258 ~v0
  = du_HasCast'45'HashProtected_258
du_HasCast'45'HashProtected_258 ::
  () ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'HashProtected_258 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.du_HasCast'45'HashProtected_1100
-- _.HasPParams
d_HasPParams_336 a0 a1 a2 = ()
-- _.PParamsOf
d_PParamsOf_488 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_PParamsOf_488 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.PParams.d_PParamsOf_446
      (coe v0)
-- _.Tx
d_Tx_628 a0 = ()
-- _.HasPParams.PParamsOf
d_PParamsOf_1316 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288
d_PParamsOf_1316 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.PParams.d_PParamsOf_446
      (coe v0)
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
-- Ledger.Conway.Specification.Chain._._⊢_⇀⦇_,BBODY⦈_
d__'8866'_'8640''10631'_'44'BBODY'10632'__2048 a0 a1 a2 a3 a4 a5
  = ()
-- Ledger.Conway.Specification.Chain._.BBodyEnv
d_BBodyEnv_2052 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  ()
d_BBodyEnv_2052 = erased
-- Ledger.Conway.Specification.Chain._.BBodyState
d_BBodyState_2054 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  ()
d_BBodyState_2054 = erased
-- Ledger.Conway.Specification.Chain._.BHBody
d_BHBody_2056 a0 a1 = ()
-- Ledger.Conway.Specification.Chain._.BHeader
d_BHeader_2060 a0 a1 = ()
-- Ledger.Conway.Specification.Chain._.Block
d_Block_2064 a0 a1 = ()
-- Ledger.Conway.Specification.Chain._.incrBlocks
d_incrBlocks_2068 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_incrBlocks_2068 v0 ~v1 = du_incrBlocks_2068 v0
du_incrBlocks_2068 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_incrBlocks_2068 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.du_incrBlocks_2404
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHBody.bhash
d_bhash_2076 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336 ->
  AgdaAny
d_bhash_2076 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bhash_2354
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHBody.bsize
d_bsize_2078 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336 ->
  Integer
d_bsize_2078 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bsize_2350
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHBody.bvkcold
d_bvkcold_2080 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336 ->
  AgdaAny
d_bvkcold_2080 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bvkcold_2348
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHBody.hBbsize
d_hBbsize_2082 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336 ->
  Integer
d_hBbsize_2082 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_hBbsize_2356
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHBody.slot
d_slot_2084 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336 ->
  AgdaAny
d_slot_2084 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_slot_2352
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHeader.bhbody
d_bhbody_2088 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHeader_2360 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336
d_bhbody_2088 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bhbody_2366
      (coe v0)
-- Ledger.Conway.Specification.Chain._.BHeader.bhsig
d_bhsig_2090 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHeader_2360 ->
  AgdaAny
d_bhsig_2090 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bhsig_2368
      (coe v0)
-- Ledger.Conway.Specification.Chain._.Block.bBodyHash
d_bBodyHash_2094 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  AgdaAny
d_bBodyHash_2094 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bBodyHash_2392
      (coe v0)
-- Ledger.Conway.Specification.Chain._.Block.bBodySize
d_bBodySize_2096 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  Integer
d_bBodySize_2096 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bBodySize_2390
      (coe v0)
-- Ledger.Conway.Specification.Chain._.Block.bheader
d_bheader_2098 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHeader_2360
d_bheader_2098 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bheader_2386
      (coe v0)
-- Ledger.Conway.Specification.Chain._.Block.ts
d_ts_2100 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658]
d_ts_2100 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_ts_2388
      (coe v0)
-- Ledger.Conway.Specification.Chain._.Block.≡-bBodyHash
d_'8801''45'bBodyHash_2102 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodyHash_2102 = erased
-- Ledger.Conway.Specification.Chain._.Block.≡-bBodySize
d_'8801''45'bBodySize_2104 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_'8801''45'bBodySize_2104 = erased
-- Ledger.Conway.Specification.Chain._.CertStateOf
d_CertStateOf_2140 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1466
d_CertStateOf_2140 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_CertStateOf_1570
      (coe v0)
-- Ledger.Conway.Specification.Chain._.DepositsOf
d_DepositsOf_2174 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206 ->
  AgdaAny -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_DepositsOf_2174 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DepositsOf_1214
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasCertState
d_HasCertState_2210 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasDeposits
d_HasDeposits_2226 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasRewards
d_HasRewards_2258 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasRewards-CertState
d_HasRewards'45'CertState_2262 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290
d_HasRewards'45'CertState_2262 ~v0 ~v1
  = du_HasRewards'45'CertState_2262
du_HasRewards'45'CertState_2262 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290
du_HasRewards'45'CertState_2262
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.du_HasRewards'45'CertState_1602
-- Ledger.Conway.Specification.Chain._.RewardsOf
d_RewardsOf_2308 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290 ->
  AgdaAny -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_RewardsOf_2308 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_RewardsOf_1298
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasCertState.CertStateOf
d_CertStateOf_2460 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1466
d_CertStateOf_2460 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_CertStateOf_1570
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasDeposits.DepositsOf
d_DepositsOf_2468 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206 ->
  AgdaAny -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_DepositsOf_2468 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DepositsOf_1214
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasRewards.RewardsOf
d_RewardsOf_2488 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290 ->
  AgdaAny -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_RewardsOf_2488 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.d_RewardsOf_1298
      (coe v0)
-- Ledger.Conway.Specification.Chain._.EnactStateOf
d_EnactStateOf_2544 ::
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
d_EnactStateOf_2544 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Enact.d_EnactStateOf_1222
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasEnactState
d_HasEnactState_2548 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasPParams-EnactState
d_HasPParams'45'EnactState_2552 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438
d_HasPParams'45'EnactState_2552 ~v0 ~v1
  = du_HasPParams'45'EnactState_2552
du_HasPParams'45'EnactState_2552 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438
du_HasPParams'45'EnactState_2552
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Enact.du_HasPParams'45'EnactState_1230
-- Ledger.Conway.Specification.Chain._.HasEnactState.EnactStateOf
d_EnactStateOf_2602 ::
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
d_EnactStateOf_2602 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Enact.d_EnactStateOf_1222
      (coe v0)
-- Ledger.Conway.Specification.Chain._.EpochStateOf
d_EpochStateOf_2616 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_EpochState_3300
d_EpochStateOf_2616 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasEnactState-EpochState
d_HasEnactState'45'EpochState_2636 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214
d_HasEnactState'45'EpochState_2636 ~v0 ~v1
  = du_HasEnactState'45'EpochState_2636
du_HasEnactState'45'EpochState_2636 ::
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214
du_HasEnactState'45'EpochState_2636
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEnactState'45'EpochState_3350
-- Ledger.Conway.Specification.Chain._.HasEpochState
d_HasEpochState_2640 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasEpochState-NewEpochState
d_HasEpochState'45'NewEpochState_2644 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328
d_HasEpochState'45'NewEpochState_2644 ~v0 ~v1
  = du_HasEpochState'45'NewEpochState_2644
du_HasEpochState'45'NewEpochState_2644 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328
du_HasEpochState'45'NewEpochState_2644
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442
-- Ledger.Conway.Specification.Chain._.HasLState-EpochState
d_HasLState'45'EpochState_2650 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998
d_HasLState'45'EpochState_2650 ~v0 ~v1
  = du_HasLState'45'EpochState_2650
du_HasLState'45'EpochState_2650 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998
du_HasLState'45'EpochState_2650
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346
-- Ledger.Conway.Specification.Chain._.HasLastEpoch
d_HasLastEpoch_2654 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasLastEpoch-NewEpochState
d_HasLastEpoch'45'NewEpochState_2658 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424
d_HasLastEpoch'45'NewEpochState_2658 ~v0 ~v1
  = du_HasLastEpoch'45'NewEpochState_2658
du_HasLastEpoch'45'NewEpochState_2658 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424
du_HasLastEpoch'45'NewEpochState_2658
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLastEpoch'45'NewEpochState_3440
-- Ledger.Conway.Specification.Chain._.HasNewEpochState
d_HasNewEpochState_2660 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.LastEpochOf
d_LastEpochOf_2686 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424 ->
  AgdaAny -> AgdaAny
d_LastEpochOf_2686 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_LastEpochOf_3432
      (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState
d_NewEpochState_2694 a0 a1 = ()
-- Ledger.Conway.Specification.Chain._.NewEpochStateOf
d_NewEpochStateOf_2698 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasNewEpochState_3404 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
d_NewEpochStateOf_2698 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_NewEpochStateOf_3412
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasEpochState.EpochStateOf
d_EpochStateOf_2782 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_EpochState_3300
d_EpochStateOf_2782 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasLastEpoch.LastEpochOf
d_LastEpochOf_2786 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424 ->
  AgdaAny -> AgdaAny
d_LastEpochOf_2786 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_LastEpochOf_3432
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasNewEpochState.NewEpochStateOf
d_NewEpochStateOf_2790 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasNewEpochState_3404 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
d_NewEpochStateOf_2790 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_NewEpochStateOf_3412
      (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.bcur
d_bcur_2794 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_bcur_2794 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_bcur_3390 (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.bprev
d_bprev_2796 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_bprev_2796 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_bprev_3388
      (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.epochState
d_epochState_2798 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_EpochState_3300
d_epochState_2798 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
      (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.lastEpoch
d_lastEpoch_2800 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  AgdaAny
d_lastEpoch_2800 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_lastEpoch_3386
      (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.pd
d_pd_2802 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pd_2802 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_pd_3396 (coe v0)
-- Ledger.Conway.Specification.Chain._.NewEpochState.ru
d_ru_2804 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  Maybe
    MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022
d_ru_2804 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_ru_3394 (coe v0)
-- Ledger.Conway.Specification.Chain._.HasCertState-LState
d_HasCertState'45'LState_3014 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562
d_HasCertState'45'LState_3014 ~v0 ~v1
  = du_HasCertState'45'LState_3014
du_HasCertState'45'LState_3014 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562
du_HasCertState'45'LState_3014
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasCertState'45'LState_3020
-- Ledger.Conway.Specification.Chain._.HasLState
d_HasLState_3030 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.HasUTxOState-LState
d_HasUTxOState'45'LState_3042 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540
d_HasUTxOState'45'LState_3042 ~v0 ~v1
  = du_HasUTxOState'45'LState_3042
du_HasUTxOState'45'LState_3042 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540
du_HasUTxOState'45'LState_3042
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasUTxOState'45'LState_3014
-- Ledger.Conway.Specification.Chain._.LState
d_LState_3054 a0 a1 = ()
-- Ledger.Conway.Specification.Chain._.LStateOf
d_LStateOf_3058 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
d_LStateOf_3058 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasLState.LStateOf
d_LStateOf_3076 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
d_LStateOf_3076 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
      (coe v0)
-- Ledger.Conway.Specification.Chain._.LState.certState
d_certState_3092 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_CertState_1466
d_certState_3092 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_certState_2990
      (coe v0)
-- Ledger.Conway.Specification.Chain._.LState.govSt
d_govSt_3094 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_3094 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_govSt_2988
      (coe v0)
-- Ledger.Conway.Specification.Chain._.LState.utxoSt
d_utxoSt_3096 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_3096 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_utxoSt_2986
      (coe v0)
-- Ledger.Conway.Specification.Chain._._⊢_⇀⦇_,TICK⦈_
d__'8866'_'8640''10631'_'44'TICK'10632'__3286 a0 a1 a2 a3 a4 a5
  = ()
-- Ledger.Conway.Specification.Chain._.HasDeposits-UTxOState
d_HasDeposits'45'UTxOState_3328 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206
d_HasDeposits'45'UTxOState_3328 ~v0 ~v1
  = du_HasDeposits'45'UTxOState_3328
du_HasDeposits'45'UTxOState_3328 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206
du_HasDeposits'45'UTxOState_3328
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_HasDeposits'45'UTxOState_2562
-- Ledger.Conway.Specification.Chain._.HasUTxOState
d_HasUTxOState_3338 a0 a1 a2 a3 = ()
-- Ledger.Conway.Specification.Chain._.UTxOStateOf
d_UTxOStateOf_3362 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_UTxOStateOf_3362 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_UTxOStateOf_2548
      (coe v0)
-- Ledger.Conway.Specification.Chain._.HasUTxOState.UTxOStateOf
d_UTxOStateOf_3452 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_UTxOStateOf_3452 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_UTxOStateOf_2548
      (coe v0)
-- Ledger.Conway.Specification.Chain.ChainState
d_ChainState_3502 a0 a1 = ()
newtype T_ChainState_3502
  = C_constructor_3508 MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
-- Ledger.Conway.Specification.Chain.ChainState.newEpochState
d_newEpochState_3506 ::
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
d_newEpochState_3506 v0
  = case coe v0 of
      C_constructor_3508 v1 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.Chain.HasNewEpochState-ChainState
d_HasNewEpochState'45'ChainState_3510 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasNewEpochState_3404
d_HasNewEpochState'45'ChainState_3510 ~v0 ~v1
  = du_HasNewEpochState'45'ChainState_3510
du_HasNewEpochState'45'ChainState_3510 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasNewEpochState_3404
du_HasNewEpochState'45'ChainState_3510
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.C_constructor_3414
      (coe (\ v0 -> d_newEpochState_3506 (coe v0)))
-- Ledger.Conway.Specification.Chain.HasLastEpoch-ChainState
d_HasLastEpoch'45'ChainState_3512 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424
d_HasLastEpoch'45'ChainState_3512 ~v0 ~v1
  = du_HasLastEpoch'45'ChainState_3512
du_HasLastEpoch'45'ChainState_3512 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasLastEpoch_3424
du_HasLastEpoch'45'ChainState_3512
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.C_constructor_3434
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_LastEpochOf_3432
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLastEpoch'45'NewEpochState_3440)
              (d_newEpochState_3506 (coe v0))))
-- Ledger.Conway.Specification.Chain.HasEpochState-ChainState
d_HasEpochState'45'ChainState_3514 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328
d_HasEpochState'45'ChainState_3514 ~v0 ~v1
  = du_HasEpochState'45'ChainState_3514
du_HasEpochState'45'ChainState_3514 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_HasEpochState_3328
du_HasEpochState'45'ChainState_3514
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.C_constructor_3338
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
              (d_newEpochState_3506 (coe v0))))
-- Ledger.Conway.Specification.Chain.HasEnactState-ChainState
d_HasEnactState'45'ChainState_3516 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214
d_HasEnactState'45'ChainState_3516 ~v0 ~v1
  = du_HasEnactState'45'ChainState_3516
du_HasEnactState'45'ChainState_3516 ::
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_HasEnactState_1214
du_HasEnactState'45'ChainState_3516
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Enact.C_constructor_1224
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Enact.d_EnactStateOf_1222
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEnactState'45'EpochState_3350)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                 (d_newEpochState_3506 (coe v0)))))
-- Ledger.Conway.Specification.Chain.HasLState-ChainState
d_HasLState'45'ChainState_3518 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998
d_HasLState'45'ChainState_3518 ~v0 ~v1
  = du_HasLState'45'ChainState_3518
du_HasLState'45'ChainState_3518 ::
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_HasLState_2998
du_HasLState'45'ChainState_3518
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Ledger.C_constructor_3008
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                 (d_newEpochState_3506 (coe v0)))))
-- Ledger.Conway.Specification.Chain.HasUTxOState-ChainState
d_HasUTxOState'45'ChainState_3520 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540
d_HasUTxOState'45'ChainState_3520 ~v0 ~v1
  = du_HasUTxOState'45'ChainState_3520
du_HasUTxOState'45'ChainState_3520 ::
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_HasUTxOState_2540
du_HasUTxOState'45'ChainState_3520
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.C_constructor_2550
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_UTxOStateOf_2548
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasUTxOState'45'LState_3014)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346)
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                    (d_newEpochState_3506 (coe v0))))))
-- Ledger.Conway.Specification.Chain.HasCertState-ChainState
d_HasCertState'45'ChainState_3522 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562
d_HasCertState'45'ChainState_3522 ~v0 ~v1
  = du_HasCertState'45'ChainState_3522
du_HasCertState'45'ChainState_3522 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasCertState_1562
du_HasCertState'45'ChainState_3522
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.C_constructor_1572
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Certs.d_CertStateOf_1570
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasCertState'45'LState_3020)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346)
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                    (d_newEpochState_3506 (coe v0))))))
-- Ledger.Conway.Specification.Chain.HasDeposits-ChainState
d_HasDeposits'45'ChainState_3524 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206
d_HasDeposits'45'ChainState_3524 ~v0 ~v1
  = du_HasDeposits'45'ChainState_3524
du_HasDeposits'45'ChainState_3524 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasDeposits_1206
du_HasDeposits'45'ChainState_3524
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.C_constructor_1216
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Certs.d_DepositsOf_1214
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Utxo.du_HasDeposits'45'UTxOState_2562)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_UTxOStateOf_2548
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasUTxOState'45'LState_3014)
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346)
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                       (coe
                          MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                       (d_newEpochState_3506 (coe v0)))))))
-- Ledger.Conway.Specification.Chain.HasRewards-ChainState
d_HasRewards'45'ChainState_3526 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290
d_HasRewards'45'ChainState_3526 ~v0 ~v1
  = du_HasRewards'45'ChainState_3526
du_HasRewards'45'ChainState_3526 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasRewards_1290
du_HasRewards'45'ChainState_3526
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Certs.C_constructor_1300
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.Certs.d_RewardsOf_1298
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Certs.du_HasRewards'45'CertState_1602)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Certs.d_CertStateOf_1570
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Ledger.du_HasCertState'45'LState_3020)
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_LStateOf_3006
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasLState'45'EpochState_3346)
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                       (coe
                          MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                       (d_newEpochState_3506 (coe v0)))))))
-- Ledger.Conway.Specification.Chain.HasPParams-ChainState
d_HasPParams'45'ChainState_3528 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438
d_HasPParams'45'ChainState_3528 ~v0 ~v1
  = du_HasPParams'45'ChainState_3528
du_HasPParams'45'ChainState_3528 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_HasPParams_438
du_HasPParams'45'ChainState_3528
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.PParams.C_constructor_448
      (coe
         (\ v0 ->
            coe
              MAlonzo.Code.Ledger.Conway.Specification.PParams.d_PParamsOf_446
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Enact.du_HasPParams'45'EnactState_1230)
              (coe
                 MAlonzo.Code.Ledger.Conway.Specification.Enact.d_EnactStateOf_1222
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEnactState'45'EpochState_3350)
                 (coe
                    MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_EpochStateOf_3336
                    (coe
                       MAlonzo.Code.Ledger.Conway.Specification.Epoch.du_HasEpochState'45'NewEpochState_3442)
                    (d_newEpochState_3506 (coe v0))))))
-- Ledger.Conway.Specification.Chain.totalRefScriptsSize
d_totalRefScriptsSize_3530 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658] ->
  Integer
d_totalRefScriptsSize_3530 v0 v1 v2 v3
  = coe
      MAlonzo.Code.Data.Nat.ListAction.d_sum_6
      (coe
         MAlonzo.Code.Class.Functor.Core.du_fmap_24
         MAlonzo.Code.Class.Functor.Instances.d_Functor'45'List_92 () erased
         () erased
         (MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_refScriptsSize_2602
            (coe v0) (coe v1)
            (coe
               MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2526
               (coe
                  MAlonzo.Code.Ledger.Conway.Specification.Ledger.d_utxoSt_2986
                  (coe v2))))
         v3)
-- Ledger.Conway.Specification.Chain._⊢_⇀⦇_,CHAIN⦈_
d__'8866'_'8640''10631'_'44'CHAIN'10632'__3552 a0 a1 a2 a3 a4 a5
  = ()
data T__'8866'_'8640''10631'_'44'CHAIN'10632'__3552
  = C_CHAIN_3642 MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
                 MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
-- Ledger.Conway.Specification.Chain._.newEpochState
d_newEpochState_3564 ::
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372
d_newEpochState_3564 v0 = coe d_newEpochState_3506 (coe v0)
-- Ledger.Conway.Specification.Chain._.bheader
d_bheader_3572 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHeader_2360
d_bheader_3572 ~v0 ~v1 ~v2 v3 ~v4 ~v5 = du_bheader_3572 v3
du_bheader_3572 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHeader_2360
du_bheader_3572 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bheader_2386
      (coe v0)
-- Ledger.Conway.Specification.Chain._.ts
d_ts_3574 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658]
d_ts_3574 ~v0 ~v1 ~v2 v3 ~v4 ~v5 = du_ts_3574 v3
du_ts_3574 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  [MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_Tx_3658]
du_ts_3574 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_ts_2388
      (coe v0)
-- Ledger.Conway.Specification.Chain._.bhbody
d_bhbody_3582 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336
d_bhbody_3582 ~v0 ~v1 ~v2 v3 ~v4 ~v5 = du_bhbody_3582 v3
du_bhbody_3582 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_BHBody_2336
du_bhbody_3582 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bhbody_2366
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bheader_2386
         (coe v0))
-- Ledger.Conway.Specification.Chain._.slot
d_slot_3596 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 -> AgdaAny
d_slot_3596 ~v0 ~v1 ~v2 v3 ~v4 ~v5 = du_slot_3596 v3
du_slot_3596 ::
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  AgdaAny
du_slot_3596 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_slot_2352
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bhbody_2366
         (coe
            MAlonzo.Code.Ledger.Conway.Specification.BlockBody.d_bheader_2386
            (coe v0)))
-- Ledger.Conway.Specification.Chain._.bcur
d_bcur_3600 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_bcur_3600 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_bcur_3600 v4
du_bcur_3600 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_bcur_3600 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_bcur_3390 (coe v0)
-- Ledger.Conway.Specification.Chain._.epochState
d_epochState_3604 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_EpochState_3300
d_epochState_3604 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_epochState_3604 v4
du_epochState_3604 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_EpochState_3300
du_epochState_3604 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
      (coe v0)
-- Ledger.Conway.Specification.Chain._.acnt
d_acnt_3614 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_Acnt_190
d_acnt_3614 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_acnt_3614 v4
du_acnt_3614 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_Acnt_190
du_acnt_3614 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_acnt_3312
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
         (coe v0))
-- Ledger.Conway.Specification.Chain._.es
d_es_3616 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
d_es_3616 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_es_3616 v4
du_es_3616 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Enact.T_EnactState_1186
du_es_3616 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_es_3318
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
         (coe v0))
-- Ledger.Conway.Specification.Chain._.ls
d_ls_3620 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
d_ls_3620 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_ls_3620 v4
du_ls_3620 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
du_ls_3620 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_ls_3316
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
         (coe v0))
-- Ledger.Conway.Specification.Chain._.pparams
d_pparams_3630 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pparams_3630 ~v0 ~v1 ~v2 ~v3 v4 ~v5 = du_pparams_3630 v4
du_pparams_3630 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_pparams_3630 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Enact.d_pparams_1204
      (coe
         MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_es_3318
         (coe
            MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
            (coe v0)))
-- Ledger.Conway.Specification.Chain._.maxRefScriptSizePerBlock
d_maxRefScriptSizePerBlock_3638 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372 ->
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  T_ChainState_3502 -> Integer
d_maxRefScriptSizePerBlock_3638 ~v0 ~v1 ~v2 ~v3 ~v4 v5 ~v6
  = du_maxRefScriptSizePerBlock_3638 v5
du_maxRefScriptSizePerBlock_3638 ::
  MAlonzo.Code.Ledger.Conway.Specification.Epoch.T_NewEpochState_3372 ->
  Integer
du_maxRefScriptSizePerBlock_3638 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.PParams.d_maxRefScriptSizePerBlock_396
      (coe
         MAlonzo.Code.Ledger.Prelude.du_'8739'_'8739'_70
         (coe
            MAlonzo.Code.Ledger.Conway.Specification.Gov.Actions.du_HasCast'45'HashProtected_1100)
         (MAlonzo.Code.Ledger.Conway.Specification.Enact.d_pparams_1204
            (coe
               MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_es_3318
               (coe
                  MAlonzo.Code.Ledger.Conway.Specification.Epoch.d_epochState_3392
                  (coe v0)))))
-- Ledger.Conway.Specification.Chain._⊢_⇀⦇_,CHAINS⦈_
d__'8866'_'8640''10631'_'44'CHAINS'10632'__3644 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Agda.Builtin.Unit.T_'8868'_6 ->
  T_ChainState_3502 ->
  [MAlonzo.Code.Ledger.Conway.Specification.BlockBody.T_Block_2372] ->
  T_ChainState_3502 -> ()
d__'8866'_'8640''10631'_'44'CHAINS'10632'__3644 = erased
-- Ledger.Conway.Specification.Chain..generalizedField-ls'
d_'46'generalizedField'45'ls''_19931 ::
  T_GeneralizeTel_19933 ->
  MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
d_'46'generalizedField'45'ls''_19931 v0
  = case coe v0 of
      C_mkGeneralizeTel_19935 v1 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Specification.Chain.GeneralizeTel
d_GeneralizeTel_19933 a0 a1 = ()
newtype T_GeneralizeTel_19933
  = C_mkGeneralizeTel_19935 MAlonzo.Code.Ledger.Conway.Specification.Ledger.T_LState_2978
