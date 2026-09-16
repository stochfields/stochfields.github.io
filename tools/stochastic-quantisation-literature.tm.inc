<section|Annotated review of recent work>

<label|sq-annotated>

<sf-callout|<with|font-series|bold|Organisation.> Each entry states the
principal result, then discusses what it makes possible and which
assumptions limit its scope. Entries are grouped by model and method so
related constructions can be compared.>

Here \Precent\Q means 2016 onward. Older foundations are covered on the
<notes-link|foundations and techniques page|stochastic-quantisation.tm> and
in the complete bibliography.

<subsection|Scalar polynomial and exponential fields>

<label|reading-1>

<paperreview|Global elliptic and parabolic <math|\<Phi\><rsup|4>>
models|<cite|GubinelliHofmanova2018>|This work develops global solution
theory for elliptic and parabolic <math|\<Phi\><rsup|4>> equations on
Euclidean space using paracontrolled analysis and deterministic a priori
estimates. It shows how renormalised local expansions can be combined with
coercivity to control solutions beyond the local fixed-point regime,
including settings without compact spatial volume.|The estimates make
global control a problem in nonlinear PDE analysis and allow it to be
obtained independently of an invariant measure. Their extension to other
models depends on finding a comparable coercive structure.>

<paperreview|A PDE construction of the Euclidean <PhiFourThree>
field|<cite|GubinelliHofmanova2021>|The authors construct the
three-dimensional <math|\<Phi\><rsup|4>> field directly through elliptic
and parabolic PDE estimates, including the infinite-volume limit. The
construction yields a translation-invariant, non-Gaussian random
distribution and establishes key Euclidean-field properties, including
reflection positivity in the appropriate formulation.|The construction
joins ultraviolet renormalisation to infinite-volume estimates. Rotation
invariance and clustering are not established, and uniqueness of the
limiting field remains a separate question.>

<paperreview|Fractional <PhiFourThree> in the full subcritical
regime|<cite|DuchGubinelliRinaldi2023>|Duch, Gubinelli, and Rinaldi treat
parabolic stochastic quantisation for the fractional
<math|\<Phi\><rsup|4><rsub|3>> model throughout its subcritical range. A
flow-equation analysis resolves ultraviolet singularities, while a coercive
remainder equation produces global solutions and invariant fields with
translation invariance, reflection positivity, and strong quartic
exponential-tail control.|The proof combines a scale-by-scale treatment of
singularities with a separate coercive remainder estimate. Reaching the
critical endpoint would require control beyond this subcritical
construction.>

<paperreview|The large-field problem in coercive singular
PDEs|<cite|ChevyrevGubinelli2025>|This preprint isolates a general
deterministic mechanism for a priori estimates in equations of the form
<math|\<cal-L\>*\<phi\>=P<around|(|\<phi\>,\<nabla\>*\<phi\>|)>+f<around|(|\<phi\>,\<nabla\>*\<phi\>|)>*\<xi\>>,
covering rough differential equations and singular parabolic PDEs.
Coercivity of the polynomial drift, together with local-to-global scaling
estimates, controls solutions without probabilistic cancellations at the
large-field stage.|This isolates the deterministic estimates needed after
the stochastic objects have been constructed. The coercivity assumptions
are central; equations with gauge degeneracy or noncoercive drift need
additional structure.>

<paperreview|Large deviations of the <PhiFourThree>
measure|<cite|KloseMayorcas2024>|Klose and Mayorcas derive a
large-deviation principle for the three-dimensional <math|\<Phi\><rsup|4>>
measure in a varying-temperature regime using the stochastic quantisation
equation. They identify the rate function with the renormalised action up
to the expected additive normalisation and obtain the result dynamically
rather than solely through static measure estimates.|The result links
equilibrium asymptotics to the small-noise dynamics. A large-deviation
principle describes the leading exponential cost, while phase coexistence
and precise asymptotic prefactors require finer analysis.>

