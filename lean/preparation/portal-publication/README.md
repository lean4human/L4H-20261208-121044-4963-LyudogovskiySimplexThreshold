# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lyudogovskiy’s simplex-layer threshold formula (Conjecture 5.1, Problem 6.1)

## Original statement

    For each positive integer $n$, let $G_n$ be the graph on all integer partitions of $n$. Two distinct partitions are adjacent if one is obtained from the other by transferring one unit from a positive part occurrence to a distinct part occurrence (possibly a new part), omitting any zero remainder, and reordering the parts.
    
    For a partition $\lambda\vdash n$, let $\dim_{\mathrm{loc}}(\lambda)$ denote the largest clique cardinality among cliques containing $\lambda$, minus one. Define the exact layer and the maximal local dimension by
    $$
    L_r(n)=\{\lambda\vdash n:\dim_{\mathrm{loc}}(\lambda)=r\},\qquad
    \Delta(n)=\max_{\lambda\vdash n}\dim_{\mathrm{loc}}(\lambda).
    $$
    Determine the exact threshold $\tau(r)=\min\{n\ge 1:L_r(n)\ne\varnothing\}$. Is it true that for every integer $r\ge 0$ the minimum exists and
    $$
    \tau(r)=1+\frac{r(r+1)}{2}?
    $$
    As also asked in the paper, does one have for every $n\ge 1$
    $$
    \Delta(n)=\max\left\{r\in\mathbb Z_{\ge 0}:1+\frac{r(r+1)}{2}\le n\right\}?
    $$

## Source or original work

    Fedor B. Lyudogovskiy, Simplex Stratification and Phase Boundaries in the Partition Graph, arXiv:2603.23228v1, 24 March 2026, DOI 10.48550/arXiv.2603.23228. §5.2, Conjecture 5.1, p. 9, and §6, Problem 6.1 (Threshold formula), p. 12 (printed and PDF pages). Definitions 2.1–2.4, p. 3, and Proposition 3.1, p. 4.

## Definitions and assumptions

    The size $n$ ranges over positive integers and the layer index $r$ ranges over nonnegative integers. A partition is a multiset of positive parts with sum $n$. Distinct occurrences may have equal size. A transfer to a virtual zero part creates a part of size one. A singleton is a clique of dimension zero. The threshold formula includes both nonemptiness at the asserted size and the lower bound on every positive size with a nonempty exact layer.
