# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Paczos et al.’s Conjecture 14 on three clues in 4 × 4 quantum Sudoku (SudoQ)

## Original statement

    Prove that no $4\times4$ quantum Sudoku puzzle with at most three clues has a unique completion up to phase in each cell. This is equivalent to the three-clue formulation in Conjecture 14. If a puzzle with fewer than three clues had a unique completion, adding entries from that completion as clues until there were three would preserve uniqueness.

## Source or original work

    Jerzy Paczos, Marcin Wierzbiński, Grzegorz Rajchel-Mieldzioć, Adam Burchardt and Karol Życzkowski, Genuinely quantum SudoQ and its cardinality, arXiv:2106.02967v2 (2021). Section III.A, p. 4, Conjecture 14. The grid and solvability conventions are in Definitions 7–10 on p. 3.

## Definitions and assumptions

    The grid has four rows, four columns and four disjoint $2\times2$ blocks. A puzzle specifies a vector in $\mathbb{C}^4$ at each clue cell. A completion retains each prescribed vector exactly and makes each row, column and block an orthonormal basis of $\mathbb{C}^4$.
    
    A puzzle is uniquely solvable if it has a completion and every other completion agrees with it in each cell up to a complex scalar of modulus one, which may vary by cell.
