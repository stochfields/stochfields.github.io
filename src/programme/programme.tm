<TeXmacs|2.1.4>

<style|<tuple|notes|stochfields|notes-meta>>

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

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-research-landscape-no-formula.png|48em|||>>>

  <chapter*|The StochFields programme>

  <notes-abstract|A general introduction to the programme, its open research
  directions, and the thematic reviews that develop each topic.>

  <section*|Research topics>

  This page is the programme hub. It gives the common scientific framework
  below and leads to the more detailed topic pages.

  <sf-grid|<sf-card|<with|font-series|bold|QFT and Euclidean
  QFT><new-line>Wick rotation, Osterwalder--Schrader positivity, Markov
  fields, and Segal's sewing viewpoint.<new-line><notes-link|Read the
  QFT/EQFT overview|qft-euclidean-qft.tm>><sf-card|<with|font-series|bold|Constructive
  QFT><new-line>History, exact constructions, landmark achievements, and a
  map of representative models.<new-line><notes-link|Survey constructive
  QFT|constructive-qft.tm>><sf-card|<with|font-series|bold|Stochastic
  quantisation><new-line>Foundations, constructions, analytic methods, and an
  annotated survey of recent developments.<new-line><notes-link|Read the
  foundations|stochastic-quantisation.tm> \<cdot\> <notes-link|Browse the
  literature review|stochastic-quantisation-literature.tm>><sf-card|<with|font-series|bold|Complex
  Langevin and thimbles><new-line>Complex stochastic dynamics, correctness
  diagnostics, contour deformation, and the geometry of the sign
  problem.<new-line><notes-link|Compare the
  approaches|complex-langevin-thimbles.tm>><sf-card|<with|font-series|bold|Wilson--Itô
  diffusions><new-line>Observables as martingales in resolution and
  renormalisation as stochastic compensation.<new-line><notes-link|Discover
  the approach|wilson-ito.tm>><sf-card|<with|font-series|bold|Variational
  method><new-line>Stochastic control in scale, weak FBSDEs, large
  deviations, focusing measures, and the Markov
  property.<new-line><notes-link|Explore the method and
  applications|variational-method.tm>><sf-card|<with|font-series|bold|Probabilistic
  QFT><new-line>Liouville and Toda conformal field theory, random geometry,
  welding, and continuum-limit results.<new-line><notes-link|See the wider
  field|probabilistic-qft.tm>><sf-card|<with|font-series|bold|Bibliography><new-line>The
  shared source base supporting the programme and all thematic
  reviews.<new-line><notes-link|Browse references|bibliography.tm>>>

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

  <sf-home-figure|<sf-accessible-image|The Ito map carries a universal source
  of noise to a diffusion process: the solution of a stochastic differential
  equation.|<image|../../resources/stochfields-ito-map-final.png|42em|||>>|The
  classical Itô map turns Brownian noise into a diffusion. StochFields asks
  how this paradigm extends to distribution-valued fields when the solution
  map itself must be renormalised.>

  The aim is a calculus for distribution-valued random fields that supports
  construction, comparison, and characterisation in a common language.
  Singular SPDEs are central, alongside stochastic control, renormalisation,
  geometry, and noncommutative probability. A successful construction must
  also establish the properties of the law; solving an equation alone does
  not settle locality, symmetry, or reconstruction.

  <subsection|Open research directions>

  The central question is how stochastic analysis can become a general
  language for constructing and understanding interacting fields. This
  connects problems often studied separately: defining a continuum law,
  describing its local observables, following its evolution across scales,
  and recovering its geometric and quantum structure. The directions below
  are open questions, not separate work packages or claims of completed
  constructions. Their scope depends on the model, dimension, and parameters.

  <subsubsection*|An intrinsic calculus of fields and observables.> Can an
  interacting field be characterised directly in the continuum, rather than
  through the approximation used to construct it? Renormalised
  integration-by-parts identities, singular generators, martingale problems,
  and quasi-invariance under suitable shifts offer complementary starting
  points. A central issue is which identities determine a law, in which class
  of states: different infinite-volume phases may satisfy the same local
  relations.

  The corresponding calculus should also describe composite observables and
  their compatibility across resolutions. The <notes-link|stochastic
  observable viewpoint|wilson-ito.tm> asks for more than conditional
  expectations: locality and integrability must be proved. A further question
  is how pathwise descriptions of singular products can lead to an operator
  product expansion (OPE), expressing short-distance products through local
  fields <cite|HollandsWaldOPE2025>. Relating these two kinds of expansion,
  and establishing the consistency identities needed for a bootstrap
  description, requires additional analysis.

  <subsubsection*|Scale, geometry, and universality.> How can stochastic
  constructions and the renormalisation group be combined beyond the
  superrenormalisable scalar setting? The aim is to understand when different
  microscopic approximations produce the same continuum observables, while
  preserving nonlinear symmetries. Manifold-valued fields, nonlinear sigma
  models, and gauge fields bring geometry into the renormalisation problem.
  Asymptotically free two-dimensional sigma models and four-dimensional
  Yang--Mills theory are long-term motivations, not consequences of the
  existing scalar theory. Geometric flows and quantities monotone under scale
  evolution may suggest estimates, but their relation to a nonperturbative
  stochastic construction has to be established.

  <subsubsection*|From local constructions to large-distance physics.> Which
  bounds survive removal of the ultraviolet cutoff, increasing volume, and
  long stochastic times? These are distinct limits: convergence of a sampling
  dynamics does not by itself settle the spatial infrared problem. Nonlinear
  PDE estimates, couplings, and <notes-link|variational
  representations|variational-method.tm> could connect local constructions to
  phase selection, correlation decay, and dynamical mass generation.
  Integrable two-dimensional theories, including sine-Gordon and Liouville
  theory in appropriate regimes, offer a meeting point between stochastic
  constructions and exact information. The broader question is which
  mechanisms and estimates remain useful when integrability is absent.

  <subsubsection*|Beyond classical probability measures.> What should replace
  the scalar probabilistic calculus for fermionic, operator-valued, or
  complex fields? Grassmann and mixed boson--fermion models call for graded
  stochastic equations and nonperturbative bounds; noncommutative equations
  raise questions about singular field operators and continuum limits of
  quantum systems. For complex weights, <notes-link|complex Langevin and
  contour methods|complex-langevin-thimbles.tm> must address correctness, not
  merely convergence to a stationary process. These are different
  mathematical settings, with different notions of expectation and
  positivity. Connecting them to quantum field theory also requires the
  appropriate reconstruction: in the Euclidean approach, reflection
  positivity, symmetry, and the remaining reconstruction hypotheses must be
  checked. An auxiliary stochastic or hyperbolic evolution is not
  automatically physical quantum time.

  <subsubsection*|Quantitative bridges between analysis and computation.> Can
  finite approximations retain enough locality, symmetry, and stability to
  support rigorous conclusions about a field theory? This includes controlled
  truncations of scale flows, error bounds for observables, and
  computer-assisted renormalisation. Tensor renormalisation provides a
  concrete testing ground: rigorous computer-assisted bounds near a
  high-temperature fixed point illustrate the approach
  <cite|EbelKennedyRychkov2025>. Extending such control towards nontrivial
  critical fixed points is a further goal, not something established by
  numerical convergence alone. The same demand for quantitative error control
  should inform stochastic simulation and comparisons between constructions.

  These directions meet in a common task: to connect a construction of the
  field with a calculus of its observables and a description of its behaviour
  across scales. Progress may take the form of a robust estimate, an
  intrinsic characterisation, or a controlled approximation, as well as a new
  model. The thematic reviews distinguish such intermediate results from
  complete constructions and identify the assumptions each requires.

  <subsection|Methods and their roles>

  <subsubsection*|Resolve the singularities.> The Da Prato--Debussche
  decomposition, regularity structures, and paracontrolled distributions
  separate stochastic singularities from the remaining analysis
  <cite|DaPratoDebussche2003|Hairer2014|GubinelliImkellerPerkowski2015>.
  Multiscale flow equations provide a complementary organisation. The goal is
  a renormalised solution theory stable under approximation.

  <subsubsection*|Control large fields.> Local solvability does not prevent
  explosion or give estimates uniform in volume. Coercive energy bounds,
  maximum principles, and coming-down-from-infinity estimates address these
  questions. In a direct construction, the bounds must not presuppose the
  invariant measure being sought.

  <subsubsection*|Evolve in resolution.> Stochastic control and
  forward--backward equations describe how an interaction changes as Gaussian
  fluctuations are revealed. The Bou\<#00E9\>--Dupuis variational formula and
  Polchinski flow relate this scale evolution to partition functions and
  effective potentials <cite|BoueDupuis1998|BarashkovGubinelli2020>.
  Stochastic observables add a language for compatible local predictions;
  locality of the resulting coefficients remains a condition to prove.

  <subsubsection*|Preserve symmetry.> Gauge fields require rough connections
  and gauge actions to be defined on compatible state spaces. Gauge fixing
  can make an equation parabolic, but the limiting dynamics must descend to
  gauge orbits. Fermionic models instead require graded expectations and a
  noncommutative calculus. Both directions extend the scalar theory rather
  than simply changing its coefficients.

  <subsubsection*|Identify the law and its observables.> Integration-by-parts
  identities, generators, and coupling estimates connect a construction to
  uniqueness, correlations, and universality. Lattice and smoothed models
  remain essential for checking which identities and symmetries survive the
  continuum limit. Computational methods add a separate requirement: evidence
  that the process samples the intended theory.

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

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|7>
    <bibitem*|1><bib-year-section|2025><label|bib-HollandsWaldOPE2025>S.<nbsp>Hollands<localize|
    and >R.<nbsp>M.<nbsp>Wald. <newblock>The operator product expansion in
    quantum field theory. <newblock><localize|In
    ><with|font-shape|italic|Encyclopedia of Mathematical Physics>,
    <localize|volume><nbsp>5, <localize|pages >382\U391. Academic Press,
    2025.<newblock> <newblock><hlink|10.1016/B978-0-323-95703-8.00087-2|https://doi.org/10.1016/B978-0-323-95703-8.00087-2>

    <bibitem*|2><label|bib-EbelKennedyRychkov2025>N.<nbsp>Ebel,
    T.<nbsp>Kennedy<localize|, and >S.<nbsp>Rychkov. <newblock>Tensor
    renormalization group meets computer assistance. <newblock>2025.
    <newblock>ArXiv:2506.03247, version 2, revised June 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2506.03247|https://doi.org/10.48550/arXiv.2506.03247>

    <bibitem*|3><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|4><bib-year-section|2015><label|bib-GubinelliImkellerPerkowski2015>M.<nbsp>Gubinelli,
    P.<nbsp>Imkeller<localize|, and >N.<nbsp>Perkowski.
    <newblock>Paracontrolled distributions and singular PDEs.
    <newblock><with|font-shape|italic|Forum of Mathematics, Pi>, 3, 2015.
    <newblock>Article e6.<newblock> <newblock><hlink|10.1017/fmp.2015.2|https://doi.org/10.1017/fmp.2015.2>

    <bibitem*|5><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|6><bib-year-section|2003><label|bib-DaPratoDebussche2003>G.<nbsp>Da
    Prato<localize| and >A.<nbsp>Debussche. <newblock>Strong solutions to the
    stochastic quantization equations. <newblock><with|font-shape|italic|The
    Annals of Probability>, 31(4):1900\U1916, 2003.<newblock>
    <newblock><hlink|10.1214/aop/1068646370|https://doi.org/10.1214/aop/1068646370>

    <bibitem*|7><bib-year-section|1998><label|bib-BoueDupuis1998>M.<nbsp>Boué<localize|
    and >P.<nbsp>Dupuis. <newblock>A variational representation for certain
    functionals of Brownian motion. <newblock><with|font-shape|italic|The
    Annals of Probability>, 26(4):1641\U1659, 1998.<newblock>
    <newblock><hlink|10.1214/aop/1022855876|https://doi.org/10.1214/aop/1022855876>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|The StochFields programme -- StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-HollandsWaldOPE2025|<tuple|1|?>>
    <associate|bib-EbelKennedyRychkov2025|<tuple|2|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|3|?>>
    <associate|bib-GubinelliImkellerPerkowski2015|<tuple|4|?>>
    <associate|bib-Hairer2014|<tuple|5|?>>
    <associate|bib-DaPratoDebussche2003|<tuple|6|?>>
    <associate|bib-BoueDupuis1998|<tuple|7|?>>
  </collection>
</references>