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

module MAlonzo.Code.Ledger.Conway.Conformance.Rewards where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.Equality
import qualified MAlonzo.Code.Agda.Builtin.Sigma
import qualified MAlonzo.Code.Agda.Primitive
import qualified MAlonzo.Code.Class.DecEq.Core
import qualified MAlonzo.Code.Data.Integer.Base
import qualified MAlonzo.Code.Data.Nat.Base
import qualified MAlonzo.Code.Data.Rational.Base
import qualified MAlonzo.Code.Data.Rational.Properties
import qualified MAlonzo.Code.Data.Refinement.Base
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Certs
import qualified MAlonzo.Code.Ledger.Conway.Conformance.Ledger
import qualified MAlonzo.Code.Ledger.Conway.Specification.Abstract
import qualified MAlonzo.Code.Ledger.Conway.Specification.Certs
import qualified MAlonzo.Code.Ledger.Conway.Specification.Ledger
import qualified MAlonzo.Code.Ledger.Conway.Specification.PParams
import qualified MAlonzo.Code.Ledger.Conway.Specification.Rewards
import qualified MAlonzo.Code.Ledger.Conway.Specification.Transaction
import qualified MAlonzo.Code.Ledger.Conway.Specification.Utxo
import qualified MAlonzo.Code.Ledger.Prelude.Base
import qualified MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base

-- Ledger.Conway.Conformance.Rewards._.LState
d_LState_2488 a0 a1 = ()
-- Ledger.Conway.Conformance.Rewards._.LState.certState
d_certState_2520 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Ledger.T_LState_2722 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_certState_2520 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.LState.govSt
d_govSt_2522 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Ledger.T_LState_2722 ->
  [MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14]
d_govSt_2522 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_govSt_2732 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.LState.utxoSt
d_utxoSt_2524 ::
  MAlonzo.Code.Ledger.Conway.Conformance.Ledger.T_LState_2722 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_2524 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_utxoSt_2730
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.BlocksMade
d_BlocksMade_2606 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  ()
d_BlocksMade_2606 = erased
-- Ledger.Conway.Conformance.Rewards._.HasCast-Snapshot
d_HasCast'45'Snapshot_2608 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'Snapshot_2608 ~v0 ~v1 = du_HasCast'45'Snapshot_2608
du_HasCast'45'Snapshot_2608 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'Snapshot_2608
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasCast'45'Snapshot_3080
-- Ledger.Conway.Conformance.Rewards._.HasCast-Snapshots
d_HasCast'45'Snapshots_2610 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
d_HasCast'45'Snapshots_2610 ~v0 ~v1 = du_HasCast'45'Snapshots_2610
du_HasCast'45'Snapshots_2610 ::
  MAlonzo.Code.QstdlibZ45Zclasses.Class.HasCast.Base.T_HasCast_16
du_HasCast'45'Snapshots_2610
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasCast'45'Snapshots_3158
-- Ledger.Conway.Conformance.Rewards._.HasFees-Snapshots
d_HasFees'45'Snapshots_2612 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Prelude.Base.T_HasFees_50
d_HasFees'45'Snapshots_2612 ~v0 ~v1 = du_HasFees'45'Snapshots_2612
du_HasFees'45'Snapshots_2612 ::
  MAlonzo.Code.Ledger.Prelude.Base.T_HasFees_50
du_HasFees'45'Snapshots_2612
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasFees'45'Snapshots_3156
-- Ledger.Conway.Conformance.Rewards._.HasPools-Snapshot
d_HasPools'45'Snapshot_2614 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasPools_1258
d_HasPools'45'Snapshot_2614 ~v0 ~v1 = du_HasPools'45'Snapshot_2614
du_HasPools'45'Snapshot_2614 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasPools_1258
du_HasPools'45'Snapshot_2614
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasPools'45'Snapshot_3078
-- Ledger.Conway.Conformance.Rewards._.HasSnapshots
d_HasSnapshots_2616 a0 a1 a2 a3 = ()
-- Ledger.Conway.Conformance.Rewards._.HasStake-Snapshot
d_HasStake'45'Snapshot_2620 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasStake_1306
d_HasStake'45'Snapshot_2620 ~v0 ~v1 = du_HasStake'45'Snapshot_2620
du_HasStake'45'Snapshot_2620 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasStake_1306
du_HasStake'45'Snapshot_2620
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasStake'45'Snapshot_3074
-- Ledger.Conway.Conformance.Rewards._.HasStakeDelegs-Snapshot
d_HasStakeDelegs'45'Snapshot_2622 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasStakeDelegs_1322
d_HasStakeDelegs'45'Snapshot_2622 ~v0 ~v1
  = du_HasStakeDelegs'45'Snapshot_2622
