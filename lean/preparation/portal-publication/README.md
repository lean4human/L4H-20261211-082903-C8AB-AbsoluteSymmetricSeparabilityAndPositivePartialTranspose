# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do absolute symmetric separability and absolute symmetric PPT coincide?

## Original statement

    For every positive integer $d$, consider the two-particle symmetric subspace
    $$S=\mathbb C^d\vee\mathbb C^d=\operatorname{span}_{\mathbb C}\{v\otimes v:v\in\mathbb C^d\}\subseteq H=\mathbb C^d\otimes\mathbb C^d.$$
    Let $P$ be the orthogonal projection onto $S$ and let $\rho$ be any density operator on $H$ satisfying $P\rho P=\rho$. An operator $\sigma$ supported on $S$ is separable if it admits a finite decomposition
    $$\sigma=\sum_{r=1}^{n}(v_rv_r^*)\otimes(v_rv_r^*),\qquad v_r\in\mathbb C^d.$$
    The state $\rho$ is absolutely symmetric separable if $U\rho U^*$ is separable for every unitary $U$ on $S$. It is absolutely symmetric PPT if $P(U\rho U^*)^\Gamma P$ is positive semidefinite for every unitary $U$ on $S$, where $\Gamma$ is partial transposition on the second tensor factor.
    
    Do these two classes of states coincide for every positive local dimension? Prove or disprove the universal equivalence
    $$\bigl[\forall U\in\mathrm U(S),\ P(U\rho U^*)^\Gamma P\succeq 0\bigr]\quad\Longleftrightarrow\quad\bigl[\forall U\in\mathrm U(S),\ U\rho U^*\text{ is separable}\bigr].$$
    The implication from absolute symmetric separability to absolute symmetric PPT is established in the source. Its Theorem Two proves equality when $d=2$. The question concerns all positive local dimensions.

## Source or original work

    Gabriel Champagne, Nathaniel Johnston, Mitchell MacDonald and Logan Pipes, Spectral Properties of Symmetric Quantum States and Symmetric Entanglement Witnesses, first arXiv version, August 2021. Published in Linear Algebra and its Applications, 2022. Section Six, item e, printed page twenty. Definitions Two and Three in Section Four give the two classes of states.

## Definitions and assumptions

    Use the standard product basis of $H$. The density operator satisfies $\rho=\rho^*$, $\rho\succeq0$ and $\operatorname{Tr}(\rho)=1$, in addition to its symmetric support. The orthogonal projector is given by
    $$P(e_i\otimes e_j)=\tfrac12(e_i\otimes e_j+e_j\otimes e_i).$$
    Writing operators as matrices on $H$, the partial transpose is
    $$(A^\Gamma)_{(i,j),(k,l)}=A_{(i,l),(k,j)}.$$
    A unitary on $S$ acts on $H$ by its zero extension, characterized by
    $$PUP=U,\qquad U^*U=UU^*=P.$$
    The projection in the PPT test is applied on both sides after partial transposition. Positive semidefiniteness means Hermiticity and nonnegative quadratic form on every vector of $H$. The finite separable decomposition uses arbitrary complex vectors, so it includes all nonnegative real weights by scaling the vectors.
