<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|stochfields|notes-meta>>

<\body>
  <notes-header>

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-qft-eqft-hero.png|48em|||>>>

  <chapter*|From Euclidean random fields to quantum fields>

  <sf-review-date>

  <notes-abstract|How Euclidean random fields can give rise to quantum
  fields: analytic continuation, reflection positivity, spatial Markov
  properties, and the geometry of cutting and gluing.>

  <sf-wide-lede|Euclidean methods bring probability and elliptic analysis
  into quantum field theory. For some bosonic models, the field can be
  constructed as a random distribution. Recovering a quantum theory requires
  more: reflection positivity and the remaining reconstruction axioms connect
  Euclidean correlations to a Hilbert space and positive-energy evolution.
  Spatial Markov properties and sewing describe a related, but distinct,
  aspect of locality.>

  <sf-slide-figure|<sf-image-source|<sf-accessible-image|Euclidean random
  fields and Lorentzian quantum fields are connected by analytic continuation
  and Osterwalder-Schrader reconstruction; this requires positivity and
  regularity, not just a formal change of
  time.|<image|../../resources/qft-eqft/wick-os-bridge-artistic.png|48em|||>>|<sf-accessible-image|Euclidean
  random fields and Lorentzian quantum fields are connected by analytic
  continuation and Osterwalder-Schrader reconstruction; this requires
  positivity and regularity, not just a formal change of
  time.|<image|../../resources/qft-eqft/wick-os-bridge-artistic.svg|48em|||>>><sf-slide-caption|Two
  descriptions of one theory. Analytic continuation sends suitable Lorentzian
  vacuum correlations to Euclidean Schwinger functions; Osterwalder--Schrader
  reconstruction returns a Hilbert-space theory when the Euclidean data
  satisfy the required axioms.>>

  <sf-contents|<hlink|Two signatures, two useful languages|#reading-1>;
  <hlink|A brief historical route|#reading-2>; <hlink|Reflection positivity
  builds the physical Hilbert space|#reading-3>; <hlink|The Markov field
  hidden in local Euclidean models|#reading-4>; <hlink|Nelson: boundaries
  screen|#reading-5>; <hlink|Segal: cutting and gluing is
  composition|#reading-6>; <hlink|Worked example: the free massive scalar
  field|#reading-7>; <hlink|Why a mathematical definition of QFT is still
  open|#reading-8>; <hlink|Where the Markov-field viewpoint fits|#reading-9>>

  <section*|Two signatures, two useful languages>

  <label|reading-1>

  In the Wightman formulation, a relativistic quantum field theory consists
  of operator-valued distributions on a Hilbert space, a vacuum, and a
  unitary action of the Poincar\<#00E9\> group. Positive energy and
  commutation at spacelike separation constrain its vacuum correlations
  <cite|Wightman1956>. These are distributions; the spectral condition gives
  them analytic continuations whose boundary values recover real-time data.

  In Euclidean signature one studies Schwinger functions or, when a genuine
  measure exists, a random distribution <math|\<varphi\>> on Euclidean space.
  Rotations replace boosts and elliptic analysis replaces real-time
  evolution. The Euclidean picture is especially well suited to Gaussian
  measures, Gibbs perturbations, stochastic PDEs, and renormalisation.

  <sf-message-grid|<sf-message-card|<sf-message-number|LORENTZIAN><with|font-series|bold|States
  and observables><new-line>Probabilities arise from inner products in a
  Hilbert space; time evolution is unitary.><sf-message-card|<sf-message-number|EUCLIDEAN><with|font-series|bold|Random
  fields and correlations><new-line>One studies a law on distributions and
  expectations of products of smeared fields.><sf-message-card|<sf-message-number|THE
  BRIDGE><with|font-series|bold|Analytic continuation><new-line>Ordered
  vacuum correlations continue to imaginary time and become Schwinger
  functions.><sf-message-card|<sf-message-number|THE
  TEST><with|font-series|bold|Osterwalder--Schrader (OS)
  axioms><new-line>Euclidean invariance, symmetry, regularity, and reflection
  positivity make reconstruction possible.>>

  The slogan ``replace <math|t> by <math|-i*\<tau\>>'' is useful, but it is
  not a definition. Quantum fields are distributions with singularities, so
  the continuation must be made in domains where the correlation functions
  are analytic and their boundary values are controlled. The
  Osterwalder--Schrader theorems give precise hypotheses under which this
  passage can be reversed <cite|OsterwalderSchrader1973|OsterwalderSchrader1975>.

  <section*|A brief historical route>

  <label|reading-2>

  The axiomatic and constructive approaches developed together. Wightman's
  1956 formulation made the properties of quantum fields precise, while
  Euclidean methods recast construction in terms of measures and
  correlations. In 1973, Nelson formulated reconstruction through Markov
  fields, and Osterwalder and Schrader introduced conditions on Euclidean
  correlations that recover a relativistic theory; their second paper refined
  the reconstruction theorem in 1975 <cite|Wightman1956|NelsonConstruction1973|OsterwalderSchrader1973|OsterwalderSchrader1975>.

  Constructive work supplied interacting examples and the estimates needed to
  remove cutoffs <cite|Simon1974|GlimmJaffe1987>. Segal's formulation of
  conformal field theory brought a geometric emphasis: a theory assigns
  states and amplitudes to boundaries and surfaces, compatibly with gluing
  <cite|Segal2004>. These approaches ask complementary questions about
  existence, reconstruction, and locality.

  <section*|Reflection positivity builds the physical Hilbert space>

  <label|reading-3>

  Choose one Euclidean coordinate <math|\<tau\>> to play the role of time,
  and let <math|\<theta\><around|(|\<tau\>,x|)>=<around|(|-\<tau\>,x|)>>
  reflect it at the hyperplane <math|\<tau\>=0>. If <math|F> and <math|G>
  depend only on the field in the positive-time half-space, define

  <sf-wide-equation|<\equation*>
    <around|\<langle\>|F,G|\<rangle\>><rsub|OS>
    =\<bbb-E\><rsub|\<mu\>><around|[|<wide|F<around|(|\<theta\>\<varphi\>|)>|\<bar\>>
    G<around|(|\<varphi\>|)>|]>.
  </equation*>>

  Reflection positivity requires <math|<around|\<langle\>|F,F|\<rangle\>><rsub|OS>\<geqslant\>0>.
  Quotienting out the null vectors and completing gives a Hilbert space. With
  the other reconstruction hypotheses, positive Euclidean-time translations
  induce a contraction semigroup <math|e<rsup|-\<tau\>H>> with
  <math|H\<geqslant\>0>; the constant observable gives the vacuum. Thus a
  reflected Euclidean expectation becomes a quantum inner product.

  <sf-slide-figure|<sf-image-source|<sf-accessible-image|Reflect
  positive-time observables across the time-zero boundary. Their reflected
  expectation defines a positive semidefinite form; quotienting its null
  space and completing gives the physical Hilbert
  space.|<image|../../resources/qft-eqft/os-positivity-artistic.png|48em|||>>|<sf-accessible-image|Reflect
  positive-time observables across the time-zero boundary. Their reflected
  expectation defines a positive semidefinite form; quotienting its null
  space and completing gives the physical Hilbert
  space.|<image|../../resources/qft-eqft/os-positivity-artistic.svg|48em|||>>><sf-slide-caption|Reflection
  turns a positive-time observable into its mirror partner. Positivity of the
  resulting pairing is exactly what allows Euclidean expectations to become
  quantum inner products.>>

  Reflection positivity is only one reconstruction hypothesis. Euclidean
  covariance, symmetry, and suitable regularity and growth are also required.
  Clustering encodes uniqueness of the vacuum rather than the positivity of
  the Hilbert space itself. A positive probability measure need not satisfy
  reflection positivity, and neither condition alone establishes a
  relativistic quantum theory.

  <section*|The Markov field hidden in local Euclidean models>

  <label|reading-4>

  The second structure is spatial rather than spectral. For an open region
  <math|U>, let <math|\<cal-F\><around|(|U|)>> denote the information
  generated by fields smeared inside <math|U>. A Markov random field has the
  screening property: once the field along the boundary is known, the
  interior and exterior contain no further information about each other. One
  convenient form is

  <sf-wide-equation|<\equation*>
    \<bbb-E\><around|[|A\<mid\>\<cal-F\><around|(|U<rsup|c>|)>|]>
    =\<bbb-E\><around|[|A\<mid\>\<cal-F\><around|(|\<partial\>U|)>|]>,
    <space|1em>A\<in\>L<rsup|1><around|(|\<cal-F\><around|(|U|)>|)>.
  </equation*>>

  Since continuum fields are distributions, ``the field on the boundary''
  requires care. It is normally encoded by the germ sigma-algebra obtained
  from arbitrarily small neighbourhoods of the boundary, or by an appropriate
  trace when one exists.

  This is a spatial Markov property, not finite-range dependence.
  Correlations can persist over long distances; the boundary screens the two
  sides only after conditioning.

  <subsection*|Local specifications and boundary conditions>

  Conditional probability kernels make this regional description explicit:

  <sf-wide-equation|<\equation*>
    K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<psi\><rsub|\<partial\>U>|)>,
    <space|1em>\<mu\><around|(|d*\<varphi\><rsub|U>\<mid\>\<cal-F\><around|(|U<rsup|c>|)>|)>
    =K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<varphi\><rsub|\<partial\>U>|)>.
  </equation*>>

  The kernel <math|K<rsub|U>> says how to sample the field in <math|U> when
  the boundary datum is fixed. For a local Gibbs model it is suggested
  formally by

  <sf-wide-equation|<\equation*>
    K<rsub|U><around|(|d*\<varphi\><rsub|U>\<mid\>\<psi\>|)>
    \<propto\>exp<around|(|-S<rsub|U><around|(|\<varphi\><rsub|U>;\<psi\>|)>|)>
    \<cal-D\>\<varphi\><rsub|U>.
  </equation*>>

  The kernels must be consistent. For <math|V\<subset\>U>, resampling
  <math|V> must leave the law specified on <math|U> unchanged:
  <math|K<rsub|U>K<rsub|V>=K<rsub|U>>. This is the content of the
  Dobrushin--Lanford--Ruelle specification for Gibbs fields. A specification
  need not determine a unique infinite-volume measure: different phases may
  share the same local conditional laws.

  Gluing requires further data, including the measure and normalisations on
  the common boundary. Once these are specified, conditional independence
  allows regional contributions to be combined by integrating over that
  boundary. This is related to sewing amplitudes, but is not supplied by the
  resampling identity alone.

  <sf-slide-figure|<sf-image-source|<sf-accessible-image|A boundary separates
  an interior region from its exterior. Conditional on boundary data, the two
  regions are independent in the spatial Markov
  description.|<image|../../resources/qft-eqft/markov-specification-artistic.png|48em|||>>|<sf-accessible-image|A
  boundary separates an interior region from its exterior. Conditional on
  boundary data, the two regions are independent in the spatial Markov
  description.|<image|../../resources/qft-eqft/markov-specification-artistic.svg|48em|||>>><sf-slide-caption|A
  Markov field is not merely a measure with a locality slogan. It is a
  compatible system of conditional laws for all regions. Restriction,
  resampling, and gluing have to agree.>>

  The Gaussian free field is the model example. If its precision operator is
  local, such as <math|-\<Delta\>+m<rsup|2>>, then inside a domain it splits
  into

  <sf-wide-equation|<\equation*>
    \<varphi\><rsub|U>=\<varphi\><rsub|U><rsup|0> +<text|harmonic extension
    of the boundary data>,
  </equation*>>

  where the zero-boundary field <math|\<varphi\><rsub|U><rsup|0>> is
  independent of the exterior. Here harmonic means harmonic for the precision
  operator: for the massive field the extension solves
  <math|(-\<Delta\>+m<rsup|2>)h=0> in <math|U>.

  Local interactions suggest an analogous conditional description.
  Establishing it after renormalisation requires control of boundary data,
  composite fields, and the topology of convergence; a formal local action is
  not enough.

  <section*|Nelson: boundaries screen>

  <label|reading-5>

  Nelson's Markov-field formulation uses conditional independence across
  separating hypersurfaces <cite|NelsonConstruction1973|NelsonFree1973>.
  Suppose reflection exchanges the two half-spaces, preserves the law, and
  acts trivially on the separating boundary information
  <math|\<cal-F\><rsub|0>>. If the two sides are conditionally independent
  given that information, the OS form becomes

  <sf-wide-equation|<\equation*>
    <around|\<langle\>|F,F|\<rangle\>><rsub|OS>
    =\<bbb-E\><around|[|<around*|\||\<bbb-E\><around|[|F\<mid\>\<cal-F\><rsub|0>|]>|\|><rsup|2>|]>
    \<geqslant\>0.
  </equation*>>

  These boundary and reflection assumptions explain positivity; an arbitrary
  Markov property does not imply it. Conversely, reflection positivity does
  not require the full spatial Markov property. Dimock develops this
  connection for massive free fields on compact manifolds, including
  reflection positivity under a reflection symmetry and sewing in two
  dimensions <cite|Dimock2004>.

  <sf-slide-figure|<sf-image-source|<sf-accessible-image|Cut a region along a
  common boundary. Conditional field laws and boundary amplitudes compose
  when the pieces are glued by integrating over shared boundary
  data.|<image|../../resources/qft-eqft/markov-segal-gluing-artistic.png|48em|||>>|<sf-accessible-image|Cut
  a region along a common boundary. Conditional field laws and boundary
  amplitudes compose when the pieces are glued by integrating over shared
  boundary data.|<image|../../resources/qft-eqft/markov-segal-gluing-artistic.svg|48em|||>>><sf-slide-caption|The
  same cut has two readings. In probability, the boundary screens inside from
  outside. In Segal's geometric language, the boundary carries a state space
  and integration over boundary data composes amplitudes.>>

  <section*|Segal: cutting and gluing is composition>

  <label|reading-6>

  Segal's geometric formulation, especially transparent in two-dimensional
  conformal field theory, assigns a state space
  <math|\<cal-H\><rsub|\<Sigma\>>> to a boundary <math|\<Sigma\>> and an
  amplitude or operator <math|Z<around|(|M|)>> to a Euclidean bordism
  <math|M>. If two bordisms are glued along their common boundary, then

  <sf-wide-equation|<\equation*>
    Z<around|(|M<rsub|2>\<circ\><rsub|\<Sigma\>>M<rsub|1>|)>
    =Z<around|(|M<rsub|2>|)>Z<around|(|M<rsub|1>|)>.
  </equation*>>

  In a probabilistic realisation, sewing integrates compatible amplitudes
  against boundary-field data. Conditional independence explains the
  factorisation, while the boundary Hilbert space and its normalisation
  determine the operator composition. Reflection corresponds to the adjoint,
  and a cylinder of length <math|\<tau\>> gives <math|e<rsup|-\<tau\>H>>.
  Segal's formulation makes this composition law part of the theory's
  structure <cite|Segal1970|Segal2004>.

  <sf-connection-grid|<sf-connection-card|<with|font-series|bold|Cut><new-line>Choose
  a separating hypersurface <math|\<Sigma\>>.><sf-connection-card|<with|font-series|bold|Condition><new-line>The
  boundary field is the interface variable.><sf-connection-card|<with|font-series|bold|Glue><new-line>Integrate
  the two conditional kernels over boundary
  data.><sf-connection-card|<with|font-series|bold|Compose><new-line>The
  resulting amplitudes multiply as operators.>>

  This is not a claim that an ordinary QFT is topological. The amplitude can
  depend on the metric, conformal structure, couplings, and boundary
  parametrisations. The important principle is locality under cutting and
  gluing, not independence from geometry.

  <section*|Worked example: the free massive scalar field>

  <label|reading-7>

  Let <math|\<mu\>> be the centred Gaussian field on <math|\<bbb-R\><rsup|d>>
  with covariance <math|C=<around|(|-\<Delta\>+m<rsup|2>|)><rsup|-1>>. In
  Euclidean time its two-point function can be written

  <sf-wide-equation|<\equation*>
    C<around|(|\<tau\>,x|)>=<big|int><rsub|\<bbb-R\><rsup|d-1>>
    <frac|e<rsup|i*p\<cdot\>x>e<rsup|-\<omega\><rsub|p><around|\||\<tau\>|\|>>|2\<omega\><rsub|p>>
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

  <label|reading-8>

  <hlink|Dedushenko's survey of seven decades of
  axiomatics|https://arxiv.org/abs/2203.08053> reaches a deliberately sober
  conclusion: no presently available system covers every object that
  physicists treat as a quantum field theory <cite|Dedushenko2023>. This does
  not mean that existing definitions are unsuccessful. Each isolates a
  different part of the structure with exceptional precision.

  <sf-message-grid|<sf-message-card|<sf-message-number|WIGHTMAN /
  OS><with|font-series|bold|Fields and correlators><new-line>Distributional
  fields, covariance, spectrum, locality, positivity, and analytic
  reconstruction. Strongest when pointlike fields and flat-space symmetries
  are available.><sf-message-card|<sf-message-number|ALGEBRAIC
  QFT><with|font-series|bold|Local observables><new-line>Nets of observable
  algebras foreground causal locality and can work without choosing fields or
  a vacuum first. Gauge and topological sectors motivate homotopical
  refinements.><sf-message-card|<sf-message-number|SEGAL /
  FUNCTORIAL><with|font-series|bold|Boundaries and composition><new-line>A
  field theory assigns state spaces and amplitudes compatibly with bordism
  gluing. Non-compact slices, renormalisation ambiguities, corners, and
  defects require extra care.><sf-message-card|<sf-message-number|FACTORIZATION
  / PERTURBATIVE><with|font-series|bold|Local observables and
  OPE><new-line>Local products, renormalisation, and gauge symmetry can be
  organised very effectively, often as formal or derived algebraic data
  rather than a nonperturbative probability measure.>>

  It helps first to separate three questions that are often conflated: what
  data constitute a QFT; which axioms those data must satisfy; and how a
  non-trivial example is constructed as a renormalised continuum limit.
  Reconstruction theorems relate some sets of data, but do not construct the
  interacting models. Constructive and lattice methods build examples or
  regulators, but the existence of a cutoff model does not by itself produce
  the intended continuum QFT.

  The differences reflect genuine changes of setting. Curved backgrounds may
  have no preferred vacuum or Euclidean continuation; gauge sectors and
  extended observables require information not captured by point fields
  alone. Boundary formulations must also handle geometry, normalisation, and
  analytic questions on noncompact spaces. The task is to understand the
  relations and limits of the available frameworks.

  <section*|Where the Markov-field viewpoint fits>

  <label|reading-9>

  For suitable bosonic models, conditional laws give a concrete account of
  regional locality. Reconstruction and sewing can then be studied using the
  same boundary data, provided their additional hypotheses hold. For more
  general theories, the boundary may carry a graded algebra or a state space
  rather than an ordinary random field.

  <sf-wide-principle|<sf-wide-principle-part|<sf-wide-principle-label|WHAT IS
  LITERAL><with|font-series|bold|Positive bosonic Euclidean
  models><new-line>A probability measure, boundary germ sigma-algebras,
  conditional independence, compatible local kernels, and -- when separately
  verified -- reflection positivity.><sf-wide-principle-part|<sf-wide-principle-label|WHAT
  GENERALISES><with|font-series|bold|Broader quantum field
  theories><new-line>The durable content is locality through interfaces and
  coherent gluing. The interface may carry an algebra, a graded or derived
  object, or a state space rather than an ordinary random boundary value.>>

  <subsection*|A working checklist>

  A stochastic construction should specify the regional observables and
  boundary conditions, establish any claimed Markov or sewing property, and
  verify the positivity and symmetry needed for reconstruction. These
  structures must survive removal of the cutoffs. Fermions, gauge redundancy,
  and complex weights need their own algebraic or geometric treatment; they
  cannot simply be put into a positive scalar measure.

  <sf-wide-closing|<with|font-series|bold|The distinction to keep in view.>
  Constructing a Euclidean law, proving its locality, and reconstructing a
  Lorentzian theory are separate achievements. Boundary data help connect
  them, but no one step replaces the others.>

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
    <associate|html-title|From Euclidean random fields to quantum fields --
    StochFields>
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