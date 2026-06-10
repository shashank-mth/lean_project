import Mathlib.Data.List.Basic
import Mathlib.Data.Set.Basic
import Mathlib.Data.Int.Basic

inductive Alphabet : Type
  | a
  | b

def Word : Type := List Alphabet

def Language : Type := Set (List Alphabet)

def countP (target : Alphabet) (w : List Alphabet) : Nat :=
  match w with
  | x :: xs =>
    match x with
    | Alphabet.a =>
      match target with
      | Alphabet.a => countP target xs + 1
      | Alphabet.b => countP target xs
    | Alphabet.b =>
      match target with
      | Alphabet.a => countP target xs
      | Alphabet.b => countP target xs + 1
  | _ => 0

def xi (w : Word) : Int :=
  (countP Alphabet.a w : Int) - (countP Alphabet.b w : Int)

def L_n (n : Int) : Language :=
  { w : Word | xi w % n = 0 }

 def isregular (L : )

theorem proposition_1 (n : Int) (hn : n > 0) :
