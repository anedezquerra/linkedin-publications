---
title: "Non-overlap in 3D Mathematical Optimization"
subtitle: "Separating hyperplanes versus Lagrangian dual certificates"
author: "Technical publication companion | Research and science communication"
date: "December 2026"
geometry: margin=0.72in
fontsize: 10pt
colorlinks: true
linkcolor: blue
urlcolor: blue
toc: true
toc-depth: 1
numbersections: true
header-includes:
  - \usepackage{fancyhdr}
  - \usepackage{xcolor}
  - \pagestyle{fancy}
  - \fancyhf{}
  - \fancyhead[L]{\small\textcolor{blue!60!black}{OPERATIONS RESEARCH / TECHNICAL REFERENCE}}
  - \fancyfoot[L]{\small Non-overlap in convex polyhedral packing}
  - \fancyfoot[R]{\thepage}
  - \setlength{\headheight}{15pt}
---

\newpage

# Executive overview

How can mathematical optimization ensure that two three-dimensional solids do not occupy the same space? In cutting and packing (C&P), non-overlap is a central feasibility requirement, with important implications for logistics, additive manufacturing, CAD, robotics and material design. This document consolidates the LinkedIn publication, technical discussion, visual assets, learning resources and research roadmap.

The comparison concerns two mathematical representations of convex separation: explicit geometric separating hyperplanes and Lagrangian dual certificates derived from a convex-hull intersection problem. The informal term *Lagrange planes* refers here to the latter formulation, not a distinct class of physical planes. Neither approach is intrinsically superior; their relative usefulness depends on the contact policy, variable parameterization, bounds, solver and instance characteristics.

## Research context

- **Master's thesis (2020):** Aned Esquerra Arguelles, *Bin packing applications in additive manufacturing*, UANL, Chapter 2, §2.5, printed pp. 20–23; Chapter 3, §3.4.4, pp. 41–44. Develops convex-combination and Lagrangian formulations for placement conditions, with applications to rigid tetrahedra and additive manufacturing.
- **Doctoral thesis (2026):** Aned Esquerra Arguelles, *Empaquetamiento de cuerpos poliedrales deformables: el caso de tetraedros en recipientes convexos*, UANL, Chapter 2, §§2.4–2.6, printed pp. 21–28; Chapter 3, §§3.6–3.9, pp. 64–72. Develops separating hyperplanes and candidate-axis formulations for convex polyhedra, including variable geometry and deformation.

Figure 2.3 of the doctoral thesis (printed p. 22) illustrates support hyperplanes for convex sets in two and three dimensions. Figure 1.3 of the master's thesis (printed p. 7) illustrates the build-volume packing problem: arranging multiple parts inside a manufacturing chamber. These are research-context references rather than new experimental evidence comparing the formulations.

## Scope and assumptions

Both objects are nonempty, compact, convex, full-dimensional polyhedra unless explicitly stated otherwise. Boundary contact may be allowed or prohibited, depending on the application. Nonconvex objects require additional treatment, for example decomposition into convex components. Claims of exactness concern the mathematical formulation under these assumptions, not a guarantee that a numerical solver finds a global optimum.

\newpage

# Geometric separating hyperplanes

Let $A=\operatorname{conv}\{a_1,\ldots,a_S\}$ and $B=\operatorname{conv}\{b_1,\ldots,b_L\}$, where the vertices belong to $\mathbb R^d$ (typically $d=3$). A plane is defined by

$$H=\{x:n^Tx=c\},\qquad n\ne0.$$

A weak separation certificate is

$$n^Ta_i\le c\quad\forall i,\qquad n^Tb_j\ge c\quad\forall j.$$

Equivalently,

$$\max_i n^Ta_i\le\min_j n^Tb_j.$$

Linear functions attain extrema on vertices of a compact polytope; therefore checking all vertices suffices to separate the convex hulls. Weak separation permits shared boundary points but excludes intersection of interiors for full-dimensional convex bodies. For positive clearance $\delta$, choose $\|n\|_2=1$ and impose

$$n^Ta_i\le c-\delta/2,\qquad n^Tb_j\ge c+\delta/2.$$

For fixed compact convex sets, such a unit-normal certificate exists if and only if their Euclidean distance is at least $\delta>0$. The normalization prevents the trivial zero normal and gives the margin physical units.

## Separating Axis Theorem (SAT)

