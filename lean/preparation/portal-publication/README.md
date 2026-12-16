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

## Source attribution

Authors: László Babai

Location: Graph Isomorphism in Quasipolynomial Time, arXiv:1512.03547v2, §13.2, second paragraph, printed and PDF p. 81.

László Babai restates the question and gives the quasipolynomial-time algorithm in Corollary 1.1.2, via Theorem 1.1.1. The original proposer and proposal year are unknown. The fixed Formal Conjectures declaration supplies a comparison statement. The deterministic machine model follows Lean4Human’s admitted NP versus coNP target.

Previous manuscript commit: `55feb44d3aba1c955ad008859fc25860ca8b1f17`

## 中文题名

图同构问题的确定性多项式时间判定

## 中文题面

判定一般图同构问题是否属于 $\mathsf{P}$。具体而言，是否存在一台确定性图灵机和一个固定常数 $c$，使这台机器对每个二进制输入 $x$ 都在 $O((|x|+1)^c)$ 步内停机，并且恰好接受编码了一对同构的有限无向简单图的输入？

设两个图各有 $n$ 个顶点，邻接矩阵分别为 $A$ 和 $B$。对这样的有效输入，接受条件是存在一个顶点标号的置换 $\sigma$，且对所有满足 $0\le i,j<n$ 的 $i,j$ 都有
$$
A_{ij}=B_{\sigma(i),\sigma(j)}.
$$

## 中文假设

对于阶数为 $n\ge 0$ 的图，按从 $0$ 到 $n-1$ 给顶点编号。单图编码由 $1^n0$ 和按行排列的 $n^2$ 个邻接矩阵位组成，其中 $1^n$ 表示连续的 $n$ 个一。有效矩阵满足 $A_{ij}=A_{ji}$ 和 $A_{ii}=0$。输入恰好是两个单图编码依次拼接。

机器拒绝格式无效的位串，包括缺位、尾部多余位、矩阵不对称或对角线上有一的输入。机器也拒绝顶点数不同的有效图对。零顶点图的编码为 $0$，所以输入 $00$ 应当接受。允许孤立顶点。运行时间按完整输入的位长 $|x|$ 衡量。

## 中文来源说明

László Babai，《Graph Isomorphism in Quasipolynomial Time》，arXiv:1512.03547v2，2016 年 1 月 19 日。第 13.2 节第二段，印刷及 PDF 第 81 页。Babai 是这处可核实的重述者。
