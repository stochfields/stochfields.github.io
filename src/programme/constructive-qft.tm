<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|stochfields|notes-meta>>

<\body>
  <notes-header>

  <sf-wide-banner|<sf-accessible-image|A regular lattice passes through
  layered scale transformations into a smooth continuum field, with a closed
  loop marking gauge-invariant observation.|<image|../../resources/stochfields-constructive-qft-hero.png|48em|||>>>

  <chapter*|Constructive quantum field theory>

  <sf-review-date>

  <notes-abstract|A historical and mathematical introduction to constructive
  QFT: how exact interacting models are built, what has been proved about
  them, which examples matter, and where the major open problems remain.>

  <sf-wide-lede|Constructive quantum field theory asks for more than a formal
  Lagrangian or a perturbation series. It seeks a cutoff-free mathematical
  model satisfying a precise set of quantum-field-theoretic axioms, and then
  asks whether that model has the expected particles, phases, scattering,
  symmetries, and classical or perturbative limits. The subject joins
  functional analysis, probability, statistical mechanics, operator algebras,
  and renormalisation.>

  <sf-contents|<hlink|What does it mean to construct a QFT?|#reading-1>;
  <hlink|A historical route|#reading-2>; <hlink|What the classical
  constructive programme achieved|#reading-3>; <hlink|A catalogue of
  instructive models|#reading-4>; <hlink|Constructed and solved
  models|#reading-5>; <hlink|Landmark papers|#reading-6>; <hlink|What remains
  open|#reading-7>; <hlink|Bibliography|#reading-8>>

  <section*|What does it mean to construct a QFT?>

  <label|reading-1>

  There is no single construction format. A relativistic theory may be
  presented by Wightman fields, a Haag--Kastler net of local observable
  algebras, or Euclidean Schwinger functions from which a Lorentzian theory
  is reconstructed. What makes the work constructive is that the objects
  exist nonperturbatively and that the relevant axioms are proved, rather
  than assumed order by order <cite|summers_perspective_2012|GlimmJaffe1987|Dedushenko2023>.

  <sf-message-grid|<sf-message-card|<sf-message-number|DEFINE><new-line>Choose
  the target notion of QFT: fields, local algebras, or Euclidean correlation
  functions with a reconstruction theorem.><sf-message-card|<sf-message-number|REGULARISE><new-line>Introduce
  ultraviolet and volume cutoffs so that the interaction is initially a
  genuine operator, measure, or finite-dimensional
  integral.><sf-message-card|<sf-message-number|CONTROL><new-line>Prove
  estimates uniform in the cutoffs, including stability, renormalisation, and
  decay or compactness.><sf-message-card|<sf-message-number|REMOVE><new-line>Take
  the limits and verify locality, covariance, positivity, and the spectral or
  reconstruction conditions.><sf-message-card|<sf-message-number|INTERPRET><new-line>Study
  the mass spectrum, scattering, phases, symmetries, and the relation with
  perturbation theory.>>

  For a bosonic Euclidean model the regularised starting point often has the
  schematic form

  <sf-wide-equation|<\equation*>
    \<mu\><rsub|\<Lambda\>,\<kappa\>><around|(|\<mathd\>\<phi\>|)>
    =Z<rsub|\<Lambda\>,\<kappa\>><rsup|-1>
    exp<around|(|-V<rsub|\<Lambda\>,\<kappa\>><around|(|\<phi\>|)>|)>
    \<mu\><rsub|C<rsub|\<kappa\>>><around|(|\<mathd\>\<phi\>|)>.
  </equation*>>

  Here <math|\<kappa\>> is an ultraviolet scale, <math|\<Lambda\>> is a
  finite region, and the interaction contains the counterterms required by
  the model. The central problem is not writing this expression but proving
  that its correlations converge as <math|\<kappa\>\<rightarrow\>\<infty\>>
  and <math|\<Lambda\>\<nearrow\>\<bbb-R\><rsup|d>>, and that the limit
  retains the properties needed for a quantum theory.

  <section|A historical route>

  <label|reading-2>

  <subsection|Axioms and the first cutoff-free interacting fields>

  The axiomatic programmes of the 1950s and 1960s clarified the goal. The
  Wightman framework described covariant operator-valued distributions on a
  Hilbert space; the algebraic approach organised observables by spacetime
  region. These formulations turned the vague demand that a QFT ``exist''
  into a list of mathematical properties.

  The first decisive interacting examples came from the Hamiltonian method.
  In 1968 Glimm and Jaffe constructed the local dynamics of the
  <math|\<lambda\>\<phi\><rsup|4><rsub|2>> model without spatial cutoffs;
  later papers completed its vacuum representation and covariance
  <cite|GlimmJaffe1968Phi42>. The work also made a conceptual point precise:
  after the cutoff is removed, the interacting theory generally lives in a
  representation inequivalent to the free Fock representation. The method was
  extended to general stable <math|P<around|(|\<phi\>|)><rsub|2>> and Yukawa
  models <cite|GlimmJaffe1987|Simon1974>.

  <subsection|The Euclidean turn>

  Euclidean methods reorganised the problem as one about random fields and
  statistical mechanics. Symanzik's Euclidean formulation, Nelson's Markov
  viewpoint, and the Osterwalder--Schrader reconstruction theorem supplied
  the bridge back to relativistic QFT <cite|symanzik|NelsonConstruction1973|OsterwalderSchrader1973|OsterwalderSchrader1975>.
  Reflection positivity is crucial: a positive Euclidean measure alone does
  not automatically produce a positive Hilbert space after reconstruction.

  Cluster expansions, correlation inequalities, and lattice approximations
  then gave infinite-volume limits for broad classes of
  <math|P<around|(|\<phi\>|)><rsub|2>> theories. Glimm, Jaffe, and Spencer
  proved the Wightman axioms and isolated particle masses at weak coupling;
  Guerra, Rosen, and Simon connected the Euclidean fields to classical
  statistical mechanics <cite|GlimmJaffeSpencer1974|guerraEuclideanQuantumField1975>.

  Three-dimensional <math|\<phi\><rsup|4><rsub|3>> required genuine
  ultraviolet renormalisation. Feldman and Osterwalder proved the Wightman
  axioms and a mass gap at weak coupling, while Magnen and Seneor established
  Borel summability of the Euclidean theory
  <cite|FeldmanOsterwalder1976|MagnenSeneor1977>. This was a central
  demonstration that counterterms, cutoff removal, and quantum reconstruction
  could all be controlled in a model more singular than Wick-ordered
  two-dimensional scalar theory.

  <subsection|Renormalisation groups, fermions, and the dimensional boundary>

  From the late 1970s onward, multiscale and renormalisation-group methods
  became constructive tools rather than formal bookkeeping. They organised
  integrations by momentum scale and controlled the flow of relevant and
  marginal couplings. The massive Gross--Neveu model in two dimensions was a
  landmark scaling-critical example: it is asymptotically free, satisfies the
  Osterwalder--Schrader axioms at weak renormalised coupling, and its
  Schwinger functions are recovered by Borel summation
  <cite|FeldmanMagnenRivasseauSeneor1986|Rivasseau_book>.

  Constructive work also revealed genuine obstructions. For scalar
  <math|\<phi\><rsup|4>> theory, dimensions above four lead to Gaussian
  continuum limits under the standard scaling regimes. In four dimensions the
  issue is marginal; a major modern theorem proves Gaussianity for the
  critical scaling limits of the four-dimensional Ising and
  <math|\<phi\><rsup|4>> models covered by its hypotheses
  <cite|AizenmanDuminilCopin2021>. Such triviality theorems are constructive
  achievements: they identify when a plausible limiting procedure cannot
  yield the hoped-for interacting theory.

  <subsection|Gauge fields: lattice foundations and the four-dimensional
  frontier>

  Gauge fields changed the constructive problem because the physically
  meaningful variables are constrained by a local symmetry. Wilson's 1974
  lattice formulation placed group-valued variables on edges and made gauge
  invariance exact at finite cutoff. Closed holonomies, especially Wilson
  loops, became the natural observables; the strong-coupling expansion gave
  an area-law mechanism for confinement <cite|Wilson1974Confinement>.

  Osterwalder and Seiler then put this picture on a rigorous Euclidean
  footing. They verified reflection positivity for lattice gauge and fermion
  systems, obtained a positive transfer matrix, and proved existence and
  analyticity of the infinite-volume theory at strong coupling together with
  a Wilson confinement bound <cite|OsterwalderSeiler1978LatticeGauge|Seiler1982GaugeTheories>.
  These results are nonperturbative and structurally decisive, but they hold
  at nonzero lattice spacing; taking a nontrivial continuum limit is another
  problem.

  Dimension two provides the clean continuum benchmark. Pure Yang--Mills has
  no propagating local gluon degrees of freedom, and its gauge-invariant
  content can be encoded by holonomies. Ashtekar, Lewandowski, Marolf,
  Mourao, and Thiemann derived the Euclidean Wilson-loop functional for
  <math|SU<around|(|N|)>> and <math|U<around|(|1|)>> on several surface
  topologies, related it to the Hamiltonian formulation, and formulated
  gauge-adapted Osterwalder--Schrader axioms satisfied by the model
  <cite|AshtekarEtAl1997YM2>.

  Four dimensions are qualitatively harder. Magnen, Rivasseau, and Seneor
  constructed the ultraviolet limit of pure <math|SU<around|(|2|)>>
  Yang--Mills in a regularised axial gauge while retaining a fixed infrared
  cutoff, and proved nonperturbative Slavnov identities
  <cite|MagnenRivasseauSeneor1993YM4>. This is a major partial construction:
  ultraviolet divergences are controlled, but the infrared cutoff prevents it
  from being a full theory on all length scales. Likewise, an area law or
  mass gap at fixed lattice spacing does not by itself prove that both
  survive a continuum limit.

  The frontier is therefore sharply stated: for every compact simple gauge
  group, construct a nontrivial quantum Yang--Mills theory on Euclidean
  four-space satisfying axioms at least as strong as the standard
  relativistic frameworks and prove a positive mass gap. Adding fermions
  brings further issues--including chiral symmetry and the passage from pure
  Yang--Mills to QCD--so a construction of the Standard Model lies still
  farther beyond the present rigorous theory
  <cite|Seiler1982GaugeTheories|summers_perspective_2012>.

  <subsection|Algebraic and integrable constructions>

  A different branch starts from localisation and scattering rather than a
  Lagrangian. In two dimensions, factorising scattering matrices make the
  inverse scattering problem tractable. Lechner constructed wedge-localised
  algebras and recovered nontrivial local Haag--Kastler nets for a broad
  class of factorising S-matrices, including examples related to the
  Sinh--Gordon model; the resulting theories have the prescribed scattering
  and are asymptotically complete <cite|Lechner2008>.

  Lorentzian algebraic methods have also returned to Lagrangian models.
  Bahns, Fredenhagen, and Rejzner constructed local von Neumann algebras for
  Sine--Gordon in its ultraviolet-finite regime and established the
  corresponding massive-Thirring relation at the level treated there
  <cite|BahnsFredenhagenRejzner2021>. This complements Euclidean and
  multiscale proofs of the massive Thirring model and of Coleman's
  correspondence in specified regimes <cite|BenfattoFalcoMastropietro2007|BenfattoFalcoMastropietro2009>.

  <subsection|New probabilistic constructions>

  Singular SPDEs, stochastic quantisation, scale-dependent stochastic
  control, and flow equations have renewed the constructive programme. They
  give pathwise or variational access to Euclidean measures and their
  observables <cite|Hairer2014|BarashkovGubinelli2020>. Duch's construction
  of the massive Euclidean Gross--Neveu model by a Polchinski flow is a
  recent example: it replaces the classical cluster-expansion machinery by a
  fixed point analysis of the effective potential
  <cite|duchConstructionGrossNeveuModel2024>.

  These newer methods construct important Euclidean objects, but the same
  logical distinctions remain. Existence of a measure, construction of a
  stationary dynamics, reflection positivity, infinite-volume control, and
  reconstruction of a relativistic QFT are separate achievements. The
  <notes-link|QFT/EQFT page|qft-euclidean-qft.tm>,
  <notes-link|stochastic-quantisation review|stochastic-quantisation.tm>, and
  <notes-link|variational-method review|variational-method.tm> develop these
  interfaces.

  <section|What the classical constructive programme achieved>

  <label|reading-3>

  <sf-status-grid|<sf-status-card-rigorous|<sf-status-label|Existence and
  reconstruction><\itemize>
    <item>Cutoff-free interacting scalar and fermionic models in two
    dimensions, and scalar models in three dimensions.

    <item>Verification of Wightman, Osterwalder--Schrader, or Haag--Kastler
    axioms in model-dependent regimes.

    <item>Mathematically controlled ultraviolet renormalisation,
    thermodynamic limits, and inequivalent interacting representations.
  </itemize>><sf-status-card-programmatic|<sf-status-label|Physics beyond
  existence><\itemize>
    <item>Mass gaps, isolated one-particle states, nontrivial scattering, and
    in some models asymptotic completeness.

    <item>Phase transitions, spontaneous symmetry breaking, soliton sectors,
    and bound-state information.

    <item>Asymptotic expansions and Borel summability linking exact models to
    perturbative calculations.

    <item>Triviality results that delimit which continuum interactions can
    survive a given scaling limit.
  </itemize>>>

  No single model exhibits every item. A construction theorem must always be
  read with its dimension, parameter range, volume, chosen observables, and
  target axioms in view.

  <section|A catalogue of instructive models>

  <label|reading-4>

  <sf-grid|<sf-card|<with|font-series|bold|<math|P<around|(|\<phi\>|)><rsub|2>>
  and <math|\<phi\><rsup|4><rsub|2>>><new-line>The foundational family.
  Stable polynomial interactions admit exact Euclidean and Lorentzian
  constructions; weak-coupling results include a mass gap, particles, and
  nontrivial scattering, while other parameter regimes exhibit phase
  transitions and soliton sectors.><sf-card|<with|font-series|bold|<math|\<phi\><rsup|4><rsub|3>>><new-line>The
  prototype requiring ultraviolet mass and vacuum-energy renormalisation.
  Existence, reconstruction, a weak-coupling mass gap, and Borel summability
  are among its classical achievements.><sf-card|<with|font-series|bold|Exponential
  and Sine--Gordon fields><new-line>Periodic and exponential interactions
  connect constructive QFT with Coulomb gases, bosonisation, and topological
  sectors. Results depend sharply on the coupling and on whether one asks for
  finite- or infinite-volume control.><sf-card|<with|font-series|bold|Yukawa
  models><new-line>Coupled boson--fermion fields test Grassmann integration,
  determinants, counterterms, and reflection positivity. Constructive results
  exist in two dimensions and, in more restricted regimes, in
  three.><sf-card|<with|font-series|bold|Gross--Neveu model><new-line>A
  two-dimensional quartic fermion model that is renormalisable and
  asymptotically free. It is a principal laboratory for rigorous fermionic
  renormalisation groups and modern flow-equation
  methods.><sf-card|<with|font-series|bold|Thirring
  models><new-line>Current--current interactions provide rigorous examples
  beyond superrenormalisable scalar theory and support precise forms of
  bosonisation and the Sine--Gordon/Thirring correspondence in stated
  regimes.><sf-card|<with|font-series|bold|Factorising S-matrix
  models><new-line>Two-dimensional algebraic constructions start from
  scattering data, build wedge algebras, and recover local observables. They
  show that a Lagrangian is not the only route to an exact interacting
  QFT.><sf-card|<with|font-series|bold|Gauge theories><new-line>Wilson's
  lattice formulation, reflection-positive strong-coupling constructions, and
  exact two-dimensional continuum Yang--Mills provide rigorous benchmarks. A
  four-dimensional construction has removed the ultraviolet cutoff only while
  retaining an infrared one; a cutoff-free non-abelian theory with a mass gap
  remains the central open problem <cite|Wilson1974Confinement|OsterwalderSeiler1978LatticeGauge|AshtekarEtAl1997YM2|MagnenRivasseauSeneor1993YM4>.><sf-card|<with|font-series|bold|<math|\<phi\><rsup|4><rsub|4>>
  and critical Ising><new-line>Here a negative conclusion is fundamental:
  rigorous marginal-triviality results show Gaussian critical scaling limits
  in the regimes covered by the theorem, sharply marking the four-dimensional
  boundary.>>

  <section|Constructed, solvable, and exactly computable models>

  <label|reading-5>

  The word "solved" is used in several inequivalent ways. A constructive
  theorem may prove that a model exists and satisfies the field-theoretic
  axioms without giving closed formulas for its correlation functions. An
  exact solution may determine a partition function, spectrum, or scattering
  matrix while leaving the construction of local observables incomplete.
  Integrability supplies infinitely many conservation laws and often a
  factorised <math|S>-matrix, but it is not by itself a proof of all the
  Wightman or Haag--Kastler axioms.

  <sf-message-grid|<sf-message-card|<sf-message-number|CONSTRUCTED><new-line>The
  cutoffs are removed and the limiting fields, correlations, or local
  algebras are shown to satisfy stated axioms.><sf-message-card|<sf-message-number|EXACT><new-line>Some
  decisive data--for example the free energy, selected correlations,
  spectrum, or <math|S>-matrix--are available in closed or explicitly
  computable form.><sf-message-card|<sf-message-number|INTEGRABLE><new-line>Conservation
  laws reduce multiparticle scattering to two-particle data. Locality and the
  existence of enough local observables still require
  proof.><sf-message-card|<sf-message-number|PARTIAL><new-line>A result may
  control only finite volume, a range of couplings, selected observables, the
  ultraviolet limit, or a fixed nonzero lattice spacing.>>

  <sf-callout|A model can be rigorously constructed without being exactly
  solvable, and an exact formula for important observables need not amount to
  a complete construction of the quantum field theory. The most informative
  examples state both the object that is controlled and the regime in which
  the statement holds.>

  <subsection|Polynomial scalar fields and the Ising benchmark>

  The <math|P<around|(|\<phi\>|)><rsub|2>> family is constructed in the
  strongest traditional sense: cutoff-free fields can be reconstructed, and
  weak-coupling results identify a mass gap, isolated particles, and
  scattering <cite|GlimmJaffe1968Phi42|GlimmJaffeSpencer1974>. This does not
  make a generic polynomial theory exactly solvable. Its full correlation
  functions and particle content are not known by a single closed formula.
  Similarly, <math|\<phi\><rsup|4><rsub|3>> is a rigorously existing,
  renormalised theory with a mass gap and Borel-summable perturbation series
  in the classical regime of control, but it is not an exactly solved model
  <cite|FeldmanOsterwalder1976|MagnenSeneor1977>.

  The planar Ising model illustrates another meaning of solution. Onsager
  computed the zero-field lattice free energy and located the phase
  transition exactly <cite|Onsager1944Ising>. Much later, Chelkak, Hongler,
  and Izyurov proved conformally covariant continuum limits for magnetisation
  and multipoint spin correlations in simply connected critical domains
  <cite|ChelkakHonglerIzyurov2015>. These are exceptionally explicit and
  rigorous results for distinguished observables; they should not be read as
  closed formulas for every off-critical, dynamical, or local-field question.

  <subsection|Sine--Gordon, Thirring, and bosonisation>

  The Sine--Gordon/Thirring pair is the clearest meeting point of exact and
  constructive methods. Coleman related the Sine--Gordon field to the
  charge-zero sector of the massive Thirring model and identified the soliton
  with its fundamental fermion; Mandelstam constructed soliton operators that
  obey the Thirring anticommutation relations and field equations
  <cite|Coleman1975SineGordonThirring|Mandelstam1975Soliton>. These papers
  supply the exact bosonisation dictionary and the special free-fermion
  point, but their statements must be separated from a global existence
  theorem for every coupling and volume.

  Rigorous constructions fill in parts of that dictionary. Frohlich proved a
  massive two-dimensional Sine--Gordon theory satisfying the Wightman axioms
  in a specified small-coupling regime <cite|Frohlich1975SineGordon>. Dimock
  and Hurd constructed the massless and massive Euclidean model in finite
  volume for <math|0\<less\>\<beta\>\<less\>8*\<pi\>>, with analyticity in
  the activity; their massive estimates are uniform in volume and include
  long-distance decay <cite|DimockHurd1993SineGordon>. Benfatto, Falco, and
  Mastropietro later constructed the massive Thirring model and proved
  Coleman's equivalence for the massless Sine--Gordon/massive Thirring
  correspondence in their stated regimes <cite|BenfattoFalcoMastropietro2007|BenfattoFalcoMastropietro2009>.
  Thus "the Sine--Gordon model is solved" is best expanded into several
  theorems with different fields, observables, and coupling ranges.

  <subsection|The Schwinger and Thirring--Schwinger models>

  Massless quantum electrodynamics in two dimensions is an exactly soluble
  gauge theory. Schwinger's solution exhibits gauge-invariant mass generation
  <cite|Schwinger1962GaugeMassII>. Lowenstein and Swieca gave operator
  solutions in several gauges and analysed the gauge-invariant observable
  algebra, showing in particular why physical electron excitations are absent
  <cite|LowensteinSwieca1971>. This is much more than a partition-function
  calculation: the physical content of the solution is identified.

  Adding a fermion mass changes the situation. The massive Schwinger model is
  not generically exactly soluble in the same elementary sense. Frohlich and
  Seiler rigorously related its charge-zero sector to a massive Sine--Gordon
  theory and, for sufficiently large electric charge, proved convergence of
  the expansion in the fermion mass, one-particle bound states, and a
  nontrivial scattering matrix <cite|FrohlichSeiler1976ThirringSchwinger>. It
  is therefore a strong constructive solution in a parameter regime, not a
  universal closed-form solution.

  <subsection|Gross--Neveu, nonlinear sigma models, and factorised
  scattering>

  The massive two-dimensional Gross--Neveu model has a rigorous weak-coupling
  construction and Borel-summable Schwinger functions
  <cite|FeldmanMagnenRivasseauSeneor1986>. Independently, integrability
  predicts detailed scattering data. Zamolodchikov and Zamolodchikov solved
  the factorisation, crossing, and unitarity equations for
  <math|O<around|(|N|)>> symmetry; their solutions include the exact soliton
  <math|S>-matrix for Sine--Gordon/massive Thirring and candidate exact
  scattering matrices for the <math|O<around|(|N|)>> nonlinear sigma and
  Gross--Neveu models <cite|ZamolodchikovZamolodchikov1979>. The constructive
  and bootstrap claims are complementary: one controls existence and axioms,
  the other gives far more explicit on-shell information.

  Operator-algebraic inverse scattering connects the two. For suitable
  analytic scalar factorising <math|S>-matrices, Lechner constructed local
  Haag--Kastler nets with the prescribed scattering and asymptotic
  completeness <cite|Lechner2008>. When bound-state poles occur, as in more
  realistic integrable examples, Cadamuro and Tanimoto constructed candidate
  wedge-local fields and proved weak commutation on a domain, while
  explicitly leaving self-adjointness and strong locality as further problems
  <cite|CadamuroTanimoto2015>. This is a useful boundary between an exact
  scattering ansatz and a completed local QFT.

  <subsection|Gauge models: a complete solution in two dimensions, a frontier
  in four>

  Pure two-dimensional Yang--Mills is the exemplary solved continuum gauge
  model. Its gauge-invariant content is encoded by holonomies, and the
  Wilson-loop functional, Hamiltonian theory, and reconstruction properties
  can be described exactly <cite|AshtekarEtAl1997YM2>. At fixed lattice
  spacing, strong-coupling expansions also give rigorous confinement bounds
  in any dimension <cite|Wilson1974Confinement|OsterwalderSeiler1978LatticeGauge>.
  Neither statement solves four-dimensional continuum Yang--Mills. The
  construction with an infrared cutoff removes the ultraviolet regulator but
  deliberately leaves the long-distance problem open
  <cite|MagnenRivasseauSeneor1993YM4>.

  <sf-wide-closing|The practical reading rule is simple: whenever a model is
  called solved, ask what is explicit--a measure, an algebra, selected
  correlators, a spectrum, or an <math|S>-matrix--and which cutoffs, volumes,
  and coupling restrictions remain. Constructive QFT is precisely the subject
  that makes those qualifications into theorems.>

  <section|A short annotated list of landmark papers>

  <label|reading-6>

  The following selection gives a route through the main ideas and results.
  It is deliberately selective: each entry marks a change in what could be
  constructed, reconstructed, or ruled out.

  <subsection|First interacting models and Euclidean reconstruction>

  <\description>
    <item*|Glimm and Jaffe (1968), <with|font-shape|italic|A
    <math|\<lambda\>*\<phi\><rsup|4>> quantum field theory without cutoffs.
    I> <cite|GlimmJaffe1968Phi42>.> The first decisive Hamiltonian
    construction of the two-dimensional quartic field without spatial or
    ultraviolet cutoffs. It also made clear why the interacting theory need
    not live in the free Fock representation.

    <item*|Glimm, Jaffe, and Spencer (1974), <with|font-shape|italic|The
    Wightman axioms and particle structure in the
    <math|P<around|(|\<phi\>|)><rsub|2>> quantum field model>
    <cite|GlimmJaffeSpencer1974>.> A mature constructive result proving the
    relativistic axioms and extracting isolated particle masses in a broad
    family of two-dimensional interacting theories.

    <item*|Nelson (1973), <with|font-shape|italic|Construction of quantum
    fields from Markoff fields> <cite|NelsonConstruction1973>.> The paper
    that placed the Euclidean Markov property at the centre of
    reconstruction, linking random fields, cutting and gluing, and
    relativistic quantum fields.

    <item*|Osterwalder and Schrader (1973, 1975),
    <with|font-shape|italic|Axioms for Euclidean Green's functions I--II>
    <cite|OsterwalderSchrader1973|OsterwalderSchrader1975>.> These papers
    isolate reflection positivity and the remaining Euclidean axioms that
    permit reconstruction of a positive-energy relativistic QFT.
  </description>

  <subsection|Renormalisation, three dimensions, and fermions>

  <\description>
    <item*|Feldman and Osterwalder (1976), <with|font-shape|italic|The
    Wightman axioms and the mass gap for weakly coupled
    <math|<around|(|\<phi\><rsup|4>|)><rsub|3>> quantum field theories>
    <cite|FeldmanOsterwalder1976>.> A landmark construction in three
    dimensions, where ultraviolet counterterms are unavoidable, proving both
    the axioms and a positive mass gap at weak coupling.

    <item*|Magnen and Seneor (1977), <with|font-shape|italic|Phase space cell
    expansion and Borel summability for the Euclidean
    <math|\<phi\><rsup|4><rsub|3>> theory> <cite|MagnenSeneor1977>.> A
    multiscale constructive analysis showing that the perturbation series is
    not merely formal but Borel-sums to the exact theory in its domain of
    control.

    <item*|Feldman, Magnen, Rivasseau, and Seneor (1986),
    <with|font-shape|italic|A renormalizable field theory: the massive
    Gross--Neveu model in two dimensions>
    <cite|FeldmanMagnenRivasseauSeneor1986>.> A central fermionic
    renormalisation-group construction of an asymptotically free model, with
    Osterwalder--Schrader axioms and Borel summability.
  </description>

  <subsection|Gauge fields>

  <\description>
    <item*|Wilson (1974), <with|font-shape|italic|Confinement of quarks>
    <cite|Wilson1974Confinement>.> Introduces Euclidean lattice gauge theory
    with exact gauge invariance at finite cutoff and identifies Wilson loops
    and the strong-coupling area law as the natural language of confinement.

    <item*|Osterwalder and Seiler (1978), <with|font-shape|italic|Gauge field
    theories on a lattice> <cite|OsterwalderSeiler1978LatticeGauge>.> Proves
    reflection positivity, constructs a positive transfer matrix, and
    establishes strong-coupling infinite-volume control and a confinement
    bound at fixed lattice spacing.

    <item*|Magnen, Rivasseau, and Seneor (1993),
    <with|font-shape|italic|Construction of <math|Y*M<rsub|4>> with an
    infrared cutoff> <cite|MagnenRivasseauSeneor1993YM4>.> Removes the
    ultraviolet cutoff for four-dimensional pure <math|SU<around|(|2|)>>
    Yang--Mills while retaining an infrared cutoff. It remains the key
    example of both real progress and the precise gap to a full
    four-dimensional construction.

    <item*|Ashtekar, Lewandowski, Marolf, Mourao, and Thiemann (1997),
    <with|font-shape|italic|<math|S*U<around|(|N|)>> quantum Yang--Mills
    theory in two dimensions: a complete solution>
    <cite|AshtekarEtAl1997YM2>.> A rigorous gauge-invariant continuum
    solution expressed through Wilson-loop functionals, together with its
    Hamiltonian interpretation and gauge-adapted reconstruction axioms.
  </description>

  <subsection|Exact solutions and model equivalences>

  <\description>
    <item*|Onsager (1944), <with|font-shape|italic|Crystal statistics. I. A
    two-dimensional model with an order-disorder transition>
    <cite|Onsager1944Ising>.> Computes the zero-field planar Ising free
    energy and transition exactly. It is the indispensable benchmark for what
    an exact solution can mean at the level of equilibrium statistical
    mechanics.

    <item*|Schwinger (1962) and Lowenstein--Swieca (1971), the
    two-dimensional QED solution <cite|Schwinger1962GaugeMassII|LowensteinSwieca1971>.>
    The first paper demonstrates gauge-invariant mass generation in an
    exactly soluble model; the second supplies detailed operator solutions
    and isolates the gauge-invariant physical algebra and spectrum.

    <item*|Coleman (1975) and Mandelstam (1975), the Sine--Gordon/Thirring
    correspondence <cite|Coleman1975SineGordonThirring|Mandelstam1975Soliton>.>
    Establish the bosonisation dictionary, identify Sine--Gordon solitons
    with Thirring fermions, and construct the corresponding soliton
    operators. These exact identities are the starting point for later
    rigorous constructions.

    <item*|Frohlich (1975), and Dimock--Hurd (1993), rigorous Sine--Gordon
    constructions <cite|Frohlich1975SineGordon|DimockHurd1993SineGordon>.>
    The former establishes Wightman existence in a massive small-coupling
    regime; the latter gives a renormalisation-group construction up to the
    <math|\<beta\>=8*\<pi\>> threshold in the paper's normalisation,
    including analyticity and volume-uniform massive estimates.

    <item*|Frohlich and Seiler (1976), <with|font-shape|italic|The massive
    Thirring--Schwinger model> <cite|FrohlichSeiler1976ThirringSchwinger>.>
    Proves the charge-zero equivalence with the corresponding Sine--Gordon
    description and obtains convergent perturbation theory, bound states, and
    nontrivial scattering in a specified large-charge regime.

    <item*|Zamolodchikov and Zamolodchikov (1979),
    <with|font-shape|italic|Factorized <math|S>-matrices in two dimensions>
    <cite|ZamolodchikovZamolodchikov1979>.> Solves the factorisation
    equations with <math|O<around|(|N|)>> symmetry and identifies exact
    scattering data for several integrable models, including
    Sine--Gordon/massive Thirring. It is also a reminder that exact on-shell
    data and local construction are distinct achievements.

    <item*|Chelkak, Hongler, and Izyurov (2015),
    <with|font-shape|italic|Conformal invariance of spin correlations in the
    planar Ising model> <cite|ChelkakHonglerIzyurov2015>.> Proves the
    conformally invariant scaling limits of magnetisation and multipoint spin
    correlations in arbitrary simply connected domains, turning exact lattice
    structure into rigorous continuum observables.
  </description>

  <subsection|Alternative constructions and modern directions>

  <\description>
    <item*|Lechner (2008), <with|font-shape|italic|Construction of quantum
    field theories with factorizing <math|S>-matrices> <cite|Lechner2008>.> A
    non-Lagrangian construction that starts from scattering data, builds
    wedge-local algebras, and recovers nontrivial local Haag--Kastler nets in
    two dimensions.

    <item*|Barashkov and Gubinelli (2020), <with|font-shape|italic|A
    variational method for <math|\<Phi\><rsup|4><rsub|3>>>
    <cite|BarashkovGubinelli2020>.> Recasts a singular Euclidean field as a
    scale-dependent stochastic-control problem, opening a flexible modern
    route to construction, comparison, and infinite-volume questions.

    <item*|Aizenman and Duminil-Copin (2021),
    <with|font-shape|italic|Marginal triviality of the scaling limits of
    critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models>
    <cite|AizenmanDuminilCopin2021>.> A definitive example of a constructive
    negative result: under the theorem's hypotheses the critical scaling
    limits are Gaussian, sharply constraining the four-dimensional scalar
    programme.

    <item*|Duch (2024), <with|font-shape|italic|Construction of Gross--Neveu
    model using Polchinski flow equation>
    <cite|duchConstructionGrossNeveuModel2024>.> A recent flow-equation
    construction showing how fixed-point estimates for an effective potential
    can replace parts of the classical cluster-expansion machinery.
  </description>

  <section|What remains open>

  <label|reading-7>

  The largest gap is four-dimensional gauge theory. A construction of pure
  Yang--Mills satisfying axioms at least as strong as the standard
  relativistic frameworks, together with a positive mass gap, is still open.
  Full nonperturbative constructions of QED, QCD, and the Standard Model are
  likewise unavailable <cite|summers_perspective_2012|Seiler1982GaugeTheories|Dedushenko2023>.

  There are also questions internal to models already known to exist:
  complete particle spectra, asymptotic completeness, universality between
  different regularisations, sharp phase diagrams, local operator products,
  and geometric or gauge-covariant formulations. Modern constructive work
  therefore has two complementary tasks: build new theories and extract more
  physics from the theories that have already been built.

  <sf-wide-closing|Constructive QFT is best viewed as a standard of proof. A
  formal action suggests a model; a construction controls the removal of its
  regulators, identifies the limiting observables, verifies the axioms, and
  determines which physical predictions survive. Its successes in two and
  three dimensions show that interacting relativistic QFT is mathematically
  possible. Its open four-dimensional problems show how much remains to be
  understood.>

  <section*|Bibliography>

  <label|reading-8>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|39>
    <bibitem*|1><bib-year-section|2024><label|bib-duchConstructionGrossNeveuModel2024>P.<nbsp>Duch.
    <newblock>Construction of Gross-Neveu model using Polchinski flow
    equation. <newblock>mar 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2403.18562|https://doi.org/10.48550/arXiv.2403.18562>

    <bibitem*|2><bib-year-section|2023><label|bib-Dedushenko2023>M.<nbsp>Dedushenko.
    <newblock>Snowmass white paper: the quest to define QFT.
    <newblock><with|font-shape|italic|International Journal of Modern Physics
    A>, 38(4\U5):2330002, 2023.<newblock>
    <newblock><hlink|10.1142/S0217751X23300028|https://doi.org/10.1142/S0217751X23300028>

    <bibitem*|3><bib-year-section|2021><label|bib-BahnsFredenhagenRejzner2021>D.<nbsp>Bahns,
    K.<nbsp>Fredenhagen<localize|, and >K.<nbsp>Rejzner. <newblock>Local nets
    of von Neumann algebras in the Sine--Gordon model.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 383:1\U33, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-03961-y|https://doi.org/10.1007/s00220-021-03961-y>

    <bibitem*|4><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|5><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|6><bib-year-section|2015><label|bib-ChelkakHonglerIzyurov2015>D.<nbsp>Chelkak,
    C.<nbsp>Hongler<localize|, and >K.<nbsp>Izyurov. <newblock>Conformal
    invariance of spin correlations in the planar Ising model.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    181(3):1087\U1138, 2015.<newblock> <newblock><hlink|10.4007/annals.2015.181.3.5|https://doi.org/10.4007/annals.2015.181.3.5>

    <bibitem*|7><label|bib-CadamuroTanimoto2015>D.<nbsp>Cadamuro<localize|
    and >Y.<nbsp>Tanimoto. <newblock>Wedge-local fields in integrable models
    with bound states. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 340(2):661\U697, 2015.<newblock>
    <newblock><hlink|10.1007/s00220-015-2448-z|https://doi.org/10.1007/s00220-015-2448-z>

    <bibitem*|8><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|9><bib-year-section|2012><label|bib-summers_perspective_2012>S.<nbsp>J.<nbsp>Summers.
    <newblock>A Perspective on Constructive Quantum Field Theory.
    <newblock><with|font-shape|italic|Fundamentals of physics, Encyclopedia
    of Life Support Systems (EOLSS)>, 2012.<newblock>
    <newblock><slink|http://arxiv.org/abs/1203.3991>

    <bibitem*|10><bib-year-section|2009><label|bib-BenfattoFalcoMastropietro2009>G.<nbsp>Benfatto,
    P.<nbsp>Falco<localize|, and >V.<nbsp>Mastropietro. <newblock>Massless
    Sine--Gordon and massive Thirring models: proof of Coleman's equivalence.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 285(2):713\U762, 2009.<newblock>
    <newblock><hlink|10.1007/s00220-008-0619-x|https://doi.org/10.1007/s00220-008-0619-x>

    <bibitem*|11><bib-year-section|2008><label|bib-Lechner2008>G.<nbsp>Lechner.
    <newblock>Construction of quantum field theories with factorizing
    <math|S>-Matrices. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 277(3):821\U860, 2008.<newblock>
    <newblock><hlink|10.1007/s00220-007-0381-5|https://doi.org/10.1007/s00220-007-0381-5>

    <bibitem*|12><bib-year-section|2007><label|bib-BenfattoFalcoMastropietro2007>G.<nbsp>Benfatto,
    P.<nbsp>Falco<localize|, and >V.<nbsp>Mastropietro. <newblock>Functional
    integral construction of the massive Thirring model: verification of
    axioms and massless limit. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 273(1):67\U118, 2007.<newblock>
    <newblock><hlink|10.1007/s00220-007-0254-y|https://doi.org/10.1007/s00220-007-0254-y>

    <bibitem*|13><bib-year-section|1997><label|bib-AshtekarEtAl1997YM2>A.<nbsp>Ashtekar,
    J.<nbsp>Lewandowski, D.<nbsp>Marolf, J.<nbsp>Mourão<localize|, and
    >T.<nbsp>Thiemann. <newblock><math|S*U<around|(|N|)>> quantum Yang--Mills
    theory in two dimensions: a complete solution.
    <newblock><with|font-shape|italic|Journal of Mathematical Physics>,
    38(11):5453\U5482, 1997.<newblock> <newblock><hlink|10.1063/1.532146|https://doi.org/10.1063/1.532146>

    <bibitem*|14><bib-year-section|1993><label|bib-MagnenRivasseauSeneor1993YM4>J.<nbsp>Magnen,
    V.<nbsp>Rivasseau<localize|, and >R.<nbsp>Sénéor. <newblock>Construction
    of <math|Y*M<rsub|4>> with an infrared cutoff.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 155(2):325\U383, 1993.<newblock>
    <newblock><hlink|10.1007/BF02097397|https://doi.org/10.1007/BF02097397>

    <bibitem*|15><label|bib-DimockHurd1993SineGordon>J.<nbsp>Dimock<localize|
    and >T.<nbsp>R.<nbsp>Hurd. <newblock>Construction of the two-dimensional
    Sine--Gordon model for <math|\<beta\>\<less\>8*\<pi\>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 156(3):547\U580, 1993.<newblock>
    <newblock><hlink|10.1007/BF02096863|https://doi.org/10.1007/BF02096863>

    <bibitem*|16><bib-year-section|1991><label|bib-Rivasseau_book>V.<nbsp>Rivasseau.
    <newblock><with|font-shape|italic|From perturbative to constructive
    renormalization>. <newblock>Princeton Series in Physics. Princeton
    University Press, 1991.<newblock> <newblock>

    <bibitem*|17><bib-year-section|1987><label|bib-GlimmJaffe1987>J.<nbsp>Glimm<localize|
    and >A.<nbsp>Jaffe. <newblock><with|font-shape|italic|Quantum Physics: A
    Functional Integral Point of View>. <newblock>Springer, 2<localize|
    edition>, 1987.<newblock> <newblock><hlink|10.1007/978-1-4612-4728-9|https://doi.org/10.1007/978-1-4612-4728-9>

    <bibitem*|18><bib-year-section|1986><label|bib-FeldmanMagnenRivasseauSeneor1986>J.<nbsp>S.<nbsp>Feldman,
    J.<nbsp>Magnen, V.<nbsp>Rivasseau<localize|, and >R.<nbsp>Sénéor.
    <newblock>A renormalizable field theory: the massive Gross--Neveu model
    in two dimensions. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 103(1):67\U103, 1986.<newblock>
    <newblock><hlink|10.1007/BF01464282|https://doi.org/10.1007/BF01464282>

    <bibitem*|19><bib-year-section|1982><label|bib-Seiler1982GaugeTheories>E.<nbsp>Seiler.
    <newblock><with|font-shape|italic|Gauge Theories as a Problem of
    Constructive Quantum Field Theory and Statistical Mechanics>,
    <localize|volume> 159<localize| of ><with|font-shape|italic|Lecture Notes
    in Physics>. <newblock>Springer, 1982.<newblock>
    <newblock><hlink|10.1007/3-540-11559-5|https://doi.org/10.1007/3-540-11559-5>

    <bibitem*|20><bib-year-section|1979><label|bib-ZamolodchikovZamolodchikov1979>A.<nbsp>B.<nbsp>Zamolodchikov<localize|
    and >A.<nbsp>B.<nbsp>Zamolodchikov. <newblock>Factorized
    <math|S>-Matrices in two dimensions as the exact solutions of certain
    relativistic quantum field theory models.
    <newblock><with|font-shape|italic|Annals of Physics>, 120(2):253\U291,
    1979.<newblock> <newblock><hlink|10.1016/0003-4916(79)90391-9|https://doi.org/10.1016/0003-4916(79)90391-9>

    <bibitem*|21><bib-year-section|1978><label|bib-OsterwalderSeiler1978LatticeGauge>K.<nbsp>Osterwalder<localize|
    and >E.<nbsp>Seiler. <newblock>Gauge field theories on a lattice.
    <newblock><with|font-shape|italic|Annals of Physics>, 110(2):440\U471,
    1978.<newblock> <newblock><hlink|10.1016/0003-4916(78)90039-8|https://doi.org/10.1016/0003-4916(78)90039-8>

    <bibitem*|22><bib-year-section|1977><label|bib-MagnenSeneor1977>J.<nbsp>Magnen<localize|
    and >R.<nbsp>Sénéor. <newblock>Phase space cell expansion and Borel
    summability for the Euclidean <math|\<phi\><rsup|4><rsub|3>> theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 56(3):237\U276, 1977.<newblock>
    <newblock><hlink|10.1007/BF01614211|https://doi.org/10.1007/BF01614211>

    <bibitem*|23><bib-year-section|1976><label|bib-FrohlichSeiler1976ThirringSchwinger>J.<nbsp>Fröhlich<localize|
    and >E.<nbsp>Seiler. <newblock>The massive Thirring--Schwinger model
    (QED2): convergence of perturbation theory and particle structure.
    <newblock><with|font-shape|italic|Helvetica Physica Acta>,
    49(6):889\U924, 1976.<newblock> <newblock><slink|https://www.e-periodica.ch/cntmng?pid=hpa-001%3A1976%3A49%3A%3A1011>

    <bibitem*|24><label|bib-FeldmanOsterwalder1976>J.<nbsp>S.<nbsp>Feldman<localize|
    and >K.<nbsp>Osterwalder. <newblock>The Wightman axioms and the mass gap
    for weakly coupled <math|<around|(|\<phi\><rsup|4>|)><rsub|3>> quantum
    field theories. <newblock><with|font-shape|italic|Annals of Physics>,
    97(1):80\U135, 1976.<newblock> <newblock><hlink|10.1016/0003-4916(76)90223-2|https://doi.org/10.1016/0003-4916(76)90223-2>

    <bibitem*|25><bib-year-section|1975><label|bib-OsterwalderSchrader1975>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions
    II. <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 42(3):281\U305, 1975.<newblock>
    <newblock><hlink|10.1007/BF01608978|https://doi.org/10.1007/BF01608978>

    <bibitem*|26><label|bib-Mandelstam1975Soliton>S.<nbsp>Mandelstam.
    <newblock>Soliton operators for the quantized Sine--Gordon equation.
    <newblock><with|font-shape|italic|Physical Review D>, 11(10):3026\U3030,
    1975.<newblock> <newblock><hlink|10.1103/PhysRevD.11.3026|https://doi.org/10.1103/PhysRevD.11.3026>

    <bibitem*|27><label|bib-guerraEuclideanQuantumField1975>F.<nbsp>Guerra,
    L.<nbsp>Rosen<localize|, and >B.<nbsp>Simon. <newblock>The
    <math|P<around|(|\<varphi\>|)><rsub|2>> Euclidean Quantum Field Theory as
    Classical Statistical Mechanics. <newblock><with|font-shape|italic|Annals
    of Mathematics>, 101(1):111\U189, 1975.<newblock>
    <newblock><hlink|10.2307/1970988|https://doi.org/10.2307/1970988>

    <bibitem*|28><label|bib-Frohlich1975SineGordon>J.<nbsp>Fröhlich.
    <newblock>Quantized Sine--Gordon equation with a nonvanishing mass term
    in two space-time dimensions. <newblock><with|font-shape|italic|Physical
    Review Letters>, 34(13):833\U836, 1975.<newblock>
    <newblock><hlink|10.1103/PhysRevLett.34.833|https://doi.org/10.1103/PhysRevLett.34.833>

    <bibitem*|29><label|bib-Coleman1975SineGordonThirring>S.<nbsp>Coleman.
    <newblock>Quantum Sine--Gordon equation as the massive Thirring model.
    <newblock><with|font-shape|italic|Physical Review D>, 11(8):2088\U2097,
    1975.<newblock> <newblock><hlink|10.1103/PhysRevD.11.2088|https://doi.org/10.1103/PhysRevD.11.2088>

    <bibitem*|30><bib-year-section|1974><label|bib-Wilson1974Confinement>K.<nbsp>G.<nbsp>Wilson.
    <newblock>Confinement of quarks. <newblock><with|font-shape|italic|Physical
    Review D>, 10(8):2445\U2459, 1974.<newblock>
    <newblock><hlink|10.1103/PhysRevD.10.2445|https://doi.org/10.1103/PhysRevD.10.2445>

    <bibitem*|31><label|bib-Simon1974>B.<nbsp>Simon.
    <newblock><with|font-shape|italic|The
    <math|P<around|(|\<phi\>|)><rsub|2>> Euclidean (Quantum) Field Theory>.
    <newblock>Princeton University Press, 1974.<newblock>
    <newblock><slink|https://www.jstor.org/stable/j.ctt13x16st>

    <bibitem*|32><label|bib-GlimmJaffeSpencer1974>J.<nbsp>Glimm,
    A.<nbsp>Jaffe<localize|, and >T.<nbsp>Spencer. <newblock>The Wightman
    axioms and particle structure in the <math|P<around|(|\<phi\>|)><rsub|2>>
    quantum field model. <newblock><with|font-shape|italic|Annals of
    Mathematics>, 100(3):585\U632, 1974.<newblock>
    <newblock><hlink|10.2307/1970959|https://doi.org/10.2307/1970959>

    <bibitem*|33><bib-year-section|1973><label|bib-OsterwalderSchrader1973>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 31:83\U112, 1973.<newblock>
    <newblock><hlink|10.1007/BF01645738|https://doi.org/10.1007/BF01645738>

    <bibitem*|34><label|bib-NelsonConstruction1973>E.<nbsp>Nelson.
    <newblock>Construction of quantum fields from Markoff fields.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    12(1):97\U112, 1973.<newblock> <newblock><hlink|10.1016/0022-1236(73)90091-8|https://doi.org/10.1016/0022-1236(73)90091-8>

    <bibitem*|35><bib-year-section|1971><label|bib-LowensteinSwieca1971>J.<nbsp>H.<nbsp>Lowenstein<localize|
    and >J.<nbsp>A.<nbsp>Swieca. <newblock>Quantum electrodynamics in two
    dimensions. <newblock><with|font-shape|italic|Annals of Physics>,
    68(1):172\U195, 1971.<newblock> <newblock><hlink|10.1016/0003-4916(71)90246-6|https://doi.org/10.1016/0003-4916(71)90246-6>

    <bibitem*|36><bib-year-section|1969><label|bib-symanzik>K.<nbsp>Symanzik.
    <newblock>Euclidean quantum field theory. <newblock><localize|In
    >R.<nbsp>Jost<localize|, editor>, <with|font-shape|italic|Local quantum
    field theory (Varenna lectures)>, <localize|pages >152\U226. Academic
    Press, New York, 1969. <newblock><hlink||Https://doi.org/10.1007/978-94-009-0491-0>10.1007/978-94-009-0491-0.<newblock>
    <newblock>

    <bibitem*|37><bib-year-section|1968><label|bib-GlimmJaffe1968Phi42>J.<nbsp>Glimm<localize|
    and >A.<nbsp>Jaffe. <newblock>A <math|\<lambda\>*\<phi\><rsup|4>> quantum
    field theory without cutoffs. I. <newblock><with|font-shape|italic|Physical
    Review>, 176(5):1945\U1951, 1968.<newblock>
    <newblock><hlink|10.1103/PhysRev.176.1945|https://doi.org/10.1103/PhysRev.176.1945>

    <bibitem*|38><bib-year-section|1962><label|bib-Schwinger1962GaugeMassII>J.<nbsp>Schwinger.
    <newblock>Gauge invariance and mass. II.
    <newblock><with|font-shape|italic|Physical Review>, 128(5):2425\U2429,
    1962.<newblock> <newblock><hlink|10.1103/PhysRev.128.2425|https://doi.org/10.1103/PhysRev.128.2425>

    <bibitem*|39><bib-year-section|1944><label|bib-Onsager1944Ising>L.<nbsp>Onsager.
    <newblock>Crystal statistics. I. a two-dimensional model with an
    order-disorder transition. <newblock><with|font-shape|italic|Physical
    Review>, 65(3\U4):117\U149, 1944.<newblock>
    <newblock><hlink|10.1103/PhysRev.65.117|https://doi.org/10.1103/PhysRev.65.117>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Constructive quantum field theory -- StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-duchConstructionGrossNeveuModel2024|<tuple|1|?>>
    <associate|bib-Dedushenko2023|<tuple|2|?>>
    <associate|bib-BahnsFredenhagenRejzner2021|<tuple|3|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|4|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|5|?>>
    <associate|bib-ChelkakHonglerIzyurov2015|<tuple|6|?>>
    <associate|bib-CadamuroTanimoto2015|<tuple|7|?>>
    <associate|bib-Hairer2014|<tuple|8|?>>
    <associate|bib-summers_perspective_2012|<tuple|9|?>>
    <associate|bib-BenfattoFalcoMastropietro2009|<tuple|10|?>>
    <associate|bib-Lechner2008|<tuple|11|?>>
    <associate|bib-BenfattoFalcoMastropietro2007|<tuple|12|?>>
    <associate|bib-AshtekarEtAl1997YM2|<tuple|13|?>>
    <associate|bib-MagnenRivasseauSeneor1993YM4|<tuple|14|?>>
    <associate|bib-DimockHurd1993SineGordon|<tuple|15|?>>
    <associate|bib-Rivasseau_book|<tuple|16|?>>
    <associate|bib-GlimmJaffe1987|<tuple|17|?>>
    <associate|bib-FeldmanMagnenRivasseauSeneor1986|<tuple|18|?>>
    <associate|bib-Seiler1982GaugeTheories|<tuple|19|?>>
    <associate|bib-ZamolodchikovZamolodchikov1979|<tuple|20|?>>
    <associate|bib-OsterwalderSeiler1978LatticeGauge|<tuple|21|?>>
    <associate|bib-MagnenSeneor1977|<tuple|22|?>>
    <associate|bib-FrohlichSeiler1976ThirringSchwinger|<tuple|23|?>>
    <associate|bib-FeldmanOsterwalder1976|<tuple|24|?>>
    <associate|bib-OsterwalderSchrader1975|<tuple|25|?>>
    <associate|bib-Mandelstam1975Soliton|<tuple|26|?>>
    <associate|bib-guerraEuclideanQuantumField1975|<tuple|27|?>>
    <associate|bib-Frohlich1975SineGordon|<tuple|28|?>>
    <associate|bib-Coleman1975SineGordonThirring|<tuple|29|?>>
    <associate|bib-Wilson1974Confinement|<tuple|30|?>>
    <associate|bib-Simon1974|<tuple|31|?>>
    <associate|bib-GlimmJaffeSpencer1974|<tuple|32|?>>
    <associate|bib-OsterwalderSchrader1973|<tuple|33|?>>
    <associate|bib-NelsonConstruction1973|<tuple|34|?>>
    <associate|bib-LowensteinSwieca1971|<tuple|35|?>>
    <associate|bib-symanzik|<tuple|36|?>>
    <associate|bib-GlimmJaffe1968Phi42|<tuple|37|?>>
    <associate|bib-Schwinger1962GaugeMassII|<tuple|38|?>>
    <associate|bib-Onsager1944Ising|<tuple|39|?>>
  </collection>
</references>