#!/usr/bin/env python3
"""Turn the TeXmacs import of the StochFields report into website pages.

The input is deliberately read and written as ISO-8859-1.  TeXmacs native
documents use the universal TeXmacs encoding (Cork plus extension symbols),
not UTF-8, and a Unicode round-trip would corrupt accented characters.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path


def fail(message: str) -> None:
    raise SystemExit(message)


def between(text: str, start: str, end: str) -> str:
    try:
        left = text.index(start)
        right = text.index(end, left)
    except ValueError as error:
        fail(f"Could not locate report boundary: {error}")
    return text[left:right].strip()


def clean(fragment: str) -> str:
    """Convert imports and remove report-only editorial framing."""

    def native_citation(match: re.Match[str]) -> str:
        keys = [key.strip() for key in match.group(1).split(",")]
        return "<cite|" + "|".join(keys) + ">"

    fragment = re.sub(r"<(?:textcite|parencite)\|([^<>]+)>", native_citation, fragment)
    fragment = re.sub(r"<Needspace\|[0-9]+<baselineskip>>\s*", "", fragment)
    fragment = fragment.replace(
        "future-facing, this report preserves that status",
        "future-facing, these pages preserve that status",
    )
    fragment = re.sub(
        r"roles and\s+interests can change, so that section should be refreshed before external\s+"
        r"circulation\.",
        "roles and interests can change, and this page should be read as a dated snapshot.",
        fragment,
    )
    fragment = re.sub(
        r"<footnote\|Oxford Stochastic Analysis members:\s*"
        r"<slink\|https://www\.maths\.ox\.ac\.uk/groups/stochastic-analysis/members>\.\s*"
        r"Project people page: "
        r"<slink\|https://mgubi\.github\.io/docs/research/people\.html>\.>",
        " (<hlink|Oxford Stochastic Analysis members|"
        "https://www.maths.ox.ac.uk/groups/stochastic-analysis/members>; "
        "<hlink|project people page|https://mgubi.github.io/docs/research/people.html>)",
        fragment,
    )
    fragment = re.sub(
        r"The 2023 [^.]+ names a collaboration network and a planned team\s+"
        r"structure, but personnel evolve\.",
        "StochFields is organised around a broad collaboration network, while personnel evolve.",
        fragment,
    )
    fragment = re.sub(
        r"This is a public-information snapshot, not an allocation of people to\s+"
        r"[^.]+\. In particular, membership of the wider\s+"
        r"Oxford group does not by itself imply funding by or formal assignment to\s+"
        r"StochFields\.",
        "This is a public-information snapshot. Membership of the wider Oxford group "
        "does not by itself imply funding by or formal assignment to StochFields.",
        fragment,
    )
    fragment = re.sub(
        r"<subsection\|Core collaborators named in the [^>]+>",
        "<subsection|Core collaborators>",
        fragment,
    )
    fragment = re.sub(
        r"The\s+[a-z]+\s+is\s+a\s+conceptual\s+platform",
        "The framework is a conceptual platform",
        fragment,
    )
    fragment = re.sub(
        r"the\s+[a-z]+(?:'s)?\s+coercivity and invariant-measure agenda",
        "the programme's coercivity and invariant-measure agenda",
        fragment,
    )
    fragment = re.sub(
        r"The\s+[a-z]+\s+mitigates\s+this\s+through",
        "The programme addresses this through",
        fragment,
    )
    fragment = re.sub(
        r"The six work strands distilled from .*?\. The abbreviations\s+follow the [^.]+\.",
        "The six connected work strands and their principal targets.",
        fragment,
        flags=re.DOTALL,
    )
    fragment = re.sub(
        r"learned or nonlocal\s+[a-z]+",
        "learned or nonlocal methods",
        fragment,
    )
    fragment = re.sub(
        r"and\s+organises observables into a prefactorisation algebra\.",
        "and equips suitably integrable observables with a compensated product; "
        "for coherent germs with disjoint supports this yields a canonical "
        "factorisation-type product.",
        fragment,
    )
    fragment = re.sub(
        r"<paperreview\|Wilson--It. diffusions\|(<cite\|BailleulChevyrevGubinelli2026>)\|",
        r"<paperreview|Stochastic observables and Wilson--Itô diffusions|\1|",
        fragment,
    )
    fragment = re.sub(
        r"The use of FBSDEs of the\s+form\s+<\\equation\*>.*?</equation\*>\s+"
        r"where .*?stochastic quantisation method for EQFTs\.",
        lambda _match: r"""The current formulation uses the scale-covariant equation

  <\equation*>
    \<mathd\>Y<rsub|a>=A<rsub|a><around|(|f<rsub|a>|)><frac|\<mathd\>a|a>
    +A<rsub|a><rsup|1/2>\<sigma\><rsub|a><frac|\<mathd\>W<rsub|a>|<sqrt|a>>.
  </equation*>

  Here <math|A<rsub|a>> is a local block-averaging operator and the effective
  force <math|f> and diffusivity <math|\<sigma\><rsup|2>> are local observable
  fields <cite|BailleulChevyrevGubinelli2026>. Replacing the local force by a
  terminal conditional expectation produces an approximate Wilson--Itô
  diffusion, not a proper WIDE unless a local limit is proved.""",
        fragment,
        flags=re.DOTALL,
    )
    fragment = re.sub(
        r"Bailleul,\s+Chevyrev, and Gubinelli introduce random fields evolving Markovianly along\s+"
        r"scale with local stochastic coefficients\. The construction links\s+"
        r"Wilson--Polchinski renormalisation, FBSDEs, and stochastic calculus, and equips\s+"
        r"suitably integrable observables with a compensated product; for coherent germs\s+"
        r"with disjoint supports this yields a canonical factorisation-type product\.",
        "Bailleul, Chevyrev, and Gubinelli make stochastic observables primary, "
        "use logarithmically scale-covariant local diffusion coefficients, and "
        "develop explicit Gaussian composite fields and a compensated product. "
        "The updated manuscript also treats physical sigma-algebras, approximate "
        "WIDEs, gauge covariance, target-valued observables, sigma models, and "
        "Liouville geometry.",
        fragment,
    )
    return fragment.strip()


def stochastic_review_parts(fragment: str) -> tuple[str, str]:
    """Return the curated foundations and literature-review fragments.

    The report remains the source for the wider site, but these two sections
    have undergone a separate mathematical and editorial review.  Keeping
    them as Cork-preserving fragments prevents a later report import from
    undoing that work or collapsing the two public pages back into one.
    """

    directory = Path(__file__).parent
    foundations_path = directory / "stochastic-quantisation-foundations.tm.inc"
    literature_path = directory / "stochastic-quantisation-literature.tm.inc"
    missing = [path.name for path in (foundations_path, literature_path) if not path.exists()]
    if missing:
        fail("Missing curated stochastic-review fragment(s): " + ", ".join(missing))

    try:
        fragment.index("<section|Stochastic quantisation: conceptual review>")
        fragment.index("<section|Annotated review of recent work>")
    except ValueError as error:
        fail(f"Could not validate stochastic-quantisation report section: {error}")

    foundations = foundations_path.read_bytes().decode("latin-1").strip()
    literature = literature_path.read_bytes().decode("latin-1").strip()
    return foundations, literature


COMMON_PREAMBLE = r"""  <\hide-preamble>
    <assign|SQ|<macro|stochastic quantisation>>

    <assign|EQFT|<macro|Euclidean quantum field theory>>

    <assign|PhiFourThree|<macro|<math|\<Phi\><rsup|4><rsub|3>>>>

    <assign|paperreview|<\macro|title|reference|findings|assessment>
      <subsubsection*|<arg|title> <htab|0pt><small|<arg|reference>>>

      <with|font-series|bold|Major findings.> <arg|findings>

      <with|font-series|bold|Why it matters; limits and next questions.>
      <arg|assessment>
    </macro>>
  </hide-preamble>"""


PROGRAMME_GATEWAY = r"""<section*|Research topics>

