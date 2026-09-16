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

  <section|How to read the reviews>

  The reviews follow the programme from basic principles to individual
  results. The QFT page explains Euclidean fields and reconstruction; the
  stochastic-quantisation pages develop equation-based constructions; the
  Wilson--Ito guide introduces stochastic observables. The probabilistic-QFT
  review places these methods alongside conformal field theory and random
  geometry.

  The annotated selections concentrate on work from 2016 to September 2026,
  with earlier references for the foundations. They are organised by model
  and mathematical question, not intended as exhaustive bibliographies. Each
  annotation distinguishes the result from its hypotheses and possible
  extensions. The model panorama on the foundations page retains its explicit
  May 2024 reference date.

  <section*|Programme at a glance>

  <\html-div-class|sf-slide-gallery>
    <html-div-class|sf-slide-figure|<image|../../resources/stochfields-research-landscape-no-formula.png|42em|||>>

    <html-div-class|sf-slide-figure|<image|../../resources/stochfields-ito-map-final.png|42em|||>>

    <html-div-class|sf-slide-figure|<image|../../resources/stochfields-programme-timeline.svg|42em|||>>
  </html-div-class>

  <section|The StochFields programme>

  <subsection|From measures to pathwise fields>

  StochFields develops stochastic methods for constructing and studying
  nonlinear random fields. Euclidean quantum field theory provides its main
  examples: fields are typically distributions, their nonlinear products need
  renormalisation, and their laws must retain the symmetries and positivity
  needed for quantum reconstruction.

  A familiar starting point is a Gibbs perturbation of a Gaussian free field
  measure <math|\<mu\><rsub|0>>:

  <\equation*>
    \<mu\><around|(|\<mathd\>\<phi\>|)>=Z<rsup|-1>
    exp<around|(|-V<around|(|\<phi\>|)>|)>
    \<mu\><rsub|0><around|(|\<mathd\>\<phi\>|)>.
  </equation*>

  This formula is first interpreted with short-distance and volume cutoffs.
  Removing them may produce a law singular with respect to the free field, so
  a density need not survive the limit.

  A complementary approach constructs the field from noise through a
  measurable solution map:

  <\equation*>
    \<phi\>=\<cal-I\><around|(|\<xi\>|)>,<space|2em>
    \<cal-I\><rsub|#>\<bbb-P\><rsub|\<xi\>>=\<mu\>.
  </equation*>

  Here <math|\<xi\>> is the driving noise and the second identity says that
  the solution has the desired law. A stochastic equation can make this map
  explicit enough to analyse: dissipation controls large fields, couplings
  compare different laws, and scale-dependent martingales describe
  observables. The representation remains meaningful even when no density
  relative to the Gaussian reference exists.

  The aim is a calculus for distribution-valued random fields that supports
  construction, comparison, and characterisation in a common language.
  Singular SPDEs are central, alongside stochastic control, renormalisation,
  geometry, and noncommutative probability. A successful construction must
  also establish the properties of the law; solving an equation alone does
  not settle locality, symmetry, or reconstruction.

  <subsection|Six research strands>

  The strands are constructive stochastic quantisation (CSQ), variational
  methods and renormalisation (VAR), singular Kolmogorov operators (KOL),
  fermionic quantisation (FER), complex Langevin (CL), and noncommutative
  differential equations (NDE). The table summarises their objects and
  research aims.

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

  These are research directions, not a list of completed results. Scalar
  constructions provide a testing ground for methods that are harder to
  extend to gauge degeneracy, fermionic variables, and complex weights.
  Progress in one strand can supply estimates or identities needed in
  another; the thematic reviews record the scope of the available theorems.

  <subsection|Methods and their roles>

  <paragraph|Resolve the singularities.> The Da Prato--Debussche
  decomposition, regularity structures, and paracontrolled distributions
  separate stochastic singularities from the remaining analysis
  <cite|DaPratoDebussche2003|Hairer2014|GubinelliImkellerPerkowski2015>.
  Multiscale flow equations provide a complementary organisation. The goal is
  a renormalised solution theory stable under approximation.

  <paragraph|Control large fields.> Local solvability does not prevent
  explosion or give estimates uniform in volume. Coercive energy bounds,
  maximum principles, and coming-down-from-infinity estimates address these
  questions. In a direct construction, the bounds must not presuppose the
  invariant measure being sought.

  <paragraph|Evolve in resolution.> Stochastic control and forward--backward
  equations describe how an interaction changes as Gaussian fluctuations are
  revealed. The Bou\<#00E9\>--Dupuis variational formula and Polchinski flow
  relate this scale evolution to partition functions and effective potentials
  <cite|BoueDupuis1998|BarashkovGubinelli2020>. Stochastic observables add a
  language for compatible local predictions; locality of the resulting
  coefficients remains a condition to prove.

  <paragraph|Preserve symmetry.> Gauge fields require rough connections and
  gauge actions to be defined on compatible state spaces. Gauge fixing can
  make an equation parabolic, but the limiting dynamics must descend to gauge
  orbits. Fermionic models instead require graded expectations and a
  noncommutative calculus. Both directions extend the scalar theory rather
  than simply changing its coefficients.

  <paragraph|Identify the law and its observables.> Integration-by-parts
  identities, generators, and coupling estimates connect a construction to
  uniqueness, correlations, and universality. Lattice and smoothed models
  remain essential for checking which identities and symmetries survive the
  continuum limit. Computational methods add a separate requirement: evidence
  that the process samples the intended theory.

  <subsection|Research questions>

  The reviews point to several recurring questions. Their status depends on
  the model, parameters, and notion of solution; the list below describes the
  programme's direction as of September 2026.

  <\description>
    <item*|Global dynamics and continuum limits.> How can local
    renormalisation be combined with estimates that survive long times,
    removal of the ultraviolet cutoff, and increasing volume? Scalar models
    offer substantial examples; gauge and mixed-field models pose further
    difficulties.

    <item*|Characterisation and phases.> In what class of measures do
    renormalised integration-by-parts identities determine the field?
    Uniqueness must be distinguished from phase selection: different
    infinite-volume phases can satisfy the same local identities, with
    boundary conditions or other state information selecting among them.

    <item*|Local observables across scales.> Can effective forces and
    composite observables be constructed with the required locality and
    integrability? The Wilson--Ito framework formulates this question
    directly; a nonlocal conditional expectation is only a starting point.

    <item*|Beyond positive scalar measures.> Which estimates extend to
    Grassmann fields, gauge orbits, manifold-valued fields, and complex
    weights? In complex Langevin, convergence to a stationary process must be
    separated from correctness of the sampled expectations.

    <item*|Quantum reconstruction.> Which stochastic constructions give
    reflection positivity, Euclidean symmetry, and the other hypotheses
    needed for a Lorentzian theory? Hyperbolic Gibbs dynamics is useful in
    its own right, but its evolution parameter is not automatically
    quantum-mechanical real time.
  </description>

  <subsection|Connections with the wider field>

  Liouville theory provides a useful comparison: probabilistic path
  integrals, exact correlations, conformal bootstrap, and gluing theorems
  establish different parts of one field theory. Related random-geometry
  constructions add area, distance, and welding. These achievements do not
  follow from a single existence theorem, and their connections require
  additional work. The <notes-link|probabilistic-QFT
  review|probabilistic-qft.tm> explains the distinctions and the developments
  in higher-rank Toda theory.

  The same distinction guides StochFields. For each model, the useful
  questions are what has been constructed, which cutoffs have been removed,
  which identities and symmetries hold, and whether the result is unique.
  This makes different stochastic representations comparable without treating
  them as interchangeable.

  <section*|Scope and currency>

  This overview was revised in September 2026. The linked reviews give
  model-specific statements and references, with explicit dates where the
  state of the literature matters. The bibliographies are curated reading
  guides, not claims of complete coverage.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|5>
    <bibitem*|1><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|2><bib-year-section|2015><label|bib-GubinelliImkellerPerkowski2015>M.<nbsp>Gubinelli,
    P.<nbsp>Imkeller<localize|, and >N.<nbsp>Perkowski.
    <newblock>Paracontrolled distributions and singular PDEs.
    <newblock><with|font-shape|italic|Forum of Mathematics, Pi>, 3:0,
    2015.<newblock> <newblock><hlink|10.1017/fmp.2015.2|https://doi.org/10.1017/fmp.2015.2>

    <bibitem*|3><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|4><bib-year-section|2003><label|bib-DaPratoDebussche2003>G.<nbsp>Da
    Prato<localize| and >A.<nbsp>Debussche. <newblock>Strong solutions to the
    stochastic quantization equations. <newblock><with|font-shape|italic|The
    Annals of Probability>, 31(4):1900\U1916, 2003.<newblock>
    <newblock><hlink|10.1214/aop/1068646370|https://doi.org/10.1214/aop/1068646370>

    <bibitem*|5><bib-year-section|1998><label|bib-BoueDupuis1998>M.<nbsp>Boué<localize|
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
    <associate|bib-BarashkovGubinelli2020|<tuple|1|?>>
    <associate|bib-GubinelliImkellerPerkowski2015|<tuple|2|?>>
    <associate|bib-Hairer2014|<tuple|3|?>>
    <associate|bib-DaPratoDebussche2003|<tuple|4|?>>
    <associate|bib-BoueDupuis1998|<tuple|5|?>>
  </collection>
