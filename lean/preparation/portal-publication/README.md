# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The least factorial index divided by the prime tends to zero for almost all primes

## Original statement

    Is there a subset $S$ of the primes for which both limits hold?
    $$
    \lim_{x\to\infty}\frac{\#\{p\in S:p\le x\}}{\pi(x)}=1,
    \qquad
    \lim_{\substack{p\to\infty\\p\in S}}\frac{f(p)}{p}=0.
    $$
    Here $\pi(x)=\#\{p\le x:p\text{ is prime}\}$ and the cutoffs $x$ run through integers $x\ge 2$. This is the meaning of “almost all primes” in this question.

## Source or original work

    G. E. Hardy and M. V. Subbarao, A Modified Problem of Pillai and Some Related Questions, The American Mathematical Monthly 109 (2002), 554–559. Section 3, “Some Open Problems,” Problem G, printed page 557, the final sentence, which attributes the almost-all limit to Paul Erdős.

## Definitions and assumptions

    For a prime $p$, let $f(p)=\min\{n\in\mathbb{Z}_{\ge 0}:p\mid n!+1\}$. Wilson’s theorem gives $p\mid(p-1)!+1$, so this minimum exists. We include $0!=1$, which gives $f(2)=0$. Starting at $n=1$ would give $f(2)=1$ and would give the same $f(p)$ for every odd prime.
