---
source_branch: master
source_path: src/Test/Examples/HelloWorld.lagda.md
---

```agda
{-# OPTIONS --safe #-}

module Test.Examples.HelloWorld where

open import Ledger.Prelude hiding (fromList; ε); open Computational

open import Test.LedgerImplementation String String
open import Ledger.Conway.Specification.Script.ScriptPurpose SVTransactionStructure

open import Ledger.Conway.Specification.Transaction
open TransactionStructure SVTransactionStructure using (Data)

valContext : TxInfo → ScriptPurpose → Data
valContext x x₁ = ""

open import Test.AbstractImplementation valContext
open import Test.Lib valContext
open import Ledger.Conway.Specification.Script.Validation SVTransactionStructure SVAbstractFunctions

open import Ledger.Conway.Specification.Utxo SVTransactionStructure SVAbstractFunctions
open import Ledger.Conway.Specification.Utxo.Properties.Computational SVTransactionStructure SVAbstractFunctions

open TransactionStructure SVTransactionStructure
open Implementation

-- true if redeemer is "Hello World"
helloWorld' : Maybe String → Maybe String → Bool
helloWorld' _ (just s) = ⌊ (s ≟ "Hello World") ⌋
helloWorld' _ _ = false

helloWorld : PlutusScript
helloWorld = 777 , applyScript helloWorld'

initEnv : UTxOEnv
initEnv = createEnv 0

initTxOut : TxOut
initTxOut = inj₁ (record { net = 0 ;
                           pay = ScriptObj 777 ;
                           stake = just (ScriptObj 777) })
                           , 10 , nothing , nothing

script : TxIn × TxOut
script = (6 , 6) , initTxOut

initState : UTxO
initState = fromList' (script ∷ (createInitUtxoState 5 1000000000000))

succeedTx : Tx
succeedTx = record { body = record
                         { txIns = Ledger.Prelude.fromList ((6 , 6) ∷ (5 , 5) ∷ [])
                         ; refInputs = ∅
                         ; txOuts = fromListIx ((6 , initTxOut)
                                               ∷ (5
                                                 , ((inj₁ (record { net = 0 ;
                                                                    pay = KeyHashObj 5 ;
                                                                    stake = just (KeyHashObj 5) }))
                                                 , (1000000000000 - 10000000000) , nothing , nothing))
                                               ∷ [])
                         ; txFee = 10000000000
                         ; mint = 0
                         ; txVldt = nothing , nothing
                         ; txCerts = []
                         ; txWithdrawals = ∅
                         ; txGovVotes = []
                         ; txGovProposals = []
                         ; txDonation = 0
                         ; txADhash = nothing
                         ; txNetworkId = just 0
                         ; currentTreasury = nothing
                         ; txId = 7
                         ; collateralInputs = Ledger.Prelude.fromList ((5 , 5) ∷ [])
                         ; totalCollateral = nothing
                         ; collateralReturn = nothing
                         ; reqSignerHashes = ∅
                         ; scriptIntegrityHash = nothing
                         } ;
                wits = record { vkSigs = fromListᵐ ((5 , 12) ∷ []) ;
                                -- signature now is first number + txId ≡ second number
                                -- first number is needs to be the id for the script
                                scripts = Ledger.Prelude.fromList ((inj₂ helloWorld) ∷ []) ;
                                txdats = ∅ ;
                                txrdmrs = fromListᵐ (((Spend , 6) , "Hello World" , (5 , 5)) ∷ []) } ;
                txsize = 10 ;
                isValid = true ;
                txAD = nothing }

failTx : Tx
failTx = record { body = record
                         { txIns = Ledger.Prelude.fromList ((6 , 6) ∷ [])
                         ; refInputs = ∅
                         ; txOuts = []
                         ; txFee = 10
                         ; mint = 0
                         ; txVldt = nothing , nothing
                         ; txCerts = []
                         ; txWithdrawals = ∅
                         ; txGovVotes = []
                         ; txGovProposals = []
                         ; txDonation = 0
                         ; txADhash = nothing
                         ; txNetworkId = just 0
                         ; currentTreasury = nothing
                         ; txId = 7
                         ; collateralInputs = ∅
                         ; totalCollateral = nothing
                         ; collateralReturn = nothing
                         ; reqSignerHashes = ∅
                         ; scriptIntegrityHash = nothing
                         } ;
                wits = record { vkSigs = ∅ ;
                                scripts = Ledger.Prelude.fromList ((inj₂ helloWorld) ∷ []) ;
                                txdats = ∅ ;
                                txrdmrs = fromListᵐ (((Spend , 6) , "Hello World!" , (5 , 5)) ∷ []) } ;
                txsize = 10 ;
                isValid = true ;
                txAD = nothing }

succeedState : List (P2Script × List Implementation.Data × Implementation.ExUnits × Implementation.CostModel)
succeedState = (collectP2ScriptsWithContext (UTxOEnv.pparams initEnv) succeedTx initState)

evalSucceedScript : Bool
evalSucceedScript = evalP2Scripts succeedState

failState : List (P2Script × List Implementation.Data × Implementation.ExUnits × Implementation.CostModel)
failState = (collectP2ScriptsWithContext (UTxOEnv.pparams initEnv) failTx initState)

evalFailScript : Bool
evalFailScript = evalP2Scripts failState

-- An output of c to key hash 5 on network n, used as a collateral return.
returnTo : ℕ → Coin → TxOut
returnTo n c = inj₁ (record { net = n ; pay = KeyHashObj 5 ; stake = just (KeyHashObj 5) })
             , c , nothing , nothing

-- succeedTx with failTx's failing redeemer, declared invalid, so that only its
-- collateral of 1,000,000 ADA is spent; it declares the given collateral return
-- and total collateral.
failingWith : Maybe TxOut → Maybe Coin → Tx
failingWith output total = record succeedTx
  { body = record (Tx.body succeedTx) { collateralReturn = output ; totalCollateral = total }
  ; wits = record (Tx.wits succeedTx)
      { txrdmrs = fromListᵐ (((Spend , 6) , "Hello World!" , (5 , 5)) ∷ []) }
  ; isValid = false
  }

-- succeedTx, still valid, declaring a collateral return.
validWithReturn : Tx
validWithReturn = record succeedTx
  { body = record (Tx.body succeedTx) { collateralReturn = just (returnTo 0 900000000000) } }

-- The fees after a successful step.
feesOf : ComputationResult String UTxOState → Maybe Coin
feesOf (success s) = just (UTxOState.fees s)
feesOf (failure _) = nothing

-- The return's key pairs the transaction ID with the number of ordinary outputs.
returnOf : ComputationResult String UTxOState → Maybe TxOut
returnOf (success s) = lookupᵐ? (UTxOState.utxo s) (7 , 2)
returnOf (failure _) = nothing

opaque
  unfolding Computational-UTXO
  unfolding collectP2ScriptsWithContext
  unfolding setToList
  unfolding outs

  _ : notEmpty succeedState ≡ ⊤
  _ = refl

  -- need to check that the state is non-empty otherwise evalP2Scripts will always return true
  _ : notEmpty succeedState ≡ ⊤
  _ = refl

  _ : evalSucceedScript ≡ true
  _ = refl

  _ : notEmpty failState ≡ ⊤
  _ = refl

  _ : evalFailScript ≡ false
  _ = refl

  -- Compute the result of running the UTXO rules on the succeedTx transaction
  runExample : Tx → ComputationResult String UTxOState
  runExample = UTXO-step initEnv ⟦ initState , 0 , ∅ , 0 ⟧

  succeedExample : ComputationResult String UTxOState
  succeedExample = runExample succeedTx

  _ : isSuccess succeedExample ≡ true
  _  = refl

  withTotalCollateral : Coin → Tx
  withTotalCollateral c =
    record succeedTx { body = record (Tx.body succeedTx) { totalCollateral = just c } }

  _ : isSuccess (runExample (withTotalCollateral 1000000000000)) ≡ true
  _ = refl

  _ : isFailure (runExample (withTotalCollateral 1))
  _ = _ , refl

  -- A key-only spend exercises the rule without redeemers.
  withoutRedeemers : Tx
  withoutRedeemers = record mismatch
    { body = record body
      { txIns = ❴ (5 , 5) ❵
      ; txOuts = drop 1 (TxBody.txOuts body)  -- the change output
      }
    ; wits = record wits { scripts = ∅ ; txrdmrs = ∅ }
    }
    where
      mismatch : Tx
      mismatch = withTotalCollateral 1
      open Tx mismatch using (body; wits)

  _ : isSuccess (runExample withoutRedeemers) ≡ true
  _ = refl

  -- A return of 900,000 ADA: the fees grow by the other 100,000 ADA.
  _ : feesOf (runExample (failingWith (just (returnTo 0 900000000000)) nothing)) ≡ just 100000000000
  _ = refl

  _ : returnOf (runExample (failingWith (just (returnTo 0 900000000000)) nothing))
      ≡ just (returnTo 0 900000000000)
  _ = refl

  -- Without a return, the whole collateral is collected.
  _ : feesOf (runExample (failingWith nothing nothing)) ≡ just 1000000000000
  _ = refl

  -- A return worth more than the collateral is rejected.
  _ : isFailure (runExample (failingWith (just (returnTo 0 1000000000001)) nothing))
  _ = _ , refl

  -- A declared total must equal the net charge, not the gross collateral.
  _ : isSuccess (runExample (failingWith (just (returnTo 0 900000000000)) (just 100000000000))) ≡ true
  _ = refl

  _ : isFailure (runExample (failingWith (just (returnTo 0 900000000000)) (just 1000000000000)))
  _ = _ , refl

  -- The minimum collateral percentage is checked against the net charge: a return
  -- of 985,000 ADA leaves 15,000 ADA, 150% of the 10,000 ADA fee; a return one
  -- lovelace larger is rejected.
  _ : isSuccess (runExample (failingWith (just (returnTo 0 985000000000)) nothing)) ≡ true
  _ = refl

  _ : isFailure (runExample (failingWith (just (returnTo 0 985000000001)) nothing))
  _ = _ , refl

  -- The output checks cover the return: a return to another network is rejected.
  _ : isFailure (runExample (failingWith (just (returnTo 1 900000000000)) nothing))
  _ = _ , refl

  -- On the valid path the transaction is accepted and the return is not created.
  _ : isSuccess (runExample validWithReturn) ≡ true
  _ = refl

  _ : returnOf (runExample validWithReturn) ≡ nothing
  _ = refl

  -- Compute the result of running the UTXO rules on the failTx transaction
  failExample : ComputationResult String UTxOState
  failExample = UTXO-step initEnv ⟦ initState , 0 , ∅ , 0 ⟧  failTx

  _ : isFailure failExample
  _ = _ , refl
```
