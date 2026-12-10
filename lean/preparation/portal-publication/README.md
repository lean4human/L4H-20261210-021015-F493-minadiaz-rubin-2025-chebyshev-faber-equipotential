# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chebyshev–Faber Equality on Equipotentials (Miña-Díaz–Rubin Problem 2.2, Simply Connected Exterior)

## Original statement

    Let $K\subset\mathbb{C}$ be a compact set of positive logarithmic capacity with simply connected exterior $\Omega$ (including infinity). For an infinite compact set $E$, write $T_{n,E}$ for its monic degree-$n$ Chebyshev polynomial, the monic degree-$n$ polynomial of least supremum norm on $E$. Let $\widehat F_n$ be the monic Faber polynomial for the normalized exterior map of $K$, and let $L_r$ be the Green-function equipotential of level $\log r$ in $\Omega$.
    
    For each integer $n\ge 1$, if $T_{n,K}=\widehat F_n$, must
    $$
    T_{n,L_r}=\widehat F_n \qquad\text{for every real }r>1
    $$
    hold for that degree?

## Source or original work

    Erwin Miña-Díaz and Olof Rubin, Chebyshev polynomials on equipotential curves, arXiv:2505.03967v1 (2025). Section 2, Problem 2.2, printed and PDF p. 5. See Section 1, pp. 1–2 and (1.2)–(1.4), for the exterior and equipotentials, and Section 2, p. 4, for the monic Faber normalization.

## Definitions and assumptions

    Let $\Omega$ be the unbounded component of $\mathbb C\setminus K$. The normalized conformal map $\phi$ from $\Omega$ onto $\{|w|>1\}$ satisfies $g_\Omega(z,\infty)=\log|\phi(z)|$ and has leading Laurent coefficient $c=\operatorname{cap}(K)^{-1}>0$. If $F_n$ is the polynomial part of $\phi^n$ at infinity, then $\widehat F_n=c^{-n}F_n$.
    
    The Lean target uses the inverse map $\psi=\phi^{-1}$ with $\kappa=1/c$. It assumes $\kappa>0$, holomorphicity and injectivity on $D=\{w\in\mathbb C:|w|>1\}$, compactness of $\mathbb C\setminus\psi(D)$, and a uniform bound $|\psi(w)-\kappa w|\le C$ for $|w|>2$ for some real $C$. It uses the filled compact set $\mathbb C\setminus\psi(D)$, which has the same polynomial sup norms as $K$ by the maximum modulus principle. The equipotential is $L_r=\psi(\{w:|w|=r\})$. The monic degree-$n$ polynomial $\widehat F_n$ is characterized by $\widehat F_n(\psi(w))-(\kappa w)^n\to 0$ as $|w|\to\infty$.