<paperreview|A simple stochastic-quantisation construction of
sine--Gordon|<cite|GubinelliHairerOhZine2024>|The authors give a
streamlined PDE construction of the sine--Gordon measure below the first
threshold <math|\<beta\><rsup|2>\<less\>4*\<pi\>>, in finite and infinite
volume, through the parabolic model. They also establish pathwise global
well-posedness of the finite-volume hyperbolic sine--Gordon equation for
<math|\<beta\><rsup|2>\<less\>2*\<pi\>>.|The estimates connect parabolic
construction with hyperbolic dynamics. The parameter restrictions differ:
the parabolic argument assumes <math|\<beta\><rsup|2>\<less\>4*\<pi\>>,
while the hyperbolic theorem requires <math|\<beta\><rsup|2>\<less\>2*\<pi\>>.>

<paperreview|The FBSDE approach to sine--Gordon up to
<math|6*\<pi\>>|<cite|GubinelliMeyer2024>|Gubinelli and Meyer use a
scale-decomposed forward--backward stochastic differential equation to
construct the full-space sine--Gordon field for
<math|\<beta\><rsup|2>\<less\>6*\<pi\>>. The representation yields large
deviations, integrability, and Osterwalder--Schrader-type structural
properties. At nonzero interaction, finite-volume singularity relative to
the Gaussian free field holds for <math|4*\<pi\>\<leq\>\<beta\><rsup|2>\<less\>6*\<pi\>>;
below <math|4*\<pi\>> the finite-volume measure is absolutely continuous.
Infinite-volume uniqueness and exponential decay of correlations of bounded
Lipschitz local observables are proved at sufficiently small coupling.|The
scale-dependent representation yields both a construction and quantitative
information about the field. The endpoint <math|6*\<pi\>> and the full
subcritical range below <math|8*\<pi\>> are outside the result. Existence
at arbitrary coupling must be distinguished from the small-coupling
uniqueness and correlation estimates.>

<paperreview|Decay of correlations for the exponential Euclidean
field|<cite|GubinelliHofmanovaRana2024>|This work proves quantitative decay
of correlations for the two-dimensional exponential, or Høegh--Krohn, field
using stochastic quantisation. It develops complementary
pathwise-coupling/PDE and Malliavin-derivative approaches, connecting decay
of dependence to stability of the singular equation under perturbations of
the noise.|The two proofs relate spatial decorrelation to the stability of
the equation under changes in its noise. Their dependence on the structure
of the exponential interaction makes the corresponding estimates for
nonconvex models a further problem.>

<paperreview|The torus <math|exp <around|(|\<Phi\>|)><rsub|2>>
stochastic-quantisation equation|<cite|HoshinoKawabiKusuoka2019>|Hoshino,
Kawabi, and Kusuoka prove global existence and uniqueness for the
stochastic quantisation equation associated with the two-dimensional
exponential field on the torus in its <math|L<rsup|2>> regime. They
identify the pathwise solution with the diffusion canonically associated to
the Gibbs measure through Dirichlet-form methods.|The identification
connects a pathwise SPDE construction to the canonical equilibrium process.
The theorem concerns the torus and the <math|L<rsup|2>> regime; larger
parameter ranges and infinite volume require additional arguments.>

<paperreview|Stochastic quantisation of Liouville conformal field
theory|<cite|OhRobertTzvetkovWang2020>|Oh, Robert, Tzvetkov, and Wang
construct the stochastic quantisation dynamics for Liouville conformal
field theory on compact surfaces. In the stated parameter regime they
obtain global dynamics and invariance of the Liouville quantum-gravity
measure, including higher-genus surfaces and the geometric zero-mode
structure.|The dynamics incorporates the curvature and zero-mode terms of
Liouville theory. Its analytic parameter range is narrower than the full
range in which the equilibrium measure can be constructed.>

<paperreview|Elliptic stochastic quantisation of
sinh--Gordon|<cite|barashkovEllipticStochasticQuantization2021>|Barashkov
and De Vecchi construct the two-dimensional sinh--Gordon field through an
elliptic stochastic quantisation equation. In the <math|L<rsup|2>> regime
they prove existence and uniqueness, convergence of lattice approximations,
dimensional reduction, Osterwalder--Schrader axioms, and exponential decay
of correlations.|This gives an elliptic route from a random equation to a
field with reconstruction and correlation properties. Convexity and the
<math|L<rsup|2>> parameter restriction are essential to the argument.>

