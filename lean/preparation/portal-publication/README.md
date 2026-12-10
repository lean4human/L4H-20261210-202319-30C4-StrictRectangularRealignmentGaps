# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Strict gaps between elementary symmetric realignment bounds (Li–Poon–Sze Problem P2)

## Original statement

    Li, Poon and Sze state Problem (P2) as “To determine if $\widetilde B_\ell(m,n)>B_\ell(m,n)$.” They use $m\le n$ and $1<\ell\le m^2$. Theorem 2.4 gives $\widetilde B_\ell(m,m)=B_\ell(m,m)$ when the local dimensions are equal.
    
    For every pair of natural numbers $2\le m<n$ and every integer $2\le\ell\le m^2$, does
    $$
    \widetilde B_\ell(m,n)>B_\ell(m,n)
    $$
    hold? Here $B_\ell(m,n)$ is the maximum of $f_\ell$ on the realignment singular values of separable density matrices on $\mathbb C^m\otimes\mathbb C^n$, and $\widetilde B_\ell(m,n)$ is the corresponding maximum over all density matrices whose realignment has trace norm at most $1$.
    
    Equivalently, for each such $m,n,\ell$, is there a density matrix $\rho$ with $\lVert R(\rho)\rVert_1\le 1$ and a real number $c$ such that $f_\ell(s(R(\sigma)))\le c$ for every separable density matrix $\sigma$ and $c<f_\ell(s(R(\rho)))$?

## Source or original work

    Chi-Kwong Li, Yiu-Tung Poon and Nung-Sing Sze, A note on the realignment criterion, arXiv:1103.2499v2 (4 July 2011), Section 1, p. 4, Problem (P2), and Section 4, p. 10. The authors attribute the question to C. Lupo, P. Aniello and A. Scardicchio in reference [10] (2008).

## Definitions and assumptions

    Work in the standard product basis. A density matrix is positive semidefinite and has trace one. A separable density matrix is a finite convex combination of products $\sigma_A\otimes\sigma_B$ of local density matrices.
    
    Define realignment by $R(\rho)_{(i,j),(a,b)}=\rho_{(i,a),(j,b)}$. For an $m^2$ by $n^2$ realigned matrix $A$, let $s(A)=(s_1,\ldots,s_{m^2})$ be its singular values in decreasing order, with zeros included and multiplicities counted. Its trace norm is $\lVert A\rVert_1=\sum_{i=1}^{m^2}s_i$. The objective is
    $$
    f_\ell(s)=\sum_{1\le i_1<\cdots<i_\ell\le m^2}s_{i_1}\cdots s_{i_\ell}.
    $$
    The realignment criterion places every separable density matrix in the trace-norm-constrained set. Both maxima are attained. The separable set is the convex hull of a compact set in finite dimensions, and the trace-norm constraint is closed in the compact density set. Both sets contain product states and the objective is continuous.
