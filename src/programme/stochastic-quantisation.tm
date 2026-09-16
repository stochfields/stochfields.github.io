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

  <sf-wide-banner|<sf-accessible-image||<image|../../resources/stochfields-stochastic-quantisation-hero.png|48em|||>>>

  <chapter*|Stochastic quantisation>

  <sf-review-date>

  <notes-abstract|A two-part review of stochastic quantisation. This page
  develops the foundations, constructions, and analytic techniques; a
  companion page gives an annotated review of forty-four recent works.>

  <sf-callout|<with|font-series|bold|Notation.> EQFT means Euclidean quantum
  field theory; GFF, Gaussian free field; SPDE, stochastic partial
  differential equation; UV and IR, ultraviolet and infrared; DPD, the Da
  Prato--Debussche decomposition; RG, renormalisation group; and FBSDE,
  forward--backward stochastic differential equation.>

  <sf-contents|<hlink|Historical origins and turning points|#reading-1>;
  <hlink|The Langevin mechanism|#reading-2>; <hlink|Euclidean fields and the
  three constructive problems|#reading-3>; <hlink|Stochastic quantisation of
  the scalar field|#reading-4>; <hlink|Other equations for Euclidean
  fields|#reading-5>; <hlink|Extracting information from the
  dynamics|#reading-6>; <hlink|Integration-by-parts identities|#reading-7>;
  <hlink|Model panorama (May 2024 snapshot)|#reading-8>>

  <section|Foundations, constructions, and techniques>

  <label|sq-foundations>

  Stochastic quantisation studies Euclidean fields through equations driven
  by noise. Its constructive aim is to build the field measure from the
  equation; its broader use is to extract information about that measure,
  from correlation decay to phase transitions. The scalar quartic field
  provides a running example: it makes the relation between renormalisation,
  global estimates, and equilibrium particularly transparent.

  The discussion begins with the history and basic Langevin mechanism, then
  turns to scalar fields, alternative equations, and methods for studying
  observables. The model panorama is a historical snapshot as of May 2024,
  not a current list of open problems. Later developments are collected in
  the <notes-link|annotated review of recent
  work|stochastic-quantisation-literature.tm>.

  <subsection|Historical origins and turning points>

  <label|reading-1>

  The probabilistic approach to quantum field theory predates stochastic
  quantisation. In the 1960s and 1970s, Euclidean methods recast questions
  about quantum fields as questions about measures and correlation functions.
  Symanzik's account of Euclidean field theory and the work of Nelson, Glimm,
  Jaffe, Guerra, Rosen, and Simon made this a constructive programme
  <cite|symanzik|NelsonConstruction1973|GlimmJaffe1987|guerraEuclideanQuantumField1975>.
  The task was to construct interacting measures after removing both
  short-distance and finite-volume cutoffs. The reconstruction theorems of
  Osterwalder and Schrader, developed in 1973 and 1975, explained which
  properties of Euclidean correlation functions permit the recovery of a
  relativistic quantum theory. Reflection positivity is central to that
  connection <cite|OsterwalderSchrader1973|OsterwalderSchrader1975>.

  Nelson's stochastic mechanics, introduced in 1966, belongs to a related but
  distinct line of thought. It associates diffusion processes with
  quantum-mechanical motion and gives stochastic trajectories a physical
  interpretation <cite|Nelson1966|nelsonQuantumFluctuations1985>. The
  Langevin time used in stochastic quantisation instead serves as an
  auxiliary parameter: it is neither physical time nor one of the coordinates
  of Euclidean space. Keeping these roles distinct avoids a common ambiguity
  in the terminology.

  A second precursor was the 1979 work of Parisi and Sourlas on random
  magnetic fields. Their supersymmetric formulation suggested a relation
  between a random field in two additional dimensions and a lower-dimensional
  equilibrium theory <cite|parisi_random_1979>. This dimensional-reduction
  idea led to elliptic stochastic quantisation. Its validity depends on the
  model and on the solution theory of the random elliptic equation; it is not
  an unrestricted identity for random-field systems. Rigorous versions were
  developed by Klein, Landau, and Perez and, much later, by Albeverio, De
  Vecchi, and Gubinelli <cite|klein_supersymmetry_1984|AlbeverioDeVecchiGubinelli2020>.

  Parisi and Wu's 1981 proposal gave stochastic quantisation its familiar
  Langevin form <cite|ParisiWu1981>. Their starting point was gauge theory:
  Euclidean expectations could be recovered through relaxation in an
  auxiliary time, with gauge-invariant quantities computed without imposing a
  conventional gauge condition in the perturbative formulation. Zwanziger's
  work in the same year developed the treatment of gauge directions
  <cite|Zwanziger1981>. Gauge freedom remained an analytic issue, however,
  and stochastic gauge fixing became an important part of the subject.
  Damgaard and H\<#00FC\>ffel's 1987 review and 1988 collection document the
  early physics literature <cite|damgaardStochasticQuantization1987|damgaardStochasticQuantization1988>.

  The first rigorous constructions had to reconcile this simple equilibrium
  picture with distribution-valued fields. Jona-Lasinio and Mitter treated
  the two-dimensional quartic model in finite volume in 1985, using a
  modified Langevin equation and Girsanov's theorem; Borkar, Chari, and
  Mitter extended the analysis to infinite volume in 1988
  <cite|jona-lasinioStochasticQuantizationField1985|borkarStochasticQuantizationField1988>.
  Dirichlet-form methods subsequently provided another route from a Gibbs
  measure to its equilibrium diffusion <cite|albeverioStochasticDifferentialEquations1991>.
  These approaches established dynamics and opened questions about
  uniqueness, relaxation, and semiclassical behaviour. Constructing the
  measure directly from estimates on the equation remained a further step.

  Da Prato and Debussche's 2003 decomposition made that step more accessible:
  separate the rough Gaussian field from a more regular remainder and solve
  the remainder equation pathwise <cite|DaPratoDebussche2003>. The
  three-dimensional quartic model required a richer description of the
  singular products. In the following decade, regularity structures,
  paracontrolled distributions, and renormalisation-group methods supplied
  complementary local theories <cite|Hairer2014|GubinelliImkellerPerkowski2015|CatellierChouk2013|Kupiainen_16>.
  Global estimates then brought the constructive aim within reach: control of
  large fields and expanding domains could be obtained from the dynamics
  itself <cite|MourratWeber2017|GubinelliHofmanova2018|GubinelliHofmanova2021>.

  A parallel development replaced relaxation in time by evolution in
  resolution. Polchinski's renormalisation equation and stochastic control,
  including the Bou\<#00E9\>--Dupuis variational formula, provided the
  ingredients for scale-dependent constructions
  <cite|polchinski_renormalization_1984|BoueDupuis1998>. Barashkov and
  Gubinelli used this connection to construct and analyse Euclidean fields
  through variational problems and forward--backward stochastic equations
  <cite|BarashkovGubinelli2020|BarashkovGubinelli2021>. Together with
  elliptic, gauge, fermionic, and hyperbolic developments, these methods have
  broadened stochastic quantisation beyond a single Langevin prescription.

  <subsection|The Langevin mechanism>

  <label|reading-2>

  The finite-dimensional example contains the basic idea. Let <math|B> be
  standard Brownian motion in <math|\<bbb-R\><rsup|N>>, let <math|A> be a
  constant symmetric positive-definite matrix, and let <math|S> be a smooth
  confining potential. Consider

  <html-attr|id|eq:sde-rn|<html-tag|a|>>

  <\equation>
    \<mathd\>\<phi\><around*|(|t|)>=-A S<rprime|'><around*|(|\<phi\><around*|(|t|)>|)>\<mathd\>t+<around*|(|2A|)><rsup|1/2>\<mathd\>B<around*|(|t|)>,<space|2em>t\<geqslant\>0,
  </equation>

  Here <math|S<rprime|'>> denotes the gradient. When the diffusion is
  non-explosive and the Gibbs density is integrable, its natural invariant
  measure is

  <html-attr|id|eq:gibbs-rn|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z>\<mathd\>\<varphi\>,<space|2em>\<varphi\>\<in\>\<bbb-R\><rsup|N>.
  </equation>

  The partition function <math|Z> normalises the measure, but does not appear
  in the equation. Under suitable recurrence and irreducibility conditions,
  the diffusion converges to equilibrium: for bounded continuous <math|F>,

  <\equation*>
    lim<rsub|t\<rightarrow\>\<infty\>>\<bbb-E\><around*|[|F<around*|(|\<phi\><around*|(|t|)>|)>|]>=<big|int>F<around*|(|\<varphi\>|)>\<nu\><around*|(|\<mathd\>\<varphi\>|)>.
  </equation*>

  Invariance is weaker: starting the process with law <math|\<nu\>> preserves
  that law at every time, without itself asserting convergence from other
  initial conditions. This distinction becomes particularly important in
  infinite volume, where several equilibrium states may coexist.

  The measure--dynamics relation can be used in either direction. Given a
  measure, Dirichlet forms and related methods construct its diffusion and
  study the resulting semigroup. Conversely, estimates on a stochastic
  equation can establish existence and properties of the measure. We call the
  latter use <with|font-shape|italic|constructive stochastic quantisation>.
  Both directions contribute to the subject, and many proofs combine them.

  For Euclidean fields the state space is typically a space of distributions,
  such as the tempered distributions <math|\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>>.
  There is no infinite-dimensional Lebesgue measure, so the Gibbs formula
  becomes shorthand for a construction using Gaussian reference measures,
  cutoffs, and renormalisation <cite|da_prato_stochastic_2008|GlimmJaffe1987>.

  <subsection|Euclidean fields and the three constructive problems>

  <label|reading-3>

  The scalar <math|\<Phi\><rsup|4><rsub|d>> model is the main example in this
  review. Formally, its Euclidean law is

  <html-attr|id|eq:eqft-action|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z<rprime|'>>\<mathd\>\<varphi\>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>,
  </equation>

  with action <math|S=S<rsub|0>+V>, where

  <\equation*>
    S<rsub|0><around*|(|\<varphi\>|)>=<frac|1|2><big|int><rsub|\<bbb-R\><rsup|d>>\<varphi\><around*|(|x|)><around*|(|m<rsup|2>-\<Delta\>|)>\<varphi\><around*|(|x|)>\<mathd\>x
  </equation*>

  and

  <html-attr|id|eq:action|<html-tag|a|>>

  <\equation>
    V<around*|(|\<varphi\>|)>\<assign\><big|int><rsub|\<bbb-R\><rsup|d>><around*|(|<frac|\<lambda\>|4>\<varphi\><around*|(|x|)><rsup|4>-<frac|c|2>
    \<varphi\><around*|(|x|)><rsup|2>|)>\<mathd\>x,
  </equation>

  Here <math|m\<gtr\>0> is the bare mass, <math|\<lambda\>\<geqslant\>0> the
  coupling, and <math|c> a cutoff-dependent mass counterterm. The quadratic
  action defines the massive Gaussian free field <math|\<mu\>> with
  covariance

  <\equation*>
    C<around*|(|x,y|)>=<around*|(|m<rsup|2>-\<Delta\>|)><rsup|-1><around*|(|x,y|)>.
  </equation*>

  The interacting measure can therefore be written formally as

  <html-attr|id|eq:gibbs-phi42|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-V<around*|(|\<varphi\>|)>>|Z>\<mu\><around*|(|\<mathd\>\<varphi\>|)>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>.
  </equation>

  Three difficulties are already visible in this expression.

  <\description>
    <item*|Ultraviolet: defining local interactions>In dimensions
    <math|d\<geqslant\>2>, the GFF is a random distribution. Its covariance
    behaves logarithmically near the diagonal in two dimensions and like
    <math|<around*|\||x-y|\|><rsup|2-d>> in higher dimensions. Pointwise
    powers are consequently undefined. One first smooths the field or works
    on a lattice, then adjusts counterterms so that meaningful quantities
    converge as the cutoff is removed.

    <item*|Infrared: passing to infinite volume>The interaction acts over all
    of space. Even after ultraviolet regularisation, the infinite-volume
    measure need not have a density with respect to the reference GFF.
    Constructions therefore begin on bounded domains or tori and seek
    estimates uniform in their size. Boundary effects, dependence between
    distant regions, and possible coexistence of Gibbs states enter here.

    <item*|Large fields: controlling fluctuations>Renormalised expansions
    resolve short-distance singularities but also produce terms whose growth
    must be controlled for large field amplitudes. Coercivity, stability, and
    integrability estimates supply this nonperturbative control. In a
    dynamical formulation, they must also prevent finite-time explosion.
  </description>

  Constructive field theory developed cluster and phase-space expansions,
  correlation inequalities, and renormalisation-group methods to address
  these problems <cite|GlimmJaffe1987|Rivasseau_book>. The two-dimensional
  quartic model extends to <math|P<around*|(|\<varphi\>|)><rsub|2>> theories
  with a stable polynomial interaction. Three dimensions require additional
  renormalisation. Above four dimensions, and for specified critical or
  near-critical lattice models in four dimensions, triviality theorems give
  Gaussian scaling limits <cite|AizenmanDuminilCopin2021>. These results
  concern particular scalar models and limits, rather than all
  four-dimensional quantum field theories.

  <subsection|Stochastic quantisation of the scalar field>

  <label|reading-4>

  The formal Langevin family for the quartic measure is

  <html-attr|id|eq:langevin-phi4|<html-tag|a|>>

  <\equation>
    \<mathd\>\<phi\><around*|(|t|)>=-A<around*|<left|[|1>|<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><around*|(|t|)>+\<lambda\>\<phi\><around*|(|t|)><rsup|3>-c
    \<phi\><around*|(|t|)>|<right|]|1>>\<mathd\>t+<around*|(|2A|)><rsup|1/2>\<mathd\>B<around*|(|t|)>
  </equation>

  Here <math|B> is cylindrical Brownian motion on
  <math|L<rsup|2><around*|(|\<bbb-R\><rsup|d>|)>> and <math|A> is a positive
  self-adjoint mobility operator. Changing <math|A> changes the dynamics and
  its regularity while preserving the formal equilibrium law. On a torus, the
  same expression gives a finite-volume model. The cubic term denotes
  pointwise multiplication at a cutoff and must be renormalised in the
  continuum.

  For <math|A=Id>, the equation becomes the dynamical
  <math|\<Phi\><rsup|4><rsub|d>> model:

  <html-attr|id|eq:langevin-phi4-simple|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><around*|(|t,x|)>=-<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><around*|(|t,x|)>-<around*|[|\<lambda\>\<phi\><around*|(|t,x|)><rsup|3>-c
    \<phi\><around*|(|t,x|)>|]>+2<rsup|1/2>\<xi\><around*|(|t,x|)>
  </equation>

  The forcing <math|\<xi\>> is space--time white noise, with covariance

  <\equation*>
    \<bbb-E\><around*|[|\<xi\><around*|(|t,x|)>\<xi\><around*|(|s,y|)>|]>=\<delta\><around*|(|t-s|)>\<delta\><around*|(|x-y|)>.
  </equation*>

  In one spatial dimension, the stochastic convolution has continuous
  versions and the polynomial interaction needs no ultraviolet
  renormalisation. Iwata established full-space existence and uniqueness for
  a class of such equations <cite|iwataInfiniteDimensionalStochastic1987>. In
  dimensions two and three, the solution at fixed time is a distribution; the
  cubic term cannot be interpreted through ordinary multiplication, even in a
  weak formulation. This is the defining difficulty of a
  <with|font-shape|italic|singular SPDE>.

  A symmetric spatial smoothing operator <math|\<rho\><rsub|\<varepsilon\>>\<ast\>>
  gives the approximation

  <html-attr|id|eq:reg-spde|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><rsup|\<varepsilon\>>=-<around*|(|m<rsup|2>-\<Delta\>|)>\<phi\><rsup|\<varepsilon\>>-\<rho\><rsub|\<varepsilon\>>\<ast\><around*|[|\<lambda\><around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<phi\><rsup|\<varepsilon\>>|)><rsup|3>-c<rsub|\<varepsilon\>>
    \<rho\><rsub|\<varepsilon\>>\<ast\>\<phi\><rsup|\<varepsilon\>>|]>+2<rsup|1/2>\<xi\>
  </equation>

  The outer convolution ensures that the nonlinear drift is the gradient of
  the regularised interaction. Thus the corresponding formal Gibbs law is

  <html-attr|id|eq:gibbs-phi42-eps|<html-tag|a|>>

  <\equation>
    \<nu\><rsup|\<varepsilon\>><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-V<rsub|\<varepsilon\>><around*|(|\<varphi\>|)>>|Z<rsub|\<varepsilon\>>>\<mu\><around*|(|\<mathd\>\<varphi\>|)>,<space|2em>\<varphi\>\<in\>\<cal-S\><rprime|'><around*|(|\<bbb-R\><rsup|d>|)>.
  </equation>

  with

  <html-attr|id|eq:action-eps|<html-tag|a|>>

  <\equation>
    V<rsub|\<varepsilon\>><around*|(|\<varphi\>|)>\<assign\><big|int><rsub|\<bbb-R\><rsup|d>><around*|(|<frac|\<lambda\>|4><around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<varphi\>|)><around*|(|x|)><rsup|4>-<frac|c<rsub|\<varepsilon\>>|2>
    <around*|(|\<rho\><rsub|\<varepsilon\>>\<ast\>\<varphi\>|)><around*|(|x|)><rsup|2>|)>\<mathd\>x.
  </equation>

  These densities are first interpreted with a finite-volume cutoff; an
  infinite-volume measure requires a further limit. The task is to choose
  <math|c<rsub|\<varepsilon\>>> so that the dynamics and equilibrium laws
  converge together.

  Parabolic scaling explains why the low-dimensional models are tractable.
  Set

  <\equation*>
    \<phi\><rsup|<around*|(|\<ell\>|)>><around*|(|t,x|)>=\<ell\><rsup|<around*|(|d-2|)>/2>\<phi\><around*|(|\<ell\><rsup|2>t,\<ell\>x|)>.
  </equation*>

  The rescaled noise has the same law, while the quartic coupling becomes
  <math|\<lambda\>\<ell\><rsup|4-d>>. At short scales
  <math|\<ell\>\<rightarrow\>0>, the interaction weakens for
  <math|d\<less\>4>, stays at the same order for <math|d=4>, and strengthens
  for <math|d\<gtr\>4>. These are the subcritical, critical, and
  supercritical regimes. Subcriticality supports a local expansion around the
  Gaussian equation without requiring small coupling. It does not, by itself,
  imply global existence or convergence to equilibrium.

  <subsubsection|From weak constructions to pathwise solutions>

  The early work of Jona-Lasinio and Mitter used a smoothing mobility to
  construct weak solutions by change of measure
  <cite|jona-lasinioStochasticQuantizationField1985>. Subsequent work treated
  infinite volume, large deviations, and gauge fixing
  <cite|borkarStochasticQuantizationField1988|jona-lasinioLargeDeviationEstimates1990|bertiniStochasticQuantizationStochastic1993>.
  Dirichlet forms provided equilibrium processes starting from the Gibbs law
  <cite|albeverioStochasticDifferentialEquations1991>. The later pathwise
  approach instead exposes the nonlinear response to a fixed realisation of
  the noise, making deterministic PDE estimates available.

  <subsubsection|The Da Prato--Debussche decomposition><label|sec:dpd>

  For the two-dimensional model, write

  <html-attr|id|eq:dpd-decomp|<html-tag|a|>>

  <\equation>
    \<phi\>=X+\<psi\>
  </equation>

  where <math|X> is the stationary solution of the linear equation

  <html-attr|id|eq:langevin-linear|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>X=-<around*|(|m<rsup|2>-\<Delta\>|)>X+2<rsup|1/2>\<xi\>,
  </equation>

  and <math|\<psi\>> is a more regular remainder. At the cutoff level, the
  choice <math|c<rsub|\<varepsilon\>>=3\<lambda\>\<bbb-E\><around*|[|X<rsub|\<varepsilon\>><rsup|2>|]>>
  organises the nonlinear terms into Wick powers, denoted by colons below.
  Suppressing the cutoff notation, the remainder equation is

  <html-attr|id|eq:langevin-psi4|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<psi\>=-<around*|<left|[|1>|<around*|(|m<rsup|2>-\<Delta\>|)>\<psi\>+\<lambda\>\<psi\><rsup|3>+3\<lambda\><around*|:|X<rsup|2>|:>\<psi\>+3\<lambda\>X\<psi\><rsup|2>+\<lambda\><around*|:|X<rsup|3>|:>|<right|]|1>>.
  </equation>

  with

  <html-attr|id|eq:wick-ordering|<html-tag|a|>>

  <\equation>
    <around*|:|X<rsup|3>|:>\<assign\>X<rsup|3>-3\<bbb-E\><around*|[|X<rsup|2>|]>
    X\<nocomma\>,<application-space|1em><text|and><application-space|1em><around*|:|X<rsup|2>|:>\<assign\>X<rsup|2>-\<bbb-E\><around*|[|X<rsup|2>|]>.
  </equation>

  The expressions on the right are shorthand for renormalised limits;
  <math|\<bbb-E\><around*|[|X<rsup|2>|]>> is not a finite pointwise variance
  of the continuum field. In two dimensions, the Wick powers converge as
  distributions of arbitrarily small negative spatial regularity.

  The proof has two parts. Probability constructs the enhanced noise
  <math|\<bbb-X\>=<around*|(|X,<around*|:|X<rsup|2>|:>,<around*|:|X<rsup|3>|:>|)>>
  and controls its regularity. Deterministic analysis then solves the
  remainder equation for each admissible enhanced noise and initial condition
  <cite|DaPratoDebussche2003>. The solution map factors as

  <\equation*>
    \<xi\> <above|\<longmapsto\>|\<Xi\>> \<bbb-X\>
    <above|\<longmapsto\>|\<Psi\>> \<phi\>.
  </equation*>

  The second map is locally continuous in suitable norms; the first includes
  the stochastic renormalisation. This separation of enhancement from
  solution theory is also a central feature of rough paths <cite|Friz2014>.

  <subsubsection|Global solutions and infinite volume>

  Da Prato and Debussche obtained global solutions for almost every initial
  condition under the already constructed invariant measure. This established
  the dynamics but still used static field theory for global control. Related
  invariant-measure arguments had been used for nonlinear Schr\<#00F6\>dinger
  equations by McKean and Bourgain <cite|mckeanStatisticalMechanicsNonlinear1995|mckeanErratumStatisticalMechanics1995|bourgainInvariantMeasuresDdefocusing1996>.

  Mourrat and Weber replaced this input with weighted energy estimates for
  the two-dimensional remainder equation, obtaining global solutions and
  full-space uniqueness in the relevant class <cite|MW17>. Gubinelli and
  Hofmanov\<#00E1\> later developed an approach based on weighted
  <math|L<rsup|\<infty\>>> estimates <cite|GubinelliHofmanova2018>. The
  common principle is to use the dissipative cubic drift to control the
  renormalised lower-order terms, with bounds that survive an expanding
  spatial domain.

  <subsubsection|Why three dimensions require more structure>

  In three dimensions, the Gaussian field has spatial regularity below
  <math|-1/2> and its Wick square below <math|-1>. A direct Da
  Prato--Debussche decomposition leaves products whose factors are too rough
  to multiply. Further subtractions reveal additional singular products and a
  second mass renormalisation.

  Hairer's regularity structures encode local expansions in stochastic
  reference distributions and reconstruct a solution from these expansions
  <cite|Hairer2014|hairer_regularity_2016>. Paracontrolled calculus instead
  uses paraproducts to describe how the remainder depends on the rough
  reference fields <cite|GubinelliImkellerPerkowski2015|CatellierChouk2013>.
  Kupiainen's renormalisation-group construction resolves the equation scale
  by scale, and Duch's flow equations give a continuous version of this
  strategy <cite|Kupiainen_16|duchFlowEquationApproach2022|duchRenormalizationSingularElliptic2022>.
  Each approach yields a local solution theory; a priori estimates address
  the separate question of global control.

  <subsubsection|A priori estimates and coming down from infinity>

  Mourrat and Weber proved non-explosion of the periodic
  <math|\<Phi\><rsup|4><rsub|3>> dynamics using energy estimates
  <cite|MourratWeber2017>. A useful feature is <with|font-shape|italic|coming
  down from infinity>: at positive times the solution can be bounded
  independently of its initial amplitude.

  The forced ODE <math|u<rprime|'>(t)=-u(t)<rsup|3>+f(t)> illustrates the
  mechanism. If <math|f> is bounded on <math|[0,T]>, the cubic drift
  dominates once <math|\|u\|> exceeds a constant multiple of
  <math|<around*|\<\|\|\>|f|\<\|\|\>><rsub|\<infty\>><rsup|1/3>>. Comparison
  with the unforced ODE then gives

  <html-attr|id|eq:coming-down|<html-tag|a|>>

  <\equation>
    \|u(t)\|\<leqslant\>C<around*|(|t<rsup|-1/2>+<around*|\<\|\|\>|f|\<\|\|\>><rsub|L<rsup|\<infty\>>(0,T)><rsup|1/3>|)>,<space|1em>0\<less\>t\<leqslant\>T,
  </equation>

  uniformly in <math|u(0)>. The <math|t<rsup|-1/2>> term is essential even
  when the forcing vanishes. Localised maximum principles extend this idea to
  parabolic PDEs; singular equations require additional estimates for the
  renormalised products.

  Gubinelli and Hofmanov\<#00E1\> used weighted maximum-principle estimates
  for parabolic and elliptic models <cite|GubinelliHofmanova2018>. Moinat and
  Weber obtained local space--time bounds within regularity structures, and
  Chandra, Moinat, and Weber extended the analysis to rougher noises in the
  subcritical range <cite|MW20|chandraPrioriBoundsPhi2023>. Schematically,
  such results take the form

  <html-attr|id|eq:pathwise-est|<html-tag|a|>>

  <\equation>
    <around*|\<\|\|\>|\<phi\>|\<\|\|\>>\<lesssim\><around*|(|1+<around*|\<\|\|\>|\<bbb-X\>|\<\|\|\>>|)><rsup|A>,
  </equation>

  The norms and exponent depend on the model, the time interval, and the
  weights or localisation used. Bounds away from the initial time can be
  independent of the initial condition. When they are uniform in both
  cutoffs, compactness and moment estimates for the enhanced noise give
  tightness and corresponding integrability of the field. The precise
  exponential integrability depends on the powers appearing in these bounds.

  <subsubsection|Constructing the three-dimensional quartic measure>

  To construct the field, approximation of the SPDE must remain compatible
  with approximation of its Gibbs measure. A convenient noise mollification
  for local analysis need not preserve that relation. Albeverio and Kusuoka
  constructed the periodic measure together with its flow by exploiting
  stationarity at the approximation level <cite|AlbeverioKusuoka2017>.

  Gubinelli and Hofmanov\<#00E1\> used periodic lattice approximations and
  weighted estimates to remove the ultraviolet and volume cutoffs together
  <cite|GubinelliHofmanova2021>. Every limiting field is non-Gaussian,
  translation invariant, and reflection positive, with stretched exponential
  integrability and an integration-by-parts identity. Rotation invariance and
  clustering were not established by this construction. In particular,
  tightness of the approximations does not identify a unique infinite-volume
  limit.

  Fractional models bring the critical threshold closer while retaining a
  scalar coercive interaction. Replacing the Gaussian covariance by
  <math|<around*|(|m<rsup|2>+(-\<Delta\>)<rsup|\<sigma\>>|)><rsup|-1>> gives
  the formal dynamics

  <html-attr|id|eq:langevin-phi4-frac|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<phi\><around*|(|t,x|)>=-<around*|(|m<rsup|2>+<around*|(|-\<Delta\>|)><rsup|\<sigma\>>|)>\<phi\><around*|(|t,x|)>-<around*|[|\<lambda\>\<phi\><around*|(|t,x|)><rsup|3>-c
    \<phi\><around*|(|t,x|)>|]>+2<rsup|1/2>\<xi\><around*|(|t,x|)>.
  </equation>

  In three dimensions the quartic interaction is subcritical for
  <math|3/4\<less\>\<sigma\>\<leqslant\>1> and critical at
  <math|\<sigma\>=3/4>. Duch, Gubinelli, and Rinaldi constructed the field
  throughout the subcritical interval by combining flow equations with
  coercive estimates <cite|DuchGubinelliRinaldi2023>. Translation invariance
  and reflection positivity are among the resulting structural properties;
  full Euclidean symmetry and uniqueness require further work.

  Other approximations illuminate the symmetry problem. Albeverio and Kusuoka
  obtained a rotation-invariant full-space construction without translation
  invariance <cite|albeverioConstructionNonGaussianRotationinvariant2022>. In
  two dimensions, Duch, Dybalski, and Jahandideh used expanding spheres to
  recover Euclidean symmetry and verify the Osterwalder--Schrader axioms
  <cite|duchStochasticQuantizationTwodimensional2023>.

  There have also been substantial simplifications of the local analysis.
  Jagannath and Perkowski transformed the dynamical quartic equation into a
  system treatable with classical Besov estimates
  <cite|jagannathSimpleConstructionDynamical2023>. Bailleul, Dang, and
  Ferdinand used this approach on compact Riemannian manifolds; Bailleul
  established uniqueness of the invariant measure there by coupling and
  Girsanov arguments <cite|bailleulPhiMeasuresCompact2023|bailleulUniquenessPhiMeasures2023>.
  Compact-volume uniqueness and uniqueness of an infinite-volume field are
  distinct questions.

  <subsubsection|Weak universality>

  Stochastic quantisation equations also arise as scaling limits of
  microscopic dynamics. In two dimensions, Mourrat and Weber proved
  convergence of Glauber dynamics for the Ising--Kac model to dynamical
  <math|\<Phi\><rsup|4><rsub|2>>, with suitable parameter tuning and initial
  conditions <cite|mourrat_convergence_2017>. Hairer and Iberti combined this
  with tightness of the equilibrium laws and finite-volume ergodicity to
  identify the limit of the Ising--Kac measures
  <cite|hairer_tightness_2018|tsatsoulisSpectralGapStochastic2018>. Shen and
  Weber obtained <math|\<Phi\><rsup|6><rsub|2>> dynamics from a Blume--Capel
  model tuned to a different regime <cite|shenGlauberDynamics2D2018>.

  In three dimensions, weak universality was established for classes of
  weakly nonlinear SPDEs, with extensions to global solutions, non-Gaussian
  noise, and modified linear operators <cite|hairer_large_scale_2018|furlan2019weak|zhuWeakUniversalityDynamical2018|shenWeakUniversalityDynamical2017|erhardWeakUniversalityDynamical2022>.
  Lattice approximations were treated locally by Zhu and Zhu and globally in
  full space by Gubinelli and Hofmanov\<#00E1\>, using discrete
  paracontrolled analysis <cite|ZZ18|GubinelliHofmanova2021|martinParacontrolledDistributionsBravais2019>.
  Grazieschi, Matetski, and Weber subsequently obtained the three-dimensional
  Glauber Ising--Kac limit <cite|grazieschiDynamicalIsingKacModel2023>.

  These results identify a common continuum dynamics for different
  microscopic models. Passing from convergence of dynamics to convergence of
  equilibrium fields additionally requires tightness and identification of
  invariant laws; this is especially delicate in infinite volume.

  <subsection|Other equations for Euclidean fields>

  <label|reading-5>

  Several stochastic representations can produce the same Euclidean law. For
  comparison, write the target formally as

  <html-attr|id|eq:gibbs-eqs|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|-S<around*|(|\<varphi\>|)>>|Z>\<mathd\>\<varphi\>,<space|2em>\<varphi\>:\<Lambda\>\<rightarrow\>\<bbb-R\>
  </equation>

  where <math|\<Lambda\>=\<bbb-R\><rsup|d>>. The following formulas are most
  readily justified with cutoffs; each continuum version has its own
  renormalisation and existence problem.

  <subsubsection|Ground-state diffusions>

  In the ground-state setting of Nelson's construction, one Euclidean
  coordinate plays the role of diffusion time. With unit noise covariance and
  a positive ground-state wavefunctional <math|\<Psi\>>, the formal equation
  is

  <html-attr|id|eq:nelson-sm|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|x<rsub|0>>\<varphi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>=<frac|\<delta\>
    log \<Psi\><around*|(|\<varphi\><around*|(|x<rsub|0>|)>|)>|\<delta\>\<varphi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>>+\<xi\><around*|(|x<rsub|0>,<wide|x|\<bar\>>|)>,
  </equation>

  The stationary distribution of a spatial slice is proportional to
  <math|\<Psi\><rsup|2>>, and the stationary path law supplies the Euclidean
  field. Here <math|x<rsub|0>\<in\>\<bbb-R\>> and
  <math|<wide|x|\<bar\>>\<in\>\<bbb-R\><rsup|d-1>>. This differs from adding
  an auxiliary Langevin time to an entire Euclidean configuration. The
  representation is useful conceptually, but the drift depends on a
  ground-state eigenvalue problem and is rarely explicit enough for a direct
  construction <cite|nelsonQuantumFluctuations1985|limingUniquenessNelsonsDiffusions1999|wuUniquenessNelsonDiffusions2000>.

  <subsubsection|Parabolic and elliptic representations>

  Parabolic stochastic quantisation adds one auxiliary time:

  <html-attr|id|eq:parsq|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>\<varphi\><around*|(|t,x|)>=-<frac|\<delta\>S<around*|(|\<varphi\><around*|(|t|)>|)>|\<delta\>\<varphi\><around*|(|t,x|)>>+2<rsup|1/2>*\<xi\><around*|(|t,x|)>,<space|2em>t\<in\>\<bbb-R\>,x\<in\>\<Lambda\>;
  </equation>

  At stationarity, the field at a fixed auxiliary time has law <math|\<nu\>>.
  Elliptic stochastic quantisation instead adds two Euclidean coordinates and
  seeks a solution of

  <html-attr|id|eq:ellipsq|<html-tag|a|>>

  <\equation>
    -\<Delta\><rsub|z>\<varphi\><around*|(|z,x|)>=-<frac|\<delta\>S<around*|(|\<varphi\><around*|(|z|)>|)>|\<delta\>\<varphi\><around*|(|z,x|)>>+<around*|(|4\<pi\>|)><rsup|1/2>\<xi\><around*|(|z,x|)>,<space|2em>z\<in\>\<bbb-R\><rsup|2>,x\<in\>\<Lambda\>,
  </equation>

  Under the hypotheses of dimensional reduction, restriction to a fixed
  <math|z\<in\>\<bbb-R\><rsup|2>> has law <math|\<nu\>>. Supersymmetry
  supplies the identity; existence and the appropriate uniqueness or
  selection of solutions remain analytic requirements
  <cite|parisi_random_1979|klein_supersymmetry_1984|AlbeverioDeVecchiGubinelli2020>.
  Applications include two-dimensional polynomial and exponential fields and
  the sinh--Gordon model <cite|albeverio2019elliptic|barashkovEllipticStochasticQuantization2021>.
  For the relation between supersymmetry and parabolic quantisation, see
  <cite|devecchiNoteSupersymmetryStochastic2021>.

  <subsubsection|Canonical and hyperbolic representations>

  Adding a velocity variable gives an underdamped Langevin equation:

  <html-attr|id|eq:wave-eq|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t><rsup|2>\<varphi\><around*|(|t,x|)>=-\<gamma\>\<partial\><rsub|t>\<varphi\><around*|(|t,x|)>-S<rprime|'><around*|(|\<varphi\><around*|(|t,x|)>|)>+<around*|(|2\<gamma\>|)><rsup|1/2>*\<xi\><around*|(|t,x|)>,<space|2em>t\<in\>\<bbb-R\>,x\<in\>\<Lambda\>;
  </equation>

  For <math|\<gamma\>\<gtr\>0>, the formal invariant law on position and
  velocity has Hamiltonian

  <\equation*>
    H(\<varphi\>,v)=S(\<varphi\>)+<frac|1|2><big|int><rsub|\<Lambda\>>\|v(x)\|<rsup|2>\<mathd\>x.
  </equation*>

  Its position marginal is <math|\<nu\>>; independently, the velocity is
  unit-covariance spatial white noise. The noise amplitude
  <math|<sqrt|2\<gamma\>>> balances the friction, so the equilibrium velocity
  covariance does not depend on <math|\<gamma\>>. This canonical formulation
  was introduced by Ryang, Saito, and Shigemoto
  <cite|ryangCanonicalStochasticQuantization1985>.

  The wave propagator lacks the smoothing of the heat semigroup, making
  singular products harder to control. Wick renormalisation and dispersive
  estimates yield local two-dimensional solutions; energy and
  invariant-measure arguments give global dynamics in appropriate regimes
  <cite|GubinelliKochOh2018|GubinelliKochOhTolomeo2020>. Three-dimensional
  results require further stochastic structure, including paracontrolled
  operators and random-tensor expansions <cite|GubinelliKochOh2024|bringmannInvariantGibbsMeasures2022>.
  Such constructions can use detailed information about an existing Gibbs
  measure, so an invariant hyperbolic dynamics is not automatically an
  independent construction of that measure.

  <subsubsection|Reflection positivity and the choice of approximation>

  A random solution of an SPDE need not define a Euclidean quantum field with
  the desired reconstruction properties. Reflection positivity and Euclidean
  invariance must be checked separately. Elliptic examples show that
  reflection positivity can fail <cite|albeverioMapsEllipticSPDEs2002>.

  Jaffe showed that even the free parabolic evolution started from zero fails
  reflection positivity at finite auxiliary time
  <cite|jaffe_stochastic_2015>. The relevant limiting operation in that
  example is equilibration in auxiliary time, not expansion of spatial
  volume. A constructive alternative is to start with stationary cutoff
  dynamics whose Gibbs laws are reflection positive and to preserve that
  property while removing the cutoffs <cite|AlbeverioKusuoka2017|GubinelliHofmanova2021|DuchGubinelliRinaldi2023>.
  Rotation invariance and infinite-volume identification remain additional
  issues.

  <subsubsection|Variational methods and forward--backward equations>

  Scale-dependent constructions start with independent Gaussian increments.
  Let <math|W<rsub|t>> be a field-valued Gaussian martingale with
  <math|W<rsub|0>=0>, covariance <math|C<rsub|t>>, and terminal law
  <math|W<rsub|\<infty\>>\<sim\>\<mu\>>, so that

  <\equation*>
    C<rsub|t>=<big|int><rsub|0><rsup|t><wide|C|\<dot\>><rsub|s>\<mathd\>s,
    <space|1em>C<rsub|\<infty\>>=(m<rsup|2>-\<Delta\>)<rsup|-1>.
  </equation*>

  At finite volume and with ultraviolet regularisation, tilting by
  <math|e<rsup|-V(W<rsub|\<infty\>>)>> gives the target Gibbs law. Under
  suitable hypotheses, the same law can be realised as the terminal value of
  a process driven by the original Gaussian noise:

  <html-attr|id|eq:fbsde|<html-tag|a|>>

  <\equation>
    Y<rsub|t>=W<rsub|t>-<big|int><rsub|0><rsup|t><wide|C|\<dot\>><rsub|s>\<bbb-E\><rsub|s><around*|[|\<nabla\>V<around*|(|Y<rsub|\<infty\>>|)>|]>\<mathd\>s
  </equation>

  The conditional expectation <math|\<bbb-E\><rsub|s>> is taken in the
  filtration of <math|W>. It depends on the terminal value of the process
  being constructed, so this is a forward--backward stochastic differential
  equation (FBSDE). The forward evolution builds the field; the backward
  component supplies its effective force.

  The control interpretation makes this connection explicit. Define

  <\equation*>
    \<cal-V\><rsub|s>(\<varphi\>)=-log\<bbb-E\><around*|[|e<rsup|-V(\<varphi\>+W<rsub|\<infty\>>-W<rsub|s>)>|]>.
  </equation*>

  With covariance increasing in <math|s>, this effective potential solves the
  backward Hamilton--Jacobi--Bellman equation

  <html-attr|id|eq:hjb|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|s>\<cal-V\><rsub|s>=-<frac|1|2>Tr
    <around*|[|<wide|C|\<dot\>><rsub|s>\<nabla\><rsup|2>\<cal-V\><rsub|s>|]>+<frac|1|2><around*|\<langle\>|\<nabla\>\<cal-V\><rsub|s>,<wide|C|\<dot\>><rsub|s>\<nabla\>\<cal-V\><rsub|s>|\<rangle\>>,<space|2em>\<cal-V\><rsub|\<infty\>>=V.
  </equation>

  Equivalently, it is the value of the control problem

  <html-attr|id|eq:var-func|<html-tag|a|>>

  <\equation>
    \<cal-V\><rsub|t><around*|(|\<varphi\>|)>=inf<rsub|u>
    \<bbb-E\><around*|[|V<around*|(|Y<rsub|\<infty\>><rsup|u>|)>+<frac|1|2><big|int><rsub|t><rsup|\<infty\>><around*|\<\|\|\>|u<rsub|s>|\<\|\|\>><rsup|2>\<mathd\>s|]>,
  </equation>

  where <math|u> is an adapted square-integrable control and

  <\equation*>
    Y<rsup|u><rsub|\<infty\>>=\<varphi\>+(W<rsub|\<infty\>>-W<rsub|t>)+<big|int><rsub|t><rsup|\<infty\>><wide|C|\<dot\>><rsub|s><rsup|1/2>u<rsub|s>\<mathd\>s.
  </equation*>

  At <math|t=0> and <math|\<varphi\>=0>, the Bou\<#00E9\>--Dupuis formula
  gives the partition function:

  <html-attr|id|eq:boue-dupuis|<html-tag|a|>>

  <\equation>
    -log Z=-log \<bbb-E\><around*|[|exp<around*|(|-V<around*|(|W<rsub|\<infty\>>|)>|)>|]>=\<cal-V\><rsub|0><around*|(|0|)>=inf<rsub|u>
    \<bbb-E\><around*|[|V<around*|(|Y<rsub|\<infty\>><rsup|u>|)>+<frac|1|2><big|int><rsub|0><rsup|\<infty\>><around*|\<\|\|\>|u<rsub|s>|\<\|\|\>><rsup|2>\<mathd\>s|]>
  </equation>

  The identity is first established where the expectations and controls are
  well defined; renormalisation is needed before removing field-theoretic
  cutoffs <cite|BoueDupuis1998|BarashkovGubinelli2020>. For an optimal
  process, differentiation and the backward equation yield

  <html-attr|id|eq:cond-exp|<html-tag|a|>>

  <\equation>
    \<bbb-E\><rsub|s><around*|[|\<nabla\>V<around*|(|Y<rsub|\<infty\>>|)>|]>=\<nabla\>\<cal-V\><rsub|s><around*|(|Y<rsub|s>|)>,
  </equation>

  Thus the FBSDE also has the Markovian representation

  <html-attr|id|eq:polchinski-process|<html-tag|a|>>

  <\equation*>
    Y<rsub|t>=W<rsub|t>-<big|int><rsub|0><rsup|t><wide|C|\<dot\>><rsub|s>\<nabla\>\<cal-V\><rsub|s><around*|(|Y<rsub|s>|)>\<mathd\>s.
  </equation*>

  Choosing <math|s> as a resolution parameter relates the effective-potential
  equation to Polchinski's renormalisation flow
  <cite|polchinski_renormalization_1984>. The variational method controls the
  renormalised partition function and Laplace transforms without requiring
  uniform pointwise bounds on the entire effective potential. Barashkov and
  Gubinelli used it for finite-volume <math|\<Phi\><rsup|4><rsub|3>> and for
  infinite-volume polynomial and exponential fields
  <cite|BarashkovGubinelli2020|BarashkovGubinelli2021>. Related scale
  couplings also establish singularity of the interacting three-dimensional
  field with respect to the GFF <cite|barashkov2021phi43>.

  The multiscale analysis of the Polchinski flow also gives functional
  inequalities uniform in the lattice spacing in appropriate parameter
  regimes <cite|bauerschmidtLogSobolevInequality2021|bauerschmidtLogSobolevInequalityVarphi2022>.
  For a systematic account of these connections, see
  <cite|bauerschmidtStochasticDynamicsPolchinski2023>.

  The stochastic-observable viewpoint develops the scale description further.
  In the updated manuscript of Bailleul, Chevyrev, and Gubinelli, observables
  are martingales indexed by resolution, and Wilson--It\<#00F4\> diffusions
  provide a candidate dynamics with local coefficients
  <cite|BailleulChevyrevGubinelli2026>. A conditional expectation of a
  terminal nonlinear force does not automatically satisfy the required
  locality: it gives an approximate diffusion, whose local limit requires
  proof. The distinction, and examples of composite observables, are
  developed on the <notes-link|Wilson--Itô page|wilson-ito.tm>.

  <subsubsection|Fermionic fields>

  Euclidean fermionic correlations are represented by Grassmann fields with
  graded Gaussian expectations, rather than ordinary positive probability
  densities <cite|Osterwalder72|Osterwalder73II>. Stochastic quantisation
  therefore requires a compatible noncommutative stochastic calculus. Early
  work developed weak stochastic equations and studied time and volume limits
  with a fixed ultraviolet cutoff <cite|shcherbakovElementsStochasticAnalysis1993|shcherbakovElementsStochasticAnalysis1993a|shcherbakovElementsStochasticAnalysis1993b|ignatyukConvergenceStochasticQuantization1993|ignatyukConvergenceMethodStochastic1993>.

  Operator-algebraic formulations now provide Gaussian Grassmann variables,
  stochastic integration, and norms for analysing the dynamics
  <cite|AlbeverioBorasiDeVecchiGubinelli2020>. Localisation and
  noncommutative <math|L<rsup|p>> spaces address unbounded composite fields
  and mixed boson--fermion interactions <cite|ChandraHairerPeev2023|DeVecchiFrestaGordinaGubinelli2025>.
  An FBSDE construction treats weakly coupled subcritical fermionic theories
  <cite|DeVecchiFrestaGubinelli2025>. Duch's construction of the critical
  Gross--Neveu model uses the Polchinski flow directly and offers a related
  renormalisation perspective <cite|duchConstructionGrossNeveuModel2024>. The
  companion review distinguishes these results from the remaining problems of
  singular parabolic dynamics and strongly coupled mixed fields.

  <subsubsection|What the solution theories provide>

  Regularity structures, paracontrolled calculus, and flow equations organise
  the ultraviolet problem differently. Regularity structures combine a
  general local calculus with algebraic and probabilistic renormalisation
  <cite|Hairer2014|brunedAlgebraicRenormalisationRegularity2019|BCCH21|chandraAnalyticBPHZTheorem2016>;
  diagram-free methods provide another route to constructing the stochastic
  models <cite|linaresDiagramfreeApproachStochastic2021|hairerBPHZTheoremRegularity2024>.
  Paracontrolled methods fit naturally with PDE estimates and lattice
  approximations; higher-order versions extend their range
  <cite|bailleulHighOrderParacontrolled2019|martinParacontrolledDistributionsBravais2019>.
  Flow equations track effective random coefficients and their cumulants
  across scales, including equations throughout the subcritical regime
  <cite|duchFlowEquationApproach2022|chandraFlowApproachGeneralized2024>.

  None of these local theories alone supplies uniform large-field or
  infinite-volume control. The former needs a stabilising structure in the
  nonlinearity; the latter must accommodate large noise fluctuations far from
  the origin and possible dependence on boundary conditions. Weighted spaces,
  local estimates, and couplings connect the local calculus to these global
  questions. Further introductions are <cite|gubinelliPanoramaSingularSPDEs2018|corwin_recent_2019|mourratConstructionPhiDiagrams2017>.

  <subsubsection|Couplings and transport>

  Solving the linear and nonlinear equations with the same noise couples the
  Gaussian reference field to the interacting field. When a suitable solution
  map exists, the construction can be expressed as

  <\equation*>
    \<nu\>=\<Phi\><rsub|#>\<gamma\>,
  </equation*>

  where <math|\<gamma\>> is the law of the driving noise. This description
  can remain useful even when the interacting measure is singular with
  respect to the GFF. It turns questions about the measure into questions
  about the stability and regularity of the map <math|\<Phi\>>. Connections
  with Brownian transport, stochastic localisation, and multiscale functional
  inequalities are developed in <cite|mikulincerBrownianTransportMap2021|mikulincerLipschitzPropertiesTransportation2023|eldanAnalysisHighdimensionalDistributions2023|bauerschmidtStochasticDynamicsPolchinski2023>.

  <subsection|Extracting information from the dynamics>

  <label|reading-6>

  Constructing an invariant law is only one use of stochastic quantisation.
  Perturbing or coupling its equation can reveal integrability, dependence
  between distant regions, and asymptotic behaviour.

  <subsubsection|Integrability by tilting>

  Pathwise bounds give stretched exponential integrability for the quartic
  field <cite|MW20|GubinelliHofmanova2021>. Hairer and Steele obtained
  sharper bounds by studying tilted measures <cite|hairerPhiMeasureHas2022>.
  In finite-dimensional notation, the quantity to estimate is

  <html-attr|id|eq:tilt-bound|<html-tag|a|>>

  <\equation>
    Z<rsup|G>\<assign\><big|int>e<rsup|G<around*|(|\<varphi\>|)>>\<nu\><around*|(|\<mathd\>\<varphi\>|)>,
  </equation>

  Introduce

  <html-attr|id|eq:tilted-measure|<html-tag|a|>>

  <\equation>
    \<nu\><rsup|G><around*|(|\<mathd\>\<varphi\>|)>=<frac|e<rsup|G<around*|(|\<varphi\>|)>>\<nu\><around*|(|\<mathd\>\<varphi\>|)>|Z<rsup|G>>,
  </equation>

  and its Langevin dynamics

  <html-attr|id|eq:tilted-sde-rn|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t><wide|\<phi\>|~><around*|(|t|)>=\<nabla\>G<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>-
    \<nabla\>S<around*|(|<wide|\<phi\>|~><around*|(|t|)>|)>+2<rsup|1/2>\<xi\>.<space|2em>t\<geqslant\>0.
  </equation>

  If the extra drift is controlled by the dissipative part of the equation
  and creates no new ultraviolet problem, estimates for the tilted process
  bound <math|<big|int>G\<mathd\>\<nu\><rsup|G>>. Jensen's inequality then
  gives

  <\equation*>
    Z<rsup|G>\<leqslant\>exp<around*|(|<big|int>G\<mathd\>\<nu\><rsup|G>|)>.
  </equation*>

  For continuum fields this argument is carried out with regularised or
  truncated tilts and uniform bounds, so normalisability is obtained as a
  conclusion rather than assumed at the outset.

  <subsubsection|Decay of correlations>

  There are two useful ways to compare observables in distant regions.
  Malliavin differentiation measures the response of the solution to a change
  in the noise, following an idea of Parisi
  <cite|parisi_correlation_1981|nualartMalliavinCalculusRelated1995>.
  Funaki's coupling method instead compares solutions driven by noises that
  agree locally and are independent elsewhere
  <cite|funakiReversibleMeasuresMultidimensional1991>.

  <sf-slide-figure|<sf-accessible-image|Funaki coupling: a change of measure
  on the noise relates solutions of the stochastic equation and the tilted
  field law. The formulas are explained in the surrounding
  text.|<image|../../resources/funaki-coupling-diagram.svg|42em|||>><sf-slide-caption|Funaki
  coupling: the regions <math|A<rsub|1>> and <math|A<rsub|2>> lie inside
  <math|B<rsub|1>> and <math|B<rsub|2>>, separated by a distance <math|d>.>>

  Choose independent noises <math|\<xi\><rsub|1>,\<xi\><rsub|2>> that agree
  with a common noise <math|\<xi\>> on the disjoint regions
  <math|B<rsub|1>,B<rsub|2>>, respectively. Let
  <math|\<varphi\>=\<Phi\>(\<xi\>)> and <math|\<varphi\><rsub|i>=\<Phi\>(\<xi\><rsub|i>)>.
  For an elliptic equation with suitable coercivity, the difference inside
  <math|A<rsub|i>> is small because it is driven only through the distant
  boundary of <math|B<rsub|i>>. If this influence decays exponentially and
  the relevant moments are controlled, local observables satisfy

  <\equation*>
    \|Cov(O<rsub|1>(\<varphi\>),O<rsub|2>(\<varphi\>))\|\<lesssim\>e<rsup|-\<mu\>d>.
  </equation*>

  The independent copies have zero cross-covariance; the estimate follows by
  controlling the error of replacing each observable by its copy. Gubinelli,
  Hofmanov\<#00E1\>, and Rana compare the Malliavin and coupling arguments
  for the exponential field <cite|GubinelliHofmanovaRana2024>. For
  renormalised polynomial interactions, loss of convexity makes the required
  stability estimates harder. Multiscale convexity and probabilistic mixing
  estimates can compensate in suitable regimes
  <cite|bauerschmidtLogSobolevInequality2021|tsatsoulisSpectralGapStochastic2018>.

  <subsubsection|Asymptotics, phase transitions, and extremes>

  Small-noise and low-temperature limits connect stochastic quantisation to
  large deviations. Variational and parabolic methods yield principles for
  the infinite-volume two-dimensional and finite-volume three-dimensional
  quartic measures <cite|BarashkovGubinelli2021|barashkovVariationalApproachGibbs2021|KloseMayorcas2024>.
  Finer low-temperature expansions and perturbation series require further
  control beyond the leading rate function
  <cite|gessLowTemperatureExpansion2024|shenSPDEApproachPerturbation2021>.

  Variational estimates also detect qualitative changes in the measure.
  Chandra, Gunaratnam, and Weber used them in the analysis of low-temperature
  phase transitions for <math|\<Phi\><rsup|4><rsub|3>>
  <cite|chandraPhaseTransitionsPhi2022>. For focusing interactions, related
  arguments distinguish normalisable regimes from those where the Gibbs
  weight is not integrable <cite|ohOptimalIntegrabilityThreshold2022|ohRemarkGibbsMeasures2024|tolomeoPhaseTransitionInvariant2023>.
  Scale couplings with the GFF have also been used to study the maximum of
  regularised sine--Gordon and quartic fields
  <cite|bauerschmidtMaximumCouplingSineGordon2022|barashkovMultiscaleCouplingMaximum2023>.

  <subsubsection|Composite fields>

  Local composite fields need not be ordinary random distributions. In three
  or more dimensions, sufficiently high Wick powers of the GFF fail to exist
  as spatial random distributions in the usual sense. White-noise analysis
  can instead interpret them as distributions on Gaussian probability space
  <cite|hidaWhiteNoiseInfinite2013>.

  For interacting fields, a Gaussian reference calculus may be unavailable.
  The renormalised cubic term in the <math|\<Phi\><rsup|4><rsub|3>>
  integration-by-parts identity is a concrete example
  <cite|albeverioRemarkIntegrationParts2006>. Gubinelli and Hofmanov\<#00E1\>
  used the dynamical coupling to define it as a functional acting on suitable
  test observables of the interacting field <cite|GubinelliHofmanova2021>.
  The scale-indexed observable language offers a broader setting for these
  questions; see the <notes-link|discussion of stochastic
  observables|wilson-ito.tm>.

  <subsection|Integration-by-parts identities>

  <label|reading-7>

  An integration-by-parts identity expresses the logarithmic derivative of a
  measure. For a finite-dimensional Gibbs law it reads

  <html-attr|id|eq:ibp-rn|<html-tag|a|>>

  <\equation>
    <big|int><rsub|\<bbb-R\><rsup|N>><around*|[|\<nabla\><rsub|\<varphi\>>F<around*|(|\<varphi\>|)>-\<nabla\><rsub|\<varphi\>>S<around*|(|\<varphi\>|)>F<around*|(|\<varphi\>|)>|]>\<nu\><around*|(|\<mathd\>\<varphi\>|)>=0,<space|2em>\<forall\>F\<in\>C<rsup|1><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>,
  </equation>

  The test function and the drift must be integrable; compactly supported
  smooth functions provide a simple admissible class. Applying the identity
  componentwise to <math|F=\<nabla\>G> and summing gives the stationary
  Fokker--Planck equation

  <html-attr|id|eq:fokker-planck-rn|<html-tag|a|>>

  <\equation*>
    <big|int><rsub|\<bbb-R\><rsup|N>><around*|[|-\<Delta\><rsub|\<varphi\>>G<around*|(|\<varphi\>|)>+\<nabla\><rsub|\<varphi\>>S<around*|(|\<varphi\>|)>\<cdot\>\<nabla\><rsub|\<varphi\>>G<around*|(|\<varphi\>|)>|]>\<nu\><around*|(|\<mathd\>\<varphi\>|)>=0,<space|2em>\<forall\>G\<in\>C<rsup|2><rsub|b><around*|(|\<bbb-R\><rsup|N>|)>.
  </equation*>

  The displayed operator is the negative of the Langevin generator
  <math|L=\<Delta\>-\<nabla\>S\<cdot\>\<nabla\>> for <math|A=Id>; its
  expectation vanishes at equilibrium. The finite-dimensional theory of
  equations for measures is well developed
  <cite|bogachevEllipticParabolicEquations2009>. In field theory, these
  identities connect Schwinger--Dyson equations, Dirichlet forms, and
  stochastic dynamics <cite|kirillovInfinitedimensionalAnalysisQuantum1994|kirillovReconstructionMeasuresTheir1995|albeverioStochasticDifferentialEquations1991>.

  The continuum difficulty is to define the renormalised drift and its action
  on test observables. Stochastic couplings make this possible for the
  three-dimensional quartic and two-dimensional exponential fields
  <cite|GubinelliHofmanova2021|DeVecchiGubinelliTurra2022>. For the
  exponential model, De Vecchi, Gubinelli, and Turra obtain a
  characterisation within a specified class of measures with a sufficiently
  regular coupling to the GFF. The choice of class matters: formal identities
  alone do not settle uniqueness among all possible infinite-volume states.
  Work relating pathwise dynamics to Dirichlet-form constructions addresses
  complementary notions of uniqueness and ergodicity
  <cite|zhu_dirichlet_2017|rocknerRestrictedMarkovUniqueness2017|rocknerErgodicityStochasticQuantization2017>.

  <subsection|Model panorama (May 2024 snapshot)>

  <label|reading-8>

  The following overview records the main model classes at the May 2024
  reference point. The companion review gives the later developments and more
  detailed statements of parameter ranges and hypotheses.

  <subsubsection|Two-dimensional non-polynomial fields>

  Beyond polynomial interactions, the main examples are sine--Gordon, with a
  trigonometric potential; the exponential or H\<#00F8\>egh--Krohn field; and
  sinh--Gordon, whose symmetric interaction potential is proportional to
  <math|cosh(\<beta\>\<varphi\>)> and whose drift involves
  <math|sinh(\<beta\>\<varphi\>)>. Liouville theory also uses exponential
  interactions, together with geometric and zero-mode terms. These models
  share Gaussian-chaos ingredients but have different equilibrium and
  geometric structures.

  For exponential and sinh--Gordon interactions, renormalisation preserves a
  useful convexity. Parabolic, elliptic, and FBSDE constructions exploit this
  in different parameter ranges <cite|HoshinoKawabiKusuoka2019|hoshinoStochasticQuantizationAssociated2023|albeverio2019elliptic|BarashkovGubinelli2021>.
  In the <math|L<rsup|2>> regime <math|\<beta\><rsup|2>\<less\>4\<pi\>>, the
  elliptic sinh--Gordon construction gives uniqueness, dimensional reduction,
  and correlation estimates <cite|barashkovEllipticStochasticQuantization2021>.

  For sine--Gordon, the local parabolic theory reaches the full subcritical
  range, but global control is harder <cite|hairerDynamicalSineGordonModel2016|chandraDynamicalSineGordonModel2018>.
  By May 2024, a priori estimates extended global solvability beyond the
  first threshold <math|\<beta\><rsup|2>=4\<pi\>> in a limited range
  <cite|chandraPrioriBounds2d2024>. The FBSDE construction reaches
  <math|\<beta\><rsup|2>\<less\>6\<pi\>> in infinite volume
  <cite|GubinelliMeyer2024>. Hyperbolic dynamics impose their own parameter
  restrictions <cite|ohInvariantGibbsDynamics2021|ohTwodimensionalHyperbolicStochastic2021>.

  <subsubsection|Gauge theories>

  For a compact Lie group <math|G>, a connection on a trivial bundle is
  represented by a Lie-algebra-valued one-form <math|A>. With the convention
  <math|\<mathd\><rsub|A>=\<mathd\>+A>, take the gauge action

  <\equation*>
    A<rsup|g>=gAg<rsup|-1>-(\<mathd\>g)g<rsup|-1>.
  </equation*>

  The curvature has components <math|F<rsub|ij>(A)=\<partial\><rsub|i>A<rsub|j>-\<partial\><rsub|j>A<rsub|i>+[A<rsub|i>,A<rsub|j>]>.
  For <math|S(A)=<frac|1|2><around*|\<\|\|\>|F(A)|\<\|\|\>><rsub|L<rsup|2>><rsup|2>>,
  the formal Yang--Mills measure is

  <html-attr|id|eq:ym-measure|<html-tag|a|>>

  <\equation>
    \<nu\><around*|(|\<mathd\>A|)>\<propto\>e<rsup|-S<around*|(|A|)>>\<mathd\>A
  </equation>

  and its Langevin equation, with the same noise normalisation as the scalar
  case, is

  <html-attr|id|eq:langevin|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>A<around*|(|t,x|)>=-\<mathd\><rsub|A><rsup|\<ast\>>F<around*|(|A<around*|(|t,x|)>|)>+2<rsup|1/2>\<xi\><around*|(|t,x|)>
  </equation>

  Gauge invariance creates directions along which the action does not confine
  the field, and the linearised equation is not strictly parabolic. A
  time-dependent gauge transformation <math|B=A<rsup|g>> gives

  <html-attr|id|eq:trick|<html-tag|a|>>

  <\equation>
    \<partial\><rsub|t>B<around*|(|t|)>=Ad<rsub|g<around*|(|t|)>><around*|(|\<partial\><rsub|t>A<around*|(|t|)>|)>-\<mathd\><rsub|B><around*|[|<around*|(|\<partial\><rsub|t>g|)>g<rsup|-1>|]>.
  </equation>

  Choosing the gauge evolution appropriately produces a parabolic equation.
  This is the Zwanziger--DeTurck method <cite|Zwanziger1981|chevyrevStochasticQuantizationYang2022>.
  Renormalisation must then be shown to respect gauge covariance in the
  continuum limit, so that the dynamics descends to gauge orbits.

  Rigorous local constructions were obtained for two-dimensional Abelian and
  non-Abelian systems and for three-dimensional Yang--Mills--Higgs
  <cite|Shen2018|ChandraChevyrevHairerShen2022|ChandraChevyrevHairerShen2024>.
  In two dimensions, Chevyrev and Shen identified the Yang--Mills invariant
  law and proved universality for several lattice actions
  <cite|ChevyrevShen2023>. Paracontrolled methods provide an alternative
  local construction, as well as global estimates for the Abelian Higgs
  system <cite|BringmannCao2023|bringmannGlobalWellposednessStochastic2024>.
  The corresponding three-dimensional large-field problem remained open at
  the reference date.

  <subsubsection|Large-N limits and geometric targets>

  For <math|O(N)>-invariant vector models, estimates uniform in the number of
  components connect stochastic quantisation to singular mean-field equations
  and limiting composite observables <cite|shenLargeLimitLinear2021|shenLargeLimitExpansion2023|shenNewDerivationFinite2024|Shen2022LargeNSurvey>.
  These internal-symmetry limits introduce a further parameter alongside the
  ultraviolet and spatial-volume cutoffs.

  For sigma models the field takes values in a manifold. The geometric
  stochastic heat equation in one spatial dimension demonstrates how
  coordinate covariance constrains renormalisation
  <cite|brunedGeometricStochasticHeat2022>. A natural equilibrium target is
  the manifold-valued Brownian loop measure
  <cite|anderssonFiniteDimensionalApproximations1999>. At the reference date,
  identifying that invariant law for the renormalised geometric dynamics
  remained a separate problem from local solvability.

  <subsubsection|Polymer measures>

  Symanzik's representations connect scalar fields with interacting Brownian
  paths and loops <cite|symanzik|janMarkovPathsLoops2011>. Self-intersection
  interactions create ultraviolet divergences: their renormalisation in two
  and three dimensions was developed by Varadhan, Westwater, and Bolthausen
  <cite|symanzik|bolthausenLargeDeviationsInteracting2002>. Dirichlet forms
  yield associated equilibrium dynamics <cite|albeverioStochasticQuantizationTwoDimensional1999|albeverioStochasticQuantizationThreedimensional2023>.
  Constructing the polymer measure directly from its stochastic equation
  would require a corresponding pathwise and global theory.

  <section|Companion literature review>

  <label|sq-annotated>

  The companion page follows these themes through individual papers,
  distinguishing their results, assumptions, and remaining questions.

  <notes-link|Open the annotated review of forty-four recent
  works|stochastic-quantisation-literature.tm>

  <new-page>

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|156>
    <bibitem*|1><bib-year-section|2026><label|bib-tolomeoPhaseTransitionInvariant2023>L.<nbsp>Tolomeo<localize|
    and >H.<nbsp>Weber. <newblock>Phase transition for invariant measures of
    the focusing Schrödinger equation. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 407:82, 2026.<newblock>
    <newblock><hlink|10.1007/s00220-026-05586-5|https://doi.org/10.1007/s00220-026-05586-5>

    <bibitem*|2><label|bib-BailleulChevyrevGubinelli2026>I.<nbsp>Bailleul,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Gubinelli. <newblock>Stochastic
    observables and Wilson--Itô diffusions. <newblock>Manuscript, 24 April
    2026, 2026.<newblock> <newblock>

    <bibitem*|3><bib-year-section|2025><label|bib-DeVecchiFrestaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta<localize|, and >M.<nbsp>Gubinelli. <newblock>A
    stochastic analysis of subcritical Euclidean fermionic field theories.
    <newblock><with|font-shape|italic|The Annals of Probability>, 53,
    2025.<newblock> <newblock><hlink|10.48550/arXiv.2210.15047|https://doi.org/10.48550/arXiv.2210.15047>

    <bibitem*|4><label|bib-DeVecchiFrestaGordinaGubinelli2025>F.<nbsp>C.<nbsp>De
    Vecchi, L.<nbsp>Fresta, M.<nbsp>Gordina<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Non-commutative <math|L<rsup|p>> spaces and
    grassmann stochastic analysis. <newblock><with|font-shape|italic|Probability
    Theory and Related Fields>, 2025.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.08497|https://doi.org/10.48550/arXiv.2305.08497>

    <bibitem*|5><bib-year-section|2024><label|bib-shenNewDerivationFinite2024>H.<nbsp>Shen,
    S.<nbsp>A.<nbsp>Smith<localize|, and >R.<nbsp>Zhu. <newblock>A new
    derivation of the finite <math|N> master loop equation for lattice
    Yang-Mills. <newblock>feb 2024.<newblock>
    <newblock><hlink|10.48550/arXiv.2202.00880|https://doi.org/10.48550/arXiv.2202.00880>

    <bibitem*|6><label|bib-ohRemarkGibbsMeasures2024>T.<nbsp>Oh,
    K.<nbsp>Seong<localize|, and >L.<nbsp>Tolomeo. <newblock>A remark on
    Gibbs measures with log-correlated Gaussian fields.
    <newblock><with|font-shape|italic|Forum of Mathematics, Sigma>, 12, jan
    2024. <newblock>Paper No. e50.<newblock>
    <newblock><hlink|10.1017/fms.2024.28|https://doi.org/10.1017/fms.2024.28>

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

    <bibitem*|18><bib-year-section|2023><label|bib-shenLargeLimitExpansion2023>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Large <math|n> limit
    and <math|1/N> expansion of invariant observables in
    <math|o<around|(|N|)>> linear <math|\<sigma\>>-model via SPDE.
    <newblock>jun 2023.<newblock> <newblock><hlink|10.48550/arXiv.2306.05166|https://doi.org/10.48550/arXiv.2306.05166>

    <bibitem*|19><label|bib-mikulincerLipschitzPropertiesTransportation2023>D.<nbsp>Mikulincer<localize|
    and >Y.<nbsp>Shenfeld. <newblock>On the Lipschitz Properties of
    Transportation Along Heat Flows. <newblock><localize|In >R.<nbsp>Eldan,
    B.<nbsp>Klartag, A.<nbsp>Litvak<localize|, and >E.<nbsp>Milman<localize|,
    editors>, <with|font-shape|italic|Geometric Aspects of Functional
    Analysis: Israel Seminar (GAFA) 2020-2022>, <localize|pages >269\U290.
    Springer International Publishing, Cham, 2023.<newblock>
    <newblock><hlink|10.1007/978-3-031-26300-2<rsub|<math|<with|font-family|rm|9>>>|https://doi.org/10.1007/978-3-031-26300-2<rsub|<math|<with|font-family|rm|9>>>>

    <bibitem*|20><label|bib-jagannathSimpleConstructionDynamical2023>A.<nbsp>Jagannath<localize|
    and >N.<nbsp>Perkowski. <newblock>A simple construction of the dynamical
    <math|\<Phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Transactions of the American
    Mathematical Society>, 376(03):1507\U1522, mar 2023.<newblock>
    <newblock><hlink|10.1090/tran/8724|https://doi.org/10.1090/tran/8724>

    <bibitem*|21><label|bib-hoshinoStochasticQuantizationAssociated2023>M.<nbsp>Hoshino,
    H.<nbsp>Kawabi<localize|, and >S.<nbsp>Kusuoka. <newblock>Stochastic
    quantization associated with the <math|exp
    <around|(|\<Phi\>|)><rsub|2>>-quantum field model driven by space-time
    white noise on the torus in the full L1 -regime.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    185(1-2):391\U447, feb 2023.<newblock>
    <newblock><hlink|10.1007/s00440-022-01126-z|https://doi.org/10.1007/s00440-022-01126-z>

    <bibitem*|22><label|bib-grazieschiDynamicalIsingKacModel2023>P.<nbsp>Grazieschi,
    K.<nbsp>Matetski<localize|, and >H.<nbsp>Weber. <newblock>The dynamical
    Ising-Kac model in 3D converges to <math|\<Phi\><rsup|4><rsub|3>>.
    <newblock>jul 2023.<newblock> <newblock><hlink|10.48550/arXiv.2303.10242|https://doi.org/10.48550/arXiv.2303.10242>

    <bibitem*|23><label|bib-eldanAnalysisHighdimensionalDistributions2023>R.<nbsp>Eldan.
    <newblock>Analysis of high-dimensional distributions using pathwise
    methods. <newblock><localize|In ><with|font-shape|italic|Proceedings ICM
    2022>, <localize|pages >4246\U4270. Dec 2023.<newblock>
    <newblock><hlink|10.4171/icm2022/61|https://doi.org/10.4171/icm2022/61>

    <bibitem*|24><label|bib-DuchGubinelliRinaldi2023>P.<nbsp>Duch,
    M.<nbsp>Gubinelli<localize|, and >P.<nbsp>Rinaldi. <newblock>Parabolic
    stochastic quantisation of the fractional <math|\<Phi\><rsup|4><rsub|3>>
    model in the full subcritical regime. <newblock>2023. <newblock>ArXiv
    version 4, 2025.<newblock> <newblock><hlink|10.48550/arXiv.2303.18112|https://doi.org/10.48550/arXiv.2303.18112>

    <bibitem*|25><label|bib-duchStochasticQuantizationTwodimensional2023>P.<nbsp>Duch,
    W.<nbsp>Dybalski<localize|, and >A.<nbsp>Jahandideh. <newblock>Stochastic
    quantization of two-dimensional <math|P<around|(|\<Phi\>|)>> Quantum
    Field Theory. <newblock>nov 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2311.04137|https://doi.org/10.48550/arXiv.2311.04137>

    <bibitem*|26><label|bib-ChevyrevShen2023>I.<nbsp>Chevyrev<localize| and
    >H.<nbsp>Shen. <newblock>Invariant measure and universality of the
    two-dimensional Yang--Mills langevin dynamic. <newblock>2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2302.12160|https://doi.org/10.48550/arXiv.2302.12160>

    <bibitem*|27><label|bib-chandraPrioriBoundsPhi2023>A.<nbsp>Chandra,
    A.<nbsp>Moinat<localize|, and >H.<nbsp>Weber. <newblock>A Priori Bounds
    for the <math|\<Phi\><rsup|4>> equation in the Full Sub-critical Regime.
    <newblock><with|font-shape|italic|Archive for Rational Mechanics and
    Analysis>, 247(3):48, may 2023.<newblock>
    <newblock><hlink|10.1007/s00205-023-01876-7|https://doi.org/10.1007/s00205-023-01876-7>

    <bibitem*|28><label|bib-ChandraHairerPeev2023>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >M.<nbsp>Peev. <newblock>A dynamical
    Yukawa<rsub|<math|2>> model. <newblock>2023. <newblock>Revised
    2024.<newblock> <newblock><hlink|10.48550/arXiv.2305.07388|https://doi.org/10.48550/arXiv.2305.07388>

    <bibitem*|29><label|bib-BringmannCao2023>B.<nbsp>Bringmann<localize| and
    >S.<nbsp>Cao. <newblock>A paracontrolled approach to the two-dimensional
    stochastic Yang--Mills equation. <newblock>2023. <newblock>Revised 2025;
    to appear in Memoirs of the AMS.<newblock>
    <newblock><hlink|10.48550/arXiv.2305.07197|https://doi.org/10.48550/arXiv.2305.07197>

    <bibitem*|30><label|bib-bauerschmidtStochasticDynamicsPolchinski2023>R.<nbsp>Bauerschmidt,
    T.<nbsp>Bodineau<localize|, and >B.<nbsp>Dagallier. <newblock>Stochastic
    dynamics and the Polchinski equation: an introduction.
    <newblock><with|font-shape|italic|ArXiv:2307.07619>, 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2307.07619|https://doi.org/10.48550/arXiv.2307.07619>

    <bibitem*|31><label|bib-barashkovMultiscaleCouplingMaximum2023>N.<nbsp>Barashkov,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >M.<nbsp>Hofstetter.
    <newblock>Multiscale coupling and the maximum of
    <math|P<around|(|\<varphi\>|)><rsub|2>> models on the torus.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 404(2):833\U882, 2023.<newblock>
    <newblock><hlink|10.1007/s00220-023-04850-2|https://doi.org/10.1007/s00220-023-04850-2>

    <bibitem*|32><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock><with|font-shape|italic|Probability
    and Mathematical Physics>, 4(4):761\U801, 2023.<newblock>
    <newblock><hlink|10.2140/pmp.2023.4.761|https://doi.org/10.2140/pmp.2023.4.761>

    <bibitem*|33><label|bib-bailleulPhiMeasuresCompact2023>I.<nbsp>Bailleul,
    N.<nbsp>V.<nbsp>Dang, L.<nbsp>Ferdinand<localize|, and
    >T.<nbsp>D.<nbsp>Tô. <newblock><math|\<Phi\><rsup|4><rsub|3>> measures on
    compact Riemannian <math|3>-manifolds. <newblock>jun 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2304.10185|https://doi.org/10.48550/arXiv.2304.10185>

    <bibitem*|34><label|bib-bailleulUniquenessPhiMeasures2023>I.<nbsp>Bailleul.
    <newblock>Uniqueness of the <math|\<Phi\><rsup|4><rsub|3>> measures on
    closed Riemannian <math|3>-manifolds.
    <newblock><with|font-shape|italic|ArXiv:2306.07616>, 2023.<newblock>
    <newblock>

    <bibitem*|35><label|bib-albeverioStochasticQuantizationThreedimensional2023>S.<nbsp>Albeverio,
    S.<nbsp>Kusuoka, S.<nbsp>Liang<localize|, and >M.<nbsp>Nakashima.
    <newblock>Stochastic quantization of the three-dimensional polymer
    measure via the Dirichlet form method. <newblock>nov 2023.<newblock>
    <newblock><hlink|10.48550/arXiv.2311.05797|https://doi.org/10.48550/arXiv.2311.05797>

    <bibitem*|36><bib-year-section|2022><label|bib-Shen2022LargeNSurvey>H.<nbsp>Shen.
    <newblock>A stochastic PDE approach to large <math|N> problems in quantum
    field theory: a survey. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2208.02381|https://doi.org/10.48550/arXiv.2208.02381>

    <bibitem*|37><label|bib-ohOptimalIntegrabilityThreshold2022>T.<nbsp>Oh,
    P.<nbsp>Sosoe<localize|, and >L.<nbsp>Tolomeo. <newblock>Optimal
    integrability threshold for Gibbs measures associated with focusing NLS
    on the torus. <newblock><with|font-shape|italic|Inventiones
    mathematicae>, 227(3):1323\U1429, mar 2022.<newblock>
    <newblock><hlink|10.1007/s00222-021-01080-y|https://doi.org/10.1007/s00222-021-01080-y>

    <bibitem*|38><label|bib-hairerPhiMeasureHas2022>M.<nbsp>Hairer<localize|
    and >R.<nbsp>Steele. <newblock>The <math|\<phi\><rsup|4><rsub|3>> measure
    has sub-gaussian tails. <newblock><with|font-shape|italic|Journal of
    Statistical Physics>, 186(3):38, feb 2022.<newblock>
    <newblock><hlink|10.1007/s10955-021-02866-3|https://doi.org/10.1007/s10955-021-02866-3>

    <bibitem*|39><label|bib-erhardWeakUniversalityDynamical2022>D.<nbsp>Erhard<localize|
    and >W.<nbsp>Xu. <newblock>Weak universality of dynamical
    <math|\<Phi\><rsup|4><rsub|3>>: polynomial potential and general
    smoothing mechanism. <newblock><with|font-shape|italic|Electronic Journal
    of Probability>, 27(none):1\U43, jan 2022.<newblock>
    <newblock><hlink|10.1214/22-EJP833|https://doi.org/10.1214/22-EJP833>

    <bibitem*|40><label|bib-duchRenormalizationSingularElliptic2022>P.<nbsp>Duch.
    <newblock>Renormalization of singular elliptic stochastic PDEs using flow
    equation. <newblock><with|font-shape|italic|ArXiv:2201.05031 [math-ph]>,
    jan 2022.<newblock> <newblock><hlink|10.48550/arXiv.2201.05031|https://doi.org/10.48550/arXiv.2201.05031>

    <bibitem*|41><label|bib-duchFlowEquationApproach2022>P.<nbsp>Duch.
    <newblock>Flow equation approach to singular stochastic PDEs.
    <newblock>apr 2022.<newblock> <newblock><hlink|10.48550/arXiv.2109.11380|https://doi.org/10.48550/arXiv.2109.11380>

    <bibitem*|42><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|43><label|bib-chevyrevStochasticQuantizationYang2022>I.<nbsp>Chevyrev.
    <newblock>Stochastic quantization of Yang--Mills.
    <newblock><with|font-shape|italic|Journal of Mathematical Physics>,
    63(9):91101, sep 2022.<newblock> <newblock><hlink|10.1063/5.0089431|https://doi.org/10.1063/5.0089431>

    <bibitem*|44><label|bib-chandraPhaseTransitionsPhi2022>A.<nbsp>Chandra,
    T.<nbsp>S.<nbsp>Gunaratnam<localize|, and >H.<nbsp>Weber. <newblock>Phase
    Transitions for <math|\<phi\><rsup|4><rsub|3>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 392(2):691\U782, jun 2022.<newblock>
    <newblock><hlink|10.1007/s00220-022-04353-6|https://doi.org/10.1007/s00220-022-04353-6>

    <bibitem*|45><label|bib-ChandraChevyrevHairerShen2022>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Langevin dynamic for the two-dimensional Yang--Mills measure.
    <newblock><with|font-shape|italic|Publications Mathématiques de l'IHÉS>,
    136:1\U147, 2022.<newblock> <newblock><hlink|10.1007/s10240-022-00132-0|https://doi.org/10.1007/s10240-022-00132-0>

    <bibitem*|46><label|bib-brunedGeometricStochasticHeat2022>Y.<nbsp>Bruned,
    F.<nbsp>Gabriel, M.<nbsp>Hairer<localize|, and >L.<nbsp>Zambotti.
    <newblock>Geometric stochastic heat equations.
    <newblock><with|font-shape|italic|Journal of the American Mathematical
    Society>, 35(1):1\U80, jan 2022.<newblock>
    <newblock><hlink|10.1090/jams/977|https://doi.org/10.1090/jams/977>

    <bibitem*|47><label|bib-bringmannInvariantGibbsMeasures2022>B.<nbsp>Bringmann,
    Y.<nbsp>Deng, A.<nbsp>R.<nbsp>Nahmod<localize|, and >H.<nbsp>Yue.
    <newblock>Invariant Gibbs measures for the three dimensional cubic
    nonlinear wave equation. <newblock>jun 2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2205.03893|https://doi.org/10.48550/arXiv.2205.03893>

    <bibitem*|48><label|bib-bauerschmidtMaximumCouplingSineGordon2022>R.<nbsp>Bauerschmidt<localize|
    and >M.<nbsp>Hofstetter. <newblock>Maximum and coupling of the
    sine-Gordon field. <newblock><with|font-shape|italic|Annals of
    Probability>, <localize|page >49, 2022.<newblock> <newblock>

    <bibitem*|49><label|bib-bauerschmidtLogSobolevInequalityVarphi2022>R.<nbsp>Bauerschmidt<localize|
    and >B.<nbsp>Dagallier. <newblock>Log-Sobolev inequality for the
    <math|\<phi\><rsup|4><rsub|2>> and <math|\<phi\><rsup|4><rsub|3>>
    measures. <newblock><with|font-shape|italic|ArXiv:2202.02295 [math-ph]>,
    feb 2022. <newblock>ArXiv: 2202.02295.<newblock>
    <newblock><slink|http://arxiv.org/abs/2202.02295>

    <bibitem*|50><label|bib-barashkovVariationalApproachGibbs2021>N.<nbsp>Barashkov.
    <newblock><with|font-shape|italic|A Variational Approach to Gibbs
    Measures on Function Spaces>. <newblock><localize|PhD thesis>, Rheinische
    Friedrich-Wilhelms-Universität Bonn, 2022.<newblock>
    <newblock><slink|https://hdl.handle.net/20.500.11811/9684>

    <bibitem*|51><label|bib-albeverioConstructionNonGaussianRotationinvariant2022>S.<nbsp>Albeverio<localize|
    and >S.<nbsp>Kusuoka. <newblock>Construction of a non-Gaussian and
    rotation-invariant <math|\<Phi\><rsup|4>>-measure and associated flow on
    <math|\<bbb-R\><rsup|3>> through stochastic quantization. <newblock>jul
    2022.<newblock> <newblock><hlink|10.48550/arXiv.2102.08040|https://doi.org/10.48550/arXiv.2102.08040>

    <bibitem*|52><bib-year-section|2021><label|bib-shenLargeLimitLinear2021>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Large <math|N> limit
    of the <math|O<around|(|N|)>> linear sigma model in 3D.
    <newblock><with|font-shape|italic|ArXiv:2102.02628 [math-ph]>, feb 2021.
    <newblock>ArXiv: 2102.02628.<newblock>
    <newblock><slink|http://arxiv.org/abs/2102.02628>

    <bibitem*|53><label|bib-shenSPDEApproachPerturbation2021>H.<nbsp>Shen,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>An SPDE approach to
    perturbation theory of <math|\<phi\><rsup|4><rsub|2>>: asymptoticity and
    short distance behavior. <newblock><with|font-shape|italic|ArXiv:2108.11312
    [math-ph]>, aug 2021. <newblock>ArXiv: 2108.11312.<newblock>
    <newblock><slink|http://arxiv.org/abs/2108.11312>

    <bibitem*|54><label|bib-ohTwodimensionalHyperbolicStochastic2021>T.<nbsp>Oh,
    T.<nbsp>Robert, P.<nbsp>Sosoe<localize|, and >Y.<nbsp>Wang. <newblock>On
    the two-dimensional hyperbolic stochastic sine-Gordon equation.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, 9(1):1\U32, mar 2021.<newblock>
    <newblock><hlink|10.1007/s40072-020-00165-8|https://doi.org/10.1007/s40072-020-00165-8>

    <bibitem*|55><label|bib-ohInvariantGibbsDynamics2021>T.<nbsp>Oh,
    T.<nbsp>Robert, P.<nbsp>Sosoe<localize|, and >Y.<nbsp>Wang.
    <newblock>Invariant Gibbs dynamics for the dynamical sine-Gordon model.
    <newblock><with|font-shape|italic|Proceedings of the Royal Society of
    Edinburgh Section A: Mathematics>, 151(5):1450\U1466, oct 2021.<newblock>
    <newblock><hlink|10.1017/prm.2020.68|https://doi.org/10.1017/prm.2020.68>

    <bibitem*|56><label|bib-mikulincerBrownianTransportMap2021>D.<nbsp>Mikulincer<localize|
    and >Y.<nbsp>Shenfeld. <newblock>The Brownian transport map.
    <newblock><with|font-shape|italic|ArXiv:2111.11521 [math]>, nov
    2021.<newblock> <newblock><hlink|10.48550/arXiv.2111.11521|https://doi.org/10.48550/arXiv.2111.11521>

    <bibitem*|57><label|bib-linaresDiagramfreeApproachStochastic2021>P.<nbsp>Linares,
    F.<nbsp>Otto, M.<nbsp>Tempelmayr<localize|, and >P.<nbsp>Tsatsoulis.
    <newblock>A diagram-free approach to the stochastic estimates in
    regularity structures. <newblock><with|font-shape|italic|ArXiv:2112.10739
    [math]>, dec 2021.<newblock> <newblock><hlink|10.48550/arXiv.2112.10739|https://doi.org/10.48550/arXiv.2112.10739>

    <bibitem*|58><label|bib-GubinelliHofmanova2021>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>A PDE construction of the Euclidean
    <math|\<Phi\><rsup|4><rsub|3>> quantum field theory.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 384:1\U75, 2021.<newblock> <newblock><hlink|10.1007/s00220-021-04022-0|https://doi.org/10.1007/s00220-021-04022-0>

    <bibitem*|59><label|bib-devecchiNoteSupersymmetryStochastic2021>F.<nbsp>C.<nbsp>De
    Vecchi<localize| and >M.<nbsp>Gubinelli. <newblock>A Note on
    Supersymmetry and Stochastic Differential Equations.
    <newblock><localize|In >S.<nbsp>Ugolini, M.<nbsp>Fuhrman,
    E.<nbsp>Mastrogiacomo, P.<nbsp>Morando<localize|, and
    >B.<nbsp>Rüdiger<localize|, editors>, <with|font-shape|italic|Geometry
    and Invariance in Stochastic Dynamics>, Springer Proceedings in
    Mathematics & Statistics, <localize|pages >71\U87. Cham, 2021. Springer
    International Publishing.<newblock> <newblock><hlink|10.1007/978-3-030-87432-2<rsub|5>|https://doi.org/10.1007/978-3-030-87432-2<rsub|5>>

    <bibitem*|60><label|bib-BCCH21>Y.<nbsp>Bruned, A.<nbsp>Chandra,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Hairer. <newblock>Renormalising
    SPDEs in regularity structures. <newblock><with|font-shape|italic|J. Eur.
    Math. Soc. (JEMS)>, 23(3):869\U947, 2021.<newblock>
    <newblock><hlink|10.4171/jems/1025|https://doi.org/10.4171/jems/1025>

    <bibitem*|61><label|bib-bauerschmidtLogSobolevInequality2021>R.<nbsp>Bauerschmidt<localize|
    and >T.<nbsp>Bodineau. <newblock>Log-Sobolev Inequality for the Continuum
    Sine-Gordon Model. <newblock><with|font-shape|italic|Communications on
    Pure and Applied Mathematics>, 74(10):2064\U2113, oct 2021.<newblock>
    <newblock><hlink|10.1002/cpa.21926|https://doi.org/10.1002/cpa.21926>

    <bibitem*|62><label|bib-barashkov2021phi43>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>The <math|\<phi\><rsup|4><rsub|3>>
    measure via Girsanov's theorem. <newblock><with|font-shape|italic|Electronic
    Journal of Probability>, 26:1\U29, 2021.<newblock>
    <newblock><hlink|10.1214/21-EJP635|https://doi.org/10.1214/21-EJP635>

    <bibitem*|63><label|bib-barashkovEllipticStochasticQuantization2021>N.<nbsp>Barashkov<localize|
    and >F.<nbsp>C.<nbsp>De Vecchi. <newblock>Elliptic stochastic
    quantization of Sinh-Gordon QFT. <newblock><with|font-shape|italic|ArXiv:2108.12664
    [math-ph]>, dec 2021. <newblock>ArXiv: 2108.12664.<newblock>
    <newblock><slink|http://arxiv.org/abs/2108.12664>

    <bibitem*|64><label|bib-albeverio2019elliptic>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>The elliptic stochastic quantization of some two dimensional
    Euclidean QFTs. <newblock><with|font-shape|italic|Annales de l'Institut
    Henri Poincaré, Probabilités et Statistiques>, 57(4):2372\U2414,
    2021.<newblock> <newblock><hlink|10.1214/20-AIHP1145|https://doi.org/10.1214/20-AIHP1145>

    <bibitem*|65><label|bib-AizenmanDuminilCopin2021>M.<nbsp>Aizenman<localize|
    and >H.<nbsp>Duminil-Copin. <newblock>Marginal triviality of the scaling
    limits of critical 4d Ising and <math|\<phi\><rsup|4><rsub|4>> models.
    <newblock><with|font-shape|italic|Annals of Mathematics>,
    194(1):163\U235, 2021.<newblock> <newblock><hlink|10.4007/annals.2021.194.1.3|https://doi.org/10.4007/annals.2021.194.1.3>

    <bibitem*|66><bib-year-section|2020><label|bib-MW20>A.<nbsp>Moinat<localize|
    and >H.<nbsp>Weber. <newblock>Space-time localisation for the dynamic
    <math|\<Phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Comm. Pure Appl. Math.>,
    73(12):2519\U2555, 2020.<newblock> <newblock><hlink|10.1002/cpa.21925|https://doi.org/10.1002/cpa.21925>

    <bibitem*|67><label|bib-GubinelliKochOhTolomeo2020>M.<nbsp>Gubinelli,
    H.<nbsp>Koch, T.<nbsp>Oh<localize|, and >L.<nbsp>Tolomeo.
    <newblock>Global dynamics for the two-dimensional stochastic nonlinear
    wave equations. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2005.10570|https://doi.org/10.48550/arXiv.2005.10570>

    <bibitem*|68><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>

    <bibitem*|69><label|bib-AlbeverioDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    F.<nbsp>C.<nbsp>De Vecchi<localize|, and >M.<nbsp>Gubinelli.
    <newblock>Elliptic stochastic quantization.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    48(4):1693\U1741, 2020.<newblock> <newblock><hlink|10.1214/19-AOP1404|https://doi.org/10.1214/19-AOP1404>

    <bibitem*|70><label|bib-AlbeverioBorasiDeVecchiGubinelli2020>S.<nbsp>Albeverio,
    L.<nbsp>Borasi, F.<nbsp>C.<nbsp>De Vecchi<localize|, and
    >M.<nbsp>Gubinelli. <newblock>Grassmannian stochastic analysis and the
    stochastic quantization of Euclidean fermions. <newblock>2020.<newblock>
    <newblock><hlink|10.48550/arXiv.2004.09637|https://doi.org/10.48550/arXiv.2004.09637>

    <bibitem*|71><bib-year-section|2019><label|bib-martinParacontrolledDistributionsBravais2019>J.<nbsp>Martin<localize|
    and >N.<nbsp>Perkowski. <newblock>Paracontrolled distributions on Bravais
    lattices and weak universality of the 2d parabolic Anderson model.
    <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincaré,
    Probabilités et Statistiques>, 55(4), nov 2019.<newblock>
    <newblock><hlink|10.1214/18-AIHP942|https://doi.org/10.1214/18-AIHP942>

    <bibitem*|72><label|bib-HoshinoKawabiKusuoka2019>M.<nbsp>Hoshino,
    H.<nbsp>Kawabi<localize|, and >S.<nbsp>Kusuoka. <newblock>Stochastic
    quantization associated with the <math|exp
    <around|(|\<Phi\>|)><rsub|2>>-Quantum field model driven by space\Utime
    white noise on the torus. <newblock>2019.<newblock>
    <newblock><hlink|10.48550/arXiv.1907.07921|https://doi.org/10.48550/arXiv.1907.07921>

    <bibitem*|73><label|bib-furlan2019weak>M.<nbsp>Furlan<localize| and
    >M.<nbsp>Gubinelli. <newblock>Weak universality for a class of 3d
    stochastic reaction\Udiffusion models.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    173(3-4):1099\U1164, 2019.<newblock> <newblock>

    <bibitem*|74><label|bib-corwin_recent_2019>I.<nbsp>Corwin<localize| and
    >H.<nbsp>Shen. <newblock>Some recent progress in singular stochastic
    partial differential equations. <newblock><with|font-shape|italic|Bulletin
    of the American Mathematical Society>, 57(3):409\U454, sep
    2019.<newblock> <newblock><hlink|10.1090/bull/1670|https://doi.org/10.1090/bull/1670>

    <bibitem*|75><label|bib-brunedAlgebraicRenormalisationRegularity2019>Y.<nbsp>Bruned,
    M.<nbsp>Hairer<localize|, and >L.<nbsp>Zambotti. <newblock>Algebraic
    renormalisation of regularity structures.
    <newblock><with|font-shape|italic|Inventiones mathematicae>,
    215(3):1039\U1156, mar 2019.<newblock>
    <newblock><hlink|10.1007/s00222-018-0841-x|https://doi.org/10.1007/s00222-018-0841-x>

    <bibitem*|76><label|bib-bailleulHighOrderParacontrolled2019>I.<nbsp>Bailleul<localize|
    and >F.<nbsp>Bernicot. <newblock>High order paracontrolled calculus.
    <newblock><with|font-shape|italic|Forum of Mathematics, Sigma>, 7,
    2019.<newblock> <newblock><hlink|10.1017/fms.2019.44|https://doi.org/10.1017/fms.2019.44>

    <bibitem*|77><bib-year-section|2018><label|bib-zhuWeakUniversalityDynamical2018>R.<nbsp>Zhu<localize|
    and >X.<nbsp>Zhu. <newblock>Weak universality of the dynamical
    <math|\<Phi\><rsup|4><rsub|3>> model on the whole space.
    <newblock><with|font-shape|italic|ArXiv:1811.01367 [math]>, nov
    2018.<newblock> <newblock><hlink|10.48550/arXiv.1811.01367|https://doi.org/10.48550/arXiv.1811.01367>

    <bibitem*|78><label|bib-zhu_dirichlet_2017>R.<nbsp>Zhu<localize| and
    >X.<nbsp>Zhu. <newblock>Dirichlet form associated with the
    <math|\<phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|Electronic Journal of Probability>,
    23(0), 2018. <newblock><hlink||Https://doi.org/10.1214/18-EJP207>10.1214/18-EJP207.<newblock>
    <newblock><hlink|10.1214/18-EJP207|https://doi.org/10.1214/18-EJP207>

    <bibitem*|79><label|bib-ZZ18>R.<nbsp>Zhu<localize| and >X.<nbsp>Zhu.
    <newblock>Lattice approximation to the dynamical
    <math|\<phi\><rsup|4><rsub|3>> model.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    46(1):397\U455, 2018. <newblock><hlink||Https://doi.org/10.1214/17-AOP1188>10.1214/17-AOP1188.<newblock>
    <newblock><hlink|10.1214/17-AOP1188|https://doi.org/10.1214/17-AOP1188>

    <bibitem*|80><label|bib-tsatsoulisSpectralGapStochastic2018>P.<nbsp>Tsatsoulis<localize|
    and >H.<nbsp>Weber. <newblock>Spectral gap for the stochastic
    quantization equation on the 2-dimensional torus.
    <newblock><with|font-shape|italic|Annales de l'Institut Henri Poincaré,
    Probabilités et Statistiques>, 54(3):1204\U1249, aug 2018.<newblock>
    <newblock><hlink|10.1214/17-AIHP837|https://doi.org/10.1214/17-AIHP837>

    <bibitem*|81><label|bib-shenGlauberDynamics2D2018>H.<nbsp>Shen<localize|
    and >H.<nbsp>Weber. <newblock>Glauber dynamics of 2D Kac-Blume-Capel
    model and their stochastic PDE limits.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    275(6):1321\U1367, 2018.<newblock> <newblock><hlink|10.1016/j.jfa.2017.12.014|https://doi.org/10.1016/j.jfa.2017.12.014>

    <bibitem*|82><label|bib-Shen2018>H.<nbsp>Shen. <newblock>Stochastic
    quantization of an Abelian gauge theory. <newblock>2018.<newblock>
    <newblock><hlink|10.48550/arXiv.1801.04596|https://doi.org/10.48550/arXiv.1801.04596>

    <bibitem*|83><label|bib-hairer_large_scale_2018>M.<nbsp>Hairer<localize|
    and >W.<nbsp>Xu. <newblock>Large-scale behavior of three-dimensional
    continuous phase coexistence models. <newblock><with|font-shape|italic|Communications
    on Pure and Applied Mathematics>, 71(4):688\U746, 2018.
    <newblock><hlink||Https://doi.org/10.1002/cpa.21738>10.1002/cpa.21738.<newblock>
    <newblock><hlink|10.1002/cpa.21738|https://doi.org/10.1002/cpa.21738>

    <bibitem*|84><label|bib-hairer_tightness_2018>M.<nbsp>Hairer<localize|
    and >M.<nbsp>Iberti. <newblock>Tightness of the Ising-Kac model on the
    two-dimensional torus. <newblock><with|font-shape|italic|Journal of
    Statistical Physics>, 171(4):632\U655, 2018.
    <newblock><hlink||Https://doi.org/10.1007/s10955-018-2033-x>10.1007/s10955-018-2033-x.<newblock>
    <newblock><hlink|10.1007/s10955-018-2033-x|https://doi.org/10.1007/s10955-018-2033-x>

    <bibitem*|85><label|bib-GubinelliKochOh2018>M.<nbsp>Gubinelli,
    H.<nbsp>Koch<localize|, and >T.<nbsp>Oh. <newblock>Renormalization of the
    two-dimensional stochastic nonlinear wave equations.
    <newblock><with|font-shape|italic|Transactions of the American
    Mathematical Society>, 370:7335\U7359, 2018.<newblock>
    <newblock><hlink|10.1090/tran/7452|https://doi.org/10.1090/tran/7452>

    <bibitem*|86><label|bib-GubinelliHofmanova2018>M.<nbsp>Gubinelli<localize|
    and >M.<nbsp>Hofmanová. <newblock>Global solutions to elliptic and
    parabolic <math|\<Phi\><rsup|4>> models in Euclidean space.
    <newblock>2018.<newblock> <newblock><hlink|10.48550/arXiv.1804.11253|https://doi.org/10.48550/arXiv.1804.11253>

    <bibitem*|87><label|bib-gubinelliPanoramaSingularSPDEs2018>M.<nbsp>Gubinelli.
    <newblock>A panorama of singular SPDEs. <newblock><localize|In
    ><with|font-shape|italic|Proc. Int. Cong. of Math>,
    <localize|volume><nbsp>2, <localize|pages >2277\U2304. 2018.<newblock>
    <newblock>

    <bibitem*|88><label|bib-chandraDynamicalSineGordonModel2018>A.<nbsp>Chandra,
    M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen. <newblock>The dynamical
    sine-Gordon model in the full subcritical regime.
    <newblock><with|font-shape|italic|ArXiv:1808.02594 [math-ph]>, aug
    2018.<newblock> <newblock><hlink|10.48550/arXiv.1808.02594|https://doi.org/10.48550/arXiv.1808.02594>

    <bibitem*|89><bib-year-section|2017><label|bib-shenWeakUniversalityDynamical2017>H.<nbsp>Shen<localize|
    and >W.<nbsp>Xu. <newblock>Weak universality of dynamical
    <math|\<Phi\><rsup|4><rsub|3>> : non-Gaussian noise.
    <newblock><with|font-shape|italic|Stochastics and Partial Differential
    Equations: Analysis and Computations>, oct 2017.<newblock>
    <newblock><hlink|10.1007/s40072-017-0107-4|https://doi.org/10.1007/s40072-017-0107-4>

    <bibitem*|90><label|bib-rocknerRestrictedMarkovUniqueness2017>M.<nbsp>Röckner,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Restricted Markov
    uniqueness for the stochastic quantization of
    <math|p<around|(|\<Phi\>|)><rsub|2>> and its applications.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    272(10):4263\U4303, 2017.<newblock> <newblock><hlink|10.1016/j.jfa.2017.01.023|https://doi.org/10.1016/j.jfa.2017.01.023>

    <bibitem*|91><label|bib-rocknerErgodicityStochasticQuantization2017>M.<nbsp>Röckner,
    R.<nbsp>Zhu<localize|, and >X.<nbsp>Zhu. <newblock>Ergodicity for the
    stochastic quantization problems on the 2D-torus.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 352(3):1061\U1090, 2017.<newblock>
    <newblock><hlink|10.1007/s00220-017-2865-2|https://doi.org/10.1007/s00220-017-2865-2>

    <bibitem*|92><label|bib-mourratConstructionPhiDiagrams2017>J.-C.<nbsp>Mourrat,
    H.<nbsp>Weber<localize|, and >W.<nbsp>Xu. <newblock>Construction of
    <math|\<Phi\><rsup|4><rsub|3>> diagrams for pedestrians.
    <newblock><localize|In ><with|font-shape|italic|From Particle Systems to
    Partial Differential Equations>, <localize|volume> 209<localize| of
    ><with|font-shape|italic|Springer Proc. Math. Stat.>, <localize|pages
    >1\U46. Springer, Cham, 2017.<newblock> <newblock>

    <bibitem*|93><label|bib-MourratWeber2017>J.-C.<nbsp>Mourrat<localize| and
    >H.<nbsp>Weber. <newblock>The dynamic <math|\<Phi\><rsup|4><rsub|3>>
    model comes down from infinity. <newblock><with|font-shape|italic|Communications
    in Mathematical Physics>, 356:673\U753, 2017.<newblock>
    <newblock><hlink|10.1007/s00220-017-2997-4|https://doi.org/10.1007/s00220-017-2997-4>

    <bibitem*|94><label|bib-mourrat_convergence_2017>J.-C.<nbsp>Mourrat<localize|
    and >H.<nbsp>Weber. <newblock>Convergence of the two-dimensional dynamic
    Ising-Kac model to <math|\<phi\><rsup|4><rsub|2>>.
    <newblock><with|font-shape|italic|Communications on Pure and Applied
    Mathematics>, 70(4):717\U812, 2017. <newblock><hlink||Https://doi.org/10.1002/cpa.21655>10.1002/cpa.21655.<newblock>
    <newblock><hlink|10.1002/cpa.21655|https://doi.org/10.1002/cpa.21655>

    <bibitem*|95><label|bib-MW17>J.-C.<nbsp>Mourrat<localize| and
    >H.<nbsp>Weber. <newblock>Global well-posedness of the dynamic
    <math|\<Phi\><rsup|4>> model in the plane.
    <newblock><with|font-shape|italic|The Annals of Probability>,
    45(4):2398\U2476, 2017. <newblock><hlink||Https://doi.org/10.1214/16-AOP1116>10.1214/16-AOP1116.<newblock>
    <newblock><hlink|10.1214/16-AOP1116|https://doi.org/10.1214/16-AOP1116>

    <bibitem*|96><label|bib-AlbeverioKusuoka2017>S.<nbsp>Albeverio<localize|
    and >S.<nbsp>Kusuoka. <newblock>The invariant measure and the flow
    associated to the <math|\<Phi\><rsup|4><rsub|3>>-Quantum field model.
    <newblock>2017.<newblock> <newblock><hlink|10.48550/arXiv.1711.07108|https://doi.org/10.48550/arXiv.1711.07108>

    <bibitem*|97><bib-year-section|2016><label|bib-Kupiainen_16>A.<nbsp>Kupiainen.
    <newblock>Renormalization Group and Stochastic PDEs.
    <newblock><with|font-shape|italic|Annales Henri Poincaré>,
    17(3):497\U535, 2016. <newblock><hlink||Https://doi.org/10.1007/s00023-015-0408-y>10.1007/s00023-015-0408-y.<newblock>
    <newblock><hlink|10.1007/s00023-015-0408-y|https://doi.org/10.1007/s00023-015-0408-y>

    <bibitem*|98><label|bib-hairerDynamicalSineGordonModel2016>M.<nbsp>Hairer<localize|
    and >H.<nbsp>Shen. <newblock>The dynamical sine-Gordon model.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 341(3):933\U989, 2016.<newblock>
    <newblock><hlink|10.1007/s00220-015-2525-3|https://doi.org/10.1007/s00220-015-2525-3>

    <bibitem*|99><label|bib-hairer_regularity_2016>M.<nbsp>Hairer.
    <newblock>Regularity structures and the dynamical
    <math|\<phi\><rsup|4><rsub|3>> model. <newblock><localize|In
    ><with|font-shape|italic|Current developments in mathematics 2014>,
    <localize|pages >1\U49. Int. Press, Somerville, MA, 2016.
    <newblock><hlink||Https://mathscinet.ams.org/mathscinet-getitem?mr=3468250>MR3468250.<newblock>
    <newblock>

    <bibitem*|100><label|bib-chandraAnalyticBPHZTheorem2016>A.<nbsp>Chandra<localize|
    and >M.<nbsp>Hairer. <newblock>An analytic BPHZ theorem for regularity
    structures. <newblock><with|font-shape|italic|ArXiv:1612.08138
    [math-ph]>, dec 2016.<newblock> <newblock><hlink|10.48550/arXiv.1612.08138|https://doi.org/10.48550/arXiv.1612.08138>

    <bibitem*|101><bib-year-section|2015><label|bib-jaffe_stochastic_2015>A.<nbsp>Jaffe.
    <newblock>Stochastic quantization, reflection positivity, and quantum
    fields. <newblock><with|font-shape|italic|Journal of Statistical
    Physics>, 161(1):1\U15, 2015. <newblock><hlink||Https://doi.org/10.1007/s10955-015-1320-z>10.1007/s10955-015-1320-z.<newblock>
    <newblock><hlink|10.1007/s10955-015-1320-z|https://doi.org/10.1007/s10955-015-1320-z>

    <bibitem*|102><label|bib-GubinelliImkellerPerkowski2015>M.<nbsp>Gubinelli,
    P.<nbsp>Imkeller<localize|, and >N.<nbsp>Perkowski.
    <newblock>Paracontrolled distributions and singular PDEs.
    <newblock><with|font-shape|italic|Forum of Mathematics, Pi>, 3, 2015.
    <newblock>Article e6.<newblock> <newblock><hlink|10.1017/fmp.2015.2|https://doi.org/10.1017/fmp.2015.2>

    <bibitem*|103><bib-year-section|2014><label|bib-Hairer2014>M.<nbsp>Hairer.
    <newblock>A theory of regularity structures.
    <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    198:269\U504, 2014.<newblock> <newblock><hlink|10.1007/s00222-014-0505-4|https://doi.org/10.1007/s00222-014-0505-4>

    <bibitem*|104><label|bib-Friz2014>P.<nbsp>Friz<localize| and
    >M.<nbsp>Hairer. <newblock><with|font-shape|italic|A Course on Rough
    Paths>. <newblock>Springer, 2014.<newblock> <newblock>

    <bibitem*|105><bib-year-section|2013><label|bib-hidaWhiteNoiseInfinite2013>T.<nbsp>Hida,
    H.-H.<nbsp>Kuo, J.<nbsp>Potthoff<localize|, and >W.<nbsp>Streit.
    <newblock><with|font-shape|italic|White Noise: An Infinite Dimensional
    Calculus>. <newblock>Springer Science & Business Media, jun
    2013.<newblock> <newblock>

    <bibitem*|106><label|bib-CatellierChouk2013>R.<nbsp>Catellier<localize|
    and >K.<nbsp>Chouk. <newblock>Paracontrolled distributions and the
    3-dimensional stochastic quantization equation. <newblock>2013.<newblock>
    <newblock><hlink|10.48550/arXiv.1310.6869|https://doi.org/10.48550/arXiv.1310.6869>

    <bibitem*|107><bib-year-section|2011><label|bib-janMarkovPathsLoops2011>Y.<nbsp>L.<nbsp>Jan.
    <newblock><with|font-shape|italic|Markov Paths, Loops and Fields: École
    d'Été de Probabilités de Saint-Flour XXXVIII (2008)>. <newblock>Springer,
    Heidelberg; New York, 2011th edition<localize| edition>, jul
    2011.<newblock> <newblock>

    <bibitem*|108><bib-year-section|2009><label|bib-bogachevEllipticParabolicEquations2009>V.<nbsp>I.<nbsp>Bogachev,
    N.<nbsp>V.<nbsp>Krylov<localize|, and >M.<nbsp>Röckner.
    <newblock>Elliptic and parabolic equations for measures.
    <newblock><with|font-shape|italic|Russian Mathematical Surveys>,
    64(6):973\U1078, dec 2009.<newblock> <newblock><hlink|10.1070/RM2009v064n06ABEH004652|https://doi.org/10.1070/RM2009v064n06ABEH004652>

    <bibitem*|109><bib-year-section|2008><label|bib-da_prato_stochastic_2008>G.<nbsp>Da
    Prato<localize| and >J.<nbsp>Zabczyk.
    <newblock><with|font-shape|italic|Stochastic Equations in Infinite
    Dimensions>. <newblock>Cambridge University Press, 2008.
    <newblock><hlink||Https://mathscinet.ams.org/mathscinet-getitem?mr=3236753>MR3236753.<newblock>
    <newblock>

    <bibitem*|110><bib-year-section|2006><label|bib-albeverioRemarkIntegrationParts2006>S.<nbsp>Albeverio,
    S.<nbsp>Liang<localize|, and >B.<nbsp>Zegarlinski. <newblock>Remark on
    the integration by parts formula for the
    <math|\<phi\><rsup|4><rsub|3>>-quantum field model.
    <newblock><with|font-shape|italic|Infinite Dimensional Analysis, Quantum
    Probability and Related Topics>, 9(1):149\U154, 2006.<newblock>
    <newblock><hlink|10.1142/S0219025706002275|https://doi.org/10.1142/S0219025706002275>

    <bibitem*|111><bib-year-section|2003><label|bib-DaPratoDebussche2003>G.<nbsp>Da
    Prato<localize| and >A.<nbsp>Debussche. <newblock>Strong solutions to the
    stochastic quantization equations. <newblock><with|font-shape|italic|The
    Annals of Probability>, 31(4):1900\U1916, 2003.<newblock>
    <newblock><hlink|10.1214/aop/1068646370|https://doi.org/10.1214/aop/1068646370>

    <bibitem*|112><bib-year-section|2002><label|bib-bolthausenLargeDeviationsInteracting2002>E.<nbsp>Bolthausen.
    <newblock>Large deviations and interacting random walks.
    <newblock><localize|In ><with|font-shape|italic|Lectures on Probability
    Theory and Statistics (Saint-Flour, 1999)>, <localize|volume>
    1781<localize| of ><with|font-shape|italic|Lecture Notes in Math.>,
    <localize|pages >1\U124. Springer, Berlin, 2002.<newblock> <newblock>

    <bibitem*|113><label|bib-albeverioMapsEllipticSPDEs2002>S.<nbsp>Albeverio<localize|
    and >M.<nbsp>W.<nbsp>Yoshida. <newblock><math|H>-<math|C<rsup|1>> maps
    and elliptic SPDEs with polynomial and exponential perturbations of
    Nelson's Euclidean free field. <newblock><with|font-shape|italic|Journal
    of Functional Analysis>, 196(2):265\U322, 2002.<newblock>
    <newblock><hlink|10.1016/S0022-1236(02)00008-3|https://doi.org/10.1016/S0022-1236(02)00008-3>

    <bibitem*|114><bib-year-section|2000><label|bib-wuUniquenessNelsonDiffusions2000>L.<nbsp>Wu.
    <newblock>Uniqueness of Nelson's Diffusions II: Infinite Dimensional
    Setting and Applications. <newblock><with|font-shape|italic|Potential
    Analysis>, 13(3):269\U301, nov 2000.<newblock>
    <newblock><hlink|10.1023/A:1008707703191|https://doi.org/10.1023/A:1008707703191>

    <bibitem*|115><bib-year-section|1999><label|bib-limingUniquenessNelsonsDiffusions1999>W.<nbsp>Liming.
    <newblock>Uniqueness of Nelsons diffusions.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    114(4):549\U585, jul 1999.<newblock> <newblock><hlink|10.1007/s004400050234|https://doi.org/10.1007/s004400050234>

    <bibitem*|116><label|bib-anderssonFiniteDimensionalApproximations1999>L.<nbsp>Andersson<localize|
    and >B.<nbsp>K.<nbsp>Driver. <newblock>Finite Dimensional Approximations
    to Wiener Measure and Path Integral Formulas on Manifolds.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    165(2):430\U498, jul 1999.<newblock> <newblock><hlink|10.1006/jfan.1999.3413|https://doi.org/10.1006/jfan.1999.3413>

    <bibitem*|117><label|bib-albeverioStochasticQuantizationTwoDimensional1999>S.<nbsp>Albeverio,
    Y.-Z.<nbsp>Hu, M.<nbsp>Röckner<localize|, and >X.<nbsp>Y.<nbsp>Zhou.
    <newblock>Stochastic Quantization of the Two-Dimensional Polymer Measure.
    <newblock><with|font-shape|italic|Applied Mathematics and Optimization>,
    40(3):341\U354, dec 1999.<newblock> <newblock><hlink|10.1007/s002459900129|https://doi.org/10.1007/s002459900129>

    <bibitem*|118><bib-year-section|1998><label|bib-BoueDupuis1998>M.<nbsp>Boué<localize|
    and >P.<nbsp>Dupuis. <newblock>A variational representation for certain
    functionals of Brownian motion. <newblock><with|font-shape|italic|The
    Annals of Probability>, 26(4):1641\U1659, 1998.<newblock>
    <newblock><hlink|10.1214/aop/1022855876|https://doi.org/10.1214/aop/1022855876>

    <bibitem*|119><bib-year-section|1996><label|bib-bourgainInvariantMeasuresDdefocusing1996>J.<nbsp>Bourgain.
    <newblock>Invariant measures for the 2d-defocusing nonlinear Schrödinger
    equation. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 176(2):421\U445, 1996.<newblock> <newblock>

    <bibitem*|120><bib-year-section|1995><label|bib-nualartMalliavinCalculusRelated1995>D.<nbsp>Nualart.
    <newblock><with|font-shape|italic|The Malliavin Calculus and Related
    Topics>. <newblock>Springer, New York, 1 edition<localize| edition>, may
    1995.<newblock> <newblock>

    <bibitem*|121><label|bib-mckeanStatisticalMechanicsNonlinear1995>H.<nbsp>McKean.
    <newblock>Statistical mechanics of nonlinear wave equations. IV. Cubic
    Schrödinger. <newblock><with|font-shape|italic|Comm. Math. Phys.>,
    168(3):479\U491, 1995.<newblock> <newblock>

    <bibitem*|122><label|bib-mckeanErratumStatisticalMechanics1995>H.<nbsp>McKean.
    <newblock>Erratum: Statistical mechanics of nonlinear wave equations. IV.
    Cubic Schrödinger. <newblock><with|font-shape|italic|Comm. Math. Phys.>,
    173(3):675, 1995.<newblock> <newblock>

    <bibitem*|123><label|bib-kirillovReconstructionMeasuresTheir1995>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>On the reconstruction of measures from their logarithmic
    derivatives. <newblock><with|font-shape|italic|Izvestiya: Mathematics>,
    59(1):121\U139, feb 1995.<newblock> <newblock><hlink|10.1070/IM1995v059n01ABEH000005|https://doi.org/10.1070/IM1995v059n01ABEH000005>

    <bibitem*|124><bib-year-section|1994><label|bib-kirillovInfinitedimensionalAnalysisQuantum1994>A.<nbsp>I.<nbsp>Kirillov.
    <newblock>Infinite-dimensional analysis and quantum theory as
    semimartingale calculus. <newblock><with|font-shape|italic|Russian
    Mathematical Surveys>, 49(3):43\U95, jun 1994.<newblock>
    <newblock><hlink|10.1070/RM1994v049n03ABEH002257|https://doi.org/10.1070/RM1994v049n03ABEH002257>

    <bibitem*|125><bib-year-section|1993><label|bib-shcherbakovElementsStochasticAnalysis1993b>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. III. Correlation functions.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    97(3):1323\U1332, dec 1993. <newblock><hlink||Https://doi.org/10.1007/BF01015761>10.1007/BF01015761.<newblock>
    <newblock><hlink|10.1007/BF01015761|https://doi.org/10.1007/BF01015761>

    <bibitem*|126><label|bib-shcherbakovElementsStochasticAnalysis1993a>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. II. Stochastic partial differential equations for Grassmann
    processes. <newblock><with|font-shape|italic|Theoretical and Mathematical
    Physics>, 97(2):1229\U1235, nov 1993.
    <newblock><hlink||Https://doi.org/10.1007/BF01016868>10.1007/BF01016868.<newblock>
    <newblock><hlink|10.1007/BF01016868|https://doi.org/10.1007/BF01016868>

    <bibitem*|127><label|bib-shcherbakovElementsStochasticAnalysis1993>V.<nbsp>V.<nbsp>Shcherbakov.
    <newblock>Elements of stochastic analysis for the case of Grassmann
    variables. I. Grassmann stochastic integrals and random processes.
    <newblock><with|font-shape|italic|Theoretical and Mathematical Physics>,
    96(1):792\U800, jul 1993. <newblock><hlink||Https://doi.org/10.1007/BF01074107>10.1007/BF01074107.<newblock>
    <newblock><hlink|10.1007/BF01074107|https://doi.org/10.1007/BF01074107>

    <bibitem*|128><label|bib-ignatyukConvergenceMethodStochastic1993>I.<nbsp>A.<nbsp>Ignatyuk,
    V.<nbsp>A.<nbsp>Malyshev<localize|, and >V.<nbsp>Sidoravi£ius.
    <newblock>Convergence of a Method of the Stochastic Quantization II.
    <newblock><with|font-shape|italic|Theory of Probability & Its
    Applications>, 37(4):599\U620, jan 1993.
    <newblock><hlink||Https://doi.org/10.1137/1137117>10.1137/1137117.<newblock>
    <newblock><hlink|10.1137/1137117|https://doi.org/10.1137/1137117>

    <bibitem*|129><label|bib-ignatyukConvergenceStochasticQuantization1993>I.<nbsp>A.<nbsp>Ignatyuk,
    V.<nbsp>A.<nbsp>Malyshev<localize|, and >V.<nbsp>Sidoravichius.
    <newblock>Convergence of the Stochastic Quantization Method I.
    <newblock><with|font-shape|italic|Theory of Probability & Its
    Applications>, 37(2):209\U221, jan 1993.<newblock>
    <newblock><hlink|10.1137/1137054|https://doi.org/10.1137/1137054>

    <bibitem*|130><label|bib-bertiniStochasticQuantizationStochastic1993>L.<nbsp>Bertini,
    G.<nbsp>Jona-Lasinio<localize|, and >C.<nbsp>Parrinello.
    <newblock>Stochastic Quantization, Stochastic Calculus and Path
    Integrals: Selected Topics. <newblock><with|font-shape|italic|Progress of
    Theoretical Physics Supplement>, 111:83\U113, jan 1993.<newblock>
    <newblock><hlink|10.1143/PTPS.111.83|https://doi.org/10.1143/PTPS.111.83>

    <bibitem*|131><bib-year-section|1991><label|bib-Rivasseau_book>V.<nbsp>Rivasseau.
    <newblock><with|font-shape|italic|From perturbative to constructive
    renormalization>. <newblock>Princeton Series in Physics. Princeton
    University Press, 1991.<newblock> <newblock>

    <bibitem*|132><label|bib-funakiReversibleMeasuresMultidimensional1991>T.<nbsp>Funaki.
    <newblock>The reversible measures of multi-dimensional Ginzburg-Landau
    type continuum model. <newblock><with|font-shape|italic|Osaka Journal of
    Mathematics>, 28(3):463\U494, jan 1991.<newblock> <newblock>

    <bibitem*|133><label|bib-albeverioStochasticDifferentialEquations1991>S.<nbsp>Albeverio<localize|
    and >M.<nbsp>Röckner. <newblock>Stochastic differential equations in
    infinite dimensions: solutions via Dirichlet forms.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    89(3):347\U386, 1991.<newblock> <newblock><hlink|10.1007/BF01198791|https://doi.org/10.1007/BF01198791>

    <bibitem*|134><bib-year-section|1990><label|bib-jona-lasinioLargeDeviationEstimates1990>G.<nbsp>Jona-Lasinio<localize|
    and >P.<nbsp>K.<nbsp>Mitter. <newblock>Large deviation estimates in the
    stochastic quantization of <math|\<phi\><rsup|4><rsub|2>>.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 130(1):111\U121, may 1990.<newblock>
    <newblock><hlink|10.1007/BF02099877|https://doi.org/10.1007/BF02099877>

    <bibitem*|135><bib-year-section|1988><label|bib-damgaardStochasticQuantization1988>P.<nbsp>H.<nbsp>Damgaard<localize|
    and >H.<nbsp>Hüffel. <newblock><with|font-shape|italic|Stochastic
    Quantization>. <newblock>World Scientific, 1988.<newblock> <newblock>

    <bibitem*|136><label|bib-borkarStochasticQuantizationField1988>V.<nbsp>S.<nbsp>Borkar,
    R.<nbsp>T.<nbsp>Chari<localize|, and >S.<nbsp>K.<nbsp>Mitter.
    <newblock>Stochastic quantization of field theory in finite and infinite
    volume. <newblock><with|font-shape|italic|Journal of Functional
    Analysis>, 81(1):184\U206, nov 1988.<newblock>
    <newblock><hlink|10.1016/0022-1236(88)90117-6|https://doi.org/10.1016/0022-1236(88)90117-6>

    <bibitem*|137><bib-year-section|1987><label|bib-iwataInfiniteDimensionalStochastic1987>K.<nbsp>Iwata.
    <newblock>An infinite dimensional stochastic differential equation with
    state space <math|c<around|(|\<bbb-R\>|)>>.
    <newblock><with|font-shape|italic|Probability Theory and Related Fields>,
    74(1):141\U159, mar 1987.<newblock> <newblock><hlink|10.1007/BF01845644|https://doi.org/10.1007/BF01845644>

    <bibitem*|138><label|bib-GlimmJaffe1987>J.<nbsp>Glimm<localize| and
    >A.<nbsp>Jaffe. <newblock><with|font-shape|italic|Quantum Physics: A
    Functional Integral Point of View>. <newblock>Springer, 2<localize|
    edition>, 1987.<newblock> <newblock><hlink|10.1007/978-1-4612-4728-9|https://doi.org/10.1007/978-1-4612-4728-9>

    <bibitem*|139><label|bib-damgaardStochasticQuantization1987>P.<nbsp>H.<nbsp>Damgaard<localize|
    and >H.<nbsp>Hüffel. <newblock>Stochastic quantization.
    <newblock><with|font-shape|italic|Physics Reports>, 152(5-6):227\U398,
    aug 1987.<newblock> <newblock><hlink|10.1016/0370-1573(87)90144-X|https://doi.org/10.1016/0370-1573(87)90144-X>

    <bibitem*|140><bib-year-section|1985><label|bib-ryangCanonicalStochasticQuantization1985>S.<nbsp>Ryang,
    T.<nbsp>Saito<localize|, and >K.<nbsp>Shigemoto. <newblock>Canonical
    Stochastic Quantization. <newblock><with|font-shape|italic|Progress of
    Theoretical Physics>, 73(5):1295\U1298, may 1985.<newblock>
    <newblock><hlink|10.1143/PTP.73.1295|https://doi.org/10.1143/PTP.73.1295>

    <bibitem*|141><label|bib-nelsonQuantumFluctuations1985>E.<nbsp>Nelson.
    <newblock><with|font-shape|italic|Quantum Fluctuations>.
    <newblock>Princeton University Press, 1985.<newblock>
    <newblock><hlink|10.2307/j.ctv14163xm|https://doi.org/10.2307/j.ctv14163xm>

    <bibitem*|142><label|bib-jona-lasinioStochasticQuantizationField1985>G.<nbsp>Jona-Lasinio<localize|
    and >P.<nbsp>K.<nbsp>Mitter. <newblock>On the stochastic quantization of
    field theory. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics (1965-1997)>, 101(3):409\U436, 1985.<newblock>
    <newblock>

    <bibitem*|143><bib-year-section|1984><label|bib-polchinski_renormalization_1984>J.<nbsp>Polchinski.
    <newblock>Renormalization and effective lagrangians.
    <newblock><with|font-shape|italic|Nuclear Physics B>, 231(2):269\U295,
    jan 1984.<newblock> <newblock><hlink|10.1016/0550-3213(84)90287-6|https://doi.org/10.1016/0550-3213(84)90287-6>

    <bibitem*|144><label|bib-klein_supersymmetry_1984>A.<nbsp>Klein,
    L.<nbsp>J.<nbsp>Landau<localize|, and >J.<nbsp>F.<nbsp>Perez.
    <newblock>Supersymmetry and the Parisi-Sourlas dimensional reduction: A
    rigorous proof. <newblock><with|font-shape|italic|Communications in
    Mathematical Physics>, 94(4):459\U482, 1984.
    <newblock><hlink||Https://doi.org/10.1007/BF01403882>10.1007/BF01403882.<newblock>
    <newblock><hlink|10.1007/BF01403882|https://doi.org/10.1007/BF01403882>

    <bibitem*|145><bib-year-section|1981><label|bib-Zwanziger1981>D.<nbsp>Zwanziger.
    <newblock>Covariant quantization of gauge fields without Gribov
    ambiguity. <newblock><with|font-shape|italic|Nuclear Physics B>,
    192(1):259\U269, 1981.<newblock> <newblock><hlink|10.1016/0550-3213(81)90202-9|https://doi.org/10.1016/0550-3213(81)90202-9>

    <bibitem*|146><label|bib-ParisiWu1981>G.<nbsp>Parisi<localize| and
    >Y.-S.<nbsp>Wu. <newblock>Perturbation theory without gauge fixing.
    <newblock><with|font-shape|italic|Scientia Sinica>, 24:483\U496,
    1981.<newblock> <newblock><slink|https://cds.cern.ch/record/124815>

    <bibitem*|147><label|bib-parisi_correlation_1981>G.<nbsp>Parisi.
    <newblock>Correlation functions and computer simulations.
    <newblock><with|font-shape|italic|Nuclear Physics B>, 180(3):378\U384,
    1981. <newblock><hlink||Https://doi.org/10.1016/0550-3213(81)90056-0>10.1016/0550-3213(81)90056-0.<newblock>
    <newblock><hlink|10.1016/0550-3213(81)90056-0|https://doi.org/10.1016/0550-3213(81)90056-0>

    <bibitem*|148><bib-year-section|1979><label|bib-parisi_random_1979>G.<nbsp>Parisi<localize|
    and >N.<nbsp>Sourlas. <newblock>Random Magnetic Fields, Supersymmetry,
    and Negative Dimensions. <newblock><with|font-shape|italic|Physical
    Review Letters>, 43(11):744\U745, 1979.
    <newblock><hlink||Https://doi.org/10.1103/PhysRevLett.43.744>10.1103/PhysRevLett.43.744.<newblock>
    <newblock><hlink|10.1103/PhysRevLett.43.744|https://doi.org/10.1103/PhysRevLett.43.744>

    <bibitem*|149><bib-year-section|1975><label|bib-OsterwalderSchrader1975>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions
    II. <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 42(3):281\U305, 1975.<newblock>
    <newblock><hlink|10.1007/BF01608978|https://doi.org/10.1007/BF01608978>

    <bibitem*|150><label|bib-guerraEuclideanQuantumField1975>F.<nbsp>Guerra,
    L.<nbsp>Rosen<localize|, and >B.<nbsp>Simon. <newblock>The
    <math|P<around|(|\<varphi\>|)><rsub|2>> Euclidean Quantum Field Theory as
    Classical Statistical Mechanics. <newblock><with|font-shape|italic|Annals
    of Mathematics>, 101(1):111\U189, 1975.<newblock>
    <newblock><hlink|10.2307/1970988|https://doi.org/10.2307/1970988>

    <bibitem*|151><bib-year-section|1973><label|bib-OsterwalderSchrader1973>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Axioms for Euclidean Green's functions.
    <newblock><with|font-shape|italic|Communications in Mathematical
    Physics>, 31:83\U112, 1973.<newblock>
    <newblock><hlink|10.1007/BF01645738|https://doi.org/10.1007/BF01645738>

    <bibitem*|152><label|bib-Osterwalder73II>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Euclidean Fermi fields and a Feynman-Kac
    formula for Boson-Fermions models. <newblock><with|font-shape|italic|Helvetica
    Physica Acta>, 46:277\U302, 1973. <newblock><hlink||Https://doi.org/10.1088/0305-4470/25/22/027>10.1088/0305-4470/25/22/027.<newblock>
    <newblock>

    <bibitem*|153><label|bib-NelsonConstruction1973>E.<nbsp>Nelson.
    <newblock>Construction of quantum fields from Markoff fields.
    <newblock><with|font-shape|italic|Journal of Functional Analysis>,
    12(1):97\U112, 1973.<newblock> <newblock><hlink|10.1016/0022-1236(73)90091-8|https://doi.org/10.1016/0022-1236(73)90091-8>

    <bibitem*|154><bib-year-section|1972><label|bib-Osterwalder72>K.<nbsp>Osterwalder<localize|
    and >R.<nbsp>Schrader. <newblock>Feynman-kac formula for Euclidean Fermi
    and Bose fields. <newblock><with|font-shape|italic|Phys. Rev. Lett.>,
    29:1423\U1425, 1972.<newblock> <newblock>

    <bibitem*|155><bib-year-section|1969><label|bib-symanzik>K.<nbsp>Symanzik.
    <newblock>Euclidean quantum field theory. <newblock><localize|In
    >R.<nbsp>Jost<localize|, editor>, <with|font-shape|italic|Local Quantum
    Theory>, <localize|volume><nbsp>45<localize| of
    ><with|font-shape|italic|Proceedings of the International School of
    Physics Enrico Fermi>, <localize|pages >152\U226. Academic Press, New
    York, 1969.<newblock> <newblock><slink|https://inspirehep.net/literature/1092226>

    <bibitem*|156><bib-year-section|1966><label|bib-Nelson1966>E.<nbsp>Nelson.
    <newblock>Derivation of the Schrödinger equation from Newtonian
    mechanics. <newblock><with|font-shape|italic|Physical Review>,
    150(4):1079\U1085, 1966.<newblock> <newblock><hlink|10.1103/PhysRev.150.1079|https://doi.org/10.1103/PhysRev.150.1079>
  </bib-list>>