For convex polyhedra in three dimensions, a complete finite set of candidate axes consists of face normals from both polyhedra and nonzero cross products of their edge directions. For each candidate, project the vertices to intervals. A separating axis exists when the intervals are disjoint (strict separation) or just touch (weak separation). Ignore near-zero cross products and handle numerical tolerances carefully. Two tetrahedra have at most eight face-normal candidates and 36 edge-pair cross products before deduplication, ignoring signs; both orientations must be tested when the direction is fixed.

## Continuous versus disjunctive formulations

With variable vertex coordinates, the products $n^Ta_i$ and $n^Tb_j$ are generally bilinear. A continuous free-normal formulation does not inherently require binary variables. If a finite axis set is chosen, binary activation variables may encode the disjunction that at least one axis separates the pair. Big-M bounds must be valid and preferably tight; indicator constraints may be useful where supported. A fixed candidate-axis subset is not necessarily exact for continuously rotating or deforming objects.

Advantages include geometric interpretability, compact free-normal formulations and efficient fixed-geometry checks. Limitations include bilinear coupling, normalization, degenerate axes and potentially expensive disjunctions.

\newpage

# Lagrangian primal–dual formulation

## Convex-hull intersection LP

A point belongs to both convex hulls if there are nonnegative coefficients $\lambda_i,\mu_j$ satisfying

$$\sum_i\lambda_i a_i=\sum_j\mu_j b_j,\qquad
\sum_i\lambda_i=\sum_j\mu_j=1.$$

The master's thesis reformulates this as an always-feasible, bounded LP when the vertices are fixed:

$$\begin{aligned}
z^*=\max_{\lambda,\mu}\quad &\sum_i\lambda_i+\sum_j\mu_j\\
\text{s.t.}\quad &\sum_i\lambda_i a_i-\sum_j\mu_j b_j=0,\\
&\sum_i\lambda_i\le1,\quad\sum_j\mu_j\le1,\\
&\lambda_i\ge0,\quad\mu_j\ge0.
\end{aligned}$$

The origin of coefficient space is feasible; the objective cannot exceed 2. An optimum of 2 implies that both coefficient sums are 1 and the hulls share a point. Conversely, a common point gives a feasible objective of 2. Therefore $z^*=2$ if and only if $A\cap B\ne\varnothing$ (including tangency), and $z^*<2$ if and only if the compact hulls are disjoint.

## Lagrangian and dual derivation

Introduce a free multiplier $v\in\mathbb R^d$ and nonnegative scalars $\alpha,\beta$ for the two upper-bound constraints. For the maximization convention used here:

$$\begin{aligned}
\mathcal L={}&\sum_i\lambda_i+\sum_j\mu_j\\
&+v^T\left(\sum_i\lambda_i a_i-\sum_j\mu_j b_j\right)\\
&-\alpha\left(\sum_i\lambda_i-1\right)
-\beta\left(\sum_j\mu_j-1\right)\\
={}&\alpha+\beta+\sum_i\lambda_i(1+v^Ta_i-\alpha)\\
&+\sum_j\mu_j(1-v^Tb_j-\beta).
\end{aligned}$$

Taking the supremum over nonnegative coefficients gives the dual:

$$\begin{aligned}
\min_{v,\alpha,\beta}\quad &\alpha+\beta\\
\text{s.t.}\quad &\alpha\ge1+v^Ta_i\quad\forall i,\\
&\beta\ge1-v^Tb_j\quad\forall j,\\
&\alpha,\beta\ge0,\quad v\text{ free}.
\end{aligned}$$

\newpage

**Sign convention:** the two vertex sets must have opposite signs under the stated primal equality. The printed dual inequalities in the master's thesis (§2.5, eqs. 2.10 and 2.14) appear to have a sign inconsistency relative to its Lagrangian (eq. 2.7); this reference uses the algebraically consistent derivation. Reversing the equality reverses both signs, not just one.

# Separation certificate and equivalence

Strong LP duality holds for each fixed pair because the primal is feasible and bounded. Hence the two optimal objective values agree. A feasible dual certificate with

$$\alpha+\beta<2$$

is sufficient to prove strict disjointness by weak duality; conversely, if the hulls are disjoint, strong duality ensures that such a certificate exists.

Rearranging the dual inequalities gives

$$\max_i v^Ta_i\le\alpha-1<1-\beta\le\min_j v^Tb_j.$$

Thus $v$ is a geometric separating direction and any plane offset strictly between the two central bounds separates the objects. In particular the midpoint offset is $c=(\alpha-\beta)/2$. The strict inequality also rules out $v=0$. This establishes the relationship between the formulations, rather than a claim that the Lagrangian approach defines fundamentally different geometry.

