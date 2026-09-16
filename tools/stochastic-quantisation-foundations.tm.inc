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