<paperreview|The Anderson stochastic-quantisation
equation|<cite|EulryMouzardRobert2024>|Eulry, Mouzard, and Robert study a
stochastic quantisation equation on a compact surface whose linear operator
contains multiplicative spatial white noise, alongside independent
space--time noise. They construct the Anderson Gaussian free field and its
nonlinear Gibbs perturbation, then prove almost-sure global well-posedness
and invariance.|The Gaussian reference field itself now depends on a
singular random environment. The construction is conditional on that
environment and on a compact surface; it does not address the
infinite-volume problem.>

<paperreview|Weighted exponential quantum
fields|<cite|KusuokaNagoji2025>|Kusuoka and Nagoji treat a weighted
exponential interaction whose drift may have both signs, removing the
monotonicity available in the usual exponential model. They prove unique
global solutions for a class of initial conditions in the <math|L<rsup|2>>
regime and identify the dynamics with the canonical Dirichlet-form
process.|Sign-changing weights remove the direct monotonicity of the usual
exponential model. The initial-data class and parameter restriction specify
where global control and identification with the equilibrium process can
still be proved.>

<subsection|Elliptic, variational, and intrinsic formulations>

<label|reading-2>

<paperreview|Elliptic stochastic quantisation and dimensional
reduction|<cite|AlbeverioDeVecchiGubinelli2020>|Albeverio, De Vecchi, and
Gubinelli give a rigorous elliptic stochastic-quantisation mechanism in
which a field in <math|d+2> dimensions solves a random elliptic equation
and its restriction has the law of a <math|d>-dimensional Gibbs field.
Supersymmetry and noncommutative-probability ideas provide the
dimensional-reduction identity while resolving gaps in earlier
formulations.|Dimensional reduction identifies the field through
restriction in space, without a long auxiliary-time limit. The
supersymmetric identity and the required solution theory are
model-dependent; global solvability is not supplied by the identity alone.>

<paperreview|Elliptic quantisation of two-dimensional
QFTs|<cite|albeverio2019elliptic>|This sequel applies elliptic stochastic
quantisation to concrete two-dimensional polynomial and exponential field
theories, proving existence and uniqueness in representative finite- and
infinite-volume settings and recovering the desired Gibbs laws through
dimensional reduction.|These examples show how dimensional reduction can
support continuum field constructions. The main analytic work lies in
establishing the singular elliptic equation and the hypotheses needed to
identify its law.>

<paperreview|A variational method for <PhiFourThree>|<cite|BarashkovGubinelli2020>|Barashkov
and Gubinelli represent the Laplace transform of the finite-volume
<math|\<Phi\><rsup|4><rsub|3>> measure as the value of a stochastic
optimal-control problem along a scale-regularised Gaussian process. After
renormalising the control functional, <math|\<Gamma\>>-convergence produces
a variational description of the unregularised field.|The variational
formulation makes coercivity and compactness available for the construction
of the measure. Infinite volume and long-distance properties require
estimates beyond this finite-volume result.>

<paperreview|Variational Euclidean fields in infinite
volume|<cite|BarashkovGubinelli2021>|The infinite-volume extension proves
tightness and a large-deviation principle for
<math|\<varphi\><rsup|4><rsub|2>> without spatial cutoffs and describes
limiting fields through a weak FBSDE. It also treats the exponential model
through its full <math|L<rsup|1>> regime
<math|\<beta\><rsup|2>\<less\>8*\<pi\>>, proving uniqueness of the
infinite-volume limit and a variational characterisation.|The contrast
between the two models is instructive: the exponential case admits a
uniqueness argument, while stability of the weak FBSDE remains an
obstruction for general polynomial interactions.>

<paperreview|Stochastic observables and Wilson--Itô
diffusions|<cite|BailleulChevyrevGubinelli2026>|Bailleul, Chevyrev, and
Gubinelli make stochastic observables primary, use logarithmically
scale-covariant local diffusion coefficients, and develop explicit Gaussian
composite fields and a compensated product. The updated manuscript also
treats physical sigma-algebras, approximate WIDEs, gauge covariance,
target-valued observables, sigma models, and Liouville geometry.|The
manuscript gives a language for locality and composite fields through
evolution in resolution. Its nonlinear constructions are programmatic:
proving locality and suitable limits for approximate diffusions remains
part of the problem.>

