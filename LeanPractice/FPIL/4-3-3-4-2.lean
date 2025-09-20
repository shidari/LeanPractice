def ReaderOption (ρ : Type) (α : Type) : Type := ρ → Option α
instance : Monad (ReaderOption ρ) where
  pure a := fun _ => some a
  bind ma f := fun r => match ma r with
    | some a => f a r
    | none => none


def ReaderExcept (ε : Type) (ρ : Type) (α : Type) : Type := ρ → Except ε α
instance : Monad (ReaderExcept ε ρ) where
  pure a := fun _ => Except.ok a
  bind ma f := fun r => match ma r with
    | Except.ok a => f a r
    | Except.error e => Except.error e