This page is the programme hub. It gives the common scientific framework
below and leads to the more detailed topic pages.

<html-div-class|sf-grid|<html-div-class|sf-card|<with|font-series|bold|QFT
and Euclidean QFT><new-line>Wick rotation, Osterwalder--Schrader positivity,
Markov fields, and Segal's sewing viewpoint.<new-line><notes-link|Read the
QFT/EQFT overview|qft-euclidean-qft.tm>><html-div-class|sf-card|<with|font-series|bold|Stochastic
quantisation><new-line>Foundations, constructions, analytic methods, and an
annotated survey of recent developments.<new-line><notes-link|Read the
foundations|stochastic-quantisation.tm> \<cdot\> <notes-link|Browse the
literature review|stochastic-quantisation-literature.tm>><html-div-class|sf-card|<with|font-series|bold|Wilson--Ito
diffusions><new-line>Observables as martingales in resolution and
renormalisation as stochastic compensation.<new-line><notes-link|Discover
the approach|wilson-ito.tm>><html-div-class|sf-card|<with|font-series|bold|Probabilistic
QFT><new-line>Liouville and Toda conformal field theory, random geometry,
welding, and continuum-limit results.<new-line><notes-link|See the wider
field|probabilistic-qft.tm>><html-div-class|sf-card|<with|font-series|bold|Bibliography><new-line>The
shared source base supporting the programme and all thematic
reviews.<new-line><notes-link|Browse references|bibliography.tm>>>"""


PROGRAMME_ILLUSTRATION = r"""<section*|Programme at a glance>