</body>

<\initial>
  <\collection>
    <associate|html-title|Stochastic quantisation -- StochFields>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>

<\references>
  <\collection>
    <associate|bib-tolomeoPhaseTransitionInvariant2023|<tuple|1|?>>
    <associate|bib-BailleulChevyrevGubinelli2026|<tuple|2|?>>
    <associate|bib-DeVecchiFrestaGubinelli2025|<tuple|3|?>>
    <associate|bib-DeVecchiFrestaGordinaGubinelli2025|<tuple|4|?>>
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
    <associate|bib-shenLargeLimitExpansion2023|<tuple|18|?>>
    <associate|bib-mikulincerLipschitzPropertiesTransportation2023|<tuple|19|?>>
    <associate|bib-jagannathSimpleConstructionDynamical2023|<tuple|20|?>>
    <associate|bib-hoshinoStochasticQuantizationAssociated2023|<tuple|21|?>>
    <associate|bib-grazieschiDynamicalIsingKacModel2023|<tuple|22|?>>
    <associate|bib-eldanAnalysisHighdimensionalDistributions2023|<tuple|23|?>>
    <associate|bib-DuchGubinelliRinaldi2023|<tuple|24|?>>
    <associate|bib-duchStochasticQuantizationTwodimensional2023|<tuple|25|?>>
    <associate|bib-ChevyrevShen2023|<tuple|26|?>>
    <associate|bib-chandraPrioriBoundsPhi2023|<tuple|27|?>>
    <associate|bib-ChandraHairerPeev2023|<tuple|28|?>>
    <associate|bib-BringmannCao2023|<tuple|29|?>>
    <associate|bib-bauerschmidtStochasticDynamicsPolchinski2023|<tuple|30|?>>
    <associate|bib-barashkovMultiscaleCouplingMaximum2023|<tuple|31|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|32|?>>
    <associate|bib-bailleulPhiMeasuresCompact2023|<tuple|33|?>>
    <associate|bib-bailleulUniquenessPhiMeasures2023|<tuple|34|?>>
    <associate|bib-albeverioStochasticQuantizationThreedimensional2023|<tuple|35|?>>
    <associate|bib-Shen2022LargeNSurvey|<tuple|36|?>>
    <associate|bib-ohOptimalIntegrabilityThreshold2022|<tuple|37|?>>
    <associate|bib-hairerPhiMeasureHas2022|<tuple|38|?>>
    <associate|bib-erhardWeakUniversalityDynamical2022|<tuple|39|?>>
    <associate|bib-duchRenormalizationSingularElliptic2022|<tuple|40|?>>
    <associate|bib-duchFlowEquationApproach2022|<tuple|41|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|42|?>>
    <associate|bib-chevyrevStochasticQuantizationYang2022|<tuple|43|?>>
    <associate|bib-chandraPhaseTransitionsPhi2022|<tuple|44|?>>
    <associate|bib-ChandraChevyrevHairerShen2022|<tuple|45|?>>
    <associate|bib-brunedGeometricStochasticHeat2022|<tuple|46|?>>
    <associate|bib-bringmannInvariantGibbsMeasures2022|<tuple|47|?>>
    <associate|bib-bauerschmidtMaximumCouplingSineGordon2022|<tuple|48|?>>
    <associate|bib-bauerschmidtLogSobolevInequalityVarphi2022|<tuple|49|?>>
    <associate|bib-barashkovVariationalApproachGibbs2021|<tuple|50|?>>
    <associate|bib-albeverioConstructionNonGaussianRotationinvariant2022|<tuple|51|?>>
    <associate|bib-shenLargeLimitLinear2021|<tuple|52|?>>
    <associate|bib-shenSPDEApproachPerturbation2021|<tuple|53|?>>
    <associate|bib-ohTwodimensionalHyperbolicStochastic2021|<tuple|54|?>>
    <associate|bib-ohInvariantGibbsDynamics2021|<tuple|55|?>>
    <associate|bib-mikulincerBrownianTransportMap2021|<tuple|56|?>>
    <associate|bib-linaresDiagramfreeApproachStochastic2021|<tuple|57|?>>
    <associate|bib-GubinelliHofmanova2021|<tuple|58|?>>
    <associate|bib-devecchiNoteSupersymmetryStochastic2021|<tuple|59|?>>
    <associate|bib-BCCH21|<tuple|60|?>>
    <associate|bib-bauerschmidtLogSobolevInequality2021|<tuple|61|?>>
    <associate|bib-barashkov2021phi43|<tuple|62|?>>
    <associate|bib-barashkovEllipticStochasticQuantization2021|<tuple|63|?>>
    <associate|bib-albeverio2019elliptic|<tuple|64|?>>
    <associate|bib-AizenmanDuminilCopin2021|<tuple|65|?>>
    <associate|bib-MW20|<tuple|66|?>>
    <associate|bib-GubinelliKochOhTolomeo2020|<tuple|67|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|68|?>>
    <associate|bib-AlbeverioDeVecchiGubinelli2020|<tuple|69|?>>
    <associate|bib-AlbeverioBorasiDeVecchiGubinelli2020|<tuple|70|?>>
    <associate|bib-martinParacontrolledDistributionsBravais2019|<tuple|71|?>>
    <associate|bib-HoshinoKawabiKusuoka2019|<tuple|72|?>>
    <associate|bib-furlan2019weak|<tuple|73|?>>
    <associate|bib-corwin_recent_2019|<tuple|74|?>>
    <associate|bib-brunedAlgebraicRenormalisationRegularity2019|<tuple|75|?>>
    <associate|bib-bailleulHighOrderParacontrolled2019|<tuple|76|?>>
    <associate|bib-zhuWeakUniversalityDynamical2018|<tuple|77|?>>
    <associate|bib-zhu_dirichlet_2017|<tuple|78|?>>
    <associate|bib-ZZ18|<tuple|79|?>>
    <associate|bib-tsatsoulisSpectralGapStochastic2018|<tuple|80|?>>
    <associate|bib-shenGlauberDynamics2D2018|<tuple|81|?>>
    <associate|bib-Shen2018|<tuple|82|?>>
    <associate|bib-hairer_large_scale_2018|<tuple|83|?>>
    <associate|bib-hairer_tightness_2018|<tuple|84|?>>
    <associate|bib-GubinelliKochOh2018|<tuple|85|?>>
    <associate|bib-GubinelliHofmanova2018|<tuple|86|?>>
    <associate|bib-gubinelliPanoramaSingularSPDEs2018|<tuple|87|?>>
    <associate|bib-chandraDynamicalSineGordonModel2018|<tuple|88|?>>
    <associate|bib-shenWeakUniversalityDynamical2017|<tuple|89|?>>
    <associate|bib-rocknerRestrictedMarkovUniqueness2017|<tuple|90|?>>
    <associate|bib-rocknerErgodicityStochasticQuantization2017|<tuple|91|?>>
    <associate|bib-mourratConstructionPhiDiagrams2017|<tuple|92|?>>
    <associate|bib-MourratWeber2017|<tuple|93|?>>
    <associate|bib-mourrat_convergence_2017|<tuple|94|?>>
    <associate|bib-MW17|<tuple|95|?>>
    <associate|bib-AlbeverioKusuoka2017|<tuple|96|?>>
    <associate|bib-Kupiainen_16|<tuple|97|?>>
    <associate|bib-hairerDynamicalSineGordonModel2016|<tuple|98|?>>
    <associate|bib-hairer_regularity_2016|<tuple|99|?>>
    <associate|bib-chandraAnalyticBPHZTheorem2016|<tuple|100|?>>
    <associate|bib-jaffe_stochastic_2015|<tuple|101|?>>
    <associate|bib-GubinelliImkellerPerkowski2015|<tuple|102|?>>
    <associate|bib-Hairer2014|<tuple|103|?>>
    <associate|bib-Friz2014|<tuple|104|?>>
    <associate|bib-hidaWhiteNoiseInfinite2013|<tuple|105|?>>
    <associate|bib-CatellierChouk2013|<tuple|106|?>>
    <associate|bib-janMarkovPathsLoops2011|<tuple|107|?>>
    <associate|bib-bogachevEllipticParabolicEquations2009|<tuple|108|?>>
    <associate|bib-da_prato_stochastic_2008|<tuple|109|?>>
    <associate|bib-albeverioRemarkIntegrationParts2006|<tuple|110|?>>
    <associate|bib-DaPratoDebussche2003|<tuple|111|?>>
    <associate|bib-bolthausenLargeDeviationsInteracting2002|<tuple|112|?>>
    <associate|bib-albeverioMapsEllipticSPDEs2002|<tuple|113|?>>
    <associate|bib-wuUniquenessNelsonDiffusions2000|<tuple|114|?>>
    <associate|bib-limingUniquenessNelsonsDiffusions1999|<tuple|115|?>>
    <associate|bib-anderssonFiniteDimensionalApproximations1999|<tuple|116|?>>
    <associate|bib-albeverioStochasticQuantizationTwoDimensional1999|<tuple|117|?>>
    <associate|bib-BoueDupuis1998|<tuple|118|?>>
    <associate|bib-bourgainInvariantMeasuresDdefocusing1996|<tuple|119|?>>
    <associate|bib-nualartMalliavinCalculusRelated1995|<tuple|120|?>>
    <associate|bib-mckeanStatisticalMechanicsNonlinear1995|<tuple|121|?>>
    <associate|bib-mckeanErratumStatisticalMechanics1995|<tuple|122|?>>
    <associate|bib-kirillovReconstructionMeasuresTheir1995|<tuple|123|?>>
    <associate|bib-kirillovInfinitedimensionalAnalysisQuantum1994|<tuple|124|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993b|<tuple|125|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993a|<tuple|126|?>>
    <associate|bib-shcherbakovElementsStochasticAnalysis1993|<tuple|127|?>>
    <associate|bib-ignatyukConvergenceMethodStochastic1993|<tuple|128|?>>
    <associate|bib-ignatyukConvergenceStochasticQuantization1993|<tuple|129|?>>
    <associate|bib-bertiniStochasticQuantizationStochastic1993|<tuple|130|?>>
    <associate|bib-Rivasseau_book|<tuple|131|?>>
    <associate|bib-funakiReversibleMeasuresMultidimensional1991|<tuple|132|?>>
    <associate|bib-albeverioStochasticDifferentialEquations1991|<tuple|133|?>>
    <associate|bib-jona-lasinioLargeDeviationEstimates1990|<tuple|134|?>>
    <associate|bib-damgaardStochasticQuantization1988|<tuple|135|?>>
    <associate|bib-borkarStochasticQuantizationField1988|<tuple|136|?>>
    <associate|bib-iwataInfiniteDimensionalStochastic1987|<tuple|137|?>>
    <associate|bib-GlimmJaffe1987|<tuple|138|?>>
    <associate|bib-damgaardStochasticQuantization1987|<tuple|139|?>>
    <associate|bib-ryangCanonicalStochasticQuantization1985|<tuple|140|?>>
    <associate|bib-nelsonQuantumFluctuations1985|<tuple|141|?>>
    <associate|bib-jona-lasinioStochasticQuantizationField1985|<tuple|142|?>>
    <associate|bib-polchinski_renormalization_1984|<tuple|143|?>>
    <associate|bib-klein_supersymmetry_1984|<tuple|144|?>>
    <associate|bib-Zwanziger1981|<tuple|145|?>>
    <associate|bib-ParisiWu1981|<tuple|146|?>>
    <associate|bib-parisi_correlation_1981|<tuple|147|?>>
    <associate|bib-parisi_random_1979|<tuple|148|?>>
    <associate|bib-OsterwalderSchrader1975|<tuple|149|?>>
    <associate|bib-guerraEuclideanQuantumField1975|<tuple|150|?>>
    <associate|bib-OsterwalderSchrader1973|<tuple|151|?>>
    <associate|bib-Osterwalder73II|<tuple|152|?>>
    <associate|bib-NelsonConstruction1973|<tuple|153|?>>
    <associate|bib-Osterwalder72|<tuple|154|?>>
    <associate|bib-symanzik|<tuple|155|?>>
    <associate|bib-Nelson1966|<tuple|156|?>>
  </collection>
</references>