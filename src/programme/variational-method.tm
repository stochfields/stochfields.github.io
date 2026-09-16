<TeXmacs|2.1.4>

<style|<tuple|notes|stochfields|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|PhiFourThree|<macro|<math|\<Phi\><rsup|4><rsub|3>>>>

    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <sf-paper-findings|<arg|findings>>

      <sf-paper-outlook|<arg|assessment>>
    </macro>>
  </hide-preamble>

  <notes-header>

  <sf-wide-banner|<image|../../resources/stochfields-variational-method-hero.png|48em|||>>

  <chapter*|The Barashkov--Gubinelli variational method>

  <notes-abstract|Stochastic control along a scale decomposition of the
  Gaussian free field: the Boué--Dupuis formula, renormalisation, weak
  forward--backward equations, large deviations, and recent applications to
  singular Gibbs fields, dispersive invariant measures, quasi-invariance, and
  thermodynamic asymptotics.>

  <sf-wide-lede|The method replaces a difficult exponential expectation by an
  optimisation over adapted drifts. For singular Euclidean fields this is
  more than an estimate: the drift records how the interaction changes the
  field scale by scale, while its quadratic energy measures the probabilistic
  cost of that change. Renormalisation is then performed inside a stochastic
  control problem rather than directly on a formal density.>

  <section|From a Gaussian field to a control problem>

  <subsection|A Gaussian field revealed by scale>

  Let <math|B> be a cylindrical Brownian motion and choose smoothing
  operators <math|J<rsub|t>> so that a cutoff Gaussian free field can be
  written as

  <sf-wide-equation|<\equation*>
    W<rsub|T>=<big|int><rsub|0><rsup|T>J<rsub|t>\<mathd\>B<rsub|t>,<space|2em>
    C<rsub|T>=<big|int><rsub|0><rsup|T>J<rsub|t>J<rsub|t><rsup|\<ast\>>
    \<mathd\>t.
  </equation*>>

  The parameter <math|t> is a resolution scale, not physical time. Increasing
  <math|t> reveals more covariance and hence finer field fluctuations.
  Different decompositions are possible; what matters is that the covariance
  is built from positive increments and that the filtration remembers only
  the scales already revealed.

  An adapted control <math|u> changes the Brownian increments and produces a
  Cameron--Martin shift of the field,

  <\equation*>
    I<rsub|T><around|(|u|)>=<big|int><rsub|0><rsup|T>J<rsub|t>u<rsub|t>
    \<mathd\>t.
  </equation*>

  Adaptedness is essential. The choice of <math|u<rsub|t>> may depend on the
  coarse scales already seen, but not on future Gaussian increments. The
  control is therefore a causal, scale-by-scale deformation of the free
  field.

  <subsection|The Boué--Dupuis identity>

  For a sufficiently integrable functional <math|F>, the variational
  representation of Boué and Dupuis gives

  <sf-wide-equation|<\equation*>
    -log<space|0.2em>\<bbb-E\><around*|[|exp<around|(|-F<around|(|W<rsub|T>|)>|)>|]>
    =<below|inf|u>\<bbb-E\><around*|[|F<around|(|W<rsub|T>+I<rsub|T><around|(|u|)>|)>
    +<frac|1|2><big|int><rsub|0><rsup|T>\<nobracket\>u<rsub|t>\<nobracket\><rsup|2>
    \<mathd\>t|]>.
  </equation*>>

  The left side is a nonlinear Laplace transform. The right side balances the
  interaction evaluated at a controlled field against the quadratic cost of
  changing the Gaussian law <cite|BoueDupuis1998>. In finite dimensions this
  is closely related to the Gibbs variational principle and relative entropy.
  The adapted formulation is better suited to a field assembled continuously
  in scale.

  <sf-message-grid|<sf-message-card|<sf-message-number|1. Reveal><new-line>A
  covariance decomposition turns the free field into a scale-indexed
  martingale.><sf-message-card|<sf-message-number|2. Control><new-line>An
  adapted drift modifies each newly revealed Gaussian increment and pays
  quadratic energy.><sf-message-card|<sf-message-number|3.
  Renormalise><new-line>The divergent pieces of the interaction and of the
  optimal drift are reorganised before the ultraviolet cutoff is removed.>>

  <subsection|Why this is useful for Gibbs measures>

  At cutoff <math|T>, a Gibbs law has the schematic form

  <\equation*>
    \<mu\><rsub|T><around|(|\<mathd\>\<phi\>|)>=Z<rsub|T><rsup|-1>
    exp<around|(|-V<rsub|T><around|(|\<phi\>|)>|)>
    \<mu\><rsub|0,T><around|(|\<mathd\>\<phi\>|)>.
  </equation*>

  Bounds on <math|Z<rsub|T>> and on tilted Laplace transforms become bounds
  on a control problem with <math|F=V<rsub|T>> or <math|F=V<rsub|T>+f>. This
  converts exponential integrability into an energy estimate. It is
  particularly effective when the interaction is singular or unbounded below:
  one can construct test drifts to prove divergence, or show that every drift
  pays enough energy to prove normalisability.

  <section|Renormalisation inside the variational problem>

  <subsection|The ultraviolet difficulty>

  For <PhiFourThree>, the formal interaction <math|<big|int>\<phi\><rsup|4>>
  is not defined on the support of the three-dimensional free field. Wick
  ordering removes only the first visible divergence; further counterterms
  appear when nonlinear stochastic objects are combined. Thus neither the
  potential nor the optimiser has a naive cutoff-free limit.

  Barashkov and Gubinelli's foundational paper starts from the scale-control
  identity at finite cutoff, expands the controlled interaction, and changes
  variables in the drift so that singular stochastic terms are isolated from
  a more regular remainder. The standard mass and vacuum counterterms cancel
  the divergent pieces. Uniform coercive estimates then control the
  remainder, and <math|\<Gamma\>>-convergence passes the variational
  characterisation to the limiting <PhiFourThree> measure
  <cite|BarashkovGubinelli2020>.

  <sf-callout|<with|font-series|bold|The central point.> The variational
  formula does not make renormalisation disappear. It places the divergent
  quantities in an optimisation problem whose algebra can be reorganised so
  that the singular stochastic part and the controlled remainder can be
  estimated separately.>

  <subsection|Optimisers, HJB flow, and Polchinski flow>

  At finite cutoff, the value function obtained by stopping the control
  problem at scale <math|t> satisfies a backward Hamilton--Jacobi--Bellman
  equation. Under the logarithmic transform, this equation is the stochastic
  control counterpart of the Polchinski renormalisation-group flow. The
  effective potential evolves when a covariance shell is integrated out; the
  optimal feedback drift is its scale derivative transported through
  <math|J<rsub|t>>.

  Formally, an optimal controlled field satisfies a forward--backward system

  <sf-wide-equation|<\equation*>
    \<mathd\>X<rsub|t>=J<rsub|t>\<mathd\>B<rsub|t>
    +J<rsub|t>u<rsub|t>\<mathd\>t,<space|2em>
    u<rsub|t>=-J<rsub|t><rsup|\<ast\>>\<bbb-E\><around*|[| D
    V<around|(|X<rsub|T>|)>\|\<cal-F\><rsub|t>|]>.
  </equation*>>

  This display is schematic: in a singular model the terminal derivative and
  some products require renormalisation, and the backward component is often
  the mathematically safer object. Barashkov's thesis develops this
  HJB/Polchinski correspondence, together with applications to ultraviolet
  stability, correlations, and semiclassical asymptotics
  <cite|barashkovVariationalApproachGibbs2021>.

  <subsection|A second representation by change of measure>

  The same control analysis can suggest a drift whose Girsanov transform
  absorbs the leading singularity. Barashkov and Gubinelli used this to
  represent the <PhiFourThree> measure relative to a shifted reference law,
  even though it is singular relative to the original Gaussian free field
  <cite|barashkov2021phi43>. Variational and Girsanov representations are
  therefore complementary: one controls Laplace transforms and compactness;
  the other identifies a useful probabilistic reference process.

  <section|Weak formulations and large deviations>

  <subsection|Why a weak forward--backward equation appears>

  Finite-cutoff optimisers live on a chosen Brownian probability space. In an
  ultraviolet or infinite-volume limit, the controls may converge only in
  distribution. There may be no common noise on which all limiting objects
  converge strongly. The robust object is then the joint law of the noise,
  field, and control, together with its martingale and optimality identities.
  This is the weak forward--backward stochastic differential equation, or
  wFBSDE, associated with the field.

  Barashkov and Gubinelli use this weak formulation in infinite volume for
  two-dimensional Euclidean fields. They prove tightness for
  <math|\<varphi\><rsup|4><rsub|2>>, obtain a large-deviation principle for
  every infinite-volume limit, and extend the framework to more general
  <math|P<around|(|\<varphi\>|)><rsub|2>> models. For the exponential model
  <math|exp<around|(|\<beta\>\<varphi\>|)><rsub|2>> in the full
  <math|L<rsup|1>> regime <math|\<beta\><rsup|2>\<less\>8*\<pi\>>, they also
  prove uniqueness of the infinite-volume limit and a variational
  characterisation of it <cite|BarashkovGubinelli2021>.

  The polynomial case exposes an important limitation. Tightness and a weak
  characterisation do not automatically imply uniqueness: one must control
  the response of the wFBSDE to local perturbations. That stability problem
  is precisely where the weak formulation records more than an ordinary
  partition-function estimate.

  <subsection|The Laplace principle from controlled noise>

  Let the Gaussian fluctuations have size <math|<sqrt|\<varepsilon\>>>. After
  rescaling the control, Boué--Dupuis gives the prototype

  <sf-wide-equation|<\equation*>
    -\<varepsilon\> log<space|0.2em>\<bbb-E\><around*|[|
    exp<around|(|-F<around|(|<sqrt|\<varepsilon\>>W|)>/\<varepsilon\>|)>|]>
    =<below|inf|u>\<bbb-E\><around*|[|F<around|(|<sqrt|\<varepsilon\>>W+I<around|(|u|)>|)>
    +<frac|1|2><big|int>\<nobracket\>u<rsub|t>\<nobracket\><rsup|2>\<mathd\>t|]>.
  </equation*>>

  As <math|\<varepsilon\>\<downarrow\>0>, the explicit random part vanishes
  while the controlled shift remains. Compactness and lower-semicontinuity
  turn the stochastic optimisation into a deterministic action minimisation.
  This is the weak-convergence route to a Laplace principle and hence to
  large deviations. In a renormalised Gibbs field, the work lies in proving
  that the controlled nonlinear energies converge and that nearly optimal
  controls are tight. The wFBSDE supplies exactly the joint weak formulation
  in which those statements can survive the removal of cutoffs.

  Gubinelli and Meyer carry the optimiser viewpoint further for the
  full-space sine--Gordon field below <math|\<beta\><rsup|2>=6*\<pi\>>. Their
  cutoff-free FBSDE yields large deviations, integrability, decay of local
  correlations, singularity relative to the free field, and
  Osterwalder--Schrader properties <cite|GubinelliMeyer2024>. This is a
  direct example of the control equation becoming a structural description of
  the interacting field, rather than only a device for bounding its partition
  function.

  <section|What recent work has proved with the method>

  The audited core below uses a stricter test than a citation search: each
  paper given its own review both cites the foundational Duke article and
  uses the controlled Gaussian or Boué--Dupuis formulation in a proof. Papers
  that mention the method only as background are omitted. The audit follows
  citations to the Duke paper and the references of verified applications,
  but the conclusions always require additional analytic, variational,
  geometric, or dynamical input specific to the model.

  <subsection|A thematic map of the literature>

  The literature is best viewed as a branching family rather than a linear
  sequence. The same Gaussian-control identity feeds several distinct
  analytic programmes.

  <sf-message-grid|<sf-message-card|<sf-message-number|Construction and
  locality><new-line>Ultraviolet stability and infinite-volume limits lead to
  multiscale couplings, boundary laws, and the Markov
  property.><sf-message-card|<sf-message-number|Thresholds and
  phases><new-line>Focusing NLS, Hartree, harmonic confinement, and grand
  canonical models use competing drifts to locate sharp normalisability and
  phase-transition thresholds.><sf-message-card|<sf-message-number|Dynamics
  and transport><new-line>Once the measure is controlled, separate PDE
  arguments yield invariant dynamics, equilibrium limits, and quantitative
  quasi-invariance.><sf-message-card|<sf-message-number|Thermodynamic
  asymptotics><new-line>Weak-control limits produce large deviations and free
  energies; refined estimates reach phase segregation, spectral gaps, and
  metastable transition rates.><sf-message-card|<sf-message-number|Nonlocal
  field theories><new-line>Hartree interactions and tensor contractions show
  that the architecture survives beyond local scalar polynomial
  potentials.><sf-message-card|<sf-message-number|New
  energies><new-line>Derivative interactions and geometric energies, such as
  Aviles--Giga, test how far stochastic control and
  <math|\<Gamma\>>-convergence can be combined.>>

  <subsection|Euclidean fields, coupling, and locality>

  <paperreview|The <PhiFourThree> variational
  construction|<cite|BarashkovGubinelli2020>|The Laplace transform of the
  cutoff field is represented as a scale-dependent stochastic control
  problem. Renormalised coercive estimates and <math|\<Gamma\>>-convergence
  give a cutoff-free variational characterisation.|This is the foundational
  work for the later literature. It constructs a powerful description of the
  measure; locality, Markov properties, infinite-volume uniqueness, and
  dynamics require further arguments.>

  <paperreview|Infinite volume and weak FBSDEs|<cite|BarashkovGubinelli2021>|The
  variational description is extended to infinite-volume two-dimensional
  fields. The paper proves tightness and large deviations for
  <math|\<varphi\><rsup|4><rsub|2>> limits and obtains uniqueness and a
  variational description for the exponential model in the full
  <math|L<rsup|1>> regime.|The wFBSDE is designed to be stable under weak
  convergence. For polynomial interactions, uniqueness remains tied to
  stability under local perturbations.>

  <paperreview|Multiscale coupling and extrema|<cite|barashkovMultiscaleCouplingMaximum2023>|Barashkov,
  Gunaratnam, and Hofstetter identify an exact correspondence between the
  Polchinski flow and the Boué--Dupuis optimiser for
  <math|P<around|(|\<varphi\>|)><rsub|2>>. It yields a coupling with the
  Gaussian free field at every scale and a randomly shifted Gumbel limit for
  the field maximum.|The result shows that an optimiser can encode a genuine
  coupling, not merely a numerical value for a Laplace transform. The proof
  also uses model-specific discrete harmonic analysis.>

  <paperreview|The Markov property on a cylinder|<cite|BarashkovGunaratnam2025>|Barashkov
  and Gunaratnam use the variational approach, in a form dual to the
  Polchinski flow, to treat rough boundary conditions for
  <math|\<varphi\><rsup|4><rsub|3>> on tori and cylinders. Their 2025
  preprint proves a version of Segal's axioms, the Markov property, and a
  characterisation of the boundary law up to absolutely continuous
  perturbations; it also derives spectral information for the associated
  Hamiltonian.|The Markov property is not a formal consequence of a Gibbs
  density. The proof needs control of boundary fields and sewing, so it is a
  substantial locality theorem built on top of the variational construction.>

  <subsection|Focusing measures and sharp thresholds>

  In a focusing model the potential is unbounded below. The same variational
  identity can prove either side of a phase transition. Lower bounds on the
  controlled energy establish finiteness of the partition function; a
  carefully chosen concentrating drift drives the variational value to
  <math|-\<infty\>> and proves non-normalisability.

  <paperreview|Optimal mass threshold for focusing
  NLS|<cite|ohOptimalIntegrabilityThreshold2022>|Oh, Sosoe, and Tolomeo
  combine the variational formulation with sharp Gagliardo--Nirenberg
  analysis to identify the optimal integrability threshold for the
  mass-critical focusing Gibbs measure on the torus.|The control formula
  exposes the competition between Gaussian cost and focusing energy. The
  sharp constant comes from the deterministic ground-state inequality, not
  from stochastic control alone.>

  <paperreview|Focusing fractional NLS|<cite|LiangWangFocusingFractionalNLS2022>|Liang
  and Wang apply the variational formula to the mass-critical fractional
  nonlinear Schrödinger Gibbs measure in arbitrary dimension. Together with
  an almost-sharp fractional Gagliardo--Nirenberg--Sobolev inequality on the
  torus, it gives the sharp normalisability and non-normalisability mass
  threshold.|This is a direct transfer of the method to fractional
  dispersion. The stochastic representation supplies the partition-function
  bounds, while the threshold is fixed by the associated deterministic
  ground-state problem.>

  <paperreview|Log-correlated focusing fields|<cite|ohRemarkGibbsMeasures2024>|Oh,
  Seong, and Tolomeo use the variational formulation to prove
  non-normalisability for focusing quartic Gibbs measures over log-correlated
  Gaussian fields and determine a precise divergence rate. They also treat
  cubic focusing constructions and related examples.|This demonstrates that
  the method can diagnose failure of a measure, not only construct it. The
  chosen control must reproduce the relevant concentration profile.>

  <paperreview|Hartree-type <math|\<Phi\><rsup|4><rsub|3>> and a critical
  transition|<cite|OhOkamotoTolomeoHartree2024>|Oh, Okamoto, and Tolomeo
  construct the focusing Hartree measure above the regularity threshold,
  prove non-normalisability below it, and obtain a weak/strong-coupling phase
  transition at the critical value. They also construct invariant stochastic
  wave dynamics in the normalisable regimes.|The nonlocal Hartree interaction
  changes the estimates, while the variational drift remains the mechanism
  for deciding whether the partition function can be finite.>

  <paperreview|The singular <math|\<Phi\><rsup|3><rsub|3>> measure and its
  dynamics|<cite|OhOkamotoTolomeo2021>|Oh, Okamoto, and Tolomeo use the
  Barashkov--Gubinelli approach to obtain uniform exponential integrability,
  tightness, and construction in the weakly nonlinear regime, and to prove
  non-normalisability in the strongly nonlinear regime. Paracontrolled
  analysis then gives invariant hyperbolic dynamics.|This work cleanly
  separates tasks: stochastic control constructs and distinguishes regimes
  for the measure, while singular PDE analysis supplies the dynamics.>

  <paperreview|Harmonic confinement|<cite|RobertSeongTolomeoWang2025>|Robert,
  Seong, Tolomeo, and Wang use the Barashkov--Gubinelli variational framework
  to obtain the sharp normalisability/non-normalisability dichotomy for
  focusing Gibbs measures with a harmonic potential in one dimension and,
  under radial symmetry, in higher dimensions.|The method remains effective
  without translation invariance. Spectral estimates for the harmonic
  oscillator replace Fourier estimates from the torus.>

  <paperreview|A large-volume focusing phase
  transition|<cite|tolomeoPhaseTransitionInvariant2023>|Tolomeo and Weber
  prove the phase transition conjectured for the focusing nonlinear
  Schrödinger Gibbs measure as the torus size tends to infinity. The
  variational representation reduces leading free-energy asymptotics to the
  competition between delocalised Gaussian fluctuations and a concentrating
  nonlinear profile.|This is a thermodynamic-limit application rather than an
  ultraviolet construction. It illustrates how the same control formula
  detects macroscopic concentration and phase selection.>

  <paperreview|Grand canonical <math|\<Phi\><rsup|3><rsub|2>> at the critical
  chemical potential|<cite|BarashkovSeongSosoeGrandCanonical2026>|Barashkov,
  Seong, and Sosoe use the Boué--Dupuis control problem to keep the
  ultraviolet estimates uniform and determine the exact chemical-potential
  threshold. At criticality, a separate coarse-graining argument and the
  maximum of a weakly correlated Gaussian process prove divergence of the
  partition function.|The control method resolves the singular small scales
  and supplies both upper and lower variational bounds. The sharp critical
  divergence also needs optimal inequalities and a genuinely infrared
  Gaussian-extrema argument.>

  <paperreview|Exponential NLS Gibbs measures|<cite|RobertExponentialNLS2024>|Robert
  uses the variational formula to prove that the focusing exponential
  Schrödinger Gibbs weight is non-normalisable even with an arbitrarily small
  mass cutoff, and to obtain uniform Gibbs-tail estimates in the defocusing
  construction. Compactness and dispersive arguments then produce invariant
  dynamics in the stated parameter regimes.|Here the same control identity
  has two roles: a concentrating drift proves failure in the focusing case,
  while coercive estimates strengthen probabilistic tails in the defocusing
  case.>

  <subsection|From construction to invariant dynamics>

  <paperreview|Fractional wave Gibbs dynamics|<cite|ForcellaPocovnicu2023>|Forcella
  and Pocovnicu first construct the Gibbs measure for a two-dimensional
  fractional nonlinear wave equation with the Barashkov--Gubinelli
  variational approach. A second-order expansion gives almost-sure local
  well-posedness, and invariance globalises the solutions.|The measure
  construction and the dynamical argument use different structures. The
  variational method supplies the probabilistic initial ensemble but does not
  by itself solve the nonlinear wave equation.>

  <paperreview|Three-dimensional Hartree wave
  measure|<cite|BringmannHartreeMeasures2022>|Bringmann adapts the
  Barashkov--Gubinelli construction to a nonlocal Hartree interaction,
  constructs the singular Gibbs measure, and identifies the exact regularity
  threshold separating singularity from absolute continuity with respect to
  the Gaussian free field.|The stochastic control architecture survives, but
  the nonlocal interaction requires new multilinear and renormalisation
  estimates. This measure is then tailored to the invariant wave dynamics
  developed in the sequel.>

  <paperreview|Dynamical sine--Gordon|<cite|ohInvariantGibbsDynamics2021>|Oh,
  Robert, Sosoe, and Wang use the variational approach to obtain the uniform
  exponential bound needed for the two-dimensional sine--Gordon Gibbs
  measure, then combine it with a probabilistic PDE argument to construct
  invariant hyperbolic dynamics in the stated subcritical regime.|This was an
  early demonstration that the method applies beyond polynomial interactions.
  The field construction and the dynamical well-posedness remain logically
  separate steps.>

  <paperreview|Zakharov--Yukawa phase transition and
  dynamics|<cite|SeongZakharovYukawa2024>|Seong applies the variational
  formulation to the partition function of the two-dimensional
  Zakharov--Yukawa system. It constructs the Gibbs measure in the
  weak-coupling regime and, together with prior non-construction results,
  identifies a regularity phase transition; random-operator estimates and
  Bourgain's argument then give invariant dynamics in a smaller range.|This
  example combines a complex Schrödinger field and a real wave field. The
  control method decides measure construction, while random-operator
  estimates control the coupled evolution.>

  <paperreview|Equilibrium limits for the intermediate long wave
  equation|<cite|LiOhZhengILW2025|ChapoutoLiOhILW2024>|Li, Oh, and Zheng use
  the Barashkov--Gubinelli variational approach to obtain cutoff-uniform
  integrability for singular Gibbs densities and to pass from intermediate
  long wave equilibria to Benjamin--Ono and KdV equilibria in the deep- and
  shallow-water limits. Chapouto, Li, and Oh extend the strategy to the full
  hierarchy of higher-order conservation laws, generalised Gibbs measures,
  and the corresponding invariant dynamics.|Here the method controls a family
  of measures whose Gaussian references themselves vary with the depth
  parameter. Integrability is only one part of the argument: complete
  integrability, conservation laws, and deterministic convergence of the
  flows supply the model-specific structure.>

  <subsection|Quasi-invariance and transported Gaussian measures>

  Invariance means that an evolution leaves a measure unchanged.
  Quasi-invariance asks only that transported null sets remain null: for an
  invertible deterministic flow <math|\<Phi\><rsub|t>>, one seeks equivalence
  of <math|<around|(|\<Phi\><rsub|t>|)><rsub|#>\<mu\>> and <math|\<mu\>>. For
  a stochastic flow, the natural conclusion may instead be the one-way
  absolute continuity of the time-<math|t> law with respect to the Gaussian
  reference. Neither statement says that the Gaussian measure is invariant.

  The recurring proof architecture starts with a finite-dimensional flow and
  its density

  <sf-wide-equation|<\equation*>
    f<rsup|N><rsub|t>=<frac|\<mathd\><around|(|\<Phi\><rsup|N><rsub|t>|)><rsub|#>\<mu\><rsub|N>|\<mathd\>\<mu\><rsub|N>>,<space|2em>
    log f<rsup|N><rsub|t>=<big|int><rsub|0><rsup|t>
    Q<rsub|N><around|(|\<Phi\><rsup|N><rsub|-s>u|)>\<mathd\>s.
  </equation*>>

  Here <math|Q<rsub|N>> is the logarithmic divergence of the vector field
  relative to the Gaussian law. The difficult step is to keep
  <math|f<rsup|N><rsub|t>> uniformly integrable as
  <math|N\<rightarrow\>\<infty\>>. A Boué--Dupuis estimate converts
  exponential moments of the time-integrated <math|Q<rsub|N>> into a supremum
  over Cameron--Martin shifts. Model-specific smoothing, modified energies,
  or normal forms must then absorb the shift. Uniform <math|L<rsup|p>> bounds
  give compactness of the densities; convergence of the truncated flows
  identifies the limit. For deterministic groups, the reverse flow usually
  supplies the converse absolute-continuity statement.

  <sf-callout|<with|font-series|bold|What the variational step does.> It
  proves exponential integrability for the logarithmic density or a
  renormalised weight. It does not construct the underlying flow, derive the
  density formula, or by itself globalise a local solution.>

  <paperreview|Negative-regularity fractional
  NLS|<cite|ForlanoTolomeoFNLS2025>|Forlano and Tolomeo derive an explicit
  density for truncated fractional NLS flows and use the Boué--Dupuis formula
  to obtain cutoff-uniform <math|L<rsup|p>> bounds from time-averaged energy
  estimates. They pass these bounds to the limiting random flow, proving
  quasi-invariance of the Gaussian measure and almost-sure global
  well-posedness on the negative-regularity support of the measure, in part
  below the deterministic threshold.|The density estimate becomes a
  probabilistic substitute for a conserved invariant measure. A
  DiPerna--Lions transport viewpoint, nonlinear smoothing, probabilistic
  local theory, and a Bourgain-type iteration are all essential to the
  globalisation argument.>

  <paperreview|A stochastic wave flow|<cite|ForlanoTolomeoStochasticWave2026>|Forlano
  and Tolomeo prove quasi-invariance of the Gaussian stationary law of the
  linear equation under the two-dimensional stochastic damped cubic wave flow
  for every smoothing exponent <math|s\<gtr\>0>. The Boué--Dupuis formula
  gives uniform integrability of a renormalised density, which is then
  combined with stochastic energy and transport estimates. |This extends the
  mechanism from deterministic Hamiltonian transport to a non-invertible
  stochastic setting. The conclusion is absolute continuity of the
  transported law, not invariance of the Gaussian reference measure.>
  <paperreview|Critical-dispersion BO--BBM|<cite|ForlanoBOBBM2026>|Forlano
  reaches the full deterministic well-posedness range <math|s\<gtr\>1/2> for
  periodic Benjamin--Ono--BBM. A Boué--Dupuis exponential estimate, developed
  in Coe and Tolomeo's sharp-threshold analysis of the cubic Hardy-space flow
  <cite|CoeTolomeoSzego2025>, is combined with a short-time iteration to
  control localised transported densities. |The result quantifies the
  borderline dispersion: the available <math|L<rsup|p>> exponent deteriorates
  towards <math|1> over long times. Quasi-invariance survives, but the loss
  quantifies the criticality of the model.> <paperreview|Quantitative
  quasi-invariance below the energy level|<cite|KnezevitchQuasiInvariance2026>|Knezevitch
  combines a simplified Boué--Dupuis bound with a Poincaré--Dulac normal-form
  reduction and a renormalised-energy cutoff. Uniform <math|L<rsup|q>>
  estimates for the transported densities give quantitative quasi-invariance
  of low-regularity Gaussian measures and almost-sure global solutions for
  one-dimensional generalised NLS.|This is a further transfer beyond
  Gibbs-measure construction: the controlled exponential estimate is applied
  to a Radon--Nikodym derivative generated by a nonlinear flow. Resonance
  analysis and local well-posedness remain indispensable.>

  <subsection|Free energy, metastability, and new geometric energies>

  <paperreview|Low-temperature phase segregation for
  <math|\<phi\><rsup|4><rsub|3>>|<cite|chandraPhaseTransitionsPhi2022>|Chandra,
  Gunaratnam, and Weber separate coarse and ultraviolet scales inside the
  stochastic-control problem. They prove contour bounds and a surface-order
  large-deviation estimate for the magnetisation, then deduce phase
  segregation and decay of the spectral gap for the Glauber dynamics in the
  large-volume limit.|The variational method preserves the low-temperature
  double-well structure while absorbing ultraviolet divergences. Reflection
  positivity, chessboard estimates, and geometric contour arguments provide
  the macroscopic phase information.>

  <paperreview|Nonlocal tensor field theories|<cite|ChandraFerdinandTensor2026>|Chandra
  and Ferdinand construct the super-renormalisable <math|T<rsup|4><rsub|3>>
  and <math|T<rsup|4><rsub|4>> tensor field theories in two independent ways,
  one of them a direct adaptation of the Barashkov--Gubinelli variational
  construction. The melonic divergence structure and smoothing effects of
  nonlocal tensor contractions simplify parts of the renormalisation.|This
  shows that the method provides an architecture for singular nonlocal fields
  rather than a device tied to scalar <math|\<Phi\><rsup|4>>. Random-operator
  and stranded-graph estimates replace the local product estimates of the
  original model.>

  <paperreview|Infinite-volume free energy and collapse of
  <math|\<Phi\><rsup|3><rsub|2>>|<cite|SeongSosoePhiThreeLargeDeviations2026>|Seong
  and Sosoe remove the ultraviolet cutoff in the free-energy variational
  problem by <math|\<Gamma\>>-convergence, then analyse its large-volume
  asymptotics. They prove a large-deviation principle and show that the
  focusing ensemble collapses to the zero field in the infinite-volume
  limit.|This is a direct large-deviation use of the method: stochastic
  control supplies ultraviolet stability and a variational free energy, while
  the thermodynamic analysis identifies the macroscopic rate function.>

  <paperreview|Transition-state theory for hyperbolic
  <math|\<phi\><rsup|4>>|<cite|BarashkovLaarneTransitionState2026>|Barashkov
  and Laarne compute the invariant-measure factor in the transition frequency
  between the two metastable states of the hyperbolic <math|\<phi\><rsup|4>>
  model in dimensions two and three using the variational approach. In two
  dimensions they also analyse the transmission coefficient and obtain an
  Eyring--Kramers law.|The application goes beyond existence of a Gibbs
  field: the control representation enters a quantitative metastable
  asymptotic. Dynamical recrossing still requires a separate analysis.>

  <paperreview|An Aviles--Giga Gibbs measure|<cite|DeuschelThierbachZwicknaglAvilesGiga2026>|Deuschel,
  Thierbach, and Zwicknagl adapt the method to a higher-order Gaussian
  reference measure whose interaction depends on the vector field
  <math|\<nabla\>\<phi\>>. A variational formula and
  <math|\<Gamma\>>-convergence yield an explicit characterisation of a
  renormalised Gibbs measure related to the Aviles--Giga functional.|This
  2026 preprint shows that the construction is not confined to standard
  scalar polynomial Euclidean fields: derivative interactions and vectorial
  renormalisation can also fit the control framework.>

  <section|Capabilities and limits>

  <sf-status-grid|<sf-status-card-rigorous|<sf-status-label|What the method
  directly controls><new-line>Laplace transforms and partition functions;
  uniform exponential integrability; tightness through controlled-energy
  bounds; absolute continuity after a suitable shift; exponential estimates
  for transported densities; weak control equations; and Laplace-principle
  asymptotics.><sf-status-card-programmatic|<sf-status-label|What still needs
  separate proof><new-line>Existence and convergence of the underlying flows;
  uniqueness of infinite-volume Gibbs states; locality and the Markov
  property; reflection positivity; decay of correlations; invariant nonlinear
  dynamics; sharp deterministic constants; and stability of weak FBSDEs under
  local perturbations.>>

  Three distinctions prevent common misunderstandings.

  <\enumerate>
    <item><with|font-series|bold|It is not mean-field variational inference.>
    The infimum is an exact identity over all adapted drifts, not an
    approximation within a parametrised family.

    <item><with|font-series|bold|The scale variable is not stochastic
    quantisation time.> It reveals Gaussian covariance. A Langevin or wave
    equation, when present, is an additional physical or auxiliary dynamics.

    <item><with|font-series|bold|A control representation is not yet a field
    axiom.> Euclidean invariance, Osterwalder--Schrader positivity, domain
    Markov properties, and sewing must be proved from the constructed law and
    its boundary behaviour.
  </enumerate>

  <section|Current mathematical directions>

  The recent literature suggests several precise next steps: stability and
  uniqueness for polynomial wFBSDEs in infinite volume; boundary and gluing
  theories beyond the cylinder; control representations compatible with phase
  coexistence; sharper large-deviation asymptotics beyond the leading action;
  time-uniform transported-density bounds at critical dispersion; and
  systematic links between optimal drifts, Polchinski flow, and stochastic
  quantisation dynamics.

  <sf-wide-closing|<with|font-series|bold|The main message.> The
  Barashkov--Gubinelli method turns the construction of a singular Gibbs
  field into a stochastic optimal-control problem indexed by resolution
  scale. Its lasting value is the common language it provides for
  renormalisation, changes of measure, transported densities, weak limits,
  large deviations, and scale-dependent couplings--while making explicit
  which genuinely field-theoretic properties still require new ideas.>

  <section*|Related pages>

  See the <notes-link|QFT and Euclidean-QFT overview|qft-euclidean-qft.tm>
  for Markov fields and reconstruction, the <notes-link|stochastic-
  quantisation foundations|stochastic-quantisation.tm> for SPDE methods, the
  <notes-link|annotated stochastic-quantisation
  literature|stochastic-quantisation-literature.tm>, and the
  <notes-link|Wilson--Ito page|wilson-ito.tm> for a complementary
  scale-martingale viewpoint.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|33>
    <bibitem*|1><bib-year-section|2026><label|bib-tolomeoPhaseTransitionInvariant2023>L.<nbsp>Tolomeo<localize|
    and >H.<nbsp>Weber. <newblock>Phase transition for invariant measures of
    the focusing Schrödinger equation. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 407:82, 2026.<newblock>
    <newblock><hlink|10.1007/s00220-026-05586-5|https://doi.org/10.1007/s00220-026-05586-5>

    <bibitem*|2><label|bib-SeongSosoePhiThreeLargeDeviations2026>K.<nbsp>Seong<localize|
    and >P.<nbsp>Sosoe. <newblock>Large deviations and free energy of Gibbs
    measure for the dynamical <math|\<Phi\><rsup|3>>-Model in infinite
    volume. <newblock><with|font-shape|italic|International Mathematics
    Research Notices>, 2026(5), 2026. <newblock>Article rnag027.<newblock>
    <newblock><hlink|10.1093/imrn/rnag027|https://doi.org/10.1093/imrn/rnag027>

    <bibitem*|3><label|bib-KnezevitchQuasiInvariance2026>A.<nbsp>Knezevitch.
    <newblock>Quantitative quasi-invariance of gaussian measures below the
    energy level for the 1d generalized nonlinear schrödinger equation and
    application to global well-posedness.
    <newblock><with|font-shape|italic|Proceedings of the Royal Society of
    Edinburgh Section A: Mathematics>, <localize|pages >1\U33,
    2026.<newblock> <newblock><hlink|10.1017/prm.2025.10085|https://doi.org/10.1017/prm.2025.10085>

    <bibitem*|4><label|bib-ForlanoTolomeoStochasticWave2026>J.<nbsp>Forlano<localize|
    and >L.<nbsp>Tolomeo. <newblock>Quasi-invariance of the gaussian measure
    for the two-dimensional stochastic cubic nonlinear wave equation.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, 14(2):830\U876, 2026.<newblock>
    <newblock><hlink|10.1007/s40072-025-00407-7|https://doi.org/10.1007/s40072-025-00407-7>

    <bibitem*|5><label|bib-ForlanoBOBBM2026>J.<nbsp>Forlano.
    <newblock>Improved quasi-invariance result for the periodic
    Benjamin--Ono--BBM equation. <newblock><with|font-shape|italic|Journal of
    Evolution Equations>, 26(3), 2026. <newblock>Article 93.<newblock>
    <newblock><hlink|10.1007/s00028-026-01237-3|https://doi.org/10.1007/s00028-026-01237-3>

    <bibitem*|6><label|bib-DeuschelThierbachZwicknaglAvilesGiga2026>J.-D.<nbsp>Deuschel,
    C.<nbsp>Thierbach<localize|, and >B.<nbsp>Zwicknagl. <newblock>A
    variational characterization of a Gibbs measure related to the
    Aviles--Giga functional. <newblock>2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2608.01860|https://doi.org/10.48550/arXiv.2608.01860>

    <bibitem*|7><label|bib-ChandraFerdinandTensor2026>A.<nbsp>Chandra<localize|
    and >L.<nbsp>Ferdinand. <newblock>A stochastic analysis approach to
    tensor field theories. <newblock><with|font-shape|italic|Annales de
    l'Institut Henri Poincaré, Probabilités et Statistiques>,
    62(3):1969\U2039, 2026.<newblock> <newblock><hlink|10.1214/25-AIHP1575|https://doi.org/10.1214/25-AIHP1575>

    <bibitem*|8><label|bib-BarashkovSeongSosoeGrandCanonical2026>N.<nbsp>Barashkov,
    K.<nbsp>Seong<localize|, and >P.<nbsp>Sosoe. <newblock>Phase transition
    in grand canonical <math|\<Phi\><rsup|3><rsub|2>> measure at critical
    chemical potential. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 407(7):147, 2026.<newblock>
    <newblock><hlink|10.1007/s00220-026-05676-4|https://doi.org/10.1007/s00220-026-05676-4>

    <bibitem*|9><label|bib-BarashkovLaarneTransitionState2026>N.<nbsp>Barashkov<localize|
    and >P.<nbsp>Laarne. <newblock>Transition state theory for the hyperbolic
    <math|\<phi\><rsup|4>> model. <newblock><with|font-shape|italic|Electronic
    Journal of Probability>, 31(14):1\U58, 2026.<newblock>
    <newblock><hlink|10.1214/26-EJP1474|https://doi.org/10.1214/26-EJP1474>

    <bibitem*|10><bib-year-section|2025><label|bib-RobertSeongTolomeoWang2025>T.<nbsp>Robert,
    K.<nbsp>Seong, L.<nbsp>Tolomeo<localize|, and >Y.<nbsp>Wang.
    <newblock>Focusing Gibbs measures with harmonic potential.
    <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincaré,
    Probabilités et Statistiques>, 61(1):571\U598, 2025.<newblock>
    <newblock><hlink|10.1214/23-AIHP1435|https://doi.org/10.1214/23-AIHP1435>

    <bibitem*|11><label|bib-OhOkamotoTolomeo2021>T.<nbsp>Oh,
    M.<nbsp>Okamoto<localize|, and >L.<nbsp>Tolomeo.
    <newblock><with|font-shape|italic|Stochastic Quantization of the
    <math|\<Phi\><rsup|3><rsub|3>>-Model>,
    <localize|volume><nbsp>16<localize| of ><with|font-shape|italic|Memoirs
    of the European Mathematical Society>. <newblock>EMS Press,
    2025.<newblock> <newblock><hlink|10.4171/MEMS/16|https://doi.org/10.4171/MEMS/16>

    <bibitem*|12><label|bib-LiOhZhengILW2025>G.<nbsp>Li,
    T.<nbsp>Oh<localize|, and >G.<nbsp>Zheng. <newblock>On the deep-water and
    shallow-water limits of the intermediate long wave equation from a
    statistical viewpoint. <newblock><with|font-shape|italic|Transactions of
    the London Mathematical Society>, 12(1), 2025. <newblock>Article
    e70005.<newblock> <newblock><hlink|10.1112/tlm3.70005|https://doi.org/10.1112/tlm3.70005>

    <bibitem*|13><label|bib-ForlanoTolomeoFNLS2025>J.<nbsp>Forlano<localize|
    and >L.<nbsp>Tolomeo. <newblock>Quasi-invariance of gaussian measures of
    negative regularity for fractional nonlinear Schrödinger equations.
    <newblock><with|font-shape|italic|Journal of the European Mathematical
    Society>, 2025. <newblock>Published online first.<newblock>
    <newblock><hlink|10.4171/JEMS/1643|https://doi.org/10.4171/JEMS/1643>

    <bibitem*|14><label|bib-CoeTolomeoSzego2025>J.<nbsp>Coe<localize| and
    >L.<nbsp>Tolomeo. <newblock>Sharp quasi-invariance threshold for the
    cubic Szeg® equation. <newblock>2025. <newblock>Accepted for publication
    in Analysis & PDE.<newblock> <newblock><hlink|10.48550/arXiv.2404.14950|https://doi.org/10.48550/arXiv.2404.14950>

    <bibitem*|15><label|bib-BarashkovGunaratnam2025>N.<nbsp>Barashkov<localize|
    and >T.<nbsp>S.<nbsp>Gunaratnam. <newblock>The Markov property for
    <math|\<varphi\><rsup|4><rsub|3>> on the cylinder.
    <newblock>2025.<newblock> <newblock><hlink|10.48550/arXiv.2506.21466|https://doi.org/10.48550/arXiv.2506.21466>

    <bibitem*|16><bib-year-section|2024><label|bib-SeongZakharovYukawa2024>K.<nbsp>Seong.
    <newblock>Invariant Gibbs dynamics for the two-dimensional
    Zakharov--Yukawa system. <newblock><with|font-shape|italic|Journal of
    Functional Analysis>, 286(4):110244, 2024.<newblock>
    <newblock><hlink|10.1016/j.jfa.2023.110244|https://doi.org/10.1016/j.jfa.2023.110244>

    <bibitem*|17><label|bib-RobertExponentialNLS2024>T.<nbsp>Robert.
    <newblock>Invariant Gibbs measure for a Schrödinger equation with
    exponential nonlinearity. <newblock><with|font-shape|italic|Journal of
    Functional Analysis>, 287(9):110592, 2024.<newblock>
    <newblock><hlink|10.1016/j.jfa.2024.110592|https://doi.org/10.1016/j.jfa.2024.110592>

    <bibitem*|18><label|bib-ohRemarkGibbsMeasures2024>T.<nbsp>Oh,
    K.<nbsp>Seong<localize|, and >L.<nbsp>Tolomeo. <newblock>A remark on
    Gibbs measures with log-correlated Gaussian fields.
    <newblock><with|font-shape|italic|Forum of Mathematics, Sigma>, 12, jan
    2024. <newblock>Paper No. e50.<newblock>
    <newblock><hlink|10.1017/fms.2024.28|https://doi.org/10.1017/fms.2024.28>

    <bibitem*|19><label|bib-OhOkamotoTolomeoHartree2024>T.<nbsp>Oh,
    M.<nbsp>Okamoto<localize|, and >L.<nbsp>Tolomeo.
    <newblock><with|font-shape|italic|Focusing
    <math|\<Phi\><rsup|4><rsub|3>>-Model with a Hartree-Type Nonlinearity>,
    <localize|volume> 304<localize| of ><with|font-shape|italic|Memoirs of
    the American Mathematical Society>. <newblock>American Mathematical
    Society, 2024.<newblock> <newblock><hlink|10.1090/memo/1529|https://doi.org/10.1090/memo/1529>

    <bibitem*|20><label|bib-GubinelliMeyer2024>M.<nbsp>Gubinelli<localize|
    and >S.-J.<nbsp>Meyer. <newblock>The FBSDE approach to sine\UGordon up to
    <math|6*\<pi\>>. <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.13648|https://doi.org/10.48550/arXiv.2401.13648>

    <bibitem*|21><label|bib-ChapoutoLiOhILW2024>A.<nbsp>Chapouto,
    G.<nbsp>Li<localize|, and >T.<nbsp>Oh. <newblock>Deep-water and
    shallow-water limits of statistical equilibria for the intermediate long
    wave equation. <newblock>2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2409.06905|https://doi.org/10.48550/arXiv.2409.06905>

    <bibitem*|22><bib-year-section|2023><label|bib-ForcellaPocovnicu2023>L.<nbsp>Forcella<localize|
    and >O.<nbsp>Pocovnicu. <newblock>Invariant Gibbs dynamics for
    two-dimensional fractional wave equations in negative Sobolev spaces.
    <newblock>2023.<newblock> <newblock><hlink|10.48550/arXiv.2306.07857|https://doi.org/10.48550/arXiv.2306.07857>

    <bibitem*|23><label|bib-barashkovMultiscaleCouplingMaximum2023>N.<nbsp>Barashkov,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >M.<nbsp>Hofstetter.
    <newblock>Multiscale coupling and the maximum of
    <math|P<around|(|\<varphi\>|)><rsub|2>> models on the torus.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 404(2):833\U882, 2023.<newblock>
    <newblock><hlink|10.1007/s00220-023-04850-2|https://doi.org/10.1007/s00220-023-04850-2>

    <bibitem*|24><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 4(4):761\U801, 2023.<newblock>
    <newblock><hlink|10.2140/pmp.2023.4.761|https://doi.org/10.2140/pmp.2023.4.761>

    <bibitem*|25><bib-year-section|2022><label|bib-ohOptimalIntegrabilityThreshold2022>T.<nbsp>Oh,
    P.<nbsp>Sosoe<localize|, and >L.<nbsp>Tolomeo. <newblock>Optimal
    integrability threshold for Gibbs measures associated with focusing NLS
    on the torus. <newblock><with|font-shape|italic|Inventiones
    mathematicae>, 227(3):1323\U1429, mar 2022.<newblock>
    <newblock><hlink|10.1007/s00222-021-01080-y|https://doi.org/10.1007/s00222-021-01080-y>

    <bibitem*|26><label|bib-LiangWangFocusingFractionalNLS2022>R.<nbsp>Liang<localize|
    and >Y.<nbsp>Wang. <newblock>Gibbs measure for the focusing fractional
    NLS on the torus. <newblock><with|font-shape|italic|SIAM Journal on
    Mathematical Analysis>, 54(6):6096\U6118, 2022.<newblock>
    <newblock><hlink|10.1137/21M1445946|https://doi.org/10.1137/21M1445946>

    <bibitem*|27><label|bib-chandraPhaseTransitionsPhi2022>A.<nbsp>Chandra,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >H.<nbsp>Weber. <newblock>Phase
    Transitions for <math|\<phi\><rsup|4><rsub|3>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 392(2):691\U782, jun 2022.<newblock>
    <newblock><hlink|10.1007/s00220-022-04353-6|https://doi.org/10.1007/s00220-022-04353-6>

    <bibitem*|28><label|bib-BringmannHartreeMeasures2022>B.<nbsp>Bringmann.
    <newblock>Invariant Gibbs measures for the three-dimensional wave
    equation with a Hartree nonlinearity I: measures.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, 10:1\U89, 2022.<newblock>
    <newblock><hlink|10.1007/s40072-021-00193-y|https://doi.org/10.1007/s40072-021-00193-y>

    <bibitem*|29><label|bib-barashkovVariationalApproachGibbs2021>N.<nbsp>Barashkov.
    <newblock><with|font-shape|italic|A Variational Approach to Gibbs
    Measures on Function Spaces>. <newblock><localize|PhD thesis>, Rheinische
    Friedrich-Wilhelms-Universität Bonn, 2022.<newblock>
    <newblock><slink|https://hdl.handle.net/20.500.11811/9684>

    <bibitem*|30><bib-year-section|2021><label|bib-ohInvariantGibbsDynamics2021>T.<nbsp>Oh,
    T.<nbsp>Robert, P.<nbsp>Sosoe<localize|, and >Y.<nbsp>Wang.
    <newblock>Invariant Gibbs dynamics for the dynamical sine-Gordon model.
    <newblock><with|font-shape|italic|Proceedings of the Royal Society of
    Edinburgh Section A: Mathematics>, 151(5):1450\U1466, oct 2021.<newblock>
    <newblock><hlink|10.1017/prm.2020.68|https://doi.org/10.1017/prm.2020.68>

    <bibitem*|31><label|bib-barashkov2021phi43>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>The <math|\<phi\><rsup|4><rsub|3>>
    measure via Girsanov's theorem. <newblock><with|font-shape|italic|Electronic
    Journal of Probability>, 26:1\U29, 2021.<newblock>
    <newblock><hlink|10.1214/21-EJP635|https://doi.org/10.1214/21-EJP635>

    <bibitem*|32><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|33><bib-year-section|1998><label|bib-BoueDupuis1998>M.<nbsp>Boué<localize|
    and >P.<nbsp>Dupuis. <newblock>A variational representation for certain
    functionals of Brownian motion. <newblock><with|font-shape|italic|The
    Annals of Probability>, 26(4):1641\U1659, 1998.<newblock>
    <newblock><hlink|10.1214/aop/1022855876|https://doi.org/10.1214/aop/1022855876>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-tolomeoPhaseTransitionInvariant2023|<tuple|1|?>>
    <associate|bib-SeongSosoePhiThreeLargeDeviations2026|<tuple|2|?>>
    <associate|bib-KnezevitchQuasiInvariance2026|<tuple|3|?>>
    <associate|bib-ForlanoTolomeoStochasticWave2026|<tuple|4|?>>
    <associate|bib-ForlanoBOBBM2026|<tuple|5|?>>
    <associate|bib-DeuschelThierbachZwicknaglAvilesGiga2026|<tuple|6|?>>
    <associate|bib-ChandraFerdinandTensor2026|<tuple|7|?>>
    <associate|bib-BarashkovSeongSosoeGrandCanonical2026|<tuple|8|?>>
    <associate|bib-BarashkovLaarneTransitionState2026|<tuple|9|?>>
    <associate|bib-RobertSeongTolomeoWang2025|<tuple|10|?>>
    <associate|bib-OhOkamotoTolomeo2021|<tuple|11|?>>
    <associate|bib-LiOhZhengILW2025|<tuple|12|?>>
    <associate|bib-ForlanoTolomeoFNLS2025|<tuple|13|?>>
    <associate|bib-CoeTolomeoSzego2025|<tuple|14|?>>
    <associate|bib-BarashkovGunaratnam2025|<tuple|15|?>>
    <associate|bib-SeongZakharovYukawa2024|<tuple|16|?>>
    <associate|bib-RobertExponentialNLS2024|<tuple|17|?>>
    <associate|bib-ohRemarkGibbsMeasures2024|<tuple|18|?>>
    <associate|bib-OhOkamotoTolomeoHartree2024|<tuple|19|?>>
    <associate|bib-GubinelliMeyer2024|<tuple|20|?>>
    <associate|bib-ChapoutoLiOhILW2024|<tuple|21|?>>
    <associate|bib-ForcellaPocovnicu2023|<tuple|22|?>>
    <associate|bib-barashkovMultiscaleCouplingMaximum2023|<tuple|23|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|24|?>>
    <associate|bib-ohOptimalIntegrabilityThreshold2022|<tuple|25|?>>
    <associate|bib-LiangWangFocusingFractionalNLS2022|<tuple|26|?>>
    <associate|bib-chandraPhaseTransitionsPhi2022|<tuple|27|?>>
    <associate|bib-BringmannHartreeMeasures2022|<tuple|28|?>>
    <associate|bib-barashkovVariationalApproachGibbs2021|<tuple|29|?>>
    <associate|bib-ohInvariantGibbsDynamics2021|<tuple|30|?>>
    <associate|bib-barashkov2021phi43|<tuple|31|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|32|?>>
    <associate|bib-BoueDupuis1998|<tuple|33|?>>
  </collection>
</references>