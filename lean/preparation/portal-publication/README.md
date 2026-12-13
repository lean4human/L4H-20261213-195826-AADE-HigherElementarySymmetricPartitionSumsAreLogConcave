# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Log-concavity of higher elementary symmetric partition sums

## Original statement

    For all integers $j>2$ and $n>0$, the elementary symmetric partition sum $e_j p(n)$ satisfies
    
    $$\bigl(e_j p(n)\bigr)^2 \ge e_j p(n-1)\,e_j p(n+1).$$

## Source or original work

    Cristina Ballantine, George Beck and Mircea Merca, Partitions and elementary symmetric polynomials – an experimental approach, arXiv 2408.13346 version one, Section Five, Conjecture Four, third displayed line.

## Definitions and assumptions

    For a nonnegative integer $m$, let $\mathcal P(m)$ be the set of integer partitions of $m$. A partition $\lambda=(\lambda_1,\dots,\lambda_\ell)$ is a weakly decreasing list of positive integers whose sum is $m$. The empty list is the unique partition of $0$. For $j\le\ell$, define
    
    $$e_j(\lambda)=\sum_{1\le i_1<\dots<i_j\le\ell}\lambda_{i_1}\cdots\lambda_{i_j}.$$
    
    For $j>\ell$, set $e_j(\lambda)=0$. Sum over partitions of every length.
    
    $$e_j p(m)=\sum_{\lambda\in\mathcal P(m)} e_j(\lambda).$$
