# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ferenczi–Zamboni Conjecture 1 on palindromic complexity with symmetric orders and no connections

## Original statement

    Let $k\ge 1$ and let $L$ be a language on an alphabet $A$ of $k$ letters, each of which occurs in $L$. Write $\mathrm{PC}_L(n)$ for the number of distinct words in $L$ of length $n$ that equal their reversals.
    
    Prove or disprove Ferenczi and Zamboni's Conjecture 1. For every such $L$ and every symmetric pair of orders for which $L$ satisfies the order condition and has no connection, does
    $$
    \mathrm{PC}_L(n)=
    \begin{cases}
    1 & \text{if } n \text{ is even},\\
    k & \text{if } n \text{ is odd}
    \end{cases}
    \qquad\text{for every } n\ge 0
    $$
    hold?

## Source or original work

    Sébastien Ferenczi and Luca Q. Zamboni, Clustering, order conditions, and languages of interval exchanges, arXiv:2507.17370v2, posted 17 March 2026. §4, Conjecture 1, printed p. 14 (PDF p. 14).

## Definitions and assumptions

    The language $L\subseteq A^*$ contains the empty word, is closed under taking contiguous factors, and is extendable on both sides. For each $w\in L$ there exist letters $a,b\in A$ with $aw,wb\in L$.
    
    The departure order $<_D$ and arrival order $<_A$ are strict total orders on $A$. They are symmetric when $a<_A c$ if and only if $c<_D a$. The order condition requires that for any $axb,cxd\in L$ with $a\ne c$ and $b\ne d$, one has $a<_A c$ if and only if $b<_D d$. The middle word $x$ may be empty.
    
    A bispecial word has at least two distinct one-letter left extensions and at least two distinct one-letter right extensions in $L$. A connection consists of a bispecial word $w$, consecutive letters $a<_A a'$ in the arrival order, and consecutive letters $b<_D b'$ in the departure order, such that $awb,a'wb'\in L$ while $awb',a'wb\notin L$. The language has no connection if no such configuration exists.
