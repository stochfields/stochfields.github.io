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

  <html-div-class|sf-wide-banner|<image|../../resources/stochfields-probabilistic-qft-hero.png|48em|||>>

  <chapter*|Probabilistic QFT>

  <notes-abstract|A selective map beyond stochastic quantisation: Liouville
  CFT, Toda theory, Liouville quantum gravity, conformal welding, and
  model-specific four-dimensional triviality results.>

  <html-div-class|sf-callout|<with|font-series|bold|Audience and
  abbreviations.> This annotated map is aimed at readers familiar with
  probability and basic conformal field theory (CFT). GFF means Gaussian free
  field; GMC, Gaussian multiplicative chaos; LQG, Liouville quantum gravity;
  LCFT, Liouville CFT; DOZZ, Dorn--Otto--Zamolodchikov--Zamolodchikov; BPZ,
  Belavin--Polyakov--Zamolodchikov; SLE, Schramm--Loewner evolution; and CLE,
  conformal loop ensemble. Each entry states both what a paper proves and
  what remains outside its scope.>

  <section|Probabilistic QFT beyond stochastic quantisation>

  <subsection|Scope and conceptual map>

  Here \Pprobabilistic QFT\Q means rigorous continuum field theory built with
  probability, together with random geometry whose law is defined by such a
  field. This is broader than stochastic quantisation. In Liouville theory,
  for example, the primary construction begins with a Gaussian free field
  <math|X>, its zero mode, curvature terms, and the Gaussian
  multiplicative-chaos limit

  <\equation*>
    M<rsub|\<gamma\>>*<around|(|d*x|)>=lim<rsub|\<varepsilon\>*\<downarrow\>*0>
    \<varepsilon\><rsup|\<gamma\><rsup|2>/2>*e<rsup|\<gamma\>*X<rsub|\<varepsilon\>><around|(|x|)>>*<space|0.17em>d*x,
  </equation*>

  not with a fictitious-time Langevin process. The complementary Langevin
  construction of Liouville CFT is discussed explicitly in the
  <notes-link|annotated stochastic-quantisation
  review|stochastic-quantisation-literature.tm>.

  The recent advances are best understood as a sequence of logically distinct
  achievements. A probabilistic path integral defines correlation functions;
  exact structure constants identify them; conformal bootstrap reconstructs
  higher correlations; Segal axioms control gluing across surfaces; and LQG
  metrics or welding theorems turn the same log-correlated field into random
  geometry. None of these implications is automatic, and the annotations
  below state which layer each paper establishes.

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

  <paperreview|Two decades of probabilistic Liouville
  CFT|<cite|RhodesVargas2025>|Rhodes and Vargas synthesise the probabilistic
  Liouville programme from Gaussian free fields and multiplicative chaos
  through correlation functions, the DOZZ formula, and conformal bootstrap on
  Riemann surfaces. The review is especially useful for tracking which
  physics formulae have become theorems and how analytic, geometric, and
  representation-theoretic inputs fit together.|This is a field map rather
  than a new construction theorem, so it should be read alongside the primary
  papers below. Its retrospective also exposes the remaining frontier:
  boundary theories, higher-rank Toda models, coupling to conformal matter,
  random moduli, and direct links from discrete random surfaces are less
  complete than the closed-surface scalar theory.>

  <paperreview|The DOZZ formula from probability|<cite|KupiainenRhodesVargas2020>|Kupiainen,
  Rhodes, and Vargas prove that the three-point structure constant obtained
  from the probabilistic Liouville path integral equals the explicit
  Dorn--Otto--Zamolodchikov--Zamolodchikov formula. The proof converts BPZ
  and shift relations into an exact integrability statement for Gaussian
  multiplicative chaos.|The theorem fixes the basic numerical input of
  Liouville bootstrap and is one of the clearest examples of probability
  proving a nonperturbative QFT formula. It concerns the scalar
  closed-surface theory and three-point data; reconstruction of general
  correlations, gluing, boundaries, and higher-spin analogues require
  additional results rather than following formally.>

  <paperreview|A mathematical conformal bootstrap for Liouville
  theory|<cite|GuillarmouKupiainenRhodesVargas2020>|Guillarmou, Kupiainen,
  Rhodes, and Vargas prove the conformal-bootstrap representation for
  Liouville correlation functions throughout
  <math|\<gamma\>\<in\><around|(|0,2|)>>. Their argument constructs Virasoro
  highest-weight modules probabilistically and uses spectral analysis of the
  Liouville Hamiltonian to decompose correlations into three-point constants
  and conformal blocks.|This result passes from exact local data to higher
  correlation functions and supplies a rigorous noncompact CFT example of the
  physics bootstrap. The theorem is specific to the Liouville spectrum and
  its exactly known structure constants; it is not a black-box bootstrap
  proof for arbitrary CFTs, boundary conditions, or Toda <math|W>-algebras.>

  <paperreview|Segal axioms and higher-genus Liouville
  bootstrap|<cite|GuillarmouKupiainenRhodesVargas2021>|The authors give a
  probabilistic realisation of Segal's functorial CFT axioms for Liouville
  theory. Gluing amplitudes along boundary circles yields pant-decomposition
  formulae in which conformal blocks depend holomorphically on moduli and the
  spectral measure is built from the DOZZ structure constants.|The advance is
  architectural: the path integral, Hamiltonian spectrum, Virasoro
  representation theory, and geometry of Riemann surfaces become one
  compatible theory. It does not eliminate analytic work near degenerating
  surfaces, and the corresponding theory with physical boundaries and corners
  needs new amplitudes and a boundary spectral analysis.>

  <paperreview|Segal amplitudes for Liouville surfaces with
  boundary|<cite|GuillarmouRhodesWu2024>|Guillarmou, Rhodes, and Wu construct
  Liouville Segal amplitudes on surfaces with corners and prove their gluing
  property. They analyse the half-annulus semigroup and its generator,
  providing the framework needed for the spectral decomposition in the
  boundary-bootstrap programme.|The paper is Part I of that programme, and
  the distinction matters: it establishes the boundary axiomatics and
  analytic machinery, not in isolation the entire boundary spectral theorem
  advertised for a companion work. Its treatment nevertheless opens
  controlled access to boundary conformal blocks, mapping-class-group
  representations, and random-moduli questions.>

  <subsection|Toda theory and higher-spin symmetry>

  <paperreview|Probabilistic construction of Toda
  CFT|<cite|CercleRhodesVargas2021>|Cerclé, Rhodes, and Vargas construct Toda
  conformal field theories associated with complex simple Lie algebras by a
  vector-valued GFF and a family of Gaussian multiplicative-chaos
  interactions. They establish finiteness under Seiberg-type bounds and
  recover the expected Weyl-anomaly transformation under conformal changes of
  background metric.|Toda theory tests whether probabilistic CFT can move
  beyond a scalar field and Virasoro symmetry to higher-rank fields and
  <math|W>-algebras. The construction provides the path integral, but exact
  structure constants and a full higher-spin bootstrap remain much less
  complete than in Liouville theory.>

  <paperreview|Boundary Toda from the path
  integral|<cite|CercleHuguenin2024>|Cerclé and Huguenin construct Toda
  theories on compact hyperbolic Riemann surfaces with and without boundary
  using GFF and GMC methods. Nontrivial outer automorphisms of the Lie
  algebra lead to distinct boundary conditions, including Neumann- and
  Cardy-type models, and make Cardy's doubling principle precise in this
  probabilistic setting.|This extends constructive conformal probability
  simultaneously in geometry, rank, and boundary structure. It is a
  definition-and-existence result rather than a completed boundary bootstrap:
  identifying all boundary states, structure constants, and sewing
  constraints requires further spectral and representation-theoretic work.>

  <paperreview|Boundary Toda Ward identities|<cite|CercleHuguenin2024Ward>|For
  <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda theory, Cerclé and
  Huguenin rigorously define descendant fields and prove local and global
  Ward identities for both the stress--energy tensor and the higher-spin
  current. This establishes that the probabilistically constructed boundary
  theory retains the expected <math|W>-symmetry.|The result answers a
  structural question that is absent in scalar Liouville theory: boundary
  conditions can interact nontrivially with higher-spin symmetry. Part I
  stops at Ward identities; singular vectors and BPZ-type differential
  equations are separate achievements, and neither alone supplies closed
  formulae for all boundary structure constants.>

  <paperreview|Boundary Toda singular vectors and BPZ
  equations|<cite|CercleHuguenin2025BPZ>|The second paper in the series
  computes singular vectors in <math|<with|math-font|Euler|s*l><rsub|3>>
  boundary Toda and turns them into higher equations of motion for
  correlation functions. Under additional assumptions, these identities
  become BPZ-type differential equations, including equations not previously
  available in the physics literature.|This is a concrete step toward exact
  solvability and higher-spin bootstrap, but the conditional wording is
  essential: the BPZ conclusions rely on extra assumptions, and the paper
  does not yet derive the complete boundary structure constants. The pair of
  papers shows how probabilistic definitions can support genuinely new
  algebraic information rather than only justify existing formulae.>

  <subsection|Liouville quantum gravity as random metric geometry>

  <paperreview|Existence and uniqueness of the subcritical LQG
  metric|<cite|GwynneMiller2021>|Gwynne and Miller construct, for every
  <math|\<gamma\>\<in\><around|(|0,2|)>>, the unique LQG metric satisfying
  locality, Weyl scaling, and coordinate-change axioms. They identify it as
  the unique scaling limit of Liouville first-passage percolation and recover
  the previously constructed <math|<sqrt|8/3>>-LQG metric as a special
  case.|This turns the formal tensor <math|e<rsup|\<gamma\>*h>*<around|(|d*x<rsup|2>+d*y<rsup|2>|)>>
  into an actual random distance function, complementing the older GMC area
  measure. The conjectural identification with graph-distance limits of
  general weighted planar maps is not part of the theorem, and quantitative
  metric exponents remain unknown for most <math|\<gamma\>>.>

  <paperreview|Critical and supercritical LQG
  metrics|<cite|DingGwynne2024>|Ding and Gwynne prove uniqueness of LQG
  metrics for matter central charge <math|<math-bf|c><rsub|<math-up|M>>\<in\><around|[|1,25|)>>,
  covering the critical case and a supercritical regime. The metrics arise
  from Liouville first-passage percolation and are uniquely characterised by
  axioms, extending the subcritical metric theory to the full range
  <math|<math-bf|c><rsub|<math-up|M>>\<less\>25>.|The supercritical geometry
  is qualitatively different and should not be described as an ordinary
  <math|\<gamma\>\<in\><around|(|0,2|)>> metric: the usual real coupling is
  replaced by the central-charge parametrisation and singular points appear.
  The result establishes existence and uniqueness, not a complete description
  of topology, geodesics, dimensions, or planar-map limits in that regime.>

  <paperreview|Liouville CFT and the quantum zipper|<cite|Ang2023>|Ang gives
  explicit LCFT descriptions of LQG surfaces decorated by SLE at stopping
  times of the welding dynamics and proves boundary BPZ equations for
  Liouville correlation functions. The work links conformal welding, SLE
  martingales, and CFT identities within one probabilistic construction.|The
  paper is a bridge between operator-style Liouville information and
  random-curve geometry, not merely another welding theorem. Its statements
  concern specified LQG/SLE surface types and stopping rules; extension to a
  complete boundary LCFT and closure under all relevant welding operations
  requires additional work.>

  <paperreview|Critical LQG decorated by <math|<math-up|CLE><rsub|4>>|<cite|AngGwynne2023>|Ang
  and Gwynne show that the regions cut out by an independent
  <math|<math-up|CLE><rsub|4>> on a critical <math|\<gamma\>=2> LQG disk are
  conditionally independent critical LQG disks given their quantum boundary
  lengths. Those lengths are described by the jumps of a <math|3/2>-stable
  process.|The theorem extends the mating and decomposition picture to the
  critical endpoint using limits from subcritical LQG. It provides input for
  supercritical couplings, but it is a statement about a particular
  curve-decorated disk; it does not by itself classify critical LQG metrics
  or prove scaling limits for all critical planar-map models.>

  <paperreview|Radial conformal welding in LQG|<cite|AngYu2024>|Ang and Yu
  weld the two sides of a canonical three-pointed LQG surface and identify
  the interface as a radial SLE curve described by imaginary geometry. This
  adds a radial topology to the set of LQG welding configurations whose
  interface law is rigorously known.|The result enlarges the dictionary
  between quantum surfaces and SLE, with consequences for random planar maps
  and Liouville solvability. It remains geometry-specific: changing marked
  points, force points, boundary weights, or topology can require a new
  welding theorem rather than a direct parameter substitution.>

  <paperreview|Simultaneous conformal covariance of the LQG
  metric|<cite|Devlin2026>|Devlin proves that the coordinate-change formula
  for the LQG distance holds almost surely for all conformal maps
  simultaneously, matching the corresponding all-maps statement for LQG area.
  The result makes precise the description of a quantum surface as an
  equivalence class carrying both area and distance.|The theorem closes a
  subtle quantifier gap: validity for each deterministic conformal map does
  not automatically give one event on which every map works. It strengthens
  the intrinsic geometric formulation of LQG but does not change the open
  problems on metric dimensions, universality from discrete maps, or fine
  geodesic structure.>

  The preceding sections concern positive constructions: fields, amplitudes,
  metrics, and decorated surfaces are built and identified. A balanced map of
  probabilistic QFT must also record obstruction theorems, which determine
  when a proposed interacting continuum limit becomes Gaussian.

  <subsection|A continuum-limit constraint at the upper critical dimension>

  <paperreview|Marginal triviality of four-dimensional Ising and
  <math|\<phi\><rsup|4>>|<cite|AizenmanDuminilCopin2021>|Aizenman and
  Duminil-Copin prove that scaling limits of spin fluctuations for critical
  or near-critical nearest-neighbour four-dimensional Ising-type models are
  Gaussian, with an analogous result for lattice-regularised
  <math|\<lambda\>*\<phi\><rsup|4>> fields as volume diverges and lattice
  spacing vanishes. Random-current representations and a logarithmically
  improved tree-diagram bound quantify the failure of connected four-point
  functions to survive the limit.|This is a probabilistic QFT result of a
  different kind: it proves a non-construction statement for the simplest
  positive scalar interaction at its upper critical dimension. Its hypotheses
  are ferromagnetic and model-specific, so it does not establish triviality
  for every four-dimensional QFT; it does sharply constrain what a stochastic
  or constructive continuum <math|\<phi\><rsup|4><rsub|4>> programme can
  produce.>

  <section|What this map shows>

  Probabilistic QFT now connects several kinds of theorem that should not be
  conflated. Path-integral constructions establish fields and correlations;
  bootstrap and Segal axioms identify algebraic and gluing structures; LQG
  turns a log-correlated field into area, length, metric, and welding
  geometry; and lattice-limit results can either identify a continuum theory
  or prove that a proposed interaction disappears. The productive questions
  lie in the interfaces between these layers, not in treating any one
  construction as a complete definition of QFT.

  For reconstruction and locality, see <notes-link|QFT and Euclidean
  QFT|qft-euclidean-qft.tm>. For equation-based constructions, continue with
  the <notes-link|stochastic-quantisation
  foundations|stochastic-quantisation.tm> and its <notes-link|annotated
  recent literature|stochastic-quantisation-literature.tm>.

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

    <bibitem*|5><label|bib-DingGwynne2024>J.<nbsp>Ding<localize| and
    >E.<nbsp>Gwynne. <newblock>Uniqueness of the critical and supercritical
    Liouville quantum gravity metrics. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 5(1):1\U54, 2024.<newblock>
    <newblock><hlink|10.2140/pmp.2024.5.1|https://doi.org/10.2140/pmp.2024.5.1>

    <bibitem*|6><label|bib-CercleHuguenin2024Ward>B.<nbsp>Cerclé<localize|
    and >N.<nbsp>Huguenin. <newblock>Higher-spin symmetry in the
    <math|<with|math-font|Euler|s*l><rsub|3>> boundary Toda conformal field
    theory I: Ward identities. <newblock>2024. <newblock>Revised
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2412.13874|https://doi.org/10.48550/arXiv.2412.13874>

    <bibitem*|7><label|bib-CercleHuguenin2024>B.<nbsp>Cerclé<localize| and
    >N.<nbsp>Huguenin. <newblock>Boundary Toda conformal field theory from
    the path integral. <newblock>2024. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.02888|https://doi.org/10.48550/arXiv.2402.02888>

    <bibitem*|8><label|bib-AngYu2024>M.<nbsp>Ang<localize| and >P.<nbsp>Yu.
    <newblock>Radial conformal welding in Liouville quantum gravity.
    <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2411.19810|https://doi.org/10.48550/arXiv.2411.19810>

    <bibitem*|9><bib-year-section|2023><label|bib-AngGwynne2023>M.<nbsp>Ang<localize|
    and >E.<nbsp>Gwynne. <newblock>Critical Liouville quantum gravity and
    <math|<math-up|CLE><rsub|4>>. <newblock>2023. <newblock>Revised 2024; to
    appear in Annales de l'Institut Henri Poincaré.<newblock>
    <newblock><hlink|10.48550/arXiv.2308.11835|https://doi.org/10.48550/arXiv.2308.11835>

    <bibitem*|10><label|bib-Ang2023>M.<nbsp>Ang. <newblock>Liouville
    conformal field theory and the quantum zipper. <newblock>2023.
    <newblock>To appear in the Annals of Probability; revised 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2301.13200|https://doi.org/10.48550/arXiv.2301.13200>

    <bibitem*|11><bib-year-section|2021><label|bib-GwynneMiller2021>E.<nbsp>Gwynne<localize|
    and >J.<nbsp>Miller. <newblock>Existence and uniqueness of the Liouville
    quantum gravity metric for <math|\<gamma\>\<in\><around|(|0,2|)>>.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    223:213\U333, 2021.<newblock> <newblock><hlink|10.1007/s00222-020-00991-6|https://doi.org/10.1007/s00222-020-00991-6>

    <bibitem*|12><label|bib-GuillarmouKupiainenRhodesVargas2021>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Segal's axioms and bootstrap for Liouville theory.
    <newblock>2021. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2112.14859|https://doi.org/10.48550/arXiv.2112.14859>

    <bibitem*|13><label|bib-CercleRhodesVargas2021>B.<nbsp>Cerclé,
    R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas. <newblock>Probabilistic
    construction of Toda conformal field theories. <newblock>2021.
    <newblock>Revised 2022.<newblock> <newblock><hlink|10.48550/arXiv.2102.11219|https://doi.org/10.48550/arXiv.2102.11219>

    <bibitem*|14><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|15><bib-year-section|2020><label|bib-KupiainenRhodesVargas2020>A.<nbsp>Kupiainen,
    R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas. <newblock>Integrability of
    Liouville theory: proof of the DOZZ formula.
    <newblock><with|font-shape|italic|Annals of Mathematics>, 191(1):81\U166,
    2020.<newblock> <newblock><hlink|10.4007/annals.2020.191.1.2|https://doi.org/10.4007/annals.2020.191.1.2>

    <bibitem*|16><label|bib-GuillarmouKupiainenRhodesVargas2020>C.<nbsp>Guillarmou,
    A.<nbsp>Kupiainen, R.<nbsp>Rhodes<localize|, and >V.<nbsp>Vargas.
    <newblock>Conformal bootstrap in Liouville theory.
    <newblock>2020.<newblock> <newblock><hlink|10.48550/arXiv.2005.11530|https://doi.org/10.48550/arXiv.2005.11530>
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
    <associate|bib-Devlin2026|<tuple|1|?>>
    <associate|bib-RhodesVargas2025|<tuple|2|?>>
    <associate|bib-CercleHuguenin2025BPZ|<tuple|3|?>>
    <associate|bib-GuillarmouRhodesWu2024|<tuple|4|?>>
    <associate|bib-DingGwynne2024|<tuple|5|?>>
    <associate|bib-CercleHuguenin2024Ward|<tuple|6|?>>
    <associate|bib-CercleHuguenin2024|<tuple|7|?>>
    <associate|bib-AngYu2024|<tuple|8|?>>
    <associate|bib-AngGwynne2023|<tuple|9|?>>
    <associate|bib-Ang2023|<tuple|10|?>>
    <associate|bib-GwynneMiller2021|<tuple|11|?>>
    <associate|bib-GuillarmouKupiainenRhodesVargas2021|<tuple|12|?>>
    <associate|bib-CercleRhodesVargas2021|<tuple|13|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|14|?>>
    <associate|bib-KupiainenRhodesVargas2020|<tuple|15|?>>
    <associate|bib-GuillarmouKupiainenRhodesVargas2020|<tuple|16|?>>
  </collection>
</references>