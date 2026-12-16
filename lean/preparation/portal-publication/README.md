# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Graph Isomorphism Problem in Deterministic Polynomial Time

## Original statement

    Decide whether the general graph isomorphism problem belongs to $\mathsf{P}$. Specifically, does there exist one deterministic Turing machine that halts on every binary input within $O((|x|+1)^c)$ steps for some fixed $c$ and accepts exactly the encodings $x$ of pairs of isomorphic finite simple undirected graphs?
    
    For two graphs on the same $n$ vertices with adjacency matrices $A$ and $B$, the acceptance condition for a valid pair is that there exists a permutation $\sigma$ of the vertex labels satisfying
    $$
    A_{ij}=B_{\sigma(i),\sigma(j)} \qquad\text{for all }0\le i,j<n.
    $$

## Source or original work

    László Babai, Graph Isomorphism in Quasipolynomial Time, arXiv:1512.03547v2, 19 January 2016. Section 13.2, second paragraph, printed and PDF p. 81. Babai is the author of this documented restatement.

## Definitions and assumptions

    For a graph of order $n\ge 0$, label the vertices from $0$ through $n-1$. Its code is $1^n0$ followed by the $n^2$ bits of its adjacency matrix in row order. Here $1^n$ means $n$ consecutive one bits. A valid matrix satisfies $A_{ij}=A_{ji}$ and $A_{ii}=0$. The input is exactly the first graph code followed by the second.
    
    The machine rejects malformed strings, including strings with missing or trailing bits, nonsymmetric matrices or nonzero diagonal entries. It also rejects valid graph pairs with different vertex counts. A graph with no vertices has code $0$, so the input $00$ is accepted. Isolated vertices are allowed. The time bound is measured in the total encoded bit length $|x|$.
