# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kimberling’s comb Wiener index and determinant-count conjecture (OEIS A192023)

## Original statement

    For each integer $m\ge 1$, let $C_m$ be the comb on $2m$ vertices formed by attaching one new leaf to each vertex of a path on $m$ vertices. Let $W(C_m)$ be the sum of graph distances over all unordered pairs of distinct vertices in $C_m$. The sequence value $\mathrm{A192023}(m)$ is $W(C_m)$.
    
    Is it true that for every integer $n>2$, $W(C_{n-2})$ is the number of $2\times 2$ integer matrices with entries in $\{1,\ldots,n\}$ and determinant exactly $2n$?

## Source or original work

    Clark Kimberling posed the conjecture on 31 March 2012 in the third paragraph of the Comments for OEIS A192023. Emeric Deutsch authored the sequence entry. [OEIS A192023, Comments](https://oeis.org/A192023#:~:text=is%20the%20number%20of%202%20X%202%20matrices%20with%20all%20terms%20in%20%7B1%2C2%2C...%2Cn%7D%20and%20determinant%202n)

## Definitions and assumptions

    The four matrix positions are distinguished. For entries $a,b,c,d$ listed row by row, the determinant is $ad-bc$.