<html-div-class|sf-slide-gallery|<html-div-class|sf-slide-figure|<image|../../resources/stochfields-research-landscape.svg|42em|||><html-div-class|sf-slide-caption|The
research landscape around stochastic analysis of Euclidean quantum
fields.>><html-div-class|sf-slide-figure|<image|../../resources/stochfields-ito-map.svg|42em|||><html-div-class|sf-slide-caption|It""" + chr(0xF4) + r"""'s
stochastic-analysis paradigm: a universal source of noise mapped to a
diffusion process.>><html-div-class|sf-slide-figure|<image|../../resources/stochfields-programme-timeline.svg|42em|||><html-div-class|sf-slide-caption|The
programme strands and their original five-year research timeline.>>>"""


PUBLIC_SCOPE_NOTE = r"""<section*|Scope and currency>

Literature metadata and claims were checked against the linked arXiv
abstracts or journal pages through 14 September 2026. The
stochastic-quantisation bibliography is complete relative to the stated
inclusion rule; the wider probabilistic-QFT selection is a curated map of
major recent advances, not an exhaustive census. People information is drawn
from the current project roster, with role and research details cross-checked
against public professional pages. The annotations are original summaries,
not quoted abstracts."""


CURRENT_PROJECT_RESEARCHERS = r"""<subsection|Current project researchers>

The following early-career researchers are currently working on StochFields.
Roles and starting dates refer to their current Oxford appointments or DPhil
programmes.