<paperreview|A singular integration-by-parts
characterisation|<cite|DeVecchiGubinelliTurra2022>|De Vecchi, Gubinelli,
and Turra characterise the planar exponential field through a renormalised
integration-by-parts identity, equivalently a Euclidean Dyson--Schwinger
equation. Well-posedness of the singular identity is obtained within a
class of measures at finite Wasserstein distance from the Gaussian free
field, using a controlled coupling to define the renormalised term.|The
identity characterises the field within a class specified by its coupling
to the GFF. That restriction is part of the uniqueness theorem, rather than
a condition that can be dropped from the statement.>

<paperreview|Equivalence of path-integral and stochastic
quantisation|<cite|BenedettiChevyrevGurau2026>|Benedetti, Chevyrev, and
Gurau give two proofs of equivalence between path-integral and stochastic
quantisation for generic scalar Euclidean theories. Forest-indexed Taylor
interpolation supplies one proof term by term in the Feynman expansion and
another at the path-integral level without expanding the entire
perturbative series.|The interpolation formulas clarify the relation
between the two representations in the scalar setting treated. Passing to a
singular continuum theory still requires the appropriate renormalisation
and uniform estimates.>

<subsection|Gauge fields>

<label|reading-3>

<paperreview|An Abelian gauge theory|<cite|Shen2018>|Shen derives a
continuum stochastic quantisation for an Abelian gauge theory from lattice
dynamics. A DeTurck-type gauge produces a parabolic equation, discrete
regularity structures control the limit, and Ward-identity cancellations
organise the counterterms so that the resulting dynamics has the expected
gauge behaviour.|The result reconciles lattice approximation, gauge fixing,
and renormalisation in an Abelian model. Non-Abelian systems introduce
further difficulties in both the nonlinear equation and the geometry of
gauge orbits.>

<paperreview|The two-dimensional Yang--Mills Langevin
dynamic|<cite|ChandraChevyrevHairerShen2022>|Chandra, Chevyrev, Hairer, and
Shen construct a canonical Markov process for two-dimensional Yang--Mills
on a space of distributional connections modulo gauge. They build a
topology supporting rough holonomies and a continuous gauge action, solve a
gauge-fixed singular SPDE with regularity structures, and project the
dynamics to gauge orbits.|Constructing a state space with a meaningful
gauge action is as important here as solving the SPDE. Identification of
the invariant law and global dynamics is addressed in subsequent work.>

<paperreview|Three-dimensional Yang--Mills--Higgs|<cite|ChandraChevyrevHairerShen2024>|The
authors define nonlinear state and orbit spaces for distributional
three-dimensional Yang--Mills--Higgs fields and construct local
renormalised stochastic dynamics with regularity structures. Symmetry and
small-noise arguments single out counterterms for which the dynamics is
gauge covariant in law, yielding a canonical Markov process on gauge orbits
up to possible blow-up.|The construction treats non-Abelian geometry and
three-dimensional singularities together. It is valid up to possible
blow-up; global control and construction of an invariant field remain
additional tasks.>

<paperreview|Invariant measure and universality in two-dimensional
Yang--Mills|<cite|ChevyrevShen2023>|Chevyrev and Shen identify the
two-dimensional Yang--Mills measure as invariant for the Langevin dynamics
and prove universality from several lattice gauge actions, including
Wilson-, Villain-, and Manton-type discretisations. The analysis combines
regularity structures, lattice gauge theory, and a Bourgain-style
invariant-measure argument, with a decomposition into a Gaussian free
component and a more regular remainder.|The invariant-law identification
connects lattice dynamics to continuum Yang--Mills theory and establishes
universality across several actions. The argument uses the special
tractability of the two-dimensional measure.>

<paperreview|A paracontrolled construction of two-dimensional stochastic
Yang--Mills|<cite|BringmannCao2023>|Bringmann and Cao develop a
paracontrolled approach to the two-dimensional stochastic Yang--Mills
equation. They construct coordinate-invariant stochastic objects and prove
local well-posedness and gauge covariance using paradifferential analysis
rather than the full regularity-structures machinery.|The paracontrolled
proof gives another way to expose the cancellations responsible for gauge
covariance. It is a local two-dimensional theory; long-time behaviour
requires further estimates.>

