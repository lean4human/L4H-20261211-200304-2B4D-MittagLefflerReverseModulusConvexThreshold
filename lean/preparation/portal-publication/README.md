# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjecture Twenty-Six on the Convex Threshold for the Reverse Mittag–Leffler Modulus Inequality

## Original statement

    Does there exist a strictly increasing convex function $f\colon[2,\infty)\to[3,\infty)$ with $f(2)=3$ such that for every real $\alpha\ge 2$ and every real $\beta>0$, all three conditions are equivalent?
    
    1. For every $z\in\mathbb C$, $\lvert E_{\alpha,\beta}(z)\rvert\ge E_{\alpha,\beta}(\operatorname{Re}z)$.
    2. The function $x\mapsto\log\!\bigl(\Gamma(\beta)E_{\alpha,\beta}(x)\bigr)$ on $(0,\infty)$ is a complete Bernstein function.
    3. $\beta\le f(\alpha)$.
    
    The global inequality and the cutoff condition also agree at $\beta=0$. Both hold there for every $\alpha\ge 2$. This endpoint is already covered by Theorem One, part B, through the identity $E_{\alpha,0}(z)=zE_{\alpha,\alpha}(z)$. The logarithmic condition uses the additive normalization from the paragraph preceding the conjecture, which applies for $\beta>0$.

## Source or original work

    Roberto Garrappa, Stefan Gerhold, Marina Popolizio and Thomas Simon, “On some inequalities for the two-parameter Mittag-Leffler function in the complex plane,” arXiv version four, 2025. Journal of Mathematical Analysis and Applications 551, issue 1, article 129588. DOI 10.1016/j.jmaa.2025.129588. Section Four, Conjecture Twenty-Six on page nineteen, with the preceding discussion on pages eighteen and nineteen.

## Definitions and assumptions

    The two-parameter Mittag–Leffler function is defined for $\alpha>0$, real $\beta$, and $z\in\mathbb C$ by
    $$E_{\alpha,\beta}(z)=\sum_{n=0}^{\infty}\frac{z^n}{\Gamma(\alpha n+\beta)}.$$
    The reciprocal gamma coefficient is zero at a pole. For $\beta>0$ the series has positive values on the positive real axis, and $\Gamma(\beta)E_{\alpha,\beta}(0)=1$.
    
    Equivalently, a function $g$ on $(0,\infty)$ is a complete Bernstein function if there are $a,b\ge0$ and a positive Borel measure $\mu$ on $(0,\infty)$ with $\int_{(0,\infty)}(1+t)^{-1}\,\mu(dt)<\infty$ such that, for every $x>0$,
    $$g(x)=a+bx+\int_{(0,\infty)}\frac{x}{x+t}\,\mu(dt).$$