du_HasStakeDelegs'45'Snapshot_2622 ::
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_HasStakeDelegs_1322
du_HasStakeDelegs'45'Snapshot_2622
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_HasStakeDelegs'45'Snapshot_3076
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate
d_RewardUpdate_2624 a0 a1 = ()
-- Ledger.Conway.Conformance.Rewards._.Snapshot
d_Snapshot_2630 a0 a1 = ()
-- Ledger.Conway.Conformance.Rewards._.Snapshots
d_Snapshots_2634 a0 a1 = ()
-- Ledger.Conway.Conformance.Rewards._.SnapshotsOf
d_SnapshotsOf_2638 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_HasSnapshots_3140 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116
d_SnapshotsOf_2638 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_SnapshotsOf_3148
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.maxPool
d_maxPool_2640 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  Integer ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
d_maxPool_2640 ~v0 ~v1 = du_maxPool_2640
du_maxPool_2640 ::
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  Integer ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
du_maxPool_2640
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_maxPool_2752
-- Ledger.Conway.Conformance.Rewards._.mkApparentPerformance
d_mkApparentPerformance_2642 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  Integer -> Integer -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
d_mkApparentPerformance_2642 ~v0 ~v1
  = du_mkApparentPerformance_2642
du_mkApparentPerformance_2642 ::
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  Integer -> Integer -> MAlonzo.Code.Data.Rational.Base.T_ℚ_6
du_mkApparentPerformance_2642
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_mkApparentPerformance_2788
-- Ledger.Conway.Conformance.Rewards._.nonZero-1+max0-x
d_nonZero'45'1'43'max0'45'x_2644 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Data.Rational.Base.T_ℚ_6 ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112
d_nonZero'45'1'43'max0'45'x_2644 ~v0 ~v1
  = du_nonZero'45'1'43'max0'45'x_2644
du_nonZero'45'1'43'max0'45'x_2644 ::
  MAlonzo.Code.Data.Rational.Base.T_ℚ_6 ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112
du_nonZero'45'1'43'max0'45'x_2644
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_nonZero'45'1'43'max0'45'x_2748
-- Ledger.Conway.Conformance.Rewards._.nonZero-1/n
d_nonZero'45'1'47'n_2646 ::
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  Integer ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112 ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112
d_nonZero'45'1'47'n_2646 ~v0 v1 = du_nonZero'45'1'47'n_2646 v1
du_nonZero'45'1'47'n_2646 ::
  Integer ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112 ->
  MAlonzo.Code.Data.Nat.Base.T_NonZero_112
du_nonZero'45'1'47'n_2646 v0 v1
  = coe
      MAlonzo.Code.Data.Rational.Properties.du_pos'8658'nonZero_3256
      (coe
         MAlonzo.Code.Data.Rational.Base.du__'47'__162 (coe (1 :: Integer))
         (coe v0))
-- Ledger.Conway.Conformance.Rewards._.nonZero-max-1
d_nonZero'45'max'45'1_2648 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  Integer -> MAlonzo.Code.Data.Nat.Base.T_NonZero_112
d_nonZero'45'max'45'1_2648 ~v0 ~v1 = du_nonZero'45'max'45'1_2648
du_nonZero'45'max'45'1_2648 ::
  Integer -> MAlonzo.Code.Data.Nat.Base.T_NonZero_112
du_nonZero'45'max'45'1_2648
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_nonZero'45'max'45'1_2732
-- Ledger.Conway.Conformance.Rewards._.poolStake
d_poolStake_2650 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_poolStake_2650 v0 ~v1 = du_poolStake_2650 v0
du_poolStake_2650 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  AgdaAny ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_poolStake_2650 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_poolStake_2896
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.reward
d_reward_2652 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Integer ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Integer -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_reward_2652 v0 ~v1 = du_reward_2652 v0
du_reward_2652 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Integer ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  Integer -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_reward_2652 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_reward_2952
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.rewardMember
d_rewardMember_2654 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
d_rewardMember_2654 ~v0 ~v1 = du_rewardMember_2654
du_rewardMember_2654 ::
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
du_rewardMember_2654
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_rewardMember_2826
-- Ledger.Conway.Conformance.Rewards._.rewardOnePool
d_rewardOnePool_2656 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  Integer ->
  Integer ->
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  Integer -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rewardOnePool_2656 v0 ~v1 = du_rewardOnePool_2656 v0
du_rewardOnePool_2656 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.PParams.T_PParams_288 ->
  Integer ->
  Integer ->
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  Integer -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_rewardOnePool_2656 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_rewardOnePool_2846
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.rewardOwners
d_rewardOwners_2658 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
d_rewardOwners_2658 ~v0 ~v1 = du_rewardOwners_2658
du_rewardOwners_2658 ::
  Integer ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_StakePoolParams_1166 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 ->
  MAlonzo.Code.Data.Refinement.Base.T_Refinement_28 -> Integer