<paperreview|Uniqueness of gauge-covariant renormalisation in three
dimensions|<cite|ChevyrevShen2026>|Chevyrev and Shen prove uniqueness of
the mass renormalisation compatible with gauge covariance for
three-dimensional stochastic Yang--Mills--Higgs. Refined short-time
expansions and regularised Wilson-loop observables strengthen the
underlying state space and isolate the symmetry-allowed counterterm.|Gauge
covariance determines the remaining mass renormalisation uniquely. This
settles a local renormalisation question while leaving the global
three-dimensional dynamics to further analysis.>

<subsection|Fermionic, mixed, and noncommutative fields>

<label|reading-4>

<paperreview|Grassmannian stochastic analysis and Euclidean
fermions|<cite|AlbeverioBorasiDeVecchiGubinelli2020>|The authors realise
Grassmann random variables inside a noncommutative
<math|C<rsup|\<ast\>>>-probability space and develop Gaussian variables,
Brownian motion, stochastic integration, and stochastic differential
equations in that setting. They formulate Langevin quantisation for
Euclidean fermions and apply the framework to a Yukawa model with a spatial
cutoff.|This supplies stochastic tools for anticommuting fields in an
operator-algebraic setting. Removing spatial cutoffs and controlling
unbounded composite fields require estimates beyond the bounded-variable
framework.>

<paperreview|Subcritical Euclidean fermionic field
theories|<cite|DeVecchiFrestaGubinelli2025>|De Vecchi, Fresta, and
Gubinelli introduce a fermionic FBSDE along scale and use it as a
stochastic quantisation of Grassmann measures. For weakly coupled
subcritical theories they construct the field nonperturbatively and prove
quantitative properties including exponential decay of correlations.|The
FBSDE constructs fermionic correlations through scale evolution. Weak
coupling and subcriticality are essential hypotheses; critical models and
stronger mixed interactions require further renormalisation estimates.>

<paperreview|A dynamical <math|<math-up|Yukawa><rsub|2>>
model|<cite|ChandraHairerPeev2023>|Chandra, Hairer, and Peev construct
local solutions for a mildly regularised stochastic quantisation of a
two-dimensional Yukawa model coupling a self-interacting boson to fermions.
A Da Prato--Debussche-type expansion is combined with a noncommutative
localisation framework to avoid otherwise nonlocal divergences.|The example
shows how mixed statistics affect both localisation and renormalisation.
The remaining regularisation and local existence interval delimit the
construction; a full field theory needs additional cutoff removal and
global control.>

<paperreview|Noncommutative <math|L<rsup|p>> spaces and Grassmann
stochastic analysis|<cite|DeVecchiFrestaGordinaGubinelli2025>|This work
develops stochastic analysis in nontracial noncommutative <math|L<rsup|p>>
spaces, including martingale inequalities, stochastic integrals, a Girsanov
theorem, and weak solutions of Grassmann SDEs. Applications include a
Grassmann <math|\<Phi\><rsup|4><rsub|2>>-type model and weak formulations
of singular noncommutative SPDEs.|Noncommutative integrability estimates
make unbounded Grassmann fields accessible to stochastic analysis. Applying
this calculus to fully renormalised singular models still requires suitable
solution and invariant-state theories.>

<paperreview|Noncommutative regularity structures|<cite|ChandraHairerPeev2025>|Chandra,
Hairer, and Peev extend regularity structures to processes valued in
locally <math|m>-convex topological algebras, including local
<math|C<rsup|\<ast\>>>-algebras used for fermionic SPDEs and Banach
algebras containing <math|q>-Gaussian fields. They introduce a new
Banach-algebra norm controlling operator insertions in noncommutative
homogeneous chaoses.|The framework extends the local singular-SPDE calculus
to noncommutative settings. To construct an equilibrium field with this
calculus, one still needs convergence of the renormalised model,
non-explosion, and an invariant state.>

<subsection|Large-<math|N> and mean-field limits>

<label|reading-5>

