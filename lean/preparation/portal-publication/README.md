# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Abiad and Ghasemi Nezhad’s Question 1 on Polynomial Growth of Compatible Fort Collections

## Original statement

    Let $(G_i)_{i\in I}$ be a family of finite simple graphs, write $n_i=|V(G_i)|$, and let $cs(G_i)$ count the nonempty compatible collections of forts in $G_i$. Is it true for every such family that $\exists C,d\in\mathbb{N}\ \forall i\in I,\ cs(G_i)\le C(n_i+1)^d$ if and only if $\exists N\in\mathbb{N}\ \forall i\in I,\ n_i\le N$?

## Source or original work

    Aida Abiad and Sina Ghasemi Nezhad, Fort Abundance in Zero Forcing, arXiv:2609.11754v1 (2026), §3, Question 1, printed p. 8 (arXiv v1).

## Definitions and assumptions

    Graphs may be empty or disconnected. A fort is any nonempty set $F\subseteq V(G)$ such that $|N_G(v)\cap F|\ne 1$ for each $v\notin F$, where $N_G(v)$ is the open neighborhood of $v$. A collection $\mathcal C$ is compatible if it is a nonempty set of forts and, for all distinct $A,B\in\mathcal C$ and all $v\in A\cap B$, some $D\in\mathcal C$ satisfies $D\subseteq (A\cup B)\setminus\{v\}$. The vertex types may vary with $i$. The constants $C,d$ must work for the entire family. This bound is equivalent to domination by a single real polynomial in the order.
