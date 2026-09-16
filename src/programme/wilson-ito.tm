<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|stochfields|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|WIDE|<macro|Wilson--Itô diffusion>>
  </hide-preamble>

  <notes-header>

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/wilson-ito/resolution-observers.png|48em|||>>>

  <chapter*|Stochastic observables and Wilson--Itô diffusions>

  <sf-review-date>

  <notes-abstract|An introduction to stochastic observables: martingales
  indexed by resolution, their local products, and the scale diffusions
  proposed to construct them.>

  <sf-callout|<with|font-series|bold|Notation.> A <WIDE> is abbreviated WIDE;
  RG means renormalisation group; and FBSDE means forward--backward
  stochastic differential equation. Resolution <math|a> increases from coarse
  to fine, <math|\<cal-F\><rsub|a>> is the corresponding filtration,
  <math|\<bbb-E\><rsub|a><around|[|\<cdot\>|]>> means conditional expectation
  given <math|\<cal-F\><rsub|a>>, and <math|A<rsub|a>> is the local averaging
  family.>

  <sf-wide-lede|Wilson's scale-by-scale description of a field meets
  It\<#00F4\>'s calculus of drift and fluctuation. Rather than starting only
  from a limiting law, the observable viewpoint asks how predictions change
  as finer information is revealed. Martingale consistency and spatial
  locality give this idea a mathematical form.>

  This guide follows the manuscript of Bailleul, Chevyrev, and Gubinelli
  dated 24 April 2026 <cite|BailleulChevyrevGubinelli2026>, together with the
  Sussex talk. It uses that version rather than the earlier online draft. The
  distinction between a local Wilson--Itô diffusion and an approximate
  diffusion with nonlocal conditional forces is central; the framework is not
  a general construction theorem for Euclidean fields.

  <sf-message-grid|<sf-message-card|<sf-message-number|01><with|font-series|bold|Keep
  the information flow><new-line>The terminal law is important, but it hides
  how local information is revealed and reorganised across
  scales.><sf-message-card|<sf-message-number|02><with|font-series|bold|Observables
  are martingales><new-line>A physical observable is a family of compatible
  predictions, one at every finite resolution.><sf-message-card|<sf-message-number|03><with|font-series|bold|Renormalisation
  is compensation><new-line>Nonlinear local observables need precisely the
  counterterms that cancel the drift created by finer
  fluctuations.><sf-message-card|<sf-message-number|04><with|font-series|bold|RG
  becomes dynamics><new-line>A local scale diffusion turns Wilsonian
  coarse-graining into a stochastic evolution with force and innovation.>>

  <sf-contents|<hlink|From spatial Markov fields to resolution|#reading-1>;
  <hlink|Stochastic observables are martingales|#reading-2>; <hlink|The
  Wilson--Itô differential equation|#reading-3>; <hlink|The observable RG
  equation|#reading-4>; <hlink|Interpreting SPDEs through stochastic
  observables|#reading-5>; <hlink|Connections with StochFields|#reading-6>;
  <hlink|What is established, and what remains a programme|#reading-7>;
  <hlink|Further reading|#reading-8>>

  <section*|From spatial Markov fields to resolution>

  <label|reading-1>

  For a Markov process, the present screens past from future. For a spatial
  Markov field, a separating boundary plays a similar role. This motivates
  organising field information by sigma-algebras
  <math|\<cal-F\><around|(|U|)>> attached to regions <math|U>, while keeping
  in mind that the Markov property must be proved for a given model.

  <sf-slide-figure|<sf-accessible-image|A Markov process uses a time
  boundary; a spatial Markov field uses the boundary of a region to screen
  its interior from the exterior.|<image|../../resources/wilson-ito/markov-process-field.png|46em|||>><sf-slide-caption|A
  time slice for a Markov process and a boundary for a Markov field play the
  same screening role.>>

  Resolution adds a second index. Let <math|\<cal-F\><rsub|a><around|(|U|)>>
  describe the information visible in <math|U> at resolution <math|a>. Larger
  <math|a> means finer observation, and the global sigma-algebras form a
  filtration. The scale process records how information accumulates, not
  merely its terminal law.

  <section*|Stochastic observables are martingales>

  <label|reading-2>

  A stochastic observable is an integrable adapted family
  <math|\<cal-O\>=<around|(|\<cal-O\><rsub|a>|)><rsub|a\<gtr\>0>> whose
  predictions agree under conditional expectation:

  <sf-wide-equation|<\equation*>
    \<cal-O\><rsub|b>=\<bbb-E\><around|[|\<cal-O\><rsub|a><mid|\|>\<cal-F\><rsub|b>|]>,
    <space|1em>0\<leqslant\>b\<leqslant\>a.
  </equation*>>

  Locality is an additional condition, not a consequence of being a
  martingale. An observable is supported on
  <math|U\<subseteq\>\<bbb-R\><rsup|d>> if it admits a germ
  <math|G<rsup|\<cal-O\>><rsub|a><around|(|\<varphi\><rsub|a>|)>> supported
  on the <math|a<rsup|-1>>-enlargement of <math|U>, for all sufficiently
  large <math|a>, and

  <sf-wide-equation|<\equation*>
    \<bbb-E\><around|[|<around*|\||\<cal-O\><rsub|a>-G<rsup|\<cal-O\>><rsub|a><around|(|\<varphi\><rsub|a>|)>|\|>|]>
    \<longrightarrow\>0<space|1em><text|as><space|1em>a\<longrightarrow\>\<infty\>.
  </equation*>>

  A local observable field <math|x\<mapsto\>\<cal-O\><around|(|x|)>> is
  supported on the singleton <math|<around|{|x|}>> at each point. The
  remainder matters: at finite scale an observable need not be exactly a
  function of the resolved field in an <math|a<rsup|-1>>-neighbourhood.

  The updated framework also distinguishes the chosen observation process
  from its intrinsic content. The local observables generate physical
  sigma-algebras <math|\<cal-F\><rsub|a><rsup|phys><around|(|U|)>>. Two
  observation processes are <math|\<bbb-P\>>-consistent when, after matching
  their resolution parameters, they generate the same asymptotic local
  physical information. Thus the coordinates used by an experimenter may
  change while the theory does not.

  <subsection*|Closed observables and the field observable>

  Every integrable terminal functional gives a
  <with|font-shape|italic|closed> observable,

  <sf-wide-equation|<\equation*>
    \<cal-O\><rsub|a><rsup|F>=\<bbb-E\><around|[|F<around|(|\<varphi\><rsub|\<infty\>>|)><mid|\|>\<cal-F\><rsub|a>|]>.
  </equation*>>

  Closed does not mean local: a functional may depend on the entire terminal
  field. Conversely, the Wilson--Itô field <math|\<varphi\><rsub|a>> is
  generally a semimartingale, not an observable. For a finite terminal scale
  <math|A>, define the tail averaging operator and its compensated field by

  <sf-wide-equation|<\equation*>
    \<cal-A\><rsub|A,a>=<big|int><rsub|a><rsup|A>A<rsub|b><frac|\<mathd\>b|b>,
    <space|1em>\<Phi\><rsub|a><rsup|A>=\<varphi\><rsub|a>
    +\<cal-A\><rsub|A,a><around|(|f<rsub|a>|)>.
  </equation*>>

  Because the effective force is itself a martingale, the current manuscript
  shows that <math|<around|(|\<Phi\><rsub|a><rsup|A>|)><rsub|0\<leqslant\>a\<leqslant\>A>>
  is an observable with <math|\<Phi\><rsub|A><rsup|A>=\<varphi\><rsub|A>>.
  Passing to <math|A=\<infty\>> is a separate ultraviolet problem: the tail
  operator can diverge and may require a change of variables or additional
  estimates.

  <subsection*|Worked example: Gaussian Wick and exponential observables>

  Let <math|X<rsub|a>> be the massive Gaussian free field revealed as a scale
  martingale, with covariance <math|G<rsub|a>(x-y)=\<bbb-E\>[X<rsub|a>(x)X<rsub|a>(y)]>.
  Finite-resolution point evaluations are smooth, but their powers acquire a
  quadratic-variation drift. Wick subtraction cancels it. Writing Wick powers
  with colons, the simplest example is

  <sf-wide-equation|<\equation*>
    <around|:|X<rsub|a><around|(|x|)><rsup|n>|:>, <space|1em>n\<geqslant\>1,
    <space|1em><around|:|X<rsub|a><around|(|x|)><rsup|2>|:>
    =X<rsub|a><around|(|x|)><rsup|2>-G<rsub|a><around|(|0|)>.
  </equation*>>

  The limiting GFF is distribution-valued, but each Wick martingale family
  defines a local stochastic observable, denoted
  <math|\<bbb-X\><rsup|(n)>(x)>. Its observable product at separated points
  has correlation

  <sf-wide-equation|<\equation*>
    <around|\<langle\>|\<bbb-X\><rsup|(n)><around|(|x|)>
    \<ast\>\<bbb-X\><rsup|(n)><around|(|y|)>|\<rangle\>>
    =n!<around|(|G<rsub|\<infty\>><around|(|x-y|)>|)><rsup|n>,
    <space|1em>x\<neq\>y.
  </equation*>>

  The exponential local observables are

  <sf-wide-equation|<\equation*>
    \<bbb-E\><rsub|a><rsup|r><around|(|x|)>=exp<around|(|r*X<rsub|a><around|(|x|)>-
    <frac|r<rsup|2>|2>G<rsub|a><around|(|0|)>|)>,<space|1em>r\<in\>\<bbb-C\>,
  </equation*>>

  and, again for separated points,

  <sf-wide-equation|<\equation*>
    <around|\<langle\>|\<bbb-E\><rsup|r<rsub|1>><around|(|x|)>\<ast\>
    \<bbb-E\><rsup|r<rsub|2>><around|(|y|)>|\<rangle\>>
    =exp<around|(|r<rsub|1>r<rsub|2>G<rsub|\<infty\>><around|(|x-y|)>|)>.
  </equation*>>

  These are correlations of observable products, not of uncorrected
  finite-scale pointwise products. On the diagonal they may cease to be
  locally integrable. Thus a point-supported observable can make sense as a
  martingale family without defining an ordinary pointwise terminal field.

  <subsection*|A Gibbs-weight observable>

  With cutoffs such that the terminal Gibbs weight is integrable, let
  <math|X<rsub|a><rsup|Q>> be the Gaussian scale field and define the
  effective potential

  <sf-wide-equation|<\equation*>
    V<rsub|a><around|(|\<psi\>|)>=-log \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|\<psi\>+X<rsub|\<infty\>><rsup|Q>-X<rsub|a><rsup|Q>|)>|)>|]>.
  </equation*>>

  Then the normalised density process

  <sf-wide-equation|<\equation*>
    Z<rsub|a>=<frac|exp<around|(|-V<rsub|a><around|(|X<rsub|a><rsup|Q>|)>|)>|
    \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>>
    =<frac|\<bbb-E\><rsub|a><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>|
    \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>>
  </equation*>>

  is a positive martingale. The effective potential is therefore another way
  to express conditional expectations of the terminal Gibbs weight. This
  connects scale-dependent densities to the Wilson--Polchinski flow. The
  associated FBSDE is only an approximate WIDE unless the necessary locality
  of its force is established.

  <subsection*|Products and a target-valued observable>

  Products need their own consistency rule. Two observables can be multiplied
  when their pointwise product is asymptotic in <math|L<rsup|1>> to a unique
  martingale. Under the manuscript's covariation and integrability
  hypotheses, that martingale is

  <sf-wide-equation|<\equation*>
    <around|(|\<cal-O\><rsup|1>\<ast\>\<cal-O\><rsup|2>|)><rsub|a>
    =\<cal-O\><rsub|a><rsup|1>\<cal-O\><rsub|a><rsup|2>
    +\<bbb-E\><rsub|a><around|[|<big|int><rsub|a><rsup|\<infty\>>
    \<mathd\><around|\<langle\>|\<cal-O\><rsup|1>,\<cal-O\><rsup|2>|\<rangle\>>|]>.
  </equation*>>

  For disjoint supports, short-range averaging makes the cross variation
  vanish at sufficiently fine resolution. With coherent germs and the
  required integrability, this gives an observable on the union of the
  supports. It does not define a product for every pair of martingales.

  A particularly geometric Gaussian example is the renormalised
  <math|U<around|(|1|)>> observable

  <sf-wide-equation|<\equation*>
    \<bbb-U\><rsub|a><rsup|\<beta\>><around|(|x|)>=exp<around|(|i\<beta\>X<rsub|a><around|(|x|)>
    +<frac|\<beta\><rsup|2>|2>G<rsub|a><around|(|0|)>|)>.
  </equation*>>

  The bare phase <math|exp<around|(|i\<beta\>X<rsub|a>|)>> is not a
  martingale. The counterterm makes it one, but its modulus is the running
  radius <math|\<cal-R\><rsub|a>=exp<around|(|\<beta\><rsup|2>G<rsub|a><around|(|0|)>/2|)>>,
  rather than one. In this precise sense the renormalised observable takes
  values in a scale-dependent target circle.

  <sf-slide-figure|<sf-accessible-image|Local observables are compared across
  resolutions; locality and conditional expectation connect Markov structure
  with short-distance products.|<image|../../resources/wilson-ito/locality-markov-ope.png|46em|||>><sf-slide-caption|Locality
  places observables in a region; spatial Markov screening isolates the
  boundary state; shrinking the region leads naturally toward an
  operator-product expansion.>>

  <section*|The Wilson--Itô differential equation>

  <label|reading-3>

  Now treat resolution itself as the time variable of a diffusion. A
  Wilson--Itô differential equation, abbreviated WIDE, has the form

  <sf-wide-equation|<\equation*>
    \<mathd\>\<varphi\><rsub|a>=A<rsub|a><around|(|f<rsub|a>|)>
    <frac|\<mathd\>a|a>+A<rsub|a><rsup|1/2>\<sigma\><rsub|a>
    <frac|\<mathd\>W<rsub|a>|<sqrt|a>>.
  </equation*>>

  The pieces have direct statistical meanings:

  <\description>
    <item*|Resolved field <math|\<varphi\><rsub|a>>.> What is visible at
    resolution <math|a>.

    <item*|Effective force <math|f<rsub|a>>.> The predictable microscopic
    response to a small <with|font-shape|italic|relative> increase of
    resolution.

    <item*|Innovation <math|\<mathd\>M<rsub|a>>.> The conditionally centred
    new information <math|\<mathd\>M<rsub|a>=A<rsub|a><rsup|1/2>\<sigma\><rsub|a>\<mathd\>W<rsub|a>/<sqrt|a>>.
    Its quadratic variation is <math|\<mathd\><around|\<langle\>|M\<otimes\>M|\<rangle\>><rsub|a>
    =A<rsub|a><rsup|1/2>\<sigma\><rsub|a><rsup|2>A<rsub|a><rsup|1/2>
    \<mathd\>a/a>.

    <item*|Averaging family <math|A<rsub|a>>.> A symmetric positive local
    block averaging supported at spatial length <math|a<rsup|-1>>, normalised
    by <math|A<rsub|\<infty\>>=Id>. It may be adapted and field-dependent and
    acts on the tangent displacement, rather than block-spinning the field
    itself.
  </description>

  The force and diffusivity must themselves be local observable fields. This
  condition distinguishes a WIDE from a general scale-dependent diffusion and
  is a substantial part of an interacting construction.

  The factors <math|\<mathd\>a/a> and <math|\<mathd\>W<rsub|a>/<sqrt|a>> make
  the definition covariant under constant rescalings of resolution. In
  logarithmic scale <math|t=log a>, the equation has the ordinary diffusion
  form <math|\<mathd\><wide|\<varphi\>|^><rsub|t>=<wide|A|^><rsub|t><wide|f|^><rsub|t>\<mathd\>t
  +<wide|A|^><rsub|t><rsup|1/2><wide|\<sigma\>|^><rsub|t>\<mathd\>B<rsub|t>>.

  <sf-slide-figure|<sf-accessible-image|A Wilson-Ito scale increment splits
  into an adapted drift and a new Gaussian
  innovation.|<image|../../resources/wilson-ito/drift-innovation.png|46em|||>><sf-slide-caption|The
  predictable drift reaches the centre of the conditional cloud; the
  martingale innovation is the centred fluctuation around it.>>

  <sf-wide-principle|<sf-wide-principle-part|<sf-wide-principle-label|Wilson><with|font-series|bold|Integrate
  information scale by scale.><new-line>Local averaging determines which
  spatial structures are visible at resolution
  <math|a>.><sf-wide-principle-part|<sf-wide-principle-label|Itô><with|font-series|bold|Enforce
  exact stochastic compensation.><new-line>Drift and quadratic variation
  determine which scale-dependent quantities are genuine observables.>>

  <section*|The observable RG equation>

  <label|reading-4>

  For the WIDE displayed above, the full generator acting on a sufficiently
  regular scale-dependent functional <math|F<rsub|a>> is

  <sf-wide-equation|<\equation*>
    \<cal-L\><rsub|a>F=\<partial\><rsub|a>F +<frac|1|a>D
    F<around|[|A<rsub|a><around|(|f<rsub|a>|)>|]>
    +<frac|1|2a>Tr<rsub|L<rsup|2>><around|[|A<rsub|a><rsup|1/2>
    \<sigma\><rsub|a><rsup|2>A<rsub|a><rsup|1/2>D<rsup|2>F|]>.
  </equation*>>

  Thus a Markovian germ <math|G<rsub|a><around|(|\<varphi\><rsub|a>|)>> is a
  local martingale when

  <sf-wide-equation|<\equation*>
    \<cal-L\><rsub|a>G<rsub|a>=0.
  </equation*>>

  A sufficient condition for this local martingale to be a true martingale on
  each finite scale interval is an integrable supremum of its absolute value
  on that interval. Pointwise integrability alone is not sufficient. The
  equation has the role of an observable RG equation: explicit scale
  dependence cancels the drift generated by new fluctuations. A local
  observable need not equal its germ at finite scale. For a coherent germ,
  the remainder is instead given, under the required integrability, by

  <sf-wide-equation|<\equation*>
    R<rsup|\<cal-O\>><rsub|b>=\<bbb-E\><rsub|b><around|[|
    <big|int><rsub|b><rsup|\<infty\>>\<cal-L\><rsub|c>
    G<rsup|\<cal-O\>><rsub|c><around|(|\<varphi\><rsub|c>|)>\<mathd\>c|]>.
  </equation*>>

  In the additive gradient setting, a terminal interaction determines an
  approximate force by backward conditional expectation. The forward
  diffusion reveals finer field modes; the backward equation transports the
  interaction toward coarser scales. After the linear endpoint force is
  absorbed, the propagated covariance gives the Wilson--Polchinski equation
  and the same system admits a stochastic-control interpretation. This
  connects the WIDE language with rigorous variational constructions of
  Euclidean fields <cite|BarashkovGubinelli2020|BarashkovGubinelli2021>.

  <sf-slide-figure|<sf-accessible-image|The field evolves forward as
  resolution increases; conditional expectations of terminal observables
  propagate backward through the same scale
  filtration.|<image|../../resources/wilson-ito/forward-backward-flow.png|47em|||>><sf-slide-caption|Forward:
  reveal finer modes. Backward: propagate the terminal interaction into an
  effective force at every intermediate scale.>>

  Generator identities also connect the scale calculus to renormalised
  integration by parts <cite|DeVecchiGubinelliTurra2022>. The underlying task
  is to control the generator defect of a local germ well enough to
  reconstruct its observable.

  <section*|Interpreting SPDEs through stochastic observables>

  <label|reading-5>

  An SPDE solution can first be described by conditional observations,
  without assuming that it already has a local WIDE representation. Write

  <sf-wide-equation|<\equation*>
    \<cal-L\>u=F(u)+\<xi\>,
  </equation*>>

  where <math|\<cal-L\>> may be <math|\<partial\><rsub|t>-\<Delta\>> with
  specified initial and boundary data. Assume the equation has a
  distribution-valued solution and that the terms below are integrable after
  testing against smooth functions. In a singular equation, <math|F(u)> means
  the renormalised nonlinearity, not a pointwise product.

  Choose a filtration revealing the driving noise from coarse to fine
  resolution. Each test function <math|h> gives a closed observable

  <sf-wide-equation|<\equation*>
    \<cal-O\><rsub|a><rsup|h>=\<bbb-E\><rsub|a>
    [<around|\<langle\>|u,h|\<rangle\>>].
  </equation*>>

  Write <math|u<rsub|a>=\<bbb-E\><rsub|a>[u]>,
  <math|f<rsub|a>=\<bbb-E\><rsub|a>[F(u)]>, and
  <math|\<xi\><rsub|a>=\<bbb-E\><rsub|a>[\<xi\>]> as shorthand for the
  corresponding tested families. Conditional expectation commutes with the
  deterministic linear operator, giving the weak identity

  <sf-wide-equation|<\equation*>
    \<cal-L\>u<rsub|a>=f<rsub|a>+\<xi\><rsub|a>.
  </equation*>>

  In general <math|f<rsub|a>\<neq\>F(u<rsub|a>)>: unresolved fluctuations
  contribute to the effective nonlinearity. For the two-dimensional quartic
  equation, for instance, the force is the conditional expectation of the
  renormalised cubic <math|-\<lambda\>:u<rsup|3>:>, not the cube of the
  conditional mean. Martingale consistency alone does not establish locality
  of this force.

  <sf-callout|<with|font-series|bold|Two parameters, two roles.> The time
  <math|t> is an argument of the SPDE solution. Resolution <math|a> indexes
  information about that solution. The martingale property discussed here is
  in <math|a>, not in <math|t>.>

  The harder question is constructive: can these observations be realised by
  a scale process with local effective coefficients? The manuscript explores
  a forward--backward system with a random effective nonlinearity
  <math|F<rsub|a>>, a smoothing family <math|J<rsub|a>>, and an
  unresolved-scale remainder <math|R<rsub|a>>:

  <sf-wide-equation|<\equation*>
    \<cal-L\>\<varphi\><rsub|a>=J<rsub|a>
    <around|(|F<rsub|a>(\<varphi\><rsub|a>)+R<rsub|a>|)> +\<xi\><rsub|a>.
  </equation*>>

  This is a proposed closure, not a consequence of taking conditional
  expectations. The resolved configuration <math|\<varphi\><rsub|a>> must be
  distinguished from the martingale <math|u<rsub|a>>. Adaptedness, locality,
  control of the remainder, and convergence to the original solution all
  require proof. Because the terminal nonlinearity is driven by random data,
  a deterministic Polchinski equation need not close; a functional backward
  stochastic equation is a possible alternative.

  The conditional-observable interpretation is rigorous when the tested
  integrability assumptions hold. Turning it into a general local
  construction method for singular SPDEs remains an open programme.

  <section*|Connections with StochFields>

  <label|reading-6>

  The scale description brings several programme themes together:

  <sf-connection-grid|<sf-connection-card|<with|font-series|bold|Constructive
  stochastic quantisation><new-line>The scale process is a candidate
  construction of the field, with locality imposed on its interaction
  characteristics.><sf-connection-card|<with|font-series|bold|Variational
  methods and RG><new-line>Forward--backward equations, stochastic control,
  and Wilson--Polchinski flow become views of the same scale
  dynamics.><sf-connection-card|<with|font-series|bold|Kolmogorov and
  intrinsic identities><new-line>Observable martingales produce generator
  equations, Dyson--Schwinger identities, and characterisation
  questions.><sf-connection-card|<with|font-series|bold|Geometry and
  noncommutativity><new-line>Local tangent dynamics offers a route toward
  gauge fields, manifold-valued fields, and settings where no scalar density
  is primary.>>

  Geometry changes the state space as well as the equation. Gauge orbits,
  rather than connection representatives, carry the physical information;
  manifold-valued fields require forces and fluctuations to be compared in
  tangent spaces. The 2026 manuscript develops holonomy-based averaging and
  invariance under vertical gauge drift. It also explores sigma-model metric
  flow and Liouville geometric observables. These compatibility results and
  formal calculations should be distinguished from full continuum
  constructions, such as the related gauge-field work discussed in the
  stochastic-quantisation review <cite|ChandraChevyrevHairerShen2024>.

  <sf-figure-pair|<sf-slide-figure|<sf-accessible-image|Gauge observables
  compare fibres by parallel transport, rather than comparing gauge-dependent
  representatives directly.|<image|../../resources/wilson-ito/gauge-parallel-transport.png|36em|||>><sf-slide-caption|Gauge
  covariance: transport along the orbit separates physical directions from a
  choice of representative.>><sf-slide-figure|<sf-accessible-image|For a
  manifold-valued field, increments and noise are described in tangent spaces
  while respecting the target geometry.|<image|../../resources/wilson-ito/sigma-tangent-space.png|36em|||>><sf-slide-caption|Sigma-model
  geometry: local forces are transported and averaged in the tangent space of
  the current field.>>>

  <section*|What is established, and what remains a programme>

  <label|reading-7>

  <sf-status-grid|<sf-status-card-rigorous|<sf-status-label|Rigorous
  anchors><\itemize>
    <item>Exact Gaussian point, Wick-power, and exponential observable
    martingales, including their off-diagonal product correlations.

    <item>In finite volume, the subcritical Sine--Gordon effective-force
    construction gives a bona fide Wilson--Itô-type scale diffusion in the
    sense explained by the current manuscript.

    <item>Rigorous related forward--backward and stochastic-control
    constructions for scalar and fermionic fields. They are important
    precedents, but are not automatically proper WIDEs when their
    conditional-expectation coefficients remain nonlocal.

    <item>Renormalised integration-by-parts identities in concrete Euclidean
    fields.

    <item>Rigorous stochastic-quantisation inputs for singular scalar, gauge,
    and fermionic models.
  </itemize>><sf-status-card-programmatic|<sf-status-label|Open
  programme><\itemize>
    <item>Construct exact local Wilson--Itô dynamics for wider classes of
    interacting fields.

    <item>Understand reflection positivity, spatial Markov structure, and
    uniqueness of compatible scale dynamics.

    <item>Turn the gauge, nonlinear sigma-model, and compact Liouville
    calculations into complete constructions beyond their present formal or
    compatibility-check status.

    <item>Make the SPDE observable formulation rigorous: identify adapted
    effective nonlinearities, control the unresolved-scale remainder, and
    prove locality of the resulting force observables.

    <item>Solve the inverse problem: reconstruct scale dynamics from a
    terminal field or a coherent family of observables.
  </itemize>>>

  <sf-wide-closing|<with|font-series|bold|The main message.> A Euclidean
  field theory is not exhausted by the law at infinite resolution. It also
  lives in the compatible local predictions, innovations, and identities that
  connect one resolution to the next.>

  <section*|Further reading>

  <label|reading-8>

  The primary reference is the April 2026 manuscript
  <cite|BailleulChevyrevGubinelli2026>. For context, see the
  <notes-link|programme overview|programme.tm>, the
  <notes-link|stochastic-quantisation foundations|stochastic-quantisation.tm>,
  its <notes-link|annotated literature|stochastic-quantisation-literature.tm>,
  and the <notes-link|probabilistic-QFT review|probabilistic-qft.tm>.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|5>
    <bibitem*|1><bib-year-section|2026><label|bib-BailleulChevyrevGubinelli2026>I.<nbsp>Bailleul,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Gubinelli. <newblock>Stochastic
    observables and Wilson--Itô diffusions. <newblock>Manuscript, 24 April
    2026, 2026.<newblock> <newblock>

    <bibitem*|2><bib-year-section|2024><label|bib-ChandraChevyrevHairerShen2024>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Stochastic quantisation of Yang--Mills--Higgs in three
    dimensions. <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    237:541\U696, 2024.<newblock> <newblock><hlink|10.1007/s00222-024-01260-2|https://doi.org/10.1007/s00222-024-01260-2>

    <bibitem*|3><bib-year-section|2023><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 4(4):761\U801, 2023.<newblock>
    <newblock><hlink|10.2140/pmp.2023.4.761|https://doi.org/10.2140/pmp.2023.4.761>

    <bibitem*|4><bib-year-section|2022><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|5><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Stochastic observables and Wilson--Itô diffusions
    -- StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-BailleulChevyrevGubinelli2026|<tuple|1|?>>
    <associate|bib-ChandraChevyrevHairerShen2024|<tuple|2|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|3|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|4|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|5|?>>
  </collection>
</references>