## What changes when contact is permitted?

The LP test $z^*<2$ excludes boundary contact as well as interior intersection. The weak plane certificate permits contact. A comparison must align the physical requirement: either impose the same positive clearance in both models or compare formulations of weak separation. Merely changing the dual threshold to $\alpha+\beta\le2$ is not sufficient, since $v=0$ and $\alpha=\beta=1$ then give a trivial certificate for every pair. A nonzero normalized separating normal with weak projection inequalities is an appropriate contact-permitting alternative.

Strict inequalities are generally not directly supported by numerical optimization solvers. Replacing $\alpha+\beta<2$ with $\alpha+\beta\le2-\varepsilon$ introduces a dimensionless certificate margin. It is not generally equivalent to a prescribed Euclidean clearance unless the normal and relevant scale are controlled. Validate residuals and geometric distances independently.

## Dual-only versus full primal–dual embedding

A complete primal–dual optimality embedding may include primal feasibility, dual feasibility, and equality of objectives (or complementary slackness). The dual-only certificate avoids the additional $S+L$ convex-combination variables and does not need complementary slackness to prove disjointness. For variable vertices, both embeddings can still be nonconvex because of products of multipliers and coordinates.

For a pair of tetrahedra in 3D, a single plane formulation uses three normal components and one offset, while the dual-only formulation uses three components and two multipliers. A full primal–dual embedding adds eight convex-combination coefficients to the latter. These counts exclude the original geometry variables, bounds and any axis-selection variables. They illustrate why the chosen formulation, rather than the label alone, determines model size.

\newpage

# Comparison and practical trade-offs

| Criterion | Separating hyperplanes | Lagrangian primal–dual |
|:--|:--|:--|
| Foundation | Convex separation theorem | LP weak and strong duality |
| Main certificate | Nonzero normal and projection bounds | Dual multipliers and objective threshold |
| Boundary contact | Weak inequalities permit it | Strict certificate excludes it |
| Fixed geometry | SAT or plane feasibility | Linear programming |
| Variable geometry | Generally bilinear | Generally bilinear |
| Auxiliary variables | Normal and offset; optional binaries | Dual multipliers; optional primal variables |
| Main risks | Degenerate normals, weak Big-M, incomplete axes | Scaling, dual signs, tolerance and extra coupling |
| Typical use | Collision screening, direct packing constraints | Optimization-derived feasibility certificates |

## Implementation in deformable packing

In rigid packing, global vertices may be expressed as $a_i=R\bar a_i+t$, with $R^TR=I$ and $\det R=1$. In deformable packing, vertex coordinates themselves may be variables, with constraints controlling edge lengths, volume or surface area. For convex containers $\Omega$, enforcing all vertices in $\Omega$ ensures convex-hull containment. Separation constraints alone do not prevent a tetrahedron from flattening or losing its intended shape; additional geometric integrity constraints are required.

The number of unordered pairs among $N$ objects is $N(N-1)/2$. Both pairwise formulations therefore introduce quadratically many pair relations if every pair is modeled explicitly. This count does not imply a polynomial-time global optimization algorithm. Bounding-volume screening and iterative constraint generation can reduce practical burden, but omitted pairs must be checked before accepting the final layout.

## Use cases and decision guidelines

For fixed-geometry collision detection, SAT is often a practical baseline. For direct continuous vertex-based packing, free-normal constraints provide a compact geometric model. When algebraic certificates or duality-based extensions are important, dual-only or full primal–dual formulations deserve evaluation. For additive manufacturing, specify physical clearance to prevent interference; for dense packing, distinguish permissible contact from penetration. Nonconvex shapes may be decomposed into convex parts, with pairwise checks across relevant parts.

No measured superiority, runtime improvement or stronger relaxation is asserted for either formulation. Those claims would require controlled experiments with matching contact semantics, bounds and solvers.

\newpage

# Publication infographic and workflow

![Final corrected infographic: geometric separation versus Lagrangian primal–dual certification.](../assets/nonoverlap_separating_vs_lagrangian_corrected.png){width=100%}

The final graphic preserves the agreed navy header/footer, light body, two rounded technical panels, teal and purple accents, geometric tetrahedron illustration and shared-principle banner. The PNG and editable SVG are preserved in the repository. Earlier inaccurate concept renders are deliberately excluded. The graphic's mention of extra variables/KKT applies to full primal–dual variants, not necessarily the dual-only certificate.