<paperreview|The large-<math|N> <math|O<around|(|N|)>> linear sigma
model|<cite|ShenSmithZhuZhu2020>|Shen, Smith, Rongchan Zhu, and Xiangchan
Zhu analyse the coupled stochastic-quantisation system for the
two-dimensional <math|O<around|(|N|)>> linear sigma model.
Uniform-in-<math|N> bounds give a singular mean-field SPDE; for
sufficiently large mass or small coupling, invariant measures converge to
the massive Gaussian free field at quantitative rate, while invariant
observables have nontrivial limiting correlations.|The limit distinguishes
the Gaussian behaviour of individual components from the nontrivial
correlations of invariant composites. The mass and coupling assumptions
avoid the critical regime; three-dimensional extensions require stronger
estimates <cite|Shen2022LargeNSurvey>.>

<subsection|Hyperbolic stochastic quantisation and Gibbs dynamics>

<label|reading-6>

<paperreview|Renormalised two-dimensional stochastic nonlinear
waves|<cite|GubinelliKochOh2018>|Gubinelli, Koch, and Oh introduce
time-dependent Wick renormalisation for two-dimensional stochastic
nonlinear wave equations and prove pathwise local well-posedness. They also
establish a weak-universality result showing that the renormalised equation
arises as a scaling limit of regular random wave models.|The result
establishes a pathwise renormalised theory despite the absence of
heat-semigroup smoothing. Global existence and invariant Gibbs dynamics
require additional arguments.>

<paperreview|The three-dimensional quadratic stochastic wave
equation|<cite|GubinelliKochOh2024>|Using paracontrolled calculus, the
authors prove local well-posedness for the renormalised three-dimensional
stochastic nonlinear wave equation with quadratic nonlinearity. Multilinear
dispersive estimates construct the stochastic objects, while new random
operators compensate for the failure of standard parabolic commutator
smoothing.|Random operators and dispersive estimates replace smoothing
mechanisms available in parabolic equations. The theorem is local and
periodic; extending it globally requires estimates controlling the
nonlinear remainder over long times.>

<paperreview|Global two-dimensional stochastic nonlinear-wave
dynamics|<cite|GubinelliKochOhTolomeo2020>|This work proves global
well-posedness for the renormalised defocusing cubic stochastic nonlinear
wave equation by combining a stochastic <math|I>-method with Gronwall
estimates. For the damped equation it also constructs almost-sure global
dynamics on the Gibbs ensemble and proves invariance using Bourgain's
invariant-measure argument.|The defocusing structure supplies global
control, while the damped equation connects the dynamics to Gibbs
equilibrium. Focusing interactions need separate integrability and
non-explosion arguments.>

<paperreview|Stochastic quantisation of the focusing
<math|\<Phi\><rsup|3><rsub|3>> model|<cite|OhOkamotoTolomeo2021>|Oh,
Okamoto, and Tolomeo establish a sharp weak/strong nonlinearity phase
transition for the focusing <math|\<Phi\><rsup|3><rsub|3>> measure. In the
weak regime the measure is normalisable but singular relative to the
massive Gaussian free field, and the hyperbolic stochastic quantisation is
almost surely global and invariant; in the strong regime they prove
non-normalisability and lack of tight limiting measures.|The theorem
identifies both a regime of construction and a regime where normalisation
fails. Its periodic setting and the imposed stabilisation are part of the
model, and matter when interpreting the phase transition.>

<paperreview|Smoluchowski--Kramers limits for singular stochastic
waves|<cite|Zine2022>|Zine proves that suitably damped singular stochastic
wave equations in two dimensions converge to their parabolic
stochastic-quantisation limits as the inertial parameter vanishes. The
analysis covers polynomial and sine--Gordon nonlinearities over
parameter-appropriate time intervals, despite the different smoothing
properties of wave and heat flows.|The limit connects hyperbolic and
parabolic quantisation over the time intervals covered by the theorem.
Exchanging the small-inertia and long-time limits requires additional
uniform control.>

<subsection|Complex Langevin (CL) and computational extensions>

<label|reading-7>

For a conceptual introduction and a fuller review of correctness, kernels,
and contour geometry, see <notes-link|Complex Langevin and Lefschetz
thimbles|complex-langevin-thimbles.tm>.

<paperreview|A drift-tail criterion for complex
Langevin|<cite|ShimasakiNagataNishimura2016>|Shimasaki, Nagata, and
Nishimura formulate a practical condition for correct complex-Langevin
convergence in terms of the probability distribution of the drift
magnitude: sufficiently rapid, typically exponential-or-faster, decay
controls the formal integrations by parts behind correctness. The criterion
detects excursions and singular-drift failures in benchmark models.|Drift
tails provide a practical diagnostic for excursions and singular drift.
Later work shows why this test must be combined with control of the
observable space and selection of the correct stationary solution.>

