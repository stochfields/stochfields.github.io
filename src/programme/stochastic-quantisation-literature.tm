<TeXmacs|2.1.4>

<style|<tuple|notes|stochfields|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|SQ|<macro|stochastic quantisation>>

    <assign|EQFT|<macro|Euclidean quantum field theory>>

    <assign|PhiFourThree|<macro|<math|\<Phi\><rsup|4><rsub|3>>>>

    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <sf-paper-findings|<arg|findings>>

      <sf-paper-outlook|<arg|assessment>>
    </macro>>
  </hide-preamble>

  <notes-header>

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-stochastic-quantisation-literature-hero.png|48em|||>>>

  <chapter*|Annotated review of recent stochastic quantisation>

  <sf-review-date>

  <notes-abstract|A structured review of forty-four works from 2016 to
  September 2026 across scalar, elliptic, gauge, fermionic, hyperbolic,
  large-N, complex-Langevin, and computational directions.>

  <sf-contents|<hlink|Scalar polynomial and exponential fields|#reading-1>;
  <hlink|Elliptic, variational, and intrinsic formulations|#reading-2>;
  <hlink|Gauge fields|#reading-3>; <hlink|Fermionic, mixed, and
  noncommutative fields|#reading-4>; <hlink|Large-<math|N> and mean-field
  limits|#reading-5>; <hlink|Hyperbolic stochastic quantisation and Gibbs
  dynamics|#reading-6>; <hlink|Complex Langevin (CL) and computational
  extensions|#reading-7>>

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

  <new-page>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|45>
    <bibitem*|1><bib-year-section|2026><label|bib-Wang2026>L.<nbsp>Wang.
    <newblock>Stochastic quantization as optimal control.
    <newblock>2026.<newblock> <newblock><hlink|10.48550/arXiv.2607.21436|https://doi.org/10.48550/arXiv.2607.21436>

    <bibitem*|2><label|bib-Rothkopf2026>A.<nbsp>Rothkopf.
    <newblock>Jump-diffusion stochastic quantization for Euclidean lattice
    field theories. <newblock>2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2608.16451|https://doi.org/10.48550/arXiv.2608.16451>

    <bibitem*|3><label|bib-Mandl2026>M.<nbsp>Mandl. <newblock>Correctness
    criteria for complex langevin. <newblock><with|font-shape|italic|Journal
    of High Energy Physics>, 2026(8):110, 2026.<newblock>
    <newblock><hlink|10.1007/JHEP08(2026)110|https://doi.org/10.1007/JHEP08(2026)110>

    <bibitem*|4><label|bib-ChevyrevShen2026>I.<nbsp>Chevyrev<localize| and
    >H.<nbsp>Shen. <newblock>Uniqueness of gauge-covariant renormalisation of
    stochastic three-dimensional Yang--Mills--Higgs.
    <newblock><with|font-shape|italic|Archive for Rational Mechanics and
    Analysis>, 250(1), 2026.<newblock> <newblock><hlink|10.1007/s00205-025-02163-3|https://doi.org/10.1007/s00205-025-02163-3>

    <bibitem*|5><label|bib-BenedettiChevyrevGurau2026>D.<nbsp>Benedetti,
    I.<nbsp>Chevyrev<localize|, and >R.<nbsp>Gurau. <newblock>From path
    integral quantization to stochastic quantization: a pedestrian's journey.
    <newblock>2026.<newblock> <newblock><hlink|10.48550/arXiv.2603.10761|https://doi.org/10.48550/arXiv.2603.10761>

    <bibitem*|6><label|bib-BailleulChevyrevGubinelli2026>I.<nbsp>Bailleul,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Gubinelli. <newblock>Stochastic
    observables and Wilson--Itô diffusions. <newblock>Manuscript, 24 April
    2026, 2026.<newblock> <newblock>

    <bibitem*|7><bib-year-section|2025><label|bib-OhOkamotoTolomeo2021>T.<nbsp>Oh,
    M.<nbsp>Okamoto<localize|, and >L.<nbsp>Tolomeo.
    <newblock><with|font-shape|italic|Stochastic Quantization of the
    <math|\<Phi\><rsup|3><rsub|3>>-Model>,
    <localize|volume><nbsp>16<localize| of ><with|font-shape|italic|Memoirs
    of the European Mathematical Society>. <newblock>EMS Press,
    2025.<newblock> <newblock><hlink|10.4171/MEMS/16|https://doi.org/10.4171/MEMS/16>

    <bibitem*|8><label|bib-MandlEtAl2025>M.<nbsp>Mandl,
    E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty. <newblock>Necessary and
    sufficient conditions for correctness of complex langevin.
    <newblock><with|font-shape|italic|Journal of Physics A: Mathematical and
    Theoretical>, 58:495202, 2025.<newblock>
    <newblock><hlink|10.1088/1751-8121/ae2245|https://doi.org/10.1088/1751-8121/ae2245>

    <bibitem*|9><label|bib-KusuokaNagoji2025>S.<nbsp>Kusuoka<localize| and
    >H.<nbsp>Nagoji. <newblock>Stochastic quantization of the weighted
    exponential QFT. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2512.18927|https://doi.org/10.48550/arXiv.2512.18927>

    <bibitem*|10><label|bib-DeVecchiFrestaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta<localize|, and >M.<nbsp>Gubinelli. <newblock>A
    stochastic analysis of subcritical Euclidean fermionic field theories.
    <newblock><with|font-shape|italic|The Annals of Probability>, 53,
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2210.15047|https://doi.org/10.48550/arXiv.2210.15047>

    <bibitem*|11><label|bib-DeVecchiFrestaGordinaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta, M.<nbsp>Gordina<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Non-commutative <math|L<rsup|p>> spaces and
    grassmann stochastic analysis. <newblock><with|font-shape|italic|Probability
    Theory and Related Fields>, 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.08497|https://doi.org/10.48550/arXiv.2305.08497>

    <bibitem*|12><label|bib-ChevyrevGubinelli2025>I.<nbsp>Chevyrev<localize|
    and >M.<nbsp>Gubinelli. <newblock>The large field problem in coercive
    singular PDEs. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2510.20716|https://doi.org/10.48550/arXiv.2510.20716>

    <bibitem*|13><label|bib-ChandraHairerPeev2025>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>Noncommutative
    regularity structures. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2509.07948|https://doi.org/10.48550/arXiv.2509.07948>

    <bibitem*|14><bib-year-section|2024><label|bib-WangAartsZhou2024>L.<nbsp>Wang,
    G.<nbsp>Aarts<localize|, and >K.<nbsp>Zhou. <newblock>Diffusion models as
    stochastic quantization in lattice field theory.
    <newblock><with|font-shape|italic|Journal of High Energy Physics>,
    2024(5):60, 2024.<newblock> <newblock><hlink|10.1007/JHEP05(2024)060|https://doi.org/10.1007/JHEP05(2024)060>

    <bibitem*|15><label|bib-SeilerSextyStamatescu2024>E.<nbsp>Seiler,
    D.<nbsp>Sexty<localize|, and >I.-O.<nbsp>Stamatescu. <newblock>Complex
    langevin: correctness criteria, boundary terms, and spectrum.
    <newblock><with|font-shape|italic|Physical Review D>, 109, 2024.
    <newblock>Article 014509.<newblock> <newblock><hlink|10.1103/PhysRevD.109.014509|https://doi.org/10.1103/PhysRevD.109.014509>

    <bibitem*|16><label|bib-KloseMayorcas2024>T.<nbsp>Klose<localize| and
    >A.<nbsp>Mayorcas. <newblock>Large deviations of the
    <math|\<Phi\><rsup|4><rsub|3>> measure via stochastic quantisation.
    <newblock>2024. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.00975|https://doi.org/10.48550/arXiv.2402.00975>

    <bibitem*|17><label|bib-GubinelliMeyer2024>M.<nbsp>Gubinelli<localize|
    and >S.-J.<nbsp>Meyer. <newblock>The FBSDE approach to sine\UGordon up to
    <math|6*\<pi\>>. <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.13648|https://doi.org/10.48550/arXiv.2401.13648>

    <bibitem*|18><label|bib-GubinelliKochOh2024>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Paracontrolled
    approach to the three-dimensional stochastic nonlinear wave equation with
    quadratic nonlinearity. <newblock><with|font-shape|italic|Journal of the
    European Mathematical Society>, 26(3):817\U874, 2024.<newblock>
    <newblock><hlink|10.4171/JEMS/1294|https://doi.org/10.4171/JEMS/1294>

    <bibitem*|19><label|bib-GubinelliHofmanovaRana2024>M.<nbsp>Gubinelli,
    M.<nbsp>Hofmanová<localize|, and >N.<nbsp>Rana. <newblock>Decay of
    correlations in stochastic quantization: the exponential Euclidean field
    in two dimensions. <newblock>2024. <newblock>Accepted version.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.12017|https://doi.org/10.48550/arXiv.2305.12017>

    <bibitem*|20><label|bib-GubinelliHairerOhZine2024>M.<nbsp>Gubinelli,
    M.<nbsp>Hairer, T.<nbsp>Oh<localize|, and >Y.<nbsp>Zine. <newblock>A
    simple construction of the sine\UGordon model via stochastic
    quantisation. <newblock>2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2412.16404|https://doi.org/10.48550/arXiv.2412.16404>

    <bibitem*|21><label|bib-EulryMouzardRobert2024>A.<nbsp>Eulry,
    A.<nbsp>Mouzard<localize|, and >T.<nbsp>Robert. <newblock>Anderson
    stochastic quantization equation. <newblock>2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.12742|https://doi.org/10.48550/arXiv.2401.12742>

    <bibitem*|22><label|bib-ChandraChevyrevHairerShen2024>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Stochastic quantisation of Yang--Mills--Higgs in three
    dimensions. <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    237:541\U696, 2024.<newblock> <newblock><hlink|10.1007/s00222-024-01260-2|https://doi.org/10.1007/s00222-024-01260-2>

    <bibitem*|23><bib-year-section|2023><label|bib-DuchGubinelliRinaldi2023>P.<nbsp>Duch,
    M.<nbsp>Gubinelli<localize|, and >P.<nbsp>Rinaldi. <newblock>Parabolic
    stochastic quantisation of the fractional <math|\<Phi\><rsup|4><rsub|3>>
    model in the full subcritical regime. <newblock>2023. <newblock>ArXiv
    version 4, 2025.<newblock> <newblock><hlink|10.48550/arXiv.2303.18112|https://doi.org/10.48550/arXiv.2303.18112>

    <bibitem*|24><label|bib-ChevyrevShen2023>I.<nbsp>Chevyrev<localize| and
    >H.<nbsp>Shen. <newblock>Invariant measure and universality of the
    two-dimensional Yang--Mills langevin dynamic. <newblock>2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2302.12160|https://doi.org/10.48550/arXiv.2302.12160>

    <bibitem*|25><label|bib-ChandraHairerPeev2023>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>A dynamical
    Yukawa<rsub|<math|2>> model. <newblock>2023. <newblock>Revised
    2024.<newblock> <newblock><hlink|10.48550/arXiv.2305.07388|https://doi.org/10.48550/arXiv.2305.07388>

    <bibitem*|26><label|bib-BringmannCao2023>B.<nbsp>Bringmann<localize| and
    >S.<nbsp>Cao. <newblock>A paracontrolled approach to the two-dimensional
    stochastic Yang--Mills equation. <newblock>2023. <newblock>Revised 2025;
    to appear in Memoirs of the AMS.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.07197|https://doi.org/10.48550/arXiv.2305.07197>

    <bibitem*|27><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 4(4):761\U801, 2023.<newblock>
    <newblock><hlink|10.2140/pmp.2023.4.761|https://doi.org/10.2140/pmp.2023.4.761>

    <bibitem*|28><bib-year-section|2022><label|bib-Zine2022>Y.<nbsp>Zine.
    <newblock>Smoluchowski\UKramers approximation for singular stochastic
    wave equations in two dimensions. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2206.08717|https://doi.org/10.48550/arXiv.2206.08717>

    <bibitem*|29><label|bib-Shen2022LargeNSurvey>H.<nbsp>Shen. <newblock>A
    stochastic PDE approach to large <math|N> problems in quantum field
    theory: a survey. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2208.02381|https://doi.org/10.48550/arXiv.2208.02381>

    <bibitem*|30><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|31><label|bib-ChandraChevyrevHairerShen2022>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Langevin dynamic for the two-dimensional Yang--Mills measure.
    <newblock><with|font-shape|italic|Publications Mathématiques de l'IHÉS>,
    136:1\U147, 2022.<newblock> <newblock><hlink|10.1007/s10240-022-00132-0|https://doi.org/10.1007/s10240-022-00132-0>

    <bibitem*|32><bib-year-section|2021><label|bib-GubinelliHofmanova2021>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>A PDE construction of the Euclidean
    <math|\<Phi\><rsup|4><rsub|3>> quantum field theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 384:1\U75, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-04022-0|https://doi.org/10.1007/s00220-021-04022-0>

    <bibitem*|33><label|bib-barashkovEllipticStochasticQuantization2021>N.<nbsp>Barashkov<localize|
    and >F.<nbsp>C.<nbsp>De Vecchi. <newblock>Elliptic stochastic
    quantization of Sinh-Gordon QFT. <newblock><with|font-shape|italic|ArXiv:2108.12664
    [math-ph]>, dec 2021. <newblock>ArXiv: 2108.12664.<newblock>
    <newblock><slink|http://arxiv.org/abs/2108.12664>

    <bibitem*|34><label|bib-albeverio2019elliptic>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>The elliptic stochastic quantization of some two dimensional
    Euclidean QFTs. <newblock><with|font-shape|italic|Annales de l'Institut
    Henri Poincaré, Probabilités et Statistiques>, 57(4):2372\U2414,
    2021.<newblock> <newblock><hlink|10.1214/20-AIHP1145|https://doi.org/10.1214/20-AIHP1145>

    <bibitem*|35><bib-year-section|2020><label|bib-ShenSmithZhuZhu2020>H.<nbsp>Shen,
    S.<nbsp>A.<nbsp>Smith, R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu.
    <newblock>Large <math|N> limit of the O(<math|N>) linear sigma model via
    stochastic quantization. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2005.09279|https://doi.org/10.48550/arXiv.2005.09279>

    <bibitem*|36><label|bib-OhRobertTzvetkovWang2020>T.<nbsp>Oh,
    T.<nbsp>Robert, N.<nbsp>Tzvetkov<localize|, and >Y.<nbsp>Wang.
    <newblock>Stochastic quantization of Liouville conformal field theory.
    <newblock>2020.<newblock> <newblock><hlink|10.48550/arXiv.2004.04194|https://doi.org/10.48550/arXiv.2004.04194>

    <bibitem*|37><label|bib-GubinelliKochOhTolomeo2020>M.<nbsp>Gubinelli,
    H.<nbsp>Koch, T.<nbsp>Oh<localize|, and >L.<nbsp>Tolomeo.
    <newblock>Global dynamics for the two-dimensional stochastic nonlinear
    wave equations. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2005.10570|https://doi.org/10.48550/arXiv.2005.10570>

    <bibitem*|38><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|39><label|bib-AlbeverioDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>Elliptic stochastic quantization.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    48(4):1693\U1741, 2020.<newblock> <newblock><hlink|10.1214/19-AOP1404|https://doi.org/10.1214/19-AOP1404>

    <bibitem*|40><label|bib-AlbeverioBorasiDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    L.<nbsp>Borasi, F.<nbsp>C.<nbsp>De Vecchi<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Grassmannian stochastic analysis and the
    stochastic quantization of Euclidean fermions. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2004.09637|https://doi.org/10.48550/arXiv.2004.09637>

    <bibitem*|41><bib-year-section|2019><label|bib-HoshinoKawabiKusuoka2019>M.<nbsp>Hoshino,
    H.<nbsp>Kawabi<localize|, and >S.<nbsp>Kusuoka. <newblock>Stochastic
    quantization associated with the <math|exp
    <around|(|\<Phi\>|)><rsub|2>>-Quantum field model driven by space\Utime
    white noise on the torus. <newblock>2019.<newblock>
    <newblock><hlink|10.48550/arXiv.1907.07921|https://doi.org/10.48550/arXiv.1907.07921>

    <bibitem*|42><bib-year-section|2018><label|bib-Shen2018>H.<nbsp>Shen.
    <newblock>Stochastic quantization of an Abelian gauge theory.
    <newblock>2018.<newblock> <newblock><hlink|10.48550/arXiv.1801.04596|https://doi.org/10.48550/arXiv.1801.04596>

    <bibitem*|43><label|bib-GubinelliKochOh2018>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Renormalization of the
    two-dimensional stochastic nonlinear wave equations.
    <newblock><with|font-shape|italic|Transactions of the American
    Mathematical Society>, 370:7335\U7359, 2018.<newblock>
    <newblock><hlink|10.1090/tran/7452|https://doi.org/10.1090/tran/7452>

    <bibitem*|44><label|bib-GubinelliHofmanova2018>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>Global solutions to elliptic and
    parabolic <math|\<Phi\><rsup|4>> models in Euclidean space.
    <newblock>2018.<newblock> <newblock><hlink|10.48550/arXiv.1804.11253|https://doi.org/10.48550/arXiv.1804.11253>

    <bibitem*|45><bib-year-section|2016><label|bib-ShimasakiNagataNishimura2016>S.<nbsp>Shimasaki,
    K.<nbsp>Nagata<localize|, and >J.<nbsp>Nishimura. <newblock>On the
    condition for correct convergence in the complex langevin method.
    <newblock>2016.<newblock> <newblock><hlink|10.48550/arXiv.1611.10170|https://doi.org/10.48550/arXiv.1611.10170>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Annotated review of recent stochastic quantisation
    -- StochFields>
    <associate|page-medium|papyrus>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-Wang2026|<tuple|1|?>>
    <associate|bib-Rothkopf2026|<tuple|2|?>>
    <associate|bib-Mandl2026|<tuple|3|?>>
    <associate|bib-ChevyrevShen2026|<tuple|4|?>>
    <associate|bib-BenedettiChevyrevGurau2026|<tuple|5|?>>
    <associate|bib-BailleulChevyrevGubinelli2026|<tuple|6|?>>
    <associate|bib-OhOkamotoTolomeo2021|<tuple|7|?>>
    <associate|bib-MandlEtAl2025|<tuple|8|?>>
    <associate|bib-KusuokaNagoji2025|<tuple|9|?>>
    <associate|bib-DeVecchiFrestaGubinelli2025|<tuple|10|?>>
    <associate|bib-DeVecchiFrestaGordinaGubinelli2025|<tuple|11|?>>
    <associate|bib-ChevyrevGubinelli2025|<tuple|12|?>>
    <associate|bib-ChandraHairerPeev2025|<tuple|13|?>>
    <associate|bib-WangAartsZhou2024|<tuple|14|?>>
    <associate|bib-SeilerSextyStamatescu2024|<tuple|15|?>>
    <associate|bib-KloseMayorcas2024|<tuple|16|?>>
    <associate|bib-GubinelliMeyer2024|<tuple|17|?>>
    <associate|bib-GubinelliKochOh2024|<tuple|18|?>>
    <associate|bib-GubinelliHofmanovaRana2024|<tuple|19|?>>
    <associate|bib-GubinelliHairerOhZine2024|<tuple|20|?>>
    <associate|bib-EulryMouzardRobert2024|<tuple|21|?>>
    <associate|bib-ChandraChevyrevHairerShen2024|<tuple|22|?>>
    <associate|bib-DuchGubinelliRinaldi2023|<tuple|23|?>>
    <associate|bib-ChevyrevShen2023|<tuple|24|?>>
    <associate|bib-ChandraHairerPeev2023|<tuple|25|?>>
    <associate|bib-BringmannCao2023|<tuple|26|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|27|?>>
    <associate|bib-Zine2022|<tuple|28|?>>
    <associate|bib-Shen2022LargeNSurvey|<tuple|29|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|30|?>>
    <associate|bib-ChandraChevyrevHairerShen2022|<tuple|31|?>>
    <associate|bib-GubinelliHofmanova2021|<tuple|32|?>>
    <associate|bib-barashkovEllipticStochasticQuantization2021|<tuple|33|?>>
    <associate|bib-albeverio2019elliptic|<tuple|34|?>>
    <associate|bib-ShenSmithZhuZhu2020|<tuple|35|?>>
    <associate|bib-OhRobertTzvetkovWang2020|<tuple|36|?>>
    <associate|bib-GubinelliKochOhTolomeo2020|<tuple|37|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|38|?>>
    <associate|bib-AlbeverioDeVecchiGubinelli2020|<tuple|39|?>>
    <associate|bib-AlbeverioBorasiDeVecchiGubinelli2020|<tuple|40|?>>
    <associate|bib-HoshinoKawabiKusuoka2019|<tuple|41|?>>
    <associate|bib-Shen2018|<tuple|42|?>>
    <associate|bib-GubinelliKochOh2018|<tuple|43|?>>
    <associate|bib-GubinelliHofmanova2018|<tuple|44|?>>
    <associate|bib-ShimasakiNagataNishimura2016|<tuple|45|?>>
  </collection>
</references>