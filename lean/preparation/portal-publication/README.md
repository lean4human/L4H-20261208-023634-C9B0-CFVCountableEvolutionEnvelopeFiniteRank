# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-rank criterion for countable evolution envelopes (Costoya–Fernández Ouaridi–Viruel Question 2.3)

## Original statement

    Let $K$ be a field and let $A$ be a $K$-vector space with a commutative bilinear product. Write $L_x(y)=xy$.
    
    1. In arbitrary dimension, prove that if $A$ admits an injective multiplicative $K$-linear map into an evolution algebra with a Hamel natural basis, then $\operatorname{im} L_x$ is finite-dimensional for every $x\in A$.
    2. Suppose $A$ has an at most countable Hamel basis. Prove that these finite-rank conditions are sufficient: there exist an at most countable set $J$, an evolution algebra structure on $E=K^{(J)}$, and an injective multiplicative $K$-linear map $f\colon A\to E$ such that
       $$
       E^2=f(A^2)\subseteq f(A).
       $$
       Thus $f(A)$ is an ideal of $E$. If $A$ is infinite-dimensional, $E$ has a natural basis indexed by $\mathbb N$.
    
    Together these give an exact criterion for algebraic evolution embeddability for sources with at most countable Hamel dimension. This is the countable-basis case of Costoya, Fernández Ouaridi and Viruel's Question 2.3, which is restated in the third sentence of Kaygorodov, Martín González and Viruel's Question 42.

## Source or original work

    Cristina Costoya, Amir Fernández Ouaridi and Antonio Viruel, Commutative algebras are ideals of evolution algebras, arXiv:2609.32784v1 (2026), DOI 10.48550/arXiv.2609.32784, §2, Question 2.3, p. 5. Restated in Ivan Kaygorodov, Cándido Martín González and Antonio Viruel, Evolution algebras: a survey of results and a list of open problems, arXiv:2610.22248v1 (2026), DOI 10.48550/arXiv.2610.22248, §2.2.6, Question 42, third sentence, p. 26.

## Definitions and assumptions

    The algebras are commutative with bilinear multiplication, and associativity and units are optional. A natural basis is a Hamel basis $(e_i)$ with $e_i e_j=0$ for $i\ne j$. Every element of $K^{(J)}$ is a finitely supported function $J\to K$. For an algebra $B$, $B^2$ denotes the linear span of all pair products $uv$ in $B$. The inclusion $E^2\subseteq f(A)$ gives $E f(A)\subseteq f(A)$, which is the ideal condition in a commutative algebra. An at most countable basis includes finite and empty bases.