<\description>
  <item*|<hlink|Sarah-Jean Meyer|https://www.maths.ox.ac.uk/people/sarah-jean.meyer>.>
  <with|font-series|bold|DPhil student, Oxford
  (from 2022).> Stochastic analysis, PDE, and renormalisation group at the
  interface with QFT, including FBSDE constructions of sine--Gordon.
  <hlink|related preprint|https://arxiv.org/abs/2401.13648>.

  <item*|<hlink|Peter Paulovics|https://www.maths.ox.ac.uk/people/peter.paulovics>.>
  <with|font-series|bold|DPhil student, Oxford
  (from 2023).> Composite observables and nonperturbative operator-product
  expansion through stochastic analysis, including Wilsonian scale couplings
  between free and interacting fields. <hlink|Oberwolfach
  report|https://ems.press/content/serial-article-files/52248>.

  <item*|<hlink|Jaka Pelai""" + chr(0xA3) + r"""|https://www.maths.ox.ac.uk/people/jaka.pelaic>.>
  <with|font-series|bold|DPhil student, Oxford
  (from 2023).> Renormalisation group, especially Balaban-style methods, and
  effective-field-theory perspectives on diffusion and random fields.

  <item*|<hlink|Andrea Pitrone|https://www.maths.ox.ac.uk/people/andrea.pitrone>.>
  <with|font-series|bold|DPhil student, Oxford
  (from 2024).> Singular and critical SPDEs, with work on stochastic Burgers
  and critical stochastic Keller--Segel-type equations.

  <item*|<hlink|Da Li|https://www.maths.ox.ac.uk/people/da.li>.>
  <with|font-series|bold|DPhil student, Random Systems CDT, Oxford (from
  2024).> Stochastic analysis and random systems.

  <item*|<hlink|Andreas Koller|https://www.maths.ox.ac.uk/people/andreas.koller>.>
  <with|font-series|bold|Postdoctoral researcher,
  Oxford (from 2025).> Probability, statistical mechanics, and mathematical
  physics, including scaling limits of lattice gradient models.

  <item*|<hlink|Martin Peev|https://www.maths.ox.ac.uk/people/martin.peev>.>
  <with|font-series|bold|Postdoctoral researcher, Oxford
  (from 2025).> Fermionic and mixed Euclidean fields, noncommutative singular
  SPDEs, and regularity structures. <hlink|Recent
  preprint|https://arxiv.org/abs/2509.07948>.

  <item*|<hlink|Giacomo La Scala|https://www.maths.ox.ac.uk/people/giacomo.lascala>.>
  <with|font-series|bold|DPhil student, Oxford
  (from 2025).> Stochastic analysis and quantum field theory, including
  stochastic quantisation, path integrals, symmetries, and scale flow.
</description>"""


CURRENT_COLLABORATORS = r"""<subsection|Core collaborators>

