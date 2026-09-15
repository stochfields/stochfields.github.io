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

  <html-div-class|sf-wide-banner|<image|../../resources/stochfields-stochastic-quantisation-hero.png|48em|||>>

  <chapter*|Stochastic quantisation>

  <notes-abstract|A two-part review of stochastic quantisation. This page
  develops the foundations, constructions, and analytic techniques; a
  companion page gives an annotated review of forty-four recent works.>

  <html-div-class|sf-callout|<with|font-series|bold|Audience and notation.>
  This page is written for readers with graduate probability, functional
  analysis, and partial differential equations. EQFT means Euclidean quantum
  field theory; GFF, Gaussian free field; SPDE, stochastic partial
  differential equation; UV and IR, ultraviolet and infrared; DPD, the Da
  Prato--Debussche decomposition; RG, renormalisation group; and FBSDE,
  forward--backward stochastic differential equation. For the reconstruction
  background, begin with <notes-link|QFT and Euclidean
  QFT|qft-euclidean-qft.tm>.>

  <html-div-class|sf-callout|<with|font-series|bold|Reading routes.> Read
  this page for foundations and techniques, or go directly to the
  <notes-link|annotated review of recent work|stochastic-quantisation-literature.tm>.
  The historical and model-status discussion on this page is explicitly a May
  2024 snapshot; the companion review records literature updates through
  September 2026.>

  <section|Part I: Foundations, constructions, and techniques>

  <label|sq-foundations>

  Part I develops the mathematical foundations of stochastic quantisation,
  scalar-field constructions, alternative Euclidean-field equations, the main
  analytic techniques, integration-by-parts formulae, and the model
  landscape. It assumes the conceptual QFT/EQFT background summarised on the
  companion page and concentrates on how stochastic equations construct and
  interrogate Euclidean fields. This material preserves the perspective of
  the May 2024 review snapshot.

  <subsection|The idea of Parisi and Wu>

  The term <with|font-shape|italic|stochastic quantisation> (SQ) \ was
  introduced in the theoretical physics literature in the seminal work of
  Parisi\UWu<nbsp><cite|ParisiWu1981>. They used an equation of Langevin type
  to construct the correlation functions of Euclidean gauge theories without
  the need to fix a gauge. Since then, the idea has been extensively explored
  in the physics literature as an alternative quantisation method for EQFTs.
  Damgaard and Hüffel reviewed these early developments in a
  report<nbsp><cite|damgaardStochasticQuantization1987> and their subsequent
  book<nbsp><cite|damgaardStochasticQuantization1988> presents a collection
  of influential papers.

  The starting point of the Parisi\UWu approach is the stochastic
  differential equation (SDE)

  <html-attr|id|eq:sde-rn|<html-tag|a|>>

  <\equation>
    \<mathd\>\<phi\><around*|(|t|)>=-A S<rprime|'><around*|(|\<phi\><around*|(|t|)>|)>\<mathd\>t+<around*|(|2A|)><rsup|1/2>\<mathd\>B<around*|(|t|)>,<space|2em>t\<geqslant\>0,
  </equation>

  where <math|<around*|(|\<phi\><around*|(|t|)>|)><rsub|t\<geqslant\>0>> is a
  process taking values in <math|\<bbb-R\><rsup|N>>,
  <math|<around*|(|B<around*|(|t|)>|)><rsub|t\<geqslant\>0>> a standard
  Brownian motion in <math|\<bbb-R\><rsup|N>> and
  <math|S:\<bbb-R\><rsup|N>\<rightarrow\>\<bbb-R\>> a sufficiently nice
  function, <math|S<rprime|'>> denotes its gradient and
  <math|A:\<bbb-R\><rsup|N>\<rightarrow\>\<bbb-R\><rsup|N>> is a positive
  definite linear map. Under relatively general conditions, this equation
  generates a Markov process on <math|\<bbb-R\><rsup|N>> which has a unique
  ergodic invariant probability measure <math|\<nu\>> of Gibbs type:

  <html-attr|id|eq:gibbs-rn|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z>\<mathd\>\<varphi\>,<space|2em>\<varphi\>\<in\>\<bbb-R\><rsup|N>.
  </equation>

  Here <math|Z> is a normalisation constant (called the partition function)
  and <math|\<mathd\>\<varphi\>> denotes the Lebesgue measure on
  <math|\<bbb-R\><rsup|N>>. A notable feature of the
  SDE<nbsp><hlink|(1)|#eq:sde-rn> is that it does not require the knowledge
  of the value of the partition function <math|Z> which is usually a main
  difficulty to control in the analysis of<nbsp><hlink|(2)|#eq:gibbs-rn>.
  Ergodicity implies that, whatever the initial condition
  of<nbsp><hlink|(1)|#eq:sde-rn>, we have that
  <math|Law<around*|(|\<phi\><around*|(|t|)>|)>> converges weakly to
  <math|\<nu\>> as <math|t\<rightarrow\>\<infty\>>, i.e.

  <\equation*>
    lim<rsub|t\<rightarrow\>\<infty\>>\<bbb-E\><around*|[|F<around*|(|\<phi\><around*|(|t|)>|)>|]>=<big|int><rsub|\<bbb-R\><rsup|N>>F<around*|(|\<varphi\>|)>\<nu\><around*|(|\<mathd\>\<varphi\>|)>
  </equation*>

  for continuous and bounded functions <math|F:\<bbb-R\><rsup|N>\<rightarrow\>\<bbb-R\>>,
  where <math|\<bbb-E\>> denotes expectation with respect to the underlying
  probability measure. More generally, under weaker assumptions, the
  measure<nbsp><hlink|(2)|#eq:gibbs-rn> is invariant for the
  SDE<nbsp><hlink|(1)|#eq:sde-rn> that is,
  <math|Law<around*|(|\<phi\><around*|(|0|)>|)>=\<nu\>> implies that
  <math|Law<around*|(|\<phi\><around*|(|t|)>|)>=\<nu\>> for all
  <math|t\<geqslant\>0>.

  This connection remains valid in infinite
  dimensions<nbsp><cite|da_prato_stochastic_2008>, i.e. when we replace
  <math|\<bbb-R\><rsup|N>> by a Hilbert space or by a space of functions over
  a finite dimensional Euclidean space <math|\<bbb-R\><rsup|d>> or a space of
  distributions like the Schwarz space <math|\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>>,
  the natural setting of EQFTs<nbsp><cite|GlimmJaffe1987>.

  \;

  The relation between the measure <math|\<nu\>>
  in<nbsp><hlink|(2)|#eq:gibbs-rn> and its equilibrium Langevin
  dynamics<nbsp><hlink|(1)|#eq:sde-rn> can be used in two directions:

  <\description>
    <item*|(<math|\<blacktriangleright\>>)>we can use information about the
    measure <math|\<nu\>> to derive consequences for the dynamics and its
    Markovian semigroup; or

    <item*|(<math|\<blacktriangleleft\>>)>we can analyse the dynamics in
    order to derive properties of the measure.
  </description>

  The direction (<math|\<blacktriangleright\>>) is exploited, e.g. in the
  theory of Dirichlet forms<nbsp><cite|albeverioStochasticDifferentialEquations1991>,
  while SQ refers specifically to the direction
  (<math|\<blacktriangleleft\>>). It should be noted that in the literature
  Eq.<nbsp><hlink|(1)|#eq:sde-rn> is sometimes called the stochastic
  quantisation equation even if it is understood in the direction
  (<math|\<blacktriangleright\>>), especially in connection with the theory
  of Dirichlet forms and therefore in situation not relevant for the study of
  SQ according to the direction (<math|\<blacktriangleleft\>>).\ 

  For clarity, this review reserves the name
  <with|font-shape|italic|(constructive) SQ> for results that proceed along
  the direction (<math|\<blacktriangleleft\>>), from the equation to the
  measure.

  \;

  From a mathematical point of view, stochastic quantisation is the study of
  Euclidean quantum field theories (EQFTs) or more generally measures of
  Gibbs' type on spaces of (generalised) functions via stochastic analysis.\ 

  Applying stochastic ideas effectively to Euclidean quantum field theory is
  a comparatively recent direction in stochastic analysis. This account cites
  the literature most directly connected with stochastic quantisation rather
  than surveying singular SPDEs in general. It therefore gives only passing
  attention to topics such as the Kardar\UParisi\UZhang equation, stochastic
  hydrodynamic models, and nonlinear dispersive equations with random forcing
  or random initial data.

  <subsection|Euclidean quantum field theories>

  The simplest Euclidean quantum field theory (EQFT) which has been
  extensively studied and understood in the mathematical literature is the
  so-called <math|\<Phi\><rsup|4><rsub|d>> EQFT for <math|d\<geqslant\>1>.
  This model describes the Euclidean correlation function of a scalar field
  with quartic interaction in <math|<around*|(|d-1|)>+1> Minkowski space. The
  <math|\<Phi\><rsup|4><rsub|d>> Euclidean quantum field corresponds to the
  probability measure <math|\<nu\>> formally given by the path integral

  <html-attr|id|eq:eqft-action|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z<rprime|'>>\<mathd\>\<varphi\>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>,
  </equation>

  with action functional

  <\equation*>
    S<around*|(|\<varphi\>|)>=S<rsub|0><around*|(|\<varphi\>|)>+V<around*|(|\<varphi\>|)>,
  </equation*>

  decomposed in a quadratic part

  <\equation*>
    S<rsub|0><around*|(|\<varphi\>|)>\<assign\><frac|1|2><big|int><rsub|\<bbb-R\><rsub|d>>\<varphi\><around*|(|x|)><around*|(|m<rsup|2>-\<Delta\>|)>\<varphi\><around*|(|x|)>\<mathd\>x
  </equation*>

  where <math|m\<gtr\>0> is called the (bare) mass and <math|\<Delta\>> is
  the Euclidean Laplacian; and an <with|font-shape|italic|interaction
  potential>

  <html-attr|id|eq:action|<html-tag|a|>>

  <\equation>
    V<around*|(|\<varphi\>|)>\<assign\><big|int><rsub|\<bbb-R\><rsup|d>><around*|(|<frac|\<lambda\>|4>\<varphi\><around*|(|x|)><rsup|4>-<frac|c|2>
    \<varphi\><around*|(|x|)><rsup|2>|)>\<mathd\>x,
  </equation>

  where <math|\<lambda\>\<geqslant\>0> is called
  <with|font-shape|italic|coupling constant> and <math|c> is a
  <with|font-shape|italic|renormalisation counter-term>. The quadratic part
  of the action gives rise to a Gaussian measure <math|\<mu\>>:

  <\equation*>
    \<mu\><around*|(|\<mathd\>\<varphi\>|)>\<propto\>e<rsup|-S<rsub|0><around*|(|\<varphi\>|)>>\<mathd\>\<varphi\>,
  </equation*>

  with covariance given by

  <\equation*>
    <big|int>\<varphi\><around*|(|x|)>\<varphi\><around*|(|y|)>\<mu\><around*|(|\<mathd\>\<varphi\>|)>=<around*|(|m<rsup|2>-\<Delta\>|)><around*|(|x,y|)>
  </equation*>

  and the EQFT takes the form of a Gibbsian perturbation of this Gaussian
  measure:

  <html-attr|id|eq:gibbs-phi42|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-V<around*|(|\<varphi\>|)>>|Z>\<mu\><around*|(|\<mathd\>\<varphi\>|)>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>.
  </equation>

  This formal expression showcases the three main technical difficulties
  encountered, in various degrees, in the constructive analysis of most
  EQFTs. These are

  <\itemize>
    <item><math|><with|font-series|bold|the ultraviolet (UV) or small scale
    problem> : Euclidean fields have singular correlation functions at small
    distance. If <math|\<mu\>> is a massive GFF in a <math|d>-dimensional
    Euclidean domain, then for \ <math|<around*|\||x-y|\|>\<ll\>1>,

    <\equation*>
      <around*|(|m<rsup|2>-\<Delta\>|)><rsup|-1><around*|(|x,y|)>\<propto\><choice|<tformat|<table|<row|<cell|log
      <around*|\||x-y|\|><rsup|-1>,<space|2em>>|<cell|d=2;>>|<row|<cell|<around*|\||x-y|\|><rsup|2-d>,>|<cell|d\<geqslant\>3.>>>>>
    </equation*>

    This reflects in the poor regularity of the sample paths of the measure
    <math|\<mu\>>. In particular for <math|d\<geqslant\>2> Euclidean fields
    can be realised only as distributions of negative regularity.
    Accordingly, the various local non-linear expressions appearing in
    formulas like<nbsp><hlink|(5)|#eq:gibbs-phi42> are ill-defined. In order
    to obtain a well defined problem one needs to start by considering a UV
    cutoff theory modified at small scales, e.g. by replacing the field
    <math|\<varphi\>> with a smoothed version
    <math|\<rho\><rsub|\<varepsilon\>>\<ast\>\<varphi\>>, where
    <math|<around*|(|\<rho\><rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>>> is
    a sequence of smooth functions converging to Dirac's <math|\<delta\>>, or
    by formulating the problem on a lattice. The removal of the UV
    regularisation requires usually a process of
    <with|font-shape|italic|renormalisation> where the action <math|S> is
    modified in a <math|\<varepsilon\>>-dependent way in order to compensate
    for divergences in the limiting procedure.

    <item><with|font-series|bold|the infrared (IR) or infinite volume
    problem> : \ the requirement of Euclidean invariance of the measure
    <math|\<nu\>> is crucial for the applications to QFT. The interaction
    in<nbsp><hlink|(4)|#eq:action> acts on the full space
    <math|\<bbb-R\><rsup|d>> and causes that <math|\<nu\>> is not an
    absolutely continuous perturbation of a reasonably explicit measure (e.g.
    a Gaussian) even after regularisation of the small scale singularities.
    This is the same problem which appears in the analysis of Gibbs measures
    for spin systems in statistical mechanics. There it is solved e.g. via
    the framework of Gibbsian specifications and via a control of the
    correlations between a region and its complement. In the continuum this
    kind of analysis is more difficult, especially due to the distributional
    nature of the sample paths of the Euclidean fields, and no general
    procedure is known. Therefore as a starting point one considers models
    defined on a bounded domain, e.g. on a torus to remove the problem with
    the boundary conditions.

    <item><with|font-series|bold|the large field problem> : due to the
    necessity handle the small scale problem, its renormalisation and the
    infinite volume problem, the analysis of the measure <math|\<nu\>> (or
    better, of its approximations), goes via certain kind of expansions or
    decompositions (e.g. Glimm\UJaffe's phase-space expansion or
    renormalisation group methods) which makes difficult to control of the
    large fluctuations of the Euclidean fields. In order to cope with this
    fully non-perturbative problem, the analysis has to keep track carefully
    of \ \Pgood terms\Q and prove that they are strong enough to analytically
    control the various objects generated along the analysis.
  </itemize>

  The basic principles and tools required to perform these operations and
  control the removal of ultraviolet and infrared cutoffs in a rigorous way
  were developed in the <with|font-shape|italic|constructive EQFT> programme
  initiated by Nelson, Glimm, Jaffe, Guerra, Rosen, Simon and many others
  since the end of the '60. The book of Glimm and
  Jaffe<nbsp><cite|GlimmJaffe1987>, that of
  Rivasseau<nbsp><cite|Rivasseau_book> and the reviews of
  Guerra<nbsp><cite|guerraEuclideanFieldTheory2005> and of
  Summers<nbsp><cite|summers_perspective_2012> are useful starting points to
  capture the extents and the approaches used in the constructive EQFT
  literature.\ 

  The <math|\<Phi\><rsup|4><rsub|2>> measure<nbsp><hlink|(5)|#eq:gibbs-phi42>
  has been the first model investigated with Euclidean methods, especially
  after the pioneering work of Symanzik<nbsp><cite|symanzik> on Euclidean
  methods in QFT and the seminal paper of Guerra, Rosen and
  Simon<nbsp><cite|guerraEuclideanQuantumField1975> which showed the power of
  Euclidean methods over Hilbert space techniques. Models where the quartic
  interaction is replaced by a generic even polynomial with leading positive
  coefficient can be treated similarly and called
  <math|P<around*|(|\<varphi\>|)><rsub|2>> EQFTs. As <math|d> increases
  however, the severity of the singularities due to the local behaviour of
  the Gaussian free field (GFF) <math|\<mu\>> become more important and this
  creates a great deal of technical problems, first solved by Glimm and Jaffe
  \Pby heroic work with cluster expansions\Q as Nelson puts it
  in<nbsp><cite|nelsonStochasticMechanicsRelativistic2014>. Rigorous
  triviality results are model-specific. Aizenman established Gaussian
  scaling limits above four dimensions, while Aizenman and Duminil\UCopin
  proved the four-dimensional result for critical or near-critical
  nearest-neighbour Ising-type models and lattice-regularised quartic fields
  <cite|AizenmanDuminilCopin2021>. These theorems do not assert triviality
  for every four-dimensional QFT.

  <subsection|The SQ of the scalar field>

  The family of Langevin equations for the
  measure<nbsp><hlink|(5)|#eq:gibbs-phi42> has the form

  <html-attr|id|eq:langevin-phi4|<html-tag|a|>>

  <\equation>
    \<mathd\>\<phi\><around*|(|t|)>=-A<around*|<left|[|1>|<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><around*|(|t|)>+\<lambda\>\<phi\><around*|(|t|)><rsup|3>-c
    \<phi\><around*|(|t|)>|<right|]|1>>\<mathd\>t+<around*|(|2A|)><rsup|1/2>\<mathd\>B<around*|(|t|)>
  </equation>

  where <math|\<lambda\>\<geqslant\>0,m<rsup|2>\<geqslant\>0>,
  <math|c\<in\>\<bbb-R\>> are constants, <math|\<Delta\>> the Euclidean
  Laplacian, <math|<around*|(|B<around*|(|t|)>|)><rsub|t\<geqslant\>0>> is a
  cylindrical Brownian motion on <math|L<rsup|2><around*|(|\<bbb-R\><rsup|d>|)>>,
  i.e. with covariance

  <\equation*>
    \<bbb-E\><around*|[|B<around*|(|t,x|)>B<around*|(|s,y|)>|]>=<around*|(|t\<wedge\>s|)>\<delta\><around*|(|x-y|)>,<space|2em>x,y\<in\>\<bbb-R\><rsup|d>,<space|1em>t,s\<geqslant\>0;
  </equation*>

  and <math|A> is a positive definite (possibly unbounded) operator on
  <math|L<rsup|2><around*|(|\<bbb-R\><rsup|d>|)>>. Powers like
  <math|\<phi\><around*|(|t|)><rsup|3>> should be understood to be defined by
  point-wise multiplication in the space variable. The equivalent
  finite-volume dynamics is obtained usually by replacing
  <math|\<bbb-R\><rsup|d>> with a finite periodic domain like
  <math|\<bbb-T\><rsup|d>> to avoid issues with boundary conditions in the
  renormalisation process. \ Different choices of <math|A> modify the
  space-time regularity of the process but do not seem to lead to
  substantially easier models.

  In what follows, assume that <math|A=1>. In this case
  equation<nbsp><hlink|(6)|#eq:langevin-phi4> is a stochastic partial
  differential equation (SPDE) of parabolic type with a local polynomial
  interaction:

  <html-attr|id|eq:langevin-phi4-simple|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><around*|(|t,x|)>=-<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><around*|(|t,x|)>-<around*|[|\<lambda\>\<phi\><around*|(|t,x|)><rsup|3>-c
    \<phi\><around*|(|t,x|)>|]>+2<rsup|1/2>\<xi\><around*|(|t,x|)>
  </equation>

  where <math|\<xi\>> is a space\Utime white noise, i.e.

  <\equation*>
    \<bbb-E\><around*|[|\<xi\><around*|(|t,x|)>\<xi\><around*|(|t<rprime|'>,x<rprime|'>|)>|]>=\<delta\><around*|(|t-t<rprime|'>|)>\<delta\><around*|(|x-x<rprime|'>|)>.
  </equation*>

  We refer to Eq.<nbsp><hlink|(7)|#eq:langevin-phi4-simple> as the dynamical
  <math|\<Phi\><rsup|4><rsub|d>> model.\ 

  When <math|d = 1> the solution to<nbsp><hlink|(7)|#eq:langevin-phi4-simple>
  has continuous space-time solutions, and the polynomial non-linearity is
  well defined and does not require renormalisation. In this case global
  existence and uniqueness of solution in the full space <math|\<bbb-R\>>
  with given initial condition have been established by
  Iwata<nbsp><cite|iwataInfiniteDimensionalStochastic1987> (the SQ programme
  even in this particularly simple setting was not completed).\ 

  When <math|d\<geqslant\>2> the equation<nbsp><hlink|(7)|#eq:langevin-phi4-simple>
  is ill posed and it belongs to a class of SPDEs called
  <with|font-shape|italic|singular><nbsp>(see
  e.g.<nbsp><cite|gubinelliPanoramaSingularSPDEs2018>). This denomination
  indicates that they cannot be posed as standard SPDEs \ even in a
  (analytically) weak formulation. This is due to the fact that their
  solutions take value in spaces of space-time processes whose evaluation at
  fixed time are only distributions in the space variable and, as a
  consequence, their point-wise multiplication is ill-defined. This connects
  with the need to renormalise the ultraviolet singularities of the Euclidean
  field and to send the renormalisation counter-term <math|c> to
  <math|\<infty\>> as the ultraviolet cutoff is removed.

  \;

  In particular, following the recipe familiar from the renormalisation of
  the EQFT, one should consider, for example, an approximate equation,
  obtained by regularising the interaction via a symmetric spatial UV cutoff
  <math|<around*|(|\<rho\><rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>\<gtr\>0>>
  as

  <html-attr|id|eq:reg-spde|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><rsup|\<varepsilon\>>=-<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><rsup|\<varepsilon\>>-\<rho\><rsub|\<varepsilon\>>\<ast\><around*|[|\<lambda\><around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<phi\><rsup|\<varepsilon\>>|)><rsup|3>-c<rsub|\<varepsilon\>>
    \<rho\><rsub|\<varepsilon\>>\<ast\>\<phi\><rsup|\<varepsilon\>>|]>+2<rsup|1/2>\<xi\>
  </equation>

  and then choose the renormalisation constant
  <math|<around*|(|c<rsub|\<varepsilon\>>|)><rsub|\<varepsilon\>>> in such a
  way to guarantee the convergence of the solution
  <math|\<phi\><rsup|\<varepsilon\>>> of<nbsp><hlink|(8)|#eq:reg-spde> as
  <math|\<varepsilon\>\<rightarrow\>0>. The particular form of the
  regularisation of the non-linearity has been chosen to guarantee that the
  SPDE has, at least formally, an invariant measure given by the regularised
  EQFT

  <html-attr|id|eq:gibbs-phi42-eps|<html-tag|a|>>

  <\equation>
    \<nu\><rsup|\<varepsilon\>><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-V<rsub|\<varepsilon\>><around*|(|\<varphi\>|)>>|Z<rsub|\<varepsilon\>>>\<mu\><around*|(|\<mathd\>\<varphi\>|)>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>.
  </equation>

  with a regularised interaction potential given by

  \;

  <html-attr|id|eq:action-eps|<html-tag|a|>>

  <\equation>
    V<rsub|\<varepsilon\>><around*|(|\<varphi\>|)>\<assign\><big|int><rsub|\<bbb-R\><rsup|d>><around*|(|<frac|\<lambda\>|4><around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<varphi\>|)><around*|(|x|)><rsup|4>-<frac|c<rsub|\<varepsilon\>>|2>
    <around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<varphi\>|)><around*|(|x|)><rsup|2>|)>\<mathd\>x.
  </equation>

  \;

  The linear part of Eq.<nbsp><hlink|(6)|#eq:langevin-phi4> has a scaling
  symmetry given by rescaling the fields as

  <\equation*>
    \<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>=\<ell\><rsup|<around*|(|d-2|)>/2>\<phi\><rsup|<around*|(|\<alpha\>|)>><around*|(|\<ell\><rsup|2>t,\<ell\>x|)>
  </equation*>

  where <math|\<ell\>\<gtr\>0>. With this scaling,

  <\equation*>
    \<partial\><rsub|t>\<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>=-<around*|(|\<ell\><rsup|2>m<rsup|2>-\<Delta\>|)>\<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>-<around*|[|\<lambda\>\<ell\><rsup|4-d>\<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)><rsup|3>-c
    \<ell\><rsup|2>\<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>|]>+2<rsup|1/2>\<xi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>,
  </equation*>

  where <math|\<xi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>\<assign\>\<ell\><rsup|<around*|(|d+2|)>/2>\<xi\><around*|(|\<ell\><rsup|2>t,\<ell\>x|)>>
  is still a space\Utime white noise. Taking <math|\<ell\>\<rightarrow\>0>
  allows us to zoom in the small space-time scales of the dynamics and this
  formal computation show that for <math|d\<less\>4> the non-linearity become
  \Psmaller\Q at small scales, while does not change size when <math|d=4> and
  it becomes more important when <math|d\<gtr\>4>. Correspondingly, the
  regime when <math|d\<less\>4> is called the
  <with|font-series|bold|subcritical> regime for this singular SPDE, while in
  <math|d=4> the equation is <with|font-series|bold|critical> and for
  <math|d\<gtr\>4> is supercritical. In EQFT parlance these various regimes
  corresponds to the theory being super-renormalisable (in the UV) when
  <math|d\<less\>4>, renormalisable when <math|d=4> and non-renormalisable
  when <math|d\<gtr\>4>.\ 

  \;

  At the May 2024 snapshot, rigorous local solution theory for critical and
  supercritical singular SPDEs was far less developed than for subcritical
  equations. The methods reviewed here describe solutions locally as
  perturbations of the linear equation. This does not require a small value
  of <math|\<lambda\>>, but for the quartic scalar model it restricts the
  analysis to dimensions <math|d=1,2,3>. The model-specific triviality
  results described above suggest an obstruction to non-Gaussian ultraviolet
  limits for the regularised scalar equation<nbsp><hlink|(8)|#eq:reg-spde>;
  they are not a theorem about every critical or supercritical SPDE.

  \;

  The implementation of the Parisi\UWu SQ method for Euclidean fields in
  <math|d=2,3> requires developing a solution theory for subcritical singular
  SPDEs like<nbsp><hlink|(7)|#eq:langevin-phi4-simple>. This class of
  equations does not fit standard assumptions in SPDE theory
  (see<nbsp><cite|da_prato_stochastic_2008>) and require renormalisation
  which is uncommon both in stochastic analysis or in deterministic PDE
  theory. These basic difficulties resulted in a slow-paced initial
  development of a rigorous version of the SQ prescription.

  <subsubsection|Rigorous SQ>

  The first paper to rigorously study the
  SPDE<nbsp><hlink|(6)|#eq:langevin-phi4> is the work of Jona\ULasinio and
  Mitter<nbsp><cite|jona-lasinioStochasticQuantizationField1985> on the
  <math|\<Phi\><rsup|4><rsub|2>> model in a finite volume. The operator
  <math|A> in<nbsp><hlink|(6)|#eq:langevin-phi4> was taken to be a fractional
  pseudo-differential operator to allow for the use of Girsanov's theorem and
  a weak solution to the (renormalised) SPDE was constructed.
  In<nbsp><cite|jona-lasinioLargeDeviationEstimates1990> they further analyse
  the semiclassical limit of the stochastic dynamics via large deviation
  theory. The infinite volume dynamics was constructed by
  Borkar\UChari\UMitter in<nbsp><cite|borkarStochasticQuantizationField1988>.\ 

  Jona\ULasinio identified SQ as a fruitful interface between stochastic
  analysis and mathematical physics<nbsp><cite|jona-lasinioStochasticQuantizationNew1987>
  and pursued the qualitative analysis of the problems linked to the SQ of
  gauge theories with Parrinello<nbsp><cite|jona-lasinioStochasticQuantizationGauge1988|jona-lasinioLargeDeviationsTheory1990>.
  \ Together with Parrinello and Bertini they summarised
  in<nbsp><cite|bertiniStochasticQuantizationStochastic1993> the early
  understanding of the rigorous aspects of SQ including perturbation theory
  and stochastic gauge fixing. Another related result is the
  paper<nbsp><cite|jona-lasinioStudyStochasticDifferential1996> which
  exploits cluster expansion, a standard tool in EQFT in the analysis of the
  long time properties of SDEs, witnessing the fertility of the exchange of
  ideas between these fields. The Langevin
  dynamics<nbsp><hlink|(6)|#eq:langevin-phi4> of
  <math|\<Phi\><rsup|4><rsub|2>> has also been studied by Albeverio and
  Röckner via Dirichlet forms<nbsp><cite|albeverioStochasticDifferentialEquations1991>.
  All these early studies rely in one way or another on the constructive
  results available for the Gibbs measure, or, due to the use of Girsanov's
  theorem, on a path-integral approach to the construction of weak solutions
  to the dynamics. \ 

  <subsubsection|The Da<nbsp>Prato\UDebussche trick><label|sec:dpd>

  It was Da<nbsp>Prato\UDebussche<nbsp><cite|DaPratoDebussche2003> the first
  to attack directly the construction of the renormalised local
  SPDE<nbsp><hlink|(7)|#eq:langevin-phi4-simple> for
  <math|\<Phi\><rsup|4><rsub|2>> in finite volume. They introduced a basic
  decomposition technique setting the stage for later development in the
  study of singular SPDEs. It starts by splitting the stochastic field
  <math|\<phi\>> in two parts:

  <html-attr|id|eq:dpd-decomp|<html-tag|a|>>

  <\equation>
    \<phi\>=X+\<psi\>
  </equation>

  with <math|X> solving the <with|font-shape|italic|linear> SPDE

  <html-attr|id|eq:langevin-linear|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>X=-<around*|(|m<rsup|2>-\<Delta\>|)>X+2<rsup|1/2>\<xi\>,
  </equation>

  and <math|\<psi\>> a <with|font-shape|italic|random> parabolic PDE. Their
  key observation was that the constant <math|c>
  in<nbsp><hlink|(6)|#eq:langevin-phi4> can be chosen as

  <\equation*>
    c=3\<lambda\>\<bbb-E\><around*|[|X<rsup|2>|]>
  </equation*>

  so that the equation for <math|\<psi\>> takes the form

  <html-attr|id|eq:langevin-psi4|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<psi\>=-<around*|<left|[|1>|<around*|(|m<rsup|2>-\<Delta\>|)>\<psi\>+\<lambda\>\<psi\><rsup|3>+3\<lambda\><around*|\<llbracket\>|X<rsup|2>|\<rrbracket\>>\<psi\>+3\<lambda\>X\<psi\><rsup|2>+\<lambda\><around*|\<llbracket\>|X<rsup|3>|\<rrbracket\>>|<right|]|1>>.
  </equation>

  where non-linear polynomials of <math|X> appears only in the form of
  <with|font-shape|italic|Wick products><nbsp><cite|Janson1997>, denoted as

  <html-attr|id|eq:wick-ordering|<html-tag|a|>>

  <\equation>
    <around*|\<llbracket\>|X<rsup|3>|\<rrbracket\>>\<assign\>X<rsup|3>-3\<bbb-E\><around*|[|X<rsup|2>|]>
    X\<nocomma\>,<application-space|1em><text|and><application-space|1em><around*|\<llbracket\>|X<rsup|2>|\<rrbracket\>>\<assign\>X<rsup|2>-\<bbb-E\><around*|[|X<rsup|2>|]>.
  </equation>

  They have the crucial property of remain well defined as the ultraviolet
  cutoff is removed, similarly to what happens in the case of the static GFF.\ 

  The proof of local well-posedness of<nbsp><hlink|(13)|#eq:langevin-psi4> is
  then divided in two parts:

  <\enumerate-roman>
    <item>a <with|font-shape|italic|probabilistic argument> which establish
    the regularity of the triplet of space\Utime random fields

    <\equation*>
      \<bbb-X\>=<around*|(|X,<around*|\<llbracket\>|X<rsup|2>|\<rrbracket\>>,<around*|\<llbracket\>|X<rsup|3>|\<rrbracket\>>|)>
    </equation*>

    and in particular that they almost surely possess sample paths which are
    continuous in time with values in a space of distributions on
    <math|\<bbb-T\><rsup|2>> of very mild negative regularity. The random
    vector <math|\<bbb-X\>> is called <with|font-shape|italic|enhanced
    noise>.

    <item>an <with|font-shape|italic|analytic argument> which establishes the
    classical well-posedness of the random
    PDE<nbsp><hlink|(13)|#eq:langevin-psi4> given the data of the enhanced
    noise <math|\<bbb-X\>> and an initial condition for
    <math|\<psi\>=\<varphi\>-X.>
  </enumerate-roman>

  The use of a mix of probabilistic and PDE techniques constitutes a landmark
  in the development of PDE techniques to study singular SPDEs with a
  parallel in Lyons' theory of rough paths<nbsp><cite|Friz2014> and both
  these approaches informs much of our current understanding of singular
  SPDEs. In particular it features a characteristic factorisation of the
  <with|font-shape|italic|solution map> <math|\<phi\>=\<Phi\><around*|(|\<xi\>|)>>
  which sends the noise <math|\<xi\>> into the solution of the singular
  SPDE<nbsp><hlink|(6)|#eq:langevin-phi4> as

  <\equation*>
    \<xi\> <above|\<longmapsto\>|\<Xi\>> \<bbb-X\>
    <above|\<longmapsto\>|\<Psi\>> \<phi\>,
  </equation*>

  where <math|\<phi\>=\<Psi\><around*|(|\<bbb-X\>|)>> is a continuous
  solution map \ (in appropriate topologies) which given the enhanced noise
  <math|\<bbb-X\>> constructs the solution of the full
  SPDE<nbsp><hlink|(6)|#eq:langevin-phi4> via the solution of the remainder
  equation<nbsp><hlink|(12)|#eq:langevin-linear> and
  <math|\<bbb-X\>=\<Xi\><around*|(|\<xi\>|)>> is only a measurable and
  polynomial map which constructs the enhanced noise starting from the
  space\Utime white noise <math|\<xi\>>.

  <subsubsection|The large field and infinite volume problems>

  While well-behaved analytically, Eq.<nbsp><hlink|(13)|#eq:langevin-psi4>
  presents difficulties in the analysis of the existence of global
  (non-explosive) solutions. In<nbsp><cite|DaPratoDebussche2003> the
  globalisation was achieved using the existence of an invariant probability
  measure provided by the <math|\<Phi\><rsup|4><rsub|2>> EQFT on
  <math|\<bbb-T\><rsup|2>>, falling short of realising a proper SQ. Similar
  decomposition method was previously used by
  McKean<nbsp><cite|mckeanStatisticalMechanicsNonlinear1995|mckeanErratumStatisticalMechanics1995>
  and Bourgain<nbsp><cite|bourgainInvariantMeasuresDdefocusing1996> for the
  study of low regularity global solutions to non-linear Schrödinger
  equations, exploiting the invariance of the <math|\<Phi\><rsup|4><rsub|2>>
  EQFT for the deterministic Hamiltonian dynamics associated to the
  Schrödinger equation.\ 

  The construction of global solutions in time of the dynamical
  <math|\<Phi\><rsup|4><rsub|2>> model in finite volume in the
  Da<nbsp>Prato\UDebussche (DPD) decomposition was achieved in the work of
  Mourrat\UWeber<nbsp><cite|MW17> with the use of uniform bounds in
  space-time for the remainder equation<nbsp><hlink|(13)|#eq:langevin-psi4>
  based on a priori estimates in weighted spatial <math|L<rsup|p>> spaces of
  the heat equation with coercive cubic non-linearity and an analysis of the
  singular products involved in the r.h.s.
  of<nbsp><hlink|(13)|#eq:langevin-psi4> in <math|L<rsup|p>>-based weighted
  Besov spaces. They also established uniqueness of solutions of the Cauchy
  problem in the full space and with initial conditions adapted to the DPD
  decomposition via an analysis of the corresponding linearised random PDE.
  Later<nbsp><cite|GubinelliHofmanova2018> obtained a simplified proof of
  global well-posedness for the initial value problem of the dynamical
  <math|\<Phi\><rsup|4><rsub|2>> model using stronger
  <math|L<rsup|\<infty\>>>-based spaces.

  <subsubsection|The solution to the dynamical <math|\<Phi\><rsup|4><rsub|3>>
  model>

  The renormalisation of the dynamical <math|\<Phi\><rsup|4><rsub|2>> model
  is achieved by Wick ordering respect of the (static) GFF for the measure
  and with respect to the Gaussian process
  <math|X><nbsp><hlink|(14)|#eq:wick-ordering> in the DPD decomposition for
  the parabolic dynamic and it is therefore relatively explicit and simple.\ 

  The renormalisation problem of the dynamical <math|\<Phi\><rsup|4><rsub|3>>
  model is substantially more difficult due to the roughness of the GFF in
  three dimensions, which lives locally only in Besov\UHölder spaces of
  regularity less than <math|-1/2>, and of the corresponding irregularity of
  the solution to the linear equation<nbsp><hlink|(12)|#eq:langevin-linear>.
  See e.g.<nbsp><cite|mourratConstructionPhiDiagrams2017> for more details on
  the pathwise regularity of the various stochastic objects. In particular
  the Wick product<nbsp><math|<around*|\<llbracket\>|X<rsup|2>|\<rrbracket\>>>
  has spatial regularity <math|\<less\>-1> in <math|d=3> and this implies
  that, even after performing an additional DPD subtraction for the source
  term <math|<around*|\<llbracket\>|X<rsup|3>|\<rrbracket\>>> in the
  remainder equation<nbsp><hlink|(13)|#eq:langevin-psi4>, the solution would,
  by Schauder estimates, only have spatial regularity of order
  <math|\<less\>1> which is insufficient to define the product
  <math|<around*|\<llbracket\>|X<rsup|2>|\<rrbracket\>>\<psi\>> and points to
  the need for an additional renormalisation.

  With the introduction of the<with|font-shape|italic| theory of regularity
  structures> by Hairer<nbsp><cite|Hairer2014|hairer_regularity_2016> in 2014
  the problem of the local well-posedness of the dynamical
  <math|\<Phi\><rsup|4><rsub|3>> model was solved. Hairer's theory makes it
  possible to describe the local behaviour of functions (or distributions) in
  an expansion with respect to a family of reference functions, generalising
  the familiar polynomials used in Taylor expansion. Products and other
  operations, like convolutions with the Green's functions of differential
  operators, can be expressed in terms of these local expansions and a
  <with|font-shape|italic|reconstruction theorem> provides a link between a
  family of local \Pgerms\Q and a global object. The resolution of the local
  structure of the dynamical <math|\<Phi\><rsup|4><rsub|3>> field was also
  obtained by Catellier\UChouk<nbsp><cite|CatellierChouk2013> via the
  <with|font-shape|italic|paracontrolled calculus> of
  Gubinelli\UPerkowski\UImkeller<nbsp><cite|GubinelliImkellerPerkowski2015>.
  This technique replaces the local expansion in space-time used in
  regularity structures via the multi-scale modulation in Fourier space
  provided by the paradifferential calculus of Bony and Meyer, see
  e.g.<nbsp><cite|Bahouri2011>. Finally Kupiainen<nbsp><cite|Kupiainen_16>
  developed a discrete decomposition method for the dynamical
  <math|\<Phi\><rsup|4><rsub|3>> equation inspired by Wilson's
  <with|font-shape|italic|renormalisation group> which also results in a
  local solution theory. Duch<nbsp><cite|duchFlowEquationApproach2022|duchRenormalizationSingularElliptic2022>
  developed a continuous version of the renormalisation group method in the
  form of flow equations.\ 

  <subsubsection|A priori estimates>

  These approaches to singular SPDEs provide a satisfactory local solution
  theory for the dynamical <math|\<Phi\><rsup|4><rsub|3>> model. They work in
  finite volume and result in solutions which could explode in finite time.
  In the light of the SQ programme the resolution of local singularities is
  however only part of the task. In order to derive information about the
  measure from the dynamics it seems necessary to go beyond the local
  solution theory and obtain stronger results, like the existence of
  solutions for all times, uniform bounds in the size of the time interval,
  uniform bounds in the size of the spatial domain under consideration and a
  control on the dependence on initial conditions.\ 

  In this direction the first progress was Mourrat\UWeber's
  paper<nbsp><cite|MourratWeber2017> which showed non-explosion of the
  <math|\<Phi\><rsup|4><rsub|3>> dynamics on a periodic domain via energy
  estimates in <math|L<rsup|p>>-based spaces. Their key insight is that the
  \Pcoming down from <math|\<infty\>>\Q property of the dynamics yields
  estimates on the solution at positive times which are independent of the
  size of the initial condition. This observation solved, as far as bounds
  are concerned, the problem of the initial condition in SQ.\ 

  The basic idea can be illustrated by the simpler model of a forced ODE.
  Assume <math|u:<around*|[|0,T|]>\<rightarrow\>\<bbb-R\>> solves

  <\equation*>
    <frac|\<mathd\>|\<mathd\>t>u<around*|(|t|)>=-u<around*|(|t|)><rsup|3>+f<around*|(|t|)>,<space|2em>t\<geqslant\>0
  </equation*>

  for some <math|f\<in\>C<around*|(|<around*|[|0,T|]>;\<bbb-R\>|)>> and
  initial condition <math|u<around*|(|0|)>=U\<in\>\<bbb-R\>>. Let
  <math|\<rho\><around*|(|t|)>=t<rsup|1/2>>, <math|t\<geqslant\>0>, and
  consider <math|v=\<rho\>u>, then <math|<wide|\<rho\>|\<dot\>>\<rho\>=<frac|1|2>>,

  <\equation*>
    <frac|\<mathd\>|\<mathd\>t>v<around*|(|t|)>=<frac|1|\<rho\><around*|(|t|)><rsup|2>><around*|[|-v<around*|(|t|)><rsup|3>+<around*|(|\<rho\><rsup|3>f|)><around*|(|t|)>+<around*|(|<wide|\<rho\>|\<dot\>>\<rho\>|)><around*|(|t|)>v<around*|(|t|)>|]>,<space|2em>v<around*|(|0|)>=0.
  </equation*>

  The maximum principle then gives

  <\equation*>
    sup<rsub|t\<in\><around*|[|0,T|]>><around*|\||v<around*|(|t|)>|\|>\<leqslant\>C
    sup<rsub|t\<in\><around*|[|0,T|]>><around*|\||<around*|(|\<rho\><rsup|3>f|)><around*|(|t|)>|\|><rsup|1/3>
  </equation*>

  for some universal constant <math|C> from which the bound

  <html-attr|id|eq:coming-down|<html-tag|a|>>

  <\equation>
    <around*|\||u<around*|(|t|)>|\|>\<leqslant\>C t<rsup|-1/2>
    sup<rsub|t\<in\><around*|[|0,T|]>><around*|\||<around*|(|\<rho\><rsup|3>f|)><around*|(|t|)>|\|><rsup|1/3>,
  </equation>

  independently of the initial condition <math|U> for <math|u> follows, and
  reduces the estimates of the solution to an estimate of the forcing term
  <math|f>. By taking a space-time test function supported on a parabolic
  cylinder the argument also generalises to classical solutions to parabolic
  forced PDE with coercive cubic (or higher-order) non-linearity. Further
  generalised to the rougher setting of SQ equation, this bound is one of the
  approaches used to \Pbreak the loop\Q and estimate solutions of SQ
  equations without a priori information on the associated measure.\ 

  Gubinelli\UHofmanova<nbsp><cite|GubinelliHofmanova2018> exploited the
  maximum principle to obtain <math|L<rsup|\<infty\>>> estimates also for the
  elliptic variant of the SQ equation (see below) and extended the results to
  the full-space setting via weighted spaces and a decomposition of solution
  into two components: a smoother part which possibly grow at space-time
  infinity and requires estimates in weighted space and a rougher part which
  has better behaviour at spatial infinity. Physically this corresponds to a
  decomposition into a background smooth field which can be treated
  \Pclassically\Q and a rough field which requires renormalisation and has to
  be handled via techniques of singular SPDEs. Similar techniques were
  employed by Moinat\UWeber<nbsp><cite|MW20> to prove space\Utime local
  estimates for the dynamics in the framework of regularity structures by
  extending the coming down from <math|\<infty\>> argument to this setting.
  In a joint paper with Chandra<nbsp><cite|chandraPrioriBoundsPhi2023> they
  later generalised their approach to a version of the equation with noise
  rougher than white, in order to explore the full subcritical range.

  In essence all these papers prove estimates of the form (in the notation of
  Section<nbsp><hlink|1.3.2|#sec:dpd>)

  <html-attr|id|eq:pathwise-est|<html-tag|a|>>

  <\equation>
    <around*|\<\|\|\>|\<phi\>|\<\|\|\>>\<lesssim\><around*|(|1+<around*|\<\|\|\>|\<bbb-X\>|\<\|\|\>>|)><rsup|A>,
  </equation>

  where <math|\<phi\>> is the solution of SPDEs of the
  type<nbsp><hlink|(6)|#eq:langevin-phi4> and <math|\<bbb-X\>> is the
  enhanced noise (or the model in regularity structures) and
  <math|<around*|\<\|\|\>|\<ast\>|\<\|\|\>>> denote suitable local or
  weighted space\Utime norms and <math|A> is a positive exponent depending to
  the regularity of the noise (where one can take <math|A=1/3> in the setting
  of smooth forcing, cfr. Eq.<nbsp><hlink|(15)|#eq:coming-down>). The
  estimate<nbsp><hlink|(16)|#eq:pathwise-est> is pathwise, i.e. valid for
  almost every realisation of the pair noise\Usolution and independent of the
  initial condition of the SPDE, uniform in the IR and UV cutoff parameters
  and implies tightness of the law of the solution and, using the
  integrability of the norm <math|<around*|\<\|\|\>|\<bbb-X\>|\<\|\|\>>> of
  the enhanced noise, existence of exponential moments for <math|\<phi\>>.

  <subsubsection|Constructive SQ of <math|\<Phi\><rsup|4><rsub|3>>>

  Despite the fact that these papers provided a solution of the large field
  and infinite volume problem, it was not possible to infer directly SQ from
  them since the specific assumptions on the equations and the way the UV
  cutoff was introduced were incompatible with the invariance of the Gibbs
  measure.

  Due to this difficulty the first SQ result for the
  <math|\<Phi\><rsup|4><rsub|3>> EQFT in a periodic domain has been obtained
  by Albeverio\UKusuoka<nbsp><cite|AlbeverioKusuoka2017> using the invariance
  of the measure to remove the dependence on the initial condition instead of
  the coming-down from <math|\<infty\>> property.

  Later Gubinelli\UHofmanova<nbsp><cite|GubinelliHofmanova2021> proved the
  first complete constructive SQ result for the
  <math|\<Phi\><rsup|4><rsub|3>> EQFT, including the verification of the
  Osterwalder\USchrader<nbsp><cite|GlimmJaffe1987> axioms (apart from
  rotational invariance). They employed a lattice regularisation of the model
  to preserve at the same time the connection between the dynamics and the
  measure, the reflection positivity and translation invariance of the
  measure itself. Via a priori estimates of the
  type<nbsp><hlink|(16)|#eq:pathwise-est> they inferred tightness of the
  sequence of approximations of the measure and of the dynamics and verified
  the various properties of any accumulation point. They could not establish
  rotational invariance due to its breaking by the lattice regularisation and
  the difficulty to prove any kind of uniqueness of the limiting random
  fields. In the same paper they showed that their result can be extended to
  models with <math|\<bbb-R\><rsup|N>>-valued fields with an
  <math|O<around*|(|N|)>> symmetric interaction and to the fractional variant
  of <math|\<Phi\><rsup|4><rsub|3>> (for a (small) nontrivial range of powers
  of the fractional Laplacian). The fractional <math|\<Phi\><rsup|4><rsub|3>>
  EQFT is given by the path-integral formulation<nbsp><hlink|(3)|#eq:eqft-action>
  with quadratic part given by\ 

  <\equation*>
    S<rsub|0><around*|(|\<varphi\>|)>=<frac|1|2><big|int><rsub|\<bbb-R\><rsup|d>>\<varphi\><around*|(|x|)><around*|(|m<rsup|2>+<around*|(|-\<Delta\>|)><rsup|\<sigma\>>|)>\<varphi\><around*|(|x|)>\<mathd\>x,
  </equation*>

  with <math|\<sigma\>\<in\><around*|(|3/4,1|]>> and where
  <math|<around*|(|-\<Delta\>|)><rsup|\<sigma\>>> is the fractional Laplacian
  defined via Fourier transform. The interaction potential
  <math|V<around*|(|\<varphi\>|)>> is taken to be the quartic
  polynomial<nbsp><hlink|(4)|#eq:action>. This model has been considered in
  the constructive literature in<nbsp><cite|brydgesCriticalF42003>: when
  <math|\<sigma\>=1> it corresponds to the standard
  <math|\<Phi\><rsup|4><rsub|3>> model while when <math|\<sigma\>=3/4> the
  model is critical. In the range <math|\<sigma\>\<in\><around*|(|3/4,1|]>>
  it is subcritical and moreover it satisfies the basic requirements for
  EQFTs (reflection positivity and Euclidean invariance). The associated
  \Plocal\Q Langevin dynamics is given by the non-linear fractional parabolic
  SPDEs\ 

  <html-attr|id|eq:langevin-phi4-frac|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><around*|(|t,x|)>=-<around*|(|m<rsup|2>+<around*|(|-\<Delta\>|)><rsup|\<sigma\>>|)>\<phi\><around*|(|t,x|)>-<around*|[|\<lambda\>\<phi\><around*|(|t,x|)><rsup|3>-c
    \<phi\><around*|(|t,x|)>|]>+2<rsup|1/2>\<xi\><around*|(|t,x|)>.
  </equation>

  Duch\UGubinelli\URinaldi<nbsp><cite|DuchGubinelliRinaldi2023> extended the
  Gubinelli\UHofmanova<nbsp><cite|GubinelliHofmanova2021> results for the SQ
  via<nbsp><hlink|(17)|#eq:langevin-phi4-frac> of the fractional
  <math|\<Phi\><rsup|4><rsub|3>> model to the full subcritical regime
  <math|\<sigma\>\<in\><around*|(|3/4,1|]>> verifying the
  Osterwalder\USchrader axioms (apart from rotational invariance).

  The paper<nbsp><cite|GubinelliHofmanova2021> contains also an analysis of
  the measure via its SQ representation. In particular, this proves a certain
  stretched exponential integrability, an integration by parts formula and
  the non-Gaussianity of any limit measure.
  Albeverio\UKusuoka<nbsp><cite|albeverioConstructionNonGaussianRotationinvariant2022>
  use different regularisation procedure to construct a measure on the whole
  <math|\<bbb-R\><rsup|3>> with rotational invariance but without
  translational invariance. As of May 2024, it remained open to obtain the
  full Euclidean symmetry together with reflection positivity of the limiting
  <math|\<Phi\><rsup|4><rsub|3>> measure within the SQ approach. The main
  issue is a lack of control of the uniqueness of the limit as the IR cutoff
  is removed.\ 

  Jagannath\UPerkowski<nbsp><cite|jagannathSimpleConstructionDynamical2023>
  found a transformation of the dynamical <math|\<Phi\><rsup|4><rsub|3>>
  equation that treats this model using standard estimates in Besov spaces,
  i.e. without using a more elaborate theory like regularity structures or
  paracontrolled distributions. In the same paper they also prove global
  space\Utime well-posedness using the Gubinelli\UHofmanova<nbsp><cite|GubinelliHofmanova2018>
  approach. This simplified method was then used by Bailleul\UDang\UFerdinand
  to stochastically quantise the <math|\<Phi\><rsup|4><rsub|3>> measure on a
  compact Riemannian manifold<nbsp><cite|bailleulPhiMeasuresCompact2023>.
  Bailleul<nbsp><cite|bailleulUniquenessPhiMeasures2023> proved uniqueness of
  the invariant measure for the <math|\<Phi\><rsup|4><rsub|3>> dynamics on a
  manifold using coupling methods and Girsanov's theorem.\ 

  Finally, Duch\UDybalski\UJahandideh<nbsp><cite|duchStochasticQuantizationTwodimensional2023>
  provide a complete verification of the Osterwalder\USchräder axioms,
  including rotational invariance for the SQ of
  <math|\<Phi\><rsup|4><rsub|2>>. They go around the difficulties of the
  analysis in<nbsp><cite|GubinelliHofmanova2021> due to the lattice cutoff by
  studying a theory on a large sphere and sending the radius to
  <math|\<infty\>>. A similar analysis for <math|\<Phi\><rsup|4><rsub|3>>
  seems possible albeit technically challenging.

  <subsubsection|Weak universality>

  Before closing this discussion of the SQ of the
  <math|\<Phi\><rsup|4><rsub|2,3>> models, consider several related results
  on the interpretation of the associated SPDEs as universal large-scale
  limits of a wide class of \Pmicroscopic\Q dynamical models with generic
  weakly nonlinear interaction.

  \ Mourrat\UWeber<nbsp><cite|mourrat_convergence_2017> gave a first
  application of the global solution theory developed in<nbsp><cite|MW17>
  showing the convergence of a continuous time Glauber dynamics of the
  Ising\UKac model to the Langevin dynamics of <math|\<Phi\><rsup|4><rsub|2>>
  under space\Utime rescaling and appropriate tuning of the parameter of the
  model (a so called <with|font-shape|italic|weak universality> result),
  provided the initial conditions converge.
  Hairer\UIberti<nbsp><cite|hairer_tightness_2018> completed this analysis
  and used the convergence of the dynamics to show that on a bounded domain
  the Ising\UKac measure converges to the <math|\<Phi\><rsup|4><rsub|2>>
  Euclidean field recovering via SQ a result known via constructive methods.
  The identification of the limit makes use of the ergodicity of the dynamics
  proven by Tsatsoulis\UWeber<nbsp><cite|tsatsoulisSpectralGapStochastic2018>
  and crucially of the finite-volume setting. A similar identification in
  infinite volume is still an open problem.\ 

  Shen\UWeber<nbsp><cite|shenGlauberDynamics2D2018> extends the analysis of
  the Ising\UKac dynamics to cover the situation of the Blume\UCapel model
  (or diluted Ising model) and they show that with appropriate choice of the
  microscopic parameters the Glauber dynamics converge to the Langevin
  dynamics of the <math|\<Phi\><rsup|6><rsub|2>> model.

  Weak universality of the <math|\<Phi\><rsup|4><rsub|3>> dynamics has been
  first established for local solutions in the work of
  Hairer\UXu<nbsp><cite|hairer_large_scale_2018> and
  Furlan\UGubinelli<nbsp><cite|furlan2019weak>. Both papers consider the
  large scale limit of \Pmicroscopic\Q SPDEs with general classes of weak
  nonlinearities. Zhu\UZhu<nbsp><cite|zhuWeakUniversalityDynamical2018>
  extended these results to global space\Utime solutions, under appropriate
  conditions on the coercivity of the non-linearity.
  Shen\UXu<nbsp><cite|shenWeakUniversalityDynamical2017> instead focused on
  models with non-Gaussian noises and general non-linearities and
  Erhard\UXu<nbsp><cite|erhardWeakUniversalityDynamical2022> on models where
  the Laplacian is replaced by a higher-order operator.

  Convergence of lattice approximations in <math|d=3> was first shown by
  Zhu\UZhu<nbsp><cite|ZZ18> locally-in-time and on the torus, and then in
  full space and globally in time in<nbsp><cite|GubinelliHofmanova2021> using
  the extension of paracontrolled calculus to the discrete setting by
  Martin\UPerkowski<nbsp><cite|martinParacontrolledDistributionsBravais2019>.
  In both cases the lattice model is given by a discrete approximation of the
  continuum SPDE.\ 

  In 2023, Grazieschi\UMatetski\UWeber<nbsp><cite|grazieschiDynamicalIsingKacModel2023>
  established convergence of the <math|d=3> Glauber Ising\UKac dynamics in
  finite volume to the corresponding Langevin SPDE for
  <math|\<Phi\><rsup|4><rsub|3>> settling a long-standing conjecture of
  Giacomin, Lebowitz and Presutti via a version of the theory of regularity
  structures adapted to deal with the convergence of the lattice setting to
  the continuum developed in<nbsp><cite|hairer_discretisations_2018>.\ 

  <subsection|Equations for Euclidean fields>

  Only a few distinct \Precipes\Q to connect (in a sufficiently explicit and
  useful way) a stochastic differential equation to a prescribed measure
  <math|\<nu\>> of Gibbs' type. This section refrains from a fully rigorous
  formulation of the results in order to give a broader perspective on the
  possible approaches. It should be noted however that each of the different
  methods can be implemented rigorously at least in some specific situations.
  For simplicity, consider a general Euclidean measure heuristically given in
  the form

  <html-attr|id|eq:gibbs-eqs|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z>\<mathd\>\<varphi\>,<space|2em>\<varphi\>:\<Lambda\>\<rightarrow\>\<bbb-R\>
  </equation>

  where <math|\<Lambda\>=\<bbb-R\><rsup|d>> and <math|S> is an action
  functional. The reader can replace this formal measure with a
  finite-dimensional approximation to interpret the results in this section
  more precisely. A list of various approaches to stochastically
  quantise<nbsp><hlink|(18)|#eq:gibbs-eqs> goes as follows.

  <\description>
    <item*|Nelson's stochastic mechanics>The work of
    Nelson<nbsp><cite|MR0214150|nelsonQuantumFluctuations1985> on
    <with|font-shape|italic|stochastic mechanics>, is also commonly referred
    a stochastic quantisation. However the basic motivations are very
    different from those of Parisi\UWu and Nelson himself argues
    in<nbsp><cite|nelsonStochasticMechanicsRelativistic2014> that his
    stochastic mechanics would better be called <with|font-shape|italic|basic
    stochasticization>, \Pas the physics remains classical\Q. Nelson's theory
    is an alternative approach to quantum mechanics in which the trajectories
    of the configurations of a mechanical system are the samples of a Markov
    process and are regarded as real physical objects. Despite this word of
    warning there are reason to consider also Nelson's stochastic process as
    a stochastic quantisation procedure in the spirit of this review.
    Formally, the basic equation of stochastic (field) mechanics has the form

    <html-attr|id|eq:nelson-sm|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|x<rsub|0>>\<varphi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>=-<frac|\<delta\>
      log \<Psi\><around*|(|\<varphi\><around*|(|x<rsub|0>|)>|)>|\<delta\>\<varphi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>>+\<xi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>,
    </equation>

    where <math|<around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>\<in\>\<Lambda\>=\<bbb-R\>\<times\>\<bbb-R\><rsup|d-1>>,
    <math|\<xi\>> is a white noise in <math|\<bbb-R\><rsup|d>>. The path
    <math|x<rsub|0>\<in\>\<bbb-R\>\<mapsto\><around*|(|\<varphi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>|)><rsub|<wide|x|\<bar\>>\<in\>\<bbb-R\><rsup|d>>>
    is interpreted as a stationary dynamical trajectory of a scalar field in
    <math|d-1> dimensions. The functional <math|\<Psi\>> describe the drift
    in the SPDE via its logarithmic derivative. For an appropriate choice of
    the function <math|\<Psi\>>, there exists a solution
    to<nbsp><hlink|(19)|#eq:nelson-sm> which is stationary in the
    <math|x<rsub|0>> direction and whose trajectories have law given by
    <math|\<nu\>>. When <math|d=1> this corresponds to the original quantum
    mechanical setting of Nelson where <math|\<Psi\>> is the \Pground state\Q
    wave-function of the QM model and the measure <math|\<nu\>> give the
    Euclidean dynamics in path space of such ground state. Rigorously
    implementing this approach when <math|d\<gtr\>1> is nontrivial, some
    discussion can be found in<nbsp><cite|limingUniquenessNelsonsDiffusions1999|wuUniquenessNelsonDiffusions2000>.
    Unfortunately, the drift in Nelson's diffusion<nbsp><hlink|(19)|#eq:nelson-sm>
    is not an explicit functional and is of difficult access since it is
    given by the solution of the eigenvalue problem for the quantum
    mechanical Hamiltonian. This is a serious limitation in its use for
    constructive purposes.

    <item*|Parabolic SQ>As we have seen, Parisi\UWu SQ is given by a Langevin
    dynamics of the form

    <html-attr|id|eq:parsq|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|t>\<varphi\><around*|(|t,x|)>=-<frac|\<delta\>S<around*|(|\<varphi\><around*|(|t|)>|)>|\<delta\>\<varphi\><around*|(|t,x|)>>+2<rsup|1/2>*\<xi\><around*|(|t,x|)>,<space|2em>t\<in\>\<bbb-R\>,x\<in\>\<Lambda\>;
    </equation>

    where <math|\<delta\>S/\<mathd\>\<varphi\>> is the gradient of the
    functional <math|S> and <math|\<xi\>> a <math|d+1> dimensional white
    noise. Under appropriate conditions, there exists a stationary (in
    <math|t>) solution of Eq.<nbsp><hlink|(20)|#eq:parsq> whose
    fixed-<math|t> marginal <math|\<varphi\><around*|(|t|)>> has law
    <math|\<nu\>>. In this case the equation lives in a space-time which has
    one dimension more than the original Euclidean measure and in the scalar
    case it is given by a parabolic SPDE, cfr.
    Eq.<nbsp><hlink|(7)|#eq:langevin-phi4-simple>.

    <item*|Elliptic SQ>Working on the approximate analysis of the critical
    properties of the random field Ising model,
    Parisi\USourlas<nbsp><cite|parisi_random_1979>, found a surprising SQ
    procedure. They considered the solution of the elliptic SPDE

    <html-attr|id|eq:ellipsq|<html-tag|a|>>

    <\equation>
      -\<Delta\><rsub|z>\<varphi\><around*|(|z,x|)>=-<frac|\<delta\>S<around*|(|\<varphi\><around*|(|z|)>|)>|\<delta\>\<varphi\><around*|(|z,x|)>>+<around*|(|4\<pi\>|)><rsup|1/2>\<xi\><around*|(|z,x|)>,<space|2em>z\<in\>\<bbb-R\><rsup|2>,x\<in\>\<Lambda\>,
    </equation>

    and argued with formal manipulations that for any fixed
    <math|z\<in\>\<bbb-R\><rsup|2>>, the random field
    <math|x\<in\>\<bbb-R\><rsup|d>\<mapsto\>\<varphi\><around*|(|z,x|)>> has
    the same distribution as the EQFT<nbsp><math|\<nu\>>. Remarkably, the
    proof of SQ relies on a supersymmetry hidden in the problem. An early
    rigorous analysis of the distribution of solutions to the elliptic
    equation<nbsp><hlink|(21)|#eq:ellipsq> was given by
    Klein\ULandau\UPerez<nbsp><cite|klein_supersymmetry_1984> which
    established part of this conjectured phenomenon. In 2019--2020,
    Albeverio\UDe<nbsp>Vecchi\UGubinelli<nbsp><cite|AlbeverioDeVecchiGubinelli2020|albeverio2019elliptic>
    analysed the full claim and proved the result under certain conditions on
    the action functional <math|S> and on the uniqueness of solutions to the
    elliptic equation in infinite volume, therefore establishing the
    possibility of rigorous SQ with elliptic equations. Proofs of SQ via
    elliptic equations have been established for the
    <math|exp<around*|(|\<varphi\>|)><rsub|2>><nbsp><cite|albeverio2019elliptic>
    and for the <math|sinh<around*|(|\<varphi\>|)><rsub|2>><nbsp><cite|barashkovEllipticStochasticQuantization2021>
    models. A supersymmetric analysis of parabolic SQ can be found
    in<nbsp><cite|devecchiNoteSupersymmetryStochastic2021>.

    <item*|Canonical SQ>Provided that <math|\<gamma\>\<gtr\>0>, stationary
    solutions of the \Pwave\Q equation

    <html-attr|id|eq:wave-eq|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|t><rsup|2>\<varphi\><around*|(|t,x|)>=-\<gamma\>\<partial\><rsub|t>\<varphi\><around*|(|t,x|)>-S<rprime|'><around*|(|\<varphi\><around*|(|t,x|)>|)>+<around*|(|2\<gamma\>|)><rsup|1/2>*\<xi\><around*|(|t,x|)>,<space|2em>t\<in\>\<bbb-R\>,x\<in\>\<Lambda\>;
    </equation>

    have invariant measures given by <math|\<nu\>>. More precisely, this
    equation corresponds to a stochastic perturbation of a first order
    Hamiltonian system:

    <\equation*>
      <choice|<tformat|<table|<row|<cell|\<partial\><rsub|t>\<varphi\><around*|(|t,x|)>=<frac|\<delta\>H<around*|(|\<varphi\><around*|(|t|)>,<wide|\<varphi\>|\<dot\>><around*|(|t|)>|)>|\<delta\><wide|\<varphi\>|\<dot\>><around*|(|t,x|)>>>>|<row|<cell|\<partial\><rsub|t><wide|\<varphi\>|\<dot\>><around*|(|t,x|)>=-<frac|\<delta\>H<around*|(|\<varphi\><around*|(|t|)>,<wide|\<varphi\>|\<dot\>><around*|(|t|)>|)>|\<delta\>\<varphi\><around*|(|t,x|)>>-\<gamma\><frac|\<delta\>H<around*|(|\<varphi\><around*|(|t|)>,<wide|\<varphi\>|\<dot\>><around*|(|t|)>|)>|\<delta\><wide|\<varphi\>|\<dot\>><around*|(|t,x|)>>+<around*|(|2\<gamma\>|)><rsup|1/2>*\<xi\><around*|(|t,x|)>>>>>>
    </equation*>

    for the pair of canonical variables <math|<around*|(|\<varphi\>,<wide|\<varphi\>|\<dot\>>|)>>
    with Hamiltonian function

    <\equation*>
      H<around*|(|\<psi\>,<wide|\<psi\>|\<dot\>>|)>=<frac|1|2><big|int><rsub|\<Lambda\>><around*|\||<wide|\<psi\>|\<dot\>><around*|(|x|)>|\|><rsup|2>\<mathd\>x+S<around*|(|\<psi\>|)>.
    </equation*>

    The dynamics formally conserves the Gibbs measure

    <\equation*>
      \<nu\><around*|(|\<mathd\>\<psi\>\<mathd\><wide|\<psi\>|\<dot\>>|)>=<frac|e<rsup|-H<around*|(|\<psi\>,<wide|\<psi\>|\<dot\>>|)>>|Z>\<mathd\>\<psi\>\<mathd\><wide|\<psi\>|\<dot\>>,
    </equation*>

    under which <math|\<psi\>> has law <math|\<nu\>> and
    <math|<wide|\<psi\>|\<dot\>>> is independently distributed as a white
    noise with variance proportional to <math|\<gamma\><rsup|-1>>. Canonical
    stochastic quantisation was introduced in the physics literature by
    Ryan\USaito\UShigemoto<nbsp><cite|ryangCanonicalStochasticQuantization1985>.
    The analysis of the SPDE<nbsp><hlink|(22)|#eq:wave-eq> is plagued by UV
    problems, as expected from its relation with the EQFT.
    Albeverio\UHaba\URusso<nbsp><cite|albeverioTrivialSolutionsNonlineartwospace1996>
    analysed the need for renormalisation in stochastic wave equations with
    polynomial non-linearities in dimensions <math|d\<geqslant\>2>. The
    construction of pathwise solutions to the non-linear wave equation
    corresponding to the <math|\<Phi\><rsup|4><rsub|2>> model has been
    obtained first locally<nbsp><cite|GubinelliKochOh2018> via the DPD trick
    and then globally in space-time<nbsp><cite|GubinelliKochOhTolomeo2020>
    using the finite-propagation speed of the equation and energy methods.
    The stochastic wave equation requires the same renormalisation of the
    Euclidean measure. This, on one hand, is expected by the SQ relation and,
    on the other, is quite surprising since the linear wave equation has
    remarkably different regularisation properties compared to the heat
    equation. Indeed the proof in<nbsp><cite|GubinelliKochOh2018> requires a
    careful geometric analysis of non-linear wave interaction to conclude
    that no further renormalisation, besides Wick ordering, is needed.
    Initial attempts to discuss non-linear renormalised dynamics in
    <math|d=3><nbsp><cite|GubinelliKochOh2024> confirmed that the analysis of
    the canonical SQ equation is much more involved than its parabolic
    counterpart. Finally Bringmann\UDeng\UNahmod\UYue<nbsp><cite|bringmannInvariantGibbsMeasures2022>
    constructed solutions to the canonical stochastic quantisation equation
    of <math|\<Phi\><rsup|4><rsub|3>> in a technical tour-de-force. The
    solution theory for the equation required the introduction of new ideas
    and tools, in the form of a more general expansion in
    <with|font-shape|italic|random tensors> instead of paraproducts, and a
    precise description of the sample paths of the
    <math|\<Phi\><rsup|4><rsub|3>> measure, obtained via the use of the
    parabolic SQ equation. Despite these advances in our understanding of
    this class of equations, the use of the canonical SQ equation for
    constructive purposes seems however not yet feasible.
  </description>

  Fundamental properties of EQFT are <with|font-series|bold|reflection
  positivity> (RP) and <with|font-series|bold|invariance under Euclidean
  transformations> (see e.g.<nbsp><cite|GlimmJaffe1987>). These are needed to
  reconstruct a bona-fide Minkowskian QFT via analytic continuation of the
  Euclidean correlation functions. Beside the various methods of SQ described
  above, proving that a stochastic equation generates probability measures
  having the properties of EQFTs is still a not-well understood topic. For
  example, Albeverio\UYoshida<nbsp><cite|albeverioMapsEllipticSPDEs2002>
  investigated a class of elliptic SPDE showing that they do not give rise to
  reflection positive measures. Even in the cases where the SQ equation is
  relatively well understood, the need of cutoffs to regulate UV and IR
  divergencies, or the intrinsic features of the particular SQ method,
  interfere with reflection positivity and/or invariance under Euclidean
  transformations. Jaffe<nbsp><cite|jaffe_stochastic_2015> analysed the
  situation of the parabolic SQ of a scalar field and concluded that, in
  general, one needs to take the infinite-volume limit to obtain a reflection
  positive Euclidean field. To avoid this difficulty it is possible to
  \Pwarm-up\Q the parabolic SQ by starting from the EQFT as initial
  condition, as implemented e.g. in<nbsp><cite|AlbeverioKusuoka2017|GubinelliHofmanova2021|DuchGubinelliRinaldi2023>.

  <subsubsection|The variational/FBSDE approach>

  SQ has been put in relation also with renormalisation group ideas and other
  techniques of stochastic analysis. The starting point is the decomposition
  of the (static) GFF in sum of independent random variables. In the
  continuum this takes the convenient form of a probability space
  <math|\<bbb-P\>> supporting a field-valued martingale
  <math|<around*|(|W<rsub|t>:\<bbb-R\><rsup|d>\<rightarrow\>\<bbb-R\>|)><rsub|t\<in\><around*|[|0,\<infty\>|]>>>
  whose terminal value <math|W<rsub|\<infty\>>> is distributed like the
  massive GFF <math|\<mu\>>, i.e

  <\equation*>
    \<bbb-E\><around*|[|W<rsub|\<infty\>><around*|(|x|)>W<rsub|\<infty\>><around*|(|y|)>|]>=<around*|(|m<rsup|2>-\<Delta\>|)><rsup|-1><around*|(|x,y|)>,
  </equation*>

  for <math|x,y\<in\>\<Lambda\>>. Here <math|\<bbb-E\>> denotes expectation
  with respect to <math|\<bbb-P\>>. The Gibbs measure

  <\equation*>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-V<around*|(|\<varphi\>|)>>|Z>\<mu\><around*|(|\<mathd\>\<varphi\>|)>
  </equation*>

  corresponds to the law of <math|W<rsub|\<infty\>>> under the probability
  measure <math|\<bbb-Q\>> with density

  <\equation*>
    <frac|\<mathd\>\<bbb-Q\>|\<mathd\>\<bbb-P\>>=<frac|e<rsup|-V<around*|(|W<rsub|\<infty\>>|)>>|Z>.
  </equation*>

  With suitable conditions on the potential <math|V >it is possible to show
  that,

  <\equation*>
    \<nu\>=Law<rsub|\<bbb-Q\>><around*|(|W<rsub|\<infty\>>|)>=Law<rsub|\<bbb-P\>><around*|(|Y<rsub|\<infty\>>|)>,
  </equation*>

  i.e. the EQFT corresponds to the law under the probability <math|\<bbb-P\>>
  of the terminal value <math|Y<rsub|\<infty\>>> of a process
  <math|<around*|(|Y<rsub|t>|)><rsub|t\<in\><around*|[|0,\<infty\>|]>>>
  solution to the stochastic equation

  <html-attr|id|eq:fbsde|<html-tag|a|>>

  <\equation>
    Y<rsub|t>=W<rsub|t>-<big|int><rsub|0><rsup|t><wide|C|\<dot\>><rsub|s>\<bbb-E\><rsub|s><around*|[|\<nabla\>V<around*|(|Y<rsub|\<infty\>>|)>|]>\<mathd\>s
  </equation>

  where <math|<around*|(|\<bbb-E\><rsub|s>|)><rsub|s\<in\><around*|[|0,\<infty\>|]>>>
  is the family of conditional expectations generated by the filtration
  <math|<around*|(|\<cal-F\><rsub|s>|)><rsub|s\<in\><around*|[|0,\<infty\>|]>>>
  of <math|W> and <math|<wide|C|\<dot\>><rsub|s>> is a kernel which gives the
  covariance of <math|W>:

  <\equation*>
    \<bbb-E\><around*|[|W<rsub|T><around*|(|x|)>W<rsub|T><around*|(|y|)>|]>=<big|int><rsub|0><rsup|T><wide|C|\<dot\>><rsub|s><around*|(|x,y|)>\<mathd\>s,
  </equation*>

  and therefore satisfies

  <\equation*>
    <big|int><rsub|0><rsup|\<infty\>><wide|C|\<dot\>><rsub|s>\<mathd\>s=<around*|(|m<rsup|2>-\<Delta\>|)><rsup|-1>.
  </equation*>

  Eq.<nbsp><hlink|(23)|#eq:fbsde> is not a standard SDE since the drift
  depends, via the conditional expectation on the whole law of
  <math|<around*|(|Y<rsub|t>|)><rsub|t\<in\><around*|[|0,\<infty\>|]>>>.
  Since the conditional expectation can be computed via a so-called backwards
  SDE (BSDE), and the dynamics of <math|Y> is solved forward in time, this
  equation is referred to as a <with|font-shape|italic|forward-backward SDE>
  (FBSDE).\ 

  FBSDEs are connected to solutions of a class of fully non-linear (here
  infinite-dimensional) PDEs and to stochastic control problems. For general
  background on these connections the reader can
  consult<nbsp><cite|zhangBackwardStochasticDifferential2017> for the
  finite-dimensional situation and <cite|fabbriStochasticOptimalControl2017>
  for a discussion of Hilbert-space valued processes.

  For the Eq.<nbsp><hlink|(23)|#eq:fbsde> this connection goes as follows.
  Let <math|<around*|(|\<cal-V\><rsub|s>:<around*|(|\<Lambda\>\<rightarrow\>\<bbb-R\>|)>\<rightarrow\>\<bbb-R\>|)><rsub|s\<in\><around*|[|0,\<infty\>|]>>>
  be the functional solution to the <math|\<infty\>>-dimensional
  Hamilton\UJacobi\UBellman (HJB) equation

  <html-attr|id|eq:hjb|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|s>\<cal-V\><rsub|s>=<frac|1|2>Tr
    <around*|[|<wide|C|\<dot\>><rsub|s>\<nabla\><rsup|2>\<cal-V\><rsub|s>|]>+<frac|1|2><around*|\<langle\>|\<nabla\>\<cal-V\><rsub|s>,<wide|C|\<dot\>><rsub|s>\<nabla\>\<cal-V\><rsub|s>|\<rangle\>>,<space|2em>\<cal-V\><rsub|\<infty\>>=V.
  </equation>

  For any <math|t\<in\><around*|(|0,\<infty\>|)>>, the functional
  <math|\<cal-V\><rsub|t><around*|(|\<varphi\>|)>> is the value of the
  optimal control problem

  <html-attr|id|eq:var-func|<html-tag|a|>>

  <\equation>
    \<cal-V\><rsub|t><around*|(|\<varphi\>|)>=inf<rsub|u>
    \<bbb-E\><around*|[|V<around*|(|Y<rsub|\<infty\>><rsup|u>|)>+<frac|1|2><big|int><rsub|t><rsup|\<infty\>><around*|\<\|\|\>|u<rsub|s>|\<\|\|\>><rsup|2>\<mathd\>s|]>,
  </equation>

  where the infimum runs over all the controls <math|u> with values in
  <math|L<rsup|2><around*|(|\<Lambda\>|)>> and adapted to the filtration of
  <math|W> and the controlled process <math|<around*|(|Y<rsup|u><rsub|s>|)><rsub|s\<in\><around*|[|t,\<infty\>|]>>>
  satisfies

  <\equation*>
    Y<rsup|u><rsub|\<infty\>>=\<varphi\>+<around*|(|W<rsub|\<infty\>>-W<rsub|t>|)>+<big|int><rsub|t><rsup|\<infty\>><wide|C|\<dot\>><rsub|s><rsup|1/2>u<rsub|s>\<mathd\>s.
  </equation*>

  Moreover the relation

  <html-attr|id|eq:boue-dupuis|<html-tag|a|>>

  <\equation>
    -log Z=-log \<bbb-E\><around*|[|exp<around*|(|-V<around*|(|W<rsub|\<infty\>>|)>|)>|]>=\<cal-V\><rsub|0><around*|(|\<varphi\>|)>=inf<rsub|u>
    \<bbb-E\><around*|[|V<around*|(|Y<rsub|\<infty\>><rsup|u>|)>+<frac|1|2><big|int><rsub|0><rsup|\<infty\>><around*|\<\|\|\>|u<rsub|s>|\<\|\|\>><rsup|2>\<mathd\>s|]>
  </equation>

  holds.

  The FBSDE<nbsp><hlink|(23)|#eq:fbsde> is the Euler\ULagrange equation for
  the critical points of the variational problem<nbsp><hlink|(25)|#eq:var-func>.
  From<nbsp><hlink|(24)|#eq:hjb> and Itô formula it follows that

  <html-attr|id|eq:cond-exp|<html-tag|a|>>

  <\equation>
    \<bbb-E\><rsub|s><around*|[|\<nabla\>V<around*|(|Y<rsub|\<infty\>>|)>|]>=\<nabla\>\<cal-V\><rsub|s><around*|(|Y<rsub|s>|)>,
  </equation>

  and that the FBSDE<nbsp><hlink|(23)|#eq:fbsde> corresponds to the solution
  of a standard \Ptime-inhomogeneous\Q Markovian SDE

  <html-attr|id|eq:polchinski-process|<html-tag|a|>>

  <\equation*>
    Y<rsub|t>=W<rsub|t>-<big|int><rsub|0><rsup|t><wide|C|\<dot\>><rsub|s>\<nabla\>\<cal-V\><rsub|s><around*|(|Y<rsub|s>|)>\<mathd\>s.
  </equation*>

  \;

  These connections are well known in finite dimensions and can be adapted to
  the infinite-dimensional setting of measures on function spaces. In 2020,
  Barashkov and Gubinelli adapted these objects to EQFTs
  <cite|BarashkovGubinelli2020>. Equation<nbsp><hlink|(26)|#eq:boue-dupuis>
  was used to prove upper and lower bounds on the renormalised partition sum
  of the <math|\<Phi\><rsup|4><rsub|3>> EQFT on a torus and also to obtain a
  <math|\<Gamma\>>-convergence result of the variational problem as the UV
  cutoff is removed, obtaining a renormalised variational description for the
  Laplace transform of the <math|\<Phi\><rsup|4><rsub|3>> field. In order to
  deal with the UV singularities, a specific form of the decomposition of the
  GFF was chosen in which the parameter <math|t> plays the role of an
  effective UV cutoff scale. With this choice Eq.<nbsp><hlink|(24)|#eq:hjb>
  becomes the well-known Polchinski renormalisation flow
  equation<nbsp><cite|polchinski_renormalization_1984> and the solution
  <math|<around*|(|Y<rsub|t>|)><rsub|t\<in\><around*|[|0,\<infty\>|]>>> of
  the Markovian SDE<nbsp><hlink|(27)|#eq:polchinski-process> is called the
  Polchinski process. Bauerschmidt, Bodineau and Dagallier have analysed the
  Polchinski equation in the setting of EQFT in a series of
  works<nbsp><cite|bauerschmidtLogSobolevInequality2021|bauerschmidtLogSobolevInequalityVarphi2022>
  and used it for the lattice approximations to deduce log Sobolev
  inequalities which are uniform in the lattice spacing, in particular for
  the <math|\<Phi\><rsup|4><rsub|2,3>> and sine\UGordon (for
  <math|\<beta\><rsup|2>\<less\>6\<pi\>>) EQFTs.\ 

  Direct a priori estimates for the Polchinski equation involving Bosonic
  fields seems difficult to obtain, especially in the setting of
  <math|\<Phi\><rsup|4>> theories where the large field problem is more
  severe. See the lecture notes of Bauerschmidt\UBodineau\UDagallier<nbsp><cite|bauerschmidtStochasticDynamicsPolchinski2023>
  for an extensive review of the Polchinski equation and its constructive
  uses. In<nbsp><cite|BarashkovGubinelli2020> the use of the variational
  problem<nbsp><hlink|(25)|#eq:var-func> and of PDE estimates which directly
  exploit the coercivity of the potential, allowed to get around the analytic
  difficulties.\ 

  The FBSDE<nbsp><hlink|(23)|#eq:fbsde> bypasses the lack of useful estimates
  for the solutions of the Polchinski equation, and it has been used
  in<nbsp><cite|BarashkovGubinelli2021> to control directly the infinite
  volume limit of <math|\<Phi\><rsup|4><rsub|2>> and of the
  <math|exp<around*|(|\<varphi\>|)><rsub|2>> EQFTs.
  Moreover<nbsp><cite|barashkov2021phi43> use an approximate version of this
  stochastic dynamics to construct a measure which is absolutely continuous
  to <math|\<Phi\><rsup|4><rsub|3>> and prove that the
  <math|\<Phi\><rsup|4><rsub|3>> EQFT is singular with respect to the GFF
  already in finite volume. While the singularity was expected, there is no
  proof of it in the constructive literature besides the
  paper<nbsp><cite|albeverioRemarkNonequivalenceTimezero2008> which however
  investigates the law of the \Ptime-zero\Q fields and not that of the full
  Euclidean field.

  The FBSDE<nbsp><hlink|(23)|#eq:fbsde>, its variational
  interpretation<nbsp><hlink|(25)|#eq:var-func> and the Markovian
  SDE<nbsp><hlink|(27)|#eq:polchinski-process> can be considered stochastic
  quantisations in the wider sense advocated here. The current formulation
  uses the scale-covariant equation

  <\equation*>
    \<mathd\>Y<rsub|a>=A<rsub|a><around|(|f<rsub|a>|)><frac|\<mathd\>a|a>
    +A<rsub|a><rsup|1/2>\<sigma\><rsub|a><frac|\<mathd\>W<rsub|a>|<sqrt|a>>.
  </equation*>

  Here <math|A<rsub|a>> is a local block-averaging operator and the effective
  force <math|f> and diffusivity <math|\<sigma\><rsup|2>> are local
  observable fields <cite|BailleulChevyrevGubinelli2026>. Replacing the local
  force by a terminal conditional expectation produces an approximate
  Wilson--Itô diffusion, not a proper WIDE unless a local limit is proved.

  <subsubsection|SQ of Euclidean Fermions>

  Euclidean correlation functions for Fermionic fields are expressible via a
  Gibbsian perturbations of Gaussian measures over Grassmann
  fields<nbsp><cite|Osterwalder72|Osterwalder73II> and interpreted as
  expectation values of Grassmann-valued non-commutative random fields.
  Ignoring the subtleties of the non-commutative setting and proceeding
  formally, a parabolic stochastic quantisation of the Fermionic EQFT can be
  established as in the Bosonic setting, modulo the graded structure of the
  underlying algebra of stochastic processes.\ 

  A precise early mathematical formulation of the stochastic setting has been
  discussed by Shcherbakov<nbsp><cite|shcherbakovElementsStochasticAnalysis1993|shcherbakovElementsStochasticAnalysis1993a|shcherbakovElementsStochasticAnalysis1993b>
  using the convex topology generated by a family of correlation functions
  and suitable generalisations of the notion of weak solutions to SDEs and of
  Girsanov's theorem. Later on Ignatyuk\UMalyshev\USidoravichius<nbsp><cite|ignatyukConvergenceStochasticQuantization1993|ignatyukConvergenceMethodStochastic1993>
  analysed the infinite time and infinite volume limit of the parabolic
  stochastic quantisation of boson and fermion fields via cluster expansion
  methods, however without removing the UV cutoff.\ 

  From 2020 to 2025, the stochastic analysis of Grassmann fields (with
  applications to the parabolic SQ equation for Euclidean fermions) was
  revisited in the context of algebraic non-commutative probability
  <cite|AlbeverioBorasiDeVecchiGubinelli2020|ChandraHairerPeev2023|DeVecchiFrestaGordinaGubinelli2025>.
  This approach equips the noncommutative random variables with a Banach
  topology, allowing a direct analysis of SDEs and SPDEs and control of the
  various limiting procedures. The removal of the UV cutoff in the parabolic
  SQ equations remains however open. The key issue is the unbounded nature of
  the Wick powers of the Grassmann fields which create challenging
  difficulties in the non-commutative context. In order to overcome the
  problem, both a localisation procedure<nbsp><cite|ChandraHairerPeev2023>
  and appropriate non-commutative <math|L<rsup|p>>-spaces<nbsp><cite|DeVecchiFrestaGordinaGubinelli2025>
  have been investigated without definitive results for the stochastic
  quantisation programme. Local renormalised solutions to the SQ equation of
  mixed boson-fermion models have been analysed
  in<nbsp><cite|ChandraHairerPeev2023>.\ 

  SQ of Grassmann fields via the FBSDE has been studied
  in<nbsp><cite|DeVecchiFrestaGubinelli2025> for a class of subcritical
  theories. In 2024, Duch<nbsp><cite|duchConstructionGrossNeveuModel2024>
  constructed solutions of the Polchinski flow equation for a critical
  fermionic model. While this result does not use SQ, the techniques used
  could be relevant to the development of SQ for critical models.

  <subsubsection|The three problems in SQ>

  The SQ procedures described above encounter the same three basic problems
  of constructive EQFT: the IR and UV and the large field problems.

  At the May 2024 snapshot, resolving the <with|font-shape|italic|UV problem>
  required one of three established approaches to singular SPDEs:

  <\itemize>
    <item><with|font-series|bold|Regularity structures> : so far this is the
    most systematic method. A series of works of Hairer and
    collaborators<nbsp><cite|Hairer2014|brunedAlgebraicRenormalisationRegularity2019|BCCH21>
    have built a general analytic theory of local solutions for parabolic and
    elliptic quasi-linear SPDEs. In parallel the probabilistic aspects have
    been dealt with in a series of works starting
    with<nbsp><cite|chandraAnalyticBPHZTheorem2016> where the BPHZ
    renormalisation scheme was extended to apply to the perturbative
    renormalisation of the stochastic objects and then, following ideas of
    Otto and collaborators, a general approach using spectral gap inequality
    and PDEs developed in<nbsp><cite|linaresDiagramfreeApproachStochastic2021|hairerBPHZTheoremRegularity2024>.
    The strong Feller property of the dynamics is investigated
    in<nbsp><cite|HairerMattingly2018>, while convergence from lattice models
    in<nbsp><cite|hairer_discretisations_2018>.

    <item><with|font-series|bold|Paracontrolled distributions> : the approach
    of Gubinelli\UImkeller\UPerkowski<nbsp><cite|GubinelliImkellerPerkowski2015>
    handles a restricted class of singular SPDEs, including the
    <math|\<Phi\><rsup|4><rsub|3>> model but not other interesting models
    where UV singularities are more serious. In particular it does not extend
    to the full subcritical regime. This problem has been addressed by
    Bailleul\UBernicot<nbsp><cite|bailleulHighOrderParacontrolled2019> which
    developed a higher-order version of the theory. Their approach also has
    the advantage of requiring only a parabolic semigroup with good estimates
    for its kernel and can, in principle, be adapted to equations on
    manifolds. The lack of a systematic expansion and the lack of a general
    approach to the analysis of the probabilistic objects renders the use of
    the higher order theory challenging. Paracontrolled calculus interacts
    easily with other PDE techniques, especially those needed to control the
    convergence from the lattice models and to establish a priori estimates.
    For this reason, it has been used by Hairer\URosati<nbsp><cite|hairerGlobalExistencePerturbations2023a>
    to prove global well-posedness of the stochastic Navier\UStokes equation
    on a two-dimensional periodic domain and in 2024 by
    Bringmann\UCao<nbsp><cite|bringmannGlobalWellposednessStochastic2024> to
    prove global well-posedness of the stochastic Abelian Higgs system in
    <math|d=2>.

    <item><with|font-series|bold|Renormalisation group equations> :
    Kupiainen<nbsp><cite|Kupiainen_16> introduced ideas from constructive
    renormalisation group (RG) theory in the analysis of singular SPDE, in
    particular applied to the <math|\<Phi\><rsup|4><rsub|3>> model. The basic
    tool is a (discrete) family of (RG) equations describing the
    <with|font-shape|italic|effective> dynamics at various \Pobservation\Q
    scales. This permits removal of the UV cutoff after an appropriate choice
    of boundary conditions for the RG equations.
    Duch<nbsp><cite|duchFlowEquationApproach2022|duchRenormalizationSingularElliptic2022>
    later proposed a continuous version of the scale decomposition which can
    be compactly encoded in a flow equation for the random coefficients in
    the effective description of the solution. More importantly, Duch found
    that a similar <with|font-shape|italic|flow equation> is satisfied by the
    cumulants of these random coefficients, giving a relatively general
    approach to the analysis of SPDE with polynomial non-linearities in the
    full subcritical regime. The method has been used
    in<nbsp><cite|DuchGubinelliRinaldi2023> to study the fractional
    <math|\<Phi\><rsup|4><rsub|3>> model in the full subcritical regime
    including a proof of SQ and it has been extended
    in<nbsp><cite|chandraFlowApproachGeneralized2024> to a wider class of
    subcritical SPDEs with non-polynomial interaction.\ 
  </itemize>

  For other background on theories for singular SPDEs the reader can consult
  the review of Gubinelli<nbsp><cite|gubinelliPanoramaSingularSPDEs2018> for
  the 2018 ICM or that of Corwin\UShen <cite|corwin_recent_2019>. A
  pedagogical overview of the probabilistic aspects of the various solution
  theories for singular SPDEs is Mourrat\UWeber\UXu's
  paper<nbsp><cite|mourratConstructionPhiDiagrams2017>.

  By May 2024, the UV problem for a large class of SQ equations was
  essentially under control through these theories; the large field and
  infinite volume problems are less well understood and many questions remain
  open.\ 

  The <with|font-shape|italic|large field problem> manifests itself in the
  difficulty of proving global solvability in time for the stochastic
  dynamics or in general existence of solutions for generic (possibly large)
  data and noises. Indeed the SPDEs involved in SQ of EQFT contain
  polynomially, or more generally, unbounded non-linearities, in particular
  generated by the various kinds of expansions introduced to solve the UV
  problem. In absence of suitable structures which could coerce solutions in
  a compact subspace of the state space, the non-Lipschitz nature of the
  coefficients of the SPDEs leaves the possibility of explosions or lack of
  control of the solutions upon removal of the UV cutoff.

  The <with|font-shape|italic|IR problem> requires understanding the
  equations in the full space. Here an additional difficulty is caused by the
  presence of the Gaussian noise which can manifest very large fluctuations
  in regions very far from the origin and forces an analysis based on
  weighted function spaces or the localisation of a priori estimates for
  solutions.\ 

  In the May 2024 snapshot, both the IR and large-field problems were
  understood only for equations with polynomial coercive terms like
  <math|P<around*|(|\<varphi\>|)><rsub|2>>, <math|\<Phi\><rsup|4><rsub|3>> or
  their fractional variants. Recent progresses are those
  of<nbsp><cite|bringmannGlobalWellposednessStochastic2024> obtaining a
  global-in-time solution theory for the Abelian Higgs system in <math|d=2>
  and of<nbsp><cite|chandraPrioriBounds2d2024> which proved the
  global-in-time well-posedness of the parabolic sine\UGordon model above the
  first threshold (i.e. for <math|\<beta\><rsup|2>> slightly above
  <math|4\<pi\>>).

  <subsubsection|Coupling>

  A <with|font-shape|italic|(probabilistic) coupling> of two probability
  measures <math|\<rho\><rsub|1>> and <math|\<rho\><rsub|2>> is a probability
  measure <math|\<pi\>> on a product space whose marginals are
  <math|\<rho\><rsub|1>> and <math|\<rho\><rsub|2>>. Stochastic quantisations
  induce naturally a coupling between the laws of the two processes <math|X>
  and <math|\<varphi\>>, respectively solutions of the linear and non-linear
  stochastic equation. Broadly speaking, SQ can be understood as a theory of
  (sufficiently nice) maps <math|\<Phi\>> which push forward a Gaussian
  measure <math|\<gamma\>> to an EQFT <math|\<nu\>=\<Phi\><rsub|#>\<gamma\>>
  of interest. The map <math|\<Phi\>> is the solution map of the SQ equation
  and <math|\<gamma\>> the law of the driving noise and they depend on the
  particular SQ method used. The associated \Phorizontal\Q approach to the
  analysis of EQFT is markedly different from the probabilistic constructive
  techniques based on various kind of \Pvertical\Q expansions of the
  Radon\UNikodym derivative <math|\<mathd\>\<nu\>/\<mathd\>\<mu\>> of
  <math|\<nu\>> with respect to <math|\<mu\>> (e.g. cluster expansions,
  possibly in phase space as in Glimm and Jaffe's method). This situation is
  captured by the following diagram:

  <\equation*>
    <tabular|<tformat|<cwith|1|-1|2|4|cell-valign|c>|<cwith|1|-1|2|4|cell-halign|c>|<cwith|1|-1|5|5|cell-valign|c>|<cwith|1|-1|1|1|cell-valign|c>|<table|<row|<cell|<text|(Gaussian
    noise)>>|<cell|\<gamma\>>|<cell|<long-arrow|\<rubber-rightarrow\>|\<Phi\><rsub|#>>>|<cell|\<nu\>>|<cell|<text|(interacting
    field)>>>|<row|<cell|>|<cell|>|<cell|>|<cell|<application-space|1em>\<longuparrow\><small|<frac|\<mathd\>\<nu\>|\<mathd\>\<mu\>>>>|<cell|>>|<row|<cell|>|<cell|>|<cell|>|<cell|\<mu\>>|<cell|<text|(Gaussian
    free field)>>>>>>
  </equation*>

  The push-forward point of view links SQ with the wider landscape of the
  study of transport of measures, see e.g.<nbsp><cite|mikulincerBrownianTransportMap2021|mikulincerLipschitzPropertiesTransportation2023>
  and to Eldan's method of stochastic localisation<nbsp><cite|eldanAnalysisHighdimensionalDistributions2023>.
  Also relevant here is the multi-scale Bakry\UEmery method of
  Bauerschmidt\UBodineau<nbsp><cite|bauerschmidtStochasticDynamicsPolchinski2023>.
  It extends standard functional analytic approaches to functional
  inequalities taking into account the specific difficulties of EQFT, in
  particular the need of a multi-scale analysis in order to overcome the UV
  divergences.

  <subsection|Techniques of SQ>

  The recent activity around SPDEs and SQ allowed to explore several
  interesting techniques to extract information on EQFTs from their SQ
  equations.

  <\description>
    <item*|Integrability>Bounds on integrability of the Euclidean measure
    were investigated by<nbsp><cite|MW20> in the context of
    <math|\<Phi\><rsup|4><rsub|3>>, and with a different approach
    in<nbsp><cite|GubinelliHofmanova2021>. Both papers obtain stretched
    exponential bounds from a priori pathwise bounds on the dynamics.
    Hairer\USteele<nbsp><cite|hairerPhiMeasureHas2022> devised a simpler and
    more effective approach that gives essentially optimal bounds. Consider a
    measure of the type<nbsp><hlink|(2)|#eq:gibbs-rn> and assume that we
    would like to bound quantities of the form

    <html-attr|id|eq:tilt-bound|<html-tag|a|>>

    <\equation>
      Z<rsup|G>\<assign\><big|int>e<rsup|G<around*|(|\<varphi\>|)>>\<nu\><around*|(|\<mathd\>\<varphi\>|)>,
    </equation>

    for some smooth positive function <math|G:\<bbb-R\><rsup|N>\<rightarrow\>\<bbb-R\><rsub|\<geqslant\>0>>.
    The Hairer\USteele method considers the <with|font-shape|italic|tilted>
    measure

    <html-attr|id|eq:tilted-measure|<html-tag|a|>>

    <\equation>
      \<nu\><rsup|G><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|G<around*|(|\<varphi\>|)>>\<nu\><around*|(|\<mathd\>\<varphi\>|)>|Z<rsup|G>>,
    </equation>

    and the associated modified Langevin equation

    <html-attr|id|eq:tilted-sde-rn|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|t><wide|\<phi\>|~><around*|(|t|)>=\<nabla\>G<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>-
      \<nabla\>S<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>+2<rsup|1/2>\<xi\>.<space|2em>t\<geqslant\>0.
    </equation>

    Provided the drift <math|\<nabla\>G<around*|(|\<phi\><around*|(|t|)>|)>>
    does not introduce additional UV singularities and that can be controlled
    by the coercive terms in <math| \<nabla\>S<around*|(|\<phi\><around*|(|t|)>|)>>,
    one can hope to prove SQ of <math|\<nu\><rsup|G>>
    via<nbsp><hlink|(30)|#eq:tilted-sde-rn> and a bound for
    <math|\<bbb-E\><around*|[|G<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>|]>>.
    Then it remains only to observe that, by Jensen's inequality

    <\equation*>
      1=<big|int>\<nu\><around*|(|\<mathd\>\<varphi\>|)>=Z<rsup|G><big|int>e<rsup|-G<around*|(|\<varphi\>|)>>\<nu\><rsup|G><around*|(|\<mathd\>\<varphi\>|)>\<geqslant\>Z<rsub|G>*exp<around*|(|-<big|int>G<around*|(|\<varphi\>|)>\<nu\><rsup|G><around*|(|\<mathd\>\<varphi\>|)>|)>
    </equation*>

    from which follows the bound

    <\equation*>
      \ <big|int>e<rsup|G<around*|(|\<varphi\>|)>>\<nu\><around*|(|\<mathd\>\<varphi\>|)>\<leqslant\>exp<big|int>G<around*|(|\<varphi\>|)>\<nu\><rsup|G><around*|(|\<mathd\>\<varphi\>|)>=exp<around*|<left|(|2>|\<bbb-E\><around*|[|G<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>|]>|<right|)|2>>.
    </equation*>

    for Eq.<nbsp><hlink|(28)|#eq:tilt-bound>.

    <item*|Decay of correlations>Decay of correlations for EQFT can also be
    deduced from SQ. In the early stages of development of SQ,
    Parisi<nbsp><cite|parisi_correlation_1981> suggested to use variations of
    initial conditions of the parabolic SQ equation to prove equations for
    correlation functions from which deduce decay. Rigorously, Parisi's
    approach corresponds to use Malliavin calculus to bound the covariance of
    smooth functionals of Gaussian random
    fields<nbsp><cite|nualartMalliavinCalculusRelated1995>. Another possible
    approach has been devised later by Funaki<nbsp><cite|funakiReversibleMeasuresMultidimensional1991>
    in the context of the study of the equilibrium dynamics of systems of
    unbounded spins. Funaki's method requires the coupling of SQ equations
    via a specific correlation structure of the noise terms. The basic idea
    is illustrated in the case of the elliptic SQ
    equation<nbsp><hlink|(21)|#eq:ellipsq>. Denote by
    <math|\<varphi\>=\<Phi\><around*|(|\<xi\>|)>> the solution map of the
    SPDE as a function of the noise. Next, consider the geometrical situation
    depicted in the following diagram.

    <html-div-class|sf-slide-figure|<image|../../resources/funaki-coupling-diagram.svg|42em|||><html-div-class|sf-slide-caption|Funaki
    coupling: the regions <math|A<rsub|1>> and <math|A<rsub|2>> lie inside
    <math|B<rsub|1>> and <math|B<rsub|2>>, separated by a distance
    <math|d>.>>

    Consider three white noises <math|\<xi\>,\<xi\><rsub|1>,\<xi\><rsub|2>>
    such that <math|\<xi\>=\<xi\><rsub|i>> in the region <math|B<rsub|i>>,
    <math|i=1,2> and such that <math|\<xi\><rsub|1>> and
    <math|\<xi\><rsub|2>> are independent and let
    <math|\<varphi\><rsub|i>=\<Phi\><around*|(|\<xi\><rsub|i>|)>> the
    corresponding solutions to the SPDE. Now the difference fields
    <math|\<psi\><rsub|i>=\<varphi\>-\<varphi\><rsub|i>> satisfy in the
    region <math|B<rsub|i>>, an equation without additive forcing. This means
    that the only perturbation which causes <math|\<varphi\>> to be different
    from <math|\<varphi\><rsub|i>> in the region <math|A<rsub|i>> should
    propagate from the boundary of <math|B<rsub|i>>, through a distance of
    order <math|d\<gg\>1>. Under appropriate conditions on the elliptic
    equation this fact would also imply that in <math|A<rsub|i>> the size of
    <math|\<psi\><rsub|i>> is of order <math|\<approx\>exp<around*|(|-\<mu\>
    d|)>> for some <math|\<mu\>\<gtr\>0>. Moreover <math|\<varphi\><rsub|1>>
    and <math|\<varphi\><rsub|2>> are independent random field, since
    <math|\<xi\><rsub|1>> and <math|\<xi\><rsub|2>> are. Via this coupling
    one proves that the solution of the SQ equation behave essentially as
    independent random fields in well separated regions, with errors decaying
    exponentially with the distance. Combining the pathwise estimates on
    <math|\<psi\><rsub|i>> and the independence of the two copies it is
    possible to conclude that for smooth observables <math|O<rsub|i>>,
    <math|i=1,2> supported on <math|A<rsub|i>> it holds
    <math|Cov<around*|(|O<rsub|1><around*|(|\<varphi\><rsub|1>|)>,O<rsub|2><around*|(|\<varphi\><rsub|2>|)>|)>=0>
    and therefore

    <\equation*>
      <around*|\||Cov<around*|(|O<rsub|1><around*|(|\<varphi\>|)>,O<rsub|2><around*|(|\<varphi\>|)>|)>|\|>=<around*|\||Cov<around*|(|O<rsub|1><around*|(|\<varphi\>|)>,O<rsub|2><around*|(|\<varphi\>|)>|)>-Cov<around*|(|O<rsub|1><around*|(|\<varphi\><rsub|1>|)>,O<rsub|2><around*|(|\<varphi\><rsub|2>|)>|)>|\|>\<lesssim\>exp<around*|(|-\<mu\>
      d|)>.
    </equation*>

    The paper<nbsp><cite|GubinelliHofmanovaRana2024> compares the Parisi's
    and Funaki's strategies in the case of the elliptic stochastic
    quantisation of the <math|exp<around*|(|\<varphi\>|)><rsub|2>> model. The
    application of these ideas to other models, e.g.
    <math|\<Phi\><rsup|4><rsub|d>> theories is complicated by the
    renormalisation which renders the interaction potential severely
    non-convex. From the point of view of the above coupling this makes it
    difficult to prove the stability of the solutions to the SPDE against
    \Pfar-away\Q perturbations. Addressing this issue requires understanding
    better the multi-scale structure of the fluctuation and recover some
    convexity on the large scales, see e.g. the multi-scale Bakry\UEmery
    criterion of<nbsp><cite|bauerschmidtLogSobolevInequality2021> or the
    probabilistic estimates of<nbsp><cite|tsatsoulisSpectralGapStochastic2018>.

    <item*|Asymptotics>The semiclassical limit of EQFTs corresponds to small
    noise limit of the associated SQ and large deviations theory comes
    naturally into play. The large deviation principle for the
    <math|\<Phi\><rsup|4><rsub|2>>-measure in infinite volume has been
    studied by Barashkov\UGubinelli<nbsp><cite|BarashkovGubinelli2021>, and
    the large deviation principle for the
    <math|\<Phi\><rsup|4><rsub|3>>-measure on a periodic domain has been
    obtained by Barashkov<nbsp><cite|barashkovVariationalApproachGibbs2021>,
    based on the variational method of<nbsp><cite|BarashkovGubinelli2020> and
    by Klose\UMayorcas<nbsp><cite|KloseMayorcas2024> via parabolic SQ,
    respectively. Gess\USeong\UTsatsoulis<nbsp><cite|gessLowTemperatureExpansion2024>
    studied the low temperature limit of <math|\<Phi\><rsup|4><rsub|2>> in a
    periodic domain via the variational method.

    <item*|Perturbation theory>Shen\UZhu\UZhu<nbsp><cite|shenSPDEApproachPerturbation2021>
    analysed the perturbation theory in the coupling constant of the
    parabolic SQ of <math|\<Phi\><rsup|4><rsub|2>> and verified that this
    recover the standard results for the perturbative expansions of the EQFT.
    \ 

    <item*|Law of the maximum> In the context of the FBSDE approach the SQ
    coupling has been used also to control the law of the maximum of the
    Euclidean field, e.g. for the Sine\UGordon
    model<nbsp><cite|bauerschmidtMaximumCouplingSineGordon2022> and in 2023
    for the <math|\<Phi\><rsup|4><rsub|2>>
    model<nbsp><cite|barashkovMultiscaleCouplingMaximum2023>.

    <item*|Phase transitions>Chandra\UGuntharaman\UWeber<nbsp><cite|chandraPhaseTransitionsPhi2022>
    used the variational problem<nbsp><hlink|(25)|#eq:var-func> to establish
    key estimates for <math|\<Phi\><rsup|4><rsub|3>> in large regions which
    allowed them to prove the existence of phase transitions at low
    temperature. The variational problem is also the starting point of
    various analysis of measures of Gibbs' type on spaces of distributions,
    including precise results on phase transitions and non-integrability when
    the interaction presents focussing terms (i.e. unbounded from below) see
    e.g. Oh\USosose\UTolomeo<nbsp><cite|ohOptimalIntegrabilityThreshold2022>,
    Oh\USeong\UTolomeo<nbsp><cite|ohRemarkGibbsMeasures2024> and
    Tolomeo\UWeber<nbsp><cite|tolomeoPhaseTransitionInvariant2023>.

    <item*|Composite operators>Composite local fields are an important
    aspects of EQFTs, however they probabilistic interpretation presents some
    difficulties. Local Wick powers of the GFF of sufficiently high order
    cannot be understood as random spatial distributions for
    <math|d\<geqslant\>3>. They can be interpreted naturally in the context
    of white noise calculus<nbsp><cite|hidaWhiteNoiseInfinite2013> as
    distributions over the Gaussian space of the GFF. The same strategy does
    not work for interacting fields as the reference measure is non Gaussian
    and possibly singular with respect to the GFF. For example, this is the
    case of the renormalised Wick cube of the <math|\<Phi\><rsup|4><rsub|3>>
    field which in particular appears in the formal integration by parts
    formula for <math|\<Phi\><rsup|4><rsub|3>> (see below), raising the
    question of the proper mathematical meaning of such a formula without
    cutoffs, see e.g.<nbsp><cite|albeverioRemarkIntegrationParts2006>. Using
    the SQ coupling with the dynamical GFF,
    Gubinelli\UHofmanová<nbsp><cite|GubinelliHofmanova2021> proved that the
    Wick cube of \ <math|\<Phi\><rsup|4><rsub|3>> can be interpreted as a
    distribution over the probability space of the
    <math|\<Phi\><rsup|4><rsub|3>> field (i.e. as a linear functional over a
    space of sufficiently nice test functions).
  </description>

  <subsection|Integration by parts formulas>

  An integration by parts (IbP) formula is a linear (infinite-dimensional)
  PDE satisfied by an EQFT. For the finite dimensional Gibbs
  measure<nbsp><hlink|(2)|#eq:gibbs-rn> it is a standard linear PDE in weak
  form and reads

  <html-attr|id|eq:ibp-rn|<html-tag|a|>>

  <\equation>
    <big|int><rsub|\<bbb-R\><rsup|N>><around*|[|\<nabla\><rsub|\<varphi\>>F<around*|(|\<varphi\>|)>-\<nabla\><rsub|\<varphi\>>S<around*|(|\<varphi\>|)>F<around*|(|\<varphi\>|)>|]>\<nu\><around*|(|\<mathd\>\<varphi\>|)>=0,<space|2em>\<forall\>F\<in\>C<rsup|1><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>,
  </equation>

  where <math|C<rsup|n><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>> denotes the
  space of functions with bounded continuous derivatives up to order
  <math|n\<geqslant\>0> on <math|\<bbb-R\><rsup|N>>. Taking
  <math|F=\<nabla\><rsub|\<varphi\>>G> for
  <math|G\<in\>C<rsup|1><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>> one obtains
  an elliptic equation for <math|\<nu\>> (Fokker\UPlanck equation) in the
  form

  <html-attr|id|eq:fokker-planck-rn|<html-tag|a|>>

  <\equation*>
    <big|int><rsub|\<bbb-R\><rsup|N>><around*|[|-\<Delta\><rsub|\<varphi\>>G<around*|(|\<varphi\>|)>+\<nabla\><rsub|\<varphi\>>S<around*|(|\<varphi\>|)>\<cdot\>\<nabla\><rsub|\<varphi\>>G<around*|(|\<varphi\>|)>|]>\<nu\><around*|(|\<mathd\>\<varphi\>|)>=0,<space|2em>\<forall\>G\<in\>C<rsup|2><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>.
  </equation*>

  The elliptic operator in this equation is the generator of the Langevin
  equation<nbsp><hlink|(1)|#eq:sde-rn> with <math|A=Id>. The theory of
  elliptic PDEs for measures is well developed in finite
  dimensions<nbsp><cite|bogachevEllipticParabolicEquations2009> but
  essentially unexplored for EQFTs. An early discussion of the relation
  between the IbP formula, SQ and Dirichlet-form theory in the context of
  EQFTs can be found in a series of papers of
  Kirillov<nbsp><cite|kirillovInfinitedimensionalAnalysisQuantum1994|kirillovReconstructionMeasuresTheir1995|kirillovTwoMathematicalProblems1991|kirillovTwoMathematicalProblems1991a|kirillovTwoMathematicalProblems1992|kirillovTwoMathematicalProblems1992a>
  and in the work of Albeverio\URöckner<nbsp><cite|albeverioStochasticDifferentialEquations1991>.

  A key issue is due to the fact that the formal IbP formula one could write
  is not well posed, due to the need for renormalisation. The SQ coupling has
  been used to \ address this difficulty in the case of the
  <math|\<Phi\><rsup|4><rsub|3>><nbsp><cite|GubinelliHofmanova2021> and the
  <math|exp<around*|(|\<varphi\>|)><rsub|2>>
  measures<nbsp><cite|DeVecchiGubinelliTurra2022>. The SQ coupling allowed
  also the complete analysis of the IbP formula for an EQFT
  in<nbsp><cite|DeVecchiGubinelliTurra2022> where the authors established the
  well-posedness for the renormalised elliptic
  equation<nbsp><hlink|(31)|#eq:ibp-rn> of the
  <math|exp<around*|(|\<varphi\>|)><rsub|2>> EQFT in a space of probability
  measures with a sufficiently regular coupling to the GFF. Similar results
  for other measures are not yet known, however
  Zhu\UZhu\URöckner<nbsp><cite|zhu_dirichlet_2017|rocknerRestrictedMarkovUniqueness2017|rocknerErgodicityStochasticQuantization2017>
  have analysed the Dirichlet form approach to the parabolic dynamics of
  <math|\<Phi\><rsup|4><rsub|2,3>> also in relation with the pathwise
  approaches described above.

  <subsection|Model panorama (May 2024 snapshot)>

  Part I closes with a panorama of the status reported in May 2024.
  Statements in this subsection should be read as part of that dated
  snapshot, not as claims about the September 2026 literature update on the
  companion page.

  <\description>
    <item*|Two dimensional models>Apart from
    <math|P<around*|(|\<varphi\>|)><rsub|2>> models which can be studied very
    similarly to <math|\<varphi\><rsup|4><rsub|2>>, in two dimensions other
    interesting models correspond to non-polynomial interactions. Essentially
    one can form interaction potentials in two ways: the sine\UGordon model
    with <math|V<around*|(|\<varphi\>|)>=cos<around*|(|\<beta\>\<varphi\>|)>>
    (or other trigonometric polynomials), the exponential, or Liouville, or
    H\<#00F8\>egh\UKrohn model, with <math|V<around*|(|\<varphi\>|)>=exp<around*|(|\<beta\>\<varphi\>|)>>
    or the sinh-Gordon model with <math|V<around*|(|\<varphi\>|)>=sinh<around*|(|\<beta\>\<varphi\>|)>>.

    \ Among all the various two-dimensional EQFT, the exponential and sinh
    models are the only ones in which renormalisation preserves the convexity
    of the potential, making strong results possible for them, particularly
    in the infinite volume limit where SQ results for other models are still
    scarce. The papers<nbsp><cite|HoshinoKawabiKusuoka2019|hoshinoStochasticQuantizationAssociated2023>
    study the parabolic stochastic quantisation of the exponential model in
    the full range of parameter <math|\<beta\>> in which the model is
    believed to make sense. <cite|BarashkovGubinelli2021><nbsp>studies the
    infinite-volume limit in the FBSDE approach
    and<nbsp><cite|albeverio2019elliptic> in the elliptic SQ approach.
    Moreover<nbsp><cite|GubinelliHofmanovaRana2024> use the elliptic SQ as
    test-bed for different approaches to the control of the correlations
    while<nbsp><cite|DeVecchiGubinelliTurra2022> characterised the
    exponential EQFT via an integration by parts formula.
    <cite|barashkovEllipticStochasticQuantization2021> studied the elliptic
    stochastic quantisation of the sinh-Gordon model in the so-called
    <math|L<rsup|2>> regime (<math|\<beta\><rsup|2>\<less\>4\<pi\>>), they
    proved uniqueness of solutions in infinite volume, verified the
    Osterwalder-Schrader axioms and established decay of correlations for
    large mass.

    Local solutions to the parabolic SQ of the sine\UGordon model have been
    constructed in<nbsp><cite|hairerDynamicalSineGordonModel2016> for a
    limited range of <math|\<beta\>> and in<nbsp><cite|chandraDynamicalSineGordonModel2018>
    in the full subcritical regime. By May 2024,
    <cite|chandraPrioriBounds2d2024> obtained a global-in-time solution
    theory for the parabolic SQ for a range of <math|\<beta\>> including the
    first threshold at <math|\<beta\><rsup|2>=4\<pi\>>. Alternatively, using
    the FBSDE approach<nbsp><cite|GubinelliMeyer2024> constructed the
    infinite-volume measure for all <math|\<beta\><rsup|2>\<less\>6\<pi\>>
    proving that the measure is singular with respect to the GFF for
    <math|\<beta\><rsup|2>\<in\><around*|[|4\<pi\>,6\<pi\>|)>>,
    while<nbsp><cite|bauerschmidtMaximumCouplingSineGordon2022> studied the
    law of the maximum using the coupling provided by the Polchinski process.
    The canonical SQ equation for sine\UGordon has been studied by
    Oh\URobert\USosoe\UWang<nbsp><cite|ohInvariantGibbsDynamics2021|ohTwodimensionalHyperbolicStochastic2021>.\ 

    <item*|Gauge theories>The original motivation of the Parisi\UWu paper was
    the construction of a quantisation scheme for gauge theories. The current
    status of the (constructive) stochastic quantisation of Yang\UMills
    models is reviewed in detail by Chevyrev
    in<nbsp><cite|chevyrevStochasticQuantizationYang2022>. In the following
    we summarise the setting and the known results. The main ingredient is a
    compact Lie group <math|G\<subset\>U<around*|(|N|)>> with Lie algebra
    <math|\<frak-g\>\<subset\>u<around*|(|N|)>> for some
    <math|N\<geqslant\>1> with <math|>G-invariant scalar product
    <math|<around*|\<langle\>|\<ast\>,\<ast\>|\<rangle\>>>. The Euclidean
    field <math|A=<around*|(|A<rsub|1>,\<ldots\>,A<rsub|d>|)>:\<bbb-R\><rsup|d>\<rightarrow\>\<frak-g\><rsup|d>>
    is given by a <math|\<frak-g\>>-valued <math|1>-form parametrising the
    connection <math|\<mathd\><rsub|A>=\<mathd\>+A> of a principal
    <math|G>-bundle <math|P\<rightarrow\>\<bbb-R\><rsup|d>>. For simplicity
    we consider the situation where the bundle is trivial
    <math|P\<approx\>\<bbb-R\><rsup|d>\<times\>G>. The
    <with|font-shape|italic|gauge group> <math|\<cal-G\>> is the space of
    sufficiently regular gauge transformations
    <math|g:\<bbb-R\><rsup|d>\<rightarrow\>G> acting on connections as

    <\equation*>
      A\<mapsto\>A<rsup|g>=ad<rsub|g> A+<around*|(|\<mathd\>g|)>g<rsup|-1>
    </equation*>

    where <math|ad<rsub|g>> denotes the adjoint action of <math|G> on
    <math|\<frak-g\>>. The Euclidean Yang\UMills (YM) measure on the space of
    connections is formally given by

    <html-attr|id|eq:ym-measure|<html-tag|a|>>

    <\equation>
      \<nu\><around*|(|\<mathd\>A|)>\<propto\>e<rsup|-S<around*|(|A|)>>\<mathd\>A
    </equation>

    where the action functional <math|S<around*|(|A|)>=<big|int><around*|\||F<around*|(|A|)>|\|><rsup|2>>
    is the <math|L<rsup|2>> norm of the curvature form
    <math|F<around*|(|A|)>> which in coordinates takes the form
    <math|F<rsub|i j><around*|(|A|)>=\<partial\><rsub|i>A<rsub|j>-\<partial\><rsub|j>A<rsub|i>+<around*|[|A<rsub|i>,A<rsub|j>|]>>.
    The Langevin dynamics associated to the YM measure is the stochastic
    gradient flow

    <html-attr|id|eq:langevin|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|t>A<around*|(|t,x|)>=-\<mathd\><rsub|A><rsup|\<ast\>>F<around*|(|A<around*|(|t,x|)>|)>+\<xi\><around*|(|t,x|)>
    </equation>

    where <math|\<mathd\><rsub|A><rsup|\<ast\>>> is the adjoint of the
    covariant derivative <math|\<mathd\><rsub|A>> and <math|\<xi\>> is a
    space-time white noise built over the <math|L<rsup|2>> space of
    <math|\<frak-g\>>-valued <math|1>-forms. A characteristic problem in the
    quantisation of gauge theories is the lack of a suitable reference
    Gaussian measure for <math|\<nu\>><nbsp><hlink|(32)|#eq:ym-measure>. This
    is due to the presence of an infinite group of symmetries of the action
    <math|S> given by <math|\<cal-G\>>, which creates a large subspace of
    degeneracies of <math|S<around*|(|A|)>>, since
    <math|S<around*|(|A|)>=S<around*|(|A<rsup|g>|)>> and therefore the action
    does not suppress fluctuations along the directions of the gauge
    transformations. A similar problem is present
    in<nbsp><hlink|(33)|#eq:langevin> and renders the linearisation of the
    equation not uniformly parabolic. It has long been realised that the
    stochastic dynamics allows a simple approach to eliminate this problem:
    consider the transformed field <math|B<around*|(|t|)>=A<around*|(|t|)><rsup|g<around*|(|t|)>>>
    where <math|g<around*|(|t|)>> is a time-dependent gauge transformation.
    The field <math|B> satisfies the modified equation:

    <html-attr|id|eq:trick|<html-tag|a|>>

    <\equation>
      \<partial\><rsub|t>B<around*|(|t|)>=Ad<rsub|g<around*|(|t|)>><around*|(|\<partial\><rsub|t>A<around*|(|t|)>|)>+\<mathd\><rsub|B><around*|[|<around*|(|\<partial\><rsub|t>g|)>g<rsup|-1>|]>.
    </equation>

    It is then possible to choose <math|g> in such a way that the dynamics of
    <math|B> becomes parabolic (see<nbsp><cite|chevyrevStochasticQuantizationYang2022>
    for details and references to the original literature). This is called
    the Zwanziger\UDeTurck transformation. At the moment the analysis of the
    parabolic SQ of YM along these lines has been developed both for
    Abelian<nbsp><cite|Shen2018> (where a simpler gauge-fixing scheme is
    available) and non-Abelian<nbsp><cite|ChandraChevyrevHairerShen2022> in a
    two-dimensional periodic domain and in<nbsp><cite|ChandraChevyrevHairerShen2024>
    for the three dimensional periodic setting. All these papers are
    concerned with the local in time existence theory for the non-linear
    parabolic singular SPDE including removal of the UV cutoff. While the
    local solution theory provided by the setting of regularity structure is
    sufficiently general to accommodate the Langevin dynamics of YM, the main
    focus of these papers is to prove that the gauge group acts covariantly
    on the stochastic evolution. Note that this is not the case when the UV
    regularisation (obtained by smoothing the noise) is in place and the
    covariant action is only obtained in the limit as the cutoff is removed.
    The main result of these papers is therefore the rigorous construction of
    a natural stochastic process in the space of connections modulo gauge
    transformations. Similar results hold in the presence of Higgs fields. In
    <math|d=2> the YM measure is integrable, i.e. there exist explicit
    expressions for the correlation functions of a large class of
    gauge-invariant observables. Using this integrability, the local
    convergence of the lattice parabolic dynamics to its continuous limit and
    Bourgain's method, Chevyrev\UShen<nbsp><cite|ChevyrevShen2023> managed to
    prove existence of a global stationary solution to the parabolic
    stochastic quantisation on a bounded domain. As a byproduct they also
    proved that a large class of formulations of the lattice YM measure
    converges to the same continuum limit, i.e. universality of the
    two-dimensional YM measure, via stochastic methods. In a separate line of
    investigation<nbsp><cite|shenLangevinDynamicsLattice2024|shenStochasticAnalysisApproach2023>
    obtain several estimates on the lattice Yang\UMills measures from an
    analysis of the (lattice) parabolic SQ and well-known results on the
    geometry of diffusion operators (e.g. the Bakry\UEmery criterion).

    By May 2024, Bringmann\UCao had studied the Yang\UMills parabolic SQ
    equation in two dimensions with paracontrolled
    methods<nbsp><cite|BringmannCao2023> and obtained global solutions for
    the Abelian Higgs model<nbsp><cite|bringmannGlobalWellposednessStochastic2024>
    suitable to establish SQ for this model. \ \ 

    <item*|Large<nbsp>N theories>SQ has been also used to study the limit as
    the number of components of the Euclidean fields goes to infinity, or
    large-<math|N> limit. This makes sense for vector-valued polynomial EQFTs
    with <math|O<around*|(|N|)>> invariance, or for gauge fields where
    <math|N> is the dimension of the gauge group.
    See<nbsp><cite|shenLargeLimitLinear2021|shenLargeLimitExpansion2023|shenNewDerivationFinite2024>
    and in particular the survey of these results by
    Shen<nbsp><cite|Shen2022LargeNSurvey>.

    <item*|<math|\<sigma\>>-models>Another class of Euclidean fields whose
    target space has non-trivial geometric structure are
    <math|\<sigma\>>-models, i.e. models with target given by a compact
    manifold <math|\<cal-M\>\<subseteq\>\<bbb-R\><rsup|N>>. The only result
    in this direction in the stochastic literature
    is<nbsp><cite|brunedGeometricStochasticHeat2022> where the authors study
    a class of parabolic singular SPDEs for a space-time field
    <math|u<around*|(|t,x|)>> taking values in <math|\<cal-M\>> where
    <math|t\<geqslant\>0> and <math|x\<in\>\<bbb-T\><rsup|1>>. They prove
    that the local-in-time dynamics is covariant under change of (global)
    coordinates on <math|\<cal-M\>> after the UV cutoff has been removed and
    provided that certain geometric conditions on the coefficients of the
    SPDEs are satisfied. Similarly to the YM case, this shows that imposing a
    covariance with respect to an infinite dimensional group of symmetries
    can be made compatible with the renormalisation process and results in
    constraints on the class of realisable models. Ideally one would also
    like to prove that these local solutions can be globalised and that there
    exists a unique invariant measure for the stationary dynamics. This
    measure would be the law of a Brownian loop with values in
    <math|\<cal-M\>> and would correspond to a <math|d=1> Euclidean
    <math|\<sigma\>>-model<nbsp>(see e.g.<nbsp><cite|anderssonFiniteDimensionalApproximations1999>).
    The identification of the invariant measure of the SQ equation remains an
    open problem.

    <item*|Polymer measures>Polymer measures were introduced by
    Symanzik<nbsp><cite|symanzik> to represent
    <math|\<Phi\><rsup|4><rsub|2,3>> EQFTs as a Poissonian gas of Brownian
    loops interacting via their intersection local times (see
    e.g.<nbsp><cite|janMarkovPathsLoops2011>). The construction of the
    polymer measure in <math|d=2,3> faces similar UV divergences as the
    corresponding EQFT. Their renormalisation was solved by Varadhan (in an
    appendix to Symanzik's '69 paper) in <math|d=2> and by Westwater and then
    by Bolthausen<nbsp><cite|bolthausenLargeDeviationsInteracting2002> using
    ideas from constructive EQFTs. Albeverio and coauthors studied the
    equilibrium dynamics of these measures via Dirichlet
    forms<nbsp><cite|albeverioStochasticQuantizationTwoDimensional1999|albeverioStochasticQuantizationThreedimensional2023>.
    However the direct analysis of the SQ equations for the polymer measures
    seems to be a challenging and very interesting problem.\ 
  </description>

  <section|Part II: Annotated review of recent work>

  <label|sq-annotated>

  The paper-by-paper review is now a separate page so that it can be read and
  updated independently of these foundations.

  <notes-link|Open the annotated review of forty-four recent
  works|stochastic-quantisation-literature.tm>

  <new-page>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|174>
    <bibitem*|1><bib-year-section|2026><label|bib-BailleulChevyrevGubinelli2026>I.<nbsp>Bailleul,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Gubinelli. <newblock>Stochastic
    observables and Wilson--Itô diffusions. <newblock>Manuscript, 24 April
    2026, 2026.<newblock> <newblock>

    <bibitem*|2><bib-year-section|2025><label|bib-DeVecchiFrestaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta<localize|, and >M.<nbsp>Gubinelli. <newblock>A
    stochastic analysis of subcritical Euclidean fermionic field theories.
    <newblock><with|font-shape|italic|The Annals of Probability>, 53,
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2210.15047|https://doi.org/10.48550/arXiv.2210.15047>

    <bibitem*|3><label|bib-DeVecchiFrestaGordinaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta, M.<nbsp>Gordina<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Non-commutative <math|L<rsup|p>> spaces and
    grassmann stochastic analysis. <newblock><with|font-shape|italic|Probability
    Theory and Related Fields>, 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.08497|https://doi.org/10.48550/arXiv.2305.08497>

    <bibitem*|4><bib-year-section|2024><label|bib-shenLangevinDynamicsLattice2024>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Langevin dynamics of
    lattice Yang-Mills-Higgs and applications. <newblock>jan 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.13299|https://doi.org/10.48550/arXiv.2401.13299>

    <bibitem*|5><label|bib-shenNewDerivationFinite2024>H.<nbsp>Shen,
    S.<nbsp>A.<nbsp>Smith<localize|, and >R.<nbsp>Zhu. <newblock>A new
    derivation of the finite <math|N> master loop equation for lattice
    Yang-Mills. <newblock>feb 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2202.00880|https://doi.org/10.48550/arXiv.2202.00880>

    <bibitem*|6><label|bib-ohRemarkGibbsMeasures2024>T.<nbsp>Oh,
    K.<nbsp>Seong<localize|, and >L.<nbsp>Tolomeo. <newblock>A remark on
    Gibbs measures with log-correlated Gaussian fields.
    <newblock><with|font-shape|italic|Forum of Mathematics, Sigma>, 12:0, jan
    2024.<newblock> <newblock><hlink|10.1017/fms.2024.28|https://doi.org/10.1017/fms.2024.28>

    <bibitem*|7><label|bib-KloseMayorcas2024>T.<nbsp>Klose<localize| and
    >A.<nbsp>Mayorcas. <newblock>Large deviations of the
    <math|\<Phi\><rsup|4><rsub|3>> measure via stochastic quantisation.
    <newblock>2024. <newblock>Revised 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.00975|https://doi.org/10.48550/arXiv.2402.00975>

    <bibitem*|8><label|bib-hairerBPHZTheoremRegularity2024>M.<nbsp>Hairer<localize|
    and >R.<nbsp>Steele. <newblock>The BPHZ Theorem for Regularity Structures
    via the Spectral Gap Inequality. <newblock><with|font-shape|italic|Archive
    for Rational Mechanics and Analysis>, 248(1):9, jan 2024.<newblock>
    <newblock><hlink|10.1007/s00205-023-01946-w|https://doi.org/10.1007/s00205-023-01946-w>

    <bibitem*|9><label|bib-GubinelliMeyer2024>M.<nbsp>Gubinelli<localize| and
    >S.-J.<nbsp>Meyer. <newblock>The FBSDE approach to sine\UGordon up to
    <math|6*\<pi\>>. <newblock>2024. <newblock>Revised 2026.<newblock>
    <newblock><hlink|10.48550/arXiv.2401.13648|https://doi.org/10.48550/arXiv.2401.13648>

    <bibitem*|10><label|bib-GubinelliKochOh2024>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Paracontrolled
    approach to the three-dimensional stochastic nonlinear wave equation with
    quadratic nonlinearity. <newblock><with|font-shape|italic|Journal of the
    European Mathematical Society>, 26(3):817\U874, 2024.<newblock>
    <newblock><hlink|10.4171/JEMS/1294|https://doi.org/10.4171/JEMS/1294>

    <bibitem*|11><label|bib-GubinelliHofmanovaRana2024>M.<nbsp>Gubinelli,
    M.<nbsp>Hofmanová<localize|, and >N.<nbsp>Rana. <newblock>Decay of
    correlations in stochastic quantization: the exponential Euclidean field
    in two dimensions. <newblock>2024. <newblock>Accepted version.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.12017|https://doi.org/10.48550/arXiv.2305.12017>

    <bibitem*|12><label|bib-gessLowTemperatureExpansion2024>B.<nbsp>Gess,
    K.<nbsp>Seong<localize|, and >P.<nbsp>Tsatsoulis. <newblock>Low
    temperature expansion for the Euclidean
    <math|\<Phi\><rsup|4><rsub|2>>-Measure. <newblock>apr 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2404.14539|https://doi.org/10.48550/arXiv.2404.14539>

    <bibitem*|13><label|bib-duchConstructionGrossNeveuModel2024>P.<nbsp>Duch.
    <newblock>Construction of Gross-Neveu model using Polchinski flow
    equation. <newblock>mar 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2403.18562|https://doi.org/10.48550/arXiv.2403.18562>

    <bibitem*|14><label|bib-chandraFlowApproachGeneralized2024>A.<nbsp>Chandra<localize|
    and >L.<nbsp>Ferdinand. <newblock>A flow approach to the generalized KPZ
    equation. <newblock>feb 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2402.03101|https://doi.org/10.48550/arXiv.2402.03101>

    <bibitem*|15><label|bib-chandraPrioriBounds2d2024>A.<nbsp>Chandra,
    G.<nbsp>d.<nbsp>L.<nbsp>Feltes<localize|, and >H.<nbsp>Weber. <newblock>A
    priori bounds for 2-d generalised Parabolic Anderson Model.
    <newblock><with|font-shape|italic|ArXiv:2402.05544 [math]>, feb
    2024.<newblock> <newblock><hlink|10.48550/arXiv.2402.05544|https://doi.org/10.48550/arXiv.2402.05544>

    <bibitem*|16><label|bib-ChandraChevyrevHairerShen2024>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Stochastic quantisation of Yang--Mills--Higgs in three
    dimensions. <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    237:541\U696, 2024.<newblock> <newblock><hlink|10.1007/s00222-024-01260-2|https://doi.org/10.1007/s00222-024-01260-2>

    <bibitem*|17><label|bib-bringmannGlobalWellposednessStochastic2024>B.<nbsp>Bringmann<localize|
    and >S.<nbsp>Cao. <newblock>Global well-posedness of the stochastic
    Abelian-Higgs equations in two dimensions. <newblock>mar 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2403.16878|https://doi.org/10.48550/arXiv.2403.16878>

    <bibitem*|18><bib-year-section|2023><label|bib-tolomeoPhaseTransitionInvariant2023>L.<nbsp>Tolomeo<localize|
    and >H.<nbsp>Weber. <newblock>Phase transition for invariant measures of
    the focusing Schr\\"odinger equation. <newblock>jun 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2306.07697|https://doi.org/10.48550/arXiv.2306.07697>

    <bibitem*|19><label|bib-shenLargeLimitExpansion2023>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Large <math|n> limit
    and <math|1/N> expansion of invariant observables in
    <math|o<around|(|N|)>> linear <math|\<sigma\>>-model via SPDE.
    <newblock>jun 2023.<newblock> <newblock><hlink|10.48550/arXiv.2306.05166|https://doi.org/10.48550/arXiv.2306.05166>

    <bibitem*|20><label|bib-shenStochasticAnalysisApproach2023>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>A stochastic analysis
    approach to lattice Yang--Mills at strong coupling.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 400(2):805\U851, jun 2023.<newblock>
    <newblock><hlink|10.1007/s00220-022-04609-1|https://doi.org/10.1007/s00220-022-04609-1>

    <bibitem*|21><label|bib-mikulincerLipschitzPropertiesTransportation2023>D.<nbsp>Mikulincer<localize|
    and >Y.<nbsp>Shenfeld. <newblock>On the Lipschitz Properties of
    Transportation Along Heat Flows. <newblock><localize|In >R.<nbsp>Eldan,
    B.<nbsp>Klartag, A.<nbsp>Litvak<localize|, and >E.<nbsp>Milman<localize|,
    editors>, <with|font-shape|italic|Geometric Aspects of Functional
    Analysis: Israel Seminar (GAFA) 2020-2022>, <localize|pages >269\U290.
    Springer International Publishing, Cham, 2023.<newblock>
    <newblock><hlink|10.1007/978-3-031-26300-2<rsub|<math|<with|font-family|rm|9>>>|https://doi.org/10.1007/978-3-031-26300-2<rsub|<math|<with|font-family|rm|9>>>>

    <bibitem*|22><label|bib-jagannathSimpleConstructionDynamical2023>A.<nbsp>Jagannath<localize|
    and >N.<nbsp>Perkowski. <newblock>A simple construction of the dynamical
    <math|\<Phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Transactions of the American
    Mathematical Society>, 376(03):1507\U1522, mar 2023.<newblock>
    <newblock><hlink|10.1090/tran/8724|https://doi.org/10.1090/tran/8724>

    <bibitem*|23><label|bib-hoshinoStochasticQuantizationAssociated2023>M.<nbsp>Hoshino,
    H.<nbsp>Kawabi<localize|, and >S.<nbsp>Kusuoka. <newblock>Stochastic
    quantization associated with the <math|exp
    <around|(|\<Phi\>|)><rsub|2>>-quantum field model driven by space-time
    white noise on the torus in the full L1 -regime.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    185(1-2):391\U447, feb 2023.<newblock>
    <newblock><hlink|10.1007/s00440-022-01126-z|https://doi.org/10.1007/s00440-022-01126-z>

    <bibitem*|24><label|bib-hairerGlobalExistencePerturbations2023a>M.<nbsp>Hairer<localize|
    and >T.<nbsp>Rosati. <newblock>Global existence for perturbations of the
    2D stochastic Navier--Stokes equations with space-time white noise.
    <newblock><with|font-shape|italic|Annals of PDE>, 10(1):3, dec
    2023.<newblock> <newblock><hlink|10.1007/s40818-023-00165-6|https://doi.org/10.1007/s40818-023-00165-6>

    <bibitem*|25><label|bib-grazieschiDynamicalIsingKacModel2023>P.<nbsp>Grazieschi,
    K.<nbsp>Matetski<localize|, and >H.<nbsp>Weber. <newblock>The dynamical
    Ising-Kac model in 3D converges to <math|\<Phi\><rsup|4><rsub|3>>.
    <newblock>jul 2023.<newblock> <newblock><hlink|10.48550/arXiv.2303.10242|https://doi.org/10.48550/arXiv.2303.10242>

    <bibitem*|26><label|bib-eldanAnalysisHighdimensionalDistributions2023>R.<nbsp>Eldan.
    <newblock>Analysis of high-dimensional distributions using pathwise
    methods. <newblock><localize|In ><with|font-shape|italic|Proceedings ICM
    2022>, <localize|pages >4246\U4270. Dec 2023.<newblock>
    <newblock><hlink|10.4171/icm2022/61|https://doi.org/10.4171/icm2022/61>

    <bibitem*|27><label|bib-DuchGubinelliRinaldi2023>P.<nbsp>Duch,
    M.<nbsp>Gubinelli<localize|, and >P.<nbsp>Rinaldi. <newblock>Parabolic
    stochastic quantisation of the fractional <math|\<Phi\><rsup|4><rsub|3>>
    model in the full subcritical regime. <newblock>2023. <newblock>ArXiv
    version 4, 2025.<newblock> <newblock><hlink|10.48550/arXiv.2303.18112|https://doi.org/10.48550/arXiv.2303.18112>

    <bibitem*|28><label|bib-duchStochasticQuantizationTwodimensional2023>P.<nbsp>Duch,
    W.<nbsp>Dybalski<localize|, and >A.<nbsp>Jahandideh. <newblock>Stochastic
    quantization of two-dimensional <math|P<around|(|\<Phi\>|)>> Quantum
    Field Theory. <newblock>nov 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2311.04137|https://doi.org/10.48550/arXiv.2311.04137>

    <bibitem*|29><label|bib-ChevyrevShen2023>I.<nbsp>Chevyrev<localize| and
    >H.<nbsp>Shen. <newblock>Invariant measure and universality of the
    two-dimensional Yang--Mills langevin dynamic. <newblock>2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2302.12160|https://doi.org/10.48550/arXiv.2302.12160>

    <bibitem*|30><label|bib-chandraPrioriBoundsPhi2023>A.<nbsp>Chandra,
    A.<nbsp>Moinat<localize|, and >H.<nbsp>Weber. <newblock>A Priori Bounds
    for the <math|\<Phi\><rsup|4>> equation in the Full Sub-critical Regime.
    <newblock><with|font-shape|italic|Archive for Rational Mechanics and
    Analysis>, 247(3):48, may 2023.<newblock>
    <newblock><hlink|10.1007/s00205-023-01876-7|https://doi.org/10.1007/s00205-023-01876-7>

    <bibitem*|31><label|bib-ChandraHairerPeev2023>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>A dynamical
    Yukawa<rsub|<math|2>> model. <newblock>2023. <newblock>Revised
    2024.<newblock> <newblock><hlink|10.48550/arXiv.2305.07388|https://doi.org/10.48550/arXiv.2305.07388>

    <bibitem*|32><label|bib-BringmannCao2023>B.<nbsp>Bringmann<localize| and
    >S.<nbsp>Cao. <newblock>A paracontrolled approach to the two-dimensional
    stochastic Yang--Mills equation. <newblock>2023. <newblock>Revised 2025;
    to appear in Memoirs of the AMS.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.07197|https://doi.org/10.48550/arXiv.2305.07197>

    <bibitem*|33><label|bib-bauerschmidtStochasticDynamicsPolchinski2023>R.<nbsp>Bauerschmidt,
    T.<nbsp>Bodineau<localize|, and >B.<nbsp>Dagallier. <newblock>Stochastic
    dynamics and the Polchinski equation: an introduction.
    <newblock><with|font-shape|italic|ArXiv:2307.07619>, 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2307.07619|https://doi.org/10.48550/arXiv.2307.07619>

    <bibitem*|34><label|bib-barashkovMultiscaleCouplingMaximum2023>N.<nbsp>Barashkov,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >M.<nbsp>Hofstetter.
    <newblock>Multiscale coupling and the maximum of
    <math|P<around|(|\<varphi\>|)><rsub|2>> models on the torus.
    <newblock>jul 2023.<newblock> <newblock><hlink|10.48550/arXiv.2207.13673|https://doi.org/10.48550/arXiv.2207.13673>

    <bibitem*|35><label|bib-bailleulPhiMeasuresCompact2023>I.<nbsp>Bailleul,
    N.<nbsp>V.<nbsp>Dang, L.<nbsp>Ferdinand<localize|, and
    >T.<nbsp>D.<nbsp>Tô. <newblock><math|\<Phi\><rsup|4><rsub|3>> measures on
    compact Riemannian <math|3>-manifolds. <newblock>jun 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2304.10185|https://doi.org/10.48550/arXiv.2304.10185>

    <bibitem*|36><label|bib-bailleulUniquenessPhiMeasures2023>I.<nbsp>Bailleul.
    <newblock>Uniqueness of the <math|\<Phi\><rsup|4><rsub|3>> measures on
    closed Riemannian <math|3>-manifolds.
    <newblock><with|font-shape|italic|ArXiv:2306.07616>, 2023.<newblock>
    <newblock>

    <bibitem*|37><label|bib-albeverioStochasticQuantizationThreedimensional2023>S.<nbsp>Albeverio,
    S.<nbsp>Kusuoka, S.<nbsp>Liang<localize|, and >M.<nbsp>Nakashima.
    <newblock>Stochastic quantization of the three-dimensional polymer
    measure via the Dirichlet form method. <newblock>nov 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2311.05797|https://doi.org/10.48550/arXiv.2311.05797>

    <bibitem*|38><bib-year-section|2022><label|bib-Shen2022LargeNSurvey>H.<nbsp>Shen.
    <newblock>A stochastic PDE approach to large <math|N> problems in quantum
    field theory: a survey. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2208.02381|https://doi.org/10.48550/arXiv.2208.02381>

    <bibitem*|39><label|bib-ohOptimalIntegrabilityThreshold2022>T.<nbsp>Oh,
    P.<nbsp>Sosoe<localize|, and >L.<nbsp>Tolomeo. <newblock>Optimal
    integrability threshold for Gibbs measures associated with focusing NLS
    on the torus. <newblock><with|font-shape|italic|Inventiones
    mathematicae>, 227(3):1323\U1429, mar 2022.<newblock>
    <newblock><hlink|10.1007/s00222-021-01080-y|https://doi.org/10.1007/s00222-021-01080-y>

    <bibitem*|40><label|bib-hairerPhiMeasureHas2022>M.<nbsp>Hairer<localize|
    and >R.<nbsp>Steele. <newblock>The <math|\<phi\><rsup|4><rsub|3>> measure
    has sub-gaussian tails. <newblock><with|font-shape|italic|Journal of
    Statistical Physics>, 186(3):38, feb 2022.<newblock>
    <newblock><hlink|10.1007/s10955-021-02866-3|https://doi.org/10.1007/s10955-021-02866-3>

    <bibitem*|41><label|bib-erhardWeakUniversalityDynamical2022>D.<nbsp>Erhard<localize|
    and >W.<nbsp>Xu. <newblock>Weak universality of dynamical
    <math|\<Phi\><rsup|4><rsub|3>>: polynomial potential and general
    smoothing mechanism. <newblock><with|font-shape|italic|Electronic Journal
    of Probability>, 27(none):1\U43, jan 2022.<newblock>
    <newblock><hlink|10.1214/22-EJP833|https://doi.org/10.1214/22-EJP833>

    <bibitem*|42><label|bib-duchRenormalizationSingularElliptic2022>P.<nbsp>Duch.
    <newblock>Renormalization of singular elliptic stochastic PDEs using flow
    equation. <newblock><with|font-shape|italic|ArXiv:2201.05031 [math-ph]>,
    jan 2022.<newblock> <newblock><hlink|10.48550/arXiv.2201.05031|https://doi.org/10.48550/arXiv.2201.05031>

    <bibitem*|43><label|bib-duchFlowEquationApproach2022>P.<nbsp>Duch.
    <newblock>Flow equation approach to singular stochastic PDEs.
    <newblock>apr 2022.<newblock> <newblock><hlink|10.48550/arXiv.2109.11380|https://doi.org/10.48550/arXiv.2109.11380>

    <bibitem*|44><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|45><label|bib-chevyrevStochasticQuantizationYang2022>I.<nbsp>Chevyrev.
    <newblock>Stochastic quantization of Yang--Mills.
    <newblock><with|font-shape|italic|Journal of Mathematical Physics>,
    63(9):91101, sep 2022.<newblock> <newblock><hlink|10.1063/5.0089431|https://doi.org/10.1063/5.0089431>

    <bibitem*|46><label|bib-chandraPhaseTransitionsPhi2022>A.<nbsp>Chandra,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >H.<nbsp>Weber. <newblock>Phase
    Transitions for <math|\<phi\><rsup|4><rsub|3>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 392(2):691\U782, jun 2022.<newblock>
    <newblock><hlink|10.1007/s00220-022-04353-6|https://doi.org/10.1007/s00220-022-04353-6>

    <bibitem*|47><label|bib-ChandraChevyrevHairerShen2022>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Langevin dynamic for the two-dimensional Yang--Mills measure.
    <newblock><with|font-shape|italic|Publications Mathématiques de l'IHÉS>,
    136:1\U147, 2022.<newblock> <newblock><hlink|10.1007/s10240-022-00132-0|https://doi.org/10.1007/s10240-022-00132-0>

    <bibitem*|48><label|bib-brunedGeometricStochasticHeat2022>Y.<nbsp>Bruned,
    F.<nbsp>Gabriel, M.<nbsp>Hairer<localize|, and >L.<nbsp>Zambotti.
    <newblock>Geometric stochastic heat equations.
    <newblock><with|font-shape|italic|Journal of the American Mathematical
    Society>, 35(1):1\U80, jan 2022.<newblock>
    <newblock><hlink|10.1090/jams/977|https://doi.org/10.1090/jams/977>

    <bibitem*|49><label|bib-bringmannInvariantGibbsMeasures2022>B.<nbsp>Bringmann,
    Y.<nbsp>Deng, A.<nbsp>R.<nbsp>Nahmod<localize|, and >H.<nbsp>Yue.
    <newblock>Invariant Gibbs measures for the three dimensional cubic
    nonlinear wave equation. <newblock>jun 2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2205.03893|https://doi.org/10.48550/arXiv.2205.03893>

    <bibitem*|50><label|bib-bauerschmidtMaximumCouplingSineGordon2022>R.<nbsp>Bauerschmidt<localize|
    and >M.<nbsp>Hofstetter. <newblock>Maximum and coupling of the
    sine-Gordon field. <newblock><with|font-shape|italic|Annals of
    Probability>, <localize|page >49, 2022.<newblock> <newblock>

    <bibitem*|51><label|bib-bauerschmidtLogSobolevInequalityVarphi2022>R.<nbsp>Bauerschmidt<localize|
    and >B.<nbsp>Dagallier. <newblock>Log-Sobolev inequality for the
    <math|\<phi\><rsup|4><rsub|2>> and <math|\<phi\><rsup|4><rsub|3>>
    measures. <newblock><with|font-shape|italic|ArXiv:2202.02295 [math-ph]>,
    feb 2022. <newblock>ArXiv: 2202.02295.<newblock>
    <newblock><slink|http://arxiv.org/abs/2202.02295>

    <bibitem*|52><label|bib-albeverioConstructionNonGaussianRotationinvariant2022>S.<nbsp>Albeverio<localize|
    and >S.<nbsp>Kusuoka. <newblock>Construction of a non-Gaussian and
    rotation-invariant <math|\<Phi\><rsup|4>>-measure and associated flow on
    <math|\<bbb-R\><rsup|3>> through stochastic quantization. <newblock>jul
    2022.<newblock> <newblock><hlink|10.48550/arXiv.2102.08040|https://doi.org/10.48550/arXiv.2102.08040>

    <bibitem*|53><bib-year-section|2021><label|bib-shenLargeLimitLinear2021>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Large <math|N> limit
    of the <math|O<around|(|N|)>> linear sigma model in 3D.
    <newblock><with|font-shape|italic|ArXiv:2102.02628 [math-ph]>, feb 2021.
    <newblock>ArXiv: 2102.02628.<newblock>
    <newblock><slink|http://arxiv.org/abs/2102.02628>

    <bibitem*|54><label|bib-shenSPDEApproachPerturbation2021>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>An SPDE approach to
    perturbation theory of <math|\<phi\><rsup|4><rsub|2>>: asymptoticity and
    short distance behavior. <newblock><with|font-shape|italic|ArXiv:2108.11312
    [math-ph]>, aug 2021. <newblock>ArXiv: 2108.11312.<newblock>
    <newblock><slink|http://arxiv.org/abs/2108.11312>

    <bibitem*|55><label|bib-ohTwodimensionalHyperbolicStochastic2021>T.<nbsp>Oh,
    T.<nbsp>Robert, P.<nbsp>Sosoe<localize|, and >Y.<nbsp>Wang. <newblock>On
    the two-dimensional hyperbolic stochastic sine-Gordon equation.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, 9(1):1\U32, mar 2021.<newblock>
    <newblock><hlink|10.1007/s40072-020-00165-8|https://doi.org/10.1007/s40072-020-00165-8>

    <bibitem*|56><label|bib-ohInvariantGibbsDynamics2021>T.<nbsp>Oh,
    T.<nbsp>Robert, P.<nbsp>Sosoe<localize|, and >Y.<nbsp>Wang.
    <newblock>Invariant Gibbs dynamics for the dynamical sine-Gordon model.
    <newblock><with|font-shape|italic|Proceedings of the Royal Society of
    Edinburgh Section A: Mathematics>, 151(5):1450\U1466, oct 2021.<newblock>
    <newblock><hlink|10.1017/prm.2020.68|https://doi.org/10.1017/prm.2020.68>

    <bibitem*|57><label|bib-mikulincerBrownianTransportMap2021>D.<nbsp>Mikulincer<localize|
    and >Y.<nbsp>Shenfeld. <newblock>The Brownian transport map.
    <newblock><with|font-shape|italic|ArXiv:2111.11521 [math]>, nov
    2021.<newblock> <newblock><hlink|10.48550/arXiv.2111.11521|https://doi.org/10.48550/arXiv.2111.11521>

    <bibitem*|58><label|bib-linaresDiagramfreeApproachStochastic2021>P.<nbsp>Linares,
    F.<nbsp>Otto, M.<nbsp>Tempelmayr<localize|, and >P.<nbsp>Tsatsoulis.
    <newblock>A diagram-free approach to the stochastic estimates in
    regularity structures. <newblock><with|font-shape|italic|ArXiv:2112.10739
    [math]>, dec 2021.<newblock> <newblock><hlink|10.48550/arXiv.2112.10739|https://doi.org/10.48550/arXiv.2112.10739>

    <bibitem*|59><label|bib-GubinelliHofmanova2021>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>A PDE construction of the Euclidean
    <math|\<Phi\><rsup|4><rsub|3>> quantum field theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 384:1\U75, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-04022-0|https://doi.org/10.1007/s00220-021-04022-0>

    <bibitem*|60><label|bib-devecchiNoteSupersymmetryStochastic2021>F.<nbsp>C.<nbsp>De
    Vecchi<localize| and >M.<nbsp>Gubinelli. <newblock>A Note on
    Supersymmetry and Stochastic Differential Equations.
    <newblock><localize|In >S.<nbsp>Ugolini, M.<nbsp>Fuhrman,
    E.<nbsp>Mastrogiacomo, P.<nbsp>Morando<localize|, and
    >B.<nbsp>Rüdiger<localize|, editors>, <with|font-shape|italic|Geometry
    and Invariance in Stochastic Dynamics>, Springer Proceedings in
    Mathematics & Statistics, <localize|pages >71\U87. Cham, 2021. Springer
    International Publishing.<newblock> <newblock><hlink|10.1007/978-3-030-87432-2<rsub|5>|https://doi.org/10.1007/978-3-030-87432-2<rsub|5>>

    <bibitem*|61><label|bib-BCCH21>Y.<nbsp>Bruned, A.<nbsp>Chandra,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Hairer. <newblock>Renormalising
    SPDEs in regularity structures. <newblock><with|font-shape|italic|J. Eur.
    Math. Soc. (JEMS)>, 23(3):869\U947, 2021.<newblock>
    <newblock><hlink|10.4171/jems/1025|https://doi.org/10.4171/jems/1025>

    <bibitem*|62><label|bib-bauerschmidtLogSobolevInequality2021>R.<nbsp>Bauerschmidt<localize|
    and >T.<nbsp>Bodineau. <newblock>Log-Sobolev Inequality for the Continuum
    Sine-Gordon Model. <newblock><with|font-shape|italic|Communications on
    Pure and Applied Mathematics>, 74(10):2064\U2113, oct 2021.<newblock>
    <newblock><hlink|10.1002/cpa.21926|https://doi.org/10.1002/cpa.21926>

    <bibitem*|63><label|bib-barashkov2021phi43>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>The <math|\<phi\><rsup|4><rsub|3>>
    measure via Girsanov's theorem. <newblock><with|font-shape|italic|Electronic
    Journal of Probability>, 26:1\U29, 2021.<newblock>
    <newblock><hlink|10.1214/21-EJP635|https://doi.org/10.1214/21-EJP635>

    <bibitem*|64><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock>2021.<newblock>
    <newblock><hlink|10.48550/arXiv.2112.05562|https://doi.org/10.48550/arXiv.2112.05562>

    <bibitem*|65><label|bib-barashkovVariationalApproachGibbs2021>N.<nbsp>Barashkov.
    <newblock><with|font-shape|italic|A Variational Approach to Gibbs
    Measures on Function Spaces>. <newblock><localize|PhD thesis>,
    Universität Bonn, 2021.<newblock> <newblock>

    <bibitem*|66><label|bib-barashkovEllipticStochasticQuantization2021>N.<nbsp>Barashkov<localize|
    and >F.<nbsp>C.<nbsp>De Vecchi. <newblock>Elliptic stochastic
    quantization of Sinh-Gordon QFT. <newblock><with|font-shape|italic|ArXiv:2108.12664
    [math-ph]>, dec 2021. <newblock>ArXiv: 2108.12664.<newblock>
    <newblock><slink|http://arxiv.org/abs/2108.12664>

    <bibitem*|67><label|bib-albeverio2019elliptic>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>The elliptic stochastic quantization of some two dimensional
    Euclidean QFTs. <newblock><with|font-shape|italic|Annales de l'Institut
    Henri Poincaré, Probabilités et Statistiques>, 57(4):2372\U2414,
    2021.<newblock> <newblock><hlink|10.1214/20-AIHP1145|https://doi.org/10.1214/20-AIHP1145>

    <bibitem*|68><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|69><bib-year-section|2020><label|bib-MW20>A.<nbsp>Moinat<localize|
    and >H.<nbsp>Weber. <newblock>Space-time localisation for the dynamic
    <math|\<Phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Comm. Pure Appl. Math.>,
    73(12):2519\U2555, 2020.<newblock> <newblock><hlink|10.1002/cpa.21925|https://doi.org/10.1002/cpa.21925>

    <bibitem*|70><label|bib-GubinelliKochOhTolomeo2020>M.<nbsp>Gubinelli,
    H.<nbsp>Koch, T.<nbsp>Oh<localize|, and >L.<nbsp>Tolomeo.
    <newblock>Global dynamics for the two-dimensional stochastic nonlinear
    wave equations. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2005.10570|https://doi.org/10.48550/arXiv.2005.10570>

    <bibitem*|71><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|72><label|bib-AlbeverioDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>Elliptic stochastic quantization.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    48(4):1693\U1741, 2020.<newblock> <newblock><hlink|10.1214/19-AOP1404|https://doi.org/10.1214/19-AOP1404>

    <bibitem*|73><label|bib-AlbeverioBorasiDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    L.<nbsp>Borasi, F.<nbsp>C.<nbsp>De Vecchi<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Grassmannian stochastic analysis and the
    stochastic quantization of Euclidean fermions. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2004.09637|https://doi.org/10.48550/arXiv.2004.09637>

    <bibitem*|74><bib-year-section|2019><label|bib-martinParacontrolledDistributionsBravais2019>J.<nbsp>Martin<localize|
    and >N.<nbsp>Perkowski. <newblock>Paracontrolled distributions on Bravais
    lattices and weak universality of the 2d parabolic Anderson model.
    <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincaré,
    Probabilités et Statistiques>, 55(4), nov 2019.<newblock>
    <newblock><hlink|10.1214/18-AIHP942|https://doi.org/10.1214/18-AIHP942>

    <bibitem*|75><label|bib-HoshinoKawabiKusuoka2019>M.<nbsp>Hoshino,
    H.<nbsp>Kawabi<localize|, and >S.<nbsp>Kusuoka. <newblock>Stochastic
    quantization associated with the <math|exp
    <around|(|\<Phi\>|)><rsub|2>>-Quantum field model driven by space\Utime
    white noise on the torus. <newblock>2019.<newblock>
    <newblock><hlink|10.48550/arXiv.1907.07921|https://doi.org/10.48550/arXiv.1907.07921>

    <bibitem*|76><label|bib-furlan2019weak>M.<nbsp>Furlan<localize| and
    >M.<nbsp>Gubinelli. <newblock>Weak universality for a class of 3d
    stochastic reaction\Udiffusion models.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    173(3-4):1099\U1164, 2019.<newblock> <newblock>

    <bibitem*|77><label|bib-corwin_recent_2019>I.<nbsp>Corwin<localize| and
    >H.<nbsp>Shen. <newblock>Some recent progress in singular stochastic
    partial differential equations. <newblock><with|font-shape|italic|Bulletin
    of the American Mathematical Society>, 57(3):409\U454, sep
    2019.<newblock> <newblock><hlink|10.1090/bull/1670|https://doi.org/10.1090/bull/1670>

    <bibitem*|78><label|bib-brunedAlgebraicRenormalisationRegularity2019>Y.<nbsp>Bruned,
    M.<nbsp>Hairer<localize|, and >L.<nbsp>Zambotti. <newblock>Algebraic
    renormalisation of regularity structures.
    <newblock><with|font-shape|italic|Inventiones mathematicae>,
    215(3):1039\U1156, mar 2019.<newblock>
    <newblock><hlink|10.1007/s00222-018-0841-x|https://doi.org/10.1007/s00222-018-0841-x>

    <bibitem*|79><label|bib-bailleulHighOrderParacontrolled2019>I.<nbsp>Bailleul<localize|
    and >F.<nbsp>Bernicot. <newblock>High order paracontrolled calculus.
    <newblock><with|font-shape|italic|Forum of Mathematics, Sigma>, 7,
    2019.<newblock> <newblock><hlink|10.1017/fms.2019.44|https://doi.org/10.1017/fms.2019.44>

    <bibitem*|80><bib-year-section|2018><label|bib-zhuWeakUniversalityDynamical2018>R.<nbsp>Zhu<localize|
    and >X.<nbsp>Zhu. <newblock>Weak universality of the dynamical
    <math|\<Phi\><rsup|4><rsub|3>> model on the whole space.
    <newblock><with|font-shape|italic|ArXiv:1811.01367 [math]>, nov
    2018.<newblock> <newblock><hlink|10.48550/arXiv.1811.01367|https://doi.org/10.48550/arXiv.1811.01367>

    <bibitem*|81><label|bib-zhu_dirichlet_2017>R.<nbsp>Zhu<localize| and
    >X.<nbsp>Zhu. <newblock>Dirichlet form associated with the
    <math|\<phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Electronic Journal of Probability>,
    23(0), 2018. <newblock><hlink||Https://doi.org/10.1214/18-EJP207>10.1214/18-EJP207.<newblock>
    <newblock><hlink|10.1214/18-EJP207|https://doi.org/10.1214/18-EJP207>

    <bibitem*|82><label|bib-ZZ18>R.<nbsp>Zhu<localize| and >X.<nbsp>Zhu.
    <newblock>Lattice approximation to the dynamical
    <math|\<phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    46(1):397\U455, 2018. <newblock><hlink||Https://doi.org/10.1214/17-AOP1188>10.1214/17-AOP1188.<newblock>
    <newblock><hlink|10.1214/17-AOP1188|https://doi.org/10.1214/17-AOP1188>

    <bibitem*|83><label|bib-tsatsoulisSpectralGapStochastic2018>P.<nbsp>Tsatsoulis<localize|
    and >H.<nbsp>Weber. <newblock>Spectral gap for the stochastic
    quantization equation on the 2-dimensional torus.
    <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincaré,
    Probabilités et Statistiques>, 54(3):1204\U1249, aug 2018.<newblock>
    <newblock><hlink|10.1214/17-AIHP837|https://doi.org/10.1214/17-AIHP837>

    <bibitem*|84><label|bib-shenGlauberDynamics2D2018>H.<nbsp>Shen<localize|
    and >H.<nbsp>Weber. <newblock>Glauber dynamics of 2D Kac-Blume-Capel
    model and their stochastic PDE limits.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    275(6):1321\U1367, 2018.<newblock> <newblock><hlink|10.1016/j.jfa.2017.12.014|https://doi.org/10.1016/j.jfa.2017.12.014>

    <bibitem*|85><label|bib-Shen2018>H.<nbsp>Shen. <newblock>Stochastic
    quantization of an Abelian gauge theory. <newblock>2018.<newblock>
    <newblock><hlink|10.48550/arXiv.1801.04596|https://doi.org/10.48550/arXiv.1801.04596>

    <bibitem*|86><label|bib-hairer_large_scale_2018>M.<nbsp>Hairer<localize|
    and >W.<nbsp>Xu. <newblock>Large-scale behavior of three-dimensional
    continuous phase coexistence models. <newblock><with|font-shape|italic|Communications
    on Pure and Applied Mathematics>, 71(4):688\U746, 2018.
    <newblock><hlink||Https://doi.org/10.1002/cpa.21738>10.1002/cpa.21738.<newblock>
    <newblock><hlink|10.1002/cpa.21738|https://doi.org/10.1002/cpa.21738>

    <bibitem*|87><label|bib-HairerMattingly2018>M.<nbsp>Hairer<localize| and
    >J.<nbsp>C.<nbsp>Mattingly. <newblock>The strong Feller property for
    singular stochastic PDEs. <newblock><with|font-shape|italic|The Annals of
    Probability>, 46(3):1474\U1540, 2018.<newblock>
    <newblock><hlink|10.1214/17-AOP1210|https://doi.org/10.1214/17-AOP1210>

    <bibitem*|88><label|bib-hairer_discretisations_2018>M.<nbsp>Hairer<localize|
    and >K.<nbsp>Matetski. <newblock>Discretisations of rough stochastic
    PDEs. <newblock><with|font-shape|italic|The Annals of Probability>,
    46(3):1651\U1709, 2018. <newblock><hlink||Https://doi.org/10.1214/17-AOP1212>10.1214/17-AOP1212.<newblock>
    <newblock><hlink|10.1214/17-AOP1212|https://doi.org/10.1214/17-AOP1212>

    <bibitem*|89><label|bib-hairer_tightness_2018>M.<nbsp>Hairer<localize|
    and >M.<nbsp>Iberti. <newblock>Tightness of the Ising-Kac model on the
    two-dimensional torus. <newblock><with|font-shape|italic|Journal of
    Statistical Physics>, 171(4):632\U655, 2018.
    <newblock><hlink||Https://doi.org/10.1007/s10955-018-2033-x>10.1007/s10955-018-2033-x.<newblock>
    <newblock><hlink|10.1007/s10955-018-2033-x|https://doi.org/10.1007/s10955-018-2033-x>

    <bibitem*|90><label|bib-GubinelliKochOh2018>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Renormalization of the
    two-dimensional stochastic nonlinear wave equations.
    <newblock><with|font-shape|italic|Transactions of the American
    Mathematical Society>, 370:7335\U7359, 2018.<newblock>
    <newblock><hlink|10.1090/tran/7452|https://doi.org/10.1090/tran/7452>

    <bibitem*|91><label|bib-GubinelliHofmanova2018>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>Global solutions to elliptic and
    parabolic <math|\<Phi\><rsup|4>> models in Euclidean space.
    <newblock>2018.<newblock> <newblock><hlink|10.48550/arXiv.1804.11253|https://doi.org/10.48550/arXiv.1804.11253>

    <bibitem*|92><label|bib-gubinelliPanoramaSingularSPDEs2018>M.<nbsp>Gubinelli.
    <newblock>A panorama of singular SPDEs. <newblock><localize|In
    ><with|font-shape|italic|Proc. Int. Cong. of Math>,
    <localize|volume><nbsp>2, <localize|pages >2277\U2304. 2018.<newblock>
    <newblock>

    <bibitem*|93><label|bib-chandraDynamicalSineGordonModel2018>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen. <newblock>The dynamical
    sine-Gordon model in the full subcritical regime.
    <newblock><with|font-shape|italic|ArXiv:1808.02594 [math-ph]>, aug
    2018.<newblock> <newblock><hlink|10.48550/arXiv.1808.02594|https://doi.org/10.48550/arXiv.1808.02594>

    <bibitem*|94><bib-year-section|2017><label|bib-zhangBackwardStochasticDifferential2017>J.<nbsp>Zhang.
    <newblock><with|font-shape|italic|Backward Stochastic Differential
    Equations>, <localize|volume><nbsp>86<localize| of
    ><with|font-shape|italic|Probability Theory and Stochastic Modelling>.
    <newblock>Springer New York, New York, NY, 2017.<newblock>
    <newblock><hlink|10.1007/978-1-4939-7256-2|https://doi.org/10.1007/978-1-4939-7256-2>

    <bibitem*|95><label|bib-shenWeakUniversalityDynamical2017>H.<nbsp>Shen<localize|
    and >W.<nbsp>Xu. <newblock>Weak universality of dynamical
    <math|\<Phi\><rsup|4><rsub|3>> : non-Gaussian noise.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, oct 2017.<newblock>
    <newblock><hlink|10.1007/s40072-017-0107-4|https://doi.org/10.1007/s40072-017-0107-4>

    <bibitem*|96><label|bib-rocknerRestrictedMarkovUniqueness2017>M.<nbsp>Röckner,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Restricted Markov
    uniqueness for the stochastic quantization of
    <math|p<around|(|\<Phi\>|)><rsub|2>> and its applications.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    272(10):4263\U4303, 2017.<newblock> <newblock><hlink|10.1016/j.jfa.2017.01.023|https://doi.org/10.1016/j.jfa.2017.01.023>

    <bibitem*|97><label|bib-rocknerErgodicityStochasticQuantization2017>M.<nbsp>Röckner,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Ergodicity for the
    stochastic quantization problems on the 2D-torus.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 352(3):1061\U1090, 2017.<newblock>
    <newblock><hlink|10.1007/s00220-017-2865-2|https://doi.org/10.1007/s00220-017-2865-2>

    <bibitem*|98><label|bib-mourratConstructionPhiDiagrams2017>J.-C.<nbsp>Mourrat,
    H.<nbsp>Weber<localize|, and >W.<nbsp>Xu. <newblock>Construction of
    <math|\<Phi\><rsup|4><rsub|3>> diagrams for pedestrians.
    <newblock><localize|In ><with|font-shape|italic|From Particle Systems to
    Partial Differential Equations>, <localize|volume> 209<localize| of
    ><with|font-shape|italic|Springer Proc. Math. Stat.>, <localize|pages
    >1\U46. Springer, Cham, 2017.<newblock> <newblock>

    <bibitem*|99><label|bib-MourratWeber2017>J.-C.<nbsp>Mourrat<localize| and
    >H.<nbsp>Weber. <newblock>The dynamic <math|\<Phi\><rsup|4><rsub|3>>
    model comes down from infinity. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 356:673\U753, 2017.<newblock>
    <newblock><hlink|10.1007/s00220-017-2997-4|https://doi.org/10.1007/s00220-017-2997-4>

    <bibitem*|100><label|bib-mourrat_convergence_2017>J.-C.<nbsp>Mourrat<localize|
    and >H.<nbsp>Weber. <newblock>Convergence of the two-dimensional dynamic
    Ising-Kac model to <math|\<phi\><rsup|4><rsub|2>>.
    <newblock><with|font-shape|italic|Communications on Pure and Applied
    Mathematics>, 70(4):717\U812, 2017. <newblock><hlink||Https://doi.org/10.1002/cpa.21655>10.1002/cpa.21655.<newblock>
    <newblock><hlink|10.1002/cpa.21655|https://doi.org/10.1002/cpa.21655>

    <bibitem*|101><label|bib-MW17>J.-C.<nbsp>Mourrat<localize| and
    >H.<nbsp>Weber. <newblock>Global well-posedness of the dynamic
    <math|\<Phi\><rsup|4>> model in the plane.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    45(4):2398\U2476, 2017. <newblock><hlink||Https://doi.org/10.1214/16-AOP1116>10.1214/16-AOP1116.<newblock>
    <newblock><hlink|10.1214/16-AOP1116|https://doi.org/10.1214/16-AOP1116>

    <bibitem*|102><label|bib-fabbriStochasticOptimalControl2017>G.<nbsp>Fabbri,
    F.<nbsp>Gozzi<localize|, and >A.<nbsp>‘wikech.
    <newblock><with|font-shape|italic|Stochastic Optimal Control in Infinite
    Dimension>. <newblock>Springer International Publishing, 2017.<newblock>
    <newblock><hlink|10.1007/978-3-319-53067-3<rsub|<math|<with|font-family|rm|1>>>|https://doi.org/10.1007/978-3-319-53067-3<rsub|<math|<with|font-family|rm|1>>>>

    <bibitem*|103><label|bib-AlbeverioKusuoka2017>S.<nbsp>Albeverio<localize|
    and >S.<nbsp>Kusuoka. <newblock>The invariant measure and the flow
    associated to the <math|\<Phi\><rsup|4><rsub|3>>-Quantum field model.
    <newblock>2017.<newblock> <newblock><hlink|10.48550/arXiv.1711.07108|https://doi.org/10.48550/arXiv.1711.07108>

    <bibitem*|104><bib-year-section|2016><label|bib-Kupiainen_16>A.<nbsp>Kupiainen.
    <newblock>Renormalization Group and Stochastic PDEs.
    <newblock><with|font-shape|italic|Annales Henri Poincaré>,
    17(3):497\U535, 2016. <newblock><hlink||Https://doi.org/10.1007/s00023-015-0408-y>10.1007/s00023-015-0408-y.<newblock>
    <newblock><hlink|10.1007/s00023-015-0408-y|https://doi.org/10.1007/s00023-015-0408-y>

    <bibitem*|105><label|bib-hairerDynamicalSineGordonModel2016>M.<nbsp>Hairer<localize|
    and >H.<nbsp>Shen. <newblock>The dynamical sine-Gordon model.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 341(3):933\U989, 2016.<newblock>
    <newblock><hlink|10.1007/s00220-015-2525-3|https://doi.org/10.1007/s00220-015-2525-3>

    <bibitem*|106><label|bib-hairer_regularity_2016>M.<nbsp>Hairer.
    <newblock>Regularity structures and the dynamical
    <math|\<phi\><rsup|4><rsub|3>> model. <newblock><localize|In
    ><with|font-shape|italic|Current developments in mathematics 2014>,
    <localize|pages >1\U49. Int. Press, Somerville, MA, 2016.
    <newblock><hlink||Https://mathscinet.ams.org/mathscinet-getitem?mr=3468250>MR3468250.<newblock>
    <newblock>

    <bibitem*|107><label|bib-chandraAnalyticBPHZTheorem2016>A.<nbsp>Chandra<localize|
    and >M.<nbsp>Hairer. <newblock>An analytic BPHZ theorem for regularity
    structures. <newblock><with|font-shape|italic|ArXiv:1612.08138
    [math-ph]>, dec 2016.<newblock> <newblock><hlink|10.48550/arXiv.1612.08138|https://doi.org/10.48550/arXiv.1612.08138>

    <bibitem*|108><bib-year-section|2015><label|bib-jaffe_stochastic_2015>A.<nbsp>Jaffe.
    <newblock>Stochastic quantization, reflection positivity, and quantum
    fields. <newblock><with|font-shape|italic|Journal of Statistical
    Physics>, 161(1):1\U15, 2015. <newblock><hlink||Https://doi.org/10.1007/s10955-015-1320-z>10.1007/s10955-015-1320-z.<newblock>
    <newblock><hlink|10.1007/s10955-015-1320-z|https://doi.org/10.1007/s10955-015-1320-z>

    <bibitem*|109><label|bib-GubinelliImkellerPerkowski2015>M.<nbsp>Gubinelli,
    P.<nbsp>Imkeller<localize|, and >N.<nbsp>Perkowski.
    <newblock>Paracontrolled distributions and singular PDEs.
    <newblock><with|font-shape|italic|Forum of Mathematics, Pi>, 3:0,
    2015.<newblock> <newblock><hlink|10.1017/fmp.2015.2|https://doi.org/10.1017/fmp.2015.2>

    <bibitem*|110><bib-year-section|2014><label|bib-nelsonStochasticMechanicsRelativistic2014>E.<nbsp>Nelson.
    <newblock>Stochastic mechanics of relativistic fields.
    <newblock><with|font-shape|italic|Journal of Physics: Conference Series>,
    504:12013, apr 2014.<newblock> <newblock><hlink|10.1088/1742-6596/504/1/012013|https://doi.org/10.1088/1742-6596/504/1/012013>

    <bibitem*|111><label|bib-Hairer2014>M.<nbsp>Hairer. <newblock>A theory of
    regularity structures. <newblock><with|font-shape|italic|Inventiones
    Mathematicae>, 198:269\U504, 2014.<newblock>
    <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|112><label|bib-Friz2014>P.<nbsp>Friz<localize| and
    >M.<nbsp>Hairer. <newblock><with|font-shape|italic|A Course on Rough
    Paths>. <newblock>Springer, 2014.<newblock> <newblock>

    <bibitem*|113><bib-year-section|2013><label|bib-hidaWhiteNoiseInfinite2013>T.<nbsp>Hida,
    H.-H.<nbsp>Kuo, J.<nbsp>Potthoff<localize|, and >W.<nbsp>Streit.
    <newblock><with|font-shape|italic|White Noise: An Infinite Dimensional
    Calculus>. <newblock>Springer Science & Business Media, jun
    2013.<newblock> <newblock>

    <bibitem*|114><label|bib-CatellierChouk2013>R.<nbsp>Catellier<localize|
    and >K.<nbsp>Chouk. <newblock>Paracontrolled distributions and the
    3-dimensional stochastic quantization equation. <newblock>2013.<newblock>
    <newblock><hlink|10.48550/arXiv.1310.6869|https://doi.org/10.48550/arXiv.1310.6869>

    <bibitem*|115><bib-year-section|2012><label|bib-summers_perspective_2012>S.<nbsp>J.<nbsp>Summers.
    <newblock>A Perspective on Constructive Quantum Field Theory.
    <newblock><with|font-shape|italic|Fundamentals of physics, Encyclopedia
    of Life Support Systems (EOLSS)>, 2012.<newblock>
    <newblock><slink|http://arxiv.org/abs/1203.3991>

    <bibitem*|116><bib-year-section|2011><label|bib-janMarkovPathsLoops2011>Y.<nbsp>L.<nbsp>Jan.
    <newblock><with|font-shape|italic|Markov Paths, Loops and Fields: École
    d'Été de Probabilités de Saint-Flour XXXVIII (2008)>. <newblock>Springer,
    Heidelberg; New York, 2011th edition<localize| edition>, jul
    2011.<newblock> <newblock>

    <bibitem*|117><label|bib-Bahouri2011>H.<nbsp>Bahouri,
    J.-Y.<nbsp>Chemin<localize|, and >R.<nbsp>Danchin.
    <newblock><with|font-shape|italic|Fourier analysis and nonlinear partial
    differential equations>. <newblock>Springer, 2011.<newblock> <newblock>

    <bibitem*|118><bib-year-section|2009><label|bib-bogachevEllipticParabolicEquations2009>V.<nbsp>I.<nbsp>Bogachev,
    N.<nbsp>V.<nbsp>Krylov<localize|, and >M.<nbsp>Röckner.
    <newblock>Elliptic and parabolic equations for measures.
    <newblock><with|font-shape|italic|Russian Mathematical Surveys>,
    64(6):973\U1078, dec 2009.<newblock> <newblock><hlink|10.1070/RM2009v064n06ABEH004652|https://doi.org/10.1070/RM2009v064n06ABEH004652>

    <bibitem*|119><bib-year-section|2008><label|bib-da_prato_stochastic_2008>G.<nbsp>Da
    Prato<localize| and >J.<nbsp>Zabczyk.
    <newblock><with|font-shape|italic|Stochastic Equations in Infinite
    Dimensions>. <newblock>Cambridge University Press, 2008.
    <newblock><hlink||Https://mathscinet.ams.org/mathscinet-getitem?mr=3236753>MR3236753.<newblock>
    <newblock>

    <bibitem*|120><label|bib-albeverioRemarkNonequivalenceTimezero2008>S.<nbsp>Albeverio<localize|
    and >S.<nbsp>Liang. <newblock>A remark on the nonequivalence of the
    time-zero <math|\<phi\><rsup|4>>-measure with the free field measure.
    <newblock><with|font-shape|italic|Markov Processes and Related Fields>,
    14(1):159\U164, 2008.<newblock> <newblock>

    <bibitem*|121><bib-year-section|2006><label|bib-albeverioRemarkIntegrationParts2006>S.<nbsp>Albeverio,
    S.<nbsp>Liang<localize|, and >B.<nbsp>Zegarlinski. <newblock>Remark on
    the integration by parts formula for the
    <math|\<phi\><rsup|4><rsub|3>>-quantum field model.
    <newblock><with|font-shape|italic|Infinite Dimensional Analysis, Quantum
    Probability and Related Topics>, 9(1):149\U154, 2006.<newblock>
    <newblock><hlink|10.1142/S0219025706002275|https://doi.org/10.1142/S0219025706002275>

    <bibitem*|122><bib-year-section|2005><label|bib-guerraEuclideanFieldTheory2005>F.<nbsp>Guerra.
    <newblock>Euclidean Field Theory. <newblock><with|font-shape|italic|ArXiv:math-ph/0510087>,
    oct 2005.<newblock> <newblock><hlink|10.48550/arXiv.math-ph/0510087|https://doi.org/10.48550/arXiv.math-ph/0510087>

    <bibitem*|123><bib-year-section|2003><label|bib-DaPratoDebussche2003>G.<nbsp>Da
    Prato<localize| and >A.<nbsp>Debussche. <newblock>Strong solutions to the
    stochastic quantization equations. <newblock><with|font-shape|italic|The
    Annals of Probability>, 31(4):1900\U1916, 2003.<newblock>
    <newblock><hlink|10.1214/aop/1068646370|https://doi.org/10.1214/aop/1068646370>

    <bibitem*|124><label|bib-brydgesCriticalF42003>D.<nbsp>Brydges,
    P.<nbsp>Mitter<localize|, and >B.<nbsp>Scoppola. <newblock>Critical
    <math|<around|(|\<Phi\><rsup|4>|)><rsub|3,\<varepsilon\>>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 240(1):281\U327, sep 2003.<newblock>
    <newblock><hlink|10.1007/s00220-003-0895-4|https://doi.org/10.1007/s00220-003-0895-4>

    <bibitem*|125><bib-year-section|2002><label|bib-bolthausenLargeDeviationsInteracting2002>E.<nbsp>Bolthausen.
    <newblock>Large deviations and interacting random walks.
    <newblock><localize|In ><with|font-shape|italic|Lectures on Probability
    Theory and Statistics (Saint-Flour, 1999)>, <localize|volume>
    1781<localize| of ><with|font-shape|italic|Lecture Notes in Math.>,
    <localize|pages >1\U124. Springer, Berlin, 2002.<newblock> <newblock>

    <bibitem*|126><label|bib-albeverioMapsEllipticSPDEs2002>S.<nbsp>Albeverio<localize|
    and >M.<nbsp>W.<nbsp>Yoshida. <newblock><math|H>-<math|C<rsup|1>> maps
    and elliptic SPDEs with polynomial and exponential perturbations of
    Nelson's Euclidean free field. <newblock><with|font-shape|italic|Journal
    of Functional Analysis>, 196(2):265\U322, 2002.<newblock>
    <newblock><hlink|10.1016/S0022-1236(02)00008-3|https://doi.org/10.1016/S0022-1236(02)00008-3>

    <bibitem*|127><bib-year-section|2000><label|bib-wuUniquenessNelsonDiffusions2000>L.<nbsp>Wu.
    <newblock>Uniqueness of Nelson's Diffusions II: Infinite Dimensional
    Setting and Applications. <newblock><with|font-shape|italic|Potential
    Analysis>, 13(3):269\U301, nov 2000.<newblock>
    <newblock><hlink|10.1023/A:1008707703191|https://doi.org/10.1023/A:1008707703191>

    <bibitem*|128><bib-year-section|1999><label|bib-limingUniquenessNelsonsDiffusions1999>W.<nbsp>Liming.
    <newblock>Uniqueness of Nelsons diffusions.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    114(4):549\U585, jul 1999.<newblock> <newblock><hlink|10.1007/s004400050234|https://doi.org/10.1007/s004400050234>

    <bibitem*|129><label|bib-anderssonFiniteDimensionalApproximations1999>L.<nbsp>Andersson<localize|
    and >B.<nbsp>K.<nbsp>Driver. <newblock>Finite Dimensional Approximations
    to Wiener Measure and Path Integral Formulas on Manifolds.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    165(2):430\U498, jul 1999.<newblock> <newblock><hlink|10.1006/jfan.1999.3413|https://doi.org/10.1006/jfan.1999.3413>

    <bibitem*|130><label|bib-albeverioStochasticQuantizationTwoDimensional1999>S.<nbsp>Albeverio,
    Y.-Z.<nbsp>Hu, M.<nbsp>Röckner<localize|, and >X.<nbsp>Y.<nbsp>Zhou.
    <newblock>Stochastic Quantization of the Two-Dimensional Polymer Measure.
    <newblock><with|font-shape|italic|Applied Mathematics and Optimization>,
    40(3):341\U354, dec 1999.<newblock> <newblock><hlink|10.1007/s002459900129|https://doi.org/10.1007/s002459900129>

    <bibitem*|131><bib-year-section|1997><label|bib-Janson1997>S.<nbsp>Janson.
    <newblock><with|font-shape|italic|Gaussian Hilbert spaces>,
    <localize|volume> 129<localize| of ><with|font-shape|italic|Cambridge
    Tracts in Mathematics>. <newblock>Cambridge University Press, Cambridge,
    1997.<newblock> <newblock><hlink|10.1017/CBO9780511526169|https://doi.org/10.1017/CBO9780511526169>

    <bibitem*|132><bib-year-section|1996><label|bib-jona-lasinioStudyStochasticDifferential1996>G.<nbsp>Jona-Lasinio<localize|
    and >R.<nbsp>Sénéor. <newblock>Study of stochastic differential equations
    by constructive methods. I. <newblock><with|font-shape|italic|Journal of
    Statistical Physics>, 83(5):1109\U1148, jun 1996.<newblock>
    <newblock><hlink|10.1007/BF02179554|https://doi.org/10.1007/BF02179554>

    <bibitem*|133><label|bib-bourgainInvariantMeasuresDdefocusing1996>J.<nbsp>Bourgain.
    <newblock>Invariant measures for the 2d-defocusing nonlinear Schrödinger
    equation. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 176(2):421\U445, 1996.<newblock> <newblock>

    <bibitem*|134><label|bib-albeverioTrivialSolutionsNonlineartwospace1996>S.<nbsp>Albeverio,
    Z.<nbsp>Haba<localize|, and >F.<nbsp>Russo. <newblock>Trivial solutions
    for a non-lineartwo-space dimensional wave equation perturbed by
    space-time white noise. <newblock><with|font-shape|italic|Stochastics and
    Stochastic Reports>, 56(1-2):127\U160, 1996.<newblock>
    <newblock><hlink|10.1080/17442509608834039|https://doi.org/10.1080/17442509608834039>

    <bibitem*|135><bib-year-section|1995><label|bib-nualartMalliavinCalculusRelated1995>D.<nbsp>Nualart.
    <newblock><with|font-shape|italic|The Malliavin Calculus and Related
    Topics>. <newblock>Springer, New York, 1 edition<localize| edition>, may
    1995.<newblock> <newblock>

    <bibitem*|136><label|bib-mckeanStatisticalMechanicsNonlinear1995>H.<nbsp>McKean.
    <newblock>Statistical mechanics of nonlinear wave equations. IV. Cubic
    Schrödinger. <newblock><with|font-shape|italic|Comm. Math. Phys.>,
    168(3):479\U491, 1995.<newblock> <newblock>

    <bibitem*|137><label|bib-mckeanErratumStatisticalMechanics1995>H.<nbsp>McKean.
    <newblock>Erratum: Statistical mechanics of nonlinear wave equations. IV.
    Cubic Schrödinger. <newblock><with|font-shape|italic|Comm. Math. Phys.>,
    173(3):675, 1995.<newblock> <newblock>

    <bibitem*|138><label|bib-kirillovReconstructionMeasuresTheir1995>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>On the reconstruction of measures from their logarithmic
    derivatives. <newblock><with|font-shape|italic|Izvestiya: Mathematics>,
    59(1):121\U139, feb 1995.<newblock> <newblock><hlink|10.1070/IM1995v059n01ABEH000005|https://doi.org/10.1070/IM1995v059n01ABEH000005>

    <bibitem*|139><bib-year-section|1994><label|bib-kirillovInfinitedimensionalAnalysisQuantum1994>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>Infinite-dimensional analysis and quantum theory as
    semimartingale calculus. <newblock><with|font-shape|italic|Russian
    Mathematical Surveys>, 49(3):43\U95, jun 1994.<newblock>
    <newblock><hlink|10.1070/RM1994v049n03ABEH002257|https://doi.org/10.1070/RM1994v049n03ABEH002257>

    <bibitem*|140><bib-year-section|1993><label|bib-shcherbakovElementsStochasticAnalysis1993b>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. III. Correlation functions.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    97(3):1323\U1332, dec 1993. <newblock><hlink||Https://doi.org/10.1007/BF01015761>10.1007/BF01015761.<newblock>
    <newblock><hlink|10.1007/BF01015761|https://doi.org/10.1007/BF01015761>

    <bibitem*|141><label|bib-shcherbakovElementsStochasticAnalysis1993a>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. II. Stochastic partial differential equations for Grassmann
    processes. <newblock><with|font-shape|italic|Theoretical and Mathematical
    Physics>, 97(2):1229\U1235, nov 1993.
    <newblock><hlink||Https://doi.org/10.1007/BF01016868>10.1007/BF01016868.<newblock>
    <newblock><hlink|10.1007/BF01016868|https://doi.org/10.1007/BF01016868>

    <bibitem*|142><label|bib-shcherbakovElementsStochasticAnalysis1993>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. I. Grassmann stochastic integrals and random processes.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    96(1):792\U800, jul 1993. <newblock><hlink||Https://doi.org/10.1007/BF01074107>10.1007/BF01074107.<newblock>
    <newblock><hlink|10.1007/BF01074107|https://doi.org/10.1007/BF01074107>

    <bibitem*|143><label|bib-ignatyukConvergenceMethodStochastic1993>I.<nbsp>A.<nbsp>Ignatyuk,
    V.<nbsp>A.<nbsp>Malyshev<localize|, and >V.<nbsp>Sidoravi£ius.
    <newblock>Convergence of a Method of the Stochastic Quantization II.
    <newblock><with|font-shape|italic|Theory of Probability & Its
    Applications>, 37(4):599\U620, jan 1993.
    <newblock><hlink||Https://doi.org/10.1137/1137117>10.1137/1137117.<newblock>
    <newblock><hlink|10.1137/1137117|https://doi.org/10.1137/1137117>

    <bibitem*|144><label|bib-ignatyukConvergenceStochasticQuantization1993>I.<nbsp>A.<nbsp>Ignatyuk,
    V.<nbsp>A.<nbsp>Malyshev<localize|, and >V.<nbsp>Sidoravichius.
    <newblock>Convergence of the Stochastic Quantization Method I.
    <newblock><with|font-shape|italic|Theory of Probability & Its
    Applications>, 37(2):209\U221, jan 1993.<newblock>
    <newblock><hlink|10.1137/1137054|https://doi.org/10.1137/1137054>

    <bibitem*|145><label|bib-bertiniStochasticQuantizationStochastic1993>L.<nbsp>Bertini,
    G.<nbsp>Jona-Lasinio<localize|, and >C.<nbsp>Parrinello.
    <newblock>Stochastic Quantization, Stochastic Calculus and Path
    Integrals: Selected Topics. <newblock><with|font-shape|italic|Progress of
    Theoretical Physics Supplement>, 111:83\U113, jan 1993.<newblock>
    <newblock><hlink|10.1143/PTPS.111.83|https://doi.org/10.1143/PTPS.111.83>

    <bibitem*|146><bib-year-section|1992><label|bib-kirillovTwoMathematicalProblems1992a>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>Two mathematical problems of canonical quantization. III.
    Stochastic vacuum mechanics. <newblock><with|font-shape|italic|Theoretical
    and Mathematical Physics>, 91(3):591\U603, jun 1992.<newblock>
    <newblock><hlink|10.1007/BF01017334|https://doi.org/10.1007/BF01017334>

    <bibitem*|147><label|bib-kirillovTwoMathematicalProblems1992>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>On two mathematical problems of canonical quantization. IV.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    93(2):1251\U1261, nov 1992.<newblock>
    <newblock><hlink|10.1007/BF01083523|https://doi.org/10.1007/BF01083523>

    <bibitem*|148><bib-year-section|1991><label|bib-Rivasseau_book>V.<nbsp>Rivasseau.
    <newblock><with|font-shape|italic|From perturbative to constructive
    renormalization>. <newblock>Princeton Series in Physics, 1991.<newblock>
    <newblock>

    <bibitem*|149><label|bib-kirillovTwoMathematicalProblems1991a>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>Two mathematical problems of canonical quantization. II.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    87(2):447\U454, may 1991.<newblock> <newblock><hlink|10.1007/BF01016117|https://doi.org/10.1007/BF01016117>

    <bibitem*|150><label|bib-kirillovTwoMathematicalProblems1991>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>Two mathematical problems of canonical quantization. I.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    87(1):345\U353, apr 1991.<newblock> <newblock><hlink|10.1007/BF01016572|https://doi.org/10.1007/BF01016572>

    <bibitem*|151><label|bib-funakiReversibleMeasuresMultidimensional1991>T.<nbsp>Funaki.
    <newblock>The reversible measures of multi-dimensional Ginzburg-Landau
    type continuum model. <newblock><with|font-shape|italic|Osaka Journal of
    Mathematics>, 28(3):463\U494, jan 1991.<newblock> <newblock>

    <bibitem*|152><label|bib-albeverioStochasticDifferentialEquations1991>S.<nbsp>Albeverio<localize|
    and >M.<nbsp>Röckner. <newblock>Stochastic differential equations in
    infinite dimensions: solutions via Dirichlet forms.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    89(3):347\U386, 1991.<newblock> <newblock><hlink|10.1007/BF01198791|https://doi.org/10.1007/BF01198791>

    <bibitem*|153><bib-year-section|1990><label|bib-jona-lasinioLargeDeviationsTheory1990>G.<nbsp>Jona-Lasinio<localize|
    and >C.<nbsp>Parrinello. <newblock>Large deviations theory and stochastic
    gauge fixing. <newblock><localize|In ><with|font-shape|italic|Stochastic
    Processes, Physics and Geometry (Ascona and Locarno, 1988)>,
    <localize|pages >478\U484. World Sci. Publ., Teaneck, NJ, 1990.<newblock>
    <newblock>

    <bibitem*|154><label|bib-jona-lasinioLargeDeviationEstimates1990>G.<nbsp>Jona-Lasinio<localize|
    and >P.<nbsp>K.<nbsp>Mitter. <newblock>Large deviation estimates in the
    stochastic quantization of <math|\<phi\><rsup|4><rsub|2>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 130(1):111\U121, may 1990.<newblock>
    <newblock><hlink|10.1007/BF02099877|https://doi.org/10.1007/BF02099877>

    <bibitem*|155><bib-year-section|1988><label|bib-jona-lasinioStochasticQuantizationGauge1988>G.<nbsp>Jona-Lasinio<localize|
    and >C.<nbsp>Parrinello. <newblock>On the stochastic quantization of
    gauge theories. <newblock><with|font-shape|italic|Physics Letters B>,
    213(4):466\U470, nov 1988.<newblock> <newblock><hlink|10.1016/0370-2693(88)91293-2|https://doi.org/10.1016/0370-2693(88)91293-2>

    <bibitem*|156><label|bib-damgaardStochasticQuantization1988>P.<nbsp>H.<nbsp>Damgaard<localize|
    and >H.<nbsp>Hüffel. <newblock><with|font-shape|italic|Stochastic
    Quantization>. <newblock>World Scientific, 1988.<newblock> <newblock>

    <bibitem*|157><label|bib-borkarStochasticQuantizationField1988>V.<nbsp>S.<nbsp>Borkar,
    R.<nbsp>T.<nbsp>Chari<localize|, and >S.<nbsp>K.<nbsp>Mitter.
    <newblock>Stochastic quantization of field theory in finite and infinite
    volume. <newblock><with|font-shape|italic|Journal of Functional
    Analysis>, 81(1):184\U206, nov 1988.<newblock>
    <newblock><hlink|10.1016/0022-1236(88)90117-6|https://doi.org/10.1016/0022-1236(88)90117-6>

    <bibitem*|158><bib-year-section|1987><label|bib-jona-lasinioStochasticQuantizationNew1987>G.<nbsp>Jona-Lasinio.
    <newblock>Stochastic quantization: a new domain for stochastic analysis.
    <newblock><localize|In ><with|font-shape|italic|Proceedings of the 1st
    World Congress of the Bernoulli Society, Vol. 1 (Tashkent, 1986)>,
    <localize|pages >535\U546. VNU Sci. Press, Utrecht, 1987.<newblock>
    <newblock>

    <bibitem*|159><label|bib-iwataInfiniteDimensionalStochastic1987>K.<nbsp>Iwata.
    <newblock>An infinite dimensional stochastic differential equation with
    state space <math|c<around|(|\<bbb-R\>|)>>.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    74(1):141\U159, mar 1987.<newblock> <newblock><hlink|10.1007/BF01845644|https://doi.org/10.1007/BF01845644>

    <bibitem*|160><label|bib-GlimmJaffe1987>J.<nbsp>Glimm<localize| and
    >A.<nbsp>Jaffe. <newblock><with|font-shape|italic|Quantum Physics: A
    Functional Integral Point of View>. <newblock>Springer, 2<localize|
    edition>, 1987.<newblock> <newblock><hlink|10.1007/978-1-4612-4728-9|https://doi.org/10.1007/978-1-4612-4728-9>

    <bibitem*|161><label|bib-damgaardStochasticQuantization1987>P.<nbsp>H.<nbsp>Damgaard<localize|
    and >H.<nbsp>Hüffel. <newblock>Stochastic quantization.
    <newblock><with|font-shape|italic|Physics Reports>, 152(5-6):227\U398,
    aug 1987.<newblock> <newblock><hlink|10.1016/0370-1573(87)90144-X|https://doi.org/10.1016/0370-1573(87)90144-X>

    <bibitem*|162><bib-year-section|1985><label|bib-ryangCanonicalStochasticQuantization1985>S.<nbsp>Ryang,
    T.<nbsp>Saito<localize|, and >K.<nbsp>Shigemoto. <newblock>Canonical
    Stochastic Quantization. <newblock><with|font-shape|italic|Progress of
    Theoretical Physics>, 73(5):1295\U1298, may 1985.<newblock>
    <newblock><hlink|10.1143/PTP.73.1295|https://doi.org/10.1143/PTP.73.1295>

    <bibitem*|163><label|bib-nelsonQuantumFluctuations1985>E.<nbsp>Nelson.
    <newblock><with|font-shape|italic|Quantum Fluctuations>.
    <newblock>Princeton University Press, 1985.<newblock>
    <newblock><hlink|10.2307/j.ctv14163xm|https://doi.org/10.2307/j.ctv14163xm>

    <bibitem*|164><label|bib-jona-lasinioStochasticQuantizationField1985>G.<nbsp>Jona-Lasinio<localize|
    and >P.<nbsp>K.<nbsp>Mitter. <newblock>On the stochastic quantization of
    field theory. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics (1965-1997)>, 101(3):409\U436, 1985.<newblock>
    <newblock>

    <bibitem*|165><bib-year-section|1984><label|bib-polchinski_renormalization_1984>J.<nbsp>Polchinski.
    <newblock>Renormalization and effective lagrangians.
    <newblock><with|font-shape|italic|Nuclear Physics B>, 231(2):269\U295,
    jan 1984.<newblock> <newblock><hlink|10.1016/0550-3213(84)90287-6|https://doi.org/10.1016/0550-3213(84)90287-6>

    <bibitem*|166><label|bib-klein_supersymmetry_1984>A.<nbsp>Klein,
    L.<nbsp>J.<nbsp>Landau<localize|, and >J.<nbsp>F.<nbsp>Perez.
    <newblock>Supersymmetry and the Parisi-Sourlas dimensional reduction: A
    rigorous proof. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 94(4):459\U482, 1984.
    <newblock><hlink||Https://doi.org/10.1007/BF01403882>10.1007/BF01403882.<newblock>
    <newblock><hlink|10.1007/BF01403882|https://doi.org/10.1007/BF01403882>

    <bibitem*|167><bib-year-section|1981><label|bib-ParisiWu1981>G.<nbsp>Parisi<localize|
    and >Y.-S.<nbsp>Wu. <newblock>Perturbation theory without gauge fixing.
    <newblock><with|font-shape|italic|Scientia Sinica>, 24:483\U496,
    1981.<newblock> <newblock>

    <bibitem*|168><label|bib-parisi_correlation_1981>G.<nbsp>Parisi.
    <newblock>Correlation functions and computer simulations.
    <newblock><with|font-shape|italic|Nuclear Physics B>, 180(3):378\U384,
    1981. <newblock><hlink||Https://doi.org/10.1016/0550-3213(81)90056-0>10.1016/0550-3213(81)90056-0.<newblock>
    <newblock><hlink|10.1016/0550-3213(81)90056-0|https://doi.org/10.1016/0550-3213(81)90056-0>

    <bibitem*|169><bib-year-section|1979><label|bib-parisi_random_1979>G.<nbsp>Parisi<localize|
    and >N.<nbsp>Sourlas. <newblock>Random Magnetic Fields, Supersymmetry,
    and Negative Dimensions. <newblock><with|font-shape|italic|Physical
    Review Letters>, 43(11):744\U745, 1979.
    <newblock><hlink||Https://doi.org/10.1103/PhysRevLett.43.744>10.1103/PhysRevLett.43.744.<newblock>
    <newblock><hlink|10.1103/PhysRevLett.43.744|https://doi.org/10.1103/PhysRevLett.43.744>

    <bibitem*|170><bib-year-section|1975><label|bib-guerraEuclideanQuantumField1975>F.<nbsp>Guerra,
    L.<nbsp>Rosen<localize|, and >B.<nbsp>Simon. <newblock>The
    <math|P<around|(|\<varphi\>|)><rsub|2>> Euclidean Quantum Field Theory as
    Classical Statistical Mechanics. <newblock><with|font-shape|italic|Annals
    of Mathematics>, 101(1):111\U189, 1975.<newblock>
    <newblock><hlink|10.2307/1970988|https://doi.org/10.2307/1970988>

    <bibitem*|171><bib-year-section|1973><label|bib-Osterwalder73II>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Euclidean Fermi fields and a Feynman-Kac
    formula for Boson-Fermions models. <newblock><with|font-shape|italic|Helvetica
    Physica Acta>, 46:277\U302, 1973. <newblock><hlink||Https://doi.org/10.1088/0305-4470/25/22/027>10.1088/0305-4470/25/22/027.<newblock>
    <newblock>

    <bibitem*|172><bib-year-section|1972><label|bib-Osterwalder72>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Feynman-kac formula for Euclidean Fermi
    and Bose fields. <newblock><with|font-shape|italic|Phys. Rev. Lett.>,
    29:1423\U1425, 1972.<newblock> <newblock>

    <bibitem*|173><bib-year-section|1969><label|bib-symanzik>K.<nbsp>Symanzik.
    <newblock>Euclidean quantum field theory. <newblock><localize|In
    >R.<nbsp>Jost<localize|, editor>, <with|font-shape|italic|Local quantum
    field theory (Varenna lectures)>, <localize|pages >152\U226. Academic
    Press, New York, 1969. <newblock><hlink||Https://doi.org/10.1007/978-94-009-0491-0>10.1007/978-94-009-0491-0.<newblock>
    <newblock>

    <bibitem*|174><bib-year-section|1967><label|bib-MR0214150>E.<nbsp>Nelson.
    <newblock><with|font-shape|italic|Dynamical theories of Brownian motion>.
    <newblock>Princeton University Press, Princeton, N.J., 1967.
    <newblock><hlink||Https://mathscinet.ams.org/mathscinet-getitem?mr=0214150>MR0214150.<newblock>
    <newblock>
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
    <associate|bib-BailleulChevyrevGubinelli2026|<tuple|1|?>>
    <associate|bib-DeVecchiFrestaGubinelli2025|<tuple|2|?>>
    <associate|bib-DeVecchiFrestaGordinaGubinelli2025|<tuple|3|?>>
    <associate|bib-shenLangevinDynamicsLattice2024|<tuple|4|?>>
    <associate|bib-shenNewDerivationFinite2024|<tuple|5|?>>
    <associate|bib-ohRemarkGibbsMeasures2024|<tuple|6|?>>
    <associate|bib-KloseMayorcas2024|<tuple|7|?>>
    <associate|bib-hairerBPHZTheoremRegularity2024|<tuple|8|?>>
    <associate|bib-GubinelliMeyer2024|<tuple|9|?>>
    <associate|bib-GubinelliKochOh2024|<tuple|10|?>>
    <associate|bib-GubinelliHofmanovaRana2024|<tuple|11|?>>
    <associate|bib-gessLowTemperatureExpansion2024|<tuple|12|?>>
    <associate|bib-duchConstructionGrossNeveuModel2024|<tuple|13|?>>
    <associate|bib-chandraFlowApproachGeneralized2024|<tuple|14|?>>
    <associate|bib-chandraPrioriBounds2d2024|<tuple|15|?>>
    <associate|bib-ChandraChevyrevHairerShen2024|<tuple|16|?>>
    <associate|bib-bringmannGlobalWellposednessStochastic2024|<tuple|17|?>>
    <associate|bib-tolomeoPhaseTransitionInvariant2023|<tuple|18|?>>
    <associate|bib-shenLargeLimitExpansion2023|<tuple|19|?>>
    <associate|bib-shenStochasticAnalysisApproach2023|<tuple|20|?>>
    <associate|bib-mikulincerLipschitzPropertiesTransportation2023|<tuple|21|?>>
    <associate|bib-jagannathSimpleConstructionDynamical2023|<tuple|22|?>>
    <associate|bib-hoshinoStochasticQuantizationAssociated2023|<tuple|23|?>>
    <associate|bib-hairerGlobalExistencePerturbations2023a|<tuple|24|?>>
    <associate|bib-grazieschiDynamicalIsingKacModel2023|<tuple|25|?>>
    <associate|bib-eldanAnalysisHighdimensionalDistributions2023|<tuple|26|?>>
    <associate|bib-DuchGubinelliRinaldi2023|<tuple|27|?>>
    <associate|bib-duchStochasticQuantizationTwodimensional2023|<tuple|28|?>>
    <associate|bib-ChevyrevShen2023|<tuple|29|?>>
    <associate|bib-chandraPrioriBoundsPhi2023|<tuple|30|?>>
    <associate|bib-ChandraHairerPeev2023|<tuple|31|?>>
    <associate|bib-BringmannCao2023|<tuple|32|?>>
    <associate|bib-bauerschmidtStochasticDynamicsPolchinski2023|<tuple|33|?>>
    <associate|bib-barashkovMultiscaleCouplingMaximum2023|<tuple|34|?>>
    <associate|bib-bailleulPhiMeasuresCompact2023|<tuple|35|?>>
    <associate|bib-bailleulUniquenessPhiMeasures2023|<tuple|36|?>>
    <associate|bib-albeverioStochasticQuantizationThreedimensional2023|<tuple|37|?>>
    <associate|bib-Shen2022LargeNSurvey|<tuple|38|?>>
    <associate|bib-ohOptimalIntegrabilityThreshold2022|<tuple|39|?>>
    <associate|bib-hairerPhiMeasureHas2022|<tuple|40|?>>
    <associate|bib-erhardWeakUniversalityDynamical2022|<tuple|41|?>>
    <associate|bib-duchRenormalizationSingularElliptic2022|<tuple|42|?>>
    <associate|bib-duchFlowEquationApproach2022|<tuple|43|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|44|?>>
    <associate|bib-chevyrevStochasticQuantizationYang2022|<tuple|45|?>>
    <associate|bib-chandraPhaseTransitionsPhi2022|<tuple|46|?>>
    <associate|bib-ChandraChevyrevHairerShen2022|<tuple|47|?>>
    <associate|bib-brunedGeometricStochasticHeat2022|<tuple|48|?>>
    <associate|bib-bringmannInvariantGibbsMeasures2022|<tuple|49|?>>
    <associate|bib-bauerschmidtMaximumCouplingSineGordon2022|<tuple|50|?>>
    <associate|bib-bauerschmidtLogSobolevInequalityVarphi2022|<tuple|51|?>>
    <associate|bib-albeverioConstructionNonGaussianRotationinvariant2022|<tuple|52|?>>
    <associate|bib-shenLargeLimitLinear2021|<tuple|53|?>>
    <associate|bib-shenSPDEApproachPerturbation2021|<tuple|54|?>>
    <associate|bib-ohTwodimensionalHyperbolicStochastic2021|<tuple|55|?>>
    <associate|bib-ohInvariantGibbsDynamics2021|<tuple|56|?>>
    <associate|bib-mikulincerBrownianTransportMap2021|<tuple|57|?>>
    <associate|bib-linaresDiagramfreeApproachStochastic2021|<tuple|58|?>>
    <associate|bib-GubinelliHofmanova2021|<tuple|59|?>>
    <associate|bib-devecchiNoteSupersymmetryStochastic2021|<tuple|60|?>>
    <associate|bib-BCCH21|<tuple|61|?>>
    <associate|bib-bauerschmidtLogSobolevInequality2021|<tuple|62|?>>
    <associate|bib-barashkov2021phi43|<tuple|63|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|64|?>>
    <associate|bib-barashkovVariationalApproachGibbs2021|<tuple|65|?>>
    <associate|bib-barashkovEllipticStochasticQuantization2021|<tuple|66|?>>
    <associate|bib-albeverio2019elliptic|<tuple|67|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|68|?>>
    <associate|bib-MW20|<tuple|69|?>>
    <associate|bib-GubinelliKochOhTolomeo2020|<tuple|70|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|71|?>>
    <associate|bib-AlbeverioDeVecchiGubinelli2020|<tuple|72|?>>
    <associate|bib-AlbeverioBorasiDeVecchiGubinelli2020|<tuple|73|?>>
    <associate|bib-martinParacontrolledDistributionsBravais2019|<tuple|74|?>>
    <associate|bib-HoshinoKawabiKusuoka2019|<tuple|75|?>>
    <associate|bib-furlan2019weak|<tuple|76|?>>
    <associate|bib-corwin_recent_2019|<tuple|77|?>>
    <associate|bib-brunedAlgebraicRenormalisationRegularity2019|<tuple|78|?>>
    <associate|bib-bailleulHighOrderParacontrolled2019|<tuple|79|?>>
    <associate|bib-zhuWeakUniversalityDynamical2018|<tuple|80|?>>
    <associate|bib-zhu_dirichlet_2017|<tuple|81|?>>
    <associate|bib-ZZ18|<tuple|82|?>>
    <associate|bib-tsatsoulisSpectralGapStochastic2018|<tuple|83|?>>
    <associate|bib-shenGlauberDynamics2D2018|<tuple|84|?>>
    <associate|bib-Shen2018|<tuple|85|?>>
    <associate|bib-hairer_large_scale_2018|<tuple|86|?>>
    <associate|bib-HairerMattingly2018|<tuple|87|?>>
    <associate|bib-hairer_discretisations_2018|<tuple|88|?>>
    <associate|bib-hairer_tightness_2018|<tuple|89|?>>
    <associate|bib-GubinelliKochOh2018|<tuple|90|?>>
    <associate|bib-GubinelliHofmanova2018|<tuple|91|?>>
    <associate|bib-gubinelliPanoramaSingularSPDEs2018|<tuple|92|?>>
    <associate|bib-chandraDynamicalSineGordonModel2018|<tuple|93|?>>
    <associate|bib-zhangBackwardStochasticDifferential2017|<tuple|94|?>>
    <associate|bib-shenWeakUniversalityDynamical2017|<tuple|95|?>>
    <associate|bib-rocknerRestrictedMarkovUniqueness2017|<tuple|96|?>>
    <associate|bib-rocknerErgodicityStochasticQuantization2017|<tuple|97|?>>
    <associate|bib-mourratConstructionPhiDiagrams2017|<tuple|98|?>>
    <associate|bib-MourratWeber2017|<tuple|99|?>>
    <associate|bib-mourrat_convergence_2017|<tuple|100|?>>
    <associate|bib-MW17|<tuple|101|?>>
    <associate|bib-fabbriStochasticOptimalControl2017|<tuple|102|?>>
    <associate|bib-AlbeverioKusuoka2017|<tuple|103|?>>
    <associate|bib-Kupiainen_16|<tuple|104|?>>
    <associate|bib-hairerDynamicalSineGordonModel2016|<tuple|105|?>>
    <associate|bib-hairer_regularity_2016|<tuple|106|?>>
    <associate|bib-chandraAnalyticBPHZTheorem2016|<tuple|107|?>>
    <associate|bib-jaffe_stochastic_2015|<tuple|108|?>>
    <associate|bib-GubinelliImkellerPerkowski2015|<tuple|109|?>>
    <associate|bib-nelsonStochasticMechanicsRelativistic2014|<tuple|110|?>>
    <associate|bib-Hairer2014|<tuple|111|?>>
    <associate|bib-Friz2014|<tuple|112|?>>
    <associate|bib-hidaWhiteNoiseInfinite2013|<tuple|113|?>>
    <associate|bib-CatellierChouk2013|<tuple|114|?>>
    <associate|bib-summers_perspective_2012|<tuple|115|?>>
    <associate|bib-janMarkovPathsLoops2011|<tuple|116|?>>
    <associate|bib-Bahouri2011|<tuple|117|?>>
    <associate|bib-bogachevEllipticParabolicEquations2009|<tuple|118|?>>
    <associate|bib-da_prato_stochastic_2008|<tuple|119|?>>
    <associate|bib-albeverioRemarkNonequivalenceTimezero2008|<tuple|120|?>>
    <associate|bib-albeverioRemarkIntegrationParts2006|<tuple|121|?>>
    <associate|bib-guerraEuclideanFieldTheory2005|<tuple|122|?>>
    <associate|bib-DaPratoDebussche2003|<tuple|123|?>>
    <associate|bib-brydgesCriticalF42003|<tuple|124|?>>
    <associate|bib-bolthausenLargeDeviationsInteracting2002|<tuple|125|?>>
    <associate|bib-albeverioMapsEllipticSPDEs2002|<tuple|126|?>>
    <associate|bib-wuUniquenessNelsonDiffusions2000|<tuple|127|?>>
    <associate|bib-limingUniquenessNelsonsDiffusions1999|<tuple|128|?>>
    <associate|bib-anderssonFiniteDimensionalApproximations1999|<tuple|129|?>>
    <associate|bib-albeverioStochasticQuantizationTwoDimensional1999|<tuple|130|?>>
    <associate|bib-Janson1997|<tuple|131|?>>
    <associate|bib-jona-lasinioStudyStochasticDifferential1996|<tuple|132|?>>
    <associate|bib-bourgainInvariantMeasuresDdefocusing1996|<tuple|133|?>>
    <associate|bib-albeverioTrivialSolutionsNonlineartwospace1996|<tuple|134|?>>
    <associate|bib-nualartMalliavinCalculusRelated1995|<tuple|135|?>>
    <associate|bib-mckeanStatisticalMechanicsNonlinear1995|<tuple|136|?>>
    <associate|bib-mckeanErratumStatisticalMechanics1995|<tuple|137|?>>
    <associate|bib-kirillovReconstructionMeasuresTheir1995|<tuple|138|?>>
    <associate|bib-kirillovInfinitedimensionalAnalysisQuantum1994|<tuple|139|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993b|<tuple|140|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993a|<tuple|141|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993|<tuple|142|?>>
    <associate|bib-ignatyukConvergenceMethodStochastic1993|<tuple|143|?>>
    <associate|bib-ignatyukConvergenceStochasticQuantization1993|<tuple|144|?>>
    <associate|bib-bertiniStochasticQuantizationStochastic1993|<tuple|145|?>>
    <associate|bib-kirillovTwoMathematicalProblems1992a|<tuple|146|?>>
    <associate|bib-kirillovTwoMathematicalProblems1992|<tuple|147|?>>
    <associate|bib-Rivasseau_book|<tuple|148|?>>
    <associate|bib-kirillovTwoMathematicalProblems1991a|<tuple|149|?>>
    <associate|bib-kirillovTwoMathematicalProblems1991|<tuple|150|?>>
    <associate|bib-funakiReversibleMeasuresMultidimensional1991|<tuple|151|?>>
    <associate|bib-albeverioStochasticDifferentialEquations1991|<tuple|152|?>>
    <associate|bib-jona-lasinioLargeDeviationsTheory1990|<tuple|153|?>>
    <associate|bib-jona-lasinioLargeDeviationEstimates1990|<tuple|154|?>>
    <associate|bib-jona-lasinioStochasticQuantizationGauge1988|<tuple|155|?>>
    <associate|bib-damgaardStochasticQuantization1988|<tuple|156|?>>
    <associate|bib-borkarStochasticQuantizationField1988|<tuple|157|?>>
    <associate|bib-jona-lasinioStochasticQuantizationNew1987|<tuple|158|?>>
    <associate|bib-iwataInfiniteDimensionalStochastic1987|<tuple|159|?>>
    <associate|bib-GlimmJaffe1987|<tuple|160|?>>
    <associate|bib-damgaardStochasticQuantization1987|<tuple|161|?>>
    <associate|bib-ryangCanonicalStochasticQuantization1985|<tuple|162|?>>
    <associate|bib-nelsonQuantumFluctuations1985|<tuple|163|?>>
    <associate|bib-jona-lasinioStochasticQuantizationField1985|<tuple|164|?>>
    <associate|bib-polchinski_renormalization_1984|<tuple|165|?>>
    <associate|bib-klein_supersymmetry_1984|<tuple|166|?>>
    <associate|bib-ParisiWu1981|<tuple|167|?>>
    <associate|bib-parisi_correlation_1981|<tuple|168|?>>
    <associate|bib-parisi_random_1979|<tuple|169|?>>
    <associate|bib-guerraEuclideanQuantumField1975|<tuple|170|?>>
    <associate|bib-Osterwalder73II|<tuple|171|?>>
    <associate|bib-Osterwalder72|<tuple|172|?>>
    <associate|bib-symanzik|<tuple|173|?>>
    <associate|bib-MR0214150|<tuple|174|?>>
  </collection>
</references>