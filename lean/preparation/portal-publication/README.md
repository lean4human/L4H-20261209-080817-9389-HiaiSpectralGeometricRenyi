# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai’s Problem 3.5 on log-majorization of the spectral geometric mean by the Rényi mean

## Original statement

    Let \(A,B\) be positive definite complex \(n\times n\) matrices. Define
    \[
    \begin{aligned}
    X\#_\alpha Y &= X^{1/2}(X^{-1/2}YX^{-1/2})^\alpha X^{1/2},
    \qquad \#=\#_{1/2},\\
    F_\alpha(X,Y)&=(X^{-1}\#Y)^\alpha X(X^{-1}\#Y)^\alpha,\\
    SG_{\alpha,p}(A,B)&=F_\alpha(A^p,B^p)^{1/p},\\
    R_{\alpha,q}(A,B)&=\bigl(A^{(1-\alpha)q/2}B^{\alpha q}A^{(1-\alpha)q/2}\bigr)^{1/q}.
    \end{aligned}
    \]
    For each \(\alpha>1\), does \[SG_{\alpha,p}(A,B)\prec_{\log} R_{\alpha,q}(A,B)\] hold for every \(p,q>0\), in every dimension \(n\geq1\) and for all such \(A,B\)? Here \(X\prec_{\log}Y\) means
    \[\prod_{i=1}^{k}\lambda_i(X)\leq\prod_{i=1}^{k}\lambda_i(Y)\quad(1\leq k\leq n),\qquad \det X=\det Y.\]
    The eigenvalues \(\lambda_i\) are listed in decreasing order with multiplicity.

## Source or original work

    Fumio Hiai, Log-majorizations between quasi-geometric type means for matrices, arXiv:2510.04691v3 (20 January 2026). §3.1, Problem 3.5, p. 13. Definitions in §2, Eqs. (2.1), (2.3), (2.4), (2.7), p. 4. Log-majorization in §2, p. 7.

## Definitions and assumptions

    The means have the same real weight \(\alpha>1\) and positive real powers \(p,q\). Matrix powers are real spectral powers. The positive definite formulation is equivalent to the formulation for positive semidefinite \(A,B\) with \(s(A)\geq s(B)\), by the continuity along \(A+\varepsilon I,B+\varepsilon I\) in Proposition 2.1(2), where \(s\) is the support projection.