<\itemize>
  <item><with|font-series|bold|<hlink|Sergio
  Albeverio|https://wt.iam.uni-bonn.de/albeverio/home>> \V stochastic
  analysis, infinite-dimensional analysis, operator algebras, functional
  integration, quantum mechanics, and mathematical physics; central to
  elliptic and fermionic quantisation.

  <item><with|font-series|bold|<hlink|Isma""" + chr(0xEB) + r"""l
  Bailleul|https://perso.univ-rennes1.fr/ismael.bailleul/>> \V rough paths,
  stochastic geometry, paracontrolled analysis and singular SPDEs, including
  locality and mean-field problems.

  <item><with|font-series|bold|<hlink|Ilya
  Chevyrev|https://www.math.sissa.it/users/ilya-chevyrev>> \V singular SPDEs,
  regularity structures and rough paths, constructive QFT, and stochastic
  gauge theory; a key collaborator on Yang\UMills, Wilson\UIt""" + chr(0xF4) + r""" diffusions,
  and large-field estimates. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=uVCF660AAAAJ>.

  <item><with|font-series|bold|<hlink|Francesco De
  Vecchi|https://unipv.unifind.cineca.it/resource/person/1222922?language=en-US>>
  \V stochastic quantisation, Grassmann/fermionic stochastic analysis,
  elliptic quantisation, and singular integration-by-parts identities; current
  publications place these at the centre of his collaboration with the
  project. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=jYCz3a0AAAAJ>.

  <item><with|font-series|bold|<hlink|Pawe""" + chr(0xAA) + r"""
  Duch|https://people.epfl.ch/pawel.duch?lang=en>> \V probability, PDE, and
  Euclidean QFT, especially singular SPDEs, renormalisation, flow equations,
  and stochastic quantisation. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=YYvJ8yIAAAAJ>.

  <item><with|font-series|bold|<hlink|Luca
  Fresta|https://luca-fresta.github.io/>> \V Euclidean and fermionic quantum
  field theories, noncommutative stochastic analysis, random Schr""" + chr(0xF6) + r"""dinger
  operators, and effective many-body fermion dynamics.

  <item><with|font-series|bold|<hlink|Martina Hofmanov""" + chr(0xE1) + r"""|https://www.uni-bielefeld.de/fakultaeten/mathematik/ag/hofmanova/>>
  \V deterministic and stochastic PDEs, fluid dynamics, well-posedness and
  nonuniqueness, invariant measures, and selection of physically relevant
  solutions; collaborator on global <math|\<Phi\><rsup|4>> construction and
  correlation decay. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=dsuWnVoAAAAJ>.

  <item><with|font-series|bold|<hlink|Herbert
  Koch|https://people.math.uni-bonn.de/koch/?language=en>> \V nonlinear and
  dispersive PDE, real harmonic analysis, and fluid dynamics; collaborator on
  the hyperbolic stochastic-quantisation programme. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=tXSNZ3YAAAAJ>.

  <item><with|font-series|bold|<hlink|Tadahiro
  Oh|https://webhomes.maths.ed.ac.uk/~toh/>> \V deterministic and stochastic
  nonlinear dispersive Hamiltonian PDE, Gibbs measures, invariant dynamics,
  and probabilistic well-posedness; collaborator on wave and sine\UGordon
  quantisation. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=LuihvVQAAAAJ>.

  <item><with|font-series|bold|<hlink|Nicolas
  Perkowski|https://www.mi.fu-berlin.de/math/groups/stoch/members/Professors/perkowski.html>>
  \V singular SPDEs, energy solutions, paracontrolled analysis, stochastic
  homogenisation, and numerical approximation; a foundational collaborator on
  pathwise singular analysis. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=Cmq4cKUAAAAJ>.

  <item><with|font-series|bold|<hlink|Paolo
  Rinaldi|https://unipv.unifind.cineca.it/resource/person/941978?language=en-US>>
  \V stochastic PDEs and stochastic quantisation, renormalisation,
  mathematical quantum field theory, and microlocal analysis. <hlink|Google
  Scholar|https://scholar.google.com/citations?hl=en&user=4-geJUcAAAAJ>.

</itemize>

<new-page>"""


def current_project_roster(fragment: str) -> str:
    """Replace the broad group snapshot with the maintained project rosters."""

    roster_start = fragment.index("<subsection|How this list was assembled>")
    fragment.index("<subsection|Core collaborators", roster_start)
    return (
        fragment[:roster_start]
        + CURRENT_PROJECT_RESEARCHERS
        + "\n\n"
        + CURRENT_COLLABORATORS
    )


def bibliography() -> str:
    return r"""  <\bibliography|bib|tm-publist|stochfields-review.bib>
    \;
  </bibliography>"""


def page(
    title: str,
    abstract: str,
    content: str,
    *,
    hero: str | None = None,
    with_bibliography: bool = False,
) -> str:
    bib = "\n\n" + bibliography() if with_bibliography else ""
    hero_markup = (
        f"\n\n  <html-div-class|sf-wide-banner|"
        f"<image|../../resources/{hero}|48em|||>>"
        if hero
        else ""
    )
    return f"""<TeXmacs|2.1.4>

<style|<tuple|notes|notes-meta>>

<\\body>
{COMMON_PREAMBLE}

  <notes-header>{hero_markup}

  <chapter*|{title}>

  <notes-abstract|{abstract}>

{indent(content, 2)}{bib}
</body>

<\\initial>
  <\\collection>
    <associate|page-medium|papyrus>
    <associate|preamble|false>
  </collection>
