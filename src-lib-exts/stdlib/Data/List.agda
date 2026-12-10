{-# OPTIONS --safe --without-K #-}
module stdlib.Data.List where

open import Data.Bool using (Bool; false; true)
open import Data.Bool.ListAction using (all)
open import Data.List hiding (all)
open import Data.List.Membership.Propositional using (_∈_)
open import Data.List.Relation.Unary.All using (All)
open import Data.List.Relation.Unary.Any using (here; there)
open import Data.Empty
open import Data.Product using (∃-syntax; _×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

Is-[] : ∀ {A : Set} → List A → Set
Is-[] = All (λ _ → ⊥)

-- A list on which `all p` is `false` has a member on which `p` is `false`.
all-false⇒∃∈ : ∀ {A : Set} {p : A → Bool} {xs : List A}
  → all p xs ≡ false → ∃[ x ] x ∈ xs × p x ≡ false
all-false⇒∃∈ {xs = []} ()
all-false⇒∃∈ {p = p} {xs = x ∷ xs} eq with p x in px
... | false = x , here refl , px
... | true  = let (y , y∈ , py) = all-false⇒∃∈ {xs = xs} eq in y , there y∈ , py
