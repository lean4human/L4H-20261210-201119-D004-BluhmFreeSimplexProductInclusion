# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A finite-level inclusion test for products of free simplices

## Original statement

    For every product $\mathcal D_A$ as above and every $\gamma\in\mathbb R$, does the inclusion
    $$
    \mathcal D_A(2^{M-1})\subseteq
    \bigl(\gamma\mathcal W_{\mathbb R}^{\min}(\mathcal D_A(1))\bigr)(2^{M-1})
    $$
    imply
    $$
    \mathcal D_A(n)\subseteq
    \bigl(\gamma\mathcal W_{\mathbb R}^{\min}(\mathcal D_A(1))\bigr)(n)
    \qquad\text{for every }n\ge 1\,?
    $$

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion constants for free spectrahedra with applications to quantum incompatibility. arXiv:2512.17706v1 (2025). DOI 10.48550/arXiv.2512.17706. §3.3.1, pp. 20–21, Question 3.15, second question. The product assumption starts on p. 20 and the level test and conclusion appear on p. 21.

## Definitions and assumptions

    Let $M\ge 1$ and let $\mathcal D_A=\mathcal D_{A_1}\times\cdots\times\mathcal D_{A_M}$ be a Cartesian product of real free simplices, taken level by level. For each $j$, the factor $\mathcal D_{A_j}$ is a bounded free polytope in $g_j$ variables defined by a simultaneously diagonalizable pencil of size $g_j+1$. In a real orthonormal basis that diagonalizes the pencil, write $a_{jri}$ for the $r$th diagonal entry of its $i$th coefficient matrix. At level $n\ge 1$ the product consists of tuples $X=(X_{ji})$ of real symmetric $n\times n$ matrices satisfying
    $$
    I_n-\sum_{i=1}^{g_j} a_{jri} X_{ji}\succeq 0
    \qquad (1\le j\le M,\ 1\le r\le g_j+1).
    $$
    
    Put $C=\mathcal D_A(1)$. Its real minimal matrix convex set $\mathcal W_{\mathbb R}^{\min}(C)$ is the real matrix convex hull of $C$. At level $n$, its elements have the form
    $$
    Y_{ji}=\sum_{k=1}^q x_{ji}^{(k)} P_k,\qquad
    x^{(k)}\in C,\quad P_k\succeq 0,\quad \sum_{k=1}^q P_k=I_n,
    $$
    where $q\ge 1$ is finite and the $P_k$ are real symmetric $n\times n$ matrices. For $\gamma\in\mathbb R$, scaling the hull by $\gamma$ multiplies every coordinate by $\gamma$.