</initial>
"""


def indent(text: str, spaces: int) -> str:
    prefix = " " * spaces
    return "\n".join(prefix + line if line else "" for line in text.splitlines())


def write(path: Path, text: str) -> None:
    path.write_bytes(text.encode("latin-1"))


def main() -> None:
    if len(sys.argv) != 3:
        fail("usage: split-texmacs-report.py IMPORTED_REPORT.tm WEBSITE_SRC_DIR")

    imported = Path(sys.argv[1])
    destination = Path(sys.argv[2])
    report = imported.read_bytes().decode("latin-1")
    programme_destination = destination / "programme"
    people_destination = destination / "people"
    programme_destination.mkdir(parents=True, exist_ok=True)
    people_destination.mkdir(parents=True, exist_ok=True)

    orientation_source = between(
        report,
        "<section|Orientation and source basis>",
        "<section|The StochFields programme>",
    )
    review_method = orientation_source[orientation_source.index(
        "The stochastic-quantisation review uses"
    ):]
    orientation = "<section|Review scope and method>\n\n" + review_method
    programme = between(
        report,
        "<section|The StochFields programme>",
        "<section|Stochastic quantisation: conceptual review>",
    )
    stochastic = between(
        report,
        "<section|Stochastic quantisation: conceptual review>",
        "<section|Probabilistic QFT beyond stochastic quantisation>",
    )
    stochastic_foundations, stochastic_literature = stochastic_review_parts(stochastic)
    probabilistic = between(
        report,
        "<section|Probabilistic QFT beyond stochastic quantisation>",
        "<section|Students, researchers, and collaborators>",
    )
    people = between(
        report,
        "<section|Students, researchers, and collaborators>",
        "<section|Synthesis: where StochFields sits in 2026>",
    )
    synthesis = between(
        report,
        "<section|Synthesis: where StochFields sits in 2026>",
        "<section*|Source and currency note>",
    )
    programme_content = clean("\n\n".join((
        PROGRAMME_GATEWAY,
        orientation,
        PROGRAMME_ILLUSTRATION,
        programme,
        synthesis,
        PUBLIC_SCOPE_NOTE,
    )))
    write(
        programme_destination / "programme.tm",
        page(
            "The StochFields programme",
            "A general introduction to the programme, its research strands, and the thematic reviews that develop each topic.",
            programme_content,
            hero="stochfields-programme-hero.png",
            with_bibliography=True,
        ),
    )

    write(
        programme_destination / "stochastic-quantisation.tm",
        page(
            "Stochastic quantisation",
            "A two-part review of stochastic quantisation. This page develops the foundations, constructions, and analytic techniques; a companion page gives an annotated review of forty-four recent works.",
            clean(stochastic_foundations),
            hero="stochfields-stochastic-quantisation-hero.png",
            with_bibliography=True,
        ),
    )

    write(
        programme_destination / "stochastic-quantisation-literature.tm",
        page(
            "Annotated review of recent stochastic quantisation",
            "A structured review of forty-four works from 2016 to September 2026 across scalar, elliptic, gauge, fermionic, hyperbolic, large-N, complex-Langevin, and computational directions.",
            clean(stochastic_literature),
            hero="stochfields-stochastic-quantisation-literature-hero.png",
            with_bibliography=True,
        ),
    )

    write(
        programme_destination / "probabilistic-qft.tm",
        page(
            "Probabilistic QFT",
            "A selective map beyond stochastic quantisation: Liouville CFT, Toda theory, Liouville quantum gravity, conformal welding, and four-dimensional triviality.",
            clean(probabilistic),
            hero="stochfields-probabilistic-qft-hero.png",
            with_bibliography=True,
        ),
    )

    write(
        people_destination / "people.tm",
        page(
            "People and collaborations",
            "Current StochFields researchers, together with the wider collaboration network.",
            clean(current_project_roster(people) + "\n\n" + PUBLIC_SCOPE_NOTE),
            hero="stochfields-people-hero.png",
        ),
    )

    write(
        programme_destination / "bibliography.tm",
        page(
            "Bibliography",
            "Primary papers, books, preprints, and foundational references supporting the programme introduction and literature reviews.",
            "<nocite|*>",
            hero="stochfields-bibliography-hero.png",
            with_bibliography=True,
        ),
    )


if __name__ == "__main__":
    main()
