{-# OPTIONS --safe --without-K #-}
module stdlib.Data.List where

open import Data.Bool using (Bool; false)
open import Data.Bool.ListAction using (all)
open import Data.List hiding (all)
open import Data.List.Membership.Propositional using (_∈_)
open import Data.List.Relation.Unary.All using (All)
open import Data.List.Relation.Unary.Any using (here)
open import Data.Empty
open import Data.Product using (∃-syntax; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

Is-[] : ∀ {A : Set} → List A → Set
Is-[] = All (λ _ → ⊥)

-- `all p` is `true` on the empty list, so a list on which it is `false` has a member.
all-false⇒∃∈ : ∀ {A : Set} {p : A → Bool} {xs : List A} → all p xs ≡ false → ∃[ x ] x ∈ xs
all-false⇒∃∈ {xs = []}    ()
all-false⇒∃∈ {xs = x ∷ _} _ = x , here refl
