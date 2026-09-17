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
  QFT: how interacting models are defined nonperturbatively, what has been
  proved about them, which examples matter, and where the major open problems
  remain.>

  <sf-wide-lede|Constructive quantum field theory asks for more than a formal
  Lagrangian or a perturbation series. It seeks a cutoff-free mathematical
  model satisfying a precise set of quantum-field-theoretic axioms, and then
  asks whether that model has the expected particles, phases, scattering,
  symmetries, and classical or perturbative limits. The subject joins
  functional analysis, probability, statistical mechanics, operator algebras,
  and renormalisation.>

  <sf-contents|<hlink|What does it mean to construct a QFT?|#reading-1>;
  <hlink|Renormalisation and proof methods|#construction-example>; <hlink|A
  historical route|#reading-2>; <hlink|Balaban and Dimock|#balaban-dimock>;
  <hlink|What the classical constructive programme achieved|#reading-3>;
  <hlink|A catalogue of instructive models|#reading-4>; <hlink|Constructed
  and solved models|#reading-5>; <hlink|Landmark papers|#reading-6>;
  <hlink|What remains open|#reading-7>; <hlink|Bibliography|#reading-8>>

  <section*|What does it mean to construct a QFT?>

  <label|reading-1>

  There is no single construction format. A relativistic theory may be
  presented by Wightman fields, a Haag--Kastler net of local observable
  algebras, or Euclidean Schwinger functions from which a Lorentzian theory
  is reconstructed. What makes the work constructive is that the objects
  exist nonperturbatively and that the relevant axioms are proved, rather
  than assumed order by order <cite|summers_perspective_2012|GlimmJaffe1987|Dedushenko2023>.

  This review centres on interacting continuum models, mainly on flat
  spacetime, with a short extension to conformal fields on surfaces. It does
  not attempt a classification of all QFTs: gauge, curved-spacetime,
  topological, and extended theories raise additional questions about what
  the mathematical objects should be. Those broader issues are discussed on
  the <notes-link|QFT/EQFT page|qft-euclidean-qft.tm>.

  Throughout, the subscript <math|d> counts Euclidean dimensions, or total
  spacetime dimensions after reconstruction. Thus
  <math|P<around|(|\<phi\>|)><rsub|2>> is a theory with one space and one
  time dimension, whereas <math|\<phi\><rsup|4><rsub|3>> has two space
  dimensions. <math|P> denotes a polynomial interaction; "stable" means that
  its highest-degree term has even degree and positive coefficient.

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

  Removing the ultraviolet cutoff resolves arbitrarily short distances;
  taking infinite volume resolves arbitrarily large ones. A finite-volume
  continuum measure solves only the first problem. One must also show that
  the limit is genuinely interacting: a nonzero connected four-point
  function, for example, rules out a Gaussian field. Fermionic and
  gauge-theoretic constructions require different starting objects; they
  cannot in general be reduced to a positive scalar probability density.

  <subsection*|A scalar example: why renormalisation is necessary>

  <label|construction-example>

  The free Euclidean scalar field with covariance
  <math|C=<around|(|-\<Delta\>+m<rsup|2>|)><rsup|-1>>, with <math|m\<gtr\>0>,
  is already a random distribution in dimensions two and three. Consequently,
  <math|\<phi\><around|(|x|)><rsup|4>> is not an ordinary pointwise function.
  If <math|\<phi\><rsub|\<kappa\>>> is a smoothed field and
  <math|c<rsub|\<kappa\>>=\<bbb-E\><around|[|\<phi\><rsub|\<kappa\>><around|(|x|)><rsup|2>|]>>,
  the Wick-ordered quartic is

  <sf-wide-equation|<\equation*>
    :\<phi\><rsub|\<kappa\>><rsup|4>: =\<phi\><rsub|\<kappa\>><rsup|4>
    -6*c<rsub|\<kappa\>>*\<phi\><rsub|\<kappa\>><rsup|2>
    +3*c<rsub|\<kappa\>><rsup|2>.
  </equation*>>

  These subtractions remove divergent Gaussian self-contractions. In two
  dimensions, Wick ordering suffices to define the local polynomial
  interaction; proving exponential integrability and controlling infinite
  volume are additional steps. In three dimensions, quartic theory needs a
  further divergent quadratic counterterm beyond Wick ordering. The
  field-independent vacuum-energy counterterm affects the partition function
  but cancels in normalised expectations. Renormalisation thus means choosing
  cutoff-dependent parameters so that observable quantities have a limit, not
  merely discarding an infinite constant <cite|Simon1974|FeldmanOsterwalder1976|GlimmJaffe1987>.

  <subsection*|What the main proof methods control>

  <\description>
    <item*|Cluster expansions.> Organise correlations into contributions from
    connected groups of regions. Convergence can control the infinite-volume
    limit and decay of connected correlations. After reconstruction, suitable
    exponential decay estimates yield a mass gap: a strictly positive
    separation between the vacuum energy and the rest of the energy spectrum
    <cite|GlimmJaffeSpencer1974|MagnenSeneor1976Yukawa>.

    <item*|Renormalisation groups.> Integrate fluctuations scale by scale,
    keeping track of the terms that grow or persist and bounding the
    remainder. This controls the cumulative effect of infinitely many
    ultraviolet scales, especially in renormalisable fermionic models
    <cite|FeldmanMagnenRivasseauSeneor1986|Rivasseau_book>.

    <item*|Correlation inequalities and contour estimates.> Compare
    correlations or bound the cost of an interface between phases. They
    establish long-range order and phase coexistence, including regimes
    inaccessible to an expansion around a single vacuum
    <cite|GlimmJaffeSpencer1975Phases|FrohlichSimonSpencer1976Infrared>.

    <item*|Stochastic methods.> Construct fields through a stationary
    dynamics, a variational problem over drifts, or renormalised exponentials
    of a Gaussian field. Each gives a different way to estimate singular
    interactions; reconstruction and large-distance properties still need
    their own proofs <cite|GubinelliHofmanova2021|BarashkovGubinelli2020|DavidKupiainenRhodesVargas2016>.
  </description>

  Clustering means that correlations factorise when groups of observables are
  taken infinitely far apart. Unlike a mass gap, this condition does not
  specify an exponential rate of decay.

  Two stronger conclusions recur below. <with|font-shape|italic|Asymptotic
  completeness> means that scattering states of the specified particle
  species exhaust the physical Hilbert space. <with|font-shape|italic|Borel
  summability> relates a possibly divergent perturbation series to the
  constructed answer: after dividing its coefficients by factorials,
  analytically continuing the resulting series, and taking a Laplace
  transform, one recovers the observable in the theorem's domain. Neither
  follows from existence alone <cite|Lechner2008|MagnenSeneor1977>.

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
  <cite|GlimmJaffe1968Phi42|GlimmJaffe1987>. The work also made a conceptual
  point precise: after the cutoff is removed, the interacting theory
  generally lives in a representation inequivalent to the free Fock
  representation. The method was extended to general stable
  <math|P<around|(|\<phi\>|)><rsub|2>> and Yukawa models
  <cite|GlimmJaffe1987|Simon1974>.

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
  axioms and a mass gap at weak coupling, while Magnen and
  S\<#00E9\>n\<#00E9\>or established Borel summability of the Euclidean
  theory <cite|FeldmanOsterwalder1976|MagnenSeneor1977>. This was a central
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
  Mour\<#00E3\>o, and Thiemann derived the Euclidean Wilson-loop functional
  for <math|SU<around|(|N|)>> and <math|U<around|(|1|)>> on several surface
  topologies, related it to the Hamiltonian formulation, and formulated
  gauge-adapted Osterwalder--Schrader axioms satisfied by the model
  <cite|AshtekarEtAl1997YM2>.

  Four dimensions are qualitatively harder. Balaban's renormalisation-group
  programme established ultraviolet stability for pure gauge theories by
  controlling both small- and large-field regions
  <cite|Balaban1987RGSmallFields|Balaban1989LargeFieldsII>. The
  <hlink|dedicated section below|#balaban-dimock> explains this achievement
  and Dimock's subsequent exposition and developments.

  Magnen, Rivasseau, and S\<#00E9\>n\<#00E9\>or constructed the ultraviolet
  limit of pure <math|SU<around|(|2|)>> Yang--Mills in the trivial
  topological sector, using a regularised axial gauge and retaining a fixed
  infrared cutoff. They also proved nonperturbative Slavnov identities
  <cite|MagnenRivasseauSeneor1993YM4>. This is a major partial construction,
  not a full theory on all length scales or a treatment of all topological
  sectors. Likewise, an area law or mass gap at fixed lattice spacing does
  not by itself prove that both survive a continuum limit.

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
  Sine--Gordon in its ultraviolet-finite regime and gave a rigorous local
  algebraic form of the massive-Thirring relation. Their construction does
  not include a vacuum representation of the interacting model: building
  local algebras and constructing a physical vacuum are distinct problems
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

  A concrete example is Gubinelli and Hofmanov\<#00E1\>'s PDE construction of
  <math|\<Phi\><rsup|4><rsub|3>>. Uniform estimates for stationary lattice
  approximations give subsequential continuum, infinite-volume limits at
  arbitrary positive coupling. The limits are non-Gaussian, translation
  invariant, and reflection positive; rotation invariance and clustering are
  not established by that paper <cite|GubinelliHofmanova2021>. This specifies
  both the strength of the construction and the additional work needed for
  full relativistic reconstruction in a pure vacuum phase.

  These newer methods construct important Euclidean objects, but the same
  logical distinctions remain. Existence of a measure, construction of a
  stationary dynamics, reflection positivity, infinite-volume control, and
  reconstruction of a relativistic QFT are separate achievements. The
  <notes-link|QFT/EQFT page|qft-euclidean-qft.tm>,
  <notes-link|stochastic-quantisation review|stochastic-quantisation.tm>, and
  <notes-link|variational-method review|variational-method.tm> develop these
  interfaces.

  <section|Balaban's renormalisation programme and Dimock's account>

  <label|balaban-dimock>

  Balaban's work made the renormalisation group into a nonperturbative method
  for controlling lattice gauge fields as the lattice spacing tends to zero.
  Its central achievement is ultraviolet stability in three and four
  dimensions, not a completed construction of four-dimensional Yang--Mills
  with a mass gap <cite|Balaban1985UVStability3D|Balaban1989LargeFieldsII>.
  Dimock's later papers explain the method through a scalar model and then
  develop it further for three-dimensional quantum electrodynamics.

  <subsection|Why small and large fields both matter>

  Imagine replacing a fine field by its averages over larger blocks. The
  unresolved fluctuations are integrated out, leaving a new effective
  interaction between the block variables. Repeating this operation resolves
  one scale at a time. For gauge fields, an ordinary average is not enough:
  the operation must respect gauge transformations. Balaban developed
  suitable averaging operations and constructed background fields by
  minimising the action with prescribed averages. In the regular-field regime
  covered by his theorem, that minimiser is unique up to gauge
  transformations <cite|Balaban1985Averaging|Balaban1985BackgroundFields>.

  The integration is not restricted to configurations close to the
  background. At each scale, space is divided into regions satisfying
  scale-dependent small-field bounds and their complement, and one sums over
  all such divisions. ``Small'' refers to these bounds, not to a fixed
  numerical amplitude or simply to a small coupling constant
  <cite|Dimock2013BalabanI|Dimock2013BalabanII>.

  In small-field regions, detailed estimates identify the changing local
  couplings and a controlled remainder. In large-field regions, the cost in
  the action provides suppression. The difficulty is to retain this
  suppression while controlling interfaces, interactions between regions, and
  the number of possible regions. Connected unions of blocks, called
  polymers, organise these contributions; locality and decay estimates make
  their sums manageable <cite|Dimock2013BalabanII|Balaban1988ConvergentExpansions>.
  Thus a small-field calculation is one component of the proof. Controlling
  the complementary configurations is what makes the result nonperturbative.

  <subsection|The gauge-theory papers and their distinct achievements>

  <\description>
    <item*|Three-dimensional stability (1985).> For the Wilson lattice
    approximation to pure Yang--Mills, Balaban established ultraviolet
    stability. This is a statement uniform in the short-distance regulator,
    stronger than finiteness of any one lattice integral
    <cite|Balaban1985UVStability3D>.

    <item*|Effective actions and coupling renormalisation (1987).> The first
    <with|font-shape|italic|Renormalization group approach> paper constructs
    localised effective actions and a recursive coupling-constant
    renormalisation for four-dimensional pure gauge theory, within a
    small-field approximation <cite|Balaban1987RGSmallFields>.

    <item*|Cluster expansions (1988).> Part II proves that the fluctuation
    integrals preserve the estimates needed to iterate the small-field
    construction. This closes that part of the argument, not yet the
    unrestricted field integral <cite|Balaban1988RGClusters>.

    <item*|Complete effective densities (1988).>
    <with|font-shape|italic|Convergent renormalization expansions>
    incorporates large-field domains into the inductive description. It
    yields convergent expansions for the superrenormalisable models treated
    there; the four-dimensional case needs the further large-field
    renormalisation below <cite|Balaban1988ConvergentExpansions>.

    <item*|Large-field renormalisation (1989).> The two papers introduce and
    control the <math|R> operation for contributions associated with
    large-field regions. Part II completes the ultraviolet-stability proof
    for four-dimensional pure gauge theories
    <cite|Balaban1989LargeFieldsI|Balaban1989LargeFieldsII>.
  </description>

  The distinction between these papers matters: a sequence of controlled
  small-field effective actions, a convergent expansion including large
  fields, and a continuum theory of observables are different mathematical
  results. Gauge covariance also has to survive the multiscale analysis; it
  is not supplied merely by performing a scalar calculation componentwise.

  <subsection|Dimock's scalar exposition: a complete stability argument>

  <with|font-shape|italic|The renormalization group according to Balaban>
  (2013--2014) presents the method using <math|\<phi\><rsup|4><rsub|3>> on a
  toroidal lattice. It is an exposition and reworking of the method, not a
  new claim to solve four-dimensional Yang--Mills. Part I treats small fields
  and the renormalisation flow; Part II incorporates large-field regions and
  their interaction with small-field regions; Part III proves convergence of
  the resulting expansion and completes the stability estimate
  <cite|Dimock2013BalabanI|Dimock2013BalabanII|Dimock2014BalabanIII>.

  A concrete conclusion is a bound of the form

  <sf-wide-equation|<\equation*>
    exp<around|(|-C*<around|\||\<Lambda\>|\|>|)>
    \<leq\><frac|Z<rsub|\<Lambda\>,a>|Z<rsup|0><rsub|\<Lambda\>,a>>
    \<leq\>exp<around|(|C*<around|\||\<Lambda\>|\|>|)>.
  </equation*>>

  Here <math|a> is the lattice spacing, <math|\<Lambda\>> is the physical
  torus, and <math|Z<rsup|0>> is the free partition function. After choosing
  the mass and vacuum-energy counterterms, <math|C> is independent of the
  lattice spacing and volume, for fixed scalar-model parameters.
  Equivalently, the relative free-energy density stays bounded as finer
  scales are added <cite|Dimock2013BalabanI|Dimock2014BalabanIII>. The volume
  in this estimate is physical volume, not the increasing number of lattice
  sites.

  Convergence of the expansion here means that its sums can be controlled
  uniformly in the regulator. This bound alone does not assert convergence of
  every correlation function as <math|a\<rightarrow\>0>, or select a unique
  infinite-volume state. The scalar theory has stronger construction
  theorems, discussed above; the point of these papers is to expose the
  multiscale argument that proves stability.

  <subsection|Dimock's later QED work and the remaining limits>

  Dimock's <with|font-shape|italic|Ultraviolet stability for QED in
  <math|d=3>> (2022; arXiv 2020) applies this approach to a gauge field
  coupled to fermions. At sufficiently weak coupling, fixed finite volume,
  and fixed positive bare fermion mass, the renormalisation flow is
  controlled and the modulus of the partition function relative to the free
  one is bounded above and away from zero, uniformly in lattice spacing. The
  proof of Lemma 22 uses the nonzero mass; the estimates are not established
  uniformly as the mass tends to zero, so this result does not cover massless
  QED <cite|Dimock2022QEDStability>. Gauge fixing, gauge-covariant block
  averaging, and fermionic integration make this a further application, not
  just a change of notation in the scalar proof.

  His companion <with|font-shape|italic|Stability for QED in <math|d=3>: an
  overview> (2022) explains the strategy and explicitly separates this
  theorem from the next task: obtaining limits of the partition function and
  correlations <cite|Dimock2022QEDOverview>. Three-dimensional QED is not
  four-dimensional non-abelian Yang--Mills; neither its dimension nor its
  gauge group can be changed without a new argument.

  For the four-dimensional gauge problem, stability must still be connected
  to a nontrivial continuum family of gauge-invariant observables, the
  required reconstruction axioms, and control of infinite volume and the mass
  spectrum. In particular, ultraviolet stability is not a confinement or
  mass-gap theorem. The complementary Magnen--Rivasseau--S\<#00E9\>n\<#00E9\>or
  construction concerns pure <math|SU<around|(|2|)>> in the trivial
  topological sector with a fixed infrared cutoff; it does not close these
  remaining steps either <cite|MagnenRivasseauSeneor1993YM4|summers_perspective_2012>.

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
  transitions and soliton sectors <cite|GlimmJaffeSpencer1974|GlimmJaffeSpencer1975Phases>.><sf-card|<with|font-series|bold|<math|\<phi\><rsup|4><rsub|3>>><new-line>The
  prototype requiring ultraviolet mass and vacuum-energy renormalisation.
  Existence, reconstruction, a weak-coupling mass gap, and Borel summability
  are among its classical achievements <cite|FeldmanOsterwalder1976|MagnenSeneor1977>.><sf-card|<with|font-series|bold|Exponential
  and Sine--Gordon fields><new-line>Periodic and exponential interactions
  connect constructive QFT with Coulomb gases, bosonisation, and topological
  sectors. Results depend sharply on the coupling and on whether one asks for
  finite- or infinite-volume control <cite|AlbeverioHoeghKrohn1974|DimockHurd1993SineGordon|DimockHurd2000SineGordon|BauerschmidtWebb2024Coleman>.><sf-card|<with|font-series|bold|Yukawa
  models><new-line>Coupled boson--fermion fields test Grassmann integration,
  determinants, counterterms, and reflection positivity. The weakly coupled
  two-dimensional Yukawa model satisfies the Wightman axioms; this is a
  model-specific theorem, not a construction of general four-dimensional
  Yukawa theory <cite|MagnenSeneor1976Yukawa>.><sf-card|<with|font-series|bold|Gross--Neveu
  model><new-line>A two-dimensional quartic fermion model that is
  renormalisable and asymptotically free. It is a principal laboratory for
  rigorous fermionic renormalisation groups and modern flow-equation methods
  <cite|FeldmanMagnenRivasseauSeneor1986|duchConstructionGrossNeveuModel2024>.><sf-card|<with|font-series|bold|Thirring
  models><new-line>Current--current interactions provide rigorous examples
  beyond superrenormalisable scalar theory and support precise forms of
  bosonisation and the Sine--Gordon/Thirring correspondence in stated regimes
  <cite|BenfattoFalcoMastropietro2007|BenfattoFalcoMastropietro2009>.><sf-card|<with|font-series|bold|Federbush
  model><new-line>Two massive fermion species with a current interaction
  provide an explicitly solvable model with a rigorous Wightman construction,
  nontrivial scattering, and asymptotic completeness
  <cite|Ruijsenaars1982Federbush>.><sf-card|<with|font-series|bold|Factorising
  S-matrix models><new-line>Two-dimensional algebraic constructions start
  from scattering data, build wedge algebras, and recover local observables.
  They show that a Lagrangian is not the only route to an exact interacting
  QFT <cite|Lechner2008>.><sf-card|<with|font-series|bold|Gauge
  theories><new-line>Wilson's lattice formulation, reflection-positive
  strong-coupling constructions, and exact two-dimensional continuum
  Yang--Mills provide rigorous benchmarks. In four dimensions there are
  ultraviolet-stability bounds and a pure SU(2) construction restricted to
  the trivial topological sector with a fixed infrared cutoff. A full
  non-abelian continuum theory with a mass gap remains open
  <cite|Wilson1974Confinement|OsterwalderSeiler1978LatticeGauge|AshtekarEtAl1997YM2|Balaban1989LargeFieldsII|MagnenRivasseauSeneor1993YM4>.><sf-card|<with|font-series|bold|<math|\<phi\><rsup|4><rsub|4>>
  and critical Ising><new-line>Here a negative conclusion is fundamental:
  rigorous marginal-triviality results show Gaussian critical scaling limits
  in the regimes covered by the theorem, sharply marking the four-dimensional
  boundary <cite|AizenmanDuminilCopin2021>.><sf-card|<with|font-series|bold|Abelian
  Higgs in two dimensions><new-line>A continuum gauge field coupled to a
  complex scalar admits a cutoff-free construction of gauge-invariant
  correlations. The cited theorem establishes the Euclidean axioms except
  clustering <cite|BrydgesFrohlichSeiler1981Higgs>.><sf-card|<with|font-series|bold|Liouville
  conformal field theory><new-line>Gaussian multiplicative chaos constructs
  exponential interactions on surfaces; exact three-point constants and
  conformal bootstrap are then proved for this probabilistic model
  <cite|DavidKupiainenRhodesVargas2016|KupiainenRhodesVargas2020|GuillarmouKupiainenRhodesVargas2020>.>>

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

  These models also have nontrivial phase structure. Glimm, Jaffe, and
  Spencer proved coexistence of symmetry-related phases in
  <math|\<phi\><rsup|4><rsub|2>>: different boundary conditions can select
  different infinite-volume states even for the same local interaction
  <cite|GlimmJaffeSpencer1975Phases>. A symmetric mixture need not cluster;
  it is important to distinguish it from a pure phase. Infrared bounds of
  Fr\<#00F6\>hlich, Simon, and Spencer established phase transitions and
  continuous symmetry breaking for suitable three-dimensional multicomponent
  quartic theories <cite|FrohlichSimonSpencer1976Infrared>.

  More recently, Chandra, Gunaratnam, and Weber used the Barashkov--Gubinelli
  variational method to control low-temperature
  <math|\<phi\><rsup|4><rsub|3>> interfaces. Their large-deviation upper
  bound suppresses intermediate magnetisations on the scale of surface area,
  rather than volume, and yields slow relaxation for the associated
  stochastic dynamics <cite|chandraPhaseTransitionsPhi2022>. The dynamical
  spectral gap here belongs to the stochastic-quantisation generator; it is
  not the relativistic Hamiltonian mass gap.

  The planar Ising model illustrates another meaning of solution. Onsager
  computed the zero-field lattice free energy and located the phase
  transition exactly <cite|Onsager1944Ising>. Much later, Chelkak, Hongler,
  and Izyurov proved conformally covariant continuum limits for magnetisation
  and multipoint spin correlations in simply connected critical domains
  <cite|ChelkakHonglerIzyurov2015>. These are exceptionally explicit and
  rigorous results for distinguished observables; they should not be read as
  closed formulas for every off-critical, dynamical, or local-field question.

  <subsection|Exponential interactions and Yukawa fields>

  Polynomial interactions are not the only constructive examples. Albeverio
  and H\<#00F8\>egh-Krohn constructed two-dimensional fields with a class of
  exponential interactions, proving the Wightman axioms and a mass gap
  without a smallness restriction on the interaction's overall strength.
  Conditions on the exponential charges still matter
  <cite|AlbeverioHoeghKrohn1974>. This is an early example of controlling
  strongly coupled, nonpolynomial fields.

  Yukawa theory couples a scalar to a fermion bilinear. Unlike a bosonic
  density, its Euclidean formulation involves anticommuting variables or
  fermionic determinants. Magnen and S\<#00E9\>n\<#00E9\>or proved
  convergence of a cluster expansion and the Wightman axioms for the weakly
  coupled two-dimensional model <cite|MagnenSeneor1976Yukawa>. It tests
  simultaneous control of bosonic stability, fermionic correlations, and
  renormalisation.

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

  To fix conventions, write the interaction as
  <math|-2*z*cos<around|(|\<alpha\>*\<phi\>|)>> with Wick ordering
  understood, and the free kinetic energy as
  <math|<frac|1|2>*<around|\||\<nabla\>\<phi\>|\|><rsup|2>>. Here <math|z> is
  the activity (the amplitude of the cosine). Some authors call
  <math|\<alpha\><rsup|2>> their parameter <math|\<beta\>>; their threshold
  <math|\<beta\>=8*\<pi\>> is therefore <math|\<alpha\><rsup|2>=8*\<pi\>> in
  this notation.

  Fr\<#00F6\>hlich proved a theory with a nonzero Gaussian mass term
  satisfying the Wightman axioms in the ultraviolet-finite regime
  <math|0\<less\>\<alpha\><rsup|2>\<less\>4*\<pi\>>, with convergent
  perturbation theory at small activity <cite|Frohlich1975SineGordon>. Dimock
  and Hurd constructed finite-volume models for
  <math|0\<less\>\<alpha\><rsup|2>\<less\>8*\<pi\>> and small activity, with
  analyticity and volume-uniform decay estimates in the massive case
  <cite|DimockHurd1993SineGordon|DimockHurd2000SineGordon>. The 1993 proof
  must be read together with <with|font-shape|italic|Sine--Gordon revisited>
  (2000): the authors identify an error affecting their earlier
  renormalisation-group estimates and repair it with substantially revised
  arguments. In these statements "massive" or "massless" describes the
  Gaussian reference field. Absence of a quadratic mass term does not exclude
  a mass generated by the interaction.

  Benfatto, Falco, and Mastropietro constructed the Thirring model with its
  cutoffs removed at small coupling <cite|BenfattoFalcoMastropietro2007>.
  Their subsequent proof of Coleman's correspondence near the free-fermion
  point keeps the Sine--Gordon interaction and the Thirring mass term
  confined to finite volume; it is not a full infinite-volume equivalence
  throughout <math|\<alpha\><rsup|2>\<less\>8*\<pi\>>
  <cite|BenfattoFalcoMastropietro2009>.

  At the free-fermion point <math|\<alpha\><rsup|2>=4*\<pi\>>, Bauerschmidt
  and Webb proved a full-plane correspondence, for all real activities,
  between the truncated correlations of Sine--Gordon charge and gradient
  observables and those of fermionic bilinears in a free Dirac field whose
  mass is proportional to the activity. For nonzero activity these
  correlations decay exponentially: this is a rigorous example of
  interaction-generated mass, with the controlled observables stated
  explicitly <cite|BauerschmidtWebb2024Coleman>.

  <subsection|The Schwinger and Thirring--Schwinger models>

  Quantum electrodynamics in two dimensions with massless fermions is an
  exactly soluble gauge theory. Here "massless" refers to the input fermion
  mass, not to the physical spectrum. Schwinger's solution exhibits
  gauge-invariant mass generation <cite|Schwinger1962GaugeMassII>. Lowenstein
  and Swieca gave operator solutions in several gauges and analysed the
  gauge-invariant observable algebra, showing in particular why physical
  electron excitations are absent <cite|LowensteinSwieca1971>. This is much
  more than a partition-function calculation: the physical content of the
  solution is identified.

  Adding a fermion mass changes the situation. The massive Schwinger model is
  not generically exactly soluble in the same elementary sense.
  Fr\<#00F6\>hlich and Seiler rigorously related its charge-zero sector to a
  massive Sine--Gordon theory and, for sufficiently large electric charge,
  proved convergence of the expansion in the fermion mass, one-particle bound
  states, and a nontrivial scattering matrix
  <cite|FrohlichSeiler1976ThirringSchwinger>. It is therefore a strong
  constructive solution in a parameter regime, not a universal closed-form
  solution.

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

  An older example where explicit solution and axiomatic construction meet is
  the fermionic Federbush model. Its two massive species interact through
  their currents. Ruijsenaars supplied a Wightman construction with an
  explicit nontrivial scattering matrix and asymptotic completeness, in
  particular in the weak-coupling regime <cite|Ruijsenaars1982Federbush>.

  Operator-algebraic inverse scattering connects the two. For suitable
  analytic scalar factorising <math|S>-matrices, Lechner constructed local
  Haag--Kastler nets with the prescribed scattering and asymptotic
  completeness <cite|Lechner2008>. When bound-state poles occur, as in more
  realistic integrable examples, Cadamuro and Tanimoto constructed candidate
  wedge-local fields and proved weak commutation on a domain, while
  explicitly leaving self-adjointness and strong locality as further problems
  in that 2015 paper <cite|CadamuroTanimoto2015>. Its theorem concerns
  candidate wedge fields, not a completed local net for every bound-state
  scattering matrix.

  <subsection|Gauge models: a complete solution in two dimensions, a frontier
  in four>

  Pure two-dimensional Yang--Mills is the exemplary solved continuum gauge
  model. Its gauge-invariant content is encoded by holonomies, and the
  Wilson-loop functional, Hamiltonian theory, and reconstruction properties
  can be described exactly <cite|AshtekarEtAl1997YM2>.

  Gauge--matter systems provide a different two-dimensional achievement.
  Brydges, Fr\<#00F6\>hlich, and Seiler removed the ultraviolet, volume, and
  auxiliary gauge-mass cutoffs for the Abelian Higgs model. They obtained
  gauge-invariant local correlations satisfying the Euclidean axioms except
  clustering <cite|BrydgesFrohlichSeiler1981Higgs>. This is a continuum
  interacting gauge--scalar construction, but that theorem does not by itself
  select a unique clustering vacuum or prove a mass gap.

  At fixed nonzero lattice spacing, strong-coupling expansions for pure
  compact gauge theories give rigorous Wilson-loop confinement bounds
  <cite|Wilson1974Confinement|OsterwalderSeiler1978LatticeGauge>. These
  results do not solve four-dimensional continuum Yang--Mills. The pure SU(2)
  construction with an infrared cutoff removes the ultraviolet regulator
  within the trivial topological sector, but leaves the long-distance problem
  open <cite|MagnenRivasseauSeneor1993YM4>. Balaban's ultraviolet-stability
  results and Dimock's later account are developed in the
  <hlink|renormalisation-group section|#balaban-dimock>.

  <subsection|Liouville theory: from a random field to an exact conformal
  QFT>

  Liouville theory offers a complementary notion of successful construction.
  It is a conformal field theory on surfaces, not a massive theory whose
  success is measured by a particle spectrum. David, Kupiainen, Rhodes, and
  Vargas defined its sphere correlations probabilistically, using Gaussian
  multiplicative chaos to make sense of the exponential interaction.
  Insertions must satisfy the Seiberg bounds, which control integrability of
  the zero mode and the singularities at the insertion points
  <cite|DavidKupiainenRhodesVargas2016>.

  The probabilistic construction then makes exact predictions into theorems.
  Kupiainen, Rhodes, and Vargas proved the DOZZ formula for three-point
  structure constants <cite|KupiainenRhodesVargas2020>. Guillarmou,
  Kupiainen, Rhodes, and Vargas proved the conformal bootstrap and developed
  Segal's cutting-and-gluing description: amplitudes assigned to surfaces
  compose when matching boundaries are sewn together
  <cite|GuillarmouKupiainenRhodesVargas2020|GuillarmouKupiainenRhodesVargas2021>.
  Here construction, exact formulas, and a geometric formulation genuinely
  reinforce one another. The <notes-link|probabilistic-QFT
  review|probabilistic-qft.tm> develops the Gaussian-multiplicative-chaos
  perspective further.

  <section|An annotated selection of landmark papers>

  <label|reading-6>

  These papers establish model constructions, structural theorems, exact
  identities, or obstructions. Monographs and reviews, including Summers's
  historical survey (2012, expanded in 2016), are listed in the bibliography
  <cite|summers_perspective_2012|Simon1974|GlimmJaffe1987|Rivasseau_book>.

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

  <subsection|Strong interactions, phases, and fermion--boson coupling>

  <\description>
    <item*|Albeverio and H\<#00F8\>egh-Krohn (1974), exponential interactions
    <cite|AlbeverioHoeghKrohn1974>.> Proves the Wightman axioms and a mass
    gap for a class of nonpolynomial two-dimensional fields at unrestricted
    interaction strength, subject to conditions on the exponential charges.

    <item*|Glimm, Jaffe, and Spencer (1975), phase transitions
    <cite|GlimmJaffeSpencer1975Phases>.> Establishes phase coexistence for
    <math|\<phi\><rsup|4><rsub|2>>, showing that the constructive programme
    reaches beyond a unique perturbative vacuum.

    <item*|Fr\<#00F6\>hlich, Simon, and Spencer (1976), infrared bounds
    <cite|FrohlichSimonSpencer1976Infrared>.> Uses momentum-space correlation
    bounds to prove phase transitions, including continuous symmetry breaking
    in suitable three-dimensional quartic fields.

    <item*|Magnen and S\<#00E9\>n\<#00E9\>or (1976), weakly coupled Yukawa
    theory <cite|MagnenSeneor1976Yukawa>.> Constructs an interacting
    two-dimensional boson--fermion theory and verifies the Wightman axioms.
  </description>

  <subsection|Renormalisation, three dimensions, and fermions>

  <\description>
    <item*|Feldman and Osterwalder (1976), <with|font-shape|italic|The
    Wightman axioms and the mass gap for weakly coupled
    <math|<around|(|\<phi\><rsup|4>|)><rsub|3>> quantum field theories>
    <cite|FeldmanOsterwalder1976>.> A landmark construction in three
    dimensions, where ultraviolet counterterms are unavoidable, proving both
    the axioms and a positive mass gap at weak coupling.

    <item*|Magnen and S\<#00E9\>n\<#00E9\>or (1977),
    <with|font-shape|italic|Phase space cell expansion and Borel summability
    for the Euclidean <math|\<phi\><rsup|4><rsub|3>> theory>
    <cite|MagnenSeneor1977>.> A multiscale constructive analysis showing that
    the perturbation series is not merely formal but Borel-sums to the exact
    theory in its domain of control.

    <item*|Feldman, Magnen, Rivasseau, and S\<#00E9\>n\<#00E9\>or (1986),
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

    <item*|Brydges, Fr\<#00F6\>hlich, and Seiler (1981), continuum Abelian
    Higgs <cite|BrydgesFrohlichSeiler1981Higgs>.> Removes the cutoffs for the
    two-dimensional gauge--scalar theory and proves the Euclidean axioms for
    gauge-invariant fields, with clustering left open.

    <item*|Magnen, Rivasseau, and S\<#00E9\>n\<#00E9\>or (1993),
    <with|font-shape|italic|Construction of <math|Y*M<rsub|4>> with an
    infrared cutoff> <cite|MagnenRivasseauSeneor1993YM4>.> Removes the
    ultraviolet cutoff for four-dimensional pure <math|SU<around|(|2|)>>
    Yang--Mills in the trivial topological sector, while retaining an
    infrared cutoff. A complementary advance to Balaban's stability
    programme, with an explicit restriction on both topology and
    long-distance control.

    <item*|Balaban (1985--1989), constructive gauge renormalisation
    <cite|Balaban1985UVStability3D|Balaban1987RGSmallFields|Balaban1988RGClusters|Balaban1988ConvergentExpansions|Balaban1989LargeFieldsI|Balaban1989LargeFieldsII>.>
    Develops ultraviolet stability through block averaging, localised
    effective actions, and control of large fields. The separate steps and
    their scope are explained in the <hlink|Balaban--Dimock
    section|#balaban-dimock>.

    <item*|Ashtekar, Lewandowski, Marolf, Mour\<#00E3\>o, and Thiemann
    (1997), <with|font-shape|italic|<math|S*U<around|(|N|)>> quantum
    Yang--Mills theory in two dimensions: a complete solution>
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

    <item*|Fr\<#00F6\>hlich (1975), and Dimock--Hurd (1993, corrected 2000),
    rigorous Sine--Gordon constructions <cite|Frohlich1975SineGordon|DimockHurd1993SineGordon|DimockHurd2000SineGordon>.>
    The former establishes Wightman existence in a massive small-coupling
    regime; the latter gives a finite-volume renormalisation-group
    construction strictly below <math|\<alpha\><rsup|2>=8*\<pi\>> (written
    <math|\<beta\>=8*\<pi\>> in that paper), with analyticity and
    volume-uniform massive estimates. <with|font-shape|italic|Sine--Gordon
    revisited> repairs an error in the earlier proof and is an essential
    companion reference.

    <item*|Fr\<#00F6\>hlich and Seiler (1976), <with|font-shape|italic|The
    massive Thirring--Schwinger model> <cite|FrohlichSeiler1976ThirringSchwinger>.>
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

    <item*|Ruijsenaars (1982), the fermionic Federbush model
    <cite|Ruijsenaars1982Federbush>.> Combines explicit solvability with
    Wightman axioms, nontrivial scattering, and asymptotic completeness.

    <item*|Benfatto, Falco, and Mastropietro (2007, 2009), Thirring
    construction and Coleman's correspondence
    <cite|BenfattoFalcoMastropietro2007|BenfattoFalcoMastropietro2009>.>
    Distinguishes a cutoff-free small-coupling Thirring construction from a
    bosonisation theorem with finite-volume interaction and mass term.

    <item*|Bauerschmidt and Webb (2024), the free-fermion point
    <cite|BauerschmidtWebb2024Coleman>.> Proves full-plane Coleman
    correspondence at <math|\<alpha\><rsup|2>=4*\<pi\>> for charge and
    gradient correlations, at arbitrary activity, with exponential decay when
    the activity is nonzero.

    <item*|Chelkak, Hongler, and Izyurov (2015),
    <with|font-shape|italic|Conformal invariance of spin correlations in the
    planar Ising model> <cite|ChelkakHonglerIzyurov2015>.> Proves the
    conformally invariant scaling limits of magnetisation and multipoint spin
    correlations in arbitrary simply connected domains, turning exact lattice
    structure into rigorous continuum observables.
  </description>

  <subsection|Alternative constructions and modern directions>

  <\description>
    <item*|Dimock (2013--2014, 2022), Balaban's method and QED stability
    <cite|Dimock2013BalabanI|Dimock2013BalabanII|Dimock2014BalabanIII|Dimock2022QEDStability|Dimock2022QEDOverview>.>
    The three-part scalar exposition separates small fields, large fields,
    and convergence. The later QED papers prove and explain a weak-coupling,
    fixed-volume ultraviolet-stability bound at fixed positive bare fermion
    mass; they do not claim a full continuum QED construction.

    <item*|Lechner (2008), <with|font-shape|italic|Construction of quantum
    field theories with factorizing <math|S>-matrices> <cite|Lechner2008>.> A
    non-Lagrangian construction that starts from scattering data, builds
    wedge-local algebras, and recovers nontrivial local Haag--Kastler nets in
    two dimensions.

    <item*|David, Kupiainen, Rhodes, and Vargas (2016), Liouville
    construction; Kupiainen, Rhodes, and Vargas (2020), DOZZ formula
    <cite|DavidKupiainenRhodesVargas2016|KupiainenRhodesVargas2020>.>
    Constructs sphere correlations from Gaussian multiplicative chaos and
    proves the predicted exact three-point constants. Work with Guillarmou
    establishes conformal bootstrap and Segal gluing
    <cite|GuillarmouKupiainenRhodesVargas2020|GuillarmouKupiainenRhodesVargas2021>.

    <item*|Barashkov and Gubinelli (2020), <with|font-shape|italic|A
    variational method for <math|\<Phi\><rsup|4><rsub|3>>>
    <cite|BarashkovGubinelli2020>.> Recasts a singular Euclidean field as a
    scale-dependent stochastic-control problem, opening a flexible modern
    route to construction, comparison, and infinite-volume questions.

    <item*|Gubinelli and Hofmanov\<#00E1\> (2021), a PDE construction of
    <math|\<Phi\><rsup|4><rsub|3>> <cite|GubinelliHofmanova2021>.> Gives
    non-Gaussian, reflection-positive, translation-invariant subsequential
    limits at arbitrary positive coupling; rotation invariance and clustering
    are not proved there.

    <item*|Chandra, Gunaratnam, and Weber (2022), phase segregation in
    <math|\<phi\><rsup|4><rsub|3>> <cite|chandraPhaseTransitionsPhi2022>.>
    Combines variational ultraviolet control with contour estimates to obtain
    surface-order large-deviation bounds and slow stochastic relaxation at
    low temperature.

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
  relativistic frameworks, together with a positive mass gap, remains open as
  of September 2026; the <hlink|Clay Mathematics Institute's problem
  page|https://www.claymath.org/millennium/yang-mills-the-maths-gap/> gives
  the official formulation. In four spacetime dimensions, full
  nonperturbative constructions of QED, QCD, and the Standard Model are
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

  <label|reading-8>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|66>
    <bibitem*|1><bib-year-section|2024><label|bib-GuillarmouKupiainenRhodesVargas2020>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Conformal bootstrap in Liouville theory.
    <newblock><with|font-shape|italic|Acta Mathematica>, 233(1):33\U194,
    2024.<newblock> <newblock><hlink|10.4310/ACTA.2024.v233.n1.a2|https://doi.org/10.4310/ACTA.2024.v233.n1.a2>

    <bibitem*|2><label|bib-duchConstructionGrossNeveuModel2024>P.<nbsp>Duch.
    <newblock>Construction of Gross-Neveu model using Polchinski flow
    equation. <newblock>mar 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2403.18562|https://doi.org/10.48550/arXiv.2403.18562>

    <bibitem*|3><label|bib-BauerschmidtWebb2024Coleman>R.<nbsp>Bauerschmidt<localize|
    and >C.<nbsp>Webb. <newblock>The Coleman correspondence at the free
    fermion point. <newblock><with|font-shape|italic|Journal of the European
    Mathematical Society>, 26:3137\U3241, 2024.<newblock>
    <newblock><hlink|10.4171/JEMS/1329|https://doi.org/10.4171/JEMS/1329>

    <bibitem*|4><bib-year-section|2023><label|bib-Dedushenko2023>M.<nbsp>Dedushenko.
    <newblock>Snowmass white paper: the quest to define QFT.
    <newblock><with|font-shape|italic|International Journal of Modern Physics
    A>, 38(4\U5):2330002, 2023.<newblock>
    <newblock><hlink|10.1142/S0217751X23300028|https://doi.org/10.1142/S0217751X23300028>

    <bibitem*|5><bib-year-section|2022><label|bib-Dimock2022QEDStability>J.<nbsp>Dimock.
    <newblock>Ultraviolet stability for QED in <math|d=3>.
    <newblock><with|font-shape|italic|Annales Henri Poincaré>, 23:2113\U2205,
    2022.<newblock> <newblock><hlink|10.1007/s00023-021-01127-z|https://doi.org/10.1007/s00023-021-01127-z>

    <bibitem*|6><label|bib-Dimock2022QEDOverview>J.<nbsp>Dimock.
    <newblock>Stability for QED in <math|d=3>: an overview.
    <newblock><with|font-shape|italic|Journal of Mathematical Physics>, 63,
    2022. <newblock>Article 042305.<newblock>
    <newblock><hlink|10.1063/5.0081057|https://doi.org/10.1063/5.0081057>

    <bibitem*|7><label|bib-chandraPhaseTransitionsPhi2022>A.<nbsp>Chandra,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >H.<nbsp>Weber. <newblock>Phase
    Transitions for <math|\<phi\><rsup|4><rsub|3>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 392(2):691\U782, jun 2022.<newblock>
    <newblock><hlink|10.1007/s00220-022-04353-6|https://doi.org/10.1007/s00220-022-04353-6>

    <bibitem*|8><bib-year-section|2021><label|bib-GuillarmouKupiainenRhodesVargas2021>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Segal's axioms and bootstrap for Liouville theory.
    <newblock>2021. <newblock>Revised 2025; to appear in Annals of
    Mathematics.<newblock> <newblock><hlink|10.48550/arXiv.2112.14859|https://doi.org/10.48550/arXiv.2112.14859>

    <bibitem*|9><label|bib-GubinelliHofmanova2021>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>A PDE construction of the Euclidean
    <math|\<Phi\><rsup|4><rsub|3>> quantum field theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 384:1\U75, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-04022-0|https://doi.org/10.1007/s00220-021-04022-0>

    <bibitem*|10><label|bib-BahnsFredenhagenRejzner2021>D.<nbsp>Bahns,
    K.<nbsp>Fredenhagen<localize|, and >K.<nbsp>Rejzner. <newblock>Local nets
    of von Neumann algebras in the Sine--Gordon model.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 383:1\U33, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-03961-y|https://doi.org/10.1007/s00220-021-03961-y>

    <bibitem*|11><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|12><bib-year-section|2020><label|bib-KupiainenRhodesVargas2020>A.<nbsp>Kupiainen,
    R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas. <newblock>Integrability of
    Liouville theory: proof of the DOZZ formula.
    <newblock><with|font-shape|italic|Annals of Mathematics>, 191(1):81\U166,
    2020.<newblock> <newblock><hlink|10.4007/annals.2020.191.1.2|https://doi.org/10.4007/annals.2020.191.1.2>

    <bibitem*|13><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|14><bib-year-section|2016><label|bib-DavidKupiainenRhodesVargas2016>F.<nbsp>David,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Liouville quantum gravity on the Riemann sphere.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 342(3):869\U907, 2016.<newblock>
    <newblock><hlink|10.1007/s00220-016-2572-4|https://doi.org/10.1007/s00220-016-2572-4>

    <bibitem*|15><bib-year-section|2015><label|bib-ChelkakHonglerIzyurov2015>D.<nbsp>Chelkak,
    C.<nbsp>Hongler<localize|, and >K.<nbsp>Izyurov. <newblock>Conformal
    invariance of spin correlations in the planar Ising model.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    181(3):1087\U1138, 2015.<newblock> <newblock><hlink|10.4007/annals.2015.181.3.5|https://doi.org/10.4007/annals.2015.181.3.5>

    <bibitem*|16><label|bib-CadamuroTanimoto2015>D.<nbsp>Cadamuro<localize|
    and >Y.<nbsp>Tanimoto. <newblock>Wedge-local fields in integrable models
    with bound states. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 340(2):661\U697, 2015.<newblock>
    <newblock><hlink|10.1007/s00220-015-2448-z|https://doi.org/10.1007/s00220-015-2448-z>

    <bibitem*|17><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|18><label|bib-Dimock2014BalabanIII>J.<nbsp>Dimock.
    <newblock>The renormalization group according to Balaban. III.
    convergence. <newblock><with|font-shape|italic|Annales Henri Poincaré>,
    15:2133\U2175, 2014.<newblock> <newblock><hlink|10.1007/s00023-013-0303-3|https://doi.org/10.1007/s00023-013-0303-3>

    <bibitem*|19><bib-year-section|2013><label|bib-Dimock2013BalabanII>J.<nbsp>Dimock.
    <newblock>The renormalization group according to Balaban. II. large
    fields. <newblock><with|font-shape|italic|Journal of Mathematical
    Physics>, 54, 2013. <newblock>Article 092301.<newblock>
    <newblock><hlink|10.1063/1.4821275|https://doi.org/10.1063/1.4821275>

    <bibitem*|20><label|bib-Dimock2013BalabanI>J.<nbsp>Dimock. <newblock>The
    renormalization group according to Balaban. I. small fields.
    <newblock><with|font-shape|italic|Reviews in Mathematical Physics>, 25,
    2013. <newblock>Article 1330010.<newblock>
    <newblock><hlink|10.1142/S0129055X13300100|https://doi.org/10.1142/S0129055X13300100>

    <bibitem*|21><bib-year-section|2012><label|bib-summers_perspective_2012>S.<nbsp>J.<nbsp>Summers.
    <newblock>A Perspective on Constructive Quantum Field Theory.
    <newblock><with|font-shape|italic|Fundamentals of physics, Encyclopedia
    of Life Support Systems (EOLSS)>, 2012. <newblock>Expanded arXiv version,
    March 2016.<newblock> <newblock><slink|https://arxiv.org/abs/1203.3991>

    <bibitem*|22><bib-year-section|2009><label|bib-BenfattoFalcoMastropietro2009>G.<nbsp>Benfatto,
    P.<nbsp>Falco<localize|, and >V.<nbsp>Mastropietro. <newblock>Massless
    Sine--Gordon and massive Thirring models: proof of Coleman's equivalence.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 285(2):713\U762, 2009.<newblock>
    <newblock><hlink|10.1007/s00220-008-0619-x|https://doi.org/10.1007/s00220-008-0619-x>

    <bibitem*|23><bib-year-section|2008><label|bib-Lechner2008>G.<nbsp>Lechner.
    <newblock>Construction of quantum field theories with factorizing
    <math|S>-Matrices. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 277(3):821\U860, 2008.<newblock>
    <newblock><hlink|10.1007/s00220-007-0381-5|https://doi.org/10.1007/s00220-007-0381-5>

    <bibitem*|24><bib-year-section|2007><label|bib-BenfattoFalcoMastropietro2007>G.<nbsp>Benfatto,
    P.<nbsp>Falco<localize|, and >V.<nbsp>Mastropietro. <newblock>Functional
    integral construction of the massive Thirring model: verification of
    axioms and massless limit. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 273(1):67\U118, 2007.<newblock>
    <newblock><hlink|10.1007/s00220-007-0254-y|https://doi.org/10.1007/s00220-007-0254-y>

    <bibitem*|25><bib-year-section|2000><label|bib-DimockHurd2000SineGordon>J.<nbsp>Dimock<localize|
    and >T.<nbsp>R.<nbsp>Hurd. <newblock>Sine--Gordon revisited.
    <newblock><with|font-shape|italic|Annales Henri Poincaré>, 1:499\U541,
    2000.<newblock> <newblock><hlink|10.1007/s000230050005|https://doi.org/10.1007/s000230050005>

    <bibitem*|26><bib-year-section|1997><label|bib-AshtekarEtAl1997YM2>A.<nbsp>Ashtekar,
    J.<nbsp>Lewandowski, D.<nbsp>Marolf, J.<nbsp>Mourão<localize|, and
    >T.<nbsp>Thiemann. <newblock><math|S*U<around|(|N|)>> quantum Yang--Mills
    theory in two dimensions: a complete solution.
    <newblock><with|font-shape|italic|Journal of Mathematical Physics>,
    38(11):5453\U5482, 1997.<newblock> <newblock><hlink|10.1063/1.532146|https://doi.org/10.1063/1.532146>

    <bibitem*|27><bib-year-section|1993><label|bib-MagnenRivasseauSeneor1993YM4>J.<nbsp>Magnen,
    V.<nbsp>Rivasseau<localize|, and >R.<nbsp>Sénéor. <newblock>Construction
    of <math|Y*M<rsub|4>> with an infrared cutoff.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 155(2):325\U383, 1993.<newblock>
    <newblock><hlink|10.1007/BF02097397|https://doi.org/10.1007/BF02097397>

    <bibitem*|28><label|bib-DimockHurd1993SineGordon>J.<nbsp>Dimock<localize|
    and >T.<nbsp>R.<nbsp>Hurd. <newblock>Construction of the two-dimensional
    Sine--Gordon model for <math|\<beta\>\<less\>8*\<pi\>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 156(3):547\U580, 1993.<newblock>
    <newblock><hlink|10.1007/BF02096863|https://doi.org/10.1007/BF02096863>

    <bibitem*|29><bib-year-section|1991><label|bib-Rivasseau_book>V.<nbsp>Rivasseau.
    <newblock><with|font-shape|italic|From perturbative to constructive
    renormalization>. <newblock>Princeton Series in Physics. Princeton
    University Press, 1991.<newblock> <newblock>

    <bibitem*|30><bib-year-section|1989><label|bib-Balaban1989LargeFieldsII>T.<nbsp>Baªaban.
    <newblock>Large field renormalization. II. localization, exponentiation,
    and bounds for the <math|R> operation.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 122:355\U392, 1989.<newblock>
    <newblock><hlink|10.1007/BF01238433|https://doi.org/10.1007/BF01238433>

    <bibitem*|31><label|bib-Balaban1989LargeFieldsI>T.<nbsp>Baªaban.
    <newblock>Large field renormalization. I. the basic step of the <math|R>
    operation. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 122:175\U202, 1989.<newblock>
    <newblock><hlink|10.1007/BF01257412|https://doi.org/10.1007/BF01257412>

    <bibitem*|32><bib-year-section|1988><label|bib-Balaban1988RGClusters>T.<nbsp>Baªaban.
    <newblock>Renormalization group approach to lattice gauge field theories.
    II. cluster expansions. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 116:1\U22, 1988.<newblock>
    <newblock><hlink|10.1007/BF01239022|https://doi.org/10.1007/BF01239022>

    <bibitem*|33><label|bib-Balaban1988ConvergentExpansions>T.<nbsp>Baªaban.
    <newblock>Convergent renormalization expansions for lattice gauge
    theories. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 119:243\U285, 1988.<newblock>
    <newblock><hlink|10.1007/BF01217741|https://doi.org/10.1007/BF01217741>

    <bibitem*|34><bib-year-section|1987><label|bib-GlimmJaffe1987>J.<nbsp>Glimm<localize|
    and >A.<nbsp>Jaffe. <newblock><with|font-shape|italic|Quantum Physics: A
    Functional Integral Point of View>. <newblock>Springer, 2<localize|
    edition>, 1987.<newblock> <newblock><hlink|10.1007/978-1-4612-4728-9|https://doi.org/10.1007/978-1-4612-4728-9>

    <bibitem*|35><label|bib-Balaban1987RGSmallFields>T.<nbsp>Baªaban.
    <newblock>Renormalization group approach to lattice gauge field theories.
    I. generation of effective actions in a small field approximation and a
    coupling constant renormalization in four dimensions.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 109:249\U301, 1987.<newblock>
    <newblock><hlink|10.1007/BF01215223|https://doi.org/10.1007/BF01215223>

    <bibitem*|36><bib-year-section|1986><label|bib-FeldmanMagnenRivasseauSeneor1986>J.<nbsp>S.<nbsp>Feldman,
    J.<nbsp>Magnen, V.<nbsp>Rivasseau<localize|, and >R.<nbsp>Sénéor.
    <newblock>A renormalizable field theory: the massive Gross--Neveu model
    in two dimensions. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 103(1):67\U103, 1986.<newblock>
    <newblock><hlink|10.1007/BF01464282|https://doi.org/10.1007/BF01464282>

    <bibitem*|37><bib-year-section|1985><label|bib-Balaban1985UVStability3D>T.<nbsp>Baªaban.
    <newblock>Ultraviolet stability of three-dimensional lattice pure gauge
    field theories. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 102:255\U275, 1985.<newblock>
    <newblock><hlink|10.1007/BF01229380|https://doi.org/10.1007/BF01229380>

    <bibitem*|38><label|bib-Balaban1985BackgroundFields>T.<nbsp>Baªaban.
    <newblock>The variational problem and background fields in
    renormalization group method for lattice gauge theories.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 102:277\U309, 1985.<newblock>
    <newblock><hlink|10.1007/BF01229381|https://doi.org/10.1007/BF01229381>

    <bibitem*|39><label|bib-Balaban1985Averaging>T.<nbsp>Baªaban.
    <newblock>Averaging operations for lattice gauge theories.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 98:17\U51, 1985.<newblock> <newblock><hlink|10.1007/BF01211042|https://doi.org/10.1007/BF01211042>

    <bibitem*|40><bib-year-section|1982><label|bib-Seiler1982GaugeTheories>E.<nbsp>Seiler.
    <newblock><with|font-shape|italic|Gauge Theories as a Problem of
    Constructive Quantum Field Theory and Statistical Mechanics>,
    <localize|volume> 159<localize| of ><with|font-shape|italic|Lecture Notes
    in Physics>. <newblock>Springer, 1982.<newblock>
    <newblock><hlink|10.1007/3-540-11559-5|https://doi.org/10.1007/3-540-11559-5>

    <bibitem*|41><label|bib-Ruijsenaars1982Federbush>S.<nbsp>N.<nbsp>M.<nbsp>Ruijsenaars.
    <newblock>The Wightman axioms for the fermionic Federbush model.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 87(2):181\U228, 1982.<newblock>
    <newblock><hlink|10.1007/BF01218561|https://doi.org/10.1007/BF01218561>

    <bibitem*|42><bib-year-section|1981><label|bib-BrydgesFrohlichSeiler1981Higgs>D.<nbsp>C.<nbsp>Brydges,
    J.<nbsp>Fröhlich<localize|, and >E.<nbsp>Seiler. <newblock>On the
    construction of quantized gauge fields. III. the two-dimensional Abelian
    Higgs model without cutoffs. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 79(3):353\U399, 1981.<newblock>
    <newblock><hlink|10.1007/BF01208500|https://doi.org/10.1007/BF01208500>

    <bibitem*|43><bib-year-section|1979><label|bib-ZamolodchikovZamolodchikov1979>A.<nbsp>B.<nbsp>Zamolodchikov<localize|
    and >A.<nbsp>B.<nbsp>Zamolodchikov. <newblock>Factorized
    <math|S>-Matrices in two dimensions as the exact solutions of certain
    relativistic quantum field theory models.
    <newblock><with|font-shape|italic|Annals of Physics>, 120(2):253\U291,
    1979.<newblock> <newblock><hlink|10.1016/0003-4916(79)90391-9|https://doi.org/10.1016/0003-4916(79)90391-9>

    <bibitem*|44><bib-year-section|1978><label|bib-OsterwalderSeiler1978LatticeGauge>K.<nbsp>Osterwalder<localize|
    and >E.<nbsp>Seiler. <newblock>Gauge field theories on a lattice.
    <newblock><with|font-shape|italic|Annals of Physics>, 110(2):440\U471,
    1978.<newblock> <newblock><hlink|10.1016/0003-4916(78)90039-8|https://doi.org/10.1016/0003-4916(78)90039-8>

    <bibitem*|45><bib-year-section|1977><label|bib-MagnenSeneor1977>J.<nbsp>Magnen<localize|
    and >R.<nbsp>Sénéor. <newblock>Phase space cell expansion and Borel
    summability for the Euclidean <math|\<phi\><rsup|4><rsub|3>> theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 56(3):237\U276, 1977.<newblock>
    <newblock><hlink|10.1007/BF01614211|https://doi.org/10.1007/BF01614211>

    <bibitem*|46><bib-year-section|1976><label|bib-MagnenSeneor1976Yukawa>J.<nbsp>Magnen<localize|
    and >R.<nbsp>Sénéor. <newblock>The Wightman axioms for the weakly coupled
    Yukawa model in two dimensions. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 51(3):297\U313, 1976.<newblock>
    <newblock><hlink|10.1007/BF01617924|https://doi.org/10.1007/BF01617924>

    <bibitem*|47><label|bib-FrohlichSimonSpencer1976Infrared>J.<nbsp>Fröhlich,
    B.<nbsp>Simon<localize|, and >T.<nbsp>Spencer. <newblock>Infrared bounds,
    phase transitions and continuous symmetry breaking.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 50(1):79\U95, 1976.<newblock>
    <newblock><hlink|10.1007/BF01608557|https://doi.org/10.1007/BF01608557>

    <bibitem*|48><label|bib-FrohlichSeiler1976ThirringSchwinger>J.<nbsp>Fröhlich<localize|
    and >E.<nbsp>Seiler. <newblock>The massive Thirring--Schwinger model
    (QED2): convergence of perturbation theory and particle structure.
    <newblock><with|font-shape|italic|Helvetica Physica Acta>,
    49(6):889\U924, 1976.<newblock> <newblock><slink|https://www.e-periodica.ch/cntmng?pid=hpa-001%3A1976%3A49%3A%3A1011>

    <bibitem*|49><label|bib-FeldmanOsterwalder1976>J.<nbsp>S.<nbsp>Feldman<localize|
    and >K.<nbsp>Osterwalder. <newblock>The Wightman axioms and the mass gap
    for weakly coupled <math|<around|(|\<phi\><rsup|4>|)><rsub|3>> quantum
    field theories. <newblock><with|font-shape|italic|Annals of Physics>,
    97(1):80\U135, 1976.<newblock> <newblock><hlink|10.1016/0003-4916(76)90223-2|https://doi.org/10.1016/0003-4916(76)90223-2>

    <bibitem*|50><bib-year-section|1975><label|bib-OsterwalderSchrader1975>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions
    II. <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 42(3):281\U305, 1975.<newblock>
    <newblock><hlink|10.1007/BF01608978|https://doi.org/10.1007/BF01608978>

    <bibitem*|51><label|bib-Mandelstam1975Soliton>S.<nbsp>Mandelstam.
    <newblock>Soliton operators for the quantized Sine--Gordon equation.
    <newblock><with|font-shape|italic|Physical Review D>, 11(10):3026\U3030,
    1975.<newblock> <newblock><hlink|10.1103/PhysRevD.11.3026|https://doi.org/10.1103/PhysRevD.11.3026>

    <bibitem*|52><label|bib-guerraEuclideanQuantumField1975>F.<nbsp>Guerra,
    L.<nbsp>Rosen<localize|, and >B.<nbsp>Simon. <newblock>The
    <math|P<around|(|\<varphi\>|)><rsub|2>> Euclidean Quantum Field Theory as
    Classical Statistical Mechanics. <newblock><with|font-shape|italic|Annals
    of Mathematics>, 101(1):111\U189, 1975.<newblock>
    <newblock><hlink|10.2307/1970988|https://doi.org/10.2307/1970988>

    <bibitem*|53><label|bib-GlimmJaffeSpencer1975Phases>J.<nbsp>Glimm,
    A.<nbsp>Jaffe<localize|, and >T.<nbsp>Spencer. <newblock>Phase
    transitions for <math|\<phi\><rsup|4><rsub|2>> quantum fields.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 45(3):203\U216, 1975.<newblock>
    <newblock><hlink|10.1007/BF01608328|https://doi.org/10.1007/BF01608328>

    <bibitem*|54><label|bib-Frohlich1975SineGordon>J.<nbsp>Fröhlich.
    <newblock>Quantized Sine--Gordon equation with a nonvanishing mass term
    in two space-time dimensions. <newblock><with|font-shape|italic|Physical
    Review Letters>, 34(13):833\U836, 1975.<newblock>
    <newblock><hlink|10.1103/PhysRevLett.34.833|https://doi.org/10.1103/PhysRevLett.34.833>

    <bibitem*|55><label|bib-Coleman1975SineGordonThirring>S.<nbsp>Coleman.
    <newblock>Quantum Sine--Gordon equation as the massive Thirring model.
    <newblock><with|font-shape|italic|Physical Review D>, 11(8):2088\U2097,
    1975.<newblock> <newblock><hlink|10.1103/PhysRevD.11.2088|https://doi.org/10.1103/PhysRevD.11.2088>

    <bibitem*|56><bib-year-section|1974><label|bib-Wilson1974Confinement>K.<nbsp>G.<nbsp>Wilson.
    <newblock>Confinement of quarks. <newblock><with|font-shape|italic|Physical
    Review D>, 10(8):2445\U2459, 1974.<newblock>
    <newblock><hlink|10.1103/PhysRevD.10.2445|https://doi.org/10.1103/PhysRevD.10.2445>

    <bibitem*|57><label|bib-Simon1974>B.<nbsp>Simon.
    <newblock><with|font-shape|italic|The
    <math|P<around|(|\<phi\>|)><rsub|2>> Euclidean (Quantum) Field Theory>.
    <newblock>Princeton University Press, 1974.<newblock>
    <newblock><slink|https://www.jstor.org/stable/j.ctt13x16st>

    <bibitem*|58><label|bib-GlimmJaffeSpencer1974>J.<nbsp>Glimm,
    A.<nbsp>Jaffe<localize|, and >T.<nbsp>Spencer. <newblock>The Wightman
    axioms and particle structure in the <math|P<around|(|\<phi\>|)><rsub|2>>
    quantum field model. <newblock><with|font-shape|italic|Annals of
    Mathematics>, 100(3):585\U632, 1974.<newblock>
    <newblock><hlink|10.2307/1970959|https://doi.org/10.2307/1970959>

    <bibitem*|59><label|bib-AlbeverioHoeghKrohn1974>S.<nbsp>Albeverio<localize|
    and >R.<nbsp>Høegh-Krohn. <newblock>The Wightman axioms and the mass gap
    for strong interactions of exponential type in two-dimensional
    space-time. <newblock><with|font-shape|italic|Journal of Functional
    Analysis>, 16(1):39\U82, 1974.<newblock>
    <newblock><hlink|10.1016/0022-1236(74)90070-6|https://doi.org/10.1016/0022-1236(74)90070-6>

    <bibitem*|60><bib-year-section|1973><label|bib-OsterwalderSchrader1973>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 31:83\U112, 1973.<newblock>
    <newblock><hlink|10.1007/BF01645738|https://doi.org/10.1007/BF01645738>

    <bibitem*|61><label|bib-NelsonConstruction1973>E.<nbsp>Nelson.
    <newblock>Construction of quantum fields from Markoff fields.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    12(1):97\U112, 1973.<newblock> <newblock><hlink|10.1016/0022-1236(73)90091-8|https://doi.org/10.1016/0022-1236(73)90091-8>

    <bibitem*|62><bib-year-section|1971><label|bib-LowensteinSwieca1971>J.<nbsp>H.<nbsp>Lowenstein<localize|
    and >J.<nbsp>A.<nbsp>Swieca. <newblock>Quantum electrodynamics in two
    dimensions. <newblock><with|font-shape|italic|Annals of Physics>,
    68(1):172\U195, 1971.<newblock> <newblock><hlink|10.1016/0003-4916(71)90246-6|https://doi.org/10.1016/0003-4916(71)90246-6>

    <bibitem*|63><bib-year-section|1969><label|bib-symanzik>K.<nbsp>Symanzik.
    <newblock>Euclidean quantum field theory. <newblock><localize|In
    >R.<nbsp>Jost<localize|, editor>, <with|font-shape|italic|Local Quantum
    Theory>, <localize|volume><nbsp>45<localize| of
    ><with|font-shape|italic|Proceedings of the International School of
    Physics Enrico Fermi>, <localize|pages >152\U226. Academic Press, New
    York, 1969.<newblock> <newblock><slink|https://inspirehep.net/literature/1092226>

    <bibitem*|64><bib-year-section|1968><label|bib-GlimmJaffe1968Phi42>J.<nbsp>Glimm<localize|
    and >A.<nbsp>Jaffe. <newblock>A <math|\<lambda\>*\<phi\><rsup|4>> quantum
    field theory without cutoffs. I. <newblock><with|font-shape|italic|Physical
    Review>, 176(5):1945\U1951, 1968.<newblock>
    <newblock><hlink|10.1103/PhysRev.176.1945|https://doi.org/10.1103/PhysRev.176.1945>

    <bibitem*|65><bib-year-section|1962><label|bib-Schwinger1962GaugeMassII>J.<nbsp>Schwinger.
    <newblock>Gauge invariance and mass. II.
    <newblock><with|font-shape|italic|Physical Review>, 128(5):2425\U2429,
    1962.<newblock> <newblock><hlink|10.1103/PhysRev.128.2425|https://doi.org/10.1103/PhysRev.128.2425>

    <bibitem*|66><bib-year-section|1944><label|bib-Onsager1944Ising>L.<nbsp>Onsager.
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
    <associate|bib-GuillarmouKupiainenRhodesVargas2020|<tuple|1|?>>
    <associate|bib-duchConstructionGrossNeveuModel2024|<tuple|2|?>>
    <associate|bib-BauerschmidtWebb2024Coleman|<tuple|3|?>>
    <associate|bib-Dedushenko2023|<tuple|4|?>>
    <associate|bib-Dimock2022QEDStability|<tuple|5|?>>
    <associate|bib-Dimock2022QEDOverview|<tuple|6|?>>
    <associate|bib-chandraPhaseTransitionsPhi2022|<tuple|7|?>>
    <associate|bib-GuillarmouKupiainenRhodesVargas2021|<tuple|8|?>>
    <associate|bib-GubinelliHofmanova2021|<tuple|9|?>>
    <associate|bib-BahnsFredenhagenRejzner2021|<tuple|10|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|11|?>>
    <associate|bib-KupiainenRhodesVargas2020|<tuple|12|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|13|?>>
    <associate|bib-DavidKupiainenRhodesVargas2016|<tuple|14|?>>
    <associate|bib-ChelkakHonglerIzyurov2015|<tuple|15|?>>
    <associate|bib-CadamuroTanimoto2015|<tuple|16|?>>
    <associate|bib-Hairer2014|<tuple|17|?>>
    <associate|bib-Dimock2014BalabanIII|<tuple|18|?>>
    <associate|bib-Dimock2013BalabanII|<tuple|19|?>>
    <associate|bib-Dimock2013BalabanI|<tuple|20|?>>
    <associate|bib-summers_perspective_2012|<tuple|21|?>>
    <associate|bib-BenfattoFalcoMastropietro2009|<tuple|22|?>>
    <associate|bib-Lechner2008|<tuple|23|?>>
    <associate|bib-BenfattoFalcoMastropietro2007|<tuple|24|?>>
    <associate|bib-DimockHurd2000SineGordon|<tuple|25|?>>
    <associate|bib-AshtekarEtAl1997YM2|<tuple|26|?>>
    <associate|bib-MagnenRivasseauSeneor1993YM4|<tuple|27|?>>
    <associate|bib-DimockHurd1993SineGordon|<tuple|28|?>>
    <associate|bib-Rivasseau_book|<tuple|29|?>>
    <associate|bib-Balaban1989LargeFieldsII|<tuple|30|?>>
    <associate|bib-Balaban1989LargeFieldsI|<tuple|31|?>>
    <associate|bib-Balaban1988RGClusters|<tuple|32|?>>
    <associate|bib-Balaban1988ConvergentExpansions|<tuple|33|?>>
    <associate|bib-GlimmJaffe1987|<tuple|34|?>>
    <associate|bib-Balaban1987RGSmallFields|<tuple|35|?>>
    <associate|bib-FeldmanMagnenRivasseauSeneor1986|<tuple|36|?>>
    <associate|bib-Balaban1985UVStability3D|<tuple|37|?>>
    <associate|bib-Balaban1985BackgroundFields|<tuple|38|?>>
    <associate|bib-Balaban1985Averaging|<tuple|39|?>>
    <associate|bib-Seiler1982GaugeTheories|<tuple|40|?>>
    <associate|bib-Ruijsenaars1982Federbush|<tuple|41|?>>
    <associate|bib-BrydgesFrohlichSeiler1981Higgs|<tuple|42|?>>
    <associate|bib-ZamolodchikovZamolodchikov1979|<tuple|43|?>>
    <associate|bib-OsterwalderSeiler1978LatticeGauge|<tuple|44|?>>
    <associate|bib-MagnenSeneor1977|<tuple|45|?>>
    <associate|bib-MagnenSeneor1976Yukawa|<tuple|46|?>>
    <associate|bib-FrohlichSimonSpencer1976Infrared|<tuple|47|?>>
    <associate|bib-FrohlichSeiler1976ThirringSchwinger|<tuple|48|?>>
    <associate|bib-FeldmanOsterwalder1976|<tuple|49|?>>
    <associate|bib-OsterwalderSchrader1975|<tuple|50|?>>
    <associate|bib-Mandelstam1975Soliton|<tuple|51|?>>
    <associate|bib-guerraEuclideanQuantumField1975|<tuple|52|?>>
    <associate|bib-GlimmJaffeSpencer1975Phases|<tuple|53|?>>
    <associate|bib-Frohlich1975SineGordon|<tuple|54|?>>
    <associate|bib-Coleman1975SineGordonThirring|<tuple|55|?>>
    <associate|bib-Wilson1974Confinement|<tuple|56|?>>
    <associate|bib-Simon1974|<tuple|57|?>>
    <associate|bib-GlimmJaffeSpencer1974|<tuple|58|?>>
    <associate|bib-AlbeverioHoeghKrohn1974|<tuple|59|?>>
    <associate|bib-OsterwalderSchrader1973|<tuple|60|?>>
    <associate|bib-NelsonConstruction1973|<tuple|61|?>>
    <associate|bib-LowensteinSwieca1971|<tuple|62|?>>
    <associate|bib-symanzik|<tuple|63|?>>
    <associate|bib-GlimmJaffe1968Phi42|<tuple|64|?>>
    <associate|bib-Schwinger1962GaugeMassII|<tuple|65|?>>
    <associate|bib-Onsager1944Ising|<tuple|66|?>>
  </collection>
</references>