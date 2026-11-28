import Std

namespace NetworkTree

open Lean.Grind Std

/-- Leaves are labelled by coordinates. Different labels may carry the same cost. -/
inductive Tree (I : Type) where
  | leaf (i : I)
  | series (left right : Tree I)
  | parallel (left right : Tree I)

variable {I R : Type} [CommRing R] [LE R] [LT R] [DecidableLE R]
  [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

/-- The endpoint cost across two parallel branches is their lesser cost. -/
def lesser (a b : R) : R := if a ≤ b then a else b

def eval : Tree I → (I → R) → R
  | .leaf i, x => x i
  | .series l r, x => eval l x + eval r x
  | .parallel l r, x => lesser (eval l x) (eval r x)

private theorem lesser_mono {a b c d : R} (ha : a ≤ c) (hb : b ≤ d) :
    lesser a b ≤ lesser c d := by unfold lesser; split <;> split <;> grind

private theorem lesser_scaled (k a b : R) (hk : 0 ≤ k) :
    lesser (k*a) (k*b) = k * lesser a b := by
  by_cases h : a ≤ b
  · have ab := OrderedRing.mul_le_mul_of_nonneg_left h hk
    simp [lesser, h, ab]
  · have ba : b ≤ a := by grind
    have kb := OrderedRing.mul_le_mul_of_nonneg_left ba hk
    simp only [lesser, if_neg h]
    split <;> grind

private theorem lesser_sum (a b c d : R) :
    lesser a b + lesser c d ≤ lesser (a+c) (b+d) := by
  unfold lesser
  split <;> split <;> split <;> grind

theorem monotone (t : Tree I) (x y : I → R) (h : ∀ i, x i ≤ y i) :
    eval t x ≤ eval t y := by
  induction t with
  | leaf i => exact h i
  | series l r hl hr => simp only [eval]; grind
  | parallel l r hl hr => exact lesser_mono hl hr

theorem homogeneous (t : Tree I) (k : R) (hk : 0 ≤ k) (x : I → R) :
    eval t (fun i => k * x i) = k * eval t x := by
  induction t with
  | leaf i => rfl
  | series l r hl hr => simp only [eval,hl,hr]; grind
  | parallel l r hl hr => simp only [eval,hl,hr]; exact lesser_scaled _ _ _ hk

theorem superadditive (t : Tree I) (x y : I → R) :
    eval t x + eval t y ≤ eval t (fun i => x i + y i) := by
  induction t with
  | leaf i => exact Std.le_refl _
  | series l r hl hr => simp only [eval]; grind
  | parallel l r hl hr =>
    exact Std.le_trans (lesser_sum _ _ _ _) (lesser_mono hl hr)

theorem concave (t : Tree I) (k : R) (hk : 0 ≤ k) (hk' : k ≤ 1) (x y : I → R) :
    k * eval t x + (1-k) * eval t y ≤ eval t (fun i => k*x i + (1-k)*y i) := by
  have h := superadditive t (fun i => k*x i) (fun i => (1-k)*y i)
  rw [homogeneous t k hk x, homogeneous t (1-k) (by grind) y] at h
  exact h

/-- A scenario carries a nonnegative weight and a vector of leaf costs. -/
abbrev Scenario (I R : Type) [LE R] [OfNat R 0] := {w : R // 0 ≤ w} × (I → R)

def weighted (f : (I → R) → R) : List (Scenario I R) → R
  | [] => 0
  | (w,x) :: rest => w.val * f x + weighted f rest

/-- Finite Jensen inequality, including dependent leaf costs and arbitrary
nonnegative weights. Homogeneity means no normalization is required. -/
theorem finite_jensen (t : Tree I) (samples : List (Scenario I R)) :
    weighted (eval t) samples ≤ eval t (fun i => weighted (fun x => x i) samples) := by
  induction samples with
  | nil =>
    have h := homogeneous t (0 : R) (Std.le_refl _) (fun _ => (0 : R))
    simp only [weighted]
    have hz : (fun i : I => (0 : R) * 0) = (fun _ => 0) := by funext; grind
    rw [hz] at h
    grind
  | cons sample rest ih =>
    obtain ⟨w,x⟩ := sample
    simp only [weighted]
    have h := superadditive t (fun i => w.val*x i) (fun i => weighted (fun y => y i) rest)
    rw [homogeneous t w.val w.property x] at h
    grind

theorem mean_one_bound (t : Tree I) (samples : List (Scenario I R))
    (means : ∀ i, weighted (fun x => x i) samples = 1) :
    weighted (eval t) samples ≤ eval t (fun _ => 1) := by
  have bound := finite_jensen t samples
  simpa only [means] using bound

omit [DecidableLE R] in
/-- Cleared-denominator form of the invariant normalized second-moment
bound. Here k = 2p, q = 1-p, s is the original second moment, a,c are
the minimum's moments, and c ≤ a*s is the paper's analytic input. -/
theorem moment_invariant (k q s a c : R) (hk : 1 < k) (hq : 0 ≤ q)
    (ha : 0 ≤ a) (anti : c ≤ a*s) (cap : (k-1)*s ≤ 1) :
    (k-1)*(k*s+k+q*c) ≤ (k+q*a)*(k+q*a) := by
  let d := k+q*a
  have qa := OrderedRing.mul_nonneg hq ha
  have hd : k ≤ d := by dsimp [d]; grind
  have dpos : 0 ≤ d := by grind
  have km : 0 ≤ k-1 := by grind
  have qc := OrderedRing.mul_le_mul_of_nonneg_left anti hq
  have step : k*s+k+q*c ≤ d*s+k := by dsimp [d]; grind
  have first := OrderedRing.mul_le_mul_of_nonneg_left step km
  have second := OrderedRing.mul_le_mul_of_nonneg_left cap dpos
  have diff := OrderedRing.mul_nonneg (show 0 ≤ d-k by grind) (show 0 ≤ d+k-1 by grind)
  change (k-1)*(k*s+k+q*c) ≤ d*d
  grind

end NetworkTree
#print axioms NetworkTree.monotone
#print axioms NetworkTree.homogeneous
#print axioms NetworkTree.concave
#print axioms NetworkTree.finite_jensen
#print axioms NetworkTree.mean_one_bound
#print axioms NetworkTree.moment_invariant
