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

  <html-div-class|sf-wide-banner|<image|../../resources/stochfields-programme-hero.png|48em|||>>

  <chapter*|The StochFields programme>

  <notes-abstract|A general introduction to the programme, its research
  strands, and the thematic reviews that develop each topic.>

  <section*|Research topics>

  This page is the programme hub. It gives the common scientific framework
  below and leads to the more detailed topic pages.

  <html-div-class|sf-grid|<html-div-class|sf-card|<with|font-series|bold|QFT
  and Euclidean QFT><new-line>Wick rotation, Osterwalder--Schrader
  positivity, Markov fields, and Segal's sewing
  viewpoint.<new-line><notes-link|Read the QFT/EQFT
  overview|qft-euclidean-qft.tm>><html-div-class|sf-card|<with|font-series|bold|Stochastic
  quantisation><new-line>Foundations, constructions, analytic methods, and an
  annotated survey of recent developments.<new-line><notes-link|Read the
  foundations|stochastic-quantisation.tm> \<cdot\> <notes-link|Browse the
  literature review|stochastic-quantisation-literature.tm>><html-div-class|sf-card|<with|font-series|bold|Wilson--Ito
  diffusions><new-line>Observables as martingales in resolution and
  renormalisation as stochastic compensation.<new-line><notes-link|Discover
  the approach|wilson-ito.tm>><html-div-class|sf-card|<with|font-series|bold|Probabilistic
  QFT><new-line>Liouville and Toda conformal field theory, random geometry,
  welding, and continuum-limit results.<new-line><notes-link|See the wider
  field|probabilistic-qft.tm>><html-div-class|sf-card|<with|font-series|bold|Bibliography><new-line>The
  shared source base supporting the programme and all thematic
  reviews.<new-line><notes-link|Browse references|bibliography.tm>>>

  <section|Review scope and method>

  The stochastic-quantisation review uses a reproducible inclusion rule. It
  covers work from 2016 to 14 September 2026 that does at least one of the
  following: constructs an <EQFT> by a Langevin, elliptic, hyperbolic,
  scale-indexed, or forward\Ubackward stochastic equation; proves
  invariant-measure, universality, large-field, correlation, or
  characterisation results for such an equation; extends the mechanism to
  gauge, fermionic, noncommutative, or large-<math|N> fields; or develops a
  computational generalisation explicitly tied to stochastic quantisation.
  Older papers are retained where they are essential foundations. Generic
  singular-SPDE papers with no direct quantisation role are excluded.

  The companion probabilistic-QFT chapter uses a narrower, milestone-based
  selection rather than claiming completeness. It includes results that
  construct interacting Euclidean or conformal fields probabilistically,
  prove their axioms or exact correlation structure, construct the associated
  random geometry, or settle a major continuum-limit question. Searches
  combined arXiv title/abstract queries, author publication lists, journal
  records, and backwards chaining from current surveys and preprints. Entries
  are grouped by mathematical role rather than by date. The bibliography
  gives stable arXiv or DOI links; the annotation separates established
  theorems from interpretation and identifies important remaining
  restrictions.

  <section*|Programme at a glance>

  <html-div-class|sf-slide-gallery|<html-div-class|sf-slide-figure|<image|../../resources/stochfields-research-landscape-no-formula.png|42em|||><html-div-class|sf-slide-caption|The
  research landscape around stochastic analysis of Euclidean quantum
  fields.>><html-div-class|sf-slide-figure|<image|../../resources/stochfields-ito-map-final.png|42em|||><html-div-class|sf-slide-caption|Itô's
  stochastic-analysis paradigm: a universal source of noise mapped to a
  diffusion process.>><html-div-class|sf-slide-figure|<image|../../resources/stochfields-programme-timeline.svg|42em|||><html-div-class|sf-slide-caption|The
  programme strands and their original five-year research timeline.>>>

  <section|The StochFields programme>

  <subsection|The general goal: from measures to pathwise fields>

  In the classical constructive picture, an interacting Euclidean field is
  presented \Pvertically\Q: one begins with a Gaussian free field
  <math|\<mu\><rsub|0>> and tries to define a Gibbs perturbation

  <\equation*>
    \<mu\>*<around|(|d*\<phi\>|)>=Z<rsup|-1>*exp
    <around|{|-V<around|(|\<phi\>|)>|}>*<space|0.17em>\<mu\><rsub|0>*<around|(|d*\<phi\>|)>,
  </equation*>

  after ultraviolet and volume renormalisation. This is powerful, but it is
  tied to absolute continuity at a regulated level and says comparatively
  little about a pathwise mechanism relating free and interacting fields.

  StochFields promotes a complementary, \Phorizontal\Q viewpoint. One seeks a
  measurable solution map <math|\<cal-I\>>, often furnished by an SPDE or a
  scale-indexed stochastic system, such that

  <\equation*>
    \<phi\>=\<cal-I\><around|(|\<xi\>|)>,<space|2em>\<cal-I\><rsub|#>*\<bbb-P\><rsub|\<xi\>>=\<mu\>,
  </equation*>

  where <math|\<xi\>> is Gaussian noise. This representation remains
  meaningful even when <math|\<mu\>> and its Gaussian reference are mutually
  singular. The equation simultaneously constructs the field, couples it to
  its free reference, and exposes mechanisms\Vdissipation, coercivity,
  symmetry, locality, martingales, or optimal control\Vthat a density formula
  can hide.

  The strategic goal is therefore broader than solving individual singular
  SPDEs. It is to develop an Itô-style calculus for multidimensional,
  distribution-valued nonlinear random fields: a framework in which
  construction, transformation, comparison, and observable identities can all
  be performed pathwise. <EQFT> supplies the sharpest test cases, while the
  methods are designed to interact with homogenisation, geometric PDE,
  fibre-bundle geometry, noncommutative probability, renormalisation group,
  stochastic control, and functional inequalities.

  <subsection|Prominent scientific targets>

  <\big-table>
    <\with|par-mode|center|font-size|0.84>
      <tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|2|2|cell-hyphen|t>|<cwith|1|-1|2|2|cell-hmode|exact>|<cwith|1|-1|2|2|cell-width|0.12tex-text-width>|<cwith|1|-1|3|3|cell-halign|r>|<cwith|1|-1|4|4|cell-hyphen|t>|<cwith|1|-1|4|4|cell-hmode|exact>|<cwith|1|-1|4|4|cell-width|0.25tex-text-width>|<cwith|1|-1|5|5|cell-hyphen|t>|<cwith|1|-1|5|5|cell-halign|l>|<cwith|1|-1|5|5|cell-rborder|0ln>|<cwith|1|-1|1|-1|cell-valign|c>|<twith|table-width|tex-text-width>|<cwith|1|1|1|-1|cell-tborder|1ln>|<cwith|1|1|1|-1|cell-bborder|1ln>|<cwith|7|7|1|-1|cell-bborder|1ln>|<table|<row|<cell|Strand>|<cell|Principal
      objects>|<cell|Prominent targets>>|<row|<cell|CSQ>|<cell|Scalar fields;
      Yang--Mills and Yang--Mills--Higgs; elliptic quantisation>|<cell|Global
      dynamics and invariant measures; uniqueness and correlations for
      <PhiFourThree>; phase structure; gauge-covariant renormalisation;
      constructive finite-volume gauge fields; supersymmetric dimensional
      reduction.>>|<row|<cell|VAR>|<cell|Stochastic control, FBSDEs,
      Hamilton--Jacobi--Bellman flow, Wilsonian RG>|<cell|Infinite-volume and
      semiclassical limits; <math|\<Gamma\>>-convergence; weak universality;
      coercive representations; variational formulations for gauge fields and
      asymptotically free sigma models.>>|<row|<cell|KOL>|<cell|Singular
      generators, integration by parts, Dyson--Schwinger
      identities>|<cell|Intrinsic characterisation of interacting measures;
      uniqueness from renormalised identities; Markov uniqueness and
      Kolmogorov equations for parabolic, fluid, and dispersive
      models.>>|<row|<cell|FER>|<cell|Grassmann variables; Gross--Neveu and
      Yukawa-type fields; mixed boson--fermion models>|<cell|Fermionic FBSDEs
      and stochastic quantisation; nonperturbative bounds and correlation
      decay; singular equations with unbounded noncommutative
      variables.>>|<row|<cell|CL>|<cell|Complex Langevin and complexified
      field dynamics>|<cell|Stability and correctness beyond positive Gibbs
      weights; Lyapunov control; diagnostics for wrong convergence;
      mathematically informed numerics for the sign
      problem.>>|<row|<cell|NDE>|<cell|Noncommutative PDE, operator-valued
      distributions, Minkowski fields>|<cell|Dressing transformations;
      singular quantum-field operators; Segal--Bargmann kernels; weak
      universality from quantum spin systems and emergence of canonical
      commutation relations.>>>>>

      \;
    </with>
  </big-table|The six connected work strands and their principal targets.>

  The most visible near-term targets are a robust nonperturbative
  construction of <PhiFourThree> across its full subcritical fractional
  range; stochastic Yang\UMills and Yang\UMills\UHiggs dynamics that respect
  gauge symmetry; an intrinsic characterisation of singular Gibbs fields
  through integration-by-parts identities; fermionic and mixed-field calculi;
  and correctness theory for complex Langevin. The most ambitious
  targets\Vasymptotic freedom, noncommutative singular PDEs, and constructive
  access to Minkowski fields\Vrequire the six strands to feed one another
  rather than mature in isolation.

  <subsection|Methodology: a connected stack>

  <paragraph|Local singular analysis.> The analytic base consists of
  regularity structures, paracontrolled distributions, multiscale flow
  equations, and problem-specific stochastic objects. The point is not merely
  to renormalise formal products, but to obtain solution maps stable under
  approximation and suitable for coupling, symmetry, and global estimates.
  The breakthroughs of <cite|Hairer2014> and
  <cite|GubinelliImkellerPerkowski2015>, together with the Da
  Prato\UDebussche decomposition <cite|DaPratoDebussche2003>, supply the
  common language.

  <paragraph|Large-field control.> Local subcriticality does not guarantee
  global dynamics. StochFields emphasises coercive PDE estimates,
  coming-down-from-infinity bounds, energy methods, invariant-measure
  arguments, and decompositions that separate rough ultraviolet components
  from smoother but potentially large remainders. This is the nonperturbative
  layer: it must control rare large fields without presupposing the field
  measure one is trying to construct.

  <paragraph|Scale dynamics and stochastic control.> The Gaussian free field
  is exposed progressively along a regularisation scale. Boué\UDupuis
  formulae turn Laplace transforms into control problems; FBSDEs encode the
  response to terminal interactions; Wilson\UPolchinski-type flows encode
  effective interactions and observables. These representations connect
  renormalisation, optimal transport, large deviations, and coupling theory.

  <paragraph|Symmetry and geometry.> Gauge theory requires state spaces on
  which rough connections, gauge actions, and observables coexist.
  DeTurck-type gauges make equations parabolic, while covariance in law and
  uniqueness of symmetry-compatible counterterms permit projection to gauge
  orbits. Supersymmetry drives dimensional reduction in elliptic
  quantisation. Noncommutative algebras replace scalar random variables in
  fermionic sectors.

  <paragraph|Characterisation and observables.> Renormalised
  integration-by-parts formulae, Dyson\USchwinger equations, Kolmogorov
  operators, Malliavin derivatives, and coupling estimates turn a
  construction into information about the law. This layer targets uniqueness,
  correlation decay, phase transitions, operator products, and
  universality\Vthe properties that make a constructed measure a quantum
  field theory rather than merely an invariant distribution.

  <paragraph|Approximation and computation.> Lattice and mollified models
  remain essential. The methodology seeks convergence uniform enough to
  identify counterterms and symmetries, while computational work on complex
  Langevin, diffusion samplers, optimal control, and jump processes tests
  whether the same structural ideas can defeat slow mixing, topology
  barriers, or sign problems.

  <subsection|Programme logic and risk>

  The programme can be read as a loop:

  <\align*>
    <tformat|<table|<row|<cell|<text|regularised
    field>>|<cell|\<longrightarrow\><text|renormalised
    equation>\<longrightarrow\><text|global
    control>>>|<row|<cell|>|<cell|\<longrightarrow\><text|law and
    observables>\<longrightarrow\><text|intrinsic
    characterisation/universality>.>>>>
  </align*>

  Failure at any arrow is informative. A locally meaningful equation may blow
  up; a global process may have an unidentified invariant law; a correct law
  may not be uniquely characterised; a finite-volume construction may fail to
  control the thermodynamic limit. The programme addresses this through
  parallel analytic representations: parabolic, elliptic, hyperbolic,
  variational, algebraic, and computational routes can cross-check one
  another.

  <section|Synthesis: where StochFields sits in 2026>

  <subsection|What has consolidated>

  Three parts of the landscape now look mature enough to serve as
  infrastructure. First, local subcritical renormalisation has multiple
  robust implementations: regularity structures, paracontrolled expansions,
  and multiscale flow equations. Second, several scalar theories now have
  genuinely constructive stochastic-quantisation treatments reaching infinite
  volume and field-theoretic properties. Third, gauge covariance is no longer
  merely formal in low-dimensional Yang\UMills: appropriate rough orbit
  spaces and symmetry-compatible counterterms have been constructed.

  StochFields is well positioned because its original architecture
  anticipated the next bottlenecks rather than stopping at local
  well-posedness. The most active recent papers concentrate on exactly its
  cross-links: coercive large-field estimates after multiscale
  renormalisation; FBSDE and scale-diffusion formulations; uniqueness through
  singular identities; gauge-covariant renormalisation; and noncommutative
  calculi for fermions.

  The broader probabilistic-QFT comparison adds an important benchmark.
  Liouville theory now links a GMC path integral to exact structure
  constants, bootstrap, Segal gluing, and a genuine random metric, while Toda
  theory is beginning the analogous higher-spin and boundary programme.
  StochFields attacks different models and uses different dynamics, but the
  standard of completion is instructive: construction is most persuasive when
  it is followed by intrinsic identities, axioms, exact or quantitative
  observables, and compatibility with geometry.

  <subsection|Highest-value open problems>

  <\enumerate>
    <item><with|font-series|bold|Global three-dimensional gauge dynamics.>
    Local Yang\UMills\UHiggs quantisation and unique covariant mass
    renormalisation are established, but a nonperturbative global process and
    invariant field remain outstanding.

    <item><with|font-series|bold|Intrinsic uniqueness beyond Gaussian
    neighbourhoods.> Integration-by-parts characterisations currently need a
    comparison or integrability class. Removing it would let Dyson\USchwinger
    identities select phases rather than merely identify nearby fields.

    <item><with|font-series|bold|Full-range exponential and periodic fields.>
    FBSDE methods have enlarged the sine\UGordon range, but endpoints and the
    full integrability regime still demand control of scale equations under
    local perturbations.

    <item><with|font-series|bold|Continuum mixed boson\Ufermion models.> The
    algebraic and local singular machinery exists; removal of residual
    cutoffs, globalisation, and asymptotically free regimes are the decisive
    constructive steps.

    <item><with|font-series|bold|Correct complex quantisation at scale.>
    Mathematical correctness criteria have sharpened, yet practical
    certification in realistic lattice systems remains finite and
    statistical. A fruitful route is to combine Lyapunov control,
    Schwinger\UDyson tests, exact reweighting, and learned or nonlocal
    methods.

    <item><with|font-series|bold|From Euclidean to real time.> Hyperbolic
    Gibbs dynamics is a controlled intermediate laboratory, but constructive
    Minkowski fields need operator-valued distributions, spectral structure,
    and analytic continuation or direct noncommutative evolution in a single
    stable framework.

    <item><with|font-series|bold|Interfaces with conformal probability.>
    Liouville and Toda results suggest testing whether Wilson\UItô, FBSDE,
    and singular-generator methods can recover conformal Ward identities,
    gluing laws, or metric observables rather than only the underlying
    Euclidean measure.
  </enumerate>

  <subsection|A practical research agenda>

  A coherent next phase would organise benchmarks around shared outputs
  rather than equations alone. For each target model, one should record: (i)
  the approximation and symmetry class; (ii) the renormalised solution map;
  (iii) global estimates uniform in cutoff and volume; (iv) invariant-law or
  trace identification; (v) intrinsic identities; (vi) quantitative
  observables; and (vii) universality under alternative approximations. This
  common template makes results from CSQ, VAR, KOL, FER, CL, and NDE directly
  comparable.

  The deepest promise of StochFields is the possibility that these are not
  six separate technologies. Wilson\UItô diffusions and FBSDEs can encode
  renormalisation and observables; integration-by-parts identities can
  certify the resulting laws; noncommutative regularity structures can extend
  the local calculus to fermions; coercive estimates can globalise scalar and
  perhaps gauge equations; and computational control or jump processes can
  expose new analytic representations. The project succeeds most fully if a
  field can be constructed, compared, characterised, and computed within one
  stochastic language.

  <section*|Scope and currency>

  Literature metadata and claims were checked against the linked arXiv
  abstracts or journal pages through 14 September 2026. The
  stochastic-quantisation bibliography is complete relative to the stated
  inclusion rule; the wider probabilistic-QFT selection is a curated map of
  major recent advances, not an exhaustive census. People information is
  drawn from the current project roster, with role and research details
  cross-checked against public professional pages. The annotations are
  original summaries, not quoted abstracts.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|3>
    <bibitem*|1><bib-year-section|2015><label|bib-GubinelliImkellerPerkowski2015>M.<nbsp>Gubinelli,
    P.<nbsp>Imkeller<localize|, and >N.<nbsp>Perkowski.
    <newblock>Paracontrolled distributions and singular PDEs.
    <newblock><with|font-shape|italic|Forum of Mathematics, Pi>, 3:0,
    2015.<newblock> <newblock><hlink|10.1017/fmp.2015.2|https://doi.org/10.1017/fmp.2015.2>

    <bibitem*|2><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|3><bib-year-section|2003><label|bib-DaPratoDebussche2003>G.<nbsp>Da
    Prato<localize| and >A.<nbsp>Debussche. <newblock>Strong solutions to the
    stochastic quantization equations. <newblock><with|font-shape|italic|The
    Annals of Probability>, 31(4):1900\U1916, 2003.<newblock>
    <newblock><hlink|10.1214/aop/1068646370|https://doi.org/10.1214/aop/1068646370>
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
    <associate|bib-GubinelliImkellerPerkowski2015|<tuple|1|?>>
    <associate|bib-Hairer2014|<tuple|2|?>>
    <associate|bib-DaPratoDebussche2003|<tuple|3|?>>
  </collection>
</references>