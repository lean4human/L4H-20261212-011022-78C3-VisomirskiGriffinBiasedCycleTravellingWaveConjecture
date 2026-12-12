# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Visomirski–Griffin conjecture on travelling waves in biased cycles

## Original statement

    For every such $n,a,D$, suppose that either $n$ is odd and $a<0$, or $n\ge 5$ and $a>0$. Does the travelling-wave system undergo a Hopf bifurcation with a limit cycle at the uniform equilibrium as the speed parameter $c$ varies?
    
    More precisely, is there a speed $c_0\ne 0$ at which a simple pair of eigenvalues $\pm i\omega$, with $\omega>0$, crosses the imaginary axis with nonzero derivative of its real part and all other eigenvalues lie off the imaginary axis? On one side of $c_0$, for every nonzero speed $c$ sufficiently close to $c_0$, the conjecture requires a nonconstant periodic solution $(U,V)$ whose orbit is isolated among periodic orbits at that speed. The profiles must satisfy $U_i(z)>0$ for all $i,z$ and $\sum_i U_i(z)=1$ for all $z$. As $c$ tends to $c_0$ on that side, the orbits can be chosen to approach the uniform equilibrium uniformly in $z$, with least periods tending to $2\pi/\omega$.
    
    Each such orbit gives a nonconstant travelling-wave solution $u_i(x,t)=U_i(x+ct)$ of the spatial replicator equation.

## Source or original work

    Matthew Visomirski and Christopher Griffin, Coherent Structures and Travelling Waves in Spatial Replicators from a Biased Volterra Lattice. First arXiv version, Section Three, Conjecture One, pages fourteen and fifteen.

## Definitions and assumptions

    Let $n\ge 3$ be an integer with $n\ne 4$. Use indices modulo $n$. The bias $a$ and the diffusion coefficient $D$ are real, with $a>-1$ and $D>0$. The directed-cycle payoff matrix $A$ acts by $(Au)_i=(1+a)u_{i-1}-u_{i+1}$. Put $F_i(u)=u_i((Au)_i-u^{\mathsf T}Au)$.
    
    The one-dimensional spatial replicator equation is
    $$\partial_t u_i=F_i(u)+D\,\partial_x^2u_i.$$
    With $z=x+ct$, the travelling-wave system at speed parameter $c\in\mathbb R$ is
    $$U_i'=V_i,\qquad D V_i'=cV_i-F_i(U),$$
    where primes denote differentiation in $z$. Its uniform equilibrium is $U_i=1/n$ and $V_i=0$ for every $i$.
