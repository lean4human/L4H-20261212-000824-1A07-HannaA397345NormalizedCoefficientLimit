# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The normalized coefficient limit conjecture for OEIS A397345

## Original statement

    Let $a(n)$ be the integer sequence A397345, indexed from zero, whose ordinary generating series satisfies
    
    $$
    A(x)=\sum_{n=0}^{\infty} a(n)x^n
    =\exp\!\left(x+\sum_{n=2}^{\infty}
                  \frac{5n^2-1}{5n^2}\,a(n)x^n\right).
    $$
    
    The conjecture asserts that the normalized coefficients converge to a finite nonzero real limit.
    
    $$
    \exists L\in\mathbb{R},\qquad L\ne 0
    \quad\text{and}\quad
    \lim_{n\to\infty}\frac{a(n)}{5^n(n!)^2}=L.
    $$

## Source or original work

    Paul D. Hanna, OEIS entry A397345. The Name and Offset fields and the opening line of the Formula field define the sequence. The second paragraph of the Comments field gives the conjecture.

## Definitions and assumptions

    The generating-series equation is an identity in the ring $\mathbb{Q}[[x]]$ of formal power series. It determines $a(n)$ uniquely, with $a(0)=a(1)=1$. The limit is taken along all natural-number indices tending to infinity.
