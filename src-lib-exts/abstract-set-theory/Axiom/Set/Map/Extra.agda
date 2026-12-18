-- Extensions to `Axiom.Set.Map`
--
-- This module collects properties of finite maps, and of the finite sets they are
-- built on, that aren't yet in the upstream library (`agda-sets`).  This includes
-- extra utilities and candidates for upstreaming.

{-# OPTIONS --safe #-}

module abstract-set-theory.Axiom.Set.Map.Extra where

open import abstract-set-theory.FiniteSetTheory renaming (_⊆_ to _⊆ˢ_)
open Properties using  ( ≡ᵉ-Setoid; ≡ᵉ-isEquivalence; ∪-cong-⊆; ∪-cong; ∪-identityʳ
                       ; ∪-identityˡ ; filter-⊆; ∪-comm; ∉-∅; Dec-∈-singleton
                       ; ∪-⊆ˡ; ∪-⊆ʳ )

open import abstract-set-theory.Prelude
open import Interface.TypeClasses.HasSubset

import Algebra as Alg
import Algebra.Structures as AlgStrucs

import Data.List as L
open import Data.List.Ext.Properties using (∈-dedup)
import Data.List.Membership.Propositional.Properties as ∈ˡ
open import Data.List.Properties using (foldr-map)
open import Data.List.Relation.Unary.Any using (Any)
open import Data.List.Relation.Unary.Unique.Propositional using (Unique)
import Data.List.Relation.Unary.Unique.Propositional.Properties as Unique
open import Data.List.Relation.Unary.Unique.DecPropositional.Properties using (deduplicate-!)
open import Data.These as These using (These; this; that; these; fold)
open import Data.Product using (swap)
open import Data.Sum using () renaming (map to map-⊎)
open import Data.Product.Properties using (×-≡,≡←≡; ×-≡,≡→≡)

import Relation.Binary.Reasoning.Setoid as SetoidReasoning
open import Relation.Binary using (IsEquivalence; _Preserves_⟶_)
open import Relation.Binary.Bundles using (Setoid)

open module SetSetoid {A} = Setoid (≡ᵉ-Setoid {A})
  using () renaming (refl to ≈-refl; trans to infixr 1 _⟨≈⟩_)

open Any
open Equivalence

import Axiom.Set
import Axiom.Set.Rel
{-# DISPLAY Axiom.Set.Theory._∈_ _ a b = a ∈ b #-}
{-# DISPLAY Axiom.Set.Rel.dom _ a = dom a #-}

instance
  HasSubset-ℙ : {A : Type} → HasSubset (ℙ A)
  HasSubset-ℙ ._⊆_ = _⊆ˢ_

  HasSubset-⇀ : {A B : Type} → HasSubset (A ⇀ B)
  HasSubset-⇀ {A} {B} ._⊆_ m₁ m₂ = {k : A} {v : B} → (k , v) ∈ (m₁ ˢ) → (k , v) ∈ (m₂ ˢ)


-- Properties of `_∪⁺_` -----------------------------------------------------------

-- This section was previously `Ledger.Conway.Conformance.Equivalence.Map` and
-- contains general properties of additive map union over any commutative monoid.
-- Nothing here is Conway-specific; it was developed under that path during early
-- agda-sets bring-up.

module _  {A B : Type}
  (open AlgStrucs {A = B} _≡_)
  ⦃ _ : DecEq A ⦄ ⦃ _ : DecEq B ⦄
  ⦃ _ : CommutativeMonoid _ _ B ⦄
  ⦃ csg : IsCommutativeSemigroup _◇_ ⦄
  where
  private
    variable
      k : A
      v : B
      m m₁ m₂ : A ⇀ B

  ◇comm : Alg.Commutative {A = B} _≡_ _◇_
  ◇comm = IsCommutativeSemigroup.comm csg
  -- TODO: fix this (if possible)
  -- We should probably use the `◇-comm` property of the `⦃ _ : CommutativeMonoid _ _ B ⦄`
  -- instance here, but I don't see how to set the instance's `_≈_` to be `_≡_`, so here
  -- I instead use the standard library's commutative semigroup.

  open Equivalence

  -- Properties of domains of maps of type m₁ ∪⁺ m₂ ---------------------

  -- 5. A simpler version of `lookupᵐ`; it doesn't require tactics.
  lookupᵐ∈ : (m : A ⇀ B) → k ∈ dom m → B
  lookupᵐ∈ _ = proj₁ ∘ (from dom∈)

  -- 6. Proof that the value you get from `lookupᵐ∈` is in the image of the map.
  ∈-lookupᵐ∈ : (m : A ⇀ B)(k∈ : k ∈ dom m) → (k , lookupᵐ∈ m k∈) ∈ m
  ∈-lookupᵐ∈ m k∈ = proj₂ (from dom∈ k∈)

  -- 7. Irrelevance of the proof of `k ∈ dom m` used in `lookupᵐ∈`.
  lookupᵐ∈-irrelevance : (m : A ⇀ B) {k∈ k∈′ : k ∈ dom m}
                       → lookupᵐ∈ m k∈ ≡ lookupᵐ∈ m k∈′
  lookupᵐ∈-irrelevance m {k∈} {k∈′} = m .proj₂ (∈-lookupᵐ∈ m k∈) (∈-lookupᵐ∈ m k∈′)

  -- 8. If `v` is the image of `k` under `m`, then it must be `lookupᵐ∈ m k∈m`!
  ∈-lookupᵐ≡ : (m : A ⇀ B) {k∈m : k ∈ dom m} → (k , v) ∈ m → v ≡ lookupᵐ∈ m k∈m
  ∈-lookupᵐ≡ m {k∈m} kv∈ = m .proj₂ kv∈ (∈-lookupᵐ∈ m k∈m)

  lookupᵐ∈≡ : (m : A ⇀ B) {k∈ : k ∈ dom m} → lookupᵐ∈ m k∈ ≡ lookupᵐ m k
  lookupᵐ∈≡ {k = k} _ {k∈} = refl

  opaque  -- unfolding List-Model List-Modelᵈ to-sp

    -- 0. The `∈-incl-set` lemma is useful for proving some properties of `_∪⁺_`.
    ∈-incl-set : {X : ℙ A} {a : A} (a∈X : a ∈ X) → Σ (a ∈ X) λ • → (a , •) ∈ incl-set X
    ∈-incl-set {X} {a} a∈X =
      Data.Product.map₂ (λ {a∈X′} eq → ∈-mapPartial {f = incl-set' X} .to (a , a∈X′ , eq))
                        lem
      where
        lem : Σ (a ∈ X) λ a∈X′ → incl-set' X a ≡ just (a , a∈X′)
        lem with a ∈? X
        ... | yes a∈X′ = a∈X′ , refl
        ... | no  a∉X  = ⊥-elim (a∉X a∈X)

    -- Properties of values of ∪⁺ --------------------------------------------------

    -- 1. If `k ∈ dom m₁ ∪ dom m₂` holds, then there is a particular proof `k∈′`
    --    of that fact such that `(k , ∥ m₁ ∪⁺ m₂ ∥ k∈′) ∈ m₁ ∪⁺ m₂`.
    -- k×∥∪⁺∥∈∪⁺  : {m₁ m₂ : A ⇀ B} → k ∈ dom m₁ ∪ dom m₂
    --             → Σ (k ∈ dom m₁ ∪ dom m₂) λ k∈′ → (k , ∥ m₁ ∪⁺ m₂ ∥ k∈′) ∈ m₁ ∪⁺ m₂
    -- k×∥∪⁺∥∈∪⁺ {k = k} k∈ with ∈-incl-set k∈
    -- ... | k∈′ , kk∈ = k∈′ , to ∈-map ((k , k∈′) , refl , kk∈)

    -- Actually, we won't use the general statement above; we only need the following
    -- version which picks a particular proof of the fact that `k ∈ dom m₁ ∪ dom m₂`.
    -- In fact, for computing the value, the proof is irrelevant (see property 3 below).

    -- 2. We can obtain the particular proof mentioned in 3. using `∈-incl-set`.
    k×∥∪⁺∥∈∪⁺'  : {m₁ m₂ : A ⇀ B} (k∈ : k ∈ dom m₁ ∪ dom m₂)
                 → (k , ∥ m₁ ∪⁺ m₂ ∥ (∈-incl-set k∈ .proj₁)) ∈ m₁ ∪⁺ m₂
    k×∥∪⁺∥∈∪⁺' {k = k} {m₁} {m₂} k∈ = goal
      where
      k∈′ : k ∈ dom m₁ ∪ dom m₂
      k∈′ = ∈-incl-set k∈ .proj₁  --  <= the particular proof mentioned in 1 above.

      kk∈ : (k , ∈-incl-set k∈ .proj₁) ∈ incl-set (dom m₁ ∪ dom m₂)
      kk∈ = ∈-incl-set k∈ .proj₂

      goal : F[ m₁ , m₂ ] (k , ∈-incl-set k∈ .proj₁) ∈ mapˢ F[ m₁ , m₂ ] (incl-set (dom m₁ ∪ dom m₂))
                                                -- this ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ is `(m₁ ∪⁺ m₂)ˢ`
      goal = to ∈-map ((k , k∈′) , refl , kk∈)

    -- 3. The value associated with a key doesn't depend on the proof of key membership.
    fold-irrelevance : {m₁ m₂ : A ⇀ B} {k∈₁ k∈₂ : k ∈ (dom m₁ ∪ dom m₂)}
                     → ∥ m₁ ∪⁺ m₂ ∥ k∈₁ ≡ ∥ m₁ ∪⁺ m₂ ∥ k∈₂
    fold-irrelevance {k = k} {m₁ = m₁} {m₂} {k∈₁} with k ∈? dom m₁ | k ∈? dom m₂
    ... | yes k∈m₁ | yes k∈m₂ = refl
    ... | yes k∈m₁ | no k∉m₂  = refl
    ... | no k∉m₁  | yes k∈m₂ = refl
    ... | no k∉m₁  | no k∉m₂ with from ∈-∪ k∈₁
    ... | inj₁ k∈m₁ = ⊥-elim (k∉m₁ k∈m₁)
    ... | inj₂ k∈m₂ = ⊥-elim (k∉m₂ k∈m₂)

    -- 4. If `(k , v) ∈ m₁ ∪⁺ m₂`, then there is a particular proof `k∈′` of
    --    `k ∈ dom m₁ ∪ dom m₂` such that `v ≡ ∥ m₁ ∪⁺ m₂ ∥ k∈′`.
    ∪⁺-unique-val  : {m₁ m₂ : A ⇀ B} (k∈ : k ∈ dom m₁ ∪ dom m₂) → (k , v) ∈ m₁ ∪⁺ m₂
                   → v ≡ ∥ m₁ ∪⁺ m₂ ∥ (∈-incl-set k∈ .proj₁)
    ∪⁺-unique-val {k = k} {m₁ = m₁} {m₂} k∈ kv∈ =
      (m₁ ∪⁺ m₂) .proj₂ kv∈ (to ∈-map ((k , ∈-incl-set k∈ .proj₁) , refl , ∈-incl-set k∈ .proj₂))

    -- 5. If `k ∈ dom m₁ ∪ dom m₂`, and `k ∈ dom m₁` and `k ∈ dom m₂`, then there's a
    --    proof `k∈′` of `k ∈ dom m₁ ∪ dom m₂` such that `∥ m₁ ∪⁺ m₂ ∥ k∈′`.
    ∥∪⁺∥≡lu◇lu  :  {m₁ m₂ : A ⇀ B} (k∈ : k ∈ dom m₁ ∪ dom m₂)
                    {k∈m₁ : k ∈ dom m₁} {k∈m₂ : k ∈ dom m₂}
                 →  Σ (k ∈ dom m₁ ∪ dom m₂) λ k∈′ → ∥ m₁ ∪⁺ m₂ ∥ k∈′ ≡ lookupᵐ∈ m₁ k∈m₁ ◇ lookupᵐ∈ m₂ k∈m₂
    ∥∪⁺∥≡lu◇lu {k} {m₁} {m₂} k∈ {k∈m₁} {k∈m₂} with k ∈? dom m₁ | k ∈? dom m₂
    ... | no k∉m₁   | _       = ⊥-elim (k∉m₁ k∈m₁)
    ... | _         | no k∉m₂ = ⊥-elim (k∉m₂ k∈m₂)
    ... | yes k∈m₁′ | yes k∈m₂′ = k∈ , goal
      where
      open ≡-Reasoning
      goal : lookupᵐ∈ m₁ k∈m₁′ ◇ lookupᵐ∈ m₂ k∈m₂′ ≡ lookupᵐ∈ m₁ k∈m₁ ◇ lookupᵐ∈ m₂ k∈m₂
      goal = begin
        lookupᵐ∈ m₁ k∈m₁′ ◇ lookupᵐ∈ m₂ k∈m₂′  ≡⟨ cong (_◇ lookupᵐ∈ m₂ k∈m₂′) (lookupᵐ∈-irrelevance m₁) ⟩
        lookupᵐ∈ m₁ k∈m₁ ◇ lookupᵐ∈ m₂ k∈m₂′   ≡⟨ cong (lookupᵐ∈ m₁ k∈m₁ ◇_ ) (lookupᵐ∈-irrelevance m₂) ⟩
        lookupᵐ∈ m₁ k∈m₁ ◇ lookupᵐ∈ m₂ k∈m₂    ∎

    -- 5.' Again, we won't need the general statement (`∥∪⁺∥≡lu◇lu`), but instead the version below
    --     which picks a particular proof of `k ∈ dom m₁ ∪ dom m₂`.
    ∥∪⁺∥≡lu◇lu'  :  {m₁ m₂ : A ⇀ B} (kv∈ : (k , v) ∈ m₁ ∪⁺ m₂)
                     {k∈m₁ : k ∈ dom m₁} {k∈m₂ : k ∈ dom m₂}
                  →  ∥ m₁ ∪⁺ m₂ ∥ (∈-incl-set (∪⁺-dom∪ kv∈) .proj₁) ≡ lookupᵐ∈ m₁ k∈m₁ ◇ lookupᵐ∈ m₂ k∈m₂
    ∥∪⁺∥≡lu◇lu' kv∈ with ∥∪⁺∥≡lu◇lu (∪⁺-dom∪ kv∈)
    ... | k∈′ , v≡ = trans fold-irrelevance v≡


    ------------------------------------------------------------------------------------------------

    resᶜ-dom∉⁻ : ∀ m {ks}{a : A}{b : B} → (a , b) ∈ (m ∣ ks ᶜ) → (a , b) ∈ m × a ∉ ks
    resᶜ-dom∉⁻ m x = ex-⊆ x , (∈-resᶜ-dom⁻ $ ∈-dom x) .proj₁

    resᶜ-dom∉⁺ : ∀ m {ks}{a : A}{b : B} → (a , b) ∈ m × a ∉ ks → (a , b) ∈ (m ∣ ks ᶜ)
    resᶜ-dom∉⁺ m = to ∈-filter ∘ swap

    deconstruct-∪⁺  :  {m m₁ m₂ : A ⇀ B} {a : A}
                       {a∈₁ : a ∈ dom m ∪ dom m₁}
                       {a∈₂ : a ∈ dom m ∪ dom m₂}
                    →  m₁ ≡ᵐ m₂ → ∥ m ∪⁺ m₁ ∥ a∈₁ ≡ ∥ m ∪⁺ m₂ ∥ a∈₂

    deconstruct-∪⁺ {m} {m₁} {m₂} {a} {a∈₁} m₁≡m₂
      with a ∈? dom m | a ∈? dom m₁ | a ∈? dom m₂
    ... | yes a∈m | yes a∈m₁ | yes a∈m₂ =
      cong (λ (b : B) → lookupᵐ m a ◇ b)
           (proj₂ m₂
             (proj₁ m₁≡m₂ (proj₂ $ from dom∈ a∈m₁))  -- : (a , lookupᵐ m₁ a) ∈ (m₂ ˢ)
             (proj₂ (from dom∈ a∈m₂))                -- : (a , lookupᵐ m₂ a) ∈ (m₂ ˢ)
           )
    ... | no  a∉m | yes a∈m₁ | yes a∈m₂ =
      proj₂ m₂ (proj₁ m₁≡m₂ (proj₂ (from dom∈ a∈m₁))) (proj₂ (from dom∈ a∈m₂))
    ... | yes a∈m | no  a∉m₁ | no a∉m₂ = refl
    ... | _ | yes a∈m₁ | no a∉m₂ = ⊥-elim (a∉m₂ (dom⊆ (proj₁ m₁≡m₂) a∈m₁))
    ... | _ | no  a∉m₁ | yes a∈m₂ = ⊥-elim (a∉m₁ (dom⊆ (proj₂ m₁≡m₂) a∈m₂))
    ... | no  a∉m | no  a∉m₁ | no a∉m₂ with from ∈-∪ a∈₁
    ... | inj₁ a∈m = ⊥-elim (a∉m a∈m)
    ... | inj₂ a∈m₁ = ⊥-elim (a∉m₁ a∈m₁)


    fold-◇-union-comm  :  {m₁ m₂ : A ⇀ B} {a : A}
                          {a∈₁ : a ∈ dom m₁ ∪ dom m₂}
                          {a∈₂ : a ∈ dom m₂ ∪ dom m₁}
                       →  ∥ m₁ ∪⁺ m₂ ∥ (∈-incl-set a∈₁ .proj₁)
                       ≡  ∥ m₂ ∪⁺ m₁ ∥ (∈-incl-set a∈₂ .proj₁)

    fold-◇-union-comm {m₁} {m₂} {a} {a∈₁} with a ∈? dom m₁ | a ∈? dom m₂
    ... | yes a∈m₁ | yes a∈m₂ = ◇comm (lookupᵐ m₁ a) (lookupᵐ m₂ a)
    ... | no  a∉m₁ | yes a∈m₂ = refl
    ... | yes a∈m₁ | no  a∉m₂ = refl
    ... | no  a∉m₁ | no  a∉m₂ with from ∈-∪ a∈₁
    ... | inj₁ a∈m₁ = ⊥-elim (a∉m₁ a∈m₁)
    ... | inj₂ a∈m₂ = ⊥-elim (a∉m₂ a∈m₂)


    ∪⁺-comm-⊆ : {m₁ m₂ : A ⇀ B} → m₁ ∪⁺ m₂ ⊆ m₂ ∪⁺ m₁
    ∪⁺-comm-⊆ {m₁} {m₂} {a} {b} ab∈ with a ∈? dom m₁ | a ∈? dom m₂
    ... | yes a∈m₁ | _ = to ∈-map $ (a , ∈-incl-set a∈˘ .proj₁)
                                  , ×-≡,≡→≡ (refl , b≡) , ∈-incl-set a∈₂ .proj₂
      where
      a∈₂ : a ∈ unions (fromList (dom m₂ ∷ dom m₁ ∷ [])) .proj₁
      a∈₂ = to ∈-unions (dom m₁ , to ∈-fromList (there (here refl)) , a∈m₁)

      a∈˘ : a ∈ dom m₂ ∪ dom m₁
      a∈˘ = to ∈-∪ (inj₂ a∈m₁)

      b≡ : b ≡ fold id id _◇_ (unionThese m₂ m₁ a $ ∈-incl-set a∈˘ .proj₁)
      b≡ = trans (∪⁺-unique-val (to ∈-∪ $ inj₁ a∈m₁) ab∈) fold-◇-union-comm

    ... | no a∉m₁ | yes a∈m₂ = to ∈-map $ (a , ∈-incl-set a∈˘ .proj₁)
                                        , ×-≡,≡→≡ (refl , b≡) , ∈-incl-set a∈₂ .proj₂
      where
      a∈₂ : a ∈ unions (fromList (dom m₂ ∷ dom m₁ ∷ [])) .proj₁
      a∈₂ = to ∈-unions (dom m₂ , to ∈-fromList (here refl) , a∈m₂)

      a∈˘ : a ∈ dom m₂ ∪ dom m₁
      a∈˘ = to ∈-∪ $ inj₁ a∈m₂

      b≡ : b ≡ fold id id _◇_ (unionThese m₂ m₁ a (∈-incl-set a∈˘ .proj₁))
      b≡ = trans (∪⁺-unique-val (to ∈-∪ (inj₂ a∈m₂)) ab∈) fold-◇-union-comm

    ... | no  a∉m₁ | no a∉m₂ with from ∈-∪ (∪⁺-dom∪ ab∈)
    ... | inj₁ a∈m₁ = ⊥-elim (a∉m₁ a∈m₁)
    ... | inj₂ a∈m₂ = ⊥-elim (a∉m₂ a∈m₂)


    ∪⁺-comm : {m₁ m₂ : A ⇀ B} → m₁ ∪⁺ m₂ ≡ᵐ m₂ ∪⁺ m₁
    ∪⁺-comm = ∪⁺-comm-⊆ , ∪⁺-comm-⊆

    ∪⁺-comm-val  :  {m₁ m₂ : A ⇀ B}
                    {k∈m₁₂ : k ∈ dom m₁ ∪ dom m₂}
                    {k∈m₂₁ : k ∈ dom m₂ ∪ dom m₁}
                 →  ∥ m₁ ∪⁺ m₂ ∥ k∈m₁₂ ≡ ∥ m₂ ∪⁺ m₁ ∥ k∈m₂₁
    ∪⁺-comm-val {k = k} {m₁ = m₁}{m₂}{k∈m₁₂}{k∈m₂₁} = (m₁ ∪⁺ m₂) .proj₂ kv∈₁₂ (∪⁺-comm-⊆ kv∈₂₁)
      where
      kv∈₁₂ : (k , ∥ m₁ ∪⁺ m₂ ∥ k∈m₁₂) ∈ m₁ ∪⁺ m₂
      kv∈₁₂ = subst (λ • → (k , •) ∈ m₁ ∪⁺ m₂) fold-irrelevance (k×∥∪⁺∥∈∪⁺' k∈m₁₂)

      kv∈₂₁ : (k , ∥ m₂ ∪⁺ m₁ ∥ k∈m₂₁) ∈ m₂ ∪⁺ m₁
      kv∈₂₁ = subst (λ x → (k , x) ∈ m₂ ∪⁺ m₁) fold-irrelevance (k×∥∪⁺∥∈∪⁺' k∈m₂₁)


    ∪⁺-cong-⊆ˡ : {m m₁ m₂ : A ⇀ B} → m₁ ≡ᵐ m₂ → m ∪⁺ m₁ ⊆ m ∪⁺ m₂
    ∪⁺-cong-⊆ˡ {m}{m₁}{m₂} m₁≡m₂@(m₁⊆m₂ , m₂⊆m₁) {k} {v} kv∈ with from ∈-map kv∈
    ... | (.k , k∈) , refl , s =
      let k∈'' , ∈inclset = ∈-incl-set k∈'
          ≡F : (k , v) ≡ F[ m , m₂ ] (k , k∈'')
          ≡F = ×-≡,≡→≡ (refl , deconstruct-∪⁺ {a∈₁ = k∈} m₁≡m₂)
      in  to (∈-map {f = F[ m , m₂ ]}) ((k , k∈'') , ≡F , ∈inclset)
      where
      a∈-∪dom₁ : k ∈ dom m ∪ dom m₁
      a∈-∪dom₁ = dom∪⁺⊆∪dom (to dom∈ (v , kv∈))

      dom₁⊆dom₂ : dom m₁ ⊆ dom m₂
      dom₁⊆dom₂ = dom⊆ m₁⊆m₂

      k∈' : k ∈ dom m ∪ dom m₂
      k∈' = ∪-cong-⊆ id dom₁⊆dom₂ a∈-∪dom₁

    ∪⁺-cong-l : {m : A ⇀ B} → (m ∪⁺_ ) Preserves _≡ᵐ_ ⟶ _≡ᵐ_
    ∪⁺-cong-l m₁≡m₂@(m₁⊆m₂ , m₂⊆m₁) = (∪⁺-cong-⊆ˡ m₁≡m₂) , ∪⁺-cong-⊆ˡ (m₂⊆m₁ , m₁⊆m₂)

    ∪⁺-cong-r : {m : A ⇀ B} → ( _∪⁺ m) Preserves _≡ᵐ_ ⟶ _≡ᵐ_
    ∪⁺-cong-r m₁≡m₂ .proj₁ kv∈m₁m = proj₁ ∪⁺-comm (∪⁺-cong-⊆ˡ m₁≡m₂ (proj₁ ∪⁺-comm kv∈m₁m))
    ∪⁺-cong-r m₁≡m₂@(m₁⊆m₂ , m₂⊆m₁) .proj₂ kv∈m₂m =
      proj₁ ∪⁺-comm (∪⁺-cong-⊆ˡ (m₂⊆m₁ , m₁⊆m₂) (proj₁ ∪⁺-comm kv∈m₂m))

    ∪⁺-dom-id : (m : A ⇀ B) → dom m ≡ᵉ dom m ∪ dom (∅{A ⇀ B})
    ∪⁺-dom-id m = begin
      dom m ≈˘⟨ ∪-identityʳ (dom m) ⟩
      dom m ∪ ∅ ≈˘⟨ ∪-cong ≡ᵉ.refl dom∅ ⟩
      dom m ∪ dom (∅{A ⇀ B})
      ∎
      where
      open SetoidReasoning (≡ᵉ-Setoid{A})
      module ≡ᵉ = IsEquivalence (≡ᵉ-isEquivalence {A})

    ∪⁺-id-dom∈ :  (m : A ⇀ B) → k ∈ dom m  ⇔  k ∈ dom m ∪ dom (∅{A ⇀ B})
    ∪⁺-id-dom∈ m = mk⇔ (∪⁺-dom-id m .proj₁) (∪⁺-dom-id m .proj₂)

    ∪⁺-id-lemma  :  (m : A ⇀ B)
                    (k∈m : k ∈ dom m)
                    (k∈ : k ∈ dom m ∪ dom (∅{A ⇀ B}))
                 →  lookupᵐ∈ m k∈m ≡ ∥ m ∪⁺ ∅{A ⇀ B} ∥ k∈

    ∪⁺-id-lemma {k} m k∈domm k∈domm∪ with k ∈? dom m | k ∈? dom (∅{A ⇀ B})
    ... | _ | yes  k∈∅ = ⊥-elim (⊥-elim (∉-dom∅ k∈∅))
    ... | no  k∉m | no  k∉∅ = case from ∈-∪ k∈domm∪ of λ where
      (inj₁ k∈m) → ⊥-elim (k∉m k∈m)
      (inj₂ k∈∅) → ⊥-elim (k∉∅ k∈∅)
    ... | yes k∈m | no  k∉∅ with from ∈-map k∈domm
    ... | (.k , v) , refl , kv∈m = m .proj₂ kv∈m (∈-lookupᵐ∈ m k∈m)
                                  -- goal : v ≡ lookupᵐ∈ m k∈m --

    ∪⁺-id-r : (m : A ⇀ B) → m ∪⁺ ∅{A ⇀ B} ≡ᵐ m
    ∪⁺-id-r m .proj₁ {(k , v)} kv∈m∅ with from ∈-map kv∈m∅
    ... | (.k , k∈) , refl , snd = subst  (λ • → (k , •) ∈ m)
                                          (∪⁺-id-lemma m (from (∪⁺-id-dom∈ m) k∈) k∈)
                                          (∈-lookupᵐ∈ m $ from (∪⁺-id-dom∈ m) k∈)

    ∪⁺-id-r m .proj₂ {(k , v)} kv∈m with to dom∈ (v , kv∈m)
    ... | k∈m =
      subst (λ • → (k , •) ∈ m ∪⁺ ∅{A ⇀ B}) (trans lu≡ v≡) (k×∥∪⁺∥∈∪⁺' k∈)
      where
      k∈ : k ∈ dom m ∪ dom (∅{A ⇀ B})
      k∈ = to (∪⁺-id-dom∈ m) k∈m

      lu≡ : ∥ m ∪⁺ (∅{A ⇀ B}) ∥ (∈-incl-set k∈ .proj₁) ≡ lookupᵐ∈ m (∈-incl-set k∈m .proj₁)
      lu≡ = sym $ ∪⁺-id-lemma m (∈-incl-set k∈m .proj₁) (∈-incl-set k∈ .proj₁)

      v≡ : lookupᵐ∈ m (∈-incl-set k∈m .proj₁) ≡ v
      v≡ = sym $ m .proj₂ kv∈m (∈-lookupᵐ∈ m (∈-incl-set k∈m .proj₁))

    restrict-cong : (m₁ m₂ : A ⇀ B) {ks : ℙ A} → m₁ ≡ᵐ m₂ → (m₁ ∣ ks ᶜ) ≡ᵐ (m₂ ∣ ks ᶜ)
    restrict-cong m₁ m₂ (m₁⊆m₂ , _) .proj₁ ab∈ with resᶜ-dom∉⁻ m₁ ab∈
    ... | ab∈ , a∉ = resᶜ-dom∉⁺ m₂ (m₁⊆m₂ ab∈ , a∉)
    restrict-cong m₁ m₂ (_ , m₂⊆m₁) .proj₂ ab∈ with resᶜ-dom∉⁻ m₂ ab∈
    ... | ab∈ , a∉ = resᶜ-dom∉⁺ m₁ (m₂⊆m₁ ab∈ , a∉)


  module _ {P : A → Type} ⦃ _ : P ⁇¹ ⦄ where

    P′ : A × B → Type
    P′ (k , _) = P k

    P→P′ : P k → ∀ b → P′ (k , b)
    P→P′ = λ z _ → z

    ∈-dom-filter-P : (m : A ⇀ B) → k ∈ dom (filterᵐ P′ m) → P k
    ∈-dom-filter-P _ k∈Pm = ∈-filter .from (dom∈ .from k∈Pm .proj₂) .proj₁

    ∈-dom-filter-dom : (m : A ⇀ B) → k ∈ dom (filterᵐ P′ m) → k ∈ dom m
    ∈-dom-filter-dom m k∈domf with from dom∈ k∈domf
    ... | b , kb∈filter = to dom∈ (b , proj₂ ((from ∈-filter) kb∈filter))

    dom-filter-⊆ : (m : A ⇀ B) → dom (filterᵐ P′ m) ⊆ dom m
    dom-filter-⊆ m k∈Pm = dom∈ .to (_ , filter-⊆ (dom∈ .from k∈Pm .proj₂))

    ∈-dom-filterˡ : (m : A ⇀ B) → k ∈ dom (filterᵐ P′ m) → P k × k ∈ dom m
    ∈-dom-filterˡ m h = ∈-dom-filter-P m h , ∈-dom-filter-dom m h

    ∈-dom-filterʳ : (m : A ⇀ B) → P k × k ∈ dom m → k ∈ dom (filterᵐ P′ m)
    ∈-dom-filterʳ m (pk , k∈) = dom∈ .to ( (from dom∈ k∈) .proj₁
                                         , to ∈-filter (pk , (from dom∈ k∈) .proj₂ ) )

    filterᵐ-∈ : (m : A ⇀ B) {k : A} {v : B} → P k → (k , v) ∈ m → (k , v) ∈ filterᵐ P′ m
    filterᵐ-∈ m = curry $ to ∈-filter

    cong-filterᵐ : (m₁ m₂ : A ⇀ B) → m₁ ≡ᵐ m₂ → filterᵐ P′ m₁ ≡ᵐ filterᵐ P′ m₂
    cong-filterᵐ m₁ m₂ eq .proj₁ ∈Pm₁ = filterᵐ-∈ m₂ (∈-dom-filterˡ m₁ (∈-dom ∈Pm₁) .proj₁) (eq .proj₁ (∈-filter .from ∈Pm₁ .proj₂))
    cong-filterᵐ m₁ m₂ eq .proj₂ ∈Pm₂ = filterᵐ-∈ m₁ (∈-dom-filterˡ m₂ (∈-dom ∈Pm₂) .proj₁) (eq .proj₂ (∈-filter .from ∈Pm₂ .proj₂))

    ∪⁺-filter-P′ : (m₁ m₂ : A ⇀ B) → (k , v) ∈ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂ → P′ (k , v)
    ∪⁺-filter-P′ {k = k}{v} m₁ m₂ kv∈ with (from ∈-∪ (∪⁺-dom∪ kv∈))
    ... | inj₁ k∈₁ = ∈-dom-filterˡ m₁ k∈₁ .proj₁
    ... | inj₂ k∈₂ = ∈-dom-filterˡ m₂ k∈₂ .proj₁

    lookup≡lookup-filter  : (m : A ⇀ B) (k∈ : k ∈ dom m) (k∈′ : k ∈ dom (filterᵐ P′ m))
                          → lookupᵐ∈ m k∈ ≡ lookupᵐ∈ (filterᵐ P′ m) k∈′
    lookup≡lookup-filter m k∈ k∈′ =
      (m .proj₂) (∈-lookupᵐ∈ m k∈) (proj₂ (from ∈-filter (∈-lookupᵐ∈ (filterᵐ P′ m) k∈′)))

    ∈-∪⁺-l'  : {m₁ m₂ : A ⇀ B} {k∈m₁ : k ∈ dom m₁} {k∈m₁m₂ : k ∈ dom m₁ ∪ dom m₂}
             → (k , v) ∈ m₁ ∪⁺ m₂ → k ∉ dom m₂
             → ∥ m₁ ∪⁺ m₂ ∥ (∈-incl-set k∈m₁m₂ .proj₁) ≡ lookupᵐ∈ m₁ k∈m₁
    ∈-∪⁺-l' {k = k} {m₁ = m₁} {m₂} {k∈m₁} {k∈m₁m₂} kv∈m₁m₂ k∉m₂ with k ∈? dom m₁ | k ∈? dom m₂
    ... | _ | yes k∈₂ = ⊥-elim (k∉m₂ k∈₂)
    ... | no k∉₁ | _ = ⊥-elim (k∉₁ k∈m₁)
    ... | yes k∈₁ | no k∉₂ with from ∈-map k∈m₁
    ... | (.k , v) , refl , kv∈m₁ = m₁ .proj₂ (∈-lookupᵐ∈ m₁ k∈₁) kv∈m₁

    ∈-∪⁺-l  : {m₁ m₂ : A ⇀ B} (k∈m₁ : k ∈ dom m₁)
            → (k , v) ∈ m₁ ∪⁺ m₂ → k ∉ dom m₂
            → v ≡ lookupᵐ∈ m₁ k∈m₁
    ∈-∪⁺-l k∈m₁ kv∈₁₂ k∉m₂ = trans (∪⁺-unique-val (∪⁺-dom∪ kv∈₁₂) kv∈₁₂) (∈-∪⁺-l' kv∈₁₂ k∉m₂)


    ∪⁺-filter  : (m₁ m₂ : A ⇀ B) {a : A} {b : B}
               → (a , b) ∈ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂
               → a ∈ dom m₁ → a ∉ dom m₂ → (a , b) ∈ filterᵐ P′ m₁
    ∪⁺-filter m₁ m₂ {a} {b} ab∈' a∈ a∉ =
      subst (λ • → (a , •) ∈ filterᵐ P′ m₁) (sym $ ∈-∪⁺-l a∈f₁ ab∈' a∉f₂)
                                            (from dom∈ a∈f₁ .proj₂)
      where
      a∈f₁ : a ∈ dom (filterᵐ P′ m₁)
      a∈f₁ = ∈-dom-filterʳ m₁ (∪⁺-filter-P′ m₁ m₂ ab∈' , a∈)

      a∉f₂ : a ∉ dom (filterᵐ P′ m₂)
      a∉f₂ = a∉ ∘ (∈-dom-filter-dom m₂)

    ∪⁺-filter-lookup≡  : ∀ (m₁ m₂ : A ⇀ B) {a : A} {b : B}
                       → (a , b) ∈ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂
                       → (a∈ : a ∈ dom m₁) → a ∉ dom m₂
                       → b ≡ lookupᵐ∈ m₁ a∈
    ∪⁺-filter-lookup≡ m₁ m₂ {a} {b} ab∈' a∈ a∉ =
      proj₂ m₁ (from ∈-filter (∪⁺-filter m₁ m₂ ab∈' a∈ a∉) .proj₂) (from dom∈ a∈ .proj₂)

    ∈-∪⁺-filterˡ  : {m₁ m₂ : A ⇀ B} → (k , v) ∈ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂
                  → (k∈∪dom : k ∈ dom m₁ ∪ dom m₂) → k ∈ dom (m₁ ∪⁺ m₂)
                  → These (k ∈ dom(filterᵐ P′ m₁)) (k ∈ dom(filterᵐ P′ m₂))
                  → v ≡ ∥ m₁ ∪⁺ m₂ ∥ k∈∪dom

    ∈-∪⁺-filterˡ {k = k} {v} {m₁}{m₂} kv∈′ k∈∪dom k∈dom∪⁺ (this k∈m₁′) with k ∈? dom m₁ | k ∈? dom m₂
    ... | no ∉₁ | _ = ⊥-elim $ ∉₁ $ to dom∈ ( from dom∈ k∈m₁′ .proj₁
                                            , from ∈-filter (proj₂ $ from dom∈ k∈m₁′) .proj₂ )
    ... | yes ∈₁ | no  ∉₂ = trans (∪⁺-filter-lookup≡ m₁ m₂ kv∈′ ∈₁ ∉₂) (lookupᵐ∈≡ m₁)
    ... | yes ∈₁ | yes ∈₂ = begin
      v                                         ≡⟨ ∪⁺-unique-val (∪⁺-dom∪ kv∈′) kv∈′ ⟩
      ∥ m₁′ ∪⁺ m₂′ ∥ _                          ≡⟨ ∥∪⁺∥≡lu◇lu' kv∈′ ⟩
      lookupᵐ∈ m₁′ k∈m₁′ ◇ lookupᵐ∈ m₂′ k∈m₂′   ≡˘⟨ cong (lookupᵐ∈ m₁′ k∈m₁′ ◇_)
                                                         (lookup≡lookup-filter m₂ ∈₂ k∈m₂′) ⟩
      lookupᵐ∈ m₁′ k∈m₁′ ◇ lookupᵐ∈ m₂ ∈₂       ≡˘⟨ cong (_◇ lookupᵐ∈ m₂ ∈₂)
                                                         (lookup≡lookup-filter m₁ ∈₁ k∈m₁′) ⟩
      lookupᵐ∈ m₁ ∈₁ ◇ lookupᵐ∈ m₂ ∈₂           ∎
        where
        open ≡-Reasoning
        m₁′ m₂′ : A ⇀ B
        m₁′ = filterᵐ P′ m₁
        m₂′ = filterᵐ P′ m₂

        k∈m₂′ : k ∈ dom (filterᵐ P′ m₂)
        k∈m₂′ = ∈-dom-filterʳ m₂ (proj₁ (∈-dom-filterˡ m₁ k∈m₁′) , ∈₂)

    ∈-∪⁺-filterˡ {k = k} {v = v} {m₁ = m₁} {m₂} kv∈′ k∈∪dom₁₂ k∈dom∪₁₂ (that k∈m₂′)
      = trans v≡m₂m₁ ∪⁺-comm-val
        where
        v≡m₂m₁ : v ≡ ∥ m₂ ∪⁺ m₁ ∥ _
        v≡m₂m₁ = ∈-∪⁺-filterˡ (∪⁺-comm-⊆ kv∈′)
                              (proj₁ (∪-comm (dom m₁) (dom m₂)) k∈∪dom₁₂)
                              (dom⊆ ∪⁺-comm-⊆ k∈dom∪₁₂) (this k∈m₂′)

    ∈-∪⁺-filterˡ {k = k} {v = v} {m₁ = m₁} {m₂} kv∈′ k∈∪dom k∈dom∪⁺ (these k∈m₁′ k∈m₂′)
      with k ∈? dom m₁ | k ∈? dom m₂
    ... | no ∉₁ | _ = ⊥-elim $ ∉₁ $ to dom∈ ( from dom∈ k∈m₁′ .proj₁
                                            , from ∈-filter (proj₂ $ from dom∈ k∈m₁′) .proj₂ )
    ... | yes ∈₁ | no  ∉₂ = trans (∪⁺-filter-lookup≡ m₁ m₂ kv∈′ ∈₁ ∉₂) (lookupᵐ∈≡ m₁)
    ... | yes ∈₁ | yes ∈₂ = let open ≡-Reasoning; m₁′ = filterᵐ P′ m₁; m₂′ = filterᵐ P′ m₂ in
      begin
      v                                    ≡⟨ ∪⁺-unique-val (∪⁺-dom∪ kv∈′) kv∈′ ⟩
      ∥ m₁′ ∪⁺ m₂′ ∥ _                     ≡⟨ ∥∪⁺∥≡lu◇lu' kv∈′ ⟩
      lookupᵐ∈ m₁′ _ ◇ lookupᵐ∈ m₂′ k∈m₂′  ≡˘⟨ cong (lookupᵐ∈ m₁′ _ ◇_) (lookup≡lookup-filter m₂ ∈₂ _) ⟩
      lookupᵐ∈ m₁′ k∈m₁′ ◇ lookupᵐ∈ m₂ ∈₂  ≡˘⟨ cong (_◇ lookupᵐ∈ m₂ ∈₂) (lookup≡lookup-filter m₁ ∈₁ _) ⟩
      lookupᵐ∈ m₁ ∈₁ ◇ lookupᵐ∈ m₂ ∈₂      ∎


    opaque
      open Equivalence

      --------------------------------------------------------------------------------------------------
      -- filterᵐ-∪⁺-distr  -----------------------------------------------------------------------------
      -- Note: this property only holds because P′ is not looking at the value.
      -- Counter-example if it does look at the value:
      -- Suppose `m₁ˢ = m₂ˢ = {(0, 1)}`, `P′ (0, 1)`, and `¬ P′ (0, 2)`.
      -- Then `m₁ ∪⁺ m₂ ≡ {(0, 2)}` so (lhs) `filterᵐ P′ (m₁ ∪⁺ m₂)` is empty,
      -- but `(filterᵐ P′ m₁)ˢ ≡ (filterᵐ P′ m₂)ˢ = {(0, 1)}` so (rhs) `filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂` contains {(0, 2)}.

      filterᵐ-∪⁺-distr-⊇ : (m₁ m₂ : A ⇀ B) → filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂ ⊆ filterᵐ P′ (m₁ ∪⁺ m₂)
      filterᵐ-∪⁺-distr-⊇ m₁ m₂ {k} {v} kv∈Pm₁Pm₂ =
        case ¿ P k ¿ of λ where
          (yes pk) → yes-case pk
          (no ¬pk) → ⊥-elim (¬pk ([ ∈-dom-filter-P m₁ , ∈-dom-filter-P m₂ ]′ k∈Pm₁∨k∈Pm₂))
        where
          open ≡-Reasoning
          k∈Pm₁∨k∈Pm₂ : k ∈ dom (filterᵐ P′ m₁) ⊎ k ∈ dom (filterᵐ P′ m₂)
          k∈Pm₁∨k∈Pm₂ = ∈-∪ .from (dom∪⁺⊆∪dom (∈-map′ kv∈Pm₁Pm₂))

          k∈Pm₁⊕k∈Pm₂ : These (k ∈ dom (filterᵐ P′ m₁)) (k ∈ dom (filterᵐ P′ m₂))
          k∈Pm₁⊕k∈Pm₂ with k ∈? dom (filterᵐ P′ m₁) | k ∈? dom (filterᵐ P′ m₂) | k∈Pm₁∨k∈Pm₂
          ... | yes ∈₁ | yes ∈₂ | _       = these ∈₁ ∈₂
          ... | yes ∈₁ | no  _  | _       = this ∈₁
          ... | no  _  | yes ∈₂ | _       = that ∈₂
          ... | no  ∉₁ | no  _  | inj₁ ∈₁ = ⊥-elim (∉₁ ∈₁)
          ... | no  _  | no  ∉₂ | inj₂ ∈₂ = ⊥-elim (∉₂ ∈₂)

          yes-case : P k → (k , v) ∈ filterᵐ P′ (m₁ ∪⁺ m₂)
          yes-case pk = ∈-filter .to (pk , kv∈m₁m₂)
            where
              k∈m₁∨k∈m₂ : k ∈ dom m₁ ⊎ k ∈ dom m₂
              k∈m₁∨k∈m₂ = map-⊎ (dom-filter-⊆ m₁) (dom-filter-⊆ m₂) k∈Pm₁∨k∈Pm₂

              k∈m₁m₂ : k ∈ dom m₁ ∪ dom m₂
              k∈m₁m₂ = ∈-∪ .to k∈m₁∨k∈m₂

              k∈m₁m₂⁺ : k ∈ dom (m₁ ∪⁺ m₂)
              k∈m₁m₂⁺ = ∪dom⊆dom∪⁺ k∈m₁m₂

              [kv′∈m₁m₂] : Σ (k ∈ dom m₁ ∪ dom m₂) (λ k∈m₁m₂′ → (k , ∥ m₁ ∪⁺ m₂ ∥ k∈m₁m₂′) ∈ m₁ ∪⁺ m₂)
              [kv′∈m₁m₂] = _ , ∈-map′ (∈-incl-set k∈m₁m₂ .proj₂)

              k∈m₁m₂′ : k ∈ dom m₁ ∪ dom m₂
              k∈m₁m₂′  = [kv′∈m₁m₂] .proj₁

              k∈m₁∪⁺m₂ : k ∈ dom (m₁ ∪⁺ m₂)
              k∈m₁∪⁺m₂  = ∪dom⊆dom∪⁺ k∈m₁m₂′

              v′ : B
              v′ = ∥ m₁ ∪⁺ m₂ ∥ k∈m₁m₂′

              kv′∈m₁m₂ : (k , v′) ∈ m₁ ∪⁺ m₂
              kv′∈m₁m₂ = [kv′∈m₁m₂] .proj₂

              v=v′ : v ≡ v′
              v=v′ = ∈-∪⁺-filterˡ kv∈Pm₁Pm₂ k∈m₁m₂′ k∈m₁∪⁺m₂ k∈Pm₁⊕k∈Pm₂

              kv∈m₁m₂ : (k , v) ∈ m₁ ∪⁺ m₂
              kv∈m₁m₂ = subst (λ • → (k , •) ∈ m₁ ∪⁺ m₂) (sym v=v′) kv′∈m₁m₂

      filterᵐ-∪⁺-distr-⊆ : (m₁ m₂ : A ⇀ B) → filterᵐ P′ (m₁ ∪⁺ m₂) ⊆ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂
      filterᵐ-∪⁺-distr-⊆ m₁ m₂ {k} {v} kv∈Pm₁m₂ with from ∈-filter kv∈Pm₁m₂
      ... | Pkv , kv∈ with k ∈? dom m₁ | k ∈? dom m₂
      ... | yes k∈₁ | yes k∈₂ =
        subst (λ • → (k , •) ∈ m₁′ ∪⁺ m₂′) ((m₁ ∪⁺ m₂) .proj₂ kb∈ kv∈) (∃b .proj₂)
          where
          open ≡-Reasoning
          m₁′ m₂′ : A ⇀ B; m₁′ = filterᵐ P′ m₁; m₂′ = filterᵐ P′ m₂

          k∈∪dom′ : k ∈ dom m₁′ ∪ dom m₂′
          k∈∪dom′ = to ∈-∪ $ inj₁ (∈-dom-filterʳ m₁ (Pkv , k∈₁))

          ∃b : Σ B λ • → (k , •) ∈ m₁′ ∪⁺ m₂′
          ∃b = ∥ m₁′ ∪⁺ m₂′ ∥ (∈-incl-set k∈∪dom′ .proj₁) , k×∥∪⁺∥∈∪⁺' k∈∪dom′

          b : B
          b = ∃b .proj₁

          kb∈′ : (k , b) ∈ filterᵐ P′ (m₁ ∪⁺ m₂)
          kb∈′ = filterᵐ-∪⁺-distr-⊇ m₁ m₂ (∃b .proj₂)

          kb∈ : (k , b) ∈ m₁ ∪⁺ m₂
          kb∈ = (from ∈-filter kb∈′) .proj₂

      ... | no k∉₁ | yes k∈₂ =
        subst (λ • → (k , •) ∈ m₁′ ∪⁺ m₂′) ((m₁ ∪⁺ m₂) .proj₂ kb∈ kv∈) (∃b .proj₂)
          where
          open ≡-Reasoning
          m₁′ m₂′ : A ⇀ B; m₁′ = filterᵐ P′ m₁; m₂′ = filterᵐ P′ m₂

          k∈∪dom′ : k ∈ dom m₁′ ∪ dom m₂′
          k∈∪dom′ = to ∈-∪ $ inj₂ (∈-dom-filterʳ m₂ (Pkv , k∈₂))

          ∃b : Σ B λ • → (k , •) ∈ m₁′ ∪⁺ m₂′
          ∃b = ∥ m₁′ ∪⁺ m₂′ ∥ (∈-incl-set k∈∪dom′ .proj₁) , k×∥∪⁺∥∈∪⁺' k∈∪dom′

          b : B
          b = ∃b .proj₁

          kb∈′ : (k , b) ∈ filterᵐ P′ (m₁ ∪⁺ m₂)
          kb∈′ = filterᵐ-∪⁺-distr-⊇ m₁ m₂ (∃b .proj₂)

          kb∈ : (k , b) ∈ m₁ ∪⁺ m₂
          kb∈ = (from ∈-filter kb∈′) .proj₂


      ... | yes k∈₁ | no k∉₂ =
        subst (λ • → (k , •) ∈ m₁′ ∪⁺ m₂′) ((m₁ ∪⁺ m₂) .proj₂ kb∈ kv∈) (∃b .proj₂)
          where
          open ≡-Reasoning
          m₁′ m₂′ : A ⇀ B; m₁′ = filterᵐ P′ m₁; m₂′ = filterᵐ P′ m₂

          k∈∪dom′ : k ∈ dom m₁′ ∪ dom m₂′
          k∈∪dom′ = to ∈-∪ $ inj₁ (∈-dom-filterʳ m₁ (Pkv , k∈₁))

          ∃b : Σ B λ • → (k , •) ∈ m₁′ ∪⁺ m₂′
          ∃b = ∥ m₁′ ∪⁺ m₂′ ∥ (∈-incl-set k∈∪dom′ .proj₁) , k×∥∪⁺∥∈∪⁺' k∈∪dom′

          b : B
          b = ∃b .proj₁

          kb∈′ : (k , b) ∈ filterᵐ P′ (m₁ ∪⁺ m₂)
          kb∈′ = filterᵐ-∪⁺-distr-⊇ m₁ m₂ (∃b .proj₂)

          kb∈ : (k , b) ∈ m₁ ∪⁺ m₂
          kb∈ = (from ∈-filter kb∈′) .proj₂

      ... | no k∉₁ | no k∉₂ with from ∈-∪ (∪⁺-dom∪ kv∈)
      ... | inj₁ k∈₁ = ⊥-elim (k∉₁ k∈₁)
      ... | inj₂ k∈₂ = ⊥-elim (k∉₂ k∈₂)


      -- MAIN LEMMA --
      filterᵐ-∪⁺-distr : (m₁ m₂ : A ⇀ B) → filterᵐ P′ (m₁ ∪⁺ m₂) ≡ᵐ filterᵐ P′ m₁ ∪⁺ filterᵐ P′ m₂
      filterᵐ-∪⁺-distr m₁ m₂ = filterᵐ-∪⁺-distr-⊆ m₁ m₂ , filterᵐ-∪⁺-distr-⊇ m₁ m₂


      filterᵐ-singleton-true : P k → filterᵐ P′ ❴ k , v ❵ ≡ᵐ ❴ k , v ❵
      filterᵐ-singleton-true p .proj₁ = proj₂ ∘ (from ∈-filter)
      filterᵐ-singleton-true {k}{v} p .proj₂ {a} x = to ∈-filter (subst P′ (sym (from ∈-singleton x)) p , x)

      filterᵐ-restrict : ∀ m {ks} → filterᵐ P′ (m ∣ ks ᶜ) ≡ᵐ filterᵐ P′ m ∣ ks ᶜ
      filterᵐ-restrict m {ks} .proj₁ {a , b} h with from ∈-filter h
      ... | Pa , ab∈m∖ks with resᶜ-dom∉⁻ m ab∈m∖ks
      ... | ab∈m , a∉ks = resᶜ-dom∉⁺ (filterᵐ P′ m) (to ∈-filter (Pa , ab∈m) , a∉ks)
      filterᵐ-restrict m {ks} .proj₂ {a , b} h with resᶜ-dom∉⁻ (filterᵐ P′ m) h
      ... | ab∈m′ , a∉ks = to ∈-filter (from ∈-filter ab∈m′ .proj₁
                                       , resᶜ-dom∉⁺ m (from ∈-filter ab∈m′ .proj₂ , a∉ks))

      ∈-filter-res- : {x : A × B} (m : A ⇀ B) → x ∈ filterᵐ P′ m ∣ ❴ k ❵ → P′ x × ∃[ b ] x ≡ (k , b)
      ∈-filter-res- m x∈ = proj₁ (from ∈-filter $ res-⊆ x∈) , res-singleton''{m = filterᵐ P′ m} x∈

      module Eq = IsEquivalence (≡ᵉ-isEquivalence {Σ A (λ x → B)})
      open SetoidReasoning (≡ᵉ-Setoid{Σ A (λ x → B)})

      restrict-singleton-filterᵐ-false : ∀ m → ¬ P k → filterᵐ P′ m ∣ ❴ k ❵ ᶜ ≡ᵐ filterᵐ P′ m
      restrict-singleton-filterᵐ-false {k} m ¬p = Eq.sym $
        begin
        filterᵐ P′ m ˢ                                        ≈⟨ Eq.sym (res-ex-∪ Dec-∈-singleton) ⟩
        (filterᵐ P′ m ∣ ❴ k ❵) ˢ ∪ (filterᵐ P′ m ∣ ❴ k ❵ ᶜ)ˢ  ≈⟨ ∪-cong ¬P→res-∅ Eq.refl ⟩
        ∅ ∪ (filterᵐ P′ m ∣ ❴ k ❵ ᶜ) ˢ                        ≈⟨ ∪-identityˡ _ ⟩
        (filterᵐ P′ m ∣ ❴ k ❵ ᶜ) ˢ                            ∎
          where
          ¬P→res-∅ :  (filterᵐ P′ m ∣ ❴ k ❵)ˢ ≡ᵉ ∅
          ¬P→res-∅ .proj₁ {a} x with ∈-filter-res- m x
          ... | px , b , refl = ⊥-elim (¬p px)
          ¬P→res-∅ .proj₂ = ⊥-elim ∘ ∉-∅

    opaque

      lem-add-included : P k → filterᵐ P′ (m ∪⁺ ❴ k , v ❵) ≡ᵐ filterᵐ P′ m ∪⁺ ❴ k , v ❵
      lem-add-included  p =
        filterᵐ-∪⁺-distr _ _ ⟨≈⟩ ∪⁺-cong-l (filterᵐ-singleton-true p)

    opaque
      unfolding to-sp

      ≡-sp-∘ : sp-∘ (to-sp P) proj₁ ≡ to-sp P′
      ≡-sp-∘ = refl

      lem-add-excluded : {m : A ⇀ B} → ¬ P k → filterᵐ P′ (m ∪⁺ ❴ k , v ❵ᵐ) ≡ᵐ filterᵐ P′ m
      lem-add-excluded {k = k} {v = v} {m = m} p = begin
        filterᵐ P′ (m ∪⁺ ❴ k , v ❵ᵐ) ˢ
            ≈⟨ filterᵐ-∪⁺-distr m ❴ k , v ❵ ⟩
        (filterᵐ P′ m ∪⁺ filterᵐ P′ ❴ k , v ❵) ˢ
            ≈⟨ ∪⁺-cong-l $ filterᵐ-singleton-false (to-sp P) p ⟩
        (filterᵐ P′ m ∪⁺ ∅ᵐ) ˢ
            ≈⟨ ∪⁺-id-r _ ⟩
        filterᵐ P′ m ˢ
        ∎

    opaque

      lem-del-excluded : ∀ m → ¬ P k → filterᵐ P′ (m ∣ ❴ k ❵ ᶜ) ≡ᵐ filterᵐ P′ m
      lem-del-excluded m ¬p = filterᵐ-restrict m ⟨≈⟩ restrict-singleton-filterᵐ-false m ¬p


-- Corestriction

-- Corestricting a map away from a set `X` of values: `(m ∣^ X ᶜ) ˢ` is `m ˢ` filtered
-- by `(_∉ X) ∘ proj₂`, so every surviving pair is a pair of `m` whose value avoids `X`.
-- The map `m` is an explicit argument because it cannot be recovered by unification:
-- `_∣^_ᶜ` goes through `⊆-map`, which mentions `m` only as `m ˢ` (i.e., `proj₁ m`).
coex-∈⁻ : {A B : Type} ⦃ _ : DecEq B ⦄ (m : A ⇀ B) {X : ℙ B} {a : A} {b : B}
  → (a , b) ∈ (m ∣^ X ᶜ) ˢ → b ∉ X × (a , b) ∈ (m ˢ)
coex-∈⁻ m = from ∈-filter


-- A left-biased union never drops a key of its right operand.  A key that `m` also
-- binds is taken from `m`; a key that `m` does not bind survives the filter that
-- `_∪ˡ_` applies to `m'`.  Either way the key stays in the domain.
dom-∪ˡ-⊇ʳ : {A B : Type} ⦃ _ : DecEq A ⦄ (m m' : A ⇀ B) → dom m' ⊆ dom (m ∪ˡ m')
dom-∪ˡ-⊇ʳ m m' {a} a∈dom' with a ∈? dom m
... | yes a∈dom =
  to dom∈  ( from dom∈ a∈dom .proj₁
           , Properties.∈-∪⁺ (inj₁ (from dom∈ a∈dom .proj₂)))
... | no a∉dom =
  to dom∈  ( from dom∈ a∈dom' .proj₁
           , Properties.∈-∪⁺ (inj₂ (to ∈-filter (a∉dom , from dom∈ a∈dom' .proj₂))))

-- Two consequences, phrased so that the map whose keys are preserved is the explicit
-- argument: it is the one a caller can name, whereas the overriding map generally is
-- not (it sits under `proj₁`, so unification cannot recover it from the goal).
dom-insert-⊇ : {A B : Type} ⦃ _ : DecEq A ⦄ (m : A ⇀ B) {k : A} {v : B}
  → dom m ⊆ dom (insert m k v)
dom-insert-⊇ m {k} {v} = dom-∪ˡ-⊇ʳ ❴ k , v ❵ m

dom-mapValueRestricted-⊇ : {A B : Type} ⦃ _ : DecEq A ⦄ (m : A ⇀ B)
  {f : B → B} {X : ℙ A} → dom m ⊆ dom (mapValueRestricted f m X)
dom-mapValueRestricted-⊇ m {f} {X} = dom-∪ˡ-⊇ʳ (mapValues f (m ∣ X)) m


-- Map lemmas: lookup after insert

-- Looking up a freshly inserted key returns the inserted value.
-- Since `insert m k v = ❴ k , v ❵ᵐ ∪ˡ m` (singleton on the left),
-- `(k , v)` is in the inserted map, and `∈⇒lookup≡just` reads it back.
lookupᵐ?-insert : ∀ {A B : Type} ⦃ _ : DecEq A ⦄ (m : A ⇀ B) (k : A) (v : B)
  → lookupᵐ? (insert m k v) k ≡ just v
lookupᵐ?-insert m k v =
  ∈⇒lookup≡just (insert m k v) k (Properties.∈-∪⁺ (inj₁ (Equivalence.to ∈-singleton refl)))

-- Inserting at a *different* key preserves membership in both directions (`insert` is a
-- left-biased union with the singleton `❴ k₀ , v₀ ❵ᵐ`, which only touches the key `k₀`).
∈-insert-≢ : ∀ {A B : Type} ⦃ _ : DecEq A ⦄ {m : A ⇀ B} {k₀ k : A} {v₀ y : B}
  → k₀ ≢ k → (k , y) ∈ m ˢ → (k , y) ∈ (insert m k₀ v₀) ˢ
∈-insert-≢ {k₀ = k₀} {k} ne ky∈m =
  Properties.∈-∪⁺ (inj₂ (Equivalence.to ∈-filter
    ((λ k∈ → ne (sym (cong proj₁ (Equivalence.from ∈-singleton (proj₂ (Equivalence.from dom∈ k∈)))))) , ky∈m)))

∈-insert-≢⁻ : ∀ {A B : Type} ⦃ _ : DecEq A ⦄ {m : A ⇀ B} {k₀ k : A} {v₀ y : B}
  → k₀ ≢ k → (k , y) ∈ (insert m k₀ v₀) ˢ → (k , y) ∈ m ˢ
∈-insert-≢⁻ ne ky∈ins with Properties.∈-∪⁻ ky∈ins
... | inj₁ ky∈sing = ⊥-elim (ne (sym (cong proj₁ (Equivalence.from ∈-singleton ky∈sing))))
... | inj₂ ky∈filt = proj₂ (Equivalence.from ∈-filter ky∈filt)

-- Hence looking up a *different* key is unaffected by `insert`.  We match both `⁇` instances
-- (so each `lookupᵐ?` reduces, as in `∈⇒lookup≡just`; the "present in one but not the other"
-- cases are impossible by membership preservation:
lookupᵐ?-insert-≢ : ∀ {A B : Type} ⦃ _ : DecEq A ⦄ (m : A ⇀ B) {k₀ k : A} {v₀ : B}
  → k₀ ≢ k
  → ⦃ i1 : (k ∈ dom ((insert m k₀ v₀) ˢ)) ⁇ ⦄ → ⦃ i2 : (k ∈ dom (m ˢ)) ⁇ ⦄
  → lookupᵐ? (insert m k₀ v₀) k ⦃ i1 ⦄ ≡ lookupᵐ? m k ⦃ i2 ⦄
lookupᵐ?-insert-≢ m {k₀} {k} {v₀} ne ⦃ ⁇ yes k∈ins ⦄ ⦃ ⁇ yes k∈m ⦄ =
  let (y , ky∈m) = Equivalence.from dom∈ k∈m
      ky∈ins : (k , y) ∈ (insert m k₀ v₀) ˢ
      ky∈ins = ∈-insert-≢ {m = m} {v₀ = v₀} ne ky∈m
  in trans (∈⇒lookup≡just (insert m k₀ v₀) k ky∈ins ⦃ ⁇ yes k∈ins ⦄)
           (sym (∈⇒lookup≡just m k ky∈m ⦃ ⁇ yes k∈m ⦄))
lookupᵐ?-insert-≢ m {k₀} {k} {v₀} ne ⦃ ⁇ yes k∈ins ⦄ ⦃ ⁇ no k∉m ⦄ =
  let (y , ky∈ins) = Equivalence.from dom∈ k∈ins
      ky∈m : (k , y) ∈ m ˢ
      ky∈m = ∈-insert-≢⁻ {m = m} {v₀ = v₀} ne ky∈ins
  in ⊥-elim (k∉m (Equivalence.to dom∈ (y , ky∈m)))
lookupᵐ?-insert-≢ m {k₀} {k} {v₀} ne ⦃ ⁇ no k∉ins ⦄ ⦃ ⁇ yes k∈m ⦄ =
  let (y , ky∈m) = Equivalence.from dom∈ k∈m
      ky∈ins : (k , y) ∈ (insert m k₀ v₀) ˢ
      ky∈ins = ∈-insert-≢ {m = m} {v₀ = v₀} ne ky∈m
  in ⊥-elim (k∉ins (Equivalence.to dom∈ (y , ky∈ins)))
lookupᵐ?-insert-≢ m {k₀} {k} {v₀} ne ⦃ ⁇ no k∉ins ⦄ ⦃ ⁇ no k∉m ⦄ = refl

-- Looking up a key outside the domain gives `nothing`.  We match the `⁇` instance, as
-- above; its `yes` case contradicts the hypothesis.
lookupᵐ?-∉ : ∀ {A B : Type} ⦃ _ : DecEq A ⦄ {m : A ⇀ B} {x : A} ⦃ d : (x ∈ dom (m ˢ)) ⁇ ⦄
  → x ∉ dom (m ˢ) → lookupᵐ? m x ⦃ d ⦄ ≡ nothing
lookupᵐ?-∉ ⦃ d = ⁇ no _ ⦄  _  = refl
lookupᵐ?-∉ ⦃ d = ⁇ yes p ⦄ ¬p = ⊥-elim (¬p p)


-- Map lemmas: domains of additive unions and pullback maps

-- If `dom n ⊆ dom m`, then the additive union `m ∪⁺ n` has the same domain as `m`
-- (the map analogue of `⊆→∪` in `Axiom.Set.Properties`).
module _ {A B : Type} ⦃ _ : DecEq A ⦄ ⦃ _ : CommutativeMonoid _ _ B ⦄ where

  dom⊆→dom∪⁺ : {m n : A ⇀ B} → dom n ⊆ dom m → dom (m ∪⁺ n) ≡ᵉ dom m
  dom⊆→dom∪⁺ {m} {n} domn⊆domm =
    (λ a∈ → case from ∈-∪ (dom∪⁺⊆∪dom a∈) of λ where
      (inj₁ a∈m) → a∈m
      (inj₂ a∈n) → domn⊆domm a∈n)
    , λ a∈m → ∪dom⊆dom∪⁺ (to ∈-∪ (inj₁ a∈m))

-- The domain of a pullback map is contained in the set being pulled back
-- (`pullbackMap m f X` only assigns values to keys drawn from `X`).
dom-pullbackMap-⊆ : {A A' B : Type} ⦃ _ : DecEq A ⦄
  → (m : A ⇀ B) ⦃ dec : {x : A} → (x ∈ dom (m ˢ)) ⁇ ⦄ (f : A' → A) (X : ℙ A')
  → dom (pullbackMap m ⦃ dec ⦄ f X) ⊆ X
dom-pullbackMap-⊆ m ⦃ dec ⦄ f X a∈dom with from dom∈ a∈dom
... | _ , ab∈ with ∈-mapMaybeWithKey {f = λ a _ → lookupᵐ? m (f a) ⦃ dec ⦄} ab∈
... | _ , _ , aa∈id with from (∈-map {f = λ y → y , y}) aa∈id
... | x , eq , x∈X = subst (_∈ X) (sym (proj₁ (×-≡,≡←≡ eq))) x∈X


-- Finite sets: membership and `setToList`

-- `setToList X` lists exactly the members of `X` (compare `∈-fromList`).  In the list
-- model `setToList` is the identity and `finiteness X` is `X , mk⇔ id id`, so the
-- equivalence is the one `finiteness` carries.  Reason about `setToList` through this
-- lemma rather than by unfolding it next to a specific set, where unification can run
-- through the whole list model.
opaque
  unfolding setToList

  ∈-setToList : ∀ {A : Type} {X : ℙ A} {a : A} → a ∈ X ⇔ a ∈ˡ setToList X
  ∈-setToList {X = X} = proj₂ (finiteness X)


-- Additive union, key by key

-- agda-sets defines `d₁ ∪⁺ d₂` by `unionWith`, which reaches the value at a key only
-- through a proof that the key is in `dom d₁ ∪ dom d₂`.  The map `d₁ ∪⁺ᵏ d₂` below is
-- the same map, built as the graph of a total function on those keys; it agrees with
-- `d₁ ∪⁺ d₂` exactly, for every commutative monoid (`∪⁺≡ᵐ∪⁺ᵏ`).  Its total is therefore
-- a sum over keys, where a sum of pointwise `◇` splits by induction on a list; hence
-- the total of an additive union is the `◇` of the totals:
--
--   indexedSumᵛ'-∪⁺ : ∑[ x ← d₁ ∪⁺ d₂ ] x ≈ ∑[ x ← d₁ ] x ◇ ∑[ x ← d₂ ] x
--
-- The equation holds up to the monoid's `_≈_`, not `_≡_`: on two empty maps it says
-- `ε ≈ ε ◇ ε`.

-- The pairs of a map built from a function are the points of the function's graph.
∈-mapFromFun : {A B : Type} {f : A → B} {X : ℙ A} {k : A} {v : B}
  → (k , v) ∈ mapFromFun f X ˢ ⇔ (k ∈ X × v ≡ f k)
∈-mapFromFun {f = f} {X} {k} {v} = mk⇔ ⊆-dir ⊇-dir
  where
  ⊆-dir : (k , v) ∈ mapFromFun f X ˢ → k ∈ X × v ≡ f k
  ⊆-dir kv∈ with from ∈-map kv∈
  ... | _ , refl , kk∈ with from ∈-map kk∈
  ... | _ , refl , k∈ = k∈ , refl

  ⊇-dir : k ∈ X × v ≡ f k → (k , v) ∈ mapFromFun f X ˢ
  ⊇-dir (k∈ , refl) = to ∈-map (_ , refl , to ∈-map (_ , refl , k∈))

module _ {A V : Type} ⦃ _ : DecEq A ⦄ ⦃ _ : CommutativeMonoid 0ℓ 0ℓ V ⦄ where

  -- The value of `d₁ ∪⁺ d₂` at a key, decided as `unionThese` decides it, and `ε` at a
  -- key of neither map.
  ∪⁺-at : A ⇀ V → A ⇀ V → A → V
  ∪⁺-at d₁ d₂ k with k ∈? dom d₁ | k ∈? dom d₂
  ... | yes k∈₁ | yes k∈₂ = proj₁ (from dom∈ k∈₁) ◇ proj₁ (from dom∈ k∈₂)
  ... | yes k∈₁ | no  _   = proj₁ (from dom∈ k∈₁)
  ... | no  _   | yes k∈₂ = proj₁ (from dom∈ k∈₂)
  ... | no  _   | no  _   = ε

  -- Additive union, key by key: the graph of `∪⁺-at d₁ d₂` on the keys of both maps.
  _∪⁺ᵏ_ : A ⇀ V → A ⇀ V → A ⇀ V
  d₁ ∪⁺ᵏ d₂ = mapFromFun (∪⁺-at d₁ d₂) (dom d₁ ∪ dom d₂)

  -- Where `∥_∪⁺_∥` reaches a value through a membership proof, `∪⁺-at` computes it.
  ∥∪⁺∥≡∪⁺-at : (d₁ d₂ : A ⇀ V) {k : A} (k∈ : k ∈ dom d₁ ∪ dom d₂)
             → ∥ d₁ ∪⁺ d₂ ∥ k∈ ≡ ∪⁺-at d₁ d₂ k
  ∥∪⁺∥≡∪⁺-at d₁ d₂ {k} k∈ with k ∈? dom d₁ | k ∈? dom d₂
  ... | yes _  | yes _  = refl
  ... | yes _  | no  _  = refl
  ... | no  _  | yes _  = refl
  ... | no k∉₁ | no k∉₂ = ⊥-elim ([ k∉₁ , k∉₂ ]′ (from ∈-∪ k∈))

  -- The two definitions agree exactly, for every commutative monoid.
  ∪⁺≡ᵐ∪⁺ᵏ : (d₁ d₂ : A ⇀ V) → d₁ ∪⁺ d₂ ≡ᵐ d₁ ∪⁺ᵏ d₂
  ∪⁺≡ᵐ∪⁺ᵏ d₁ d₂ = (λ {kv} → ⊆-dir {kv}) , ⊇-dir
    where
    K = dom d₁ ∪ dom d₂

    ⊆-dir : ∀ {(k , v) : A × V} → (k , v) ∈ (d₁ ∪⁺ d₂) ˢ → (k , v) ∈ (d₁ ∪⁺ᵏ d₂) ˢ
    ⊆-dir {k , v} kv∈ with from ∈-map kv∈
    ... | (_ , k∈) , refl , _ =
      from (∈-mapFromFun {f = ∪⁺-at d₁ d₂} {K}) (k∈ , ∥∪⁺∥≡∪⁺-at d₁ d₂ k∈)

    ⊇-dir : ∀ {(k , v) : A × V} → (k , v) ∈ (d₁ ∪⁺ᵏ d₂) ˢ → (k , v) ∈ (d₁ ∪⁺ d₂) ˢ
    ⊇-dir {k , v} kv∈ with to (∈-mapFromFun {f = ∪⁺-at d₁ d₂} {K}) kv∈
    ... | k∈ , refl with from ∈-map (incl-set-proj₁⊇ k∈)
    ... | (_ , k∈′) , refl , kk∈ =
      subst (λ u → (k , u) ∈ (d₁ ∪⁺ d₂) ˢ) (∥∪⁺∥≡∪⁺-at d₁ d₂ k∈′) (to ∈-map (_ , refl , kk∈))

-- Sums over lists and finite sets.  A sum over a finite set unfolds to a list sum, so
-- the lemmas on list sums apply to it.

private
  -- The duplicate-free list of the members of `X` that `finiteness X` provides;
  -- `indexedSum' f X` unfolds to the list sum of `f` over it.
  elements : {I : Type} ⦃ _ : DecEq I ⦄ → ℙ I → List I
  elements X = deduplicate _≟_ (proj₁ (finiteness X))

  -- `elements X` lists exactly the members of `X`.
  ∈-elements : {I : Type} ⦃ _ : DecEq I ⦄ {X : ℙ I} {a : I} → a ∈ X ⇔ a ∈ˡ elements X
  ∈-elements {X = X} = mk⇔ (to ∈-dedup ∘ to (proj₂ (finiteness X)))
                           (from (proj₂ (finiteness X)) ∘ from ∈-dedup)

module _ {V : Type} ⦃ cm : CommutativeMonoid 0ℓ 0ℓ V ⦄ where

  private module CM = Alg.CommutativeMonoid (Conversion.toBundle cm)
  open CM using (_≈_)
  open import Algebra.Properties.CommutativeSemigroup CM.commutativeSemigroup using (medial)

  module _ {I : Type} where

    -- List sums respect pointwise `≈`.
    indexedSumL-cong : {f g : I → V} → (∀ x → f x ≈ g x) → (l : List I)
                     → indexedSumL f l ≈ indexedSumL g l
    indexedSumL-cong f≈g []      = CM.refl
    indexedSumL-cong f≈g (x ∷ l) = CM.∙-cong (f≈g x) (indexedSumL-cong f≈g l)

    -- The list sum of a pointwise `◇` is the `◇` of the two list sums.
    indexedSumL-◇ : (f g : I → V) (l : List I)
                  → indexedSumL (λ x → f x ◇ g x) l ≈ indexedSumL f l ◇ indexedSumL g l
    indexedSumL-◇ f g []      = CM.sym (CM.identityˡ ε)
    indexedSumL-◇ f g (x ∷ l) = CM.trans (CM.∙-congˡ (indexedSumL-◇ f g l)) (medial _ _ _ _)

    -- Filtering out terms equal to `ε` leaves a list sum unchanged.
    indexedSumL-filter : {P : I → Type} (P? : ∀ x → Dec (P x)) {f : I → V}
                       → (∀ x → ¬ P x → f x ≈ ε) → (l : List I)
                       → indexedSumL f (L.filter P? l) ≈ indexedSumL f l
    indexedSumL-filter P? h []      = CM.refl
    indexedSumL-filter P? h (x ∷ l) with P? x
    ... | yes _ = CM.∙-congˡ (indexedSumL-filter P? h l)
    ... | no ¬p = CM.trans (indexedSumL-filter P? h l)
                    (CM.trans (CM.sym (CM.identityˡ _)) (CM.∙-congʳ (CM.sym (h x ¬p))))

  module _ {I : Type} ⦃ _ : DecEq I ⦄ where

    -- A sum over a finite set is the sum over any duplicate-free list of its members.
    indexedSum'-list : (f : I → V) (X : ℙ I) (l : List I) → Unique l
                     → (∀ {a} → a ∈ X ⇔ a ∈ˡ l) → indexedSum' f X ≈ indexedSumL f l
    indexedSum'-list f X l u h =
      FactorUnique.f-cong' _≈_ (indexedSumL' f) fold-cong↭
        {l = elements X , deduplicate-! _≟_ _} {l' = l , u}
        (mk⇔ (to h ∘ from ∈-elements) (to ∈-elements ∘ from h))

    -- Adding members at which `f` is `ε` leaves a sum unchanged.
    indexedSum'-pad : {f : I → V} {X Y : ℙ I} → Y ⊆ X → (∀ a → a ∉ Y → f a ≈ ε)
                    → indexedSum' f Y ≈ indexedSum' f X
    indexedSum'-pad {f} {X} {Y} Y⊆X h =
      CM.trans (indexedSum'-list f Y (L.filter (_∈? Y) l) uniq mem)
               (indexedSumL-filter (_∈? Y) h l)
      where
      l = elements X
      uniq = Unique.filter⁺ (_∈? Y) {l} (deduplicate-! _≟_ (proj₁ (finiteness X)))
      mem : ∀ {a} → a ∈ Y ⇔ a ∈ˡ L.filter (_∈? Y) l
      mem = mk⇔ (λ a∈ → ∈ˡ.∈-filter⁺ (_∈? Y) (to ∈-elements (Y⊆X a∈)) a∈)
                (proj₂ ∘ ∈ˡ.∈-filter⁻ (_∈? Y) {xs = l})

-- Sums over maps, as sums over keys.

module _ {A V : Type} ⦃ _ : DecEq A ⦄ ⦃ _ : DecEq V ⦄ ⦃ cm : CommutativeMonoid 0ℓ 0ℓ V ⦄ where

  private module CM = Alg.CommutativeMonoid (Conversion.toBundle cm)
  open CM using (_≈_)

  -- The value of a map at a key, and `ε` at a key not in its domain.
  lookupᵐε : A ⇀ V → A → V
  lookupᵐε m k with k ∈? dom m
  ... | yes k∈ = proj₁ (from dom∈ k∈)
  ... | no  _  = ε

  -- At a key in the domain, `lookupᵐε` gives the key's value ...
  lookupᵐε-∈ : (m : A ⇀ V) {k : A} {v : V} → (k , v) ∈ m ˢ → lookupᵐε m k ≡ v
  lookupᵐε-∈ m {k} {v} kv∈ with k ∈? dom m
  ... | yes k∈ = proj₂ m (proj₂ (from dom∈ k∈)) kv∈
  ... | no  k∉ = ⊥-elim (k∉ (to dom∈ (v , kv∈)))

  -- ... and at a key outside it, `ε`.
  lookupᵐε-∉ : (m : A ⇀ V) {k : A} → k ∉ dom m → lookupᵐε m k ≡ ε
  lookupᵐε-∉ m {k} k∉ with k ∈? dom m
  ... | yes k∈ = ⊥-elim (k∉ k∈)
  ... | no  _  = refl

  -- A map is the graph of its lookup on its domain.
  mapFromFun-lookupᵐε : (m : A ⇀ V) → m ≡ᵐ mapFromFun (lookupᵐε m) (dom m)
  mapFromFun-lookupᵐε m = (λ {kv} → ⊆-dir {kv}) , ⊇-dir
    where
    ⊆-dir : ∀ {(k , v) : A × V}
          → (k , v) ∈ m ˢ → (k , v) ∈ mapFromFun (lookupᵐε m) (dom m) ˢ
    ⊆-dir {k , v} kv∈ = from (∈-mapFromFun {f = lookupᵐε m} {dom m})
                             (to dom∈ (v , kv∈) , sym (lookupᵐε-∈ m kv∈))

    ⊇-dir : ∀ {(k , v) : A × V}
          → (k , v) ∈ mapFromFun (lookupᵐε m) (dom m) ˢ → (k , v) ∈ m ˢ
    ⊇-dir {k , v} kv∈ with to (∈-mapFromFun {f = lookupᵐε m} {dom m}) kv∈
    ... | k∈ , refl with from dom∈ k∈
    ... | w , kw∈ = subst (λ u → (k , u) ∈ m ˢ) (sym (lookupᵐε-∈ m kw∈)) kw∈

  -- Summing over the graph of `f` is summing `f` over its keys.
  indexedSumᵛ'-mapFromFun : (f : A → V) (X : ℙ A)
                          → ∑[ x ← mapFromFun f X ] x ≈ indexedSum' f X
  indexedSumᵛ'-mapFromFun f X =
    CM.trans (indexedSum'-list proj₂ _ (L.map g (elements X))
                               (Unique.map⁺ (cong proj₁) (deduplicate-! _≟_ _)) mem)
             (CM.reflexive (foldr-map _ g ε (elements X)))
    where
    g : A → A × V
    g k = k , f k

    mem : ∀ {k v} → (k , v) ∈ mapFromFun f X ˢ ⇔ (k , v) ∈ˡ L.map g (elements X)
    mem {k} {v} = mk⇔ ⊆-dir ⊇-dir
      where
      ⊆-dir : (k , v) ∈ mapFromFun f X ˢ → (k , v) ∈ˡ L.map g (elements X)
      ⊆-dir kv∈ with to (∈-mapFromFun {f = f} {X}) kv∈
      ... | k∈ , refl = ∈ˡ.∈-map⁺ g (to ∈-elements k∈)

      ⊇-dir : (k , v) ∈ˡ L.map g (elements X) → (k , v) ∈ mapFromFun f X ˢ
      ⊇-dir kv∈ with ∈ˡ.∈-map⁻ g kv∈
      ... | _ , k∈ , refl = from (∈-mapFromFun {f = f} {X}) (from ∈-elements k∈ , refl)

  -- The total of a map, as a sum over any set of keys that contains its domain.
  indexedSumᵛ'-keys : (m : A ⇀ V) {X : ℙ A} → dom m ⊆ X
                    → ∑[ x ← m ] x ≈ indexedSum' (lookupᵐε m) X
  indexedSumᵛ'-keys m dom⊆X =
    CM.trans (indexedSumᵛ'-cong {f = id} {x = m} {mapFromFun (lookupᵐε m) (dom m)}
                                (mapFromFun-lookupᵐε m))
      (CM.trans (indexedSumᵛ'-mapFromFun (lookupᵐε m) (dom m))
                (indexedSum'-pad dom⊆X λ _ k∉ → CM.reflexive (lookupᵐε-∉ m k∉)))

  -- Pointwise, `∪⁺-at` is the `◇` of the two lookups, by the monoid's identity laws.
  ∪⁺-at≈ : (d₁ d₂ : A ⇀ V) (k : A) → ∪⁺-at d₁ d₂ k ≈ lookupᵐε d₁ k ◇ lookupᵐε d₂ k
  ∪⁺-at≈ d₁ d₂ k with k ∈? dom d₁ | k ∈? dom d₂
  ... | yes _ | yes _ = CM.refl
  ... | yes _ | no  _ = CM.sym (CM.identityʳ _)
  ... | no  _ | yes _ = CM.sym (CM.identityˡ _)
  ... | no  _ | no  _ = CM.sym (CM.identityˡ ε)

  -- The total of an additive union is the `◇` of the totals.  Over the keys
  -- `K = dom d₁ ∪ dom d₂`, the total of `d₁ ∪⁺ d₂` is the sum of `∪⁺-at d₁ d₂`, which is
  -- pointwise the `◇` of the lookups in `d₁` and `d₂`; that sum splits, and each half
  -- is the total of one map, padded with `ε` off its domain.
  indexedSumᵛ'-∪⁺ : (d₁ d₂ : A ⇀ V) → ∑[ x ← d₁ ∪⁺ d₂ ] x ≈ ∑[ x ← d₁ ] x ◇ ∑[ x ← d₂ ] x
  indexedSumᵛ'-∪⁺ d₁ d₂ = begin
    ∑[ x ← d₁ ∪⁺ d₂ ] x
      ≈⟨ indexedSumᵛ'-cong {f = id} {x = d₁ ∪⁺ d₂} {d₁ ∪⁺ᵏ d₂} (∪⁺≡ᵐ∪⁺ᵏ d₁ d₂) ⟩
    ∑[ x ← d₁ ∪⁺ᵏ d₂ ] x
      ≈⟨ indexedSumᵛ'-mapFromFun (∪⁺-at d₁ d₂) K ⟩
    indexedSum' (∪⁺-at d₁ d₂) K
      ≈⟨ indexedSumL-cong (∪⁺-at≈ d₁ d₂) (elements K) ⟩
    indexedSum' (λ k → lookupᵐε d₁ k ◇ lookupᵐε d₂ k) K
      ≈⟨ indexedSumL-◇ (lookupᵐε d₁) (lookupᵐε d₂) (elements K) ⟩
    indexedSum' (lookupᵐε d₁) K ◇ indexedSum' (lookupᵐε d₂) K
      ≈⟨ CM.∙-cong (indexedSumᵛ'-keys d₁ ∪-⊆ˡ) (indexedSumᵛ'-keys d₂ ∪-⊆ʳ) ⟨
    ∑[ x ← d₁ ] x ◇ ∑[ x ← d₂ ] x ∎
    where
    open SetoidReasoning CM.setoid
    K = dom d₁ ∪ dom d₂
