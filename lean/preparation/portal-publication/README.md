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

## Source attribution

Authors: Chi-Kwong Li, Yiu-Tung Poon, Nung-Sing Sze

Location: A note on the realignment criterion, arXiv:1103.2499v2, Section 1, p. 4, Problem (P2), and Section 4, p. 10, unequal local dimensions.

Li, Poon and Sze state P2, attribute it to Lupo, Aniello and Scardicchio, and prove equality in the equal-dimensional case in Theorem 2.4. The fixed Trureturing proof uses the covariance estimate credited to Peled, Te’eni, Carmi and Cohen and the density-matrix constructions of Li, Poon and Sze to prove the remaining strict gap, including the range near the cubic dimension threshold.

Previous manuscript commit: `7aabf4e345a1c15a8a13c17861fb79bc93a56a3a`

## 中文题面

Li、Poon 与 Sze 在问题 (P2) 中问：“判定是否有 $\widetilde B_\ell(m,n)>B_\ell(m,n)$。”原文采用 $m\le n$ 和 $1<\ell\le m^2$ 的约定。定理 2.4 给出局部维数相等时的等式 $\widetilde B_\ell(m,m)=B_\ell(m,m)$。

对任意满足 $2\le m<n$ 的自然数 $m,n$ 和满足 $2\le\ell\le m^2$ 的整数 $\ell$，是否都有
$$
\widetilde B_\ell(m,n)>B_\ell(m,n)\,?
$$
这里，$B_\ell(m,n)$ 是在 $\mathbb C^m\otimes\mathbb C^n$ 上对可分密度矩阵的重排奇异值计算 $f_\ell$ 所得的最大值。$\widetilde B_\ell(m,n)$ 是在同一空间上对重排迹范数不超过 $1$ 的所有密度矩阵计算的相应最大值。

等价地，对每组这样的 $m,n,\ell$，是否存在密度矩阵 $\rho$ 和实数 $c$，使得 $\lVert R(\rho)\rVert_1\le 1$，每个可分密度矩阵 $\sigma$ 都满足 $f_\ell(s(R(\sigma)))\le c$，且 $c<f_\ell(s(R(\rho)))$？