du_rewardOwners_2658
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_rewardOwners_2806
-- Ledger.Conway.Conformance.Rewards._.stakeDistr
d_stakeDistr_2660 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DState_1422 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1438 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_stakeDistr_2660 v0 ~v1 = du_stakeDistr_2660 v0
du_stakeDistr_2660 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_DState_1422 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1438 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
du_stakeDistr_2660 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_stakeDistr_3086
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.uncurryᵐ
d_uncurry'7504'_2662 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  () ->
  () ->
  () ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_uncurry'7504'_2662 ~v0 ~v1 = du_uncurry'7504'_2662
du_uncurry'7504'_2662 ::
  () ->
  () ->
  () ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10 ->
  MAlonzo.Code.Class.DecEq.Core.T_DecEq_10 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_uncurry'7504'_2662 v0 v1 v2 v3 v4 v5
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.du_uncurry'7504'_2916
      v3 v4 v5
-- Ledger.Conway.Conformance.Rewards._.HasSnapshots.SnapshotsOf
d_SnapshotsOf_2666 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_HasSnapshots_3140 ->
  AgdaAny ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116
d_SnapshotsOf_2666 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_SnapshotsOf_3148
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.flowConservation
d_flowConservation_2670 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  MAlonzo.Code.Agda.Builtin.Equality.T__'8801'__12
d_flowConservation_2670 = erased
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.rs
d_rs_2672 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rs_2672 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_rs_3046 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.Δf
d_Δf_2674 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  Integer
d_Δf_2674 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_Δf_3044 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.Δf-nonpositive
d_Δf'45'nonpositive_2676 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  MAlonzo.Code.Data.Integer.Base.T__'8804'__48
d_Δf'45'nonpositive_2676 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_Δf'45'nonpositive_3054
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.Δr
d_Δr_2678 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  Integer
d_Δr_2678 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_Δr_3042 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.Δt
d_Δt_2680 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  Integer
d_Δt_2680 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_Δt_3040 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.RewardUpdate.Δt-nonnegative
d_Δt'45'nonnegative_2682 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_RewardUpdate_3022 ->
  MAlonzo.Code.Data.Integer.Base.T__'8804'__48
d_Δt'45'nonnegative_2682 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_Δt'45'nonnegative_3052
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshot.delegations
d_delegations_2686 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_delegations_2686 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_delegations_3068
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshot.pools
d_pools_2688 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_pools_2688 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_pools_3070
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshot.stake
d_stake_2690 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058 ->
  MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_stake_2690 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_stake_3066
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshots.feeSS
d_feeSS_2694 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116 ->
  Integer
d_feeSS_2694 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_feeSS_3132
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshots.go
d_go_2696 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_go_2696 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_go_3130 (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshots.mark
d_mark_2698 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_mark_2698 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_mark_3126
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._.Snapshots.set
d_set_2700 ::
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshots_3116 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_set_2700 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Rewards.d_set_3128
      (coe v0)
-- Ledger.Conway.Conformance.Rewards._⊢_⇀⦇_,SNAP⦈_
d__'8866'_'8640''10631'_'44'SNAP'10632'__2712 a0 a1 a2 a3 a4 a5
  = ()
data T__'8866'_'8640''10631'_'44'SNAP'10632'__2712 = C_SNAP_2754
-- Ledger.Conway.Conformance.Rewards._.certState
d_certState_2716 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
d_certState_2716 ~v0 ~v1 v2 = du_certState_2716 v2
du_certState_2716 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_CertState_1618
du_certState_2716 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
      (coe d_'46'generalizedField'45'lstate_7249 (coe v0))
-- Ledger.Conway.Conformance.Rewards._.utxoSt
d_utxoSt_2720 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
d_utxoSt_2720 ~v0 ~v1 v2 = du_utxoSt_2720 v2
du_utxoSt_2720 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Utxo.T_UTxOState_2516
du_utxoSt_2720 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_utxoSt_2730
      (coe d_'46'generalizedField'45'lstate_7249 (coe v0))
-- Ledger.Conway.Conformance.Rewards._.fees
d_fees_2728 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 -> Integer
d_fees_2728 ~v0 ~v1 v2 = du_fees_2728 v2
du_fees_2728 :: T_GeneralizeTel_7259 -> Integer
du_fees_2728 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_fees_2528
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_utxoSt_2730
         (coe d_'46'generalizedField'45'lstate_7249 (coe v0)))
-- Ledger.Conway.Conformance.Rewards._.utxo
d_utxo_2730 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_utxo_2730 ~v0 ~v1 v2 = du_utxo_2730 v2
du_utxo_2730 ::
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_utxo_2730 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Specification.Utxo.d_utxo_2526
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_utxoSt_2730
         (coe d_'46'generalizedField'45'lstate_7249 (coe v0)))
