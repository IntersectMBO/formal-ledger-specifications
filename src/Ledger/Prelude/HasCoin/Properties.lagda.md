---
source_branch: master
source_path: src/Ledger/Prelude/HasCoin/Properties.lagda.md
---

# Coin totals of map updates {#sec:coin-totals-of-map-updates}

The coin total `getCoin`{.AgdaField} of a map `A ⇀ Coin` is the sum of its values.
This module records how the total changes under the single-key updates the deposit
rules make: adding a value at a key with `_∪⁺_`{.AgdaFunction}, and removing a key.
It also records the domain of a left-biased union with a singleton.

<!--
```agda
{-# OPTIONS --safe #-}

module Ledger.Prelude.HasCoin.Properties where

open import Ledger.Prelude
open import Axiom.Set.Properties th
  using (∪-sym; disjoint-sym; Dec-∈-singleton; ≡ᵉ-isEquivalence)
open import Relation.Binary using (IsEquivalence)
```
-->

```agda
module _ {A : Type} ⦃ _ : DecEq A ⦄ where

  -- Additive union with a singleton adds its coin to the total; the singleton case
  -- of `getCoin-∪⁺`.
  getCoin-∪⁺-singleton : (m : A ⇀ Coin) {c : A} {d : Coin}
    → getCoin (m ∪⁺ ❴ c , d ❵ᵐ) ≡ getCoin m + d
  getCoin-∪⁺-singleton m {c} {d} =
    trans (getCoin-∪⁺ m ❴ c , d ❵ᵐ) (cong (getCoin m +_) getCoin-singleton)

  -- Removing an entry with known value from a map splits its coin total.
  getCoin-remove : (m : A ⇀ Coin) {c : A} {d : Coin}
    → (c , d) ∈ m ˢ
    → getCoin m ≡ getCoin (m ∣ ❴ c ❵ ᶜ) + d
  getCoin-remove m {c} {d} cd∈ = begin
    getCoin m
      ≡˘⟨ ≡ᵉ-getCoin ((m ∣ ❴ c ❵ ᶜ) ∪ˡ (m ∣ ❴ c ❵)) m decomp≡ᵉ ⟩
    getCoin ((m ∣ ❴ c ❵ ᶜ) ∪ˡ (m ∣ ❴ c ❵))
      ≡⟨ indexedSumᵛ'-∪ (m ∣ ❴ c ❵ ᶜ) (m ∣ ❴ c ❵) (disjoint-sym res-ex-disjoint) ⟩
    getCoin (m ∣ ❴ c ❵ ᶜ) + getCoin (m ∣ ❴ c ❵)
      ≡⟨ cong (getCoin (m ∣ ❴ c ❵ ᶜ) +_)
              (trans (≡ᵉ-getCoin (m ∣ ❴ c ❵) ❴ c , d ❵ᵐ (res-singleton' {m = m} cd∈))
                     getCoin-singleton) ⟩
    getCoin (m ∣ ❴ c ❵ ᶜ) + d ∎
    where
    open ≡-Reasoning
    module ≡ᵉ = IsEquivalence (≡ᵉ-isEquivalence {A × Coin})
    decomp≡ᵉ : ((m ∣ ❴ c ❵ ᶜ) ∪ˡ (m ∣ ❴ c ❵)) ˢ ≡ᵉ m ˢ
    decomp≡ᵉ = ≡ᵉ.trans (disjoint-∪ˡ-∪ (disjoint-sym res-ex-disjoint))
                        (≡ᵉ.trans ∪-sym (res-ex-∪ Dec-∈-singleton))

module _ {A B : Type} ⦃ _ : DecEq A ⦄ where

  open Equivalence

  -- The domain of a left-biased union with a singleton adds exactly the singleton's key.
  dom-∪ˡ-singleton : (m : A ⇀ B) {k : A} {v : B}
    → dom ((m ∪ˡ ❴ k , v ❵ᵐ) ˢ) ≡ᵉ dom (m ˢ) ∪ ❴ k ❵
  dom-∪ˡ-singleton m {k} {v} = ⊆-dir , ⊇-dir
    where
    ⊆-dir : ∀ {a} → a ∈ dom ((m ∪ˡ ❴ k , v ❵ᵐ) ˢ) → a ∈ dom (m ˢ) ∪ ❴ k ❵
    ⊆-dir {a} a∈ with from ∈-∪ (proj₁ dom∪ a∈)
    ... | inj₁ h = to ∈-∪ (inj₁ h)
    ... | inj₂ h with from dom∈ h
    ...   | b , ab∈f =
      to ∈-∪ (inj₂ (to ∈-singleton
        (from ∈-dom-singleton-pair (to dom∈ (b , proj₂ (from ∈-filter ab∈f))))))

    ⊇-dir : ∀ {a} → a ∈ dom (m ˢ) ∪ ❴ k ❵ → a ∈ dom ((m ∪ˡ ❴ k , v ❵ᵐ) ˢ)
    ⊇-dir {a} a∈ with from ∈-∪ a∈
    ... | inj₁ a∈m = proj₂ dom∪ (to ∈-∪ (inj₁ a∈m))
    ... | inj₂ a∈k with a ∈? dom (m ˢ)
    ...   | yes a∈m = proj₂ dom∪ (to ∈-∪ (inj₁ a∈m))
    ...   | no  a∉m = proj₂ dom∪ (to ∈-∪ (inj₂ (to dom∈
      (v , to ∈-filter (a∉m , to ∈-singleton (cong (_, v) (from ∈-singleton a∈k)))))))
```
