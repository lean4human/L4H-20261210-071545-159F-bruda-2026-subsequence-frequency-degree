# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bruda's maximum-degree question for binary subsequence frequencies

## Original statement

    Let $p$ be a binary word of length $\ell$ with $r\ge 2$ runs, meaning maximal consecutive blocks of equal bits. Write their lengths in order as $a_1,\ldots,a_r$. An occurrence of $p$ in $w$ is a strictly increasing tuple of positions in $w$ whose bits spell $p$. For $k\ge 1$, let $B_p(n,k)$ count the binary words of length $n$ with exactly $k$ occurrences of $p$.
    
    By Bruda's Theorem 1.4, $B_p(n,k)$ agrees for all sufficiently large $n$ with a polynomial of degree at most $D=\ell-r+1$. The zero polynomial has degree $-\infty$. Prove that the eventual polynomial has degree exactly $D$ if and only if one of the following cases holds.
    
    1. Some run has length $1$.
    2. All runs have length at least $2$ and $r=2$. Set $a=a_1$ and $b=a_2$. There are integers $b\le m\le b+k-1$ and $a\le u_1\le\cdots\le u_{m-b+1}\le a+k-1$ such that
    
       $$k=\sum_{j=1}^{m-b+1}\binom{m-j}{b-1}\binom{u_j}{a}.$$
    
    3. All runs have length at least $2$ and $r\ge 3$. There are integers $a_1\le A\le a_1+k-1$ and $a_r\le B\le a_r+k-1$ such that
    
       $$k=\binom{A}{a_1}\binom{B}{a_r}.$$

## Source or original work

    Glenn Bruda, Enumerating binary words restricted by subsequence frequency, arXiv:2607.02578v1 (30 June 2026), DOI 10.48550/arXiv.2607.02578. §4.2, final sentence, printed and PDF p. 19. Definitions 1.1–1.3 and Theorem 1.4, p. 2.

## Definitions and assumptions

    The alphabet is $\{0,1\}$. The count $k$ is any positive integer, and the word length $n$ ranges over the natural numbers. Distinct selections of positions count separately, and the selected positions need not be consecutive.
