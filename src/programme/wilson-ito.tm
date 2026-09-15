<TeXmacs|2.1.4>

<style|<tuple|notes|html-font-size|notes-meta>>

<\body>
  <\hide-preamble>
    <assign|WIDE|<macro|Wilson--Itô diffusion>>
  </hide-preamble>

  <notes-header>

  <chapter*|Stochastic observables and Wilson--Itô diffusions>

  <notes-abstract|A resolution-by-resolution language for Euclidean field
  theory, in which observables are martingales and renormalisation becomes an
  exact stochastic compensation.>

  <html-div-class|sf-callout|<with|font-series|bold|Audience and notation.>
  This advanced guide assumes conditional expectation, stochastic calculus,
  and the Gaussian free field. A <WIDE> is abbreviated WIDE; RG means
  renormalisation group; and FBSDE means forward--backward stochastic
  differential equation. Resolution <math|a> increases from coarse to fine,
  <math|\<cal-F\><rsub|a>> is the corresponding filtration,
  <math|\<bbb-E\><rsub|a><around|[|\<cdot\>|]>> means conditional expectation
  given <math|\<cal-F\><rsub|a>>, and <math|A<rsub|a>> is the local averaging
  family. Readers new to the Euclidean setting may begin with <notes-link|QFT
  and Euclidean QFT|qft-euclidean-qft.tm> and <notes-link|stochastic
  quantisation|stochastic-quantisation.tm>.>

  <html-div-class|sf-wide-banner|<image|../../resources/wilson-ito/resolution-observers.png|48em|||><html-div-class|sf-slide-caption|A
  field theory is not only its terminal random field: it also carries a flow
  of local information across resolutions.>>

  <html-div-class|sf-wide-lede|The Wilson--Itô viewpoint combines two
  classical ideas. Wilson asks us to reveal a field scale by scale. Itô asks
  us to identify the predictable drift, the genuinely new fluctuation, and
  the compensations that make observables consistent as the resolution
  changes. The result is a stochastic language for renormalisation that does
  not take a path-integral density as its starting point.>

  This page follows the explanatory arc of the Sussex talk and the current
  manuscript by Ismael Bailleul, Ilya Chevyrev, and Massimiliano Gubinelli,
  dated 24 April 2026 <cite|BailleulChevyrevGubinelli2026>. That manuscript
  supersedes the earlier online draft. It proposes Wilson--Itô diffusions as
  one candidate dynamical realisation of a scale-indexed Euclidean theory; it
  does not claim that every Euclidean field has already been constructed in
  this form. It also distinguishes a proper WIDE, whose effective
  coefficients are local observable fields, from an approximate WIDE with
  nonlocal conditional-expectation coefficients.

  <html-div-class|sf-message-grid|<html-div-class|sf-message-card|<html-div-class|sf-message-number|01><with|font-series|bold|Keep
  the information flow><new-line>The terminal law is important, but it hides
  how local information is revealed and reorganised across
  scales.><html-div-class|sf-message-card|<html-div-class|sf-message-number|02><with|font-series|bold|Observables
  are martingales><new-line>A physical observable is a family of compatible
  predictions, one at every finite resolution.><html-div-class|sf-message-card|<html-div-class|sf-message-number|03><with|font-series|bold|Renormalisation
  is compensation><new-line>Nonlinear local observables need precisely the
  counterterms that cancel the drift created by finer
  fluctuations.><html-div-class|sf-message-card|<html-div-class|sf-message-number|04><with|font-series|bold|RG
  becomes dynamics><new-line>A local scale diffusion turns Wilsonian
  coarse-graining into a stochastic evolution with force and innovation.>>

  <section*|From spatial Markov fields to resolution>

  In one-dimensional stochastic processes, a time slice separates the past
  from the future. In a local Euclidean field, the analogue is spatial: the
  boundary of a region screens its interior from its exterior. This is why a
  Euclidean field is naturally organised by local information
  <math|\<cal-F\><around|(|U|)>> attached to regions <math|U>.

  <html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/markov-process-field.png|46em|||><html-div-class|sf-slide-caption|A
  time slice for a Markov process and a boundary for a Markov field play the
  same screening role.>>

  Finite observation has a second coordinate: resolution. Write
  <math|\<cal-F\><rsub|a><around|(|U|)>> for the information visible in
  <math|U> at resolution <math|a>. Increasing <math|a> means seeing finer
  modes, so the global sigma-algebras form a filtration. The emphasis shifts
  from a single rough object <math|\<varphi\><rsub|\<infty\>>> to the whole
  process <math|<around|(|\<varphi\><rsub|a>|)><rsub|a\<gtr\>0>> that records
  what is visible at each scale.

  <html-div-class|sf-callout|<with|font-series|bold|Change of viewpoint.>
  Instead of asking only for the law of the limiting field, ask how local
  predictions change when a measuring device resolves one more layer of
  fluctuation.>

  <section*|Stochastic observables are martingales>

  A stochastic observable is an adapted family
  <math|\<cal-O\>=<around|(|\<cal-O\><rsub|a>|)><rsub|a\<gtr\>0>> whose
  conditional prediction is consistent across resolutions. In the
  Bailleul--Chevyrev--Gubinelli convention, larger <math|a> means finer
  resolution, and

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-O\><rsub|b>=\<bbb-E\><around|[|\<cal-O\><rsub|a><mid|\|>\<cal-F\><rsub|b>|]>,
    <space|1em>0\<leqslant\>b\<leqslant\>a.
  </equation*>>

  Locality is an additional condition, not a consequence of being a
  martingale. An observable is supported on
  <math|U\<subseteq\>\<bbb-R\><rsup|d>> if it admits a germ
  <math|G<rsup|\<cal-O\>><rsub|a><around|(|\<varphi\><rsub|a>|)>> supported
  on the <math|a<rsup|-1>>-enlargement of <math|U>, for all sufficiently
  large <math|a>, and

  <html-div-class|sf-wide-equation|<\equation*>
    \<bbb-E\><around|[|<around*|\||\<cal-O\><rsub|a>-G<rsup|\<cal-O\>><rsub|a><around|(|\<varphi\><rsub|a>|)>|\|>|]>
    \<longrightarrow\>0<space|1em><text|as><space|1em>a\<longrightarrow\>\<infty\>.
  </equation*>>

  A local observable field <math|x\<mapsto\>\<cal-O\><around|(|x|)>> is
  supported on the singleton <math|<around|{|x|}>> at each point. The
  remainder matters: at finite scale an observable need not be exactly a
  function of the resolved field in an <math|a<rsup|-1>>-neighbourhood.

  The updated framework also distinguishes the chosen observation process
  from its intrinsic content. The local observables generate physical
  sigma-algebras <math|\<cal-F\><rsub|a><rsup|phys><around|(|U|)>>. Two
  observation processes are <math|\<bbb-P\>>-consistent when, after matching
  their resolution parameters, they generate the same asymptotic local
  physical information. Thus the coordinates used by an experimenter may
  change while the theory does not.

  <subsection*|Closed observables and the field observable>

  Every integrable terminal functional gives a
  <with|font-shape|italic|closed> observable,

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-O\><rsub|a><rsup|F>=\<bbb-E\><around|[|F<around|(|\<varphi\><rsub|\<infty\>>|)><mid|\|>\<cal-F\><rsub|a>|]>.
  </equation*>>

  Closed does not mean local: a functional may depend on the entire terminal
  field. Conversely, the Wilson--Itô field <math|\<varphi\><rsub|a>> is
  generally a semimartingale, not an observable. For a finite terminal scale
  <math|A>, define the tail averaging operator and its compensated field by

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-A\><rsub|A,a>=<big|int><rsub|a><rsup|A>A<rsub|b><frac|\<mathd\>b|b>,
    <space|1em>\<Phi\><rsub|a><rsup|A>=\<varphi\><rsub|a>
    +\<cal-A\><rsub|A,a><around|(|f<rsub|a>|)>.
  </equation*>>

  Because the effective force is itself a martingale, the current manuscript
  shows that <math|<around|(|\<Phi\><rsub|a><rsup|A>|)><rsub|0\<leqslant\>a\<leqslant\>A>>
  is an observable with <math|\<Phi\><rsub|A><rsup|A>=\<varphi\><rsub|A>>.
  Passing to <math|A=\<infty\>> is a separate ultraviolet problem: the tail
  operator can diverge and may require a change of variables or additional
  estimates.

  <subsection*|Worked example: Gaussian Wick and exponential observables>

  This example carries the definitions through one complete calculation.
  Start with a massive Gaussian free field revealed through the scale
  martingale <math|X<rsub|a>>. Pointwise powers acquire a predictable
  quadratic-variation drift; subtracting that drift produces Wick powers,
  which are genuine local martingales. Their separated-point products then
  have resolution-independent correlations.

  The current manuscript works out these observables for a massive Gaussian
  free field scale martingale <math|X<rsub|a>>, with covariance
  <math|G<rsub|a><around|(|x-y|)>=\<bbb-E\><around|[|X<rsub|a><around|(|x|)>X<rsub|a><around|(|y|)>|]>>.
  Pointwise multiplication does not preserve martingales: Itô's formula
  creates a quadratic-variation drift. The renormalised local fields are the
  Wick/Hermite martingales

  <html-div-class|sf-wide-equation|<\equation*>
    <around|\<llbracket\>|X<rsub|a><around|(|x|)><rsup|n>|\<rrbracket\>>,
    <space|1em>n\<geqslant\>1, <space|1em><around|\<llbracket\>|X<rsub|a><around|(|x|)><rsup|2>|\<rrbracket\>>
    =X<rsub|a><around|(|x|)><rsup|2>-G<rsub|a><around|(|0|)>.
  </equation*>>

  Although the terminal Gaussian free field is distribution-valued, each
  finite-resolution point evaluation is smooth and the martingale family
  defines a local stochastic observable. Away from the diagonal its two-point
  product is

  <html-div-class|sf-wide-equation|<\equation*>
    <around|\<langle\>|\<bbb-X\><rsup|\<llbracket\>n\<rrbracket\>><around|(|x|)>
    \<ast\>\<bbb-X\><rsup|\<llbracket\>n\<rrbracket\>><around|(|y|)>|\<rangle\>>
    =n!<around|(|G<rsub|\<infty\>><around|(|x-y|)>|)><rsup|n>,
    <space|1em>x\<neq\>y.
  </equation*>>

  The exponential local observables are

  <html-div-class|sf-wide-equation|<\equation*>
    \<bbb-E\><rsub|a><rsup|r><around|(|x|)>=exp<around|(|rX<rsub|a><around|(|x|)>-
    <frac|r<rsup|2>|2>G<rsub|a><around|(|0|)>|)>,<space|1em>r\<in\>\<bbb-C\>,
  </equation*>>

  and, again for separated points,

  <html-div-class|sf-wide-equation|<\equation*>
    <around|\<langle\>|\<bbb-E\><rsup|r<rsub|1>><around|(|x|)>\<ast\>
    \<bbb-E\><rsup|r<rsub|2>><around|(|y|)>|\<rangle\>>
    =exp<around|(|r<rsub|1>r<rsub|2>G<rsub|\<infty\>><around|(|x-y|)>|)>.
  </equation*>>

  These identities are resolution independent. They also show exactly where a
  composite-field singularity appears: on the diagonal the correlation may
  cease to be locally integrable, even though the stochastic observable at a
  point remains meaningful as a martingale family.

  <subsection*|A Gibbs-weight observable>

  In the additive gradient case let <math|X<rsub|a><rsup|Q>> be the Gaussian
  scale field and define the effective potential

  <html-div-class|sf-wide-equation|<\equation*>
    V<rsub|a><around|(|\<psi\>|)>=-log \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|\<psi\>+X<rsub|\<infty\>><rsup|Q>-X<rsub|a><rsup|Q>|)>|)>|]>.
  </equation*>>

  Then the normalised density process

  <html-div-class|sf-wide-equation|<\equation*>
    Z<rsub|a>=<frac|exp<around|(|-V<rsub|a><around|(|X<rsub|a><rsup|Q>|)>|)>|
    \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>>
    =<frac|\<bbb-E\><rsub|a><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>|
    \<bbb-E\><around|[|exp<around|(|-V<rsub|\<infty\>><around|(|X<rsub|\<infty\>><rsup|Q>|)>|)>|]>>
  </equation*>>

  is a positive martingale. This is the scale-by-scale Radon--Nikodym density
  behind the Wilson--Polchinski flow: the effective potential changes exactly
  enough to keep the terminal Gibbs weight's conditional expectation fixed.
  The associated Polchinski FBSDE is an <with|font-shape|italic|approximate>
  WIDE unless its conditional force is shown to have a local limit.

  <subsection*|Products and a target-valued observable>

  The naive product of two martingales is generally not a martingale. The
  updated definition says that <math|\<cal-O\><rsup|1>> and
  <math|\<cal-O\><rsup|2>> can be multiplied when there is a unique
  martingale asymptotic in <math|L<rsup|1>> to their pointwise product. A
  sufficient covariation condition gives the concrete compensation

  <html-div-class|sf-wide-equation|<\equation*>
    <around|(|\<cal-O\><rsup|1>\<ast\>\<cal-O\><rsup|2>|)><rsub|a>
    =\<cal-O\><rsub|a><rsup|1>\<cal-O\><rsub|a><rsup|2>
    +\<bbb-E\><rsub|a><around|[|<big|int><rsub|a><rsup|\<infty\>>
    \<mathd\><around|\<langle\>|\<cal-O\><rsup|1>,\<cal-O\><rsup|2>|\<rangle\>>|]>.
  </equation*>>

  For local observables with disjoint supports, the short-range averaging
  makes the cross variation vanish at sufficiently fine resolution. Coherent
  germs satisfying the manuscript's integrability condition therefore give a
  canonical observable on the union of the supports. This is a
  factorisation-type structure, not a global algebra of all martingales.

  A particularly geometric Gaussian example is the renormalised
  <math|U<around|(|1|)>> observable

  <html-div-class|sf-wide-equation|<\equation*>
    \<bbb-U\><rsub|a><rsup|\<beta\>><around|(|x|)>=exp<around|(|i\<beta\>X<rsub|a><around|(|x|)>
    +<frac|\<beta\><rsup|2>|2>G<rsub|a><around|(|0|)>|)>.
  </equation*>>

  The bare phase <math|exp<around|(|i\<beta\>X<rsub|a>|)>> is not a
  martingale. The counterterm makes it one, but its modulus is the running
  radius <math|\<cal-R\><rsub|a>=exp<around|(|\<beta\><rsup|2>G<rsub|a><around|(|0|)>/2|)>>,
  rather than one. In this precise sense the renormalised observable takes
  values in a scale-dependent target circle.

  <html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/locality-markov-ope.png|46em|||><html-div-class|sf-slide-caption|Locality
  places observables in a region; spatial Markov screening isolates the
  boundary state; shrinking the region leads naturally toward an
  operator-product expansion.>>

  <section*|The Wilson--Itô differential equation>

  Now treat resolution itself as the time variable of a diffusion. A
  Wilson--Itô differential equation, abbreviated WIDE, has the form

  <html-div-class|sf-wide-equation|<\equation*>
    \<mathd\>\<varphi\><rsub|a>=A<rsub|a><around|(|f<rsub|a>|)>
    <frac|\<mathd\>a|a>+A<rsub|a><rsup|1/2>\<sigma\><rsub|a>
    <frac|\<mathd\>W<rsub|a>|<sqrt|a>>.
  </equation*>>

  The pieces have direct statistical meanings:

  <\description>
    <item*|Resolved field <math|\<varphi\><rsub|a>>.> What is visible at
    resolution <math|a>.

    <item*|Effective force <math|f<rsub|a>>.> The predictable microscopic
    response to a small <with|font-shape|italic|relative> increase of
    resolution.

    <item*|Innovation <math|\<mathd\>M<rsub|a>>.> The conditionally centred
    new information <math|\<mathd\>M<rsub|a>=A<rsub|a><rsup|1/2>\<sigma\><rsub|a>\<mathd\>W<rsub|a>/<sqrt|a>>.
    Its quadratic variation is <math|\<mathd\><around|\<langle\>|M\<otimes\>M|\<rangle\>><rsub|a>
    =A<rsub|a><rsup|1/2>\<sigma\><rsub|a><rsup|2>A<rsub|a><rsup|1/2>
    \<mathd\>a/a>.

    <item*|Averaging family <math|A<rsub|a>>.> A symmetric positive local
    block averaging supported at spatial length <math|a<rsup|-1>>, normalised
    by <math|A<rsub|\<infty\>>=Id>. It may be adapted and field-dependent and
    acts on the tangent displacement, rather than block-spinning the field
    itself.
  </description>

  The defining constraint is locality: the force and diffusivity must
  themselves be local observable fields. This is the difficult part, not a
  decorative assumption. It is where the construction of an interacting
  Euclidean theory enters.

  The factors <math|\<mathd\>a/a> and <math|\<mathd\>W<rsub|a>/<sqrt|a>> make
  the definition covariant under constant rescalings of resolution. In
  logarithmic scale <math|t=log a>, the equation has the ordinary diffusion
  form <math|\<mathd\><wide|\<varphi\>|^><rsub|t>=<wide|A|^><rsub|t><wide|f|^><rsub|t>\<mathd\>t
  +<wide|A|^><rsub|t><rsup|1/2><wide|\<sigma\>|^><rsub|t>\<mathd\>B<rsub|t>>.

  <html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/drift-innovation.png|46em|||><html-div-class|sf-slide-caption|The
  predictable drift reaches the centre of the conditional cloud; the
  martingale innovation is the centred fluctuation around it.>>

  <html-div-class|sf-wide-principle|<html-div-class|sf-wide-principle-part|<html-div-class|sf-wide-principle-label|Wilson><with|font-series|bold|Integrate
  information scale by scale.><new-line>Local averaging determines which
  spatial structures are visible at resolution
  <math|a>.><html-div-class|sf-wide-principle-part|<html-div-class|sf-wide-principle-label|Itô><with|font-series|bold|Enforce
  exact stochastic compensation.><new-line>Drift and quadratic variation
  determine which scale-dependent quantities are genuine observables.>>

  <section*|The observable RG equation>

  For the WIDE displayed above, the full generator acting on a sufficiently
  regular scale-dependent functional <math|F<rsub|a>> is

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-L\><rsub|a>F=\<partial\><rsub|a>F +<frac|1|a>D
    F<around|[|A<rsub|a><around|(|f<rsub|a>|)>|]>
    +<frac|1|2a>Tr<rsub|L<rsup|2>><around|[|A<rsub|a><rsup|1/2>
    \<sigma\><rsub|a><rsup|2>A<rsub|a><rsup|1/2>D<rsup|2>F|]>.
  </equation*>>

  Thus a Markovian germ <math|G<rsub|a><around|(|\<varphi\><rsub|a>|)>> is an
  exact martingale when

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-L\><rsub|a>G<rsub|a>=0.
  </equation*>>

  This backward Kolmogorov equation plays the role of an exact
  renormalisation-group equation at the level of observables: explicit cutoff
  dependence cancels the drift generated by the newly resolved fluctuations.
  A general local observable need not equal its germ at finite scale. For a
  coherent germ its remainder is instead determined, under the stated
  integrability condition, by

  <html-div-class|sf-wide-equation|<\equation*>
    R<rsup|\<cal-O\>><rsub|b>=\<bbb-E\><rsub|b><around|[|
    <big|int><rsub|b><rsup|\<infty\>>\<cal-L\><rsub|c>
    G<rsup|\<cal-O\>><rsub|c><around|(|\<varphi\><rsub|c>|)>\<mathd\>c|]>.
  </equation*>>

  In the additive gradient setting, a terminal interaction determines an
  approximate force by backward conditional expectation. The forward
  diffusion reveals finer field modes; the backward equation transports the
  interaction toward coarser scales. After the linear endpoint force is
  absorbed, the propagated covariance gives the Wilson--Polchinski equation
  and the same system admits a stochastic-control interpretation. This
  connects the WIDE language with rigorous variational constructions of
  Euclidean fields <cite|BarashkovGubinelli2020|BarashkovGubinelli2021>.

  <html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/forward-backward-flow.png|47em|||><html-div-class|sf-slide-caption|Forward:
  reveal finer modes. Backward: propagate the terminal interaction into an
  effective force at every intermediate scale.>>

  The same generator and martingale calculus also organise finite-scale
  Dyson--Schwinger identities and renormalised integration by parts
  <cite|DeVecchiGubinelliTurra2022>. It suggests a local-to-global
  reconstruction principle: a coherent local germ, together with control of
  its generator defect, determines a full observable.

  <section*|Interpreting SPDEs through stochastic observables>

  The observable language can also be applied to a random distribution
  produced by an SPDE. Consider, formally,

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-L\>u=F<around|(|u|)>+\<xi\>,
  </equation*>>

  where <math|\<cal-L\>> may be <math|\<partial\><rsub|t>-\<Delta\>> and
  <math|\<xi\>> is space--time noise. Choose a filtration
  <math|<around|(|\<cal-F\><rsub|a>|)><rsub|a\<gtr\>0>> which reveals that
  noise from coarse to fine scales. The first observable associated with the
  solution is not a pointwise value of the rough field, but its conditional
  action on a test function <math|h>:

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-O\><rsub|a><rsup|h>=\<bbb-E\><around|[|
    <around|\<langle\>|u,h|\<rangle\>><mid|\|>\<cal-F\><rsub|a>|]>.
  </equation*>>

  For every <math|h>, <math|<around|(|\<cal-O\><rsub|a><rsup|h>|)><rsub|a>>
  is a martingale in resolution. Writing <math|u<rsub|a>=\<bbb-E\><rsub|a><around|[|u|]>>
  is convenient shorthand for this family of tested identities. Thus a
  solution may be interpreted through all of its compatible finite-resolution
  predictions, even when <math|u<around|(|t,x|)>> has no pointwise meaning.

  <html-div-class|sf-callout|<with|font-series|bold|Two evolution
  parameters.> The physical time <math|t> belongs to the space--time argument
  of the SPDE. The variable <math|a> is resolution: the martingale property
  and the Wilsonian information flow are in <math|a>, not in physical time.>

  Conditional expectation does not commute with a nonlinear drift:
  <math|\<bbb-E\><rsub|a><around|[|F<around|(|u|)>|]>\<neq\>F<around|(|u<rsub|a>|)>>
  in general. The missing information from finer scales is precisely what an
  effective force must retain. If <math|J<rsub|a>> is an increasing smoothing
  family, set <math|\<xi\><rsub|a>=\<bbb-E\><rsub|a><around|[|\<xi\>|]>> and
  <math|f<rsub|a>=\<bbb-E\><rsub|a><around|[|F<around|(|u|)>|]>>. One is then
  led formally to the resolution dynamics

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-L\>\<mathd\>\<varphi\><rsub|a>=<wide|J|\<dot\>><rsub|a>
    f<rsub|a>\<mathd\>a+\<mathd\>\<xi\><rsub|a>,
    <space|1em>\<varphi\><rsub|\<infty\>>=u.
  </equation*>>

  With <math|Q<rsub|a>=\<cal-L\><rsup|-1>J<rsub|a><around|(|\<cal-L\><rsup|-1>|)><rsup|\<ast\>>>,
  the same idea has the WIDE-shaped form

  <html-div-class|sf-wide-equation|<\equation*>
    \<mathd\>\<varphi\><rsub|a>=<wide|Q|\<dot\>><rsub|a>
    \<cal-L\><rsup|\<ast\>>f<rsub|a>\<mathd\>a
    +<wide|Q|\<dot\>><rsub|a><rsup|1/2>\<mathd\>W<rsub|a>.
  </equation*>>

  This separates the resolved configuration, the effective nonlinear force,
  and the newly revealed Gaussian innovation. For the dynamical
  <math|\<Phi\><rsup|4><rsub|d>> equation, for example, the formal cubic
  drift is replaced by the renormalised composite
  <math|F<around|(|u|)>=-\<lambda\><around|\<llbracket\>|u<rsup|3>|\<rrbracket\>>>.
  Its scale-<math|a> force is <math|\<bbb-E\><rsub|a><around|[|-\<lambda\><around|\<llbracket\>|u<rsup|3>|\<rrbracket\>>|]>>,
  not simply <math|-\<lambda\>u<rsub|a><rsup|3>>. Wick counterterms and their
  non-Gaussian analogues are the compensations that make such composite
  observables consistent as finer noise is exposed.

  The SPDE case is subtler than a static Euclidean interaction because the
  terminal datum <math|F<around|(|u|)>+\<xi\>> is itself random. A
  deterministic Polchinski flow generally does not close. The manuscript
  therefore points toward a functional backward stochastic equation for a
  random effective nonlinearity <math|F<rsub|a>>, coupled to the forward
  resolved field and an additional observable <math|R<rsub|a>> carrying the
  effect of future scales:

  <html-div-class|sf-wide-equation|<\equation*>
    \<cal-L\>\<varphi\><rsub|a>=J<rsub|a><around|(|
    F<rsub|a><around|(|\<varphi\><rsub|a>|)>+R<rsub|a>|)>+\<xi\><rsub|a>.
  </equation*>>

  In this interpretation, solving the SPDE means constructing a coherent
  system of local martingale observables: linear tests, renormalised local
  products, and their correlations, together with a scale process that
  realises them. Equality of terminal laws alone is not enough when relevant
  observables are not closed by a terminal random variable. This SPDE
  extension is presently a programmatic framework rather than a general
  well-posedness theorem.

  <section*|Why this belongs at the centre of StochFields>

  Wilson--Itô diffusions express the central StochFields ambition in a
  particularly direct way: replace a description based only on a terminal
  measure by a pathwise mechanism that constructs, couples, and interrogates
  the field across scales.

  <html-div-class|sf-connection-grid|<html-div-class|sf-connection-card|<with|font-series|bold|Constructive
  stochastic quantisation><new-line>The scale process is a candidate
  construction of the field, with locality imposed on its interaction
  characteristics.><html-div-class|sf-connection-card|<with|font-series|bold|Variational
  methods and RG><new-line>Forward--backward equations, stochastic control,
  and Wilson--Polchinski flow become views of the same scale
  dynamics.><html-div-class|sf-connection-card|<with|font-series|bold|Kolmogorov
  and intrinsic identities><new-line>Observable martingales produce generator
  equations, Dyson--Schwinger identities, and characterisation
  questions.><html-div-class|sf-connection-card|<with|font-series|bold|Geometry
  and noncommutativity><new-line>Local tangent dynamics offers a route toward
  gauge fields, manifold-valued fields, and settings where no scalar density
  is primary.>>

  The geometric perspective matters because fields need not live in a fixed
  vector space. For a gauge theory, the physical variable is a gauge orbit;
  vertical drift can change representatives without changing gauge-invariant
  observables. For a sigma model, forces and innovations live in moving
  tangent spaces and must be compared by parallel transport. The 2026
  manuscript makes these ideas more concrete: it gives a gauge-covariant
  holonomy averaging operator and proves invariance of the gauge-orbit law
  under vertical drift; it also derives, formally, the leading Ricci term in
  the two-dimensional sigma-model metric flow and develops Liouville volume,
  length, and distance observables. These remain compatibility results and
  programme-level calculations, not general constructive theorems. They sit
  alongside rigorous gauge-field constructions obtained by stochastic
  quantisation <cite|ChandraChevyrevHairerShen2024>.

  <html-div-class|sf-figure-pair|<html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/gauge-parallel-transport.png|36em|||><html-div-class|sf-slide-caption|Gauge
  covariance: transport along the orbit separates physical directions from a
  choice of representative.>><html-div-class|sf-slide-figure|<image|../../resources/wilson-ito/sigma-tangent-space.png|36em|||><html-div-class|sf-slide-caption|Sigma-model
  geometry: local forces are transported and averaged in the tangent space of
  the current field.>>>

  <section*|What is established, and what remains a programme>

  <html-div-class|sf-status-grid|<html-div-class|sf-status-card
  sf-status-rigorous|<html-div-class|sf-status-label|Rigorous
  anchors><\itemize>
    <item>Exact Gaussian point, Wick-power, and exponential observable
    martingales, including their off-diagonal product correlations.

    <item>In finite volume, the subcritical Sine--Gordon effective-force
    construction gives a bona fide Wilson--Itô-type scale diffusion in the
    sense explained by the current manuscript.

    <item>Rigorous related forward--backward and stochastic-control
    constructions for scalar and fermionic fields. They are important
    precedents, but are not automatically proper WIDEs when their
    conditional-expectation coefficients remain nonlocal.

    <item>Renormalised integration-by-parts identities in concrete Euclidean
    fields.

    <item>Rigorous stochastic-quantisation inputs for singular scalar, gauge,
    and fermionic models.
  </itemize>><html-div-class|sf-status-card
  sf-status-programmatic|<html-div-class|sf-status-label|Open
  programme><\itemize>
    <item>Construct exact local Wilson--Itô dynamics for wider classes of
    interacting fields.

    <item>Understand reflection positivity, spatial Markov structure, and
    uniqueness of compatible scale dynamics.

    <item>Turn the gauge, nonlinear sigma-model, and compact Liouville
    calculations into complete constructions beyond their present formal or
    compatibility-check status.

    <item>Make the SPDE observable formulation rigorous: identify adapted
    effective nonlinearities, control the unresolved-scale remainder, and
    prove locality of the resulting force observables.

    <item>Solve the inverse problem: reconstruct scale dynamics from a
    terminal field or a coherent family of observables.
  </itemize>>>

  <html-div-class|sf-wide-closing|<with|font-series|bold|The main message.> A
  Euclidean field theory is not exhausted by the law at infinite resolution.
  It also lives in the compatible local predictions, innovations, and
  identities that connect one resolution to the next.>

  <section*|Further reading>

  This exposition uses <with|font-shape|italic|Stochastic observables and
  Wilson--Itô diffusions>, the manuscript by Bailleul, Chevyrev, and
  Gubinelli dated 24 April 2026 <cite|BailleulChevyrevGubinelli2026>,
  together with its Sussex talk materials. It supersedes the obsolete 2023
  online draft, so that earlier version is deliberately not linked here. For
  the wider programme, see the <notes-link|StochFields
  programme|programme.tm>, the <notes-link|stochastic-quantisation
  foundations|stochastic-quantisation.tm>, the <notes-link|annotated SQ
  literature|stochastic-quantisation-literature.tm>, and the
  <notes-link|probabilistic-QFT map|probabilistic-qft.tm>.

  <bibliography|bib|tm-publist|stochfields-review.bib|<\bib-list|5>
    <bibitem*|1><bib-year-section|2026><label|bib-BailleulChevyrevGubinelli2026>I.<nbsp>Bailleul,
    I.<nbsp>Chevyrev<localize|, and >M.<nbsp>Gubinelli. <newblock>Stochastic
    observables and Wilson--Itô diffusions. <newblock>Manuscript, 24 April
    2026, 2026.<newblock> <newblock>

    <bibitem*|2><bib-year-section|2024><label|bib-ChandraChevyrevHairerShen2024>A.<nbsp>Chandra,
    I.<nbsp>Chevyrev, M.<nbsp>Hairer<localize|, and >H.<nbsp>Shen.
    <newblock>Stochastic quantisation of Yang--Mills--Higgs in three
    dimensions. <newblock><with|font-shape|italic|Inventiones Mathematicae>,
    237:541\U696, 2024.<newblock> <newblock><hlink|10.1007/s00222-024-01260-2|https://doi.org/10.1007/s00222-024-01260-2>

    <bibitem*|3><bib-year-section|2022><label|bib-DeVecchiGubinelliTurra2022>F.<nbsp>C.<nbsp>De
    Vecchi, M.<nbsp>Gubinelli<localize|, and >M.<nbsp>Turra. <newblock>A
    singular integration by parts formula for the exponential Euclidean QFT
    on the plane. <newblock>2022.<newblock>
    <newblock><hlink|10.48550/arXiv.2212.05584|https://doi.org/10.48550/arXiv.2212.05584>

    <bibitem*|4><bib-year-section|2021><label|bib-BarashkovGubinelli2021>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>On the variational method for Euclidean
    quantum fields in infinite volume. <newblock>2021.<newblock>
    <newblock><hlink|10.48550/arXiv.2112.05562|https://doi.org/10.48550/arXiv.2112.05562>

    <bibitem*|5><bib-year-section|2020><label|bib-BarashkovGubinelli2020>N.<nbsp>Barashkov<localize|
    and >M.<nbsp>Gubinelli. <newblock>A variational method for
    <math|\<Phi\><rsup|4><rsub|3>>. <newblock><with|font-shape|italic|Duke
    Mathematical Journal>, 169(17):3339\U3415, 2020.<newblock>
    <newblock><hlink|10.1215/00127094-2020-0029|https://doi.org/10.1215/00127094-2020-0029>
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
    <associate|bib-ChandraChevyrevHairerShen2024|<tuple|2|?>>
    <associate|bib-DeVecchiGubinelliTurra2022|<tuple|3|?>>
    <associate|bib-BarashkovGubinelli2021|<tuple|4|?>>
    <associate|bib-BarashkovGubinelli2020|<tuple|5|?>>
  </collection>
</references>