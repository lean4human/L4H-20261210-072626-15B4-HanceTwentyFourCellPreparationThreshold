# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact preparation-noncontextuality threshold for the 24-cell (Hance)

## Original statement

    Let $e_1,\ldots,e_4$ be the standard basis of $\mathbb{R}^4$. The 24-cell has vertex set
    $$V=\{\pm e_i:1\le i\le 4\}\cup\{s/2:s\in\{-1,1\}^4\}.$$
    Take the 12 sharp binary questions along the directions $Q$ consisting of the four $e_i$ and the eight $s/2$ with $s_1=1$. At visibility $\lambda\in[0,1]$, the preparation indexed by $x\in V$ has vector $\lambda x$. Its outcome probability for $n\in Q$ and $b\in\{-1,1\}$ is
    $$p_\lambda(b\mid n,x)=\frac{1+b\lambda\,n\cdot x}{2}.$$
    
    A preparation-noncontextual model consists of a measurable space $\Omega$, a probability measure $\mu_x$ for each $x\in V$, and measurable response functions $\xi_{n,b}\colon\Omega\to[0,1]$ satisfying
    $$\xi_{n,+1}+\xi_{n,-1}=1,\qquad
    \int_\Omega \xi_{n,b}\,\mathrm{d}\mu_x=p_\lambda(b\mid n,x).$$
    For every pair of probability weights $\alpha,\beta$ on $V$, if
    $$\sum_{x\in V}\alpha_x p_\lambda(b\mid n,x)=\sum_{x\in V}\beta_x p_\lambda(b\mid n,x)$$
    for every $n\in Q$ and $b\in\{-1,1\}$, then $\sum_{x\in V}\alpha_x\mu_x=\sum_{x\in V}\beta_x\mu_x$ as measures.
    
    Establish the exact threshold by proving that for every $\lambda\in[0,1]$, such a model exists if and only if $\lambda\le\tfrac12$.

## Source or original work

    Jonte R. Hance, “Why three? A two-level system with four mutually unbiased questions,” arXiv:2609.10078v1 (9 September 2026). Printed and PDF p. 4, left column, “Polytopes, quasiprobabilities and contextuality,” paragraph beginning “The 24-cell subtheory is therefore preparation contextual” after Eq. (2). The clause reads “whether its further equivalences lower the threshold” (main.tex, line 182 in the archive).

## Definitions and assumptions

    The measurable space is arbitrary and the probability measures are countably additive. The responses may be stochastic. The subtheory includes all convex preparation mixtures, and classical mixtures of the sharp questions extend the outcome probabilities and responses by linearity. The operational equivalences are evaluated at the given $\lambda$, so at $\lambda=0$ they include every pair of preparation mixtures.