-- Ledger.Conway.Conformance.Rewards._.dState
d_dState_2734 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1582
d_dState_2734 ~v0 ~v1 v2 = du_dState_2734 v2
du_dState_2734 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Certs.T_DState_1582
du_dState_2734 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
         (coe d_'46'generalizedField'45'lstate_7249 (coe v0)))
-- Ledger.Conway.Conformance.Rewards._.pState
d_pState_2738 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1438
d_pState_2738 ~v0 ~v1 v2 = du_pState_2738 v2
du_pState_2738 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Certs.T_PState_1438
du_pState_2738 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_pState_1628
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
         (coe d_'46'generalizedField'45'lstate_7249 (coe v0)))
-- Ledger.Conway.Conformance.Rewards._.rewards
d_rewards_2748 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_rewards_2748 ~v0 ~v1 v2 = du_rewards_2748 v2
du_rewards_2748 ::
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_rewards_2748 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_rewards_1596
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
         (coe
            MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
            (coe d_'46'generalizedField'45'lstate_7249 (coe v0))))
-- Ledger.Conway.Conformance.Rewards._.stakeDelegs
d_stakeDelegs_2750 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_stakeDelegs_2750 ~v0 ~v1 v2 = du_stakeDelegs_2750 v2
du_stakeDelegs_2750 ::
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_stakeDelegs_2750 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_stakeDelegs_1594
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
         (coe
            MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
            (coe d_'46'generalizedField'45'lstate_7249 (coe v0))))
-- Ledger.Conway.Conformance.Rewards._.voteDelegs
d_voteDelegs_2752 ::
  MAlonzo.Code.Ledger.Conway.Specification.Transaction.T_TransactionStructure_24 ->
  MAlonzo.Code.Ledger.Conway.Specification.Abstract.T_AbstractFunctions_2522 ->
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
d_voteDelegs_2752 ~v0 ~v1 v2 = du_voteDelegs_2752 v2
du_voteDelegs_2752 ::
  T_GeneralizeTel_7259 -> MAlonzo.Code.Agda.Builtin.Sigma.T_Σ_14
du_voteDelegs_2752 v0
  = coe
      MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_voteDelegs_1592
      (coe
         MAlonzo.Code.Ledger.Conway.Conformance.Certs.d_dState_1626
         (coe
            MAlonzo.Code.Ledger.Conway.Conformance.Ledger.d_certState_2734
            (coe d_'46'generalizedField'45'lstate_7249 (coe v0))))
-- Ledger.Conway.Conformance.Rewards._._⊢_⇀⦇_,SNAP⦈_
d__'8866'_'8640''10631'_'44'SNAP'10632'__5771 a0 a1 a2 a3 a4 a5
  = ()
-- Ledger.Conway.Conformance.Rewards..generalizedField-lstate
d_'46'generalizedField'45'lstate_7249 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Conformance.Ledger.T_LState_2722
d_'46'generalizedField'45'lstate_7249 v0
  = case coe v0 of
      C_mkGeneralizeTel_7261 v1 v2 v3 v4 v5 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Rewards..generalizedField-mark
d_'46'generalizedField'45'mark_7251 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_'46'generalizedField'45'mark_7251 v0
  = case coe v0 of
      C_mkGeneralizeTel_7261 v1 v2 v3 v4 v5 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Rewards..generalizedField-set
d_'46'generalizedField'45'set_7253 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_'46'generalizedField'45'set_7253 v0
  = case coe v0 of
      C_mkGeneralizeTel_7261 v1 v2 v3 v4 v5 -> coe v3
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Rewards..generalizedField-go
d_'46'generalizedField'45'go_7255 ::
  T_GeneralizeTel_7259 ->
  MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
d_'46'generalizedField'45'go_7255 v0
  = case coe v0 of
      C_mkGeneralizeTel_7261 v1 v2 v3 v4 v5 -> coe v4
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Rewards..generalizedField-feeSS
d_'46'generalizedField'45'feeSS_7257 ::
  T_GeneralizeTel_7259 -> Integer
d_'46'generalizedField'45'feeSS_7257 v0
  = case coe v0 of
      C_mkGeneralizeTel_7261 v1 v2 v3 v4 v5 -> coe v5
      _ -> MAlonzo.RTE.mazUnreachableError
-- Ledger.Conway.Conformance.Rewards.GeneralizeTel
d_GeneralizeTel_7259 a0 a1 = ()
data T_GeneralizeTel_7259
  = C_mkGeneralizeTel_7261 MAlonzo.Code.Ledger.Conway.Conformance.Ledger.T_LState_2722
                           MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
                           MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
                           MAlonzo.Code.Ledger.Conway.Specification.Rewards.T_Snapshot_3058
                           Integer
