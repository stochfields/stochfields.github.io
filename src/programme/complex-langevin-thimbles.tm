<TeXmacs|2.1.4>

<style|<tuple|notes|stochfields|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <sf-paper-findings|<arg|findings>>

      <sf-paper-outlook|<arg|assessment>>
    </macro>>
  </hide-preamble>

  <notes-header>

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-complex-langevin-thimbles-hero.png|48em|||>>>

  <chapter*|Complex Langevin and Lefschetz thimbles>

  <sf-review-date>

  <notes-abstract|Two ways of using complexified field space to confront the
  sign problem: the stochastic dynamics of complex Langevin and the contour
  geometry of Lefschetz thimbles, with an annotated review through September
  2026.>

  <sf-callout|<with|font-series|bold|Central distinction.> Complex Langevin
  samples a positive probability distribution in the enlarged complexified
  space. A thimble method instead deforms the original integration cycle and
  samples on a real-dimensional submanifold of that space. They share saddle
  geometry, but neither method is simply a noisy version of the other.>

  <sf-contents|<hlink|Why complexify the fields?|#reading-1>; <hlink|Complex
  Langevin: the basic idea|#reading-2>; <hlink|Lefschetz thimbles: the basic
  idea|#reading-3>; <hlink|How the two approaches compare|#reading-4>;
  <hlink|Annotated literature review|#reading-5>; <hlink|What is established,
  and what remains open?|#reading-6>>

  <section|Why complexify the fields?>

  <label|reading-1>

  Consider a finite-dimensional regularisation of a path integral,

  <\equation*>
    \<langle\>O\<rangle\>=<frac|<big|int><rsub|\<bbb-R\><rsup|N>>
    O(x)e<rsup|-S(x)>\<mathd\>x|<big|int><rsub|\<bbb-R\><rsup|N>>
    e<rsup|-S(x)>\<mathd\>x>.
  </equation*>

  For a real action <math|S>, importance sampling requires a finite, nonzero
  partition function <math|0\<less\>Z=<big|int>
  e<rsup|-S(x)>\<mathd\>x\<less\>\<infty\>>. Boundedness of <math|S> from
  below alone is not sufficient on <math|\<bbb-R\><rsup|N>>. For a complex
  action we also assume that the defining integrals exist and the denominator
  is nonzero. At nonzero chemical potential, in real-time formulations, and
  in many fermionic systems, <math|S> is complex. The oscillating phase then
  causes cancellations and an overlap problem: the regions sampled by
  <math|e<rsup|-Re S>> need not be the regions controlling the desired
  integral. This is the numerical sign problem.

  Complexification replaces <math|x\<in\>\<bbb-R\><rsup|N>> by <math|z=x+I
  y\<in\>\<bbb-C\><rsup|N>>. Holomorphicity then permits two very different
  strategies. One may construct a stochastic process for <math|z> and ask
  whether its stationary averages equal the original integral. Or one may
  deform <math|\<bbb-R\><rsup|N>> to a better integration manifold without
  crossing singularities. The first route is complex Langevin; the second
  includes Lefschetz thimbles and finite-flow contour deformations.

  <section|Complex Langevin: the basic idea>

  <label|reading-2>

  <subsection|The process and the hoped-for identity>

  In its simplest form, complex Langevin evolves a complex variable by

  <\equation*>
    \<mathd\>z<rsub|t>=K<around|(|z<rsub|t>|)>\<mathd\>t+
    <sqrt|2>\<mathd\>W<rsub|t>,<space|2em>
    K(z)=-<frac|\<partial\>S|\<partial\>z>(z),
  </equation*>

  with real Brownian noise; variants use different noise and kernels. The
  complex-probability formulation goes back to Parisi
  <cite|Parisi1983ComplexProbabilities>. The simulation samples an ordinary
  positive density <math|P(x,y)> on the complexified space and estimates
  <math|\<bbb-E\><rsub|P>[O(x+I y)]>. The desired conclusion is that these
  averages equal the original complex-weight integral for a suitable class of
  holomorphic observables.

  The formal argument relates the real Fokker--Planck equation for <math|P>
  to a complex Fokker--Planck evolution on the original contour. It
  repeatedly integrates by parts and moves the evolution between the density
  and the observable. Consequently, convergence of trajectories is not
  enough. One also needs decay strong enough to eliminate boundary terms,
  control of poles when the drift is meromorphic, a well-defined evolution on
  the chosen observable space, and selection of the integration cycle
  representing the original theory <cite|AartsSeilerStamatescu2010|AartsGiudiceSeiler2013|SeilerSextyStamatescu2024>.

  <subsection|How correct-looking simulations fail>

  <\description>
    <item*|Runaways and discretisation error.> Large drifts can make a
    discretised trajectory unstable. Adaptive steps control this numerical
    problem, but stability alone says nothing about correctness.

    <item*|Slow decay in noncompact directions.> Broad tails of <math|P>
    produce boundary terms and can make high-growth observables undefined.
    Drift histograms and direct boundary-term measurements probe this failure
    <cite|ShimasakiNagataNishimura2016|SeilerSextyStamatescu2024>.

    <item*|Poles of the drift.> Zeros of a fermion determinant or Jacobian
    make <math|K> meromorphic. Excursions near the divisor can invalidate the
    holomorphic argument, although the presence of poles does not by itself
    decide the outcome <cite|AartsSeilerSextyStamatescu2017|Seiler2020BoundaryTerms>.

    <item*|Wrong stationary sector.> Schwinger--Dyson identities and absence
    of visible boundary terms may still be compatible with an unwanted linear
    combination of integration cycles. Spectral pathologies can likewise
    obstruct convergence to the intended functional
    <cite|SeilerSextyStamatescu2024|MandlEtAl2025>.
  </description>

  Gauge cooling uses complexified gauge transformations to keep
  configurations close to the unitary manifold. Kernels change the drift and
  diffusion while preserving the target formal identities under appropriate
  hypotheses. Both can greatly improve stability, but each introduces a
  design question: which norm or kernel leads the dynamics to the correct
  stationary sector <cite|AartsBongiovanniSeilerSextyStamatescu2013|AlvestadLarsenRothkopf2023>?

  <section|Lefschetz thimbles: the basic idea>

  <label|reading-3>

  <subsection|From oscillatory contours to steepest descent>

  Let <math|z<rsub|\<sigma\>>> be a nondegenerate critical point of the
  holomorphic action. The antiholomorphic gradient flow

  <\equation*>
    <frac|\<mathd\>z<rsub|j>|\<mathd\>\<tau\>>=
    <wide|<frac|\<partial\>S|\<partial\>z<rsub|j>>|\<bar\>>
  </equation*>

  increases <math|Re S> while leaving <math|Im S> constant. With this sign,
  the integration thimble is the unstable manifold: its trajectories approach
  the critical point as <math|\<tau\>\<rightarrow\>-\<infty\>>. Equivalently,
  it is the stable manifold for the negative gradient flow. For example, when
  <math|S(z)=z<rsup|2>/2>, the real axis is the integration thimble, whereas
  the imaginary axis is stable under the displayed upward flow. Under the
  hypotheses of Picard--Lefschetz theory, the original contour is homologous
  to an integer combination of relevant thimbles,

  <\equation*>
    <around|[|\<bbb-R\><rsup|N>|]>= <big|sum><rsub|\<sigma\>>n<rsub|\<sigma\>>
    <around|[|\<cal-J\><rsub|\<sigma\>>|]>.
  </equation*>

  On each thimble the leading phase <math|Im S> is constant, so the most
  violent oscillations disappear. The original value is preserved by contour
  deformation, not by replacing the theory. This geometric formulation is
  rooted in Picard--Lefschetz and Morse theory and was brought into lattice
  field theory as a possible route around the sign problem
  <cite|Witten2011AnalyticContinuation|CristoforettiDiRenzoScorzato2012>.

  <subsection|What remains difficult>

  A thimble is curved, so its tangent-space Jacobian has a residual complex
  phase. Several thimbles may contribute, with relative phases and
  intersection numbers that change at Stokes walls. Long flow makes the phase
  milder but creates separated modes and expensive Jacobians; restricting to
  one saddle can miss essential sectors. Finite-flow or generalised thimbles
  trade some remaining sign problem for better ergodicity
  <cite|FujiiEtAl2013|AlexandruEtAl2016|AlexandruEtAl2022>.

  Tempering in flow time connects modes through less-deformed manifolds.
  Worldvolume methods promote flow time to an additional sampled coordinate,
  reducing the cost of repeated Jacobian calculations. These are algorithmic
  responses to a structural fact: removing phase fluctuations and retaining
  movement between all relevant saddles are competing requirements
  <cite|FukumaUmeda2017|FukumaMatsumotoNamekawa2021|FujisawaEtAl2022>.

  <section|How the two approaches compare>

  <label|reading-4>

  <sf-grid|<sf-card|<with|font-series|bold|Complex Langevin><new-line>Changes
  the sampling dynamics and explores a full <math|2N>-real-dimensional
  complexified space. There is no explicit residual phase, but correctness is
  an analytic property of the stationary distribution and observable
  class.><sf-card|<with|font-series|bold|Thimble and contour
  methods><new-line>Change the integration manifold while preserving its
  homology class. Correct contour accounting is explicit, but tangent
  Jacobians, residual phases, and multimodality must be
  sampled.><sf-card|<with|font-series|bold|Shared geometry><new-line>Critical
  points, singular divisors, attractive and repulsive directions, and
  admissible cycles influence both methods. A Langevin cloud may organise
  around thimble geometry without being supported on a
  thimble.><sf-card|<with|font-series|bold|Different evidence><new-line>A
  credible complex-Langevin result needs tail, boundary-term, identity, and
  cross-method checks. A credible thimble result needs all relevant sectors,
  controlled residual reweighting, and demonstrated mixing.>>

  The relation is therefore productive but not an equivalence. The 2014 study
  by Aarts, Bongiovanni, Seiler, and Sexty found close geometric relations in
  low-dimensional models, together with caveats caused by unstable fixed
  points and singular drift <cite|AartsBongiovanniSeilerSexty2014>. Recent
  kernel and regularisation work makes this relation more operational by
  asking whether one can reshape the effective cycles sampled by complex
  Langevin.

  <section|Annotated literature review>

  <label|reading-5>

  <sf-callout|<with|font-series|bold|How to read the entries.> The first
  paragraph records the result or numerical evidence. The second identifies
  its scope and the remaining logical gap. A criterion quantified over an
  infinite observable space is not described as a finite numerical
  certificate, and evidence from toy models is not promoted to a theorem for
  lattice field theory.>

  <subsection|Correctness, localisation, and singular drift>

  <paperreview|When can complex Langevin be
  trusted?|<cite|AartsSeilerStamatescu2010>|Aarts, Seiler, and Stamatescu
  give the standard formal derivation of correctness and isolate its
  loopholes: insufficient localisation, unjustified integrations by parts,
  and problematic long-time evolution. Simple models show explicitly that
  apparent convergence can give a wrong answer.|This paper set the modern
  diagnostic programme. It explains why monitoring equilibrium alone is
  insufficient, but it does not supply a universal practical certificate for
  interacting field theories.>

  <paperreview|Localised distributions and observable
  tests|<cite|AartsGiudiceSeiler2013>|Aarts, Giudice, and Seiler analyse the
  positive distribution sampled in the complex plane and relate localisation
  to correctness conditions for holomorphic observables. In model cases they
  solve or probe the associated Fokker--Planck equation and identify regimes
  with strip-like support.|The work makes the sampled distribution, rather
  than individual trajectories, the central object. Localisation criteria
  still depend on the growth of the observable class one intends to use.>

  <paperreview|A drift-tail convergence criterion|<cite|ShimasakiNagataNishimura2016>|Shimasaki,
  Nagata, and Nishimura formulate a practical test using the probability
  distribution of the drift magnitude. Exponential-or-faster decay controls
  the integrations by parts behind the complex-Langevin argument in the class
  they analyse.|The histogram is valuable because it detects both excursions
  and singular-drift events. Later results show that favourable drift tails
  do not by themselves exclude selection of an unwanted integration cycle.>

  <paperreview|Zeros of the fermion determinant|<cite|AartsSeilerSextyStamatescu2017>|Aarts,
  Seiler, Sexty, and Stamatescu study the meromorphic drift produced by zeros
  of a fermion determinant. They analyse the formal boundary contributions
  near poles and compare model lessons with heavy-dense and full-QCD
  simulations.|The paper shows that meromorphicity requires monitoring rather
  than an automatic rejection of the method. Its model-dependent conditions
  should not be read as a blanket justification for all determinant zeros.>

  <paperreview|Boundary terms at poles|<cite|Seiler2020BoundaryTerms>|Seiler
  resolves simple one-pole examples and distinguishes transient boundary
  terms at a pole from boundary terms at infinity that survive at long
  Langevin time. The analysis also exposes the importance of choosing the
  correct function space for evolved observables.|The examples sharpen the
  singular-drift problem and prevent several over-simple diagnostics. The
  extension from one-pole models to high-dimensional determinants remains
  nontrivial.>

  <paperreview|Boundary terms and spectrum|<cite|SeilerSextyStamatescu2024>|Seiler,
  Sexty, and Stamatescu separate wrong convergence due to boundary terms from
  nonconvergence caused by bad spectral behaviour. They formulate weighted
  control conditions that constrain both the tails of the stationary measure
  and the growth of evolved holomorphic observables.|The result clarifies why
  an integration-by-parts test and a stability test answer different
  questions. The sufficient hypotheses are stronger than the finite set of
  measurements normally accessible in a simulation.>

  <paperreview|Necessary and sufficient conditions|<cite|MandlEtAl2025>|Mandl,
  Seiler, and Sexty prove that Schwinger--Dyson identities together with
  explicit bounds on a specified algebra of holomorphic observables are
  necessary and sufficient for a probability measure on the complexified
  manifold to represent the target complex density. In toy models the bounds
  detect wrong-cycle convergence missed by conventional checks.|The theorem
  closes a conceptual gap, but checking infinitely many bounds is not a
  practical proof protocol. Its immediate numerical value is falsification: a
  suitable violated bound can rule out correctness without knowing the exact
  answer.>

  <subsection|Thimbles and scalable contour sampling>

  <paperreview|Field theory on a Lefschetz
  thimble|<cite|CristoforettiDiRenzoScorzato2012>|Cristoforetti, Di Renzo,
  and Scorzato propose defining a lattice theory on a thimble, where the
  imaginary part of the action is constant, and outline a Monte Carlo
  algorithm. Their construction makes explicit both the contour-deformation
  justification and the residual phase from the measure.|The paper launched
  the modern lattice-thimble programme. A single-thimble regularisation needs
  justification whenever several saddles contribute, and the tangent
  determinant is computationally demanding.>

  <paperreview|Hybrid Monte Carlo on thimbles|<cite|FujiiEtAl2013>|Fujii and
  collaborators formulate constrained hybrid Monte Carlo on a thimble,
  evolving both configurations and tangent vectors. In a small finite-density
  scalar model the residual phase is mild and the density agrees with complex
  Langevin benchmarks.|The calculation demonstrates feasible sampling on a
  curved thimble. Its favourable residual phase and small volume do not
  settle the multi-thimble or large-system scaling problems.>

  <paperreview|Beyond a single exact thimble|<cite|AlexandruEtAl2016>|Alexandru,
  Basar, Bedaque, Ridgway, and Warrington introduce finite-flow manifolds
  interpolating between a tangent plane and the asymptotic union of thimbles.
  Their model study shows that a manifold need not be an exact thimble to
  reduce the sign problem usefully.|Finite flow supplies a tunable compromise
  between phase cancellation and multimodality. The optimal flow and the cost
  of its Jacobian remain system dependent.>

  <paperreview|Tempering across flow time|<cite|FukumaUmeda2017>|Fukuma and
  Umeda use antiholomorphic flow time as a tempering parameter, so replicas
  at shorter flow connect modes that are separated near the thimble limit. In
  a finite-density Thirring model the method reproduces analytic results
  while addressing both sign and ergodicity problems.|The construction
  directly targets the multi-thimble barrier. Its replica count, flow
  integration, and Jacobian costs motivate later worldvolume algorithms.>

  <paperreview|Worldvolume-tempered thimbles|<cite|FukumaMatsumotoNamekawa2021>|Fukuma,
  Matsumoto, and Namekawa sample the continuous worldvolume swept out by the
  flowed manifolds. Their algorithm avoids computing the flow Jacobian during
  configuration generation and succeeds on the Stephanov random-matrix model,
  where complex Langevin has a known wrong-convergence regime.|The method is
  a substantial algorithmic improvement and includes a statistical error
  analysis. Performance and mixing in large lattice gauge systems remain open
  scaling questions.>

  <paperreview|Fast backpropagating HMC|<cite|FujisawaEtAl2022>|Fujisawa,
  Nishimura, Sakai, and Yosprakob backpropagate the molecular-dynamics force
  from the flowed contour to the original variables, reducing the dominant
  cost by a factor proportional to system size. They test the method on a
  real-time path integral and explain how flow-time sampling can be
  added.|The algorithm advances the practical side of thimble calculations.
  Efficient forces do not remove the need to identify relevant saddles and
  control residual reweighting.>

  <paperreview|A modern contour-deformation
  review|<cite|AlexandruEtAl2022>|Alexandru, Basar, Bedaque, and Warrington
  review Picard--Lefschetz theory, generalised thimbles, sign-optimised
  manifolds, algorithms, and applications across lattice and many-body
  systems.|This is the broadest entry point to the contour literature. Its
  examples also make clear that complexification reorganises rather than
  generically eliminates computational difficulty.>

  <subsection|Recent bridges: kernels, cycles, and learned distributions>

  <paperreview|Learning optimised kernels|<cite|AlvestadLarsenRothkopf2023>|Alvestad,
  Larsen, and Rothkopf use differentiable simulation and prior information to
  optimise kernels for real-time complex Langevin. They extend the reliable
  real-time reach of anharmonic-oscillator benchmarks and relate failures to
  boundary terms and Fokker--Planck spectral behaviour.|The method turns
  kernel choice into an optimisation problem, but the objective contains
  system-specific information. This is a controlled intervention, not an
  automatic solution of an arbitrary sign problem.>

  <paperreview|Kernels select integration
  cycles|<cite|MandlHansenSeilerSexty2024>|Mandl, Hansen, Seiler, and Sexty
  show in polynomial toy models that vanishing boundary terms do not prevent
  a complex-Langevin process from sampling an unwanted combination of cycles.
  They demonstrate that kernels can change which cycle combination is
  represented.|The work gives a geometric interpretation of kernel control
  and explains a failure invisible to older diagnostics. Extending the cycle
  analysis to realistic many-variable gauge systems is still exploratory.>

  <paperreview|Thimble-inspired weight regularisation|<cite|BoguslavskiHotzyMuller2025>|Boguslavski,
  Hotzy, and Müller design additive regularisations that reshape the thimble
  structure of cosine and Polyakov-chain models, then remove the induced bias
  using Dyson--Schwinger identities. Across their tests, correct convergence
  accompanies a single relevant compact thimble.|The paper provides strong
  numerical evidence for a thimble--correctness connection, not a general
  theorem. Suitable local regularisations and tractable bias correction
  become difficult in higher-dimensional lattice theories.>

  <paperreview|Learning the distribution sampled by complex
  Langevin|<cite|AartsHabibiWangZhou2025>|Aarts, Habibi, Wang, and Zhou train
  score-based and energy-based diffusion models on complex-Langevin data for
  a quartic model. Both reproduce observables; the energy-based model
  directly represents an unnormalised positive density and can generate
  further configurations with ordinary MCMC.|This opens a new window on the
  otherwise unknown sampled distribution. As the authors stress, learning a
  distribution from successful complex-Langevin data does not repair a
  complex-Langevin process that already converges incorrectly; field-theory
  scaling remains future work.>

  <paperreview|Complex Langevin with kernels: 2025
  synthesis|<cite|MandlSeilerSexty2025Kernels>|Mandl, Seiler, and Sexty
  synthesise the use of kernels to correct a toy model, connect it with their
  necessary-and-sufficient observable-space conditions, and outline
  machine-learning searches for kernels in heavy-dense QCD.|The contribution
  indicates how correctness theory, cycle control, and learned kernels may
  fit together. The gauge-theory results are preliminary and do not yet
  constitute a general scalable prescription.>

  <section|What is established, and what remains open?>

  <label|reading-6>

  <sf-status-grid|<sf-status-card-rigorous|<sf-status-label|Established
  structure><new-line>Holomorphic contour deformation is exact when the
  deformation stays in the correct relative homology class and all relevant
  cycles and residual phases are included. Complex-Langevin correctness can
  be characterised on specified observable spaces by analytic identities plus
  growth bounds. These are model-independent statements, not promises of an
  efficient algorithm.><sf-status-card-programmatic|<sf-status-label|Open
  programme><new-line>Find finite and scalable diagnostics that are sensitive
  to wrong cycles; design kernels without hidden exact input; control poles,
  gauge cooling, and continuum limits; identify and mix all relevant
  thimbles; and attach reliable systematic errors when no independent exact
  answer is available.>>

  <sf-wide-closing|Complex Langevin and thimble methods should be treated as
  complementary probes of the same complexified geometry. The most convincing
  computations combine analytic control, several diagnostics, and comparison
  with an independent method in a regime where the two overlap.>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|23>
    <bibitem*|1><bib-year-section|2025><label|bib-MandlEtAl2025>M.<nbsp>Mandl,
    E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty. <newblock>Necessary and
    sufficient conditions for correctness of complex langevin.
    <newblock><with|font-shape|italic|Journal of Physics A: Mathematical and
    Theoretical>, 58:495202, 2025.<newblock>
    <newblock><hlink|10.1088/1751-8121/ae2245|https://doi.org/10.1088/1751-8121/ae2245>

    <bibitem*|2><label|bib-MandlSeilerSexty2025Kernels>M.<nbsp>Mandl,
    E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty. <newblock>Complex langevin
    simulations with a kernel. <newblock>2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2512.14153|https://doi.org/10.48550/arXiv.2512.14153>

    <bibitem*|3><label|bib-BoguslavskiHotzyMuller2025>K.<nbsp>Boguslavski,
    P.<nbsp>Hotzy<localize|, and >D.<nbsp>I.<nbsp>Müller. <newblock>Lefschetz
    thimble-inspired weight regularizations for complex langevin simulations.
    <newblock><with|font-shape|italic|SciPost Physics>, 18(3), 2025.
    <newblock>Article 092.<newblock> <newblock><hlink|10.21468/SciPostPhys.18.3.092|https://doi.org/10.21468/SciPostPhys.18.3.092>

    <bibitem*|4><label|bib-AartsHabibiWangZhou2025>G.<nbsp>Aarts,
    D.<nbsp>E.<nbsp>Habibi, L.<nbsp>Wang<localize|, and >K.<nbsp>Zhou.
    <newblock>Combining complex langevin dynamics with score-based and
    energy-based diffusion models. <newblock><with|font-shape|italic|Journal
    of High Energy Physics>, 2025(12):160, 2025.<newblock>
    <newblock><hlink|10.1007/JHEP12(2025)160|https://doi.org/10.1007/JHEP12(2025)160>

    <bibitem*|5><bib-year-section|2024><label|bib-SeilerSextyStamatescu2024>E.<nbsp>Seiler,
    D.<nbsp>Sexty<localize|, and >I.-O.<nbsp>Stamatescu. <newblock>Complex
    langevin: correctness criteria, boundary terms, and spectrum.
    <newblock><with|font-shape|italic|Physical Review D>, 109, 2024.
    <newblock>Article 014509.<newblock> <newblock><hlink|10.1103/PhysRevD.109.014509|https://doi.org/10.1103/PhysRevD.109.014509>

    <bibitem*|6><label|bib-MandlHansenSeilerSexty2024>M.<nbsp>Mandl,
    M.<nbsp>W.<nbsp>Hansen, E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty.
    <newblock>Kernels and integration cycles in complex langevin simulations.
    <newblock>2024.<newblock> <newblock><hlink|10.48550/arXiv.2410.13423|https://doi.org/10.48550/arXiv.2410.13423>

    <bibitem*|7><bib-year-section|2023><label|bib-AlvestadLarsenRothkopf2023>D.<nbsp>Alvestad,
    R.<nbsp>Larsen<localize|, and >A.<nbsp>Rothkopf. <newblock>Towards
    learning optimized kernels for complex langevin.
    <newblock><with|font-shape|italic|Journal of High Energy Physics>,
    2023(4):57, 2023.<newblock> <newblock><hlink|10.1007/JHEP04(2023)057|https://doi.org/10.1007/JHEP04(2023)057>

    <bibitem*|8><bib-year-section|2022><label|bib-FujisawaEtAl2022>G.<nbsp>Fujisawa,
    J.<nbsp>Nishimura, K.<nbsp>Sakai<localize|, and >A.<nbsp>Yosprakob.
    <newblock>Backpropagating hybrid monte carlo algorithm for fast lefschetz
    thimble calculations. <newblock><with|font-shape|italic|Journal of High
    Energy Physics>, 2022(4):179, 2022.<newblock>
    <newblock><hlink|10.1007/JHEP04(2022)179|https://doi.org/10.1007/JHEP04(2022)179>

    <bibitem*|9><label|bib-AlexandruEtAl2022>A.<nbsp>Alexandru,
    G.<nbsp>Basar, P.<nbsp>F.<nbsp>Bedaque<localize|, and
    >N.<nbsp>C.<nbsp>Warrington. <newblock>Complex paths around the sign
    problem. <newblock><with|font-shape|italic|Reviews of Modern Physics>,
    94, 2022. <newblock>Article 015006.<newblock>
    <newblock><hlink|10.1103/RevModPhys.94.015006|https://doi.org/10.1103/RevModPhys.94.015006>

    <bibitem*|10><bib-year-section|2021><label|bib-FukumaMatsumotoNamekawa2021>M.<nbsp>Fukuma,
    N.<nbsp>Matsumoto<localize|, and >Y.<nbsp>Namekawa. <newblock>Worldvolume
    tempered lefschetz thimble method and its error estimation.
    <newblock>2021.<newblock> <newblock><hlink|10.48550/arXiv.2111.14669|https://doi.org/10.48550/arXiv.2111.14669>

    <bibitem*|11><bib-year-section|2020><label|bib-Seiler2020BoundaryTerms>E.<nbsp>Seiler.
    <newblock>Complex langevin: boundary terms at poles.
    <newblock><with|font-shape|italic|Physical Review D>, 102, 2020.
    <newblock>Article 094507.<newblock> <newblock><hlink|10.1103/PhysRevD.102.094507|https://doi.org/10.1103/PhysRevD.102.094507>

    <bibitem*|12><bib-year-section|2017><label|bib-FukumaUmeda2017>M.<nbsp>Fukuma<localize|
    and >N.<nbsp>Umeda. <newblock>Parallel tempering algorithm for
    integration over lefschetz thimbles. <newblock><with|font-shape|italic|Progress
    of Theoretical and Experimental Physics>, 2017(7), 2017.
    <newblock>Article 073B01.<newblock> <newblock><hlink|10.1093/ptep/ptx081|https://doi.org/10.1093/ptep/ptx081>

    <bibitem*|13><label|bib-AartsSeilerSextyStamatescu2017>G.<nbsp>Aarts,
    E.<nbsp>Seiler, D.<nbsp>Sexty<localize|, and >I.-O.<nbsp>Stamatescu.
    <newblock>Complex langevin dynamics and zeroes of the fermion
    determinant. <newblock><with|font-shape|italic|Journal of High Energy
    Physics>, 2017(5):44, 2017.<newblock>
    <newblock><hlink|10.1007/JHEP05(2017)044|https://doi.org/10.1007/JHEP05(2017)044>

    <bibitem*|14><bib-year-section|2016><label|bib-ShimasakiNagataNishimura2016>S.<nbsp>Shimasaki,
    K.<nbsp>Nagata<localize|, and >J.<nbsp>Nishimura. <newblock>On the
    condition for correct convergence in the complex langevin method.
    <newblock>2016.<newblock> <newblock><hlink|10.48550/arXiv.1611.10170|https://doi.org/10.48550/arXiv.1611.10170>

    <bibitem*|15><label|bib-AlexandruEtAl2016>A.<nbsp>Alexandru,
    G.<nbsp>Basar, P.<nbsp>F.<nbsp>Bedaque,
    G.<nbsp>W.<nbsp>Ridgway<localize|, and >N.<nbsp>C.<nbsp>Warrington.
    <newblock>Sign problem and monte carlo calculations beyond lefschetz
    thimbles. <newblock><with|font-shape|italic|Journal of High Energy
    Physics>, 2016(5):53, 2016.<newblock>
    <newblock><hlink|10.1007/JHEP05(2016)053|https://doi.org/10.1007/JHEP05(2016)053>

    <bibitem*|16><bib-year-section|2014><label|bib-AartsBongiovanniSeilerSexty2014>G.<nbsp>Aarts,
    L.<nbsp>Bongiovanni, E.<nbsp>Seiler<localize|, and >D.<nbsp>Sexty.
    <newblock>Some remarks on lefschetz thimbles and complex langevin
    dynamics. <newblock><with|font-shape|italic|Journal of High Energy
    Physics>, 2014(10):159, 2014.<newblock>
    <newblock><hlink|10.1007/JHEP10(2014)159|https://doi.org/10.1007/JHEP10(2014)159>

    <bibitem*|17><bib-year-section|2013><label|bib-FujiiEtAl2013>H.<nbsp>Fujii,
    D.<nbsp>Honda, M.<nbsp>Kato, Y.<nbsp>Kikukawa, S.<nbsp>Komatsu<localize|,
    and >T.<nbsp>Sano. <newblock>Hybrid monte carlo on lefschetz thimbles: a
    study of the residual sign problem. <newblock><with|font-shape|italic|Journal
    of High Energy Physics>, 2013(10):147, 2013.<newblock>
    <newblock><hlink|10.1007/JHEP10(2013)147|https://doi.org/10.1007/JHEP10(2013)147>

    <bibitem*|18><label|bib-AartsGiudiceSeiler2013>G.<nbsp>Aarts,
    P.<nbsp>Giudice<localize|, and >E.<nbsp>Seiler. <newblock>Localised
    distributions and criteria for correctness in complex langevin dynamics.
    <newblock><with|font-shape|italic|Annals of Physics>, 337:238\U260,
    2013.<newblock> <newblock><hlink|10.1016/j.aop.2013.06.019|https://doi.org/10.1016/j.aop.2013.06.019>

    <bibitem*|19><label|bib-AartsBongiovanniSeilerSextyStamatescu2013>G.<nbsp>Aarts,
    L.<nbsp>Bongiovanni, E.<nbsp>Seiler, D.<nbsp>Sexty<localize|, and
    >I.-O.<nbsp>Stamatescu. <newblock>Controlling complex langevin dynamics
    at finite density. <newblock><with|font-shape|italic|European Physical
    Journal A>, 49:89, 2013.<newblock> <newblock><hlink|10.1140/epja/i2013-13089-4|https://doi.org/10.1140/epja/i2013-13089-4>

    <bibitem*|20><bib-year-section|2012><label|bib-CristoforettiDiRenzoScorzato2012>M.<nbsp>Cristoforetti,
    F.<nbsp>Di Renzo<localize|, and >L.<nbsp>Scorzato. <newblock>New approach
    to the sign problem in quantum field theories: high density QCD on a
    lefschetz thimble. <newblock><with|font-shape|italic|Physical Review D>,
    86, 2012. <newblock>Article 074506.<newblock>
    <newblock><hlink|10.1103/PhysRevD.86.074506|https://doi.org/10.1103/PhysRevD.86.074506>

    <bibitem*|21><bib-year-section|2011><label|bib-Witten2011AnalyticContinuation>E.<nbsp>Witten.
    <newblock>Analytic continuation of Chern--Simons theory.
    <newblock><localize|In ><with|font-shape|italic|Chern\USimons Gauge
    Theory: 20 Years After>, <localize|volume><nbsp>50<localize| of
    ><with|font-shape|italic|AMS/IP Studies in Advanced Mathematics>,
    <localize|pages >347\U446. American Mathematical Society, 2011.<newblock>
    <newblock><hlink|10.1090/amsip/050/19|https://doi.org/10.1090/amsip/050/19>

    <bibitem*|22><bib-year-section|2010><label|bib-AartsSeilerStamatescu2010>G.<nbsp>Aarts,
    E.<nbsp>Seiler<localize|, and >I.-O.<nbsp>Stamatescu. <newblock>The
    complex langevin method: when can it be trusted?
    <newblock><with|font-shape|italic|Physical Review D>, 81, 2010.
    <newblock>Article 054508.<newblock> <newblock><hlink|10.1103/PhysRevD.81.054508|https://doi.org/10.1103/PhysRevD.81.054508>

    <bibitem*|23><bib-year-section|1983><label|bib-Parisi1983ComplexProbabilities>G.<nbsp>Parisi.
    <newblock>On complex probabilities. <newblock><with|font-shape|italic|Physics
    Letters B>, 131(4\U6):393\U395, 1983.<newblock>
    <newblock><hlink|10.1016/0370-2693(83)90525-7|https://doi.org/10.1016/0370-2693(83)90525-7>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Complex Langevin and Lefschetz thimbles --
    StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-MandlEtAl2025|<tuple|1|?>>
    <associate|bib-MandlSeilerSexty2025Kernels|<tuple|2|?>>
    <associate|bib-BoguslavskiHotzyMuller2025|<tuple|3|?>>
    <associate|bib-AartsHabibiWangZhou2025|<tuple|4|?>>
    <associate|bib-SeilerSextyStamatescu2024|<tuple|5|?>>
    <associate|bib-MandlHansenSeilerSexty2024|<tuple|6|?>>
    <associate|bib-AlvestadLarsenRothkopf2023|<tuple|7|?>>
    <associate|bib-FujisawaEtAl2022|<tuple|8|?>>
    <associate|bib-AlexandruEtAl2022|<tuple|9|?>>
    <associate|bib-FukumaMatsumotoNamekawa2021|<tuple|10|?>>
    <associate|bib-Seiler2020BoundaryTerms|<tuple|11|?>>
    <associate|bib-FukumaUmeda2017|<tuple|12|?>>
    <associate|bib-AartsSeilerSextyStamatescu2017|<tuple|13|?>>
    <associate|bib-ShimasakiNagataNishimura2016|<tuple|14|?>>
    <associate|bib-AlexandruEtAl2016|<tuple|15|?>>
    <associate|bib-AartsBongiovanniSeilerSexty2014|<tuple|16|?>>
    <associate|bib-FujiiEtAl2013|<tuple|17|?>>
    <associate|bib-AartsGiudiceSeiler2013|<tuple|18|?>>
    <associate|bib-AartsBongiovanniSeilerSextyStamatescu2013|<tuple|19|?>>
    <associate|bib-CristoforettiDiRenzoScorzato2012|<tuple|20|?>>
    <associate|bib-Witten2011AnalyticContinuation|<tuple|21|?>>
    <associate|bib-AartsSeilerStamatescu2010|<tuple|22|?>>
    <associate|bib-Parisi1983ComplexProbabilities|<tuple|23|?>>
  </collection>
</references>