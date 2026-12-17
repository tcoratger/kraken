module

@[expose] public section

/-- Lane `i` of `v`, cut into lanes of `c` bits from the least significant end. -/
def BitVec.lane {w : Nat} (c i : Nat) (v : BitVec w) : BitVec c :=
  v.extractLsb' (c * i) c

/-- The vector of width `w` whose lane `i` of `c` bits is `f i`. -/
def BitVec.ofLanes (w c : Nat) (f : Nat → BitVec c) : BitVec w :=
  (List.range (w / c)).foldl (fun acc i => acc ||| ((f i).setWidth w <<< (c * i))) 0#w

/-- The carry-less product of two 64-bit polynomials over GF(2): bit `i` of `a` adds `b · xⁱ`. -/
def BitVec.clmul (a b : BitVec 64) : BitVec 128 :=
  (List.range 64).foldl (fun acc i => if a.getLsbD i then acc ^^^ (b.zeroExtend 128 <<< i) else acc) 0#128
