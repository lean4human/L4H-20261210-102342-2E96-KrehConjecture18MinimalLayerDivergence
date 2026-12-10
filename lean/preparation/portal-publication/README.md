# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kreh’s Conjecture 18 on divergence of minimal layer sizes

## Original statement

    For positive integers $a$ and $b$, write $a\triangleright b$ if the usual decimal expansion of $a$ is a subsequence of that of $b$. For a set $A$ of positive integers, let $S(A)$ consist of those $a\in A$ such that every $b\in A$ with $b\triangleright a$ equals $a$.
    
    For a set $M$ of positive integers, put $\delta^0(M)=M$ and $\delta^{k+1}(M)=\delta^k(M)\setminus S(\delta^k(M))$ for each nonnegative integer $k$. Define $\eta^k(M)=\lvert S(\delta^k(M))\rvert$.
    
    Is it true that for every infinite $M$ with $\eta^0(M)<\eta^1(M)$, the layer sizes $\eta^k(M)$ tend to $+\infty$ as $k\to\infty$? That is, for every integer $B\ge 0$, does there exist an integer $N\ge 0$ such that $\eta^k(M)\ge B$ for every integer $k\ge N$?

## Source or original work

    Martin Kreh, “Minimal Sets,” Journal of Integer Sequences 18 (2015), Article 15.5.3. §5, Conjecture 18, second sentence, printed and PDF p. 14. Definition 16 is on the same page.

## Definitions and assumptions

    The set $M$ is an infinite subset of $\mathbb{Z}_{>0}$. Its first two minimal layer sizes satisfy $\eta^0(M)<\eta^1(M)$. Decimal expansions use no leading zeros, and a subsequence may delete zero or more digits without changing their order.
