<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|stochfields>>

<\body>
  <notes-header>

  <html-div-class|sf-hero|<html-div-class|sf-hero-copy|<html-div-class|sf-kicker|UKRI
  Horizon Europe Guarantee award \<cdot\> <hlink|UKRI research record:
  EP/Z534328/1|https://gtr.ukri.org/projects?ref=EP/Z534328/1> \<cdot\> April 2025 \U April
  2030><html-div-class|sf-title|Stochastic analysis of quantum
  fields><html-div-class|sf-lead|StochFields develops a pathwise language for
  interacting random fields: constructing, comparing, characterising, and
  computing quantum and statistical fields through stochastic
  equations.>><html-div-class|sf-logo|<image|../resources/stochfields-logo-gradient-v4.png|18em|||>>>

  <notes-abstract|A research programme connecting singular stochastic PDEs,
  constructive quantum field theory, renormalisation, geometry,
  noncommutative probability, and computation.>

  <html-div-class|sf-slide-figure|<image|../resources/stochfields-quantisation-map.svg|42em|||><html-div-class|sf-slide-caption|The
  stochastic quantisation map from the 2024 programme slides, retained as
  vector artwork.>>

  <html-div-class|sf-grid|<html-div-class|sf-card|<with|font-series|bold|The
  programme><new-line>Objectives, six connected research strands, methods,
  risks, and a practical agenda.<new-line><notes-link|Explore the
  programme|programme.tm>><html-div-class|sf-card|<with|font-series|bold|QFT
  and Euclidean QFT><new-line>Osterwalder--Schrader positivity, Nelson's Markov
  fields, and Segal's sewing view of locality.<new-line><notes-link|Follow the
  reconstruction|qft-euclidean-qft.tm>><html-div-class|sf-card|<with|font-series|bold|Stochastic
  quantisation><new-line>A conceptual guide and annotated review of
  forty-four recent works, organised as foundations and a separately
  signposted literature map.<new-line><notes-link|Read the
  foundations|stochastic-quantisation.tm> \<cdot\>
  <notes-link|Browse recent work|stochastic-quantisation-literature.tm>><html-div-class|sf-card|<with|font-series|bold|Wilson--Ito
  diffusions><new-line>Observables as martingales in resolution and
  renormalisation as stochastic compensation.<new-line><notes-link|Discover
  the approach|wilson-ito.tm>><html-div-class|sf-card|<with|font-series|bold|Probabilistic
  QFT><new-line>Liouville CFT, Toda theory, random geometry, conformal welding,
  and model-specific four-dimensional triviality results.<new-line><notes-link|See the wider
  field|probabilistic-qft.tm>><html-div-class|sf-card|<with|font-series|bold|People
  and collaborations><new-line>Researchers and the wider StochFields
  network.<new-line><notes-link|Meet the network|people.tm>><html-div-class|sf-card|<with|font-series|bold|Bibliography><new-line>The
  complete source base of more than two hundred records for the programme and its literature
  reviews.<new-line><notes-link|Browse references|bibliography.tm>>>

  <section*|From measures to pathwise fields>

  Classical constructive field theory often starts from a Gaussian free
  field and defines an interacting law through a renormalised Gibbs weight.
  StochFields develops a complementary horizontal viewpoint. We seek a
  measurable solution map <math|\<cal-I\>> such that

  <\equation*>
    \<phi\>=\<cal-I\><around|(|\<xi\>|)>,<space|2em>\<cal-I\><rsub|#>*\<bbb-P\><rsub|\<xi\>>=\<mu\>,
  </equation*>

  where the source <math|\<xi\>> is Gaussian noise and <math|\<mu\>> is the
  interacting field. This remains meaningful even when the target and its
  Gaussian reference are mutually singular. The equation becomes at once a
  construction, a coupling, and a way to expose symmetry, locality,
  coercivity, martingales, and observables.

  <section*|Six connected research strands>

  <\description>
    <item*|Constructive stochastic quantisation (CSQ).> Scalar, gauge, and
    elliptic models; global dynamics, invariant laws, correlations, and phase
    structure.

    <item*|Variational methods and renormalisation group (VAR).> Stochastic
    control, forward\Ubackward equations, Hamilton\UJacobi\UBellman flows, and
    Wilsonian scale dynamics.

    <item*|Kolmogorov operators (KOL).> Intrinsic characterisation through
    singular generators, integration by parts, and Dyson\USchwinger
    identities.

    <item*|Fermionic quantisation (FER).> Grassmann variables,
    noncommutative probability, and mixed boson\Ufermion models.

    <item*|Complex Langevin (CL).> Stability and correctness beyond positive
    Gibbs weights, with mathematically informed diagnostics and computation.

    <item*|Noncommutative differential equations (NDE).> Operator-valued
    distributions, noncommutative PDEs, quantum spin limits, and routes
    towards Minkowski fields.
  </description>

  <section*|A shared methodological stack>

  Local singular analysis controls renormalised products and stable solution
  maps. Coercive estimates and energy methods address the large-field
  problem. Scale dynamics connect stochastic control to renormalisation.
  Geometry and algebra preserve gauge, supersymmetric, and fermionic
  structures. Integration-by-parts identities and couplings turn existence
  into information about the law, while lattice and mollified models connect
  analysis to universality and computation.

  <html-div-class|sf-callout|The programme is organised around shared outputs,
  not equations alone: approximation and symmetry class, renormalised
  solution map, global cutoff-uniform estimates, law identification,
  intrinsic identities, quantitative observables, and universality.>

  <section*|Research network>

  The programme brings together its core team, current project researchers,
  and collaborators across stochastic analysis, constructive QFT, geometry,
  renormalisation, gauge theory, and noncommutative probability. The people
  page maintains the precise, dated roster and links to public profiles.

  <notes-link|People and collaborations|people.tm> \<cdot\>
  <hlink|Stochastic-quantisation foundations|stochastic-quantisation.tm#sq-foundations>
  \<cdot\> <notes-link|Annotated stochastic-quantisation literature|stochastic-quantisation-literature.tm>
  \<cdot\> <notes-link|Annotated probabilistic-QFT review|probabilistic-qft.tm>

  \;

  <hrule>

  <\small>
    These pages are written in <hlink|GNU TeXmacs|https://www.texmacs.org>
    and published as static HTML from their native TeXmacs sources.

    Source material and literature were checked through 14 September 2026.
  </small>
</body>

<\initial>
  <\collection>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>
