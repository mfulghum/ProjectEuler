-- A number is a perfect square, or a square number, if it is the square of a positive integer.
-- For example, 25 is a square number because 5^2 = 5 x 5 = 25; it is also an odd square.
-- The first 5 square numbers are: 1, 4, 9, 16, 25, and the sum of the odd squares is 1 + 9 + 25 = 35.
-- Among the first 833 thousand square numbers, what is the sum of all the odd squares?

def range : Array Nat := Array.range' 1 833000
def perfectSquares := range.map (· ^ 2)
def oddPerfectSquares := perfectSquares.filter (· % 2 != 0)

def main : IO Unit :=
  IO.println (oddPerfectSquares.foldl (· + ·) 0)
-- 96334922833194500
