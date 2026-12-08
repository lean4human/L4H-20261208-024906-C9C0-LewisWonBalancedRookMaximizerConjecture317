# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lewis–Won Conjecture 3.17 on maximizing the balanced rook-placement sum

## Original statement

    For every integer $n\ge 3$, does there exist an admissible size $m$ for which $E(n,m)$ attains its global maximum over all admissible sizes and
    $$m_*<m<m_*+2?$$
    Equivalently, the required $m$ satisfies $E(n,j)\le E(n,m)$ for every admissible size $j$, as well as both strict inequalities.

## Source or original work

    Joel Brewster Lewis and Robert Won, *Non-attacking rook placements on crossword grids*, arXiv:2609.03081v1 (2 September 2026), §3.4, Conjecture 3.17 (p. 22), equation (3.1) (p. 20), and the definition of $m_*$ (p. 21).

## Definitions and assumptions

    An admissible balanced block size is an integer $m\ge1$ with $2m\le n$. With $S(m,k)$ the Stirling number of the second kind, equation (3.1) is
    $$E(n,m)=\sum_{k=1}^{m}\bigl(S(m,k)\,k^{n-2m}\,k!\bigr)^2.$$
    Let $m_*$ be the unique real $x\ge1$ satisfying
    $$n=\frac{\log(x+1)}{\log(1+1/x)}+2x.$$
    The cutoff is defined on this domain for $n\ge3$, as specified on p. 21.
