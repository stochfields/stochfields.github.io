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