## Visual design specification

Landscape composition, navy header and footer, white/icy-blue body, two equal rounded panels. Left: teal geometric objects and separating plane with normal; right: convex-hull LP and sign-consistent dual certificate with purple emphasis. Include compact advantages and limitations, a shared-principle banner and a screening–certification–optimization sequence. Maintain readable typography and avoid universal performance claims.

\newpage

## Decision workflow

![Rendered decision workflow based on the discussion's conceptual diagram.](../assets/workflow.png){width=93%}

The editable Graphviz source and the original Mermaid blueprint are archived separately. The rendered workflow is a supporting technical diagram, not a replacement for the final publication infographic. In a hybrid implementation, SAT can screen candidate layouts, the LP or plane constraints can supply certificates, and a local or global nonlinear solver can optimize the overall layout. Independent final geometry validation remains necessary.

\newpage

# Learn More: curated technical resources

## Lagrangian placement conditions — scientific paper

Litvinchev, I. S., Romanova, T. E., Corrales-Diaz, R., Esquerra-Arguelles, A., and Martinez-Noa, A. (2020). *Lagrangian Approach to Modeling Placement Conditions in Optimized Packing Problems*. Mobile Networks and Applications, 25, 2126–2133.

[DOI: 10.1007/s11036-020-01554-y](https://doi.org/10.1007/s11036-020-01554-y) | [DBLP record](https://dblp.org/rec/journals/monet/LitvinchevRCEM20)

**Usage:** Study placement constraints through optimization and Lagrangian multipliers.  
**Use Case:** Polyhedral packing with translations, rotations and distance constraints.  
**Importance:** Directly connects the research topic to optimization-derived placement conditions.

## Convex Optimization — textbook

Boyd, S. and Vandenberghe, L. (2004). *Convex Optimization*. Cambridge University Press. [Stanford book website](https://web.stanford.edu/~boyd/cvxbook/).

**Usage:** Read Chapter 2.5 on separation and Chapter 5 on duality.  
**Use Case:** Derive geometric feasibility and dual certificates.  
**Importance:** Establishes the theoretical connection between convex geometry and optimization.

## Separating Axis Theorem — educational resource

Kansas State University, CIS 580 textbook. [Separating Axis Theorem](https://textbooks.cs.ksu.edu/cis580/04-collisions/04-separating-axis-theorem/).

**Usage:** Learn projection-based collision detection.  
**Use Case:** Implement convex polygon screening before extending to 3D polyhedra.  
**Importance:** Provides a practical introduction to the SAT concept.

## SciPy — official documentation

[scipy.optimize.linprog](https://docs.scipy.org/doc/scipy/reference/generated/scipy.optimize.linprog.html).

**Usage:** Implement the intersection LP, for example with HiGHS.  
**Use Case:** Verify separated, tangent and overlapping tetrahedra.  
**Importance:** Enables reproducible computational experiments and residual checks.

## Flexible Collision Library — GitHub

[flexible-collision-library/fcl](https://github.com/flexible-collision-library/fcl).

**Usage:** Explore collision, distance and convex-shape interfaces.  
**Use Case:** Independently validate candidate layouts from an optimization solver.  
**Importance:** Supports practical geometric verification in research implementations.

\newpage

# Foundation career and study plan

## Phase 1 — Fundamentals (weeks 1–2)

Study convex sets, convex combinations, polyhedral representations, supporting and separating hyperplanes, LP duality and KKT conditions. Derive both formulations for two fixed tetrahedra. Explain why a normalized nonzero normal is necessary in weak separation and why the LP threshold distinguishes intersection from strict disjointness.

**Deliverable:** A short mathematical note with derivations and three hand-constructed examples: positive separation, boundary contact and interior intersection.

## Phase 2 — Applied practice (weeks 3–4)

Build a Python experiment generating reproducible tetrahedron pairs. Implement SAT and the convex-hull intersection LP in SciPy. Include near-parallel edges, small clearances, different coordinate scales and near-degenerate geometries. Compare decisions only after harmonizing the contact policy.

**Deliverable:** A notebook with deterministic seeds, geometric visualizations, primal and dual residuals, solver status, runtime and discrepancy analysis. Use an independent collision library to validate ambiguous cases.

## Phase 3 — Advanced mastery (ongoing)

Integrate both approaches into vertex-based nonconvex packing models. Compare free-normal planes, dual-only certificates, full primal–dual embeddings and disjunctive SAT variants where applicable. Explore convex decomposition, dynamic constraint generation, warm-starts, valid relaxations, local/global solver hybridization and cluster-based decomposition.

**Deliverable:** A reproducible benchmark with matched instances, tolerances, contact semantics, compute budgets and solver settings. Record time to first feasible layout, final objective, geometric violations, variable and constraint counts, memory, and optimality gaps when certified bounds exist.

## Research roadmap and open questions

The central research question is under which geometric and computational conditions one formulation offers measurable advantages over another. Test the effect of deformation, instance size, scaling, shape complexity and clearance on runtime and feasibility. Compare models using the same objective and equivalent feasible sets. Evaluate whether adaptive hybridization can improve scalability without compromising geometric validity. The roadmap is a proposal for future work, not a report of completed comparative experiments.

\newpage

# Appendix: LinkedIn publication text

## Separating Planes vs. Lagrangian Duality: How Do We Prevent Objects from Overlapping?

**How can mathematical optimization guarantee that two 3D objects never occupy the same space?**

In Cutting & Packing (C&P), collision avoidance is more than a geometric problem: it directly influences model complexity, feasibility, and solver performance. Two powerful approaches are **Separating Hyperplanes** and **Lagrangian Primal–Dual Formulations**. Although mathematically connected, they provide different modeling strategies.

### 1. Separating Hyperplanes — The Geometric Approach

Consider two convex polyhedra A and B, represented by their vertices.

Non-overlapping interiors can be guaranteed if a nonzero vector n defines a plane separating every vertex of A from every vertex of B:

$$\max_i n^Ta_i\le\min_j n^Tb_j.$$

This is the geometric principle underlying the Separating Axis Theorem (SAT).

Advantages:
- Direct geometric interpretation.
- Efficient collision detection for fixed geometries.
- Natural integration with computational geometry and CAD systems.

Limitations:
- Variable geometry introduces nonlinear constraints.
- Choosing among candidate axes may require disjunctive constraints or binary variables.
- Normalization, degeneracy, and Big-M values require careful treatment.

### 2. Lagrangian Duality — The Optimization Approach

Instead of constructing separation directly, we formulate an optimization problem to test whether two convex hulls share a point.

Using convex-combination variables $\lambda$ and $\mu$:

$$z^*=\max\left[\sum_i\lambda_i+\sum_j\mu_j\right].$$

Subject to:

$$\sum_i\lambda_i a_i=\sum_j\mu_j b_j.$$

$$\sum_i\lambda_i\le1,\quad\sum_j\mu_j\le1,\quad\lambda,\mu\ge0.$$

The result provides an exact geometric test:

- **$z^*=2$:** The objects intersect or touch.
- **$z^*<2$:** The objects are strictly disjoint.

Lagrangian duality transforms this test into a system of inequalities involving dual variables and geometric coordinates.

Advantages:
- Algebraic certificates derived from optimization duality.
- Naturally extends to optimization-based placement formulations.
- Can incorporate geometric conditions into larger nonlinear models.

Limitations:
- Additional primal/dual variables may increase model size.
- KKT-based formulations can introduce complementarity and nonconvexity.
- Numerical tolerances require particular attention near contact.

### 3. The Critical Difference

**Separating planes ask:** Can we find a geometric direction that separates these objects?

**Lagrangian duality asks:** Can optimization duality certify that these objects have no common point?

Importantly, the Lagrangian formulation ultimately produces a certificate of the same geometric separation.

**Neither approach is universally superior.** Performance depends on geometry, formulation strength, solver architecture, and the number of objects.

**Research opportunity:** Hybrid strategies combining fast SAT collision screening, optimization-derived separation certificates, and nonlinear/global optimization may offer promising improvements for large-scale 3D packing.

This becomes particularly interesting for **deformable tetrahedra**, where vertex coordinates are decision variables and geometric conservation constraints must also be satisfied.

**Discussion:** Which formulation would you choose for an optimization model containing hundreds of deformable polyhedra?

#MathematicalOptimization #OperationsResearch #ComputationalGeometry #BinPacking #NonlinearProgramming #ConvexOptimization #AdditiveManufacturing #Research


## Editorial and provenance notes

This companion uses the supplied thesis sections and the publication discussion, with added derivations and clarifications explicitly identified as technical synthesis. The DOI has been corrected using the DBLP record. The full original thesis PDFs are not copied into the distribution. The final corrected graphic is unchanged; preliminary inaccurate renders are excluded. The proposed benchmark has not been executed.
