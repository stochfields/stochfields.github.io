<TeXmacs|2.1.4>

<style|<tuple|notes|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|SQ|<macro|stochastic quantisation>>

    <assign|EQFT|<macro|Euclidean quantum field theory>>

    <assign|PhiFourThree|<macro|<math|\<Phi\><rsup|4><rsub|3>>>>

    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <with|font-series|bold|Major findings.> <arg|findings>

      <with|font-series|bold|Why it matters; limits and next questions.>
      <arg|assessment>
    </macro>>
  </hide-preamble>

  <notes-header>

  <html-div-class|sf-wide-banner|<image|../../resources/stochfields-stochastic-quantisation-literature-hero.png|48em|||>>

  <chapter*|Annotated review of recent stochastic quantisation>

  <notes-abstract|A structured review of forty-four works from 2016 to
  September 2026 across scalar, elliptic, gauge, fermionic, hyperbolic,
  large-N, complex-Langevin, and computational directions.>

  <section|Part II: Annotated review of recent work>

  <label|sq-annotated>

  <html-div-class|sf-callout|<with|font-series|bold|Audience and method.>
  This companion review is a paper-by-paper map for readers already familiar
  with the basic language of Euclidean fields and singular SPDEs. Each item
  records the principal result, then separates its significance from its
  hypotheses, limitations, and open questions.>

  Here \Precent\Q means 2016 onward. Older foundations are covered on the
  <notes-link|foundations and techniques page|stochastic-quantisation.tm> and
  in the complete bibliography.

  <subsection|Scalar polynomial and exponential fields>

  <paperreview|Global elliptic and parabolic <math|\<Phi\><rsup|4>>
  models|<cite|GubinelliHofmanova2018>|This work develops global solution
  theory for elliptic and parabolic <math|\<Phi\><rsup|4>> equations on
  Euclidean space using paracontrolled analysis and deterministic a priori
  estimates. It shows how renormalised local expansions can be combined with
  coercivity to control solutions beyond the local fixed-point regime,
  including settings without compact spatial volume.|The paper is a
  methodological bridge from singular products to constructive field theory:
  the hard ``large-field'' part becomes a PDE estimate rather than an appeal
  to a pre-existing invariant measure. Its techniques are model-sensitive,
  however; transferring them to fractional, gauge-covariant, or noncoercive
  systems requires new structural estimates rather than a formal reuse of the
  local calculus.>

  <paperreview|A PDE construction of the Euclidean <PhiFourThree>
  field|<cite|GubinelliHofmanova2021>|The authors construct the
  three-dimensional <math|\<Phi\><rsup|4>> field directly through elliptic
  and parabolic PDE estimates, including the infinite-volume limit. The
  construction yields a translation-invariant, non-Gaussian random
  distribution and establishes key Euclidean-field properties, including
  reflection positivity in the appropriate formulation.|This is a flagship
  example of stochastic quantisation as construction: the equation supplies
  tightness, identification, and field-theoretic structure. It does not by
  itself settle the full phase diagram, uniqueness of all infinite-volume
  states, or the complete small-coupling asymptotic expansion; these are
  precisely the kinds of qualitative targets foregrounded by StochFields.>

  <paperreview|Fractional <PhiFourThree> in the full subcritical
  regime|<cite|DuchGubinelliRinaldi2023>|Duch, Gubinelli, and Rinaldi treat
  parabolic stochastic quantisation for the fractional
  <math|\<Phi\><rsup|4><rsub|3>> model throughout its subcritical range. A
  flow-equation analysis resolves ultraviolet singularities, while a coercive
  remainder equation produces global solutions and invariant fields with
  translation invariance, reflection positivity, and strong quartic
  exponential-tail control.|The achievement is both range and modularity:
  multiscale renormalisation is separated from large-field analysis in a form
  closer to constructive RG. The result remains tied to subcriticality and
  scalar coercive structure. The natural next tests are borderline scaling,
  sharper correlation and phase information, and geometrically constrained
  systems where counterterms and coercivity interact.>

  <paperreview|The large-field problem in coercive singular
  PDEs|<cite|ChevyrevGubinelli2025>|This preprint isolates a general
  deterministic mechanism for a priori estimates in equations of the form
  <math|\<cal-L\>*\<phi\>=P<around|(|\<phi\>,\<nabla\>*\<phi\>|)>+f<around|(|\<phi\>,\<nabla\>*\<phi\>|)>*\<xi\>>,
  covering rough differential equations and singular parabolic PDEs.
  Coercivity of the polynomial drift, together with local-to-global scaling
  estimates, controls solutions without probabilistic cancellations at the
  large-field stage.|The framework clarifies which part of constructive
  stochastic quantisation is genuinely stochastic and which part is
  deterministic nonlinear analysis. Its current strength is coercive
  polynomial structure; gauge degeneracy, complex drift, exponential
  interactions, and genuinely operator-valued fields lie outside the simplest
  hypotheses and provide demanding tests of its portability.>

  <paperreview|Large deviations of the <PhiFourThree>
  measure|<cite|KloseMayorcas2024>|Klose and Mayorcas derive a
  large-deviation principle for the three-dimensional <math|\<Phi\><rsup|4>>
  measure in a varying-temperature regime using the stochastic quantisation
  equation. They identify the rate function with the renormalised action up
  to the expected additive normalisation and obtain the result dynamically
  rather than solely through static measure estimates.|This connects
  singular-SPDE construction to semiclassical asymptotics and validates the
  action as the macroscopic cost functional despite ultraviolet
  renormalisation. The regime is designed for large deviations, not a full
  description of low-temperature phase coexistence; extensions to infinite
  volume, gauge fields, or sharper prefactors remain separate problems.>

  <paperreview|A simple stochastic-quantisation construction of
  sine--Gordon|<cite|GubinelliHairerOhZine2024>|The authors give a
  streamlined PDE construction of the sine--Gordon measure below the first
  threshold <math|\<beta\><rsup|2>\<less\>4*\<pi\>>, in finite and infinite
  volume, through the parabolic model. They also establish pathwise global
  well-posedness of the finite-volume hyperbolic sine--Gordon equation for
  <math|\<beta\><rsup|2>\<less\>2*\<pi\>>.|The paper unifies parabolic
  construction and hyperbolic dynamics with unusually direct estimates,
  making the shared renormalised structure visible. The different parameter
  thresholds are substantive: the simple pathwise argument does not reach the
  wider <math|L<rsup|1>> region, and the hyperbolic result stops before the
  parabolic construction threshold.>

  <paperreview|The FBSDE approach to sine--Gordon up to
  <math|6*\<pi\>>|<cite|GubinelliMeyer2024>|Gubinelli and Meyer use a
  scale-decomposed forward--backward stochastic differential equation to
  construct the full-space sine--Gordon field for
  <math|\<beta\><rsup|2>\<less\>6*\<pi\>>. The representation yields large
  deviations, integrability and correlation information, singularity relative
  to the Gaussian free field, and Osterwalder--Schrader-type structural
  properties.|The paper demonstrates that scale-wise stochastic control can
  cross thresholds inaccessible to simpler parabolic fixed-point arguments
  while retaining probabilistic information. The endpoint and the full
  <math|8*\<pi\>> integrability regime remain out of reach, and stability of
  the infinite-volume FBSDE under local perturbations is a central obstacle
  to broader uniqueness statements.>

  <paperreview|Decay of correlations for the exponential Euclidean
  field|<cite|GubinelliHofmanovaRana2024>|This work proves quantitative decay
  of correlations for the two-dimensional exponential, or Høegh--Krohn, field
  using stochastic quantisation. It develops complementary
  pathwise-coupling/PDE and Malliavin-derivative approaches, connecting decay
  of dependence to stability of the singular equation under perturbations of
  the noise.|Correlation decay is a genuine field-theoretic output, going
  beyond existence of an invariant measure. The techniques exploit the
  monotone or coercive structure of the exponential interaction; extending
  comparable bounds to phase-coexistence regimes, gauge observables, or mixed
  fields will require substitutes for scalar order and direct Malliavin
  control.>

  <paperreview|The torus <math|exp <around|(|\<Phi\>|)><rsub|2>>
  stochastic-quantisation equation|<cite|HoshinoKawabiKusuoka2019>|Hoshino,
  Kawabi, and Kusuoka prove global existence and uniqueness for the
  stochastic quantisation equation associated with the two-dimensional
  exponential field on the torus in its <math|L<rsup|2>> regime. They
  identify the pathwise solution with the diffusion canonically associated to
  the Gibbs measure through Dirichlet-form methods.|The result joins two
  constructions that can otherwise drift apart: a singular-SPDE solution and
  an abstract Markov process built from the measure. Its compact-volume and
  <math|L<rsup|2>>-regime assumptions make the identification robust but
  leave the full <math|L<rsup|1>> range and infinite-volume uniqueness to
  other methods.>

  <paperreview|Stochastic quantisation of Liouville conformal field
  theory|<cite|OhRobertTzvetkovWang2020>|Oh, Robert, Tzvetkov, and Wang
  construct the stochastic quantisation dynamics for Liouville conformal
  field theory on compact surfaces. In the stated parameter regime they
  obtain global dynamics and invariance of the Liouville quantum-gravity
  measure, including higher-genus surfaces and the geometric zero-mode
  structure.|The work shows that stochastic quantisation can respect
  nontrivial background geometry and multiplicative-chaos interactions,
  rather than only polynomial flat-space models. Its analytic range is
  stricter than the full probabilistic range of Liouville theory, and the
  geometry does not remove the delicate interaction between zero modes,
  curvature, and exponential singularities.>

  <paperreview|Elliptic stochastic quantisation of
  sinh--Gordon|<cite|barashkovEllipticStochasticQuantization2021>|Barashkov
  and De Vecchi construct the two-dimensional sinh--Gordon field through an
  elliptic stochastic quantisation equation. In the <math|L<rsup|2>> regime
  they prove existence and uniqueness, convergence of lattice approximations,
  dimensional reduction, Osterwalder--Schrader axioms, and exponential decay
  of correlations.|The result is unusually complete in connecting the random
  elliptic equation to constructive-QFT output. The reliance on the
  <math|L<rsup|2>> regime and convex symmetric interaction is important;
  reaching the larger integrability range or treating nonconvex and mixed
  interactions needs additional renormalisation and global-control ideas.>

  <paperreview|The Anderson stochastic-quantisation
  equation|<cite|EulryMouzardRobert2024>|Eulry, Mouzard, and Robert study a
  stochastic quantisation equation on a compact surface whose linear operator
  contains multiplicative spatial white noise, alongside independent
  space--time noise. They construct the Anderson Gaussian free field and its
  nonlinear Gibbs perturbation, then prove almost-sure global well-posedness
  and invariance.|This brings random geometry or random media into the
  quantisation mechanism: even the Gaussian reference is
  environment-dependent and singular. Compactness and the
  conditional-on-environment viewpoint are stabilising assumptions.
  Infinite-volume behaviour, annealed properties, and universality under
  microscopic random potentials remain natural extensions.>

  <paperreview|Weighted exponential quantum
  fields|<cite|KusuokaNagoji2025>|Kusuoka and Nagoji treat a weighted
  exponential interaction whose drift may have both signs, removing the
  monotonicity available in the usual exponential model. They prove unique
  global solutions for a class of initial conditions in the <math|L<rsup|2>>
  regime and identify the dynamics with the canonical Dirichlet-form
  process.|The paper pinpoints how sign-changing coefficients complicate
  global pathwise control even when local renormalisation is familiar. The
  restrictions on initial data and parameter range are therefore meaningful
  rather than cosmetic; expanding them would test whether current coercive
  methods can handle indefinite exponential forces.>

  <subsection|Elliptic, variational, and intrinsic formulations>

  <paperreview|Elliptic stochastic quantisation and dimensional
  reduction|<cite|AlbeverioDeVecchiGubinelli2020>|Albeverio, De Vecchi, and
  Gubinelli give a rigorous elliptic stochastic-quantisation mechanism in
  which a field in <math|d+2> dimensions solves a random elliptic equation
  and its restriction has the law of a <math|d>-dimensional Gibbs field.
  Supersymmetry and noncommutative-probability ideas provide the
  dimensional-reduction identity while resolving gaps in earlier
  formulations.|The work opens a second construction route that is geometric
  rather than ergodic: no long fictitious-time limit is required. The price
  is a specialised supersymmetric structure and delicate uniqueness for the
  elliptic random equation. Extending the mechanism beyond the models
  compatible with dimensional reduction is a central StochFields target.>

  <paperreview|Elliptic quantisation of two-dimensional
  QFTs|<cite|albeverio2019elliptic>|This sequel applies elliptic stochastic
  quantisation to concrete two-dimensional polynomial and exponential field
  theories, proving existence and uniqueness in representative finite- and
  infinite-volume settings and recovering the desired Gibbs laws through
  dimensional reduction.|The paper demonstrates that the abstract
  construction has real nonperturbative reach. The model-by-model estimates
  also show its current limitation: dimensional reduction does not
  automatically supply global solvability, and every new interaction still
  demands control of a singular nonlinear elliptic equation.>

  <paperreview|A variational method for <PhiFourThree>|<cite|BarashkovGubinelli2020>|Barashkov
  and Gubinelli represent the Laplace transform of the finite-volume
  <math|\<Phi\><rsup|4><rsub|3>> measure as the value of a stochastic
  optimal-control problem along a scale-regularised Gaussian process. After
  renormalising the control functional, <math|\<Gamma\>>-convergence produces
  a variational description of the unregularised field.|This turns a formal
  path integral into an optimisation problem with compactness and
  lower-semicontinuity tools. The formulation is especially well suited to
  large deviations and couplings, but it does not by itself furnish all local
  observables or long-distance properties; the infinite-volume and stability
  questions require additional analysis.>

  <paperreview|Variational Euclidean fields in infinite
  volume|<cite|BarashkovGubinelli2021>|The infinite-volume extension proves
  tightness and a large-deviation principle for
  <math|\<varphi\><rsup|4><rsub|2>> without spatial cutoffs and describes
  limiting fields through a weak FBSDE. It also treats the exponential model
  through its full <math|L<rsup|1>> regime
  <math|\<beta\><rsup|2>\<less\>8*\<pi\>>, proving uniqueness of the
  infinite-volume limit and a variational characterisation.|The comparison
  between polynomial and exponential models is revealing: the same control
  architecture works, but uniqueness for general
  <math|P<around|(|\<varphi\>|)><rsub|2>> is blocked by stability of the weak
  FBSDE under local perturbations. That obstruction identifies a precise
  research problem rather than a vague lack of compactness.>

  <paperreview|Stochastic observables and Wilson--Itô
  diffusions|<cite|BailleulChevyrevGubinelli2026>|Bailleul, Chevyrev, and
  Gubinelli make stochastic observables primary, use logarithmically
  scale-covariant local diffusion coefficients, and develop explicit Gaussian
  composite fields and a compensated product. The updated manuscript also
  treats physical sigma-algebras, approximate WIDEs, gauge covariance,
  target-valued observables, sigma models, and Liouville geometry.|The
  framework is a conceptual platform for nonperturbative, symmetry-aware
  quantisation rather than a final construction of every target theory. Its
  value lies in making locality and scale evolution probabilistic; its
  challenge is to prove global existence and ultraviolet limits in nonlinear
  gauge or mixed systems where the scale coefficients are themselves
  singular.>

  <paperreview|A singular integration-by-parts
  characterisation|<cite|DeVecchiGubinelliTurra2022>|De Vecchi, Gubinelli,
  and Turra characterise the planar exponential field through a renormalised
  integration-by-parts identity, equivalently a Euclidean Dyson--Schwinger
  equation. Well-posedness of the singular identity is obtained within a
  class of measures at finite Wasserstein distance from the Gaussian free
  field, using a controlled coupling to define the renormalised term.|This
  answers a fundamental identification question: a field can be specified
  intrinsically by the equations its expectations satisfy, rather than by a
  cutoff construction. The Wasserstein/Gaussian-comparison hypothesis is
  substantial. Removing it, treating phases far from the reference field, or
  proving analogous gauge-covariant identities are major open directions.>

  <paperreview|Equivalence of path-integral and stochastic
  quantisation|<cite|BenedettiChevyrevGurau2026>|Benedetti, Chevyrev, and
  Gurau give two proofs of equivalence between path-integral and stochastic
  quantisation for generic scalar Euclidean theories. Forest-indexed Taylor
  interpolation supplies one proof term by term in the Feynman expansion and
  another at the path-integral level without expanding the entire
  perturbative series.|The work sharpens the conceptual bridge between two
  quantisation languages and makes constructive-field-theory combinatorics
  explicit. ``Generic'' here concerns the formal or regulated scalar setting
  treated by the method; it should not be read as a turnkey nonperturbative
  construction of singular continuum gauge, fermionic, or complex-action
  theories.>

  <subsection|Gauge fields>

  <paperreview|An Abelian gauge theory|<cite|Shen2018>|Shen derives a
  continuum stochastic quantisation for an Abelian gauge theory from lattice
  dynamics. A DeTurck-type gauge produces a parabolic equation, discrete
  regularity structures control the limit, and Ward-identity cancellations
  organise the counterterms so that the resulting dynamics has the expected
  gauge behaviour.|This is an early rigorous demonstration that lattice
  approximation, gauge fixing, and singular-SPDE renormalisation can be
  reconciled. Abelian commutativity removes major nonlinear obstructions;
  non-Abelian orbit spaces, global dynamics, and invariant-measure
  identification demand substantially more geometry.>

  <paperreview|The two-dimensional Yang--Mills Langevin
  dynamic|<cite|ChandraChevyrevHairerShen2022>|Chandra, Chevyrev, Hairer, and
  Shen construct a canonical Markov process for two-dimensional Yang--Mills
  on a space of distributional connections modulo gauge. They build a
  topology supporting rough holonomies and a continuous gauge action, solve a
  gauge-fixed singular SPDE with regularity structures, and project the
  dynamics to gauge orbits.|The paper solves the state-space problem as well
  as the equation; without that geometric layer, gauge covariance would be
  merely formal. The construction is two-dimensional and technically local
  before further invariant-measure work. Quantitative mixing and comparable
  global control in three dimensions remain harder.>

  <paperreview|Three-dimensional Yang--Mills--Higgs|<cite|ChandraChevyrevHairerShen2024>|The
  authors define nonlinear state and orbit spaces for distributional
  three-dimensional Yang--Mills--Higgs fields and construct local
  renormalised stochastic dynamics with regularity structures. Symmetry and
  small-noise arguments single out counterterms for which the dynamics is
  gauge covariant in law, yielding a canonical Markov process on gauge orbits
  up to possible blow-up.|This is a central advance because non-Abelian
  geometry and three-dimensional singularity are handled together. The
  explicit ``up to blow-up'' qualification is the remaining large-field
  problem: a full constructive field theory needs global dynamics or an
  alternative invariant-measure construction plus identification.>

  <paperreview|Invariant measure and universality in two-dimensional
  Yang--Mills|<cite|ChevyrevShen2023>|Chevyrev and Shen identify the
  two-dimensional Yang--Mills measure as invariant for the Langevin dynamics
  and prove universality from several lattice gauge actions, including
  Wilson-, Villain-, and Manton-type discretisations. The analysis combines
  regularity structures, lattice gauge theory, and a Bourgain-style
  invariant-measure argument, with a decomposition into a Gaussian free
  component and a more regular remainder.|This completes an important
  constructive loop: microscopic dynamics converge, the continuum process is
  gauge meaningful, and its invariant law is the intended field. The result
  is special to two dimensions, where the measure is comparatively tractable;
  three-dimensional globalisation and four-dimensional ultraviolet behaviour
  remain qualitatively different problems.>

  <paperreview|A paracontrolled construction of two-dimensional stochastic
  Yang--Mills|<cite|BringmannCao2023>|Bringmann and Cao develop a
  paracontrolled approach to the two-dimensional stochastic Yang--Mills
  equation. They construct coordinate-invariant stochastic objects and prove
  local well-posedness and gauge covariance using paradifferential analysis
  rather than the full regularity-structures machinery.|The alternative proof
  architecture is valuable: it exposes analytic cancellations and can lower
  the entry cost for further PDE work. It does not make the geometric
  difficulties disappear, and its two-dimensional local theory must still be
  supplemented by invariant-law and long-time arguments for a complete
  quantisation.>

  <paperreview|Uniqueness of gauge-covariant renormalisation in three
  dimensions|<cite|ChevyrevShen2026>|Chevyrev and Shen prove uniqueness of
  the mass renormalisation compatible with gauge covariance for
  three-dimensional stochastic Yang--Mills--Higgs. Refined short-time
  expansions and regularised Wilson-loop observables strengthen the
  underlying state space and isolate the symmetry-allowed counterterm.|The
  result converts ``choose counterterms to restore symmetry'' into a
  uniqueness statement, an essential universality principle. It still
  addresses renormalisation and local structure rather than the
  global-in-time construction of the three-dimensional field, so the
  programme's coercivity and invariant-measure agenda remains active.>

  <subsection|Fermionic, mixed, and noncommutative fields>

  <paperreview|Grassmannian stochastic analysis and Euclidean
  fermions|<cite|AlbeverioBorasiDeVecchiGubinelli2020>|The authors realise
  Grassmann random variables inside a noncommutative
  <math|C<rsup|\<ast\>>>-probability space and develop Gaussian variables,
  Brownian motion, stochastic integration, and stochastic differential
  equations in that setting. They formulate Langevin quantisation for
  Euclidean fermions and apply the framework to a Yukawa model with a spatial
  cutoff.|This supplies the missing probabilistic language for anticommuting
  degrees of freedom without replacing them by purely formal symbols. The
  bounded/operator-algebraic and cutoff setting is a starting point:
  continuum limits, unbounded fields, and singular mixed interactions require
  stronger noncommutative analytic estimates.>

  <paperreview|Subcritical Euclidean fermionic field
  theories|<cite|DeVecchiFrestaGubinelli2025>|De Vecchi, Fresta, and
  Gubinelli introduce a fermionic FBSDE along scale and use it as a
  stochastic quantisation of Grassmann measures. For weakly coupled
  subcritical theories they construct the field nonperturbatively and prove
  quantitative properties including exponential decay of correlations.|The
  scale/FBSDE formulation avoids asking for a positivity-preserving Markov
  process on an ordinary probability space, which would be unnatural for
  fermions. Weak coupling and subcriticality remain central assumptions;
  asymptotically free two-dimensional models and strong mixed boson--fermion
  coupling are the next decisive tests.>

  <paperreview|A dynamical <math|<math-up|Yukawa><rsub|2>>
  model|<cite|ChandraHairerPeev2023>|Chandra, Hairer, and Peev construct
  local solutions for a mildly regularised stochastic quantisation of a
  two-dimensional Yukawa model coupling a self-interacting boson to fermions.
  A Da Prato--Debussche-type expansion is combined with a noncommutative
  localisation framework to avoid otherwise nonlocal divergences.|The paper
  shows concretely how mixed statistics alter renormalisation and
  localisation. The regularisation and local-in-time nature of the result are
  important limitations: removal of the remaining cutoff and global control
  would turn the dynamical model into a full constructive Yukawa field.>

  <paperreview|Noncommutative <math|L<rsup|p>> spaces and Grassmann
  stochastic analysis|<cite|DeVecchiFrestaGordinaGubinelli2025>|This work
  develops stochastic analysis in nontracial noncommutative <math|L<rsup|p>>
  spaces, including martingale inequalities, stochastic integrals, a Girsanov
  theorem, and weak solutions of Grassmann SDEs. Applications include a
  Grassmann <math|\<Phi\><rsup|4><rsub|2>>-type model and weak formulations
  of singular noncommutative SPDEs.|The functional-analytic expansion is
  crucial for moving beyond bounded Grassmann variables and for obtaining
  estimates stable under dynamics. It is an enabling theory rather than a
  complete treatment of Gross--Neveu or gauge--fermion models; strong
  solution theory and renormalisation in genuinely singular operator-valued
  equations remain open.>

  <paperreview|Noncommutative regularity structures|<cite|ChandraHairerPeev2025>|Chandra,
  Hairer, and Peev extend regularity structures to processes valued in
  locally <math|m>-convex topological algebras, including local
  <math|C<rsup|\<ast\>>>-algebras used for fermionic SPDEs and Banach
  algebras containing <math|q>-Gaussian fields. They introduce a new
  Banach-algebra norm controlling operator insertions in noncommutative
  homogeneous chaoses.|This is a structural advance toward a unified
  singular-SPDE calculus for bosonic and fermionic objects. The abstract
  framework now has to be driven through full renormalised models:
  construction, globalisation, invariant states, and physical observables
  will determine how much of the scalar regularity-structures programme
  survives noncommutativity.>

  <subsection|Large-<math|N> and mean-field limits>

  <paperreview|The large-<math|N> <math|O<around|(|N|)>> linear sigma
  model|<cite|ShenSmithZhuZhu2020>|Shen, Smith, Rongchan Zhu, and Xiangchan
  Zhu analyse the coupled stochastic-quantisation system for the
  two-dimensional <math|O<around|(|N|)>> linear sigma model.
  Uniform-in-<math|N> bounds give a singular mean-field SPDE; for
  sufficiently large mass or small coupling, invariant measures converge to
  the massive Gaussian free field at quantitative rate, while invariant
  observables have nontrivial limiting correlations.|The work demonstrates
  that stochastic quantisation can control an internal-symmetry limit and
  extract composite observables, not merely single fields. The favourable
  mass/coupling regime avoids possible critical phenomena. Three-dimensional
  estimates are substantially more singular, as emphasised in
  <cite|Shen2022LargeNSurvey>, and a full critical large-<math|N> theory
  remains challenging.>

  <subsection|Hyperbolic stochastic quantisation and Gibbs dynamics>

  <paperreview|Renormalised two-dimensional stochastic nonlinear
  waves|<cite|GubinelliKochOh2018>|Gubinelli, Koch, and Oh introduce
  time-dependent Wick renormalisation for two-dimensional stochastic
  nonlinear wave equations and prove pathwise local well-posedness. They also
  establish a weak-universality result showing that the renormalised equation
  arises as a scaling limit of regular random wave models.|The paper
  establishes that dispersive equations can support a pathwise singular-SPDE
  theory despite lacking parabolic smoothing. Local existence does not supply
  invariant Gibbs dynamics, and the method initially relies on the particular
  Fourier and polynomial structure of the two-dimensional problem.>

  <paperreview|The three-dimensional quadratic stochastic wave
  equation|<cite|GubinelliKochOh2024>|Using paracontrolled calculus, the
  authors prove local well-posedness for the renormalised three-dimensional
  stochastic nonlinear wave equation with quadratic nonlinearity. Multilinear
  dispersive estimates construct the stochastic objects, while new random
  operators compensate for the failure of standard parabolic commutator
  smoothing.|This is a genuine extension of singular analysis into a
  non-smoothing regime, not a cosmetic transplant of parabolic theory. The
  theorem is local and periodic; global dynamics, invariant measures, and
  more general geometries require energy or probabilistic mechanisms beyond
  the local paracontrolled expansion.>

  <paperreview|Global two-dimensional stochastic nonlinear-wave
  dynamics|<cite|GubinelliKochOhTolomeo2020>|This work proves global
  well-posedness for the renormalised defocusing cubic stochastic nonlinear
  wave equation by combining a stochastic <math|I>-method with Gronwall
  estimates. For the damped equation it also constructs almost-sure global
  dynamics on the Gibbs ensemble and proves invariance using Bourgain's
  invariant-measure argument.|The result closes the local-to-global gap in an
  important defocusing model and connects forced wave dynamics to Gibbs
  quantisation. It depends on sign, dimension, and measure structure;
  focusing interactions and higher-dimensional equations can exhibit
  non-normalisability or blow-up and need different ideas.>

  <paperreview|Stochastic quantisation of the focusing
  <math|\<Phi\><rsup|3><rsub|3>> model|<cite|OhOkamotoTolomeo2021>|Oh,
  Okamoto, and Tolomeo establish a sharp weak/strong nonlinearity phase
  transition for the focusing <math|\<Phi\><rsup|3><rsub|3>> measure. In the
  weak regime the measure is normalisable but singular relative to the
  massive Gaussian free field, and the hyperbolic stochastic quantisation is
  almost surely global and invariant; in the strong regime they prove
  non-normalisability and lack of tight limiting measures.|The work is
  notable for treating construction and non-construction within one framework
  and for using variational and optimal-transport ideas in globalisation. Its
  cutoff, focusing, and periodic setting is highly structured, but the
  phase-transition mechanism is a valuable model for StochFields' broader
  goal of extracting qualitative field information from dynamics.>

  <paperreview|Smoluchowski--Kramers limits for singular stochastic
  waves|<cite|Zine2022>|Zine proves that suitably damped singular stochastic
  wave equations in two dimensions converge to their parabolic
  stochastic-quantisation limits as the inertial parameter vanishes. The
  analysis covers polynomial and sine--Gordon nonlinearities over
  parameter-appropriate time intervals, despite the different smoothing
  properties of wave and heat flows.|The result makes the relation between
  hyperbolic and parabolic quantisation mathematically precise rather than
  formal. Long-time convergence and invariant-measure interchange are more
  delicate than finite-time approximation, especially in regimes where global
  hyperbolic well-posedness is unavailable.>

  <subsection|Complex Langevin (CL) and computational extensions>

  <paperreview|A drift-tail criterion for complex
  Langevin|<cite|ShimasakiNagataNishimura2016>|Shimasaki, Nagata, and
  Nishimura formulate a practical condition for correct complex-Langevin
  convergence in terms of the probability distribution of the drift
  magnitude: sufficiently rapid, typically exponential-or-faster, decay
  controls the formal integrations by parts behind correctness. The criterion
  detects excursions and singular-drift failures in benchmark models.|The
  work supplied an influential operational diagnostic for sign-problem
  simulations. Later analysis clarifies that drift-tail control is a powerful
  necessary test but not universally sufficient to select the desired
  integration cycle; passing it should therefore not be confused with a
  complete proof of correctness.>

  <paperreview|Boundary terms, correctness, and
  spectrum|<cite|SeilerSextyStamatescu2024>|Seiler, Sexty, and Stamatescu
  analyse two distinct complex-Langevin failure modes: boundary terms can
  invalidate formal identities, while bad spectral behaviour can prevent
  convergence or select the wrong stationary sector. They propose weighted
  control criteria that rule out both phenomena for classes of holomorphic
  observables.|The paper refines the common belief that eliminating boundary
  terms alone settles correctness. Its functional-analytic criteria are
  stronger than easy numerical checks and may be difficult to verify in
  realistic lattice systems, but they provide the right separation between
  equilibrium diagnostics and spectral selection.>

  <paperreview|Necessary and sufficient conditions for
  correctness|<cite|MandlEtAl2025>|Mandl, Seiler, and Sexty prove a family of
  conditions combining Schwinger--Dyson identities with bounds on a specified
  observable space; together these are necessary and sufficient for the
  complex expectation values to be correct. Tests on low-dimensional models
  show that violations can expose wrong convergence without knowing the exact
  answer.|The theorem gives a mathematically clean endpoint to a long
  diagnostic discussion, but its ``all observables in a space'' quantifier
  prevents direct finite numerical certification. In practice the conditions
  are falsification tools: selected observables can reject a simulation,
  whereas passing finitely many checks cannot prove the full hypothesis.>

  <paperreview|A systematic comparison of complex-Langevin
  diagnostics|<cite|Mandl2026>|Mandl compares eight prominent correctness
  criteria across four nontrivial benchmark models, including
  Dyson--Schwinger tests, drift histograms, boundary terms, observable
  bounds, unitarity norms, and configurational temperature. The study
  contrasts predictive power, ease of use, and failure cases rather than
  presenting the diagnostics as interchangeable.|The resulting hierarchy is
  directly useful for computational practice: heuristic stability indicators
  should be paired with criteria closer to the mathematical correctness
  conditions. Toy models permit exact comparison, so the transfer to
  high-dimensional gauge and finite-density systems remains empirical;
  scalable observables and error quantification are open needs.>

  <paperreview|Diffusion models as lattice stochastic
  quantisation|<cite|WangAartsZhou2024>|Wang, Aarts, and Zhou reinterpret
  score-based diffusion models as learned reverse stochastic-quantisation
  flows and apply them to two-dimensional lattice <math|\<phi\><rsup|4>>
  theory. The trained sampler reproduces observables and substantially
  reduces critical autocorrelation in the reported experiments.|The work
  creates a useful dialogue between generative modelling and field-theory
  sampling, especially near critical slowing down. Learned scores introduce
  training, generalisation, and exactness questions; unlike an analytically
  specified Langevin generator, an approximate reverse flow requires
  correction or validation to prevent silent bias.>

  <paperreview|Stochastic quantisation as finite-time optimal
  control|<cite|Wang2026>|Wang formulates quantisation as a finite-time
  stochastic optimal-control problem that steers a tractable reference
  process to the target field distribution. A neural network approximates the
  residual Doob-transform control, while exact path reweighting is designed
  so that imperfect training increases estimator variance rather than
  introducing model bias; lattice <math|\<phi\><rsup|4><rsub|2>> benchmarks
  agree with hybrid Monte Carlo.|The method replaces asymptotic equilibration
  by controlled transport and makes direct contact with the variational
  StochFields strand. Its practical success depends on weight variance,
  coverage of multimodal regions, and scaling with volume; exact reweighting
  protects correctness only when the resulting estimators remain
  statistically usable.>

  <paperreview|Jump-diffusion stochastic quantisation|<cite|Rothkopf2026>|Rothkopf
  extends Markovian stochastic quantisation from continuous diffusions to
  jump--diffusion processes with Lévy-flight updates. Carefully constructed
  jumps preserve the target <math|e<rsup|-S>> distribution while crossing
  action barriers; in two-dimensional <math|U<around|(|1|)>> lattice gauge
  theory they improve or restore ergodicity against topological
  freezing.|This is a timely reminder that the quantising process need not be
  a local Brownian diffusion. The first results are lattice and algorithmic;
  continuum limits, renormalisation of nonlocal generators, computational
  cost, and compatibility with non-Abelian gauge symmetry will determine
  whether jump quantisation becomes a general constructive tool.>

  <section|What the recent literature shows>

  The recent literature broadens stochastic quantisation in three directions.
  First, coercive estimates and multiscale flows increasingly separate local
  renormalisation from the global large-field problem. Second, elliptic,
  variational, gauge, fermionic, and hyperbolic formulations show that no
  single Langevin equation exhausts the constructive possibilities. Third,
  computational extensions make correctness diagnostics and bias control part
  of the mathematical problem. The persistent frontier is to combine these
  gains in models where locality, geometry, non-positivity, or criticality
  obstruct the scalar coercive picture.

  Readers interested in the conceptual background should return to
  <notes-link|QFT and Euclidean QFT|qft-euclidean-qft.tm>; for a
  scale-indexed formulation of observables and renormalisation, continue with
  <notes-link|Wilson--Ito diffusions|wilson-ito.tm>.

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

    <bibitem*|7><bib-year-section|2025><label|bib-MandlEtAl2025>M.<nbsp>Mandl,
    E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty. <newblock>Necessary and
    sufficient conditions for correctness of complex langevin.
    <newblock><with|font-shape|italic|Journal of Physics A: Mathematical and
    Theoretical>, 58:495202, 2025.<newblock>
    <newblock><hlink|10.1088/1751-8121/ae2245|https://doi.org/10.1088/1751-8121/ae2245>

    <bibitem*|8><label|bib-KusuokaNagoji2025>S.<nbsp>Kusuoka<localize| and
    >H.<nbsp>Nagoji. <newblock>Stochastic quantization of the weighted
    exponential QFT. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2512.18927|https://doi.org/10.48550/arXiv.2512.18927>

    <bibitem*|9><label|bib-DeVecchiFrestaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta<localize|, and >M.<nbsp>Gubinelli. <newblock>A
    stochastic analysis of subcritical Euclidean fermionic field theories.
    <newblock><with|font-shape|italic|The Annals of Probability>, 53,
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2210.15047|https://doi.org/10.48550/arXiv.2210.15047>

    <bibitem*|10><label|bib-DeVecchiFrestaGordinaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta, M.<nbsp>Gordina<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Non-commutative <math|L<rsup|p>> spaces and
    grassmann stochastic analysis. <newblock><with|font-shape|italic|Probability
    Theory and Related Fields>, 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.08497|https://doi.org/10.48550/arXiv.2305.08497>

    <bibitem*|11><label|bib-ChevyrevGubinelli2025>I.<nbsp>Chevyrev<localize|
    and >M.<nbsp>Gubinelli. <newblock>The large field problem in coercive
    singular PDEs. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2510.20716|https://doi.org/10.48550/arXiv.2510.20716>

    <bibitem*|12><label|bib-ChandraHairerPeev2025>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>Noncommutative
    regularity structures. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2509.07948|https://doi.org/10.48550/arXiv.2509.07948>

    <bibitem*|13><bib-year-section|2024><label|bib-WangAartsZhou2024>L.<nbsp>Wang,
    G.<nbsp>Aarts<localize|, and >K.<nbsp>Zhou. <newblock>Diffusion models as
    stochastic quantization in lattice field theory.
    <newblock><with|font-shape|italic|Journal of High Energy Physics>,
    2024(5):60, 2024.<newblock> <newblock><hlink|10.1007/JHEP05(2024)060|https://doi.org/10.1007/JHEP05(2024)060>

    <bibitem*|14><label|bib-SeilerSextyStamatescu2024>E.<nbsp>Seiler,
    D.<nbsp>Sexty<localize|, and >I.-O.<nbsp>Stamatescu. <newblock>Complex
    langevin: correctness criteria, boundary terms, and spectrum.
    <newblock><with|font-shape|italic|Physical Review D>, 109:14509,
    2024.<newblock> <newblock><hlink|10.1103/PhysRevD.109.014509|https://doi.org/10.1103/PhysRevD.109.014509>

    <bibitem*|15><label|bib-KloseMayorcas2024>T.<nbsp>Klose<localize| and
    >A.<nbsp>Mayorcas. <newblock>Large deviations of the
    <math|\<Phi\><rsup|4><rsub|3>> measure via stochastic quantisation.
    <newblock>2024. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.00975|https://doi.org/10.48550/arXiv.2402.00975>

    <bibitem*|16><label|bib-GubinelliMeyer2024>M.<nbsp>Gubinelli<localize|
    and >S.-J.<nbsp>Meyer. <newblock>The FBSDE approach to sine\UGordon up to
    <math|6*\<pi\>>. <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.13648|https://doi.org/10.48550/arXiv.2401.13648>

    <bibitem*|17><label|bib-GubinelliKochOh2024>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Paracontrolled
    approach to the three-dimensional stochastic nonlinear wave equation with
    quadratic nonlinearity. <newblock><with|font-shape|italic|Journal of the
    European Mathematical Society>, 26(3):817\U874, 2024.<newblock>
    <newblock><hlink|10.4171/JEMS/1294|https://doi.org/10.4171/JEMS/1294>

    <bibitem*|18><label|bib-GubinelliHofmanovaRana2024>M.<nbsp>Gubinelli,
    M.<nbsp>Hofmanová<localize|, and >N.<nbsp>Rana. <newblock>Decay of
    correlations in stochastic quantization: the exponential Euclidean field
    in two dimensions. <newblock>2024. <newblock>Accepted version.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.12017|https://doi.org/10.48550/arXiv.2305.12017>

    <bibitem*|19><label|bib-GubinelliHairerOhZine2024>M.<nbsp>Gubinelli,
    M.<nbsp>Hairer, T.<nbsp>Oh<localize|, and >Y.<nbsp>Zine. <newblock>A
    simple construction of the sine\UGordon model via stochastic
    quantisation. <newblock>2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2412.16404|https://doi.org/10.48550/arXiv.2412.16404>

    <bibitem*|20><label|bib-EulryMouzardRobert2024>A.<nbsp>Eulry,
    A.<nbsp>Mouzard<localize|, and >T.<nbsp>Robert. <newblock>Anderson
    stochastic quantization equation. <newblock>2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.12742|https://doi.org/10.48550/arXiv.2401.12742>

    <bibitem*|21><label|bib-ChandraChevyrevHairerShen2024>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Stochastic quantisation of Yang--Mills--Higgs in three
    dimensions. <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    237:541\U696, 2024.<newblock> <newblock><hlink|10.1007/s00222-024-01260-2|https://doi.org/10.1007/s00222-024-01260-2>

    <bibitem*|22><bib-year-section|2023><label|bib-DuchGubinelliRinaldi2023>P.<nbsp>Duch,
    M.<nbsp>Gubinelli<localize|, and >P.<nbsp>Rinaldi. <newblock>Parabolic
    stochastic quantisation of the fractional <math|\<Phi\><rsup|4><rsub|3>>
    model in the full subcritical regime. <newblock>2023. <newblock>ArXiv
    version 4, 2025.<newblock> <newblock><hlink|10.48550/arXiv.2303.18112|https://doi.org/10.48550/arXiv.2303.18112>

    <bibitem*|23><label|bib-ChevyrevShen2023>I.<nbsp>Chevyrev<localize| and
    >H.<nbsp>Shen. <newblock>Invariant measure and universality of the
    two-dimensional Yang--Mills langevin dynamic. <newblock>2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2302.12160|https://doi.org/10.48550/arXiv.2302.12160>

    <bibitem*|24><label|bib-ChandraHairerPeev2023>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>A dynamical
    Yukawa<rsub|<math|2>> model. <newblock>2023. <newblock>Revised
    2024.<newblock> <newblock><hlink|10.48550/arXiv.2305.07388|https://doi.org/10.48550/arXiv.2305.07388>

    <bibitem*|25><label|bib-BringmannCao2023>B.<nbsp>Bringmann<localize| and
    >S.<nbsp>Cao. <newblock>A paracontrolled approach to the two-dimensional
    stochastic Yang--Mills equation. <newblock>2023. <newblock>Revised 2025;
    to appear in Memoirs of the AMS.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.07197|https://doi.org/10.48550/arXiv.2305.07197>

    <bibitem*|26><bib-year-section|2022><label|bib-Zine2022>Y.<nbsp>Zine.
    <newblock>Smoluchowski\UKramers approximation for singular stochastic
    wave equations in two dimensions. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2206.08717|https://doi.org/10.48550/arXiv.2206.08717>

    <bibitem*|27><label|bib-Shen2022LargeNSurvey>H.<nbsp>Shen. <newblock>A
    stochastic PDE approach to large <math|N> problems in quantum field
    theory: a survey. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2208.02381|https://doi.org/10.48550/arXiv.2208.02381>

    <bibitem*|28><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|29><label|bib-ChandraChevyrevHairerShen2022>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Langevin dynamic for the two-dimensional Yang--Mills measure.
    <newblock><with|font-shape|italic|Publications Mathématiques de l'IHÉS>,
    136:1\U147, 2022.<newblock> <newblock><hlink|10.1007/s10240-022-00132-0|https://doi.org/10.1007/s10240-022-00132-0>

    <bibitem*|30><bib-year-section|2021><label|bib-OhOkamotoTolomeo2021>T.<nbsp>Oh,
    M.<nbsp>Okamoto<localize|, and >L.<nbsp>Tolomeo. <newblock>Stochastic
    quantization of the <math|\<Phi\><rsup|3><rsub|3>>-Model.
    <newblock>2021.<newblock> <newblock><hlink|10.48550/arXiv.2108.06777|https://doi.org/10.48550/arXiv.2108.06777>

    <bibitem*|31><label|bib-GubinelliHofmanova2021>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>A PDE construction of the Euclidean
    <math|\<Phi\><rsup|4><rsub|3>> quantum field theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 384:1\U75, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-04022-0|https://doi.org/10.1007/s00220-021-04022-0>

    <bibitem*|32><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock>2021.<newblock>
    <newblock><hlink|10.48550/arXiv.2112.05562|https://doi.org/10.48550/arXiv.2112.05562>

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
    <associate|bib-MandlEtAl2025|<tuple|7|?>>
    <associate|bib-KusuokaNagoji2025|<tuple|8|?>>
    <associate|bib-DeVecchiFrestaGubinelli2025|<tuple|9|?>>
    <associate|bib-DeVecchiFrestaGordinaGubinelli2025|<tuple|10|?>>
    <associate|bib-ChevyrevGubinelli2025|<tuple|11|?>>
    <associate|bib-ChandraHairerPeev2025|<tuple|12|?>>
    <associate|bib-WangAartsZhou2024|<tuple|13|?>>
    <associate|bib-SeilerSextyStamatescu2024|<tuple|14|?>>
    <associate|bib-KloseMayorcas2024|<tuple|15|?>>
    <associate|bib-GubinelliMeyer2024|<tuple|16|?>>
    <associate|bib-GubinelliKochOh2024|<tuple|17|?>>
    <associate|bib-GubinelliHofmanovaRana2024|<tuple|18|?>>
    <associate|bib-GubinelliHairerOhZine2024|<tuple|19|?>>
    <associate|bib-EulryMouzardRobert2024|<tuple|20|?>>
    <associate|bib-ChandraChevyrevHairerShen2024|<tuple|21|?>>
    <associate|bib-DuchGubinelliRinaldi2023|<tuple|22|?>>
    <associate|bib-ChevyrevShen2023|<tuple|23|?>>
    <associate|bib-ChandraHairerPeev2023|<tuple|24|?>>
    <associate|bib-BringmannCao2023|<tuple|25|?>>
    <associate|bib-Zine2022|<tuple|26|?>>
    <associate|bib-Shen2022LargeNSurvey|<tuple|27|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|28|?>>
    <associate|bib-ChandraChevyrevHairerShen2022|<tuple|29|?>>
    <associate|bib-OhOkamotoTolomeo2021|<tuple|30|?>>
    <associate|bib-GubinelliHofmanova2021|<tuple|31|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|32|?>>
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