# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s parity conjecture for the OEIS A397349 logarithmic-weight sequence

## Original statement

    Let $(a(n))_{n\ge 1}$ be the integer sequence defined by the formal logarithmic generating function
    
    $$
    \sum_{n\ge 1}\frac{a(n)}{n}x^n=\log\!\left(1+x+\sum_{n\ge 2}\frac{3n}{3n^2-1}a(n)x^n\right).
    $$
    
    Prove or disprove that for every integer $n\ge 1$, $a(n)$ is odd if and only if $n=2^k$ for some integer $k\ge 0$.

## Source or original work

    Paul D. Hanna, OEIS A397349 (entry dated June 27, 2026). The defining equation is in NAME and FORMULA (1), OFFSET is 1, and the parity conjecture is the first item under COMMENTS.

## Definitions and assumptions

    The identity is in $\mathbb Q[[x]]$. The linear term gives $a(1)=1$. Write $E(x)$ for the series inside the logarithm and $b(n)=[x^n]E(x)$. Then $b(1)=1$. Comparing coefficients in $xE'(x)=E(x)\sum_{n\ge 1}a(n)x^n$ gives the following equivalent integer recurrence for $n\ge 2$.
    
    $$
    s(n)=\sum_{i=1}^{n-1}a(i)b(n-i),\qquad a(n)=(3n^2-1)s(n),\qquad b(n)=3n\,s(n).
    $$
    
    Each index in the sum is positive and smaller than $n$. The Lean statement uses this recurrence with auxiliary initial values $s(0)=s(1)=0$.