<paperreview|Boundary terms, correctness, and
spectrum|<cite|SeilerSextyStamatescu2024>|Seiler, Sexty, and Stamatescu
analyse two distinct complex-Langevin failure modes: boundary terms can
invalidate formal identities, while bad spectral behaviour can prevent
convergence or select the wrong stationary sector. They propose weighted
control criteria that rule out both phenomena for classes of holomorphic
observables.|The distinction separates validity of integration-by-parts
identities from convergence to the intended expectation functional. The
resulting sufficient criteria are stronger than readily accessible
numerical diagnostics.>

<paperreview|Necessary and sufficient conditions for
correctness|<cite|MandlEtAl2025>|Mandl, Seiler, and Sexty prove a family of
conditions combining Schwinger--Dyson identities with bounds on a specified
observable space; together these are necessary and sufficient for the
complex expectation values to be correct. Tests on low-dimensional models
show that violations can expose wrong convergence without knowing the exact
answer.|The observable-space bounds are essential to the equivalence.
Checking finitely many observables can reveal failure, but cannot by itself
verify hypotheses quantified over the whole space.>

<paperreview|A systematic comparison of complex-Langevin
diagnostics|<cite|Mandl2026>|Mandl compares eight prominent correctness
criteria across four nontrivial benchmark models, including
Dyson--Schwinger tests, drift histograms, boundary terms, observable
bounds, unitarity norms, and configurational temperature. The study
contrasts predictive power, ease of use, and failure cases rather than
presenting the diagnostics as interchangeable.|The comparison helps
distinguish heuristic stability indicators from tests tied to mathematical
correctness. The benchmark results do not alone establish how the
diagnostics scale to large gauge systems.>

<paperreview|Diffusion models as lattice stochastic
quantisation|<cite|WangAartsZhou2024>|Wang, Aarts, and Zhou reinterpret
score-based diffusion models as learned reverse stochastic-quantisation
flows and apply them to two-dimensional lattice <math|\<phi\><rsup|4>>
theory. The trained sampler reproduces observables and substantially
reduces critical autocorrelation in the reported experiments.|Learned
reverse flows offer an alternative sampler near critical slowing down.
Accuracy depends on the learned score and its validation; the numerical
agreement is not a general exactness guarantee.>

<paperreview|Stochastic quantisation as finite-time optimal
control|<cite|Wang2026>|Wang formulates quantisation as a finite-time
stochastic optimal-control problem that steers a tractable reference
process to the target field distribution. A neural network approximates the
residual Doob-transform control, while exact path reweighting is designed
so that imperfect training increases estimator variance rather than
introducing model bias; lattice <math|\<phi\><rsup|4><rsub|2>> benchmarks
agree with hybrid Monte Carlo.|Path reweighting separates accuracy of the
learned control from the target expectation. Practical performance still
depends on weight variance and coverage of relevant configurations as the
volume grows.>

<paperreview|Jump-diffusion stochastic quantisation|<cite|Rothkopf2026>|Rothkopf
extends Markovian stochastic quantisation from continuous diffusions to
jump--diffusion processes with Lévy-flight updates. Carefully constructed
jumps preserve the target <math|e<rsup|-S>> distribution while crossing
action barriers; in two-dimensional <math|U<around|(|1|)>> lattice gauge
theory they improve or restore ergodicity against topological freezing.|The
lattice examples show how jumps can help a quantising process cross
barriers. Continuum limits and the cost and effectiveness of such updates
in more general gauge theories remain to be established.>

<section|What the recent literature shows>

Three themes recur across these papers. Local renormalisation is
increasingly combined with independent estimates for large fields.
Elliptic, variational, gauge, fermionic, and hyperbolic methods offer
different ways to construct or analyse equilibrium laws. Computational work
adds the question of how to establish that a stochastic procedure samples
the intended theory. Across these directions, local solvability, global
dynamics, invariant-law identification, and uniqueness are distinct
achievements, each requiring its own argument.
