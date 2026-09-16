<TeXmacs|2.1.4>

<style|<tuple|notes|stochfields|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|SQ|<macro|stochastic quantisation>>

    <assign|EQFT|<macro|Euclidean quantum field theory>>

    <assign|PhiFourThree|<macro|<math|\<Phi\><rsup|4><rsub|3>>>>

    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <with|font-series|bold|Results.> <arg|findings>

      <with|font-series|bold|Significance and scope.> <arg|assessment>
    </macro>>
  </hide-preamble>

  <notes-header>

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-probabilistic-qft-hero.png|48em|||>>>

  <chapter*|Probabilistic QFT>

  <sf-review-date>

  <notes-abstract|A selective map beyond stochastic quantisation: Liouville
  CFT, Toda theory, Liouville quantum gravity, conformal welding, and
  model-specific four-dimensional triviality results.>

  <sf-callout|<with|font-series|bold|Abbreviations and method.> GFF means
  Gaussian free field; GMC, Gaussian multiplicative chaos; LQG, Liouville
  quantum gravity; LCFT, Liouville CFT; DOZZ,
  Dorn--Otto--Zamolodchikov--Zamolodchikov; BPZ,
  Belavin--Polyakov--Zamolodchikov; SLE, Schramm--Loewner evolution; and CLE,
  conformal loop ensemble. Each entry states both what a paper proves and
  what remains outside its scope.>

  <sf-contents|<hlink|Scope and conceptual map|#reading-1>; <hlink|Historical
  perspective|#reading-2>; <hlink|Liouville CFT: path integrals, bootstrap,
  and gluing|#reading-3>; <hlink|Toda theory and higher-spin
  symmetry|#reading-4>; <hlink|Liouville quantum gravity as random metric
  geometry|#reading-5>; <hlink|A continuum-limit constraint at the upper
  critical dimension|#reading-6>>

  <section|Probabilistic QFT beyond stochastic quantisation>

  <subsection|Scope and conceptual map>

  <label|reading-1>

  This review concerns continuum fields constructed with probability and the
  random geometries associated with them. Stochastic quantisation is one
  route into this subject, but not its only organising principle. Liouville
  theory, for example, can be defined from a Gaussian free field, its
  constant mode, and curvature terms, using Gaussian multiplicative chaos to
  interpret the exponential interaction.

  For a log-correlated field <math|X> with covariance normalised to have
  singular part <math|log(1/\|x-y\|)>, the subcritical chaos measure is
  obtained schematically as

  <\equation*>
    M<rsub|\<gamma\>><around|(|\<mathd\>x|)>=
    lim<rsub|\<varepsilon\>\<downarrow\>0>
    exp<around|(|\<gamma\>X<rsub|\<varepsilon\>>(x)
    -<frac|\<gamma\><rsup|2>|2>\<bbb-E\>[X<rsub|\<varepsilon\>>(x)<rsup|2>]|)>
    \<mathd\>x,<space|1em>0\<less\>\<gamma\>\<less\>2.
  </equation*>

  The limit is a random measure, not a pointwise exponential. This
  variance-subtracted normalisation makes the regularisation explicit;
  metric-dependent factors enter the full Liouville construction. Its
  equation-based counterpart is discussed in the
  <notes-link|stochastic-quantisation literature
  review|stochastic-quantisation-literature.tm>.

  <subsection|Historical perspective>

  <label|reading-2>

  The modern programme brings together several lines of work. The physics of
  two-dimensional gravity motivated Liouville theory; conformal bootstrap
  sought to recover correlations from symmetry and three-point data; and
  Segal's axioms expressed composition through cutting and gluing surfaces.
  Gaussian multiplicative chaos supplied a way to define exponential fields
  probabilistically. The recent Liouville results connect these ingredients
  through construction, exact constants, spectral analysis, and sewing
  <cite|RhodesVargas2025|GuillarmouKupiainenRhodesVargas2021>.

  Random geometry developed alongside this field-theoretic programme. An area
  measure does not yet define a distance, and a random metric does not by
  itself identify a lattice scaling limit. Keeping these outputs separate
  helps explain both the strength of the results and the work needed to
  connect them.

  <\big-table>
    <\with|par-mode|center|font-size|0.84>
      <tabular*|<tformat|<cwith|1|-1|1|1|cell-halign|r>|<cwith|1|-1|1|1|cell-lborder|0ln>|<cwith|1|-1|2|2|cell-hyphen|t>|<cwith|1|-1|2|2|cell-hmode|exact>|<cwith|1|-1|2|2|cell-width|0.20tex-text-width>|<cwith|1|-1|3|3|cell-hyphen|t>|<cwith|1|-1|3|3|cell-halign|l>|<cwith|1|-1|4|4|cell-hyphen|t>|<cwith|1|-1|4|4|cell-halign|l>|<cwith|1|-1|4|4|cell-rborder|0ln>|<cwith|1|-1|1|-1|cell-valign|c>|<twith|table-width|tex-text-width>|<cwith|1|1|1|-1|cell-tborder|1ln>|<cwith|1|1|1|-1|cell-bborder|1ln>|<cwith|5|5|1|-1|cell-bborder|1ln>|<table|<row|<cell|Layer>|<cell|Mathematical
      output>|<cell|What it does not by itself
      provide>>|<row|<cell|Path-integral construction>|<cell|Finite
      correlation functions and partition functions from GFF/GMC
      data>|<cell|Exact constants, spectral decomposition, or a
      metric>>|<row|<cell|Bootstrap and axioms>|<cell|Spectrum, structure
      constants, conformal blocks, and gluing formulae>|<cell|A
      random-distance geometry or lattice scaling limit>>|<row|<cell|LQG
      geometry>|<cell|Area, boundary length, metric, welding, and
      curve-decorated surfaces>|<cell|The full operator algebra of Liouville
      CFT>>|<row|<cell|Lattice--continuum limits>|<cell|Identification or
      obstruction for scaling limits of microscopic models>|<cell|A general
      construction for unrelated interactions>>>>>

      \;
    </with>
  </big-table|Four complementary meanings of a rigorous probabilistic
  construction in QFT and random geometry.>

  <subsection|Liouville CFT: path integrals, bootstrap, and gluing>

  <label|reading-3>

  <paperreview|Two decades of probabilistic Liouville
  CFT|<cite|RhodesVargas2025>|Rhodes and Vargas trace the probabilistic
  Liouville programme from Gaussian free fields and multiplicative chaos to
  exact correlations, conformal bootstrap, and Riemann-surface geometry.|A
  useful guide to how the constructions fit together. It is a survey; the
  primary papers below supply the hypotheses and proofs of the individual
  results.>

  <paperreview|The DOZZ formula from probability|<cite|KupiainenRhodesVargas2020>|Kupiainen,
  Rhodes, and Vargas identify the three-point constant of the probabilistic
  Liouville theory with the DOZZ formula. BPZ and shift relations turn the
  correlation problem into exact identities for Gaussian multiplicative
  chaos.|This supplies the three-point data used in Liouville bootstrap.
  Higher correlations and gluing still require spectral and analytic
  arguments.>

  <paperreview|A mathematical conformal bootstrap for Liouville
  theory|<cite|GuillarmouKupiainenRhodesVargas2020>|Guillarmou, Kupiainen,
  Rhodes, and Vargas prove the Liouville conformal-bootstrap formula for
  <math|0\<less\>\<gamma\>\<less\>2>. Spectral analysis of the Liouville
  Hamiltonian and probabilistically constructed Virasoro modules decompose
  correlations into three-point constants and conformal blocks.|The theorem
  connects the probabilistic path integral to the bootstrap description. Its
  proof uses the specific spectrum and structure constants of Liouville
  theory.>

  <paperreview|Segal axioms and higher-genus Liouville
  bootstrap|<cite|GuillarmouKupiainenRhodesVargas2021>|The authors realise
  Segal's axioms probabilistically for Liouville theory. Sewing amplitudes
  along circles gives higher-genus bootstrap formulae, with conformal blocks
  depending holomorphically on moduli and spectral weights determined by DOZZ
  constants.|The result makes gluing compatible with the path integral and
  spectral decomposition. Physical boundaries and corners require further
  amplitudes and analysis.>

  <paperreview|Segal amplitudes for Liouville surfaces with
  boundary|<cite|GuillarmouRhodesWu2024>|Guillarmou, Rhodes, and Wu construct
  Liouville amplitudes on surfaces with corners and prove their gluing
  property. They also analyse the half-annulus semigroup and its
  generator.|This first part of the boundary-bootstrap programme establishes
  the amplitudes and their composition. The full boundary spectral
  decomposition is a separate step.>

  <subsection|Toda theory and higher-spin symmetry>

  <label|reading-4>

  <paperreview|Probabilistic construction of Toda
  CFT|<cite|CercleRhodesVargas2021>|Cercl\<#00E9\>, Rhodes, and Vargas
  construct Toda CFTs associated with complex simple Lie algebras from
  vector-valued Gaussian free fields and multiplicative chaos. They prove
  finiteness under Seiberg-type bounds and the expected Weyl-anomaly
  transformation.|The construction extends the probabilistic path integral to
  higher rank. Exact constants and a complete <math|W>-algebra bootstrap are
  further questions, not consequences of existence alone.>

  <paperreview|Boundary Toda from the path
  integral|<cite|CercleHuguenin2024>|Cercl\<#00E9\> and Huguenin construct
  Toda theories on compact hyperbolic surfaces, including surfaces with
  boundary. Outer automorphisms of the Lie algebra yield different boundary
  conditions and a probabilistic form of Cardy's doubling principle.|The
  result defines a family of boundary theories. Identifying their boundary
  states, exact constants, and bootstrap decompositions requires additional
  work.>

  <paperreview|Boundary Toda Ward identities|<cite|CercleHuguenin2024Ward>|For
  <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda theory,
  Cercl\<#00E9\> and Huguenin define descendant fields and prove local and
  global Ward identities for the stress tensor and higher-spin current.|These
  identities establish the expected <math|W>-symmetry for the constructed
  boundary theory. The companion paper develops the singular-vector and BPZ
  consequences.>

  <paperreview|Boundary Toda singular vectors and BPZ
  equations|<cite|CercleHuguenin2025BPZ>|The second paper computes singular
  vectors in <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda and
  derives higher equations of motion for correlations. Under additional
  assumptions, these become BPZ-type differential equations.|The identities
  provide tools for exact correlation calculations. The additional
  assumptions are part of the BPZ statements, and complete boundary structure
  constants are not obtained here.>

  <subsection|Liouville quantum gravity as random metric geometry>

  <label|reading-5>

  <paperreview|Existence and uniqueness of the subcritical LQG
  metric|<cite|GwynneMiller2021>|Gwynne and Miller establish the LQG metric
  for every <math|0\<less\>\<gamma\>\<less\>2>, characterised up to
  deterministic multiplicative normalisation by locality, Weyl scaling, and
  coordinate covariance. It arises as the scaling limit of Liouville
  first-passage percolation and agrees with the earlier <math|<sqrt|8/3>>
  construction.|The metric adds random distance to the GMC area measure.
  Identification with graph-distance limits of general weighted planar maps
  is a separate universality problem.>

  <paperreview|Critical and supercritical LQG
  metrics|<cite|DingGwynne2024>|Ding and Gwynne prove uniqueness of critical
  and supercritical LQG metrics for matter central charge
  <math|<math-up|c><rsub|M>\<in\>[1,25)>, completing the metric
  characterisation across <math|<math-up|c><rsub|M>\<less\>25>. The metrics
  are obtained from Liouville first-passage percolation.|In the supercritical
  regime, singular points can lie at infinite distance from other points. The
  central-charge formulation is therefore not an ordinary extension of the
  subcritical real-coupling picture.>

  <paperreview|Liouville CFT and the quantum zipper|<cite|Ang2023>|Ang
  identifies Liouville CFT descriptions of SLE-decorated LQG surfaces at
  stopping times of the welding dynamics and proves boundary BPZ equations
  for their correlation functions.|The construction links welding, SLE
  martingales, and CFT identities. The specified surface types and stopping
  rules are part of the statements.>

  <paperreview|Critical LQG decorated by <math|<math-up|CLE><rsub|4>>|<cite|AngGwynne2023>|Ang
  and Gwynne show that the regions cut out by an independent
  <math|<math-up|CLE><rsub|4>> on a critical LQG disk are conditionally
  independent critical disks given their quantum boundary lengths. These
  lengths are described by jumps of a <math|3/2>-stable process.|This extends
  the disk-decomposition picture to the critical endpoint. It concerns a
  curve-decorated surface, rather than a general metric or planar-map
  scaling-limit theorem.>

  <paperreview|Radial conformal welding in LQG|<cite|AngYu2024>|Ang and Yu
  weld the two sides of a canonical three-pointed LQG surface and identify
  the interface as a radial SLE curve using imaginary geometry.|The theorem
  adds a radial configuration to the rigorous correspondence between welding
  and SLE. Other markings or topologies can require different welding
  statements.>

  <paperreview|Simultaneous conformal covariance of the LQG
  metric|<cite|Devlin2026>|Devlin proves the coordinate-change formula for
  LQG distance almost surely for all conformal maps simultaneously, matching
  the corresponding formulation for quantum area.|The distinction is in the
  quantifiers: a separate probability-one event for each fixed map does not
  give a single event valid for every map. The theorem makes distance
  intrinsic to the quantum surface in this stronger sense.>

  Continuum-limit theorems can also rule out a proposed interaction. The
  following result provides a contrast to the constructions above.

  <subsection|A continuum-limit constraint at the upper critical dimension>

  <label|reading-6>

  <paperreview|Marginal triviality of four-dimensional Ising and
  <math|\<phi\><rsup|4>>|<cite|AizenmanDuminilCopin2021>|Aizenman and
  Duminil-Copin prove Gaussian scaling limits for critical or near-critical
  nearest-neighbour four-dimensional Ising models and for the lattice
  <math|\<phi\><rsup|4>> models covered by their theorem. Random-current
  methods control the connected four-point function through an improved
  tree-diagram bound.|This constrains interacting continuum limits at the
  upper critical dimension. Its ferromagnetic, model-specific hypotheses do
  not imply triviality of all four-dimensional quantum field theories.>

  <section|What this map shows>

  The results answer different questions: how to define a field, compute its
  correlations, compose its amplitudes, construct its geometry, or identify a
  microscopic scaling limit. Their connections are a major part of the
  subject. Keeping each theorem's output and assumptions explicit makes those
  connections easier to assess.

  <new-page>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|16>
    <bibitem*|1><bib-year-section|2026><label|bib-Devlin2026>C.<nbsp>Devlin
    VI. <newblock>The coordinate change formula for the Liouville quantum
    gravity metric holds for all conformal maps simultaneously.
    <newblock>2026.<newblock> <newblock><hlink|10.48550/arXiv.2603.04640|https://doi.org/10.48550/arXiv.2603.04640>

    <bibitem*|2><bib-year-section|2025><label|bib-RhodesVargas2025>R.<nbsp>Rhodes<localize|
    and >V.<nbsp>Vargas. <newblock>Two decades of probabilistic approach to
    Liouville conformal field theory. <newblock>2025. <newblock>Proceedings
    of the ICM 2026.<newblock> <newblock><hlink|10.48550/arXiv.2509.21053|https://doi.org/10.48550/arXiv.2509.21053>

    <bibitem*|3><label|bib-CercleHuguenin2025BPZ>B.<nbsp>Cerclé<localize| and
    >N.<nbsp>Huguenin. <newblock>Higher-spin symmetry in the
    <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda conformal field
    theory II: singular vectors and BPZ equations. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2503.20548|https://doi.org/10.48550/arXiv.2503.20548>

    <bibitem*|4><bib-year-section|2024><label|bib-GuillarmouRhodesWu2024>C.<nbsp>Guillarmou,
    R.<nbsp>Rhodes<localize|, and >B.<nbsp>Wu. <newblock>Conformal bootstrap
    for surfaces with boundary in Liouville CFT. part 1: Segal axioms.
    <newblock>2024.<newblock> <newblock><hlink|10.48550/arXiv.2408.13133|https://doi.org/10.48550/arXiv.2408.13133>

    <bibitem*|5><label|bib-GuillarmouKupiainenRhodesVargas2020>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Conformal bootstrap in Liouville theory.
    <newblock><with|font-shape|italic|Acta Mathematica>, 233(1):33\U194,
    2024.<newblock> <newblock><hlink|10.4310/ACTA.2024.v233.n1.a2|https://doi.org/10.4310/ACTA.2024.v233.n1.a2>

    <bibitem*|6><label|bib-DingGwynne2024>J.<nbsp>Ding<localize| and
    >E.<nbsp>Gwynne. <newblock>Uniqueness of the critical and supercritical
    Liouville quantum gravity metrics. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 5(1):1\U54, 2024.<newblock>
    <newblock><hlink|10.2140/pmp.2024.5.1|https://doi.org/10.2140/pmp.2024.5.1>

    <bibitem*|7><label|bib-CercleHuguenin2024Ward>B.<nbsp>Cerclé<localize|
    and >N.<nbsp>Huguenin. <newblock>Higher-spin symmetry in the
    <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda conformal field
    theory I: Ward identities. <newblock>2024. <newblock>Revised
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2412.13874|https://doi.org/10.48550/arXiv.2412.13874>

    <bibitem*|8><label|bib-CercleHuguenin2024>B.<nbsp>Cerclé<localize| and
    >N.<nbsp>Huguenin. <newblock>Boundary Toda conformal field theory from
    the path integral. <newblock>2024. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.02888|https://doi.org/10.48550/arXiv.2402.02888>

    <bibitem*|9><label|bib-AngYu2024>M.<nbsp>Ang<localize| and >P.<nbsp>Yu.
    <newblock>Radial conformal welding in Liouville quantum gravity.
    <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2411.19810|https://doi.org/10.48550/arXiv.2411.19810>

    <bibitem*|10><bib-year-section|2023><label|bib-AngGwynne2023>M.<nbsp>Ang<localize|
    and >E.<nbsp>Gwynne. <newblock>Critical Liouville quantum gravity and
    <math|<math-up|CLE><rsub|4>>. <newblock>2023. <newblock>Revised 2024; to
    appear in Annales de l'Institut Henri Poincaré.<newblock>
    <newblock><hlink|10.48550/arXiv.2308.11835|https://doi.org/10.48550/arXiv.2308.11835>

    <bibitem*|11><label|bib-Ang2023>M.<nbsp>Ang. <newblock>Liouville
    conformal field theory and the quantum zipper. <newblock>2023.
    <newblock>To appear in the Annals of Probability; revised 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2301.13200|https://doi.org/10.48550/arXiv.2301.13200>

    <bibitem*|12><bib-year-section|2021><label|bib-GwynneMiller2021>E.<nbsp>Gwynne<localize|
    and >J.<nbsp>Miller. <newblock>Existence and uniqueness of the Liouville
    quantum gravity metric for <math|\<gamma\>\<in\><around|(|0,2|)>>.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    223:213\U333, 2021.<newblock> <newblock><hlink|10.1007/s00222-020-00991-6|https://doi.org/10.1007/s00222-020-00991-6>

    <bibitem*|13><label|bib-GuillarmouKupiainenRhodesVargas2021>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Segal's axioms and bootstrap for Liouville theory.
    <newblock>2021. <newblock>Revised 2025; to appear in Annals of
    Mathematics.<newblock> <newblock><hlink|10.48550/arXiv.2112.14859|https://doi.org/10.48550/arXiv.2112.14859>

    <bibitem*|14><label|bib-CercleRhodesVargas2021>B.<nbsp>Cerclé,
    R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas. <newblock>Probabilistic
    construction of Toda conformal field theories. <newblock>2021.
    <newblock>Revised 2022.<newblock> <newblock><hlink|10.48550/arXiv.2102.11219|https://doi.org/10.48550/arXiv.2102.11219>

    <bibitem*|15><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|16><bib-year-section|2020><label|bib-KupiainenRhodesVargas2020>A.<nbsp>Kupiainen,
    R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas. <newblock>Integrability of
    Liouville theory: proof of the DOZZ formula.
    <newblock><with|font-shape|italic|Annals of Mathematics>, 191(1):81\U166,
    2020.<newblock> <newblock><hlink|10.4007/annals.2020.191.1.2|https://doi.org/10.4007/annals.2020.191.1.2>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Probabilistic QFT -- StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-Devlin2026|<tuple|1|?>>
    <associate|bib-RhodesVargas2025|<tuple|2|?>>
    <associate|bib-CercleHuguenin2025BPZ|<tuple|3|?>>
    <associate|bib-GuillarmouRhodesWu2024|<tuple|4|?>>
    <associate|bib-GuillarmouKupiainenRhodesVargas2020|<tuple|5|?>>
    <associate|bib-DingGwynne2024|<tuple|6|?>>
    <associate|bib-CercleHuguenin2024Ward|<tuple|7|?>>
    <associate|bib-CercleHuguenin2024|<tuple|8|?>>
    <associate|bib-AngYu2024|<tuple|9|?>>
    <associate|bib-AngGwynne2023|<tuple|10|?>>
    <associate|bib-Ang2023|<tuple|11|?>>
    <associate|bib-GwynneMiller2021|<tuple|12|?>>
    <associate|bib-GuillarmouKupiainenRhodesVargas2021|<tuple|13|?>>
    <associate|bib-CercleRhodesVargas2021|<tuple|14|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|15|?>>
    <associate|bib-KupiainenRhodesVargas2020|<tuple|16|?>>
  </collection>
</references>