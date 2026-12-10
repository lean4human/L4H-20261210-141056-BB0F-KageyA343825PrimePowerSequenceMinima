# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey’s OEIS A343825 conjecture on eventual equality of power-sequence minima

## Original statement

    Prove that for every positive integer $k$, there exists a nonnegative integer $N$ such that $T(p,k)=\mathrm{A071537}(k)$ for every prime $p\ge N$.

## Source or original work

    Peter Kagey, OEIS A343825 (entry dated 30 April 2021). A343825, revision 22, COMMENTS, third entry. The sequence definition is in NAME, and A071537 is defined in the NAME of its linked entry.

## Definitions and assumptions

    For integers $n\ge2$ and $k\ge0$, let $T(n,k)$ be the least $m$ for which there is a nonempty finite sequence of nonnegative integers $k=b_1\le b_2\le\cdots\le b_t=m$. Each value must occur fewer than $n$ times, and $\prod_{i=1}^{t}b_i=c^n$ for some integer $c$. For $k\ge1$, let $\mathrm{A071537}(k)$ be the least integer $m\ge k$ for which there exist integers $e_k,\ldots,e_m$ such that $e_k\ne0$ and $\prod_{j=k}^{m} j^{e_j}=1$ in $\mathbb{Q}$. In Lean, each minimum is assigned $0$ when its defining set is empty.