</references>

<\auxiliary>
  <\collection>
    <\associate|bib>
      DaPratoDebussche2003

      Hairer2014

      GubinelliImkellerPerkowski2015

      BoueDupuis1998

      BarashkovGubinelli2020
    </associate>
    <\associate|table>
      <tuple|normal|<surround|<hidden-binding|<tuple>|1>||The six connected
      work strands and their principal targets.>|<pageref|auto-8>>
    </associate>
    <\associate|toc>
      <vspace*|2fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|font-size|<quote|1.19>|The
      StochFields programme> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-1><vspace|1fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Research
      topics> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-2><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|1<space|2spc>How
      to read the reviews> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-3><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Programme
      at a glance> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-4><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|2<space|2spc>The
      StochFields programme> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-5><vspace|0.5fn>

      <with|par-left|<quote|1tab>|2.1<space|2spc>From measures to pathwise
      fields <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-6>>

      <with|par-left|<quote|1tab>|2.2<space|2spc>Six research strands
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-7>>

      <with|par-left|<quote|1tab>|2.3<space|2spc>Methods and their roles
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-9>>

      <with|par-left|<quote|3tab>|Resolve the singularities.
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-10>>

      <with|par-left|<quote|3tab>|Control large fields.
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-11>>

      <with|par-left|<quote|3tab>|Evolve in resolution.
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-12>>

      <with|par-left|<quote|3tab>|Preserve symmetry.
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-13>>

      <with|par-left|<quote|3tab>|Identify the law and its observables.
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-14>>

      <with|par-left|<quote|1tab>|2.4<space|2spc>Research questions
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-15>>

      <with|par-left|<quote|1tab>|2.5<space|2spc>Connections with the wider
      field <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-16>>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Scope
      and currency> <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-17><vspace|0.5fn>

      <vspace*|1fn><with|font-series|<quote|bold>|math-font-series|<quote|bold>|Bibliography>
      <datoms|<macro|x|<repeat|<arg|x>|<with|font-series|medium|<with|font-size|1|<space|0.2fn>.<space|0.2fn>>>>>|<htab|5mm>>
      <no-break><pageref|auto-18><vspace|0.5fn>
    </associate>
  </collection>
</auxiliary>