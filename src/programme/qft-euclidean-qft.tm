<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|notes-meta>>

<\body>
  <notes-header>

  <html-div-class|sf-wide-banner|<image|../../resources/stochfields-qft-eqft-hero.png|48em|||>>

  <chapter*|From Euclidean random fields to quantum fields>

  <notes-abstract|A guided discussion of Wick rotation, Osterwalder--Schrader
  positivity, Nelson's Markov fields, and Segal's sewing viewpoint, placed
  within the still-open problem of defining quantum field theory. The aim is
  to explain how probability, locality, geometry, and reconstruction fit
  together -- and where this picture ceases to be literal.>

  <html-div-class|sf-callout|<with|font-series|bold|Audience and route.> This
  page assumes basic probability and functional analysis, but no prior
  knowledge of axiomatic quantum field theory. For the constructive dynamics,
  continue with <notes-link|stochastic quantisation|stochastic-quantisation.tm>
  and then <notes-link|Wilson--Ito diffusions|wilson-ito.tm>.>

  <html-div-class|sf-wide-lede|A Euclidean quantum field is often easier to
  construct than its Lorentzian counterpart: elliptic operators replace
  hyperbolic evolution, and fields can sometimes be realised as random
  distributions. But a probability measure on distributions is not yet a
  quantum theory. Reflection positivity supplies the Hilbert space and
  positive energy; a Markov property expresses locality across spatial
  boundaries; and sewing turns that same boundary locality into composition.
  This gives a powerful definition-shaped framework for positive bosonic
  theories, but not a universal definition of QFT.>

  <html-div-class|sf-slide-figure|<image|../../resources/qft-eqft/wick-os-bridge.svg|48em|||><html-div-class|sf-slide-caption|Two
  descriptions of one theory. Analytic continuation sends suitable Lorentzian
  vacuum correlations to Euclidean Schwinger functions; Osterwalder--Schrader
  reconstruction returns a Hilbert-space theory when the Euclidean data
  satisfy the required axioms.>>

  <section*|Two signatures, two useful languages>

  A relativistic quantum field theory is usually presented through a Hilbert
  space, a vacuum vector, operator-valued distributions, a unitary action of
  the Poincar\<#00E9\> group, positive energy, and commutation at spacelike
  separation. Its correlation functions are boundary values of analytic
  functions, not ordinary functions of real time <cite|Wightman1956>.

  In Euclidean signature one studies Schwinger functions or, when a genuine
  measure exists, a random distribution <math|\<varphi\>> on Euclidean space.
  Rotations replace boosts and elliptic analysis replaces real-time
  evolution. The Euclidean picture is especially well suited to Gaussian
  measures, Gibbs perturbations, stochastic PDEs, and renormalisation.

  <html-div-class|sf-message-grid|<html-div-class|sf-message-card|<html-div-class|sf-message-number|LORENTZIAN><with|font-series|bold|States
  and observables><new-line>Probabilities arise from inner products in a
  Hilbert space; time evolution is unitary.><html-div-class|sf-message-card|<html-div-class|sf-message-number|EUCLIDEAN><with|font-series|bold|Random
  fields and correlations><new-line>One studies a law on distributions and
  expectations of products of smeared fields.><html-div-class|sf-message-card|<html-div-class|sf-message-number|THE
  BRIDGE><with|font-series|bold|Analytic continuation><new-line>Ordered
  vacuum correlations continue to imaginary time and become Schwinger
  functions.><html-div-class|sf-message-card|<html-div-class|sf-message-number|THE
  TEST><with|font-series|bold|Osterwalder--Schrader (OS)
  axioms><new-line>Euclidean invariance, symmetry, regularity, and reflection
  positivity make reconstruction possible.>>

  The slogan ``replace <math|t> by <math|-i*\<tau\>>'' is useful, but it is
  not a definition. Quantum fields are distributions with singularities, so
  the continuation must be made in domains where the correlation functions
  are analytic and their boundary values are controlled. The
  Osterwalder--Schrader theorems give precise hypotheses under which this
  passage can be reversed <cite|OsterwalderSchrader1973|OsterwalderSchrader1975>.

  <section*|Reflection positivity builds the physical Hilbert space>

  Choose one Euclidean coordinate <math|\<tau\>> to play the role of time,
  and let <math|\<theta\><around|(|\<tau\>,x|)>=<around|(|-\<tau\>,x|)>>
  reflect it at the hyperplane <math|\<tau\>=0>. If <math|F> and <math|G>
  depend only on the field in the positive-time half-space, define

  <html-div-class|sf-wide-equation|<\equation*>
    <around|\<langle\>|F,G|\<rangle\>><rsub|OS>
    =\<bbb-E\><rsub|\<mu\>><around|[|<wide|F<around|(|\<theta\>\<varphi\>|)>|\<bar\>>
    G<around|(|\<varphi\>|)>|]>.
  </equation*>>

  Reflection positivity is the requirement
  <math|<around|\<langle\>|F,F|\<rangle\>><rsub|OS>\<geqslant\>0>. It is
  surprising because the formula begins with an ordinary Euclidean
  expectation and ends as a candidate quantum inner product. After
  quotienting by the zero-length vectors and completing, one obtains the
  physical Hilbert space. Positive Euclidean-time translations induce a
  contraction semigroup <math|e<rsup|-\<tau\>H>>, hence a non-negative
  Hamiltonian <math|H>. The constant observable gives the vacuum.

  <html-div-class|sf-slide-figure|<image|../../resources/qft-eqft/os-positivity.svg|48em|||><html-div-class|sf-slide-caption|Reflection
  turns a positive-time observable into its mirror partner. Positivity of the
  resulting pairing is exactly what allows Euclidean expectations to become
  quantum inner products.>>

  Reflection positivity is indispensable, but it is not the whole OS theorem.
  Euclidean covariance, permutation symmetry, suitable regularity and growth,
  and usually a clustering condition are also needed. Under these hypotheses,
  reconstruction produces Wightman distributions with positive energy and
  relativistic locality. A positive Euclidean measure by itself does not
  guarantee this outcome.

  <section*|The Markov field hidden in local Euclidean models>

  The second structure is spatial rather than spectral. For an open region
  <math|U>, let <math|\<cal-F\><around|(|U|)>> denote the information
  generated by fields smeared inside <math|U>. A Markov random field has the
  screening property: once the field along the boundary is known, the
  interior and exterior contain no further information about each other. One
  convenient form is

  <html-div-class|sf-wide-equation|<\equation*>
    \<bbb-E\><around|[|A\<mid\>\<cal-F\><around|(|U<rsup|c>|)>|]>
    =\<bbb-E\><around|[|A\<mid\>\<cal-F\><around|(|\<partial\>U|)>|]>,
    <space|1em>A\<in\>\<cal-F\><around|(|U|)>.
  </equation*>>

  Since continuum fields are distributions, ``the field on the boundary''
  requires care. It is normally encoded by the germ sigma-algebra obtained
  from arbitrarily small neighbourhoods of the boundary, or by an appropriate
  trace when one exists.

  This is a <with|font-shape|italic|spatial> Markov property. It does not say
  that correlations have finite range, nor that values at distinct points are
  independent. Massless fields can have long-range correlations. The claim is
  instead that a separating hypersurface is a sufficient interface: after
  conditioning on its germ, information cannot pass directly from the inside
  to the outside.

  <subsection*|The local specification is the theory>

  A useful way to make the slogan precise is to replace one formal global
  path integral by a family of conditional probability kernels

  <html-div-class|sf-wide-equation|<\equation*>
    K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<psi\><rsub|\<partial\>U>|)>,
    <space|1em>\<mu\><around|(|d*\<varphi\><rsub|U>\<mid\>\<cal-F\><around|(|U<rsup|c>|)>|)>
    =K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<varphi\><rsub|\<partial\>U>|)>.
  </equation*>>

  The kernel <math|K<rsub|U>> says how to sample the field in <math|U> when
  the boundary datum is fixed. For a local Gibbs model it is suggested
  formally by

  <html-div-class|sf-wide-equation|<\equation*>
    K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<psi\>|)>
    \<propto\>exp<around|(|-S<rsub|U><around|(|\<varphi\><rsub|U>;\<psi\>|)>|)>
    \<cal-D\>\<varphi\><rsub|U>.
  </equation*>>

  More important than this mnemonic formula are two consistency rules. If
  <math|V\<subset\>U>, resampling <math|V> with <math|K<rsub|V>> must leave
  the law <math|K<rsub|U>> unchanged; symbolically
  <math|K<rsub|U>K<rsub|V>=K<rsub|U>>. If two regions are glued along a
  common boundary, their conditional kernels are composed by integrating over
  the common boundary field. These are the continuum analogues of the
  Dobrushin--Lanford--Ruelle consistency equations for Gibbs fields.

  <html-div-class|sf-slide-figure|<image|../../resources/qft-eqft/markov-specification.svg|48em|||><html-div-class|sf-slide-caption|A
  Markov field is not merely a measure with a locality slogan. It is a
  compatible system of conditional laws for all regions. Restriction,
  resampling, and gluing have to agree.>>

  The Gaussian free field is the model example. If its precision operator is
  local, such as <math|-\<Delta\>+m<rsup|2>>, then inside a domain it splits
  into

  <html-div-class|sf-wide-equation|<\equation*>
    \<varphi\><rsub|U>=\<varphi\><rsub|U><rsup|0> +<text|harmonic extension
    of the boundary data>,
  </equation*>>

  where the zero-boundary field <math|\<varphi\><rsub|U><rsup|0>> is
  independent of the exterior. Local Gibbs interactions suggest the same
  domain-by-domain structure: condition on the boundary, then sample the
  interior with the induced boundary condition. At a continuum limit this
  statement is a theorem to prove, not an automatic consequence of having a
  formal local action. Renormalised composite fields, boundary counterterms,
  and the topology in which cutoffs are removed all matter. In this sense,
  establishing the Markov specification is part of constructing the theory,
  not decoration added afterwards.

  <section*|Nelson: boundaries screen>

  Nelson made this point foundational. In his construction of quantum fields
  from ``Markoff fields'' (the spelling used in the original papers),
  Euclidean locality is formulated as conditional independence across
  separating hypersurfaces <cite|NelsonConstruction1973|NelsonFree1973>. For
  a reflection-invariant field that is Markov across <math|\<tau\>=0>,
  conditioning on the boundary turns the OS quadratic form schematically into
  a square,

  <html-div-class|sf-wide-equation|<\equation*>
    <around|\<langle\>|F,F|\<rangle\>><rsub|OS>
    =\<bbb-E\><around|[|<around*|\||\<bbb-E\><around|[|F\<mid\>\<cal-F\><rsub|0>|]>|\|><rsup|2>|]>
    \<geqslant\>0.
  </equation*>>

  Thus a Markov property can explain reflection positivity. The implication
  is not an equivalence: Nelson's full spatial Markov property is stronger,
  and it has to be established separately for an interacting continuum model.
  Dimock gives a particularly clear geometric treatment, proving the Nelson
  property for the massive free field on a compact manifold and using it for
  reflection positivity and, in two dimensions, sewing <cite|Dimock2004>.

  <html-div-class|sf-slide-figure|<image|../../resources/qft-eqft/markov-segal-gluing.svg|48em|||><html-div-class|sf-slide-caption|The
  same cut has two readings. In probability, the boundary screens inside from
  outside. In Segal's geometric language, the boundary carries a state space
  and integration over boundary data composes amplitudes.>>

  <section*|Segal: cutting and gluing is composition>

  Segal's geometric formulation, especially transparent in two-dimensional
  conformal field theory, assigns a state space
  <math|\<cal-H\><rsub|\<Sigma\>>> to a boundary <math|\<Sigma\>> and an
  amplitude or operator <math|Z<around|(|M|)>> to a Euclidean bordism
  <math|M>. If two bordisms are glued along their common boundary, then

  <html-div-class|sf-wide-equation|<\equation*>
    Z<around|(|M<rsub|2>\<circ\><rsub|\<Sigma\>>M<rsub|1>|)>
    =Z<around|(|M<rsub|2>|)>Z<around|(|M<rsub|1>|)>.
  </equation*>>

  Probabilistically, this is the tower property of conditional expectation:
  condition on the boundary field <math|\<psi\>>, multiply the two
  conditional amplitudes, and integrate over <math|\<psi\>>. Reflection
  becomes the adjoint operation, and a Euclidean cylinder of length
  <math|\<tau\>> becomes the semigroup <math|e<rsup|-\<tau\>H>>. Segal's
  point of view packages locality as a rule for composition
  <cite|Segal1970|Segal2004>.

  <html-div-class|sf-connection-grid|<html-div-class|sf-connection-card|<with|font-series|bold|Cut><new-line>Choose
  a separating hypersurface <math|\<Sigma\>>.><html-div-class|sf-connection-card|<with|font-series|bold|Condition><new-line>The
  boundary field is the interface variable.><html-div-class|sf-connection-card|<with|font-series|bold|Glue><new-line>Integrate
  the two conditional kernels over boundary
  data.><html-div-class|sf-connection-card|<with|font-series|bold|Compose><new-line>The
  resulting amplitudes multiply as operators.>>

  This is not a claim that an ordinary QFT is topological. The amplitude can
  depend on the metric, conformal structure, couplings, and boundary
  parametrisations. The important principle is locality under cutting and
  gluing, not independence from geometry.

  <section*|Worked example: the free massive scalar field>

  Let <math|\<mu\>> be the centred Gaussian field on <math|\<bbb-R\><rsup|d>>
  with covariance <math|C=<around|(|-\<Delta\>+m<rsup|2>|)><rsup|-1>>. In
  Euclidean time its two-point function can be written

  <html-div-class|sf-wide-equation|<\equation*>
    C<around|(|\<tau\>,x|)>=\<int\><rsub|\<bbb-R\><rsup|d-1>>
    <frac|e<rsup|i*p\<cdot\>x>e<rsup|-\<omega\><rsub|p>|\<tau\>||>|2\<omega\><rsub|p>>
    <frac|d*p|<around|(|2\<pi\>|)><rsup|d-1>>,<space|1em>
    \<omega\><rsub|p>=<sqrt|<around*|\||p|\|><rsup|2>+m<rsup|2>>.
  </equation*>>

  Three features are visible in this one formula. The local precision
  operator gives the domain Markov property. Reflection replaces a time
  difference by a sum, producing a positive kernel. Finally,
  <math|e<rsup|-\<omega\><rsub|p>\<tau\>>> is the one-particle Euclidean
  semigroup; reconstruction identifies the one-particle Hamiltonian as
  <math|<sqrt|-\<Delta\><rsub|x>+m<rsup|2>>> and then passes to bosonic Fock
  space. The standard constructive accounts develop this example and its
  interacting two-dimensional descendants in detail
  <cite|Simon1974|GlimmJaffe1987>.

  <section*|Why a mathematical definition of QFT is still open>

  <hlink|Dedushenko's survey of seven decades of
  axiomatics|https://arxiv.org/abs/2203.08053> reaches a deliberately sober
  conclusion: no presently available system covers every object that
  physicists treat as a quantum field theory <cite|Dedushenko2023>. This does
  not mean that existing definitions are unsuccessful. Each isolates a
  different part of the structure with exceptional precision.

  <html-div-class|sf-message-grid|<html-div-class|sf-message-card|<html-div-class|sf-message-number|WIGHTMAN
  / OS><with|font-series|bold|Fields and correlators><new-line>Distributional
  fields, covariance, spectrum, locality, positivity, and analytic
  reconstruction. Strongest when pointlike fields and flat-space symmetries
  are available.><html-div-class|sf-message-card|<html-div-class|sf-message-number|ALGEBRAIC
  QFT><with|font-series|bold|Local observables><new-line>Nets of observable
  algebras foreground causal locality and can work without choosing fields or
  a vacuum first. Gauge and topological sectors motivate homotopical
  refinements.><html-div-class|sf-message-card|<html-div-class|sf-message-number|SEGAL
  / FUNCTORIAL><with|font-series|bold|Boundaries and composition><new-line>A
  field theory assigns state spaces and amplitudes compatibly with bordism
  gluing. Non-compact slices, renormalisation ambiguities, corners, and
  defects require extra care.><html-div-class|sf-message-card|<html-div-class|sf-message-number|FACTORIZATION
  / PERTURBATIVE><with|font-series|bold|Local observables and
  OPE><new-line>Local products, renormalisation, and gauge symmetry can be
  organised very effectively, often as formal or derived algebraic data
  rather than a non-perturbative probability measure.>>

  It helps first to separate three questions that are often conflated: what
  data constitute a QFT; which axioms those data must satisfy; and how a
  non-trivial example is constructed as a renormalised continuum limit.
  Reconstruction theorems relate some sets of data, but do not construct the
  interacting models. Constructive and lattice methods build examples or
  regulators, but the existence of a cutoff model does not by itself produce
  the intended continuum QFT.

  The mismatch between definitions is structural. A formulation broad enough
  to include curved backgrounds may lack a preferred vacuum or Euclidean
  continuation. A formulation built from Hilbert spaces on boundaries becomes
  awkward on non-compact slices. Ordinary local nets may miss topological
  gauge sectors; closed-manifold partition functions can have
  background-counterterm ambiguities; and extended operators, defects,
  corners, non-Lorentzian models, and exotic non-local theories stretch the
  classical axioms in different directions. The problem is therefore not to
  choose a winner from a list, but to understand how these rigorous
  interfaces fit together.

  <section*|Where the Markov-field viewpoint fits>

  The Markov viewpoint occupies a particularly coherent Euclidean corner of
  this landscape. It starts with <with|font-shape|italic|regional data> and
  asks for compatibility under cutting. In positive bosonic models the data
  are literal conditional probability kernels. Nelson's construction adds
  reflection and Euclidean covariance; OS reconstruction then produces a
  Hilbert space, a vacuum, positive energy, and Lorentzian correlation
  functions. Segal's language retains the same cut-and-glue architecture
  after replacing conditional kernels by vectors, operators, or amplitudes.

  <html-div-class|sf-wide-principle|<html-div-class|sf-wide-principle-part|<html-div-class|sf-wide-principle-label|WHAT
  IS LITERAL><with|font-series|bold|Positive bosonic Euclidean
  models><new-line>A probability measure, boundary germ sigma-algebras,
  conditional independence, compatible local kernels, and -- when separately
  verified -- reflection positivity.><html-div-class|sf-wide-principle-part|<html-div-class|sf-wide-principle-label|WHAT
  GENERALISES><with|font-series|bold|Broader quantum field
  theories><new-line>The durable content is locality through interfaces and
  coherent gluing. The interface may carry an algebra, a graded or derived
  object, or a state space rather than an ordinary random boundary value.>>

  This distinction prevents two opposite mistakes. It is too weak to say only
  that a Euclidean action is local: a continuum field theory must actually
  provide compatible conditional data after renormalisation. It is too strong
  to demand an honest positive probability measure from every QFT: fermionic
  integrals, gauge redundancy, theta terms, anomalies, and complex weights
  require algebraic, graded, quotient, or homotopical replacements.

  <subsection*|A definition-shaped package>

  For the part of QFT addressed by StochFields, one can organise the desired
  structure in four layers. This is a research architecture, not a claim of a
  universal axiom system.

  <html-div-class|sf-connection-grid|<html-div-class|sf-connection-card|<with|font-series|bold|1.
  Regional field data><new-line>For every Euclidean region, specify random
  distributions or local observables and their boundary
  conditions.><html-div-class|sf-connection-card|<with|font-series|bold|2.
  Markov compatibility><new-line>Require restriction, conditioning,
  resampling, and gluing to agree for nested and adjacent
  regions.><html-div-class|sf-connection-card|<with|font-series|bold|3.
  Reflection structure><new-line>Choose a time reflection and prove OS
  positivity, regularity, covariance, and clustering at the continuum
  level.><html-div-class|sf-connection-card|<with|font-series|bold|4.
  Reconstruction and scale coherence><new-line>Recover the Lorentzian theory
  while controlling renormalisation, observables, and the compatibility of
  descriptions across scales.>>

  The conceptual chain is therefore

  <html-div-class|sf-wide-equation|<\equation*>
    <text|local Euclidean data>\<longrightarrow\><text|Markov specification>
    \<longrightarrow\><text|OS-positive reflection>
    \<longrightarrow\><text|Lorentzian reconstruction>.
  </equation*>>

  Every arrow carries hypotheses, and none should be read as an automatic
  equivalence. The merit of the chain is that it turns the vague phrase
  ``Euclidean path integral'' into a sequence of mathematical tasks that can
  be attacked separately.

  <section*|What the viewpoint does -- and does not -- claim>

  <html-div-class|sf-status-grid|<html-div-class|sf-status-card
  sf-status-rigorous|<html-div-class|sf-status-label|THE STRUCTURAL
  PICTURE><\itemize>
    <item>OS positivity converts Euclidean correlations into a quantum inner
    product and positive-energy evolution.

    <item>A domain Markov property makes spatial locality probabilistic.

    <item>Conditional independence turns cutting and gluing into operator
    composition.

    <item>Local Gaussian and Gibbs models are the natural testing ground.

    <item>Compatible conditional kernels give a concrete meaning to locality
    before reconstruction.
  </itemize>><html-div-class|sf-status-card
  sf-status-programmatic|<html-div-class|sf-status-label|QUALIFICATIONS><\itemize>
    <item>A positive measure need not be reflection positive.

    <item>Reflection positivity does not imply the full spatial Markov
    property.

    <item>Gauge fixing, fermions, and complex weights require modified
    notions of positivity or probability.

    <item>Continuum locality and reconstruction must survive renormalisation
    and removal of cutoffs.

    <item>The Markov-measure formulation is one rigorous chart on QFT, not a
    definition covering every gauge, fermionic, conformal, or exotic theory.
  </itemize>>>

  <html-div-class|sf-wide-closing|<with|font-series|bold|A practical test for
  a construction.> Ask what data live on a region and its boundary, how those
  data compose when regions are glued, which positivity statement produces a
  Hilbert space, and what survives removal of the cutoff. This checklist
  keeps probabilistic locality, functorial composition, and quantum
  reconstruction distinct while showing exactly where they have to meet.>

  <section*|A short reading path>

  Start with the two Osterwalder--Schrader papers for reconstruction
  <cite|OsterwalderSchrader1973|OsterwalderSchrader1975>. Read Nelson's two
  1973 papers for the Markov-field formulation
  <cite|NelsonConstruction1973|NelsonFree1973>, then Dimock for the clean
  passage from Markov property to reflection positivity and sewing on
  manifolds <cite|Dimock2004>. Segal provides the geometric language of
  boundary state spaces and composition <cite|Segal2004>. Simon and
  Glimm--Jaffe are broad constructive references
  <cite|Simon1974|GlimmJaffe1987>. Dedushenko's survey is a concise map of
  Wightman and OS axioms, constructive and algebraic QFT, factorization
  algebras, functorial field theory, and the reasons no single framework yet
  counts as a universal definition <cite|Dedushenko2023>.

  For the way these structures enter the StochFields programme, continue with
  the <notes-link|stochastic-quantisation review|stochastic-quantisation.tm>
  and the <notes-link|Wilson--Ito guide|wilson-ito.tm>.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|11>
    <bibitem*|1><bib-year-section|2023><label|bib-Dedushenko2023>M.<nbsp>Dedushenko.
    <newblock>Snowmass white paper: the quest to define QFT.
    <newblock><with|font-shape|italic|International Journal of Modern Physics
    A>, 38(4\U5):2330002, 2023.<newblock>
    <newblock><hlink|10.1142/S0217751X23300028|https://doi.org/10.1142/S0217751X23300028>

    <bibitem*|2><bib-year-section|2004><label|bib-Segal2004>G.<nbsp>Segal.
    <newblock>The definition of conformal field theory.
    <newblock><localize|In >U.<nbsp>Tillmann<localize|, editor>,
    <with|font-shape|italic|Topology, Geometry and Quantum Field Theory>,
    <localize|volume> 308<localize| of ><with|font-shape|italic|London
    Mathematical Society Lecture Note Series>, <localize|pages >421\U577.
    Cambridge University Press, 2004.<newblock>
    <newblock><hlink|10.1017/CBO9780511526398.019|https://doi.org/10.1017/CBO9780511526398.019>

    <bibitem*|3><label|bib-Dimock2004>J.<nbsp>Dimock. <newblock>Markov
    quantum fields on a manifold. <newblock><with|font-shape|italic|Reviews
    in Mathematical Physics>, 16(2):243\U255, 2004.<newblock>
    <newblock><hlink|10.1142/S0129055X04001947|https://doi.org/10.1142/S0129055X04001947>

    <bibitem*|4><bib-year-section|1987><label|bib-GlimmJaffe1987>J.<nbsp>Glimm<localize|
    and >A.<nbsp>Jaffe. <newblock><with|font-shape|italic|Quantum Physics: A
    Functional Integral Point of View>. <newblock>Springer, 2<localize|
    edition>, 1987.<newblock> <newblock><hlink|10.1007/978-1-4612-4728-9|https://doi.org/10.1007/978-1-4612-4728-9>

    <bibitem*|5><bib-year-section|1975><label|bib-OsterwalderSchrader1975>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions
    II. <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 42(3):281\U305, 1975.<newblock>
    <newblock><hlink|10.1007/BF01608978|https://doi.org/10.1007/BF01608978>

    <bibitem*|6><bib-year-section|1974><label|bib-Simon1974>B.<nbsp>Simon.
    <newblock><with|font-shape|italic|The
    <math|P<around|(|\<phi\>|)><rsub|2>> Euclidean (Quantum) Field Theory>.
    <newblock>Princeton University Press, 1974.<newblock>
    <newblock><slink|https://www.jstor.org/stable/j.ctt13x16st>

    <bibitem*|7><bib-year-section|1973><label|bib-OsterwalderSchrader1973>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 31:83\U112, 1973.<newblock>
    <newblock><hlink|10.1007/BF01645738|https://doi.org/10.1007/BF01645738>

    <bibitem*|8><label|bib-NelsonFree1973>E.<nbsp>Nelson. <newblock>The free
    Markoff field. <newblock><with|font-shape|italic|Journal of Functional
    Analysis>, 12(2):211\U227, 1973.<newblock>
    <newblock><hlink|10.1016/0022-1236(73)90025-6|https://doi.org/10.1016/0022-1236(73)90025-6>

    <bibitem*|9><label|bib-NelsonConstruction1973>E.<nbsp>Nelson.
    <newblock>Construction of quantum fields from Markoff fields.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    12(1):97\U112, 1973.<newblock> <newblock><hlink|10.1016/0022-1236(73)90091-8|https://doi.org/10.1016/0022-1236(73)90091-8>

    <bibitem*|10><bib-year-section|1970><label|bib-Segal1970>I.<nbsp>E.<nbsp>Segal.
    <newblock>Construction of non-linear local quantum processes. I.
    <newblock><with|font-shape|italic|Annals of Mathematics>, 92(3):462\U481,
    1970.<newblock> <newblock><hlink|10.2307/1970628|https://doi.org/10.2307/1970628>

    <bibitem*|11><bib-year-section|1956><label|bib-Wightman1956>A.<nbsp>S.<nbsp>Wightman.
    <newblock>Quantum field theory in terms of vacuum expectation values.
    <newblock><with|font-shape|italic|Physical Review>, 101(2):860\U866,
    1956.<newblock> <newblock><hlink|10.1103/PhysRev.101.860|https://doi.org/10.1103/PhysRev.101.860>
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
    <associate|bib-Dedushenko2023|<tuple|1|?>>
    <associate|bib-Segal2004|<tuple|2|?>>
    <associate|bib-Dimock2004|<tuple|3|?>>
    <associate|bib-GlimmJaffe1987|<tuple|4|?>>
    <associate|bib-OsterwalderSchrader1975|<tuple|5|?>>
    <associate|bib-Simon1974|<tuple|6|?>>
    <associate|bib-OsterwalderSchrader1973|<tuple|7|?>>
    <associate|bib-NelsonFree1973|<tuple|8|?>>
    <associate|bib-NelsonConstruction1973|<tuple|9|?>>
    <associate|bib-Segal1970|<tuple|10|?>>
    <associate|bib-Wightman1956|<tuple|11|?>>
  </collection>
</references